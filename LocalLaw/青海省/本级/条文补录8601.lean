import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十一条（节选）　当事人没有申请的，也可以主动调解，但当事人表示异议的除外。
可选事项明示除外核对
-/
def check_b40bb51e2733_21 : Rule :=
  ⟨"当事人没有申请的，也", .option, "主动调解", "当事人表示异议的"⟩
theorem rule_b40bb51e2733_21 (e : Evidence) :
    (review check_b40bb51e2733_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b40bb51e2733_21.exception = .yes) ∧
    (review check_b40bb51e2733_21 e = ordinary check_b40bb51e2733_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b40bb51e2733_21.exception = .no ∧ e.happened check_b40bb51e2733_21.action = .yes) :=
  ⟨exception_iff check_b40bb51e2733_21 e, main_iff check_b40bb51e2733_21 e⟩
example : tests check_b40bb51e2733_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十三条（节选）　除法律规定的情形外，任何组织和个人不得披露涉及未成年人隐私的文字、图片、音像以及可能推断出该未成年人身份的信息。
禁止事项明示除外核对
-/
def check_d6fcc620bbf9_33 : Rule :=
  ⟨"任何组织和个人", .ban, "披露涉及未成年人隐私的文字、图片、音像以及可能推断出该未成年人身份的信息", "法律规定的情形"⟩
theorem rule_d6fcc620bbf9_33 (e : Evidence) :
    (review check_d6fcc620bbf9_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d6fcc620bbf9_33.exception = .yes) ∧
    (review check_d6fcc620bbf9_33 e = ordinary check_d6fcc620bbf9_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d6fcc620bbf9_33.exception = .no ∧ e.happened check_d6fcc620bbf9_33.action = .yes) :=
  ⟨exception_iff check_d6fcc620bbf9_33 e, main_iff check_d6fcc620bbf9_33 e⟩
example : tests check_d6fcc620bbf9_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第十九条（节选）　禁止货物运输车辆超限超载运输，但获得许可的载运不可解体物品的超限运输车辆除外。
禁止事项明示除外核对
-/
def check_673cae17021f_19 : Rule :=
  ⟨"", .ban, "货物运输车辆超限超载运输", "获得许可的载运不可解体物品的超限运输车辆"⟩
theorem rule_673cae17021f_19 (e : Evidence) :
    (review check_673cae17021f_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_673cae17021f_19.exception = .yes) ∧
    (review check_673cae17021f_19 e = ordinary check_673cae17021f_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_673cae17021f_19.exception = .no ∧ e.happened check_673cae17021f_19.action = .yes) :=
  ⟨exception_iff check_673cae17021f_19 e, main_iff check_673cae17021f_19 e⟩
example : tests check_673cae17021f_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
