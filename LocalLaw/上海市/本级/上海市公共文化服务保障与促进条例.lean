import Std

/- 《上海市公共文化服务保障与促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
-/

namespace LocalLaw.«上海市».«上海市公共文化服务保障与促进条例»

/- 原文
第二十二条　公共文化设施管理单位应当建立服务信息公示制度，通过其网站或者服务场所等途径向社会公开服务项目、服务内容、开放时间等服务信息。
公共文化设施临时停止开放或者更改开放时间的，除突发原因外，应当提前七日向社会公告。
文化等有关主管部门应当汇集公共文化设施服务信息，纳入本市"一网通办"平台，为公众提供查询服务。
-/

/- 第二款，临时调整的公告。临时停止开放或者更改开放时间，除突发原因外，应提前七日向社会公告。 -/
def noticeRequirementMet (temporarilyClosed hoursChanged suddenReason : Bool)
    (daysOfPublicNotice : Nat) : Bool :=
  !(temporarilyClosed || hoursChanged) || suddenReason || decide (7 ≤ daysOfPublicNotice)

theorem six_days_insufficient :
    noticeRequirementMet true false false 6 = false := by decide

example : noticeRequirementMet false true false 7 = true := by decide
example : noticeRequirementMet false true false 6 = false := by decide
example : noticeRequirementMet true false true 0 = true := by decide

end LocalLaw.«上海市».«上海市公共文化服务保障与促进条例»
