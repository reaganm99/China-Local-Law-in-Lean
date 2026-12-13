import Std

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
淮南市人民代表大会常务委员会 · 索引公布日 2021-01-11，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市机动车和非道路移动机械排放污染防治条例»

/- 原文
第十条　本市行政区域内可能发生重污染天气时，市人民政府应当依据重污染天气的预警等级，启动应急预案，根据应急需要可以采取限制部分机动车行驶、禁止部分非道路移动机械使用等应急措施，并向社会公布。
-/

/- 本市可能发生重污染天气时市人民政府的应急程序。。预案启动遵循预警等级。根据应急需要，可以采取部分机动车限行、部分非道路移动机械禁用等措施。采取的措施应向社会公布。 -/
def followsPollutionResponseProcedure
    (localHeavyPollutionPossible planActivatedByWarningLevel measuresAdopted emergencyNeed publicNotice : Bool) :
    Bool :=
  !localHeavyPollutionPossible ||
    (planActivatedByWarningLevel && (!measuresAdopted || (emergencyNeed && publicNotice)))
theorem adoptedMeasuresRequirePublicNotice (activated needed published : Bool)
    (h : followsPollutionResponseProcedure true activated true needed published = true) :
    published = true := by
  cases activated <;> cases needed <;> cases published <;>
    simp_all [followsPollutionResponseProcedure]
example : followsPollutionResponseProcedure true true true true true = true := rfl
example : followsPollutionResponseProcedure true true true true false = false := rfl
example : followsPollutionResponseProcedure true true false false false = true := rfl
example : followsPollutionResponseProcedure true false false false false = false := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市机动车和非道路移动机械排放污染防治条例»
