#pragma once
struct PadState;
namespace k2vr {
struct Look { float right=0, up=0; bool active=false; };
Look consume(bool allow, bool vehicle);
Look predict();
bool pad(PadState&);
void center();
bool paired();
float clipShift();
struct Frame {
    int eye=-1;  // -1 floating screen, 0 left, 1 right, 2 mono projection, 3 paired
    float x=0,y=0,z=0,w=1;
    unsigned serial=0;
};
float camera(float,float,float,bool);
void queueFlip(unsigned);
void takeFlip(unsigned);
Frame currentFlip();
}
