import Std

/- 《昌吉回族自治州优质农产品生产条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2021-06-29，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州优质农产品生产条例»

/- 原文
第六条　自治州、县（市）农业农村、林业和草原主管部门应当与市场监督、生态环境、自然资源、水利等主管部门建立联席会议制度，定期召开会议，研究解决优质农产品生产中的相关问题。
-/

/- 部门联席会议制度。自治州、县（市）主管部门须与相关主管部门建立联席会议制度、定期开会并研究解决相关问题。 -/
def article6CoordinationSatisfied (jointSystem regularMeetings addressesIssues : Bool) : Bool :=
  jointSystem && regularMeetings && addressesIssues

theorem regular_meetings_required (regular : Bool) :
    article6CoordinationSatisfied true regular true = regular := by
  simp [article6CoordinationSatisfied]

example : article6CoordinationSatisfied true true true = true := by decide
example : article6CoordinationSatisfied true false true = false := by decide

/- 原文
第七条　任何单位和个人都有权对优质农产品生产中的违法行为进行劝阻、投诉和举报。
农业农村、林业和草原主管部门应当公布举报电话、投诉网站等，接受举报、投诉，并及时进行处理。
-/

/- 违法行为举报、投诉渠道及处理。主管部门须公布举报电话、投诉网站等，接受举报、投诉并及时处理。 -/
def article7IntakeSatisfied (channelsPublished reportsAccepted complaintsAccepted
    handledPromptly : Bool) : Bool :=
  channelsPublished && reportsAccepted && complaintsAccepted && handledPromptly

theorem intake_requires_timely_handling (prompt : Bool) :
    article7IntakeSatisfied true true true prompt = prompt := by
  simp [article7IntakeSatisfied]

example : article7IntakeSatisfied true true true true = true := by decide
example : article7IntakeSatisfied true true true false = false := by decide
example : article7IntakeSatisfied true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州优质农产品生产条例»
