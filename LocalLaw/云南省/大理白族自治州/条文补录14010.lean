import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第一条（节选）　为了保护和改善乡村人居环境，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合大理白族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aa0fa60bb8b3_1 : Rule :=
  ⟨["保护和改善乡村人居环境", "推进生态文明建设"], some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规", some "结合大理白族自治州（以下简称自治州）实际"⟩
theorem rule_aa0fa60bb8b3_1 (e : Review) :
    linked check_aa0fa60bb8b3_1 e = true ↔ e.sameVersion = true ∧ check_aa0fa60bb8b3_1.goals ≠ [] ∧
      (∀ g ∈ check_aa0fa60bb8b3_1.goals, e.supported g = true) ∧
      (∀ s, check_aa0fa60bb8b3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa0fa60bb8b3_1.background = some s → e.identified s = true) :=
  linked_iff check_aa0fa60bb8b3_1 e
set_option maxRecDepth 4096 in
example : tests check_aa0fa60bb8b3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第一条（节选）　为了加强剑川县历史文化名城（以下简称名城）保护管理，弘扬历史文化、延续历史文脉，推动城乡建设高质量发展，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5fc6dee5a2ec_1 : Rule :=
  ⟨["加强剑川县历史文化名城（以下简称名城）保护管理", "弘扬历史文化、延续历史文脉", "推动城乡建设高质量发展"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规", some "结合实际"⟩
theorem rule_5fc6dee5a2ec_1 (e : Review) :
    linked check_5fc6dee5a2ec_1 e = true ↔ e.sameVersion = true ∧ check_5fc6dee5a2ec_1.goals ≠ [] ∧
      (∀ g ∈ check_5fc6dee5a2ec_1.goals, e.supported g = true) ∧
      (∀ s, check_5fc6dee5a2ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5fc6dee5a2ec_1.background = some s → e.identified s = true) :=
  linked_iff check_5fc6dee5a2ec_1 e
set_option maxRecDepth 4096 in
example : tests check_5fc6dee5a2ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第一条（节选）　为了规范民宿经营活动，保障经营者与消费者合法权益，促进民宿产业持续健康发展，根据有关法律、法规，结合大理白族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_49f3d306932f_1 : Rule :=
  ⟨["规范民宿经营活动", "保障经营者与消费者合法权益", "促进民宿产业持续健康发展"], some "根据有关法律、法规", some "结合大理白族自治州（以下简称自治州）实际"⟩
theorem rule_49f3d306932f_1 (e : Review) :
    linked check_49f3d306932f_1 e = true ↔ e.sameVersion = true ∧ check_49f3d306932f_1.goals ≠ [] ∧
      (∀ g ∈ check_49f3d306932f_1.goals, e.supported g = true) ∧
      (∀ s, check_49f3d306932f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_49f3d306932f_1.background = some s → e.identified s = true) :=
  linked_iff check_49f3d306932f_1 e
set_option maxRecDepth 4096 in
example : tests check_49f3d306932f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，继承和弘扬各民族优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规，结合大理白族自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c2540e3171f2_1 : Rule :=
  ⟨["加强对非物质文化遗产的保护", "继承和弘扬各民族优秀传统文化", "促进社会主义精神文明建设"], some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规", some "结合大理白族自治州实际"⟩
theorem rule_c2540e3171f2_1 (e : Review) :
    linked check_c2540e3171f2_1 e = true ↔ e.sameVersion = true ∧ check_c2540e3171f2_1.goals ≠ [] ∧
      (∀ g ∈ check_c2540e3171f2_1.goals, e.supported g = true) ∧
      (∀ s, check_c2540e3171f2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2540e3171f2_1.background = some s → e.identified s = true) :=
  linked_iff check_c2540e3171f2_1 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
