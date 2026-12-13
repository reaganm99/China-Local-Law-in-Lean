import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第一条（节选）　为了保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》等法律法规的有关规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e38eebb4a9e8_1 : Rule :=
  ⟨["保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》等法律法规的有关规定", some "结合本市实际"⟩
theorem rule_e38eebb4a9e8_1 (e : Review) :
    linked check_e38eebb4a9e8_1 e = true ↔ e.sameVersion = true ∧ check_e38eebb4a9e8_1.goals ≠ [] ∧
      (∀ g ∈ check_e38eebb4a9e8_1.goals, e.supported g = true) ∧
      (∀ s, check_e38eebb4a9e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e38eebb4a9e8_1.background = some s → e.identified s = true) :=
  linked_iff check_e38eebb4a9e8_1 e
set_option maxRecDepth 4096 in
example : tests check_e38eebb4a9e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第一条（节选）　为了加强对本溪市市树枫树的保护，促进依法管理和科学利用，推动生态立市、文旅兴市战略实施,突出“枫叶之都”特色，根据《中华人民共和国森林法》和有关法律、法规的规定，结合我市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3a9ad7149e42_1 : Rule :=
  ⟨["加强对本溪市市树枫树的保护", "促进依法管理和科学利用", "推动生态立市、文旅兴市战略实施", "突出“枫叶之都”特色"], some "根据《中华人民共和国森林法》和有关法律、法规的规定", some "结合我市实际"⟩
theorem rule_3a9ad7149e42_1 (e : Review) :
    linked check_3a9ad7149e42_1 e = true ↔ e.sameVersion = true ∧ check_3a9ad7149e42_1.goals ≠ [] ∧
      (∀ g ∈ check_3a9ad7149e42_1.goals, e.supported g = true) ∧
      (∀ s, check_3a9ad7149e42_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a9ad7149e42_1.background = some s → e.identified s = true) :=
  linked_iff check_3a9ad7149e42_1 e
set_option maxRecDepth 4096 in
example : tests check_3a9ad7149e42_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第一条（节选）　为加强本溪湖工业遗产群的保护利用，更好的留存历史，传承文明，进行爱国主义教育，展示近现代采煤冶铁先进技术，促进经济建设和旅游发展，根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》等法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_316188302870_1 : Rule :=
  ⟨["加强本溪湖工业遗产群的保护利用", "更好的留存历史", "传承文明", "进行爱国主义教育", "展示近现代采煤冶铁先进技术", "促进经济建设和旅游发展"], some "根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》等法律、法规", none⟩
theorem rule_316188302870_1 (e : Review) :
    linked check_316188302870_1 e = true ↔ e.sameVersion = true ∧ check_316188302870_1.goals ≠ [] ∧
      (∀ g ∈ check_316188302870_1.goals, e.supported g = true) ∧
      (∀ s, check_316188302870_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_316188302870_1.background = some s → e.identified s = true) :=
  linked_iff check_316188302870_1 e
set_option maxRecDepth 4096 in
example : tests check_316188302870_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
