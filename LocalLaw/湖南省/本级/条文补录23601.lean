import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三条（节选）　县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并由本级人民政府消防救援机构具体负责实施。
指定单位办理及其前提
-/
def check_043552042f00_3 : Rule :=
  ⟨"本级人民政府消防救援机构", "具体负责实施", .responsible⟩
def applies_043552042f00_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并" && review check_043552042f00_3 e == .carriedOut
theorem rule_043552042f00_3 (s : String → Bool) (e : Evidence) :
    applies_043552042f00_3 s e = true ↔ s "县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并" = true ∧
    e.sameCase = true ∧ e.identity "本级人民政府消防救援机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "具体负责实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级人民政府消防救援机构" "具体负责实施" = .yes := by
  unfold applies_043552042f00_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_043552042f00_3 e
example : tests check_043552042f00_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_043552042f00_3 (fun _ => false) e = false := rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第四条（节选）　县级以上人民政府林业主管部门管理本行政区域内的林业工作。
明示公职主体的承办范围
-/
def check_fd04f3864540_4 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "管理本行政区域内的林业工作", .responsible⟩
def applies_fd04f3864540_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_fd04f3864540_4 e == .carriedOut
theorem rule_fd04f3864540_4 (s : String → Bool) (e : Evidence) :
    applies_fd04f3864540_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府林业主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理本行政区域内的林业工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府林业主管部门" "管理本行政区域内的林业工作" = .yes := by
  unfold applies_fd04f3864540_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fd04f3864540_4 e
example : tests check_fd04f3864540_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fd04f3864540_4 (fun _ => false) e = false := rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第三条（节选）　县级以上气象主管机构会同水利、农业农村、林业、自然资源、生态环境、住房和城乡建设、交通运输、文化和旅游、应急管理、教育、公安、民政和广播电视等有关部门，研究制定本行政区域内极端天气防灾避险制度，在信息共享、灾情研判、预报预警、应急处置上密切合作，共同做好气象灾害防御工作。
列明单位的具体履职事项
-/
def check_079f02ecaa64_3 : Rule :=
  ⟨"县级以上气象主管机构", "会同水利、农业农村、林业、自然资源、生态环境、住房和城乡建设、交通运输、文化和旅游、应急管理、教育、公安、民政和广播电视等有关部门，研究制定本行政区域内极端天气防灾避险制度，在信息共享、灾情研判、预报预警、应急处置上密切合作，共同做好气象灾害防御工作", .responsible⟩
def applies_079f02ecaa64_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_079f02ecaa64_3 e == .carriedOut
theorem rule_079f02ecaa64_3 (s : String → Bool) (e : Evidence) :
    applies_079f02ecaa64_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上气象主管机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同水利、农业农村、林业、自然资源、生态环境、住房和城乡建设、交通运输、文化和旅游、应急管理、教育、公安、民政和广播电视等有关部门，研究制定本行政区域内极端天气防灾避险制度，在信息共享、灾情研判、预报预警、应急处置上密切合作，共同做好气象灾害防御工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上气象主管机构" "会同水利、农业农村、林业、自然资源、生态环境、住房和城乡建设、交通运输、文化和旅游、应急管理、教育、公安、民政和广播电视等有关部门，研究制定本行政区域内极端天气防灾避险制度，在信息共享、灾情研判、预报预警、应急处置上密切合作，共同做好气象灾害防御工作" = .yes := by
  unfold applies_079f02ecaa64_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_079f02ecaa64_3 e
example : tests check_079f02ecaa64_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_079f02ecaa64_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
