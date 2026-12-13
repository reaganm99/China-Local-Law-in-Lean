import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第八条（节选）　（二）贺街镇、莲塘镇、鹅塘镇、沙田镇、望高镇、羊头镇镇政府所在地建成区，具体边界由八步区、平桂区人民政府确定，并向社会公布；
指定单位办理及其前提
-/
def check_e6f6df3e5137_8 : Rule :=
  ⟨"八步区、平桂区人民政府", "确定，并向社会公布", .responsible⟩
def applies_e6f6df3e5137_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）贺街镇、莲塘镇、鹅塘镇、沙田镇、望高镇、羊头镇镇政府所在地建成区，具体边界" && review check_e6f6df3e5137_8 e == .carriedOut
theorem rule_e6f6df3e5137_8 (s : String → Bool) (e : Evidence) :
    applies_e6f6df3e5137_8 s e = true ↔ s "（二）贺街镇、莲塘镇、鹅塘镇、沙田镇、望高镇、羊头镇镇政府所在地建成区，具体边界" = true ∧
    e.sameCase = true ∧ e.identity "八步区、平桂区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "确定，并向社会公布" = .yes ∧ e.conditions = .yes ∧ e.action "八步区、平桂区人民政府" "确定，并向社会公布" = .yes := by
  unfold applies_e6f6df3e5137_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e6f6df3e5137_8 e
example : tests check_e6f6df3e5137_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e6f6df3e5137_8 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
