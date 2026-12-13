import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第一条（节选）　为了加强城乡环境卫生管理，创建整洁、有序、文明、美丽的城乡人居环境，根据有关法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6b0da92686d8_1 : Rule :=
  ⟨["加强城乡环境卫生管理", "创建整洁、有序、文明、美丽的城乡人居环境"], some "根据有关法律法规", some "结合本州实际"⟩
theorem rule_6b0da92686d8_1 (e : Review) :
    linked check_6b0da92686d8_1 e = true ↔ e.sameVersion = true ∧ check_6b0da92686d8_1.goals ≠ [] ∧
      (∀ g ∈ check_6b0da92686d8_1.goals, e.supported g = true) ∧
      (∀ s, check_6b0da92686d8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6b0da92686d8_1.background = some s → e.identified s = true) :=
  linked_iff check_6b0da92686d8_1 e
set_option maxRecDepth 4096 in
example : tests check_6b0da92686d8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第一条（节选）　为加强怒江美丽公路路域环境管理，实现路域环境道路美、环境美、乡村美、风光美、生活美的目标，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c75d590da3b6_1 : Rule :=
  ⟨["加强怒江美丽公路路域环境管理", "实现路域环境道路美、环境美、乡村美、风光美、生活美的目标"], some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等法律、行政法规", some "结合实际"⟩
theorem rule_c75d590da3b6_1 (e : Review) :
    linked check_c75d590da3b6_1 e = true ↔ e.sameVersion = true ∧ check_c75d590da3b6_1.goals ≠ [] ∧
      (∀ g ∈ check_c75d590da3b6_1.goals, e.supported g = true) ∧
      (∀ s, check_c75d590da3b6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c75d590da3b6_1.background = some s → e.identified s = true) :=
  linked_iff check_c75d590da3b6_1 e
set_option maxRecDepth 4096 in
example : tests check_c75d590da3b6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，倡导和促进公民文明行为，提升公民文明素质和全社会文明程度，助力怒江高质量发展，建设和谐幸福美丽新怒江，根据有关法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_52b1ad72c27d_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", "倡导和促进公民文明行为", "提升公民文明素质和全社会文明程度", "助力怒江高质量发展", "建设和谐幸福美丽新怒江"], some "根据有关法律、法规", some "结合本州实际"⟩
theorem rule_52b1ad72c27d_1 (e : Review) :
    linked check_52b1ad72c27d_1 e = true ↔ e.sameVersion = true ∧ check_52b1ad72c27d_1.goals ≠ [] ∧
      (∀ g ∈ check_52b1ad72c27d_1.goals, e.supported g = true) ∧
      (∀ s, check_52b1ad72c27d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52b1ad72c27d_1.background = some s → e.identified s = true) :=
  linked_iff check_52b1ad72c27d_1 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，传承和发展各民族优秀传统文化，弘扬社会主义核心价值观，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_008e04bcb31b_1 : Rule :=
  ⟨["加强对非物质文化遗产的保护", "传承和发展各民族优秀传统文化", "弘扬社会主义核心价值观"], some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规", some "结合本州实际"⟩
theorem rule_008e04bcb31b_1 (e : Review) :
    linked check_008e04bcb31b_1 e = true ↔ e.sameVersion = true ∧ check_008e04bcb31b_1.goals ≠ [] ∧
      (∀ g ∈ check_008e04bcb31b_1.goals, e.supported g = true) ∧
      (∀ s, check_008e04bcb31b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_008e04bcb31b_1.background = some s → e.identified s = true) :=
  linked_iff check_008e04bcb31b_1 e
set_option maxRecDepth 4096 in
example : tests check_008e04bcb31b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
