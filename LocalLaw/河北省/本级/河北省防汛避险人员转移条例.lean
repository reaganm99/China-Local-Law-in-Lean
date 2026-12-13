import Std

/- 《河北省防汛避险人员转移条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-26
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
-/

namespace LocalLaw.«河北省».«本级».«河北省防汛避险人员转移条例»

/- 原文
第三十一条　灾害危险消除后，县级人民政府应当组织有关部门、乡镇人民政府、街道办事处、村民委员会、居民委员会开展灾后安全评估；在安全隐患排除后，应当有序组织转移人员返回，并做好返回区域环境清理和卫生防疫等工作。
灾害救助、征收征用、损失补偿和灾后重建按照国家和本省有关规定执行。
-/

/- 第一款灾后评估及返回。危险消除触发评估义务；组织返回及配套工作的阶段另以排除隐患为条件。 -/
def countyAssessmentRequired (dangerEnded : Bool) : Bool :=
  dangerEnded

def countyReturnRequired (dangerEnded hazardsRemoved : Bool) : Bool :=
  dangerEnded && hazardsRemoved

theorem assessmentBeforeReturn :
    countyAssessmentRequired true = true ∧ countyReturnRequired true false = false := by
  decide

example : countyReturnRequired true true = true := by decide
example : countyAssessmentRequired false = false := by decide

/- 原文
第三十二条　各级人民政府及有关部门不按照规定履行职责的，由其上级行政机关责令改正；有下列情形之一，根据情节轻重对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不执行防汛避险人员转移命令的；
（二）妨碍、阻挠防汛避险人员转移工作实施的；
（三）未及时组织防汛避险人员转移造成不良后果的；
（四）截留、挪用、私分或者变相私分防汛避险人员转移安置资金、物资的；
（五）虚报、瞒报防汛避险人员转移情况的；
（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
在防汛避险人员转移工作中已经履职尽责且决策内容符合客观规律、人民利益，但仍出现意外或者其他问题的，可以对有关单位和个人不作负面评价，免于追究相关责任。
-/

/- 第二款行政责任豁免的适用条件。履职尽责、决策符合客观规律和人民利益、仍出现意外或者其他问题时，可以免于追究相关责任。 -/
def exemptionAvailable (dutiesFulfilled followsObjectiveLaws servesPublicInterest issueArose : Bool) : Bool :=
  dutiesFulfilled && followsObjectiveLaws && servesPublicInterest && issueArose

theorem publicInterestRequiredForDiscretion :
    exemptionAvailable true true false true = false := by
  decide

example : exemptionAvailable true true true true = true := by decide
example : exemptionAvailable false true true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省防汛避险人员转移条例»
