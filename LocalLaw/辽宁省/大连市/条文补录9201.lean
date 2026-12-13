import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五十七条（节选）　（一）历史城区，是指历史范围清楚、格局和风貌保存较为完整、需要保护的地区；
分项释义同一对象核对
-/
def check_2028b2c6187d_57 : Rule :=
  ⟨"历史城区", "历史范围清楚、格局和风貌保存较为完整、需要保护", "地区", none⟩
theorem rule_2028b2c6187d_57 (e : Evidence) :
    positive (review check_2028b2c6187d_57 e) ↔ confirmed check_2028b2c6187d_57 e :=
  positive_iff check_2028b2c6187d_57 e
example : tests check_2028b2c6187d_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十六条（节选）　城市照明设施，是指设置在道路、住宅区、广场、公园、游园和绿地等处的照明设施。
术语与末尾属类同一对象核对
-/
def check_ab2ca66d99b5_46 : Rule :=
  ⟨"城市照明设施", "设置在道路、住宅区、广场、公园、游园和绿地等处", "照明设施", none⟩
theorem rule_ab2ca66d99b5_46 (e : Evidence) :
    positive (review check_ab2ca66d99b5_46 e) ↔ confirmed check_ab2ca66d99b5_46 e :=
  positive_iff check_ab2ca66d99b5_46 e
example : tests check_ab2ca66d99b5_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第五十五条（节选）　（一）生活废弃物，是指人类在生活活动过程中产生的废物。
分项释义同一对象核对
-/
def check_48e1b85af5a7_55 : Rule :=
  ⟨"生活废弃物", "人类在生活活动过程中产生", "废物", none⟩
theorem rule_48e1b85af5a7_55 (e : Evidence) :
    positive (review check_48e1b85af5a7_55 e) ↔ confirmed check_48e1b85af5a7_55 e :=
  positive_iff check_48e1b85af5a7_55 e
example : tests check_48e1b85af5a7_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三条（节选）　本条例所称气象灾害，是指台风、暴雨（雪）、寒潮、大风、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等所造成的灾害。
术语与末尾属类同一对象核对
-/
def check_d349e684a890_3 : Rule :=
  ⟨"气象灾害", "台风、暴雨（雪）、寒潮、大风、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等所造成", "灾害", none⟩
theorem rule_d349e684a890_3 (e : Evidence) :
    positive (review check_d349e684a890_3 e) ↔ confirmed check_d349e684a890_3 e :=
  positive_iff check_d349e684a890_3 e
example : tests check_d349e684a890_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三条（节选）　本条例所称社会信用，是指自然人、法人和非法人组织（以下统称社会信用主体）履行法定义务、法定职责或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_d15e3820234d_3 : Rule :=
  ⟨"社会信用", "自然人、法人和非法人组织（以下统称社会信用主体）履行法定义务、法定职责或者约定义务", "状态", none⟩
theorem rule_d15e3820234d_3 (e : Evidence) :
    positive (review check_d15e3820234d_3 e) ↔ confirmed check_d15e3820234d_3 e :=
  positive_iff check_d15e3820234d_3 e
example : tests check_d15e3820234d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三条（节选）　本条例所称轨道交通，是指地铁、轻轨等采用专用轨道导向运行的公共客运系统。
术语与末尾属类同一对象核对
-/
def check_146540e08c10_3 : Rule :=
  ⟨"轨道交通", "地铁、轻轨等采用专用轨道导向运行", "公共客运系统", none⟩
theorem rule_146540e08c10_3 (e : Evidence) :
    positive (review check_146540e08c10_3 e) ↔ confirmed check_146540e08c10_3 e :=
  positive_iff check_146540e08c10_3 e
example : tests check_146540e08c10_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
