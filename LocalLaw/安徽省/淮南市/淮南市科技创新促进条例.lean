import Std

/- 《淮南市科技创新促进条例》
淮南市人民代表大会常务委员会 · 索引公布日 2019-10-21，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市科技创新促进条例»

/- 原文
第三条　本市以科技创新作为城市经济社会发展的主导战略，促进科技与经济的紧密结合，建立以政府为引导、企业为主体、市场为导向、产学研用相结合、全社会共同参与的科技创新体系。
-/

/- 科技创新体系的角色与协同。以政府引导、企业为主体、市场导向、产学研用结合及社会共同参与描述体系 -/
def innovationSystem (governmentGuided enterpriseLed marketOriented integrated societyParticipates : Bool) : Bool :=
  governmentGuided && enterpriseLed && marketOriented && integrated && societyParticipates

theorem innovationSystemAccepts : innovationSystem true true true true true = true := by decide

example : innovationSystem true true true true true = true := by decide
example : innovationSystem true false true true true = false := by decide

/- 原文
第十八条　对引进的高层次科技创新人才，市人民政府尊重本人意愿，优先安排其子女在公办学校就读；配偶工作安排保持原单位编制性质。
-/

/- 引进人才子女就学与配偶工作安排。对引进的高层次科技创新人才，子女公办就读尊重本人意愿并优先安排，配偶工作安排保持原编制性质 -/
def talentFamilyPlacement (recruitedHighLevel willing publicSchoolPriority staffingPreserved : Bool) : Bool :=
  recruitedHighLevel && willing && publicSchoolPriority && staffingPreserved

theorem talentFamilyPlacementAccepts : talentFamilyPlacement true true true true = true := by decide

example : talentFamilyPlacement true true true true = true := by decide
example : talentFamilyPlacement true true true false = false := by decide

/- 原文
第二十八条　本条例自2019年12月1日起施行,《淮南市科学技术资金投入与管理规定》同时废止。
— 2 —
-/

/- 施行日。达到2019年12月1日时，施行和旧规定废止两个时间事件同步到达；采用有效公历日期的年月日整数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def transitionReached (date : Nat) : Bool :=
  20191201 <= date

theorem transitionReachedAccepts : transitionReached 20191201 = true := by decide

example : transitionReached 20191201 = true := by decide
example : transitionReached 20191130 = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市科技创新促进条例»
