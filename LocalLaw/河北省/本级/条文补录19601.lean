import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十七条（节选）　经常务委员会会议审议的地方性法规案，由法制委员会进行统一审议并提出审议结果、修改情况或者修改意见的报告和草案修改稿、草案表决稿，由主任会议决定提请常务委员会会议审议、表决。
指定办理主体与事项
-/
def check_f3694bfb8133_27 : Rule :=
  ⟨"法制委员会", "进行统一审议并提出审议结果、修改情况或者修改意见的报告和草案修改稿、草案表决稿", .responsible⟩
def applies_f3694bfb8133_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "经常务委员会会议审议的地方性法规案" && review check_f3694bfb8133_27 e == .carriedOut
theorem rule_f3694bfb8133_27 (s : String → Bool) (e : Evidence) :
    applies_f3694bfb8133_27 s e = true ↔ s "经常务委员会会议审议的地方性法规案" = true ∧
    e.sameCase = true ∧ e.identity "法制委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "进行统一审议并提出审议结果、修改情况或者修改意见的报告和草案修改稿、草案表决稿" = .yes ∧ e.conditions = .yes ∧ e.action "法制委员会" "进行统一审议并提出审议结果、修改情况或者修改意见的报告和草案修改稿、草案表决稿" = .yes := by
  unfold applies_f3694bfb8133_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f3694bfb8133_27 e
example : tests check_f3694bfb8133_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f3694bfb8133_27 (fun _ => false) e = false := rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第二十一条（节选）　本办法应用中的具体问题由河北省公安厅负责解释。
指定办理主体与事项
-/
def check_899137d7a792_21 : Rule :=
  ⟨"河北省公安厅", "负责解释", .responsible⟩
def applies_899137d7a792_21 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法应用中的具体问题" && review check_899137d7a792_21 e == .carriedOut
theorem rule_899137d7a792_21 (s : String → Bool) (e : Evidence) :
    applies_899137d7a792_21 s e = true ↔ s "本办法应用中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "河北省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "河北省公安厅" "负责解释" = .yes := by
  unfold applies_899137d7a792_21
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_899137d7a792_21 e
example : tests check_899137d7a792_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_899137d7a792_21 (fun _ => false) e = false := rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第五条（节选）　省、设区的市、县级征兵工作领导小组负责统筹协调本行政区域的征兵工作，协调决定涉及多个部门职责的重要事项，研究解决征兵工作重大问题。
职责主体与前置条件
-/
def check_e6db9c955604_5 : Rule :=
  ⟨"省、设区的市、县级征兵工作领导小组", "统筹协调本行政区域的征兵工作", .responsible⟩
def applies_e6db9c955604_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_e6db9c955604_5 e == .carriedOut
theorem rule_e6db9c955604_5 (s : String → Bool) (e : Evidence) :
    applies_e6db9c955604_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省、设区的市、县级征兵工作领导小组" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统筹协调本行政区域的征兵工作" = .yes ∧ e.conditions = .yes ∧ e.action "省、设区的市、县级征兵工作领导小组" "统筹协调本行政区域的征兵工作" = .yes := by
  unfold applies_e6db9c955604_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e6db9c955604_5 e
example : tests check_e6db9c955604_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e6db9c955604_5 (fun _ => false) e = false := rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十一条（节选）　征集地的县级以上人民政府征兵办公室统一组织征兵政治考核，本级公安机关具体负责实施，有关单位予以协助。
职责主体与前置条件
-/
def check_e6db9c955604_31 : Rule :=
  ⟨"本级公安机关", "实施", .responsible⟩
def applies_e6db9c955604_31 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "征集地的县级以上人民政府征兵办公室统一组织征兵政治考核" && review check_e6db9c955604_31 e == .carriedOut
theorem rule_e6db9c955604_31 (s : String → Bool) (e : Evidence) :
    applies_e6db9c955604_31 s e = true ↔ s "征集地的县级以上人民政府征兵办公室统一组织征兵政治考核" = true ∧
    e.sameCase = true ∧ e.identity "本级公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级公安机关" "实施" = .yes := by
  unfold applies_e6db9c955604_31
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e6db9c955604_31 e
example : tests check_e6db9c955604_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e6db9c955604_31 (fun _ => false) e = false := rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十六条（节选）　本条例具体应用问题，由河北省公安厅负责解释。
指定办理主体与事项
-/
def check_993d59fb52a0_26 : Rule :=
  ⟨"河北省公安厅", "负责解释", .responsible⟩
def applies_993d59fb52a0_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例具体应用问题" && review check_993d59fb52a0_26 e == .carriedOut
theorem rule_993d59fb52a0_26 (s : String → Bool) (e : Evidence) :
    applies_993d59fb52a0_26 s e = true ↔ s "本条例具体应用问题" = true ∧
    e.sameCase = true ∧ e.identity "河北省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "河北省公安厅" "负责解释" = .yes := by
  unfold applies_993d59fb52a0_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_993d59fb52a0_26 e
example : tests check_993d59fb52a0_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_993d59fb52a0_26 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
