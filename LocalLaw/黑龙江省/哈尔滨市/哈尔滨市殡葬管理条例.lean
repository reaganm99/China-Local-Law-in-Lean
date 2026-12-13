import Std

/- 《哈尔滨市殡葬管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市殡葬管理条例»

/- 原文
第一条　为加强殡葬管理，改革丧葬习俗，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合我市情况，制定本条例。
-/

/- 立法目的。以加强管理、改革习俗及促进精神文明建设为目的 -/
def funeralPurposes (management reform civilization : Bool) : Bool :=
  management && reform && civilization

theorem funeralPurposes_needCustomReform (management civilization : Bool) :
    funeralPurposes management false civilization = false := by
  simp [funeralPurposes]

example : funeralPurposes true true true = true := by decide
example : funeralPurposes true false true = false := by decide

/- 原文
第十条　遗体火化后，提倡不保留骨灰。保留骨灰的，可寄存在殡仪馆骨灰堂或者在公墓、公益性墓地采取以树代墓等多种形式安葬。
-/

/- 保留骨灰的安置方式。殡仪馆骨灰堂寄存和公墓、公益性墓地安葬为明示方式 -/
inductive AshPlacement
  | funeralHomeColumbarium | publicCemeteryBurial | welfareCemeteryBurial | other

def listedAshPlacement : AshPlacement → Bool
  | .funeralHomeColumbarium | .publicCemeteryBurial | .welfareCemeteryBurial => true
  | .other => false

theorem columbariumDeposit_isListed :
    listedAshPlacement .funeralHomeColumbarium = true := rfl

example : listedAshPlacement .welfareCemeteryBurial = true := by decide
example : listedAshPlacement .other = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市殡葬管理条例»
