import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第一条（节选）　为了保护和改善乡村人居环境，建设美丽宜居乡村，促进乡村全面振兴，根据有关法律、法规，结合迪庆藏族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9c91266d1792_1 : Rule :=
  ⟨["保护和改善乡村人居环境", "建设美丽宜居乡村", "促进乡村全面振兴"], some "根据有关法律、法规", some "结合迪庆藏族自治州（以下简称自治州）实际"⟩
theorem rule_9c91266d1792_1 (e : Review) :
    linked check_9c91266d1792_1 e = true ↔ e.sameVersion = true ∧ check_9c91266d1792_1.goals ≠ [] ∧
      (∀ g ∈ check_9c91266d1792_1.goals, e.supported g = true) ∧
      (∀ s, check_9c91266d1792_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c91266d1792_1.background = some s → e.identified s = true) :=
  linked_iff check_9c91266d1792_1 e
set_option maxRecDepth 4096 in
example : tests check_9c91266d1792_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第一条（节选）　为了加强古树名木的保护和管理，促进生态文明建设，推进绿色发展，根据《中华人民共和国森林法》《城市绿化条例》等有关法律法规，结合迪庆藏族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_20a2868f4a04_1 : Rule :=
  ⟨["加强古树名木的保护和管理", "促进生态文明建设", "推进绿色发展"], some "根据《中华人民共和国森林法》《城市绿化条例》等有关法律法规", some "结合迪庆藏族自治州（以下简称自治州）实际"⟩
theorem rule_20a2868f4a04_1 (e : Review) :
    linked check_20a2868f4a04_1 e = true ↔ e.sameVersion = true ∧ check_20a2868f4a04_1.goals ≠ [] ∧
      (∀ g ∈ check_20a2868f4a04_1.goals, e.supported g = true) ∧
      (∀ s, check_20a2868f4a04_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20a2868f4a04_1.background = some s → e.identified s = true) :=
  linked_iff check_20a2868f4a04_1 e
set_option maxRecDepth 4096 in
example : tests check_20a2868f4a04_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护、传承、利用和发展，继承和弘扬各民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5ec0b2def8e8_1 : Rule :=
  ⟨["加强对非物质文化遗产的保护、传承、利用和发展", "继承和弘扬各民族优秀传统文化"], some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规", some "结合本州实际"⟩
theorem rule_5ec0b2def8e8_1 (e : Review) :
    linked check_5ec0b2def8e8_1 e = true ↔ e.sameVersion = true ∧ check_5ec0b2def8e8_1.goals ≠ [] ∧
      (∀ g ∈ check_5ec0b2def8e8_1.goals, e.supported g = true) ∧
      (∀ s, check_5ec0b2def8e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5ec0b2def8e8_1.background = some s → e.identified s = true) :=
  linked_iff check_5ec0b2def8e8_1 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第一条（节选）　为了规范城市管理，提升城市公共服务水平，营造文明和谐、生态宜居、安全有序的藏区高原城市环境，根据有关法律法规，结合香格里拉市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1d9ccb0f1607_1 : Rule :=
  ⟨["规范城市管理", "提升城市公共服务水平", "营造文明和谐、生态宜居、安全有序的藏区高原城市环境"], some "根据有关法律法规", some "结合香格里拉市实际"⟩
theorem rule_1d9ccb0f1607_1 (e : Review) :
    linked check_1d9ccb0f1607_1 e = true ↔ e.sameVersion = true ∧ check_1d9ccb0f1607_1.goals ≠ [] ∧
      (∀ g ∈ check_1d9ccb0f1607_1.goals, e.supported g = true) ∧
      (∀ s, check_1d9ccb0f1607_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d9ccb0f1607_1.background = some s → e.identified s = true) :=
  linked_iff check_1d9ccb0f1607_1 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
