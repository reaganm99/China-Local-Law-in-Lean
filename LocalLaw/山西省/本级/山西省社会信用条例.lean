import Std

/- 《山西省社会信用条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
-/

namespace LocalLaw.«山西省».«本级».«山西省社会信用条例»

/- 原文
第三十二条　有关部门和单位应当根据失信行为的性质和对社会危害的严重程度，采取轻重适度的惩戒措施，但不得在法律、法规或者国家有关规定之外增设惩戒措施，不
得在法定惩戒标准上加重惩戒。
-/

/- 惩戒限度。惩戒须与行为性质和社会危害程度相称，有规定依据且不超出法定标准 -/
def creditPenaltyComplies (proportionate authorized exceedsStandard : Bool) : Bool :=
  proportionate && authorized && !exceedsStandard

theorem excessivePenaltyFails (proportionate authorized : Bool) :
    creditPenaltyComplies proportionate authorized true = false := by
  cases proportionate <;> cases authorized <;> rfl

example : creditPenaltyComplies true true false = true := by decide
example : creditPenaltyComplies true false false = false := by decide

/- 原文
第四十一条　公共信用信息提供单位、非公共信用信息
收集单位以及社会信用工作机构，应当将社会信用信息的异议受理情况和处理结果及时告知提出异议的信用主体。
信用主体有权知晓其社会信用信息的收集、共享及相关
使用、评价等情况，有权知晓自身信用报告载明的信息来源和变动理由。
-/

/- 第一款异议告知。应向提出异议的信用主体及时告知受理情况和处理结果 -/
def objectionNoticeComplies (timelyToObjector acceptanceStatus result : Bool) : Prop :=
  timelyToObjector = true ∧ acceptanceStatus = true ∧ result = true

theorem objectionNoticeIncludesBoth {timely status result : Bool}
    (h : objectionNoticeComplies timely status result) :
    status = true ∧ result = true :=
  h.2

example : objectionNoticeComplies true true true := by
  unfold objectionNoticeComplies
  decide
example : ¬ objectionNoticeComplies true true false := by
  unfold objectionNoticeComplies
  decide

end LocalLaw.«山西省».«本级».«山西省社会信用条例»
