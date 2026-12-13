import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第七条（节选）　被检查单位及有关人员应当予以协助，如实反映情况，不得阻挠、拒绝检查。
对应履行行为与禁止行为
-/
def check_693524add130_7 : Rule :=
  ⟨"被检查单位及有关人员", "予以协助，如实反映情况", "阻挠、拒绝检查"⟩
theorem rule_693524add130_7 (e : Evidence) :
    (review check_693524add130_7 e = .bothMet ↔
      e.scope check_693524add130_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_693524add130_7.required = .yes ∧ e.occurred check_693524add130_7.forbidden = .no) ∧
    (review check_693524add130_7 e = .bothFailed ↔
      e.scope check_693524add130_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_693524add130_7.required = .no ∧ e.occurred check_693524add130_7.forbidden = .yes) :=
  outcomes check_693524add130_7 e
example : tests check_693524add130_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十九条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人应当根据要求，如实提供有关资料和情况，不得拒绝、拖延或谎报。
对应履行行为与禁止行为
-/
def check_3f887d66067d_29 : Rule :=
  ⟨"监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人", "根据要求，如实提供有关资料和情况", "拒绝、拖延或谎报"⟩
theorem rule_3f887d66067d_29 (e : Evidence) :
    (review check_3f887d66067d_29 e = .bothMet ↔
      e.scope check_3f887d66067d_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3f887d66067d_29.required = .yes ∧ e.occurred check_3f887d66067d_29.forbidden = .no) ∧
    (review check_3f887d66067d_29 e = .bothFailed ↔
      e.scope check_3f887d66067d_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3f887d66067d_29.required = .no ∧ e.occurred check_3f887d66067d_29.forbidden = .yes) :=
  outcomes check_3f887d66067d_29 e
example : tests check_3f887d66067d_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十六条（节选）　安置补助费必须专款专用，不得挪作他用。
对应履行行为与禁止行为
-/
def check_c587b7d92cc5_46 : Rule :=
  ⟨"安置补助费", "专款专用", "挪作他用"⟩
theorem rule_c587b7d92cc5_46 (e : Evidence) :
    (review check_c587b7d92cc5_46 e = .bothMet ↔
      e.scope check_c587b7d92cc5_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c587b7d92cc5_46.required = .yes ∧ e.occurred check_c587b7d92cc5_46.forbidden = .no) ∧
    (review check_c587b7d92cc5_46 e = .bothFailed ↔
      e.scope check_c587b7d92cc5_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c587b7d92cc5_46.required = .no ∧ e.occurred check_c587b7d92cc5_46.forbidden = .yes) :=
  outcomes check_c587b7d92cc5_46 e
example : tests check_c587b7d92cc5_46 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十二条（节选）　凡发生涉及民族关系的事件，当地人民政府和有关部门及其工作人员应当迅速采取有效措施，依法控制事态发展，及时调查处理，不得拖延。
对应履行行为与禁止行为
-/
def check_07f843d22685_12 : Rule :=
  ⟨"凡发生涉及民族关系的事件，当地人民政府和有关部门及其工作人员", "迅速采取有效措施，依法控制事态发展，及时调查处理", "拖延"⟩
theorem rule_07f843d22685_12 (e : Evidence) :
    (review check_07f843d22685_12 e = .bothMet ↔
      e.scope check_07f843d22685_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_07f843d22685_12.required = .yes ∧ e.occurred check_07f843d22685_12.forbidden = .no) ∧
    (review check_07f843d22685_12 e = .bothFailed ↔
      e.scope check_07f843d22685_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_07f843d22685_12.required = .no ∧ e.occurred check_07f843d22685_12.forbidden = .yes) :=
  outcomes check_07f843d22685_12 e
example : tests check_07f843d22685_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十七条（节选）　社会保险行政部门、经办机构和劳动能力鉴定机构，在办理相关业务时，应当精简证明材料，能够通过政务数据共享平台、内部业务协同系统依法调取核验的申请材料，不得要求申请人、用人单位重复提交。
对应履行行为与禁止行为
-/
def check_8c347c7af640_47 : Rule :=
  ⟨"社会保险行政部门、经办机构和劳动能力鉴定机构，在办理相关业务时，", "精简证明材料，能够通过政务数据共享平台、内部业务协同系统依法调取核验的申请材料", "要求申请人、用人单位重复提交"⟩
theorem rule_8c347c7af640_47 (e : Evidence) :
    (review check_8c347c7af640_47 e = .bothMet ↔
      e.scope check_8c347c7af640_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8c347c7af640_47.required = .yes ∧ e.occurred check_8c347c7af640_47.forbidden = .no) ∧
    (review check_8c347c7af640_47 e = .bothFailed ↔
      e.scope check_8c347c7af640_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8c347c7af640_47.required = .no ∧ e.occurred check_8c347c7af640_47.forbidden = .yes) :=
  outcomes check_8c347c7af640_47 e
example : tests check_8c347c7af640_47 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十二条（节选）　被检查的单位和个人应当配合，如实提供有关文件、资料，不得隐瞒、拒绝和阻碍。
对应履行行为与禁止行为
-/
def check_8d56befcd458_52 : Rule :=
  ⟨"被检查的单位和个人", "配合，如实提供有关文件、资料", "隐瞒、拒绝和阻碍"⟩
theorem rule_8d56befcd458_52 (e : Evidence) :
    (review check_8d56befcd458_52 e = .bothMet ↔
      e.scope check_8d56befcd458_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8d56befcd458_52.required = .yes ∧ e.occurred check_8d56befcd458_52.forbidden = .no) ∧
    (review check_8d56befcd458_52 e = .bothFailed ↔
      e.scope check_8d56befcd458_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8d56befcd458_52.required = .no ∧ e.occurred check_8d56befcd458_52.forbidden = .yes) :=
  outcomes check_8d56befcd458_52 e
example : tests check_8d56befcd458_52 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十七条（节选）　机动车在准许掉头的地点掉头时，应当提前进入导向车道或者在距掉头地点一百米至五十米处驶入最左侧车道，并不得妨碍行人和其他车辆正常通行。
对应履行行为与禁止行为
-/
def check_3964195a0ce9_27 : Rule :=
  ⟨"机动车在准许掉头的地点掉头时，", "提前进入导向车道或者在距掉头地点一百米至五十米处驶入最左侧车道", "妨碍行人和其他车辆正常通行"⟩
theorem rule_3964195a0ce9_27 (e : Evidence) :
    (review check_3964195a0ce9_27 e = .bothMet ↔
      e.scope check_3964195a0ce9_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3964195a0ce9_27.required = .yes ∧ e.occurred check_3964195a0ce9_27.forbidden = .no) ∧
    (review check_3964195a0ce9_27 e = .bothFailed ↔
      e.scope check_3964195a0ce9_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3964195a0ce9_27.required = .no ∧ e.occurred check_3964195a0ce9_27.forbidden = .yes) :=
  outcomes check_3964195a0ce9_27 e
example : tests check_3964195a0ce9_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
