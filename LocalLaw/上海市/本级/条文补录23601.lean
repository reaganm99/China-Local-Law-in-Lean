import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第四条（节选）　公安机关与市场监管、文化旅游等部门建立特种行业和公共场所治安协同监管工作机制，推动经营主体登记、行政许可等信息的协同采集和共享使用，相互通报监督检查情况、行政处罚等处理结果，通过联合执法、案件移送等方式加强执法协作。
明示公职主体的承办范围
-/
def check_645beb1a974f_4 : Rule :=
  ⟨"公安机关与市场监管、文化旅游等部门", "建立特种行业和公共场所治安协同监管工作机制，推动经营主体登记、行政许可等信息的协同采集和共享使用，相互通报监督检查情况、行政处罚等处理结果，通过联合执法、案件移送等方式加强执法协作", .responsible⟩
def applies_645beb1a974f_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_645beb1a974f_4 e == .carriedOut
theorem rule_645beb1a974f_4 (s : String → Bool) (e : Evidence) :
    applies_645beb1a974f_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关与市场监管、文化旅游等部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "建立特种行业和公共场所治安协同监管工作机制，推动经营主体登记、行政许可等信息的协同采集和共享使用，相互通报监督检查情况、行政处罚等处理结果，通过联合执法、案件移送等方式加强执法协作" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关与市场监管、文化旅游等部门" "建立特种行业和公共场所治安协同监管工作机制，推动经营主体登记、行政许可等信息的协同采集和共享使用，相互通报监督检查情况、行政处罚等处理结果，通过联合执法、案件移送等方式加强执法协作" = .yes := by
  unfold applies_645beb1a974f_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_645beb1a974f_4 e
example : tests check_645beb1a974f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_645beb1a974f_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
