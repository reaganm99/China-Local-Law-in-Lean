import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第十九条（节选）　对见义勇为人员按照有关规定予以奖励和保障。
按明文援引核对办理
-/
def check_e77ecc27275b_19 : Rule :=
  ⟨"对见义勇为人员", "按照", "有关规定", "予以奖励和保障", .direct⟩
theorem rule_e77ecc27275b_19 (e : Evidence) :
    review check_e77ecc27275b_19 e = success check_e77ecc27275b_19.mode ↔
    e.scope check_e77ecc27275b_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e77ecc27275b_19.authority = .yes ∧ e.version check_e77ecc27275b_19.authority = .yes ∧
    route check_e77ecc27275b_19 e = .yes ∧ e.performed check_e77ecc27275b_19.act = .yes ∧
    e.conformity check_e77ecc27275b_19.authority check_e77ecc27275b_19.act = .yes :=
  success_iff check_e77ecc27275b_19 e
example : tests check_e77ecc27275b_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十五条（节选）　经依法确定为国家公园、自然保护区、海洋公园、水产种质资源保护区、海洋特别保护区、饮用水水源保护区、湿地公园的，依照有关法律、法规的规定进行保护和管理。
按明文援引核对办理
-/
def check_1613ce2759a8_15 : Rule :=
  ⟨"经依法确定为国家公园、自然保护区、海洋公园、水产种质资源保护区、海洋特别保护区、饮用水水源保护区、湿地公园的，", "依照", "有关法律、法规的规定", "进行保护和管理", .direct⟩
theorem rule_1613ce2759a8_15 (e : Evidence) :
    review check_1613ce2759a8_15 e = success check_1613ce2759a8_15.mode ↔
    e.scope check_1613ce2759a8_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1613ce2759a8_15.authority = .yes ∧ e.version check_1613ce2759a8_15.authority = .yes ∧
    route check_1613ce2759a8_15 e = .yes ∧ e.performed check_1613ce2759a8_15.act = .yes ∧
    e.conformity check_1613ce2759a8_15.authority check_1613ce2759a8_15.act = .yes :=
  success_iff check_1613ce2759a8_15 e
example : tests check_1613ce2759a8_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
