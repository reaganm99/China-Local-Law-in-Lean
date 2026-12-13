import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
原文节选
第一条（节选）　本规定所称公筷公勺，是指用于分取菜点的筷子勺子及其它具备公用功能的分餐工具。
术语与末尾属类同一对象核对
-/
def check_d3f8e51faa1d_1 : Rule :=
  ⟨"公筷公勺", "用于分取菜点的筷子勺子及其它具备公用功能", "分餐工具", none⟩
theorem rule_d3f8e51faa1d_1 (e : Evidence) :
    positive (review check_d3f8e51faa1d_1 e) ↔ confirmed check_d3f8e51faa1d_1 e :=
  positive_iff check_d3f8e51faa1d_1 e
example : tests check_d3f8e51faa1d_1 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第三条（节选）　本条例所称木拱廊桥，是指采用木拱桥传统营造技艺建造，设有廊屋的，具有历史、文化、艺术、科学价值的木拱桥。
术语与末尾属类同一对象核对
-/
def check_1f7454a102f4_3 : Rule :=
  ⟨"木拱廊桥", "采用木拱桥传统营造技艺建造，设有廊屋的，具有历史、文化、艺术、科学价值", "木拱桥", none⟩
theorem rule_1f7454a102f4_3 (e : Evidence) :
    positive (review check_1f7454a102f4_3 e) ↔ confirmed check_1f7454a102f4_3 e :=
  positive_iff check_1f7454a102f4_3 e
example : tests check_1f7454a102f4_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动力或者电驱动功能，符合强制性国家标准的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_1663955cf742_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动力或者电驱动功能，符合强制性国家标准", "两轮自行车", none⟩
theorem rule_1663955cf742_3 (e : Evidence) :
    positive (review check_1663955cf742_3 e) ↔ confirmed check_1663955cf742_3 e :=
  positive_iff check_1663955cf742_3 e
example : tests check_1663955cf742_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
