import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二条（节选）　本条例所称排水，是指向城镇排水设施排放雨水、污水，以及收集、输送、处理雨水和污水的行为。
定义的属类与限定语核对
-/
def check_2a9b5e9f7e0f_2 : Rule :=
  ⟨"排水", "向城镇排水设施排放雨水、污水，以及收集、输送、处理雨水和污水", "行为", []⟩
theorem rule_2a9b5e9f7e0f_2 (e : Evidence) :
    review check_2a9b5e9f7e0f_2 e = .matched ↔ fits check_2a9b5e9f7e0f_2 e :=
  matched_iff check_2a9b5e9f7e0f_2 e
example : tests check_2a9b5e9f7e0f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十九条（节选）　本条例所称公共建筑,是指供人们进行公共活动的建筑。
定义的属类与限定语核对
-/
def check_0ce9a52758d8_29 : Rule :=
  ⟨"公共建筑,", "供人们进行公共活动", "建筑", []⟩
theorem rule_0ce9a52758d8_29 (e : Evidence) :
    review check_0ce9a52758d8_29 e = .matched ↔ fits check_0ce9a52758d8_29 e :=
  matched_iff check_0ce9a52758d8_29 e
example : tests check_0ce9a52758d8_29 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
