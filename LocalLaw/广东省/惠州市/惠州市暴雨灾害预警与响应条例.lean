import Std

/- 《惠州市暴雨灾害预警与响应条例》
惠州市人民代表大会常务委员会 · 索引公布日 2025-12-16，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市暴雨灾害预警与响应条例»

/- 原文
第十五条　发布暴雨黄色预警信号时，预警范围内的区域进入暴雨灾害戒备状态，并采取如下措施：
（一）有暴雨灾害防御任务的部门和单位，乡镇人民政府、街道办事处，应当关注暴雨发展变化情况，协同做好排水防涝、隐患排查等防御准备工作。
（二）托育机构、幼儿园、特殊教育学校、中小学校、中等职业学校以及校外培训机构，应当关注暴雨发展变化情况，采取适当措施，保障幼儿和学生安全。
-/

/- 黄色预警发布后，范围内教育及托育机构的响应。以已发布黄色预警、位于预警范围内且属于所列机构为触发条件，须关注暴雨变化并采取适当保护措施。 -/
def YellowWarningInstitutionResponse (issued inside listed monitor protect : Prop) : Prop :=
  (issued ∧ inside ∧ listed) → monitor ∧ protect

theorem yellow_warning_requires_institution_response {i a l m p : Prop}
    (rule : YellowWarningInstitutionResponse i a l m p)
    (hi : i) (ha : a) (hl : l) : m ∧ p :=
  rule ⟨hi, ha, hl⟩

example : YellowWarningInstitutionResponse True False True False False := by
  unfold YellowWarningInstitutionResponse
  decide

example : ¬ YellowWarningInstitutionResponse True True True True False := by
  unfold YellowWarningInstitutionResponse
  decide

end LocalLaw.«广东省».«惠州市».«惠州市暴雨灾害预警与响应条例»
