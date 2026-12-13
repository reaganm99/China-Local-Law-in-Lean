import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第六条（节选）　(六)对本级人民政府、人民法院、人民检察院因职责不明、管辖不清的控告、申诉案件，由人大常委会指定承办单位。
指定单位办理及其前提
-/
def check_c556b32112ac_6 : Rule :=
  ⟨"人大常委会", "指定承办单位", .responsible⟩
def applies_c556b32112ac_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "(六)对本级人民政府、人民法院、人民检察院因职责不明、管辖不清的控告、申诉案件" && review check_c556b32112ac_6 e == .carriedOut
theorem rule_c556b32112ac_6 (s : String → Bool) (e : Evidence) :
    applies_c556b32112ac_6 s e = true ↔ s "(六)对本级人民政府、人民法院、人民检察院因职责不明、管辖不清的控告、申诉案件" = true ∧
    e.sameCase = true ∧ e.identity "人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指定承办单位" = .yes ∧ e.conditions = .yes ∧ e.action "人大常委会" "指定承办单位" = .yes := by
  unfold applies_c556b32112ac_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c556b32112ac_6 e
example : tests check_c556b32112ac_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c556b32112ac_6 (fun _ => false) e = false := rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第八条（节选）　审计机关依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
明示公职主体的承办范围
-/
def check_c1ad6430e66b_8 : Rule :=
  ⟨"审计机关", "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉", .responsible⟩
def applies_c1ad6430e66b_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c1ad6430e66b_8 e == .carriedOut
theorem rule_c1ad6430e66b_8 (s : String → Bool) (e : Evidence) :
    applies_c1ad6430e66b_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "审计机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes ∧ e.conditions = .yes ∧ e.action "审计机关" "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes := by
  unfold applies_c1ad6430e66b_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c1ad6430e66b_8 e
example : tests check_c1ad6430e66b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c1ad6430e66b_8 (fun _ => false) e = false := rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十七条（节选）　（二）电力、通信主管部门组织做好电力、通信应急保障工作；
明示公职主体的承办范围
-/
def check_8dff7c4621df_37 : Rule :=
  ⟨"（二）电力、通信主管部门", "组织做好电力、通信应急保障工作", .responsible⟩
def applies_8dff7c4621df_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8dff7c4621df_37 e == .carriedOut
theorem rule_8dff7c4621df_37 (s : String → Bool) (e : Evidence) :
    applies_8dff7c4621df_37 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（二）电力、通信主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织做好电力、通信应急保障工作" = .yes ∧ e.conditions = .yes ∧ e.action "（二）电力、通信主管部门" "组织做好电力、通信应急保障工作" = .yes := by
  unfold applies_8dff7c4621df_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8dff7c4621df_37 e
example : tests check_8dff7c4621df_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8dff7c4621df_37 (fun _ => false) e = false := rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十六条（节选）　沿海防护林带内集体所有的林地，由沿海市、县、自治县人民政府组织集体林地的所有者或者使用者植树造林。
指定单位办理及其前提
-/
def check_8e65e8c1b75f_16 : Rule :=
  ⟨"沿海市、县、自治县人民政府", "组织集体林地的所有者或者使用者植树造林", .responsible⟩
def applies_8e65e8c1b75f_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "沿海防护林带内集体所有的林地" && review check_8e65e8c1b75f_16 e == .carriedOut
theorem rule_8e65e8c1b75f_16 (s : String → Bool) (e : Evidence) :
    applies_8e65e8c1b75f_16 s e = true ↔ s "沿海防护林带内集体所有的林地" = true ∧
    e.sameCase = true ∧ e.identity "沿海市、县、自治县人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织集体林地的所有者或者使用者植树造林" = .yes ∧ e.conditions = .yes ∧ e.action "沿海市、县、自治县人民政府" "组织集体林地的所有者或者使用者植树造林" = .yes := by
  unfold applies_8e65e8c1b75f_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8e65e8c1b75f_16 e
example : tests check_8e65e8c1b75f_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8e65e8c1b75f_16 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
