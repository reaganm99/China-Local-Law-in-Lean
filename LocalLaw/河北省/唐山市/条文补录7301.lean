import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第六十五条（节选）　本条例所称旅游经营者，是指旅行社、景区以及为旅游者提供交通、住宿、餐饮、购物、娱乐等服务的经营者。
定义的属类与限定语核对
-/
def check_7d91180beef9_65 : Rule :=
  ⟨"旅游经营者", "旅行社、景区以及为旅游者提供交通、住宿、餐饮、购物、娱乐等服务", "经营者", []⟩
theorem rule_7d91180beef9_65 (e : Evidence) :
    review check_7d91180beef9_65 e = .matched ↔ fits check_7d91180beef9_65 e :=
  matched_iff check_7d91180beef9_65 e
example : tests check_7d91180beef9_65 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第二条（节选）　本条例所称农村集体经济组织，是指乡（镇）、村农民以生产资料及其他资产为基础，按照集体所有制形式建立的独立核算的经济组织。
定义的属类与限定语核对
-/
def check_0ddfff664a6d_2 : Rule :=
  ⟨"农村集体经济组织", "乡（镇）、村农民以生产资料及其他资产为基础，按照集体所有制形式建立的独立核算", "经济组织", []⟩
theorem rule_0ddfff664a6d_2 (e : Evidence) :
    review check_0ddfff664a6d_2 e = .matched ↔ fits check_0ddfff664a6d_2 e :=
  matched_iff check_0ddfff664a6d_2 e
example : tests check_0ddfff664a6d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三条（节选）　本条例所称城市供水，是指供水单位通过城市供水设施向用水单位和个人(以下统称用户)提供生活、生产和其他用水的行为。
定义的属类与限定语核对
-/
def check_8f7c494d0a49_3 : Rule :=
  ⟨"城市供水", "供水单位通过城市供水设施向用水单位和个人(以下统称用户)提供生活、生产和其他用水", "行为", []⟩
theorem rule_8f7c494d0a49_3 (e : Evidence) :
    review check_8f7c494d0a49_3 e = .matched ↔ fits check_8f7c494d0a49_3 e :=
  matched_iff check_8f7c494d0a49_3 e
example : tests check_8f7c494d0a49_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三条（节选）　本条例所称志愿者，是指在志愿服务组织登记注册或者参加志愿服务组织临时招募，利用自身知识、技能、体能、时间等，自愿为社会和他人提供服务和帮助的个人。
定义的属类与限定语核对
-/
def check_871dc37d252a_3 : Rule :=
  ⟨"志愿者", "在志愿服务组织登记注册或者参加志愿服务组织临时招募，利用自身知识、技能、体能、时间等，自愿为社会和他人提供服务和帮助", "个人", []⟩
theorem rule_871dc37d252a_3 (e : Evidence) :
    review check_871dc37d252a_3 e = .matched ↔ fits check_871dc37d252a_3 e :=
  matched_iff check_871dc37d252a_3 e
example : tests check_871dc37d252a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
