import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三条（节选）　本条例所称传统地方戏剧，是指流传在本市行政区域内、体现本地历史传统文化、具有浓郁地方特色和独特技艺的表演艺术形式，包括川北大木偶、川北灯戏、阆中老观灯戏、南部皮影、阆中皮影、川北河川剧、南部傩戏、南部花灯戏、南部地灯戏等传统戏剧。
释义及其明列示例核对
-/
def check_4b4f180cab7f_3 : Rule :=
  ⟨"传统地方戏剧", "流传在本市行政区域内、体现本地历史传统文化、具有浓郁地方特色和独特技艺", "表演艺术形式", some "川北大木偶、川北灯戏、阆中老观灯戏、南部皮影、阆中皮影、川北河川剧、南部傩戏、南部花灯戏、南部地灯戏等传统戏剧"⟩
theorem rule_4b4f180cab7f_3 (e : Evidence) :
    positive (review check_4b4f180cab7f_3 e) ↔ confirmed check_4b4f180cab7f_3 e :=
  positive_iff check_4b4f180cab7f_3 e
example : tests check_4b4f180cab7f_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二条（节选）　本条例所称城市景观风貌，是指由建筑形态与风貌、自然山水格局、历史文化遗存、公共开放空间、街道界面、园林绿化、公共环境艺术品等要素相互协调、有机融合构成的城市形象。
术语与末尾属类同一对象核对
-/
def check_cff42ec3936d_2 : Rule :=
  ⟨"城市景观风貌", "由建筑形态与风貌、自然山水格局、历史文化遗存、公共开放空间、街道界面、园林绿化、公共环境艺术品等要素相互协调、有机融合构成", "城市形象", none⟩
theorem rule_cff42ec3936d_2 (e : Evidence) :
    positive (review check_cff42ec3936d_2 e) ↔ confirmed check_cff42ec3936d_2 e :=
  positive_iff check_cff42ec3936d_2 e
example : tests check_cff42ec3936d_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第六十五条（节选）　本条例所称古树，是指树龄在一百年以上的树木；
术语与末尾属类同一对象核对
-/
def check_cff42ec3936d_65 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", none⟩
theorem rule_cff42ec3936d_65 (e : Evidence) :
    positive (review check_cff42ec3936d_65 e) ↔ confirmed check_cff42ec3936d_65 e :=
  positive_iff check_cff42ec3936d_65 e
example : tests check_cff42ec3936d_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
