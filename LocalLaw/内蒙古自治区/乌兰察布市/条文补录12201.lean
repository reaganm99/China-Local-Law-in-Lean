import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第一条（节选）　为了加强岱海黄旗海（以下简称“两湖”）保护和管理，防止水体污染和面积减少，保护生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合乌兰察布市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2eef9ef52d6b_1 : Rule :=
  ⟨["加强岱海黄旗海（以下简称“两湖”）保护和管理", "防止水体污染和面积减少", "保护生态环境"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规", some "结合乌兰察布市实际"⟩
theorem rule_2eef9ef52d6b_1 (e : Review) :
    linked check_2eef9ef52d6b_1 e = true ↔ e.sameVersion = true ∧ check_2eef9ef52d6b_1.goals ≠ [] ∧
      (∀ g ∈ check_2eef9ef52d6b_1.goals, e.supported g = true) ∧
      (∀ s, check_2eef9ef52d6b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2eef9ef52d6b_1.background = some s → e.identified s = true) :=
  linked_iff check_2eef9ef52d6b_1 e
set_option maxRecDepth 4096 in
example : tests check_2eef9ef52d6b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
