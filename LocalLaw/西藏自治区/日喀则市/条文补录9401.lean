import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十九条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_64f67de40245_39 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_64f67de40245_39 (e : Evidence) :
    review check_64f67de40245_39 e = success check_64f67de40245_39.mode ↔
    e.scope check_64f67de40245_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_64f67de40245_39.authority = .yes ∧ e.version check_64f67de40245_39.authority = .yes ∧
    route check_64f67de40245_39 e = .yes ∧ e.performed check_64f67de40245_39.act = .yes ∧
    e.conformity check_64f67de40245_39.authority check_64f67de40245_39.act = .yes :=
  success_iff check_64f67de40245_39 e
example : tests check_64f67de40245_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二十四条（节选）　大型户外广告的设置，应当征得城市管理主管部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_1dd3474418d0_24 : Rule :=
  ⟨"大型户外广告的设置，应当征得城市管理主管部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_1dd3474418d0_24 (e : Evidence) :
    review check_1dd3474418d0_24 e = success check_1dd3474418d0_24.mode ↔
    e.scope check_1dd3474418d0_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1dd3474418d0_24.authority = .yes ∧ e.version check_1dd3474418d0_24.authority = .yes ∧
    route check_1dd3474418d0_24 e = .yes ∧ e.performed check_1dd3474418d0_24.act = .yes ∧
    e.conformity check_1dd3474418d0_24.authority check_1dd3474418d0_24.act = .yes :=
  success_iff check_1dd3474418d0_24 e
example : tests check_1dd3474418d0_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三十一条（节选）　维修、清理、疏通排水管道、沟渠，维修、更换路灯、电线杆等市政公用设施，城市绿化作业等产生的废物，应当按照规定及时清除。
按明文援引核对办理
-/
def check_1dd3474418d0_31 : Rule :=
  ⟨"维修、清理、疏通排水管道、沟渠，维修、更换路灯、电线杆等市政公用设施，城市绿化作业等产生的废物，应当", "按照", "规定", "及时清除", .direct⟩
theorem rule_1dd3474418d0_31 (e : Evidence) :
    review check_1dd3474418d0_31 e = success check_1dd3474418d0_31.mode ↔
    e.scope check_1dd3474418d0_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1dd3474418d0_31.authority = .yes ∧ e.version check_1dd3474418d0_31.authority = .yes ∧
    route check_1dd3474418d0_31 e = .yes ∧ e.performed check_1dd3474418d0_31.act = .yes ∧
    e.conformity check_1dd3474418d0_31.authority check_1dd3474418d0_31.act = .yes :=
  success_iff check_1dd3474418d0_31 e
example : tests check_1dd3474418d0_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
