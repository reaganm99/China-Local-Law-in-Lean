import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三条（节选）　制定地方性法规应当根据本市的具体情况和实际需要，不得同宪法、法律、行政法规和本省的地方性法规相抵触。
对应履行行为与禁止行为
-/
def check_031b63057dbd_3 : Rule :=
  ⟨"制定地方性法规", "根据本市的具体情况和实际需要", "同宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_031b63057dbd_3 (e : Evidence) :
    (review check_031b63057dbd_3 e = .bothMet ↔
      e.scope check_031b63057dbd_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_031b63057dbd_3.required = .yes ∧ e.occurred check_031b63057dbd_3.forbidden = .no) ∧
    (review check_031b63057dbd_3 e = .bothFailed ↔
      e.scope check_031b63057dbd_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_031b63057dbd_3.required = .no ∧ e.occurred check_031b63057dbd_3.forbidden = .yes) :=
  outcomes check_031b63057dbd_3 e
example : tests check_031b63057dbd_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十一条（节选）　超出经营区域营运的，起讫点一端应当在经营区域内，且不得在经营区域外巡游揽客。
对应履行行为与禁止行为
-/
def check_ad6801cd932a_21 : Rule :=
  ⟨"超出经营区域营运的，起讫点一端", "在经营区域内", "在经营区域外巡游揽客"⟩
theorem rule_ad6801cd932a_21 (e : Evidence) :
    (review check_ad6801cd932a_21 e = .bothMet ↔
      e.scope check_ad6801cd932a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ad6801cd932a_21.required = .yes ∧ e.occurred check_ad6801cd932a_21.forbidden = .no) ∧
    (review check_ad6801cd932a_21 e = .bothFailed ↔
      e.scope check_ad6801cd932a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ad6801cd932a_21.required = .no ∧ e.occurred check_ad6801cd932a_21.forbidden = .yes) :=
  outcomes check_ad6801cd932a_21 e
example : tests check_ad6801cd932a_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十三条（节选）　相关单位和人员应当配合，提供必要资料，如实说明相关情况，为查处机关现场勘测、调查取证和查处提供便利，不得以任何方式或者手段妨碍、阻挠。
对应履行行为与禁止行为
-/
def check_c24146af72c0_33 : Rule :=
  ⟨"相关单位和人员", "配合，提供必要资料，如实说明相关情况，为查处机关现场勘测、调查取证和查处提供便利", "以任何方式或者手段妨碍、阻挠"⟩
theorem rule_c24146af72c0_33 (e : Evidence) :
    (review check_c24146af72c0_33 e = .bothMet ↔
      e.scope check_c24146af72c0_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c24146af72c0_33.required = .yes ∧ e.occurred check_c24146af72c0_33.forbidden = .no) ∧
    (review check_c24146af72c0_33 e = .bothFailed ↔
      e.scope check_c24146af72c0_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c24146af72c0_33.required = .no ∧ e.occurred check_c24146af72c0_33.forbidden = .yes) :=
  outcomes check_c24146af72c0_33 e
example : tests check_c24146af72c0_33 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
