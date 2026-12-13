import Std

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-06-01，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市库布其沙漠毛乌素沙地治理条例»

/- 原文
第十九条　农牧民在其承包经营的土地上进行沙漠沙地治理，可以自愿向所在旗区人民政府林业草原行政主管部门提出申请纳入国家林草生态建设项目范围，经审核符合条件的，按照有关技术要求自主建设治理项目。完成治理任务后验收合格的，纳入国家林草生态建设项目，兑付项目建设资金。
-/

/- 项目纳入及资金兑付。在本人承包经营土地上，农牧民自愿向所在旗区申请，经审核符合条件、完成任务并验收合格后，纳入项目并兑付资金。 -/
def fundingRoute (ownContract voluntaryLocalApplication eligible completed accepted : Bool) : Bool :=
  ownContract && voluntaryLocalApplication && eligible && completed && accepted

theorem funding_requires_completion_and_acceptance (a b c completed accepted : Bool)
    (h : fundingRoute a b c completed accepted = true) :
    completed = true ∧ accepted = true := by
  cases completed <;> cases accepted <;> simp_all [fundingRoute]

example : fundingRoute true true true true true = true := by decide
example : fundingRoute true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市库布其沙漠毛乌素沙地治理条例»
