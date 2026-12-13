import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十九条（节选）　（一）历史城区，是指经省人民政府核定公布，能体现城市历史发展过程或者某一发展时期风貌，历史范围清楚，历史建筑较多，需要保护控制的区域。
分项释义同一对象核对
-/
def check_826390397154_69 : Rule :=
  ⟨"历史城区", "经省人民政府核定公布，能体现城市历史发展过程或者某一发展时期风貌，历史范围清楚，历史建筑较多，需要保护控制", "区域", none⟩
theorem rule_826390397154_69 (e : Evidence) :
    positive (review check_826390397154_69 e) ↔ confirmed check_826390397154_69 e :=
  positive_iff check_826390397154_69 e
example : tests check_826390397154_69 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第六十条（节选）　本条例所称城市绿线，是指在城市规划建设中确定的各种城市绿地的边界线。
术语与末尾属类同一对象核对
-/
def check_89070957948b_60 : Rule :=
  ⟨"城市绿线", "在城市规划建设中确定的各种城市绿地", "边界线", none⟩
theorem rule_89070957948b_60 (e : Evidence) :
    positive (review check_89070957948b_60 e) ↔ confirmed check_89070957948b_60 e :=
  positive_iff check_89070957948b_60 e
example : tests check_89070957948b_60 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第二条（节选）　本规定所称道路停车泊位，是指在城市道路范围内统一施划，不能实施封闭管理，为公众提供机动车停放服务的临时场地，包括免费和收费道路停车泊位。
释义及其明列示例核对
-/
def check_cad4bcf4d01a_2 : Rule :=
  ⟨"道路停车泊位", "在城市道路范围内统一施划，不能实施封闭管理，为公众提供机动车停放服务", "临时场地", some "免费和收费道路停车泊位"⟩
theorem rule_cad4bcf4d01a_2 (e : Evidence) :
    positive (review check_cad4bcf4d01a_2 e) ↔ confirmed check_cad4bcf4d01a_2 e :=
  positive_iff check_cad4bcf4d01a_2 e
example : tests check_cad4bcf4d01a_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第三条（节选）　本条例所称散装水泥，是指不用包装物包装，通过专用工具进行装运、储存和使用的水泥。
术语与末尾属类同一对象核对
-/
def check_09fb2516b39b_3 : Rule :=
  ⟨"散装水泥", "不用包装物包装，通过专用工具进行装运、储存和使用", "水泥", none⟩
theorem rule_09fb2516b39b_3 (e : Evidence) :
    positive (review check_09fb2516b39b_3 e) ↔ confirmed check_09fb2516b39b_3 e :=
  positive_iff check_09fb2516b39b_3 e
example : tests check_09fb2516b39b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第三条（节选）　本条例所称校车，是指依法取得使用许可，用于接送接受义务教育的学生上下学的七座以上的载客汽车。
术语与末尾属类同一对象核对
-/
def check_ed2472ebe6fb_3 : Rule :=
  ⟨"校车", "依法取得使用许可，用于接送接受义务教育的学生上下学的七座以上", "载客汽车", none⟩
theorem rule_ed2472ebe6fb_3 (e : Evidence) :
    positive (review check_ed2472ebe6fb_3 e) ↔ confirmed check_ed2472ebe6fb_3 e :=
  positive_iff check_ed2472ebe6fb_3 e
example : tests check_ed2472ebe6fb_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
