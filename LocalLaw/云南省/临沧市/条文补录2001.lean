import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第六条（节选）　市、县（区）人民政府负责爱国卫生工作的机构，在本级人民政府领导下，统筹协调和监督指导本行政区域内的爱国卫生工作，并履行以下职责：（一）宣传、贯彻、实施爱国卫生工作相关法律法规及政策；（二）制定爱国卫生工作政策和计划，组织开展爱国卫生运动，研究解决爱国卫生工作重大事项；（三）建立监督考核机制，对爱国卫生工作进行监督、考核、评价和通报；（四）应当由其承担的其他职责。
清单职责适用
-/
def check_4811a425e0f0_6 : Rule := ⟨.responsibility, "市、县（区）人民政府负责爱国卫生工作的机构，在本级人民政府领导下，统筹协调和监督指导本行政区域内的爱国卫生工作，并履行以下职责：", ["宣传、贯彻、实施爱国卫生工作相关法律法规及政策", "制定爱国卫生工作政策和计划，组织开展爱国卫生运动，研究解决爱国卫生工作重大事项", "建立监督考核机制，对爱国卫生工作进行监督、考核、评价和通报", "应当由其承担的其他职责"]⟩
theorem rule_4811a425e0f0_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_4811a425e0f0_6.items[k]? = some s) (a : eligible e s) :
    review check_4811a425e0f0_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4811a425e0f0_6 e k s h a
example : tests check_4811a425e0f0_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
