import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第二条（节选）　审计机关依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
明示公职主体的承办范围
-/
def check_6a4c89ac941f_2 : Rule :=
  ⟨"审计机关", "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉", .responsible⟩
def applies_6a4c89ac941f_2 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_6a4c89ac941f_2 e == .carriedOut
theorem rule_6a4c89ac941f_2 (s : String → Bool) (e : Evidence) :
    applies_6a4c89ac941f_2 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "审计机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes ∧ e.conditions = .yes ∧ e.action "审计机关" "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes := by
  unfold applies_6a4c89ac941f_2
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6a4c89ac941f_2 e
example : tests check_6a4c89ac941f_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6a4c89ac941f_2 (fun _ => false) e = false := rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十三条（节选）　用人单位违反本条例第二十条第（六）项、第（七）项规定，以实习名义招用高等院校、中等职业学校在校学生的，或者招用无相应职业资格证书人员从事特殊工种的，由人力社保部门责令改正，并按照每招用一人处以五百元罚款。
指定单位办理及其前提
-/
def check_afe5a4bb5fd6_33 : Rule :=
  ⟨"人力社保部门", "责令改正，并按照每招用一人处以五百元罚款", .responsible⟩
def applies_afe5a4bb5fd6_33 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "用人单位违反本条例第二十条第（六）项、第（七）项规定，以实习名义招用高等院校、中等职业学校在校学生的，或者招用无相应职业资格证书人员从事特殊工种的" && review check_afe5a4bb5fd6_33 e == .carriedOut
theorem rule_afe5a4bb5fd6_33 (s : String → Bool) (e : Evidence) :
    applies_afe5a4bb5fd6_33 s e = true ↔ s "用人单位违反本条例第二十条第（六）项、第（七）项规定，以实习名义招用高等院校、中等职业学校在校学生的，或者招用无相应职业资格证书人员从事特殊工种的" = true ∧
    e.sameCase = true ∧ e.identity "人力社保部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，并按照每招用一人处以五百元罚款" = .yes ∧ e.conditions = .yes ∧ e.action "人力社保部门" "责令改正，并按照每招用一人处以五百元罚款" = .yes := by
  unfold applies_afe5a4bb5fd6_33
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_afe5a4bb5fd6_33 e
example : tests check_afe5a4bb5fd6_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_afe5a4bb5fd6_33 (fun _ => false) e = false := rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十七条（节选）　卫生健康部门会同有关部门加强急救医疗服务网络建设，结合实际建设区域紧急医学救援基地和各类医疗应急专业队伍，配备相应的医疗救治物资和设施设备，提高医疗卫生机构应对各类突发事件的救治能力。
明示公职主体的承办范围
-/
def check_17aebc376d83_37 : Rule :=
  ⟨"卫生健康部门", "会同有关部门加强急救医疗服务网络建设，结合实际建设区域紧急医学救援基地和各类医疗应急专业队伍，配备相应的医疗救治物资和设施设备，提高医疗卫生机构应对各类突发事件的救治能力", .responsible⟩
def applies_17aebc376d83_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_17aebc376d83_37 e == .carriedOut
theorem rule_17aebc376d83_37 (s : String → Bool) (e : Evidence) :
    applies_17aebc376d83_37 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "卫生健康部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同有关部门加强急救医疗服务网络建设，结合实际建设区域紧急医学救援基地和各类医疗应急专业队伍，配备相应的医疗救治物资和设施设备，提高医疗卫生机构应对各类突发事件的救治能力" = .yes ∧ e.conditions = .yes ∧ e.action "卫生健康部门" "会同有关部门加强急救医疗服务网络建设，结合实际建设区域紧急医学救援基地和各类医疗应急专业队伍，配备相应的医疗救治物资和设施设备，提高医疗卫生机构应对各类突发事件的救治能力" = .yes := by
  unfold applies_17aebc376d83_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_17aebc376d83_37 e
example : tests check_17aebc376d83_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_17aebc376d83_37 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
