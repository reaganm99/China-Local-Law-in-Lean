import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第一条（节选）　为了规范城市地下综合管廊规划、建设、运营和维护，统筹各类市政管线敷设和管理，完善城市功能，集约节约利用地下空间，提高城市基础承载能力，促进城市经济和社会发展，建设和谐美丽城市，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_370a73ff2613_1 : Rule :=
  ⟨"规范城市地下综合管廊规划、建设、运营和维护，统筹各类市政管线敷设和管理，完善城市功能，集约节约利用地下空间，提高城市基础承载能力，促进城市经济和社会发展，建设和谐美丽城市", ["中华人民共和国城乡规划法", "中华人民共和国建筑法"], some "等有关法律、法规规定", "结合本市实际"⟩
theorem rule_370a73ff2613_1 (e : Point → Fact) :
    review check_370a73ff2613_1 e = .consistent ↔
    e (.aim check_370a73ff2613_1.purpose) = .yes ∧ e (.localFacts check_370a73ff2613_1.locality) = .yes ∧
    (∀ s ∈ check_370a73ff2613_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_370a73ff2613_1.general, e (.general s) = .yes) :=
  consistent_iff check_370a73ff2613_1 e
example : tests check_370a73ff2613_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第一条（节选）　为了加强城市山体保护，改善人居环境，凸显山地城市特色，促进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_32e302150251_1 : Rule :=
  ⟨"加强城市山体保护，改善人居环境，凸显山地城市特色，促进生态文明建设", ["中华人民共和国生态环境法典"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_32e302150251_1 (e : Point → Fact) :
    review check_32e302150251_1 e = .consistent ↔
    e (.aim check_32e302150251_1.purpose) = .yes ∧ e (.localFacts check_32e302150251_1.locality) = .yes ∧
    (∀ s ∈ check_32e302150251_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32e302150251_1.general, e (.general s) = .yes) :=
  consistent_iff check_32e302150251_1 e
example : tests check_32e302150251_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
