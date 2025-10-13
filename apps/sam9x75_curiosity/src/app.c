/*******************************************************************************
  MPLAB Harmony Application Source File

  Company:
    Microchip Technology Inc.

  File Name:
    app.c

  Summary:
    This file contains the source code for the MPLAB Harmony application.

  Description:
    This file contains the source code for the MPLAB Harmony application.  It
    implements the logic of the application's state machine and it may call
    API routines of other MPLAB Harmony modules in the system, such as drivers,
    system services, and middleware.  However, it does not call any of the
    system interfaces (such as the "Initialize" and "Tasks" functions) of any of
    the modules in the system or make any assumptions about when those functions
    are called.  That is the responsibility of the configuration-specific system
    files.
 *******************************************************************************/

#include "app.h"

#define ENABLE_CANVAS 1

#define ISC_CANVAS_ID 0
#define ISC_CANVAS_LAYER 1

#define ISC_GUI_ID 1
#define ISC_GUI_LAYER 2

APP_DATA appData;
//static void* pixBuf = NULL;

void camera_callback(uintptr_t context) {
    uint32_t addr = 0;
    uint32_t width = 0;
    uint32_t height = 0;

    if (context == SYS_MODULE_OBJ_INVALID)
        return;

    SYS_MODULE_OBJ object = (SYS_MODULE_OBJ) context;

    CAMERA_Get_Frame(object, &addr, &width, &height);
    if (addr != 0) {
#if ENABLE_CANVAS
        gfxcSetPixelBuffer(ISC_CANVAS_ID, width, height, GFX_COLOR_MODE_ARGB_8888, (void *) addr);
        gfxcCanvasUpdate(ISC_CANVAS_ID);
#else
        memcpy((void*)pixBuf, (void *)addr,(width * height * 2));
#endif        
    }
}

void APP_Initialize(void) {
    /* Place the App state machine in its initial state. */
    appData.state = APP_STATE_INIT;
    uint32_t addr = 0;
    uint32_t width = 0;
    uint32_t height = 0;
#if ENABLE_CANVAS 
    CAMERA_Get_Frame(sysObj.devCamera, &addr, &width, &height);
    gfxcSetPixelBuffer(ISC_CANVAS_ID, width, height, GFX_COLOR_MODE_ARGB_8888, (void *) addr);
    gfxcSetLayer(ISC_CANVAS_ID, ISC_CANVAS_LAYER);
    gfxcShowCanvas(ISC_CANVAS_ID);
    gfxcCanvasUpdate(ISC_CANVAS_ID);

    gfxcSetLayer(ISC_GUI_ID, ISC_GUI_LAYER);
    gfxcShowCanvas(ISC_GUI_ID);
    gfxcCanvasUpdate(ISC_GUI_ID);
#endif
}

void APP_Tasks(void) {
    switch (appData.state) {
            /* Application's initial state. */
        case APP_STATE_INIT:
        {
            bool appInitialized = true;
            if (appInitialized) {
#if ENABLE_CANVAS                
//                gfxcSetLayer(ISC_CANVAS_ID, ISC_CANVAS_LAYER);
//                gfxcShowCanvas(ISC_CANVAS_ID);
//                gfxcCanvasUpdate(ISC_CANVAS_ID);
//                
//                                
//                gfxcSetLayer(ISC_GUI_ID, ISC_GUI_LAYER);
//                gfxcShowCanvas(ISC_GUI_ID);
//                gfxcCanvasUpdate(ISC_GUI_ID);
#else
                gfxIOCTLArg_DisplaySize argDispSize;
                gfxIOCTLArg_Value argVal;

                argVal.value.v_uint = 1U;

                if ((DRV_XLCDC_IOCTL(GFX_IOCTL_GET_DISPLAY_SIZE, &argDispSize) == GFX_IOCTL_OK) &&
                        (DRV_XLCDC_IOCTL(GFX_IOCTL_SET_ACTIVE_LAYER, &argVal) == GFX_IOCTL_OK) &&
                        (DRV_XLCDC_IOCTL(GFX_IOCTL_GET_FRAMEBUFFER, &argVal) == GFX_IOCTL_OK)) {
                    
                        pixBuf = argVal.value.v_pbuffer->pixels;

                        printf("\r\t FRAMEBUFFER addr = %p \r\n", pixBuf);
                    //if (DRV_XLCDC_IOCTL(GFX_IOCTL_GET_LAYER_RECT, &lrect))
#if 1 //ENABLE_OVERLAY_ROTATE 
                    XLCDC_HEO_RGB_SURFACE surface;
                    surface.colorMode = XLCDC_RGB_COLOR_MODE_RGB_565;
                    surface.imageSizeX = 1280;
                    surface.imageSizeY = 800;
                    surface.windowSizeX = 1280;
                    surface.windowSizeY = 800;
                    surface.windowStartX = 0;
                    surface.windowStartY = 0;
                    surface.imageAddress = argVal.value.v_pbuffer->pixels;
                    //surface.rbAngle = (0 + 90) % 360;
                    //surface.rbAngle = 0;
                    surface.scaleToWindow = true;

                    XLCDC_DisplayHEORGBSurface(&surface);
#endif                
                }
#endif 
                CAMERA_Register_CallBack(camera_callback, sysObj.devCamera);
                appData.state = APP_STATE_CAMERA_START;
            }
            break;
        }
        case APP_STATE_CAMERA_OPEN:
        {
            if (sysObj.devCamera != SYS_MODULE_OBJ_INVALID) {
//                if(pixBuf)
//                    CAMERA_SET_Buffer((uint32_t*)pixBuf);
                
                if (CAMERA_Open(sysObj.devCamera)) {
                    appData.state = APP_STATE_CAMERA_START;
                    SYS_DEBUG_MESSAGE(SYS_ERROR_INFO, "\n\r CAMERA_Open : success \n\r");
                } else {
                    appData.state = APP_STATE_ERROR;
                }
            }
            break;
        }
        case APP_STATE_CAMERA_START:
        {
            if (sysObj.devCamera != SYS_MODULE_OBJ_INVALID) {
                if(CAMERA_Start_Capture(sysObj.devCamera)) {
                    appData.state = APP_STATE_IDLE;
                    printf("\r\t CAMERA_Start_Capture : success \n\r");
                }
            }
            break;
        }
        case APP_STATE_IDLE:
        {
            appData.state = APP_STATE_IDLE;
            break;
        }
        case APP_STATE_ERROR:
        default:
        {
            printf("\r\t APP_STATE_ERROR \n\r");
            break;
        }
    }
}
/*******************************************************************************
 End of File
 */