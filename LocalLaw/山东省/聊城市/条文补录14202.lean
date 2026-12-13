import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民人身安全和健康，维护社会公共秩序，改善城乡环境卫生，建设文明和谐城市，根据有关法律、法规和实际管理需要，制定本条例。
制定目的与明列依据核对
-/
def check_9ff6b7dfdd39_1 : Rule :=
  ⟨["规范养犬行为", "加强养犬管理", "保障公民人身安全和健康", "维护社会公共秩序", "改善城乡环境卫生", "建设文明和谐城市"], some "根据有关法律、法规和实际管理需要", none⟩
theorem rule_9ff6b7dfdd39_1 (e : Review) :
    linked check_9ff6b7dfdd39_1 e = true ↔ e.sameVersion = true ∧ check_9ff6b7dfdd39_1.goals ≠ [] ∧
      (∀ g ∈ check_9ff6b7dfdd39_1.goals, e.supported g = true) ∧
      (∀ s, check_9ff6b7dfdd39_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ff6b7dfdd39_1.background = some s → e.identified s = true) :=
  linked_iff check_9ff6b7dfdd39_1 e
set_option maxRecDepth 4096 in
example : tests check_9ff6b7dfdd39_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
