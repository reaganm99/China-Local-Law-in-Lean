import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护社会公共秩序和市容环境，建设文明和谐城市，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bac08cd5f46c_1 : Rule :=
  ⟨["加强养犬管理", "规范养犬行为", "保障公民身体健康和人身安全", "维护社会公共秩序和市容环境", "建设文明和谐城市"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_bac08cd5f46c_1 (e : Review) :
    linked check_bac08cd5f46c_1 e = true ↔ e.sameVersion = true ∧ check_bac08cd5f46c_1.goals ≠ [] ∧
      (∀ g ∈ check_bac08cd5f46c_1.goals, e.supported g = true) ∧
      (∀ s, check_bac08cd5f46c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bac08cd5f46c_1.background = some s → e.identified s = true) :=
  linked_iff check_bac08cd5f46c_1 e
set_option maxRecDepth 4096 in
example : tests check_bac08cd5f46c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第一条（节选）　为了加强城市管理，提高公共服务水平，建设文明、和谐、生态、宜居城市，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ee8032f9c823_1 : Rule :=
  ⟨["加强城市管理", "提高公共服务水平", "建设文明、和谐、生态、宜居城市"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_ee8032f9c823_1 (e : Review) :
    linked check_ee8032f9c823_1 e = true ↔ e.sameVersion = true ∧ check_ee8032f9c823_1.goals ≠ [] ∧
      (∀ g ∈ check_ee8032f9c823_1.goals, e.supported g = true) ∧
      (∀ s, check_ee8032f9c823_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ee8032f9c823_1.background = some s → e.identified s = true) :=
  linked_iff check_ee8032f9c823_1 e
set_option maxRecDepth 4096 in
example : tests check_ee8032f9c823_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_79ab1049284c_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "促进文明行为", "提升公民文明素养和社会文明程度"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_79ab1049284c_1 (e : Review) :
    linked check_79ab1049284c_1 e = true ↔ e.sameVersion = true ∧ check_79ab1049284c_1.goals ≠ [] ∧
      (∀ g ∈ check_79ab1049284c_1.goals, e.supported g = true) ∧
      (∀ s, check_79ab1049284c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79ab1049284c_1.background = some s → e.identified s = true) :=
  linked_iff check_79ab1049284c_1 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
