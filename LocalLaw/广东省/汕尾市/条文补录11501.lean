import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二条（节选）　本条例适用于本市行政区域内乡村绿美的规划、建设、保护、管理及其他相关活动，纳入城市绿地系统规划区域的除外。
适用范围的明文例外
-/
def check_2e46446fe4ad_2 : Rule :=
  ⟨"本条例适用于本市行政区域内乡村绿美的规划、建设、保护、管理及其他相关活动，纳入城市绿地系统规划区域的除外。", "本条例适用于本市行政区域内乡村绿美的规划、建设、保护、管理及其他相关活动", "纳入城市绿地系统规划区域的", .scope⟩
theorem rule_2e46446fe4ad_2 (e : Evidence) :
    (review check_2e46446fe4ad_2 e = .setAside ↔ e.generalCase check_2e46446fe4ad_2.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_2e46446fe4ad_2.exception = .yes) ∧
    (e.generalCase check_2e46446fe4ad_2.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_2e46446fe4ad_2.exception = .no → review check_2e46446fe4ad_2 e = active check_2e46446fe4ad_2 e) :=
  ⟨exception_iff check_2e46446fe4ad_2 e, ordinary check_2e46446fe4ad_2 e⟩
example : tests check_2e46446fe4ad_2 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .withinScope, .withinScope, .withinScope] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十条（节选）　企业公共信用信息应当依法公开，涉及国家秘密、商业秘密、个人隐私以及法律、法规另有规定的除外。
义务分支的明文例外
-/
def check_80f3ed62bca2_10 : Rule :=
  ⟨"企业公共信用信息应当依法公开，涉及国家秘密、商业秘密、个人隐私以及法律、法规另有规定的除外。", "企业公共信用信息应当依法公开", "涉及国家秘密、商业秘密、个人隐私以及法律、法规另有规定的", .duty⟩
theorem rule_80f3ed62bca2_10 (e : Evidence) :
    (review check_80f3ed62bca2_10 e = .setAside ↔ e.generalCase check_80f3ed62bca2_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_80f3ed62bca2_10.exception = .yes) ∧
    (e.generalCase check_80f3ed62bca2_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_80f3ed62bca2_10.exception = .no → review check_80f3ed62bca2_10 e = active check_80f3ed62bca2_10 e) :=
  ⟨exception_iff check_80f3ed62bca2_10 e, ordinary check_80f3ed62bca2_10 e⟩
example : tests check_80f3ed62bca2_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
