import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第四十五条（节选）　世界文化遗产丽江古城的城市管理活动按照丽江古城保护的有关规定执行。
按明文援引核对办理
-/
def check_66e083786c55_45 : Rule :=
  ⟨"世界文化遗产丽江古城的城市管理活动", "按照", "丽江古城保护的有关规定", "执行", .direct⟩
theorem rule_66e083786c55_45 (e : Evidence) :
    review check_66e083786c55_45 e = success check_66e083786c55_45.mode ↔
    e.scope check_66e083786c55_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_66e083786c55_45.authority = .yes ∧ e.version check_66e083786c55_45.authority = .yes ∧
    route check_66e083786c55_45 e = .yes ∧ e.performed check_66e083786c55_45.act = .yes ∧
    e.conformity check_66e083786c55_45.authority check_66e083786c55_45.act = .yes :=
  success_iff check_66e083786c55_45 e
example : tests check_66e083786c55_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十四条（节选）　弘扬见义勇为精神，尊重和保护见义勇为人员，完善见义勇为人员权益保障的政策措施，按照有关规定对见义勇为人员予以表彰和奖励。
按明文援引核对办理
-/
def check_7e89b130f6b0_14 : Rule :=
  ⟨"弘扬见义勇为精神，尊重和保护见义勇为人员，完善见义勇为人员权益保障的政策措施，", "按照", "有关规定", "对见义勇为人员予以表彰和奖励", .direct⟩
theorem rule_7e89b130f6b0_14 (e : Evidence) :
    review check_7e89b130f6b0_14 e = success check_7e89b130f6b0_14.mode ↔
    e.scope check_7e89b130f6b0_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e89b130f6b0_14.authority = .yes ∧ e.version check_7e89b130f6b0_14.authority = .yes ∧
    route check_7e89b130f6b0_14 e = .yes ∧ e.performed check_7e89b130f6b0_14.act = .yes ∧
    e.conformity check_7e89b130f6b0_14.authority check_7e89b130f6b0_14.act = .yes :=
  success_iff check_7e89b130f6b0_14 e
example : tests check_7e89b130f6b0_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
