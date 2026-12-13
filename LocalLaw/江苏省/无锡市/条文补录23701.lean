import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序
立法目的中相邻的多项目标
-/
def check_f5dd9a29fb18_1 : Rule :=
  ⟨["保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序"], none, none⟩
theorem rule_f5dd9a29fb18_1 (e : Review) :
    linked check_f5dd9a29fb18_1 e = true ↔ e.sameVersion = true ∧ check_f5dd9a29fb18_1.goals ≠ [] ∧
      (∀ g ∈ check_f5dd9a29fb18_1.goals, e.supported g = true) ∧
      (∀ s, check_f5dd9a29fb18_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f5dd9a29fb18_1.background = some s → e.identified s = true) :=
  linked_iff check_f5dd9a29fb18_1 e
set_option maxRecDepth 4096 in
example : tests check_f5dd9a29fb18_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第一条（节选）　为了动员和组织公民无偿献血，保证医疗临床用血需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_9dd445fd9ce9_1 : Rule :=
  ⟨["动员和组织公民无偿献血", "保证医疗临床用血需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_9dd445fd9ce9_1 (e : Review) :
    linked check_9dd445fd9ce9_1 e = true ↔ e.sameVersion = true ∧ check_9dd445fd9ce9_1.goals ≠ [] ∧
      (∀ g ∈ check_9dd445fd9ce9_1.goals, e.supported g = true) ∧
      (∀ s, check_9dd445fd9ce9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9dd445fd9ce9_1.background = some s → e.identified s = true) :=
  linked_iff check_9dd445fd9ce9_1 e
set_option maxRecDepth 4096 in
example : tests check_9dd445fd9ce9_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
