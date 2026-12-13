import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十条（节选）　工会与企业、事业单位协商解决涉及职工切身利益的问题，帮助和指导职工与企业、事业单位订立劳动合同，对劳动合同的订立、履行、变更、解除、终止以及续订情况进行监督；
列明单位的具体履职事项
-/
def check_f78c1d920c4d_20 : Rule :=
  ⟨"工会与企业、事业单位", "协商解决涉及职工切身利益的问题，帮助和指导职工与企业、事业单位订立劳动合同，对劳动合同的订立、履行、变更、解除、终止以及续订情况进行监督", .responsible⟩
def applies_f78c1d920c4d_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f78c1d920c4d_20 e == .carriedOut
theorem rule_f78c1d920c4d_20 (s : String → Bool) (e : Evidence) :
    applies_f78c1d920c4d_20 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "工会与企业、事业单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协商解决涉及职工切身利益的问题，帮助和指导职工与企业、事业单位订立劳动合同，对劳动合同的订立、履行、变更、解除、终止以及续订情况进行监督" = .yes ∧ e.conditions = .yes ∧ e.action "工会与企业、事业单位" "协商解决涉及职工切身利益的问题，帮助和指导职工与企业、事业单位订立劳动合同，对劳动合同的订立、履行、变更、解除、终止以及续订情况进行监督" = .yes := by
  unfold applies_f78c1d920c4d_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f78c1d920c4d_20 e
example : tests check_f78c1d920c4d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f78c1d920c4d_20 (fun _ => false) e = false := rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第九条（节选）　突发事件应对期间，街道办事处、乡镇人民政府负责落实县级以上人民政府依法采取的各项应急处置措施；
明示公职主体的承办范围
-/
def check_4ff48313a194_9 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "负责落实县级以上人民政府依法采取的各项应急处置措施", .responsible⟩
def applies_4ff48313a194_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "突发事件应对期间" && review check_4ff48313a194_9 e == .carriedOut
theorem rule_4ff48313a194_9 (s : String → Bool) (e : Evidence) :
    applies_4ff48313a194_9 s e = true ↔ s "突发事件应对期间" = true ∧
    e.sameCase = true ∧ e.identity "街道办事处、乡镇人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责落实县级以上人民政府依法采取的各项应急处置措施" = .yes ∧ e.conditions = .yes ∧ e.action "街道办事处、乡镇人民政府" "负责落实县级以上人民政府依法采取的各项应急处置措施" = .yes := by
  unfold applies_4ff48313a194_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4ff48313a194_9 e
example : tests check_4ff48313a194_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4ff48313a194_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
