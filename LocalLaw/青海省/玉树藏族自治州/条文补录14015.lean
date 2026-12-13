import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第一条（节选）　为了加强传统村落的保护，传承中华优秀传统文化，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等有关法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2523b0ec3d4b_1 : Rule :=
  ⟨["加强传统村落的保护", "传承中华优秀传统文化"], some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等有关法律、法规", some "结合本州实际"⟩
theorem rule_2523b0ec3d4b_1 (e : Review) :
    linked check_2523b0ec3d4b_1 e = true ↔ e.sameVersion = true ∧ check_2523b0ec3d4b_1.goals ≠ [] ∧
      (∀ g ∈ check_2523b0ec3d4b_1.goals, e.supported g = true) ∧
      (∀ s, check_2523b0ec3d4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2523b0ec3d4b_1.background = some s → e.identified s = true) :=
  linked_iff check_2523b0ec3d4b_1 e
set_option maxRecDepth 4096 in
example : tests check_2523b0ec3d4b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第一条（节选）　为了促进国际生态旅游目的地建设，根据《中华人民共和国旅游法》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_767f05af29a5_1 : Rule :=
  ⟨["促进国际生态旅游目的地建设"], some "根据《中华人民共和国旅游法》等法律、法规", some "结合本州实际"⟩
theorem rule_767f05af29a5_1 (e : Review) :
    linked check_767f05af29a5_1 e = true ↔ e.sameVersion = true ∧ check_767f05af29a5_1.goals ≠ [] ∧
      (∀ g ∈ check_767f05af29a5_1.goals, e.supported g = true) ∧
      (∀ s, check_767f05af29a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_767f05af29a5_1.background = some s → e.identified s = true) :=
  linked_iff check_767f05af29a5_1 e
set_option maxRecDepth 4096 in
example : tests check_767f05af29a5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第一条（节选）　为了加强城镇管理，提升公共服务水平，创建整洁舒适、安全有序、文明和谐、生态良好、美丽宜居的城镇环境，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_925c3ed63582_1 : Rule :=
  ⟨["加强城镇管理", "提升公共服务水平", "创建整洁舒适、安全有序、文明和谐、生态良好、美丽宜居的城镇环境"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_925c3ed63582_1 (e : Review) :
    linked check_925c3ed63582_1 e = true ↔ e.sameVersion = true ∧ check_925c3ed63582_1.goals ≠ [] ∧
      (∀ g ∈ check_925c3ed63582_1.goals, e.supported g = true) ∧
      (∀ s, check_925c3ed63582_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_925c3ed63582_1.background = some s → e.identified s = true) :=
  linked_iff check_925c3ed63582_1 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第一条（节选）　为了推进无废城市建设，保护青藏高原区域生态环境，筑牢三江源国家生态安全屏障，推动绿色低碳发展，全面推进美丽玉树建设，打造生态文明高地，加快实现人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》、《青海省国家生态文明高地建设条例》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6fea64d53765_1 : Rule :=
  ⟨["推进无废城市建设", "保护青藏高原区域生态环境", "筑牢三江源国家生态安全屏障", "推动绿色低碳发展", "全面推进美丽玉树建设", "打造生态文明高地", "加快实现人与自然和谐共生的现代化"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》、《青海省国家生态文明高地建设条例》等法律、法规", some "结合本州实际"⟩
theorem rule_6fea64d53765_1 (e : Review) :
    linked check_6fea64d53765_1 e = true ↔ e.sameVersion = true ∧ check_6fea64d53765_1.goals ≠ [] ∧
      (∀ g ∈ check_6fea64d53765_1.goals, e.supported g = true) ∧
      (∀ s, check_6fea64d53765_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6fea64d53765_1.background = some s → e.identified s = true) :=
  linked_iff check_6fea64d53765_1 e
set_option maxRecDepth 4096 in
example : tests check_6fea64d53765_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第一条（节选）　为了加强水资源的保护，维护水生态安全，促进水生态文明建设，实现人与自然和谐共生，根据《中华人民共和国水法》《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5548bee23828_1 : Rule :=
  ⟨["加强水资源的保护", "维护水生态安全", "促进水生态文明建设", "实现人与自然和谐共生"], some "根据《中华人民共和国水法》《中华人民共和国青藏高原生态保护法》等法律、行政法规", some "结合本州实际"⟩
theorem rule_5548bee23828_1 (e : Review) :
    linked check_5548bee23828_1 e = true ↔ e.sameVersion = true ∧ check_5548bee23828_1.goals ≠ [] ∧
      (∀ g ∈ check_5548bee23828_1.goals, e.supported g = true) ∧
      (∀ s, check_5548bee23828_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5548bee23828_1.background = some s → e.identified s = true) :=
  linked_iff check_5548bee23828_1 e
set_option maxRecDepth 4096 in
example : tests check_5548bee23828_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
