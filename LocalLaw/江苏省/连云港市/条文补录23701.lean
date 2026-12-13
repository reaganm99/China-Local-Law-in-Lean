import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第一条（节选）　保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐宜居城市
立法目的中相邻的多项目标
-/
def check_16c8fa65eeb1_1 : Rule :=
  ⟨["保障公民健康和人身安全", "维护社会公共秩序和市容环境卫生", "建设文明和谐宜居城市"], none, none⟩
theorem rule_16c8fa65eeb1_1 (e : Review) :
    linked check_16c8fa65eeb1_1 e = true ↔ e.sameVersion = true ∧ check_16c8fa65eeb1_1.goals ≠ [] ∧
      (∀ g ∈ check_16c8fa65eeb1_1.goals, e.supported g = true) ∧
      (∀ s, check_16c8fa65eeb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16c8fa65eeb1_1.background = some s → e.identified s = true) :=
  linked_iff check_16c8fa65eeb1_1 e
set_option maxRecDepth 4096 in
example : tests check_16c8fa65eeb1_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第一条（节选）　为了保证医疗临床用血的需要和安全，保障献血者和用血者身体健康，弘扬社会主义核心价值观，推动献血事业健康发展
立法目的中相邻的多项目标
-/
def check_2a7c3c549887_1 : Rule :=
  ⟨["保证医疗临床用血的需要和安全", "保障献血者和用血者身体健康", "弘扬社会主义核心价值观", "推动献血事业健康发展"], none, none⟩
theorem rule_2a7c3c549887_1 (e : Review) :
    linked check_2a7c3c549887_1 e = true ↔ e.sameVersion = true ∧ check_2a7c3c549887_1.goals ≠ [] ∧
      (∀ g ∈ check_2a7c3c549887_1.goals, e.supported g = true) ∧
      (∀ s, check_2a7c3c549887_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a7c3c549887_1.background = some s → e.identified s = true) :=
  linked_iff check_2a7c3c549887_1 e
set_option maxRecDepth 4096 in
example : tests check_2a7c3c549887_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
