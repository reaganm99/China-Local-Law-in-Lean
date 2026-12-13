import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障我市经济社会可持续发展，根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_15edd20c3e19_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障我市经济社会可持续发展"], some "根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_15edd20c3e19_1 (e : Review) :
    linked check_15edd20c3e19_1 e = true ↔ e.sameVersion = true ∧ check_15edd20c3e19_1.goals ≠ [] ∧
      (∀ g ∈ check_15edd20c3e19_1.goals, e.supported g = true) ∧
      (∀ s, check_15edd20c3e19_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_15edd20c3e19_1.background = some s → e.identified s = true) :=
  linked_iff check_15edd20c3e19_1 e
set_option maxRecDepth 4096 in
example : tests check_15edd20c3e19_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第一条（节选）　为加强社会治安综合治理，保护公民的合法权益，维护社会秩序，保障改革开放和社会主义现代化建设的顺利进行，根据《中华人民共和国宪法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_6763d18b9d4d_1 : Rule :=
  ⟨["加强社会治安综合治理，保护公民的合法权益，维护社会秩序，保障改革开放和社会主义现代化建设的顺利进行"], some "根据《中华人民共和国宪法》和有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_6763d18b9d4d_1 (e : Review) :
    linked check_6763d18b9d4d_1 e = true ↔ e.sameVersion = true ∧ check_6763d18b9d4d_1.goals ≠ [] ∧
      (∀ g ∈ check_6763d18b9d4d_1.goals, e.supported g = true) ∧
      (∀ s, check_6763d18b9d4d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6763d18b9d4d_1.background = some s → e.identified s = true) :=
  linked_iff check_6763d18b9d4d_1 e
set_option maxRecDepth 4096 in
example : tests check_6763d18b9d4d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
