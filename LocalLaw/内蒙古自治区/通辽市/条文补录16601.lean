import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第一条（节选）　为了加强生态文明建设，科学开展沙化土地治理，推进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国防沙治沙法》等有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9fc27101db85_1 : Rule :=
  ⟨["加强生态文明建设，科学开展沙化土地治理，推进人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国防沙治沙法》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_9fc27101db85_1 (e : Review) :
    linked check_9fc27101db85_1 e = true ↔ e.sameVersion = true ∧ check_9fc27101db85_1.goals ≠ [] ∧
      (∀ g ∈ check_9fc27101db85_1.goals, e.supported g = true) ∧
      (∀ s, check_9fc27101db85_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9fc27101db85_1.background = some s → e.identified s = true) :=
  linked_iff check_9fc27101db85_1 e
set_option maxRecDepth 4096 in
example : tests check_9fc27101db85_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第一条（节选）　为了传承和弘扬中华优秀传统文化，加强蒙医正骨非物质文化遗产的保护，根据《中华人民共和国非物质文化遗产法》《中华人民共和国中医药法》《内蒙古自治区非物质文化遗产保护条例》《内蒙古自治区中医药条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_79a6c54cd685_1 : Rule :=
  ⟨["传承和弘扬中华优秀传统文化，加强蒙医正骨非物质文化遗产的保护"], some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国中医药法》《内蒙古自治区非物质文化遗产保护条例》《内蒙古自治区中医药条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_79a6c54cd685_1 (e : Review) :
    linked check_79a6c54cd685_1 e = true ↔ e.sameVersion = true ∧ check_79a6c54cd685_1.goals ≠ [] ∧
      (∀ g ∈ check_79a6c54cd685_1.goals, e.supported g = true) ∧
      (∀ s, check_79a6c54cd685_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79a6c54cd685_1.background = some s → e.identified s = true) :=
  linked_iff check_79a6c54cd685_1 e
set_option maxRecDepth 4096 in
example : tests check_79a6c54cd685_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第一条（节选）　为了传承和弘扬中华优秀传统文化，保护蒙药非物质文化遗产，促进蒙药事业发展，根据《中华人民共和国非物质文化遗产法》《中华人民共和国中医药法》《内蒙古自治区非物质文化遗产保护条例》《内蒙古自治区中医药条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_18d7ca693cf3_1 : Rule :=
  ⟨["传承和弘扬中华优秀传统文化，保护蒙药非物质文化遗产，促进蒙药事业发展"], some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国中医药法》《内蒙古自治区非物质文化遗产保护条例》《内蒙古自治区中医药条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_18d7ca693cf3_1 (e : Review) :
    linked check_18d7ca693cf3_1 e = true ↔ e.sameVersion = true ∧ check_18d7ca693cf3_1.goals ≠ [] ∧
      (∀ g ∈ check_18d7ca693cf3_1.goals, e.supported g = true) ∧
      (∀ s, check_18d7ca693cf3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_18d7ca693cf3_1.background = some s → e.identified s = true) :=
  linked_iff check_18d7ca693cf3_1 e
set_option maxRecDepth 4096 in
example : tests check_18d7ca693cf3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
