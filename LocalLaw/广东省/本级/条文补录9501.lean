import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十七条（节选）　各级人民政府应当加强对城市公共设施的维护和管理，对仍可使用的城市公共设施，除因公共利益需要外，不得决定拆除。
对应履行行为与禁止行为
-/
def check_c16cb11b4deb_27 : Rule :=
  ⟨"各级人民政府", "加强对城市公共设施的维护和管理，对仍可使用的城市公共设施，除因公共利益需要外", "决定拆除"⟩
theorem rule_c16cb11b4deb_27 (e : Evidence) :
    (review check_c16cb11b4deb_27 e = .bothMet ↔
      e.scope check_c16cb11b4deb_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c16cb11b4deb_27.required = .yes ∧ e.occurred check_c16cb11b4deb_27.forbidden = .no) ∧
    (review check_c16cb11b4deb_27 e = .bothFailed ↔
      e.scope check_c16cb11b4deb_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c16cb11b4deb_27.required = .no ∧ e.occurred check_c16cb11b4deb_27.forbidden = .yes) :=
  outcomes check_c16cb11b4deb_27 e
example : tests check_c16cb11b4deb_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十六条（节选）　被调查的相关单位或者个人应当如实反映与案件相关的事实，不得伪造证据或者提供虚假证言。
对应履行行为与禁止行为
-/
def check_49b213a3db02_36 : Rule :=
  ⟨"被调查的相关单位或者个人", "如实反映与案件相关的事实", "伪造证据或者提供虚假证言"⟩
theorem rule_49b213a3db02_36 (e : Evidence) :
    (review check_49b213a3db02_36 e = .bothMet ↔
      e.scope check_49b213a3db02_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_49b213a3db02_36.required = .yes ∧ e.occurred check_49b213a3db02_36.forbidden = .no) ∧
    (review check_49b213a3db02_36 e = .bothFailed ↔
      e.scope check_49b213a3db02_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_49b213a3db02_36.required = .no ∧ e.occurred check_49b213a3db02_36.forbidden = .yes) :=
  outcomes check_49b213a3db02_36 e
example : tests check_49b213a3db02_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十条（节选）　用盐单位或者个人应当向当地盐业行政主管部门申报用盐计划，并从当地盐业公司购进所需用盐，不得擅自从制盐企业和其他单位或者个人购进、调运。
对应履行行为与禁止行为
-/
def check_c7a0b5ac66f3_20 : Rule :=
  ⟨"用盐单位或者个人", "向当地盐业行政主管部门申报用盐计划，并从当地盐业公司购进所需用盐", "擅自从制盐企业和其他单位或者个人购进、调运"⟩
theorem rule_c7a0b5ac66f3_20 (e : Evidence) :
    (review check_c7a0b5ac66f3_20 e = .bothMet ↔
      e.scope check_c7a0b5ac66f3_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c7a0b5ac66f3_20.required = .yes ∧ e.occurred check_c7a0b5ac66f3_20.forbidden = .no) ∧
    (review check_c7a0b5ac66f3_20 e = .bothFailed ↔
      e.scope check_c7a0b5ac66f3_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c7a0b5ac66f3_20.required = .no ∧ e.occurred check_c7a0b5ac66f3_20.forbidden = .yes) :=
  outcomes check_c7a0b5ac66f3_20 e
example : tests check_c7a0b5ac66f3_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十九条（节选）　父母或者其他监护人离开未成年人外出务工的，或者未成年人离开父母或者其他监护人到异地上学、生活、工作的，父母或者其他监护人应当与未成年人至少每周联系和交流一次，及时了解其生活、学习和心理状况，不得拒绝或者怠于履行监护职责。
对应履行行为与禁止行为
-/
def check_f20e1015ece9_19 : Rule :=
  ⟨"父母或者其他监护人离开未成年人外出务工的，或者未成年人离开父母或者其他监护人到异地上学、生活、工作的，父母或者其他监护人", "与未成年人至少每周联系和交流一次，及时了解其生活、学习和心理状况", "拒绝或者怠于履行监护职责"⟩
theorem rule_f20e1015ece9_19 (e : Evidence) :
    (review check_f20e1015ece9_19 e = .bothMet ↔
      e.scope check_f20e1015ece9_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f20e1015ece9_19.required = .yes ∧ e.occurred check_f20e1015ece9_19.forbidden = .no) ∧
    (review check_f20e1015ece9_19 e = .bothFailed ↔
      e.scope check_f20e1015ece9_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f20e1015ece9_19.required = .no ∧ e.occurred check_f20e1015ece9_19.forbidden = .yes) :=
  outcomes check_f20e1015ece9_19 e
example : tests check_f20e1015ece9_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
