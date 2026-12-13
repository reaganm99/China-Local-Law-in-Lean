import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第五条（节选）　审计机关依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
明示公职主体的承办范围
-/
def check_81c1be8200d1_5 : Rule :=
  ⟨"审计机关", "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉", .responsible⟩
def applies_81c1be8200d1_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_81c1be8200d1_5 e == .carriedOut
theorem rule_81c1be8200d1_5 (s : String → Bool) (e : Evidence) :
    applies_81c1be8200d1_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "审计机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes ∧ e.conditions = .yes ∧ e.action "审计机关" "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes := by
  unfold applies_81c1be8200d1_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_81c1be8200d1_5 e
example : tests check_81c1be8200d1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_81c1be8200d1_5 (fun _ => false) e = false := rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十三条（节选）　（五）农业农村部门负责对渔业水体污染事故和畜禽养殖引发的突发生态环境事件的预防和应急工作实施监督管理；
明示公职主体的承办范围
-/
def check_35b3ceb95a12_83 : Rule :=
  ⟨"（五）农业农村部门", "负责对渔业水体污染事故和畜禽养殖引发的突发生态环境事件的预防和应急工作实施监督管理", .responsible⟩
def applies_35b3ceb95a12_83 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_35b3ceb95a12_83 e == .carriedOut
theorem rule_35b3ceb95a12_83 (s : String → Bool) (e : Evidence) :
    applies_35b3ceb95a12_83 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（五）农业农村部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责对渔业水体污染事故和畜禽养殖引发的突发生态环境事件的预防和应急工作实施监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "（五）农业农村部门" "负责对渔业水体污染事故和畜禽养殖引发的突发生态环境事件的预防和应急工作实施监督管理" = .yes := by
  unfold applies_35b3ceb95a12_83
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_35b3ceb95a12_83 e
example : tests check_35b3ceb95a12_83 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_35b3ceb95a12_83 (fun _ => false) e = false := rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十七条（节选）　（五）其他有关部门在各自职责范围内做好突发事件应对管理相关工作。
明示公职主体的承办范围
-/
def check_423c1931157d_17 : Rule :=
  ⟨"（五）其他有关部门", "在各自职责范围内做好突发事件应对管理相关工作", .responsible⟩
def applies_423c1931157d_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_423c1931157d_17 e == .carriedOut
theorem rule_423c1931157d_17 (s : String → Bool) (e : Evidence) :
    applies_423c1931157d_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（五）其他有关部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "在各自职责范围内做好突发事件应对管理相关工作" = .yes ∧ e.conditions = .yes ∧ e.action "（五）其他有关部门" "在各自职责范围内做好突发事件应对管理相关工作" = .yes := by
  unfold applies_423c1931157d_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_423c1931157d_17 e
example : tests check_423c1931157d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_423c1931157d_17 (fun _ => false) e = false := rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十条（节选）　县级以上人民政府价格主管部门依法对行政事业性收费行为进行监督检查，对违法行为实施行政处罚。
明示公职主体的承办范围
-/
def check_c7cd60342733_30 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "依法对行政事业性收费行为进行监督检查，对违法行为实施行政处罚", .responsible⟩
def applies_c7cd60342733_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c7cd60342733_30 e == .carriedOut
theorem rule_c7cd60342733_30 (s : String → Bool) (e : Evidence) :
    applies_c7cd60342733_30 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府价格主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法对行政事业性收费行为进行监督检查，对违法行为实施行政处罚" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府价格主管部门" "依法对行政事业性收费行为进行监督检查，对违法行为实施行政处罚" = .yes := by
  unfold applies_c7cd60342733_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c7cd60342733_30 e
example : tests check_c7cd60342733_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c7cd60342733_30 (fun _ => false) e = false := rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第六条（节选）　在长江防护林体系规划、建设、保护、管理工作中做出显著成绩的单位和个人，由人民政府给予表彰和奖励。
指定单位办理及其前提
-/
def check_57f5748c07d4_6 : Rule :=
  ⟨"人民政府", "给予表彰和奖励", .responsible⟩
def applies_57f5748c07d4_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "在长江防护林体系规划、建设、保护、管理工作中做出显著成绩的单位和个人" && review check_57f5748c07d4_6 e == .carriedOut
theorem rule_57f5748c07d4_6 (s : String → Bool) (e : Evidence) :
    applies_57f5748c07d4_6 s e = true ↔ s "在长江防护林体系规划、建设、保护、管理工作中做出显著成绩的单位和个人" = true ∧
    e.sameCase = true ∧ e.identity "人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "给予表彰和奖励" = .yes ∧ e.conditions = .yes ∧ e.action "人民政府" "给予表彰和奖励" = .yes := by
  unfold applies_57f5748c07d4_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_57f5748c07d4_6 e
example : tests check_57f5748c07d4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_57f5748c07d4_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
