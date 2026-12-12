import Std

/- 《河北省散居少数民族权益保障条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128767d9e3468
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
-/

namespace LocalLaw.«河北省».«本级».«河北省散居少数民族权益保障条例»

/- 原文
第十四条　少数民族人口占总人口百分之三十以上的乡（镇），由县一级人民政府同当地有关民族的代表充分协商，报经省人民政府批准后，可以建立民族乡（镇）。本条例颁布以前建立的民族乡不受上述比例限制。
民族乡（镇）一经建立，不得轻易撤销或者合并。如因特殊情况需要撤销或者合并的，依照前款规定的协商、报批程序办理。
-/

/- 新建民族乡（镇）的条件。人口比例达到百分之三十，县一级人民政府充分协商且报经省人民政府批准。 -/
def mayEstablish (minority total : Nat) (consulted approved : Bool) : Prop :=
  0 < total ∧ 30 * total ≤ 100 * minority ∧ consulted = true ∧ approved = true

theorem establishmentAtThirty (consulted approved : Bool) :
    mayEstablish 30 100 consulted approved ↔ consulted = true ∧ approved = true := by
  simp [mayEstablish]

example : mayEstablish 30 100 true true := by unfold mayEstablish; decide
example : ¬ mayEstablish 29 100 true true := by unfold mayEstablish; decide
example : ¬ mayEstablish 31 100 false true := by unfold mayEstablish; decide

/- 原文
第三十五条　有清真饮食习惯的少数民族人员较多，需要集体就餐的单位，要设立清真食堂或者清真灶，并配备少数民族炊管人员。
接待有清真饮食习惯的少数民族人员的宾馆、招待处（所）、医院，应当设立清真灶，或者配备专用的清真炊具、餐具。
-/

/- 需要集体就餐的单位。符合人员和集体就餐条件的单位，应设清真食堂或者清真灶，并配备少数民族炊管人员。 -/
def collectiveDiningCompliant
    (manyWithHalalDiet collectiveDining canteen stove minorityStaff : Bool) : Prop :=
  manyWithHalalDiet = true ∧ collectiveDining = true →
    (canteen = true ∨ stove = true) ∧ minorityStaff = true

theorem canteenStillRequiresStaff (stove staff : Bool) :
    collectiveDiningCompliant true true true stove staff ↔ staff = true := by
  simp [collectiveDiningCompliant]

example : collectiveDiningCompliant true true false true true := by
  unfold collectiveDiningCompliant
  decide
example : ¬ collectiveDiningCompliant true true true false false := by
  unfold collectiveDiningCompliant
  decide

end LocalLaw.«河北省».«本级».«河北省散居少数民族权益保障条例»
