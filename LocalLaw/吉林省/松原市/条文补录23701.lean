import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第一条（节选）　预防和减少道路交通安全事故，保护公民、法人和其他组织的人身财产安全及其他合法权益
立法目的中相邻的多项目标
-/
def check_76077ec60450_1 : Rule :=
  ⟨["预防和减少道路交通安全事故", "保护公民、法人和其他组织的人身财产安全及其他合法权益"], none, none⟩
theorem rule_76077ec60450_1 (e : Review) :
    linked check_76077ec60450_1 e = true ↔ e.sameVersion = true ∧ check_76077ec60450_1.goals ≠ [] ∧
      (∀ g ∈ check_76077ec60450_1.goals, e.supported g = true) ∧
      (∀ s, check_76077ec60450_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76077ec60450_1.background = some s → e.identified s = true) :=
  linked_iff check_76077ec60450_1 e
set_option maxRecDepth 4096 in
example : tests check_76077ec60450_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第一条（节选）　为保障网络信息安全和社会公共利益，保护公民、法人和其他组织合法权益，促进网络文明健康发展
立法目的中相邻的多项目标
-/
def check_9cefe34b2d1a_1 : Rule :=
  ⟨["保障网络信息安全和社会公共利益", "保护公民、法人和其他组织合法权益", "促进网络文明健康发展"], none, none⟩
theorem rule_9cefe34b2d1a_1 (e : Review) :
    linked check_9cefe34b2d1a_1 e = true ↔ e.sameVersion = true ∧ check_9cefe34b2d1a_1.goals ≠ [] ∧
      (∀ g ∈ check_9cefe34b2d1a_1.goals, e.supported g = true) ∧
      (∀ s, check_9cefe34b2d1a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9cefe34b2d1a_1.background = some s → e.identified s = true) :=
  linked_iff check_9cefe34b2d1a_1 e
set_option maxRecDepth 4096 in
example : tests check_9cefe34b2d1a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
