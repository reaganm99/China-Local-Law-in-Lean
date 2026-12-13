import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第二十二条（节选）　广场、公园、停车场、车站、市场等露天公共场所，经营管理单位可以参照前款规定进行清扫保洁，防止扬尘污染。
按参照援引核对办理
-/
def check_d72094e7abe1_22 : Rule :=
  ⟨"广场、公园、停车场、车站、市场等露天公共场所，经营管理单位可以", "参照", "前款规定", "进行清扫保洁，防止扬尘污染", .analogous⟩
theorem rule_d72094e7abe1_22 (e : Evidence) :
    review check_d72094e7abe1_22 e = success check_d72094e7abe1_22.mode ↔
    e.scope check_d72094e7abe1_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d72094e7abe1_22.authority = .yes ∧ e.version check_d72094e7abe1_22.authority = .yes ∧
    route check_d72094e7abe1_22 e = .yes ∧ e.performed check_d72094e7abe1_22.act = .yes ∧
    e.conformity check_d72094e7abe1_22.authority check_d72094e7abe1_22.act = .yes :=
  success_iff check_d72094e7abe1_22 e
example : tests check_d72094e7abe1_22 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
