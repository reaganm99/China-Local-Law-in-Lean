import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十七条（节选）　省人大常委会受理对由其任命的国家机关工作人员的信访事项，并依法处理。
职责分配中的具体承办事项
-/
def check_95416d903dba_27 : Rule :=
  ⟨"省人大常委会", "受理对由其任命的国家机关工作人员的信访事项", .responsible⟩
def applies_95416d903dba_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_95416d903dba_27 e == .carriedOut
theorem rule_95416d903dba_27 (s : String → Bool) (e : Evidence) :
    applies_95416d903dba_27 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "受理对由其任命的国家机关工作人员的信访事项" = .yes ∧ e.conditions = .yes ∧ e.action "省人大常委会" "受理对由其任命的国家机关工作人员的信访事项" = .yes := by
  unfold applies_95416d903dba_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_95416d903dba_27 e
example : tests check_95416d903dba_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_95416d903dba_27 (fun _ => false) e = false := rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十一条（节选）　常务委员会行使监督职权，由常务委员会代表工作部门向本级人民代表大会代表通报，由常务委员会办公厅（室）向社会公布。
职责分配中的具体承办事项
-/
def check_4c1bc09cc0a7_71 : Rule :=
  ⟨"常务委员会", "行使监督职权", .responsible⟩
def applies_4c1bc09cc0a7_71 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_4c1bc09cc0a7_71 e == .carriedOut
theorem rule_4c1bc09cc0a7_71 (s : String → Bool) (e : Evidence) :
    applies_4c1bc09cc0a7_71 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "行使监督职权" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会" "行使监督职权" = .yes := by
  unfold applies_4c1bc09cc0a7_71
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4c1bc09cc0a7_71 e
example : tests check_4c1bc09cc0a7_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4c1bc09cc0a7_71 (fun _ => false) e = false := rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第六条（节选）　黑河市、绥芬河市人民政府在合作区设立的边境经济合作区管理委员会（以下简称管委会），代表市人民政府行使本条例规定的以及省、市人民政府授予的各项权力，对合作区内经济贸易合作实行统一领导和管理。
职责分配中的具体承办事项
-/
def check_dbb87c3a9025_6 : Rule :=
  ⟨"代表市人民政府", "行使本条例规定的以及省、市人民政府授予的各项权力", .responsible⟩
def applies_dbb87c3a9025_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "黑河市、绥芬河市人民政府在合作区设立的边境经济合作区管理委员会（以下简称管委会）" && review check_dbb87c3a9025_6 e == .carriedOut
theorem rule_dbb87c3a9025_6 (s : String → Bool) (e : Evidence) :
    applies_dbb87c3a9025_6 s e = true ↔ s "黑河市、绥芬河市人民政府在合作区设立的边境经济合作区管理委员会（以下简称管委会）" = true ∧
    e.sameCase = true ∧ e.identity "代表市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "行使本条例规定的以及省、市人民政府授予的各项权力" = .yes ∧ e.conditions = .yes ∧ e.action "代表市人民政府" "行使本条例规定的以及省、市人民政府授予的各项权力" = .yes := by
  unfold applies_dbb87c3a9025_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_dbb87c3a9025_6 e
example : tests check_dbb87c3a9025_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_dbb87c3a9025_6 (fun _ => false) e = false := rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十条（节选）　县级以上红十字会依法承担遗体和眼角膜捐献的登记工作。
职责分配中的具体承办事项
-/
def check_2890d68474e8_10 : Rule :=
  ⟨"县级以上红十字会", "依法承担遗体和眼角膜捐献的登记工作", .responsible⟩
def applies_2890d68474e8_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_2890d68474e8_10 e == .carriedOut
theorem rule_2890d68474e8_10 (s : String → Bool) (e : Evidence) :
    applies_2890d68474e8_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上红十字会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法承担遗体和眼角膜捐献的登记工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上红十字会" "依法承担遗体和眼角膜捐献的登记工作" = .yes := by
  unfold applies_2890d68474e8_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2890d68474e8_10 e
example : tests check_2890d68474e8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2890d68474e8_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
