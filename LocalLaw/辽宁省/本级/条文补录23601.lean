import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第八条（节选）　省人民代表大会每届第一次会议设立议案审查委员会，负责对代表议案的审议并提出处理意见。
列明单位的具体履职事项
-/
def check_a0b54798f6c9_8 : Rule :=
  ⟨"省人民代表大会每届第一次会议", "设立议案审查委员会，负责对代表议案的审议并提出处理意见", .responsible⟩
def applies_a0b54798f6c9_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a0b54798f6c9_8 e == .carriedOut
theorem rule_a0b54798f6c9_8 (s : String → Bool) (e : Evidence) :
    applies_a0b54798f6c9_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民代表大会每届第一次会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立议案审查委员会，负责对代表议案的审议并提出处理意见" = .yes ∧ e.conditions = .yes ∧ e.action "省人民代表大会每届第一次会议" "设立议案审查委员会，负责对代表议案的审议并提出处理意见" = .yes := by
  unfold applies_a0b54798f6c9_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a0b54798f6c9_8 e
example : tests check_a0b54798f6c9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a0b54798f6c9_8 (fun _ => false) e = false := rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第四条（节选）　公安机关办理涉企案件久拖不结，情节严重；
明示公职主体的承办范围
-/
def check_57b5101e62f8_4 : Rule :=
  ⟨"公安机关", "办理涉企案件久拖不结，情节严重", .responsible⟩
def applies_57b5101e62f8_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_57b5101e62f8_4 e == .carriedOut
theorem rule_57b5101e62f8_4 (s : String → Bool) (e : Evidence) :
    applies_57b5101e62f8_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "办理涉企案件久拖不结，情节严重" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "办理涉企案件久拖不结，情节严重" = .yes := by
  unfold applies_57b5101e62f8_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_57b5101e62f8_4 e
example : tests check_57b5101e62f8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_57b5101e62f8_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
