package Human {
    private import ScalarValues::*;
    private import ISQ::LengthValue;
    private import SI::mm;
    doc /* A human as the product. All numbers are illustrative. */
    part def Eye;
    part def Ear;
    part def Perception {
        attribute eyeCount : Integer;
        attribute baseline : LengthValue;
        attribute sensorsNeeded : Integer = 2;
        attribute depthByStereo : Boolean;
        attribute depthByMotion : Boolean;
        attribute depthError : LengthValue;
    }
    part human : Perception {
        :>> eyeCount = 2;
        :>> baseline = 65 [mm];
        :>> depthByStereo = true;
        :>> depthByMotion = true;
        :>> depthError = 6 [mm];
        part eyes : Eye[2];
        part ears : Ear[2];
    }
}
