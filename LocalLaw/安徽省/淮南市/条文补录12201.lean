import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第一条（节选）　为了规范城市建设档案管理，加强城市建设档案的收集、整理工作，有效地保护和利用城市建设档案，根据《中华人民共和国档案法》、国务院《建设工程质量管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_55060b2510ec_1 : Rule :=
  ⟨["规范城市建设档案管理", "加强城市建设档案的收集、整理工作", "有效地保护和利用城市建设档案"], some "根据《中华人民共和国档案法》、国务院《建设工程质量管理条例》和其他有关法律、法规", some "结合本市实际"⟩
theorem rule_55060b2510ec_1 (e : Review) :
    linked check_55060b2510ec_1 e = true ↔ e.sameVersion = true ∧ check_55060b2510ec_1.goals ≠ [] ∧
      (∀ g ∈ check_55060b2510ec_1.goals, e.supported g = true) ∧
      (∀ s, check_55060b2510ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55060b2510ec_1.background = some s → e.identified s = true) :=
  linked_iff check_55060b2510ec_1 e
set_option maxRecDepth 4096 in
example : tests check_55060b2510ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第一条（节选）　为了促进城市绿化事业高质量发展，改善城市生态环境，美化生活环境，建设绿色生态宜居城市，根据国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_108a9d5d5014_1 : Rule :=
  ⟨["促进城市绿化事业高质量发展", "改善城市生态环境", "美化生活环境", "建设绿色生态宜居城市"], some "根据国务院《城市绿化条例》和有关法律、行政法规", some "结合本市实际"⟩
theorem rule_108a9d5d5014_1 (e : Review) :
    linked check_108a9d5d5014_1 e = true ↔ e.sameVersion = true ∧ check_108a9d5d5014_1.goals ≠ [] ∧
      (∀ g ∈ check_108a9d5d5014_1.goals, e.supported g = true) ∧
      (∀ s, check_108a9d5d5014_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_108a9d5d5014_1.background = some s → e.identified s = true) :=
  linked_iff check_108a9d5d5014_1 e
set_option maxRecDepth 4096 in
example : tests check_108a9d5d5014_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
