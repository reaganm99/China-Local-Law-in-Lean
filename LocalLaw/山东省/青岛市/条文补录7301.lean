import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第二条（节选）　本条例所称农村集体经济组织是指乡(镇)、村负责本级农村集体资产管理、运营及其他经济活动的组织。
定义的属类与限定语核对
-/
def check_1673aa77b109_2 : Rule :=
  ⟨"农村集体经济组织", "乡(镇)、村负责本级农村集体资产管理、运营及其他经济活动", "组织", []⟩
theorem rule_1673aa77b109_2 (e : Evidence) :
    review check_1673aa77b109_2 e = .matched ↔ fits check_1673aa77b109_2 e :=
  matched_iff check_1673aa77b109_2 e
example : tests check_1673aa77b109_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二条（节选）　本规定所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_18ac2ae92b39_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_18ac2ae92b39_2 (e : Evidence) :
    review check_18ac2ae92b39_2 e = .matched ↔ fits check_18ac2ae92b39_2 e :=
  matched_iff check_18ac2ae92b39_2 e
example : tests check_18ac2ae92b39_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二条（节选）　本条例所称崂山风景区，是指经国务院批准的青岛崂山风景名胜区总体规划确定的崂山景区区域。
定义的属类与限定语核对
-/
def check_2825c2053589_2 : Rule :=
  ⟨"崂山风景区", "经国务院批准的青岛崂山风景名胜区总体规划确定", "崂山景区区域", []⟩
theorem rule_2825c2053589_2 (e : Evidence) :
    review check_2825c2053589_2 e = .matched ↔ fits check_2825c2053589_2 e :=
  matched_iff check_2825c2053589_2 e
example : tests check_2825c2053589_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第三条（节选）　本条例所称志愿服务,是指志愿者和志愿服务组织自愿、无偿地帮助他人和服务社会的公益性活动。
定义的属类与限定语核对
-/
def check_7c01f934b1eb_3 : Rule :=
  ⟨"志愿服务,", "志愿者和志愿服务组织自愿、无偿地帮助他人和服务社会", "公益性活动", []⟩
theorem rule_7c01f934b1eb_3 (e : Evidence) :
    review check_7c01f934b1eb_3 e = .matched ↔ fits check_7c01f934b1eb_3 e :=
  matched_iff check_7c01f934b1eb_3 e
example : tests check_7c01f934b1eb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二条（节选）　本条例所称民用建筑节能，是指在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗的活动。
定义的属类与限定语核对
-/
def check_f571ba7bf12b_2 : Rule :=
  ⟨"民用建筑节能", "在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗", "活动", []⟩
theorem rule_f571ba7bf12b_2 (e : Evidence) :
    review check_f571ba7bf12b_2 e = .matched ↔ fits check_f571ba7bf12b_2 e :=
  matched_iff check_f571ba7bf12b_2 e
example : tests check_f571ba7bf12b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
