import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第八条（节选）　省人民政府授权相关机构对设区的市、县（市、区）人民政府的土地利用和土地管理情况进行督察。
明示公职主体的承办范围
-/
def check_c587b7d92cc5_8 : Rule :=
  ⟨"省人民政府", "授权相关机构对设区的市、县（市、区）人民政府的土地利用和土地管理情况进行督察", .responsible⟩
def applies_c587b7d92cc5_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c587b7d92cc5_8 e == .carriedOut
theorem rule_c587b7d92cc5_8 (s : String → Bool) (e : Evidence) :
    applies_c587b7d92cc5_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "授权相关机构对设区的市、县（市、区）人民政府的土地利用和土地管理情况进行督察" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "授权相关机构对设区的市、县（市、区）人民政府的土地利用和土地管理情况进行督察" = .yes := by
  unfold applies_c587b7d92cc5_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c587b7d92cc5_8 e
example : tests check_c587b7d92cc5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c587b7d92cc5_8 (fun _ => false) e = false := rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第六条（节选）　对在野生动物资源保护、科学研究和人工繁育等方面成绩显著的单位和个人，由县级以上人民政府或者其野生动物主管部门给予奖励。
指定单位办理及其前提
-/
def check_e509b97f3bfb_6 : Rule :=
  ⟨"县级以上人民政府或者其野生动物主管部门", "给予奖励", .responsible⟩
def applies_e509b97f3bfb_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "对在野生动物资源保护、科学研究和人工繁育等方面成绩显著的单位和个人" && review check_e509b97f3bfb_6 e == .carriedOut
theorem rule_e509b97f3bfb_6 (s : String → Bool) (e : Evidence) :
    applies_e509b97f3bfb_6 s e = true ↔ s "对在野生动物资源保护、科学研究和人工繁育等方面成绩显著的单位和个人" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府或者其野生动物主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "给予奖励" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府或者其野生动物主管部门" "给予奖励" = .yes := by
  unfold applies_e509b97f3bfb_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e509b97f3bfb_6 e
example : tests check_e509b97f3bfb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e509b97f3bfb_6 (fun _ => false) e = false := rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第九条（节选）　管委会依法公布行政权责清单，推行行政许可权、行政处罚权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率。
列明单位的具体履职事项
-/
def check_06a9b1e47c9b_9 : Rule :=
  ⟨"管委会", "依法公布行政权责清单，推行行政许可权、行政处罚权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率", .responsible⟩
def applies_06a9b1e47c9b_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_06a9b1e47c9b_9 e == .carriedOut
theorem rule_06a9b1e47c9b_9 (s : String → Bool) (e : Evidence) :
    applies_06a9b1e47c9b_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法公布行政权责清单，推行行政许可权、行政处罚权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "依法公布行政权责清单，推行行政许可权、行政处罚权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率" = .yes := by
  unfold applies_06a9b1e47c9b_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_06a9b1e47c9b_9 e
example : tests check_06a9b1e47c9b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_06a9b1e47c9b_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
