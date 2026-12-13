import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第三条（节选）　本条例所称的古树,是指树龄在百年以上的树木。
定义的属类与限定语核对
-/
def check_1df5fb211bee_3 : Rule :=
  ⟨"古树,", "树龄在百年以上", "树木", []⟩
theorem rule_1df5fb211bee_3 (e : Evidence) :
    review check_1df5fb211bee_3 e = .matched ↔ fits check_1df5fb211bee_3 e :=
  matched_iff check_1df5fb211bee_3 e
example : tests check_1df5fb211bee_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第三条（节选）　本条例所称排水，是指向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水的行为。
定义的属类与限定语核对
-/
def check_6104692c48a8_3 : Rule :=
  ⟨"排水", "向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水", "行为", []⟩
theorem rule_6104692c48a8_3 (e : Evidence) :
    review check_6104692c48a8_3 e = .matched ↔ fits check_6104692c48a8_3 e :=
  matched_iff check_6104692c48a8_3 e
example : tests check_6104692c48a8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第三条（节选）　本条例所称生态补偿是指主要通过财政转移支付方式，对因承担生态环境保护责任使经济发展受到一定限制的区域内的有关组织和个人给予补偿的活动。
定义的属类与限定语核对
-/
def check_e4caa582a66f_3 : Rule :=
  ⟨"生态补偿", "主要通过财政转移支付方式，对因承担生态环境保护责任使经济发展受到一定限制的区域内的有关组织和个人给予补偿", "活动", []⟩
theorem rule_e4caa582a66f_3 (e : Evidence) :
    review check_e4caa582a66f_3 e = .matched ↔ fits check_e4caa582a66f_3 e :=
  matched_iff check_e4caa582a66f_3 e
example : tests check_e4caa582a66f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十八条（节选）　本条例所称轻轨，是指在全封闭或者部分封闭线路上运行的中运量城市轨道交通方式。
定义的属类与限定语核对
-/
def check_b805f67a0e0e_58 : Rule :=
  ⟨"轻轨", "在全封闭或者部分封闭线路上运行", "中运量城市轨道交通方式", []⟩
theorem rule_b805f67a0e0e_58 (e : Evidence) :
    review check_b805f67a0e0e_58 e = .matched ↔ fits check_b805f67a0e0e_58 e :=
  matched_iff check_b805f67a0e0e_58 e
example : tests check_b805f67a0e0e_58 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
