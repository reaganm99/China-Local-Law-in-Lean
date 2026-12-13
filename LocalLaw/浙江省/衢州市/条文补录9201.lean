import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第四十二条（节选）　本条例所称乡村风貌，是指由自然环境、建筑群落、建筑单体、建筑形态、外观色彩等要素相互协调、有机融合，并遵循当地自然山水格局，体现历史和地域文化特色的乡村形象。
术语与末尾属类同一对象核对
-/
def check_b7005fb61a04_42 : Rule :=
  ⟨"乡村风貌", "由自然环境、建筑群落、建筑单体、建筑形态、外观色彩等要素相互协调、有机融合，并遵循当地自然山水格局，体现历史和地域文化特色", "乡村形象", none⟩
theorem rule_b7005fb61a04_42 (e : Evidence) :
    positive (review check_b7005fb61a04_42 e) ↔ confirmed check_b7005fb61a04_42 e :=
  positive_iff check_b7005fb61a04_42 e
example : tests check_b7005fb61a04_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三条（节选）　本规定所称电动自行车，是指以车载蓄电池作为辅助能源，具备脚踏骑行功能和电助动或者电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_1fa2ea23285b_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，具备脚踏骑行功能和电助动或者电驱动功能", "两轮自行车", none⟩
theorem rule_1fa2ea23285b_3 (e : Evidence) :
    positive (review check_1fa2ea23285b_3 e) ↔ confirmed check_1fa2ea23285b_3 e :=
  positive_iff check_1fa2ea23285b_3 e
example : tests check_1fa2ea23285b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
