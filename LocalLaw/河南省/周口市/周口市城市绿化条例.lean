import Std

/- 《周口市城市绿化条例》
周口市人民代表大会常务委员会 · 索引公布日 2019-11-05，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
-/

namespace LocalLaw.«河南省».«周口市».«周口市城市绿化条例»

/- 原文
第二十九条　有绿地保护和管理责任的单位或者个人，应当按照绿化养护技术规范对城市绿地进行养护管理，加强绿地植物养护、卫生清洁、设施维护和病虫害防治等，保持绿地功能完整和设施完好。
-/

/- 负有城市绿地保护管理责任的单位和个人。按技术规范管理，落实植物养护、清洁、设施维护和病虫害防治，并保证绿地功能及设施状态。 -/
def urbanGreenSpaceCare (responsible standards plants cleaning maintenance pestControl
    completeFunction intactFacilities : Bool) : Prop :=
  responsible = true →
    standards = true ∧ plants = true ∧ cleaning = true ∧ maintenance = true ∧
      pestControl = true ∧ completeFunction = true ∧ intactFacilities = true

theorem responsibleGreenSpaceCarePreservesFunctionAndFacilities
    {responsible standards plants cleaning maintenance pestControl completeFunction intactFacilities : Bool}
    (h : urbanGreenSpaceCare responsible standards plants cleaning maintenance pestControl
      completeFunction intactFacilities) (hr : responsible = true) :
    completeFunction = true ∧ intactFacilities = true :=
  (h hr).2.2.2.2.2

example : urbanGreenSpaceCare true true true true true true true true := by
  unfold urbanGreenSpaceCare
  decide
example : ¬ urbanGreenSpaceCare true true true true true true true false := by
  unfold urbanGreenSpaceCare
  decide

end LocalLaw.«河南省».«周口市».«周口市城市绿化条例»
