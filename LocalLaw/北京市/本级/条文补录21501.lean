import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十九条（节选）　副秘书长协助秘书长工作。
协同办理与事项范围
-/
def check_0c0e9e376f6f_19 : Rule :=
  ⟨"副秘书长", "协助秘书长工作", .responsible⟩
def applies_0c0e9e376f6f_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_0c0e9e376f6f_19 e == .carriedOut
theorem rule_0c0e9e376f6f_19 (s : String → Bool) (e : Evidence) :
    applies_0c0e9e376f6f_19 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "副秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助秘书长工作" = .yes ∧ e.conditions = .yes ∧ e.action "副秘书长" "协助秘书长工作" = .yes := by
  unfold applies_0c0e9e376f6f_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0c0e9e376f6f_19 e
example : tests check_0c0e9e376f6f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0c0e9e376f6f_19 (fun _ => false) e = false := rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十九条（节选）　安全生产监督管理由生产经营活动所在地人民政府以及负有安全生产监督管理职责的部门实施。
指定承办关系与权限
-/
def check_714a6aeecc12_39 : Rule :=
  ⟨"生产经营活动所在地人民政府以及负有安全生产监督管理职责的部门", "安全生产监督管理", .responsible⟩
def applies_714a6aeecc12_39 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_714a6aeecc12_39 e == .carriedOut
theorem rule_714a6aeecc12_39 (s : String → Bool) (e : Evidence) :
    applies_714a6aeecc12_39 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "生产经营活动所在地人民政府以及负有安全生产监督管理职责的部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "安全生产监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "生产经营活动所在地人民政府以及负有安全生产监督管理职责的部门" "安全生产监督管理" = .yes := by
  unfold applies_714a6aeecc12_39
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_714a6aeecc12_39 e
example : tests check_714a6aeecc12_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_714a6aeecc12_39 (fun _ => false) e = false := rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十八条（节选）　乡、民族乡、镇设立居民委员会的，乡、民族乡、镇人民政府履行本办法规定的街道办事处的职责。
职责分配中的具体承办事项
-/
def check_d951e40849cc_38 : Rule :=
  ⟨"乡、民族乡、镇人民政府", "履行本办法规定的街道办事处的职责", .responsible⟩
def applies_d951e40849cc_38 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "乡、民族乡、镇设立居民委员会的" && review check_d951e40849cc_38 e == .carriedOut
theorem rule_d951e40849cc_38 (s : String → Bool) (e : Evidence) :
    applies_d951e40849cc_38 s e = true ↔ s "乡、民族乡、镇设立居民委员会的" = true ∧
    e.sameCase = true ∧ e.identity "乡、民族乡、镇人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行本办法规定的街道办事处的职责" = .yes ∧ e.conditions = .yes ∧ e.action "乡、民族乡、镇人民政府" "履行本办法规定的街道办事处的职责" = .yes := by
  unfold applies_d951e40849cc_38
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d951e40849cc_38 e
example : tests check_d951e40849cc_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d951e40849cc_38 (fun _ => false) e = false := rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第四十一条（节选）　街道设立村民委员会的，街道办事处履行本办法规定的乡、民族乡、镇人民政府的职责。
职责分配中的具体承办事项
-/
def check_7a1c3c943ebe_41 : Rule :=
  ⟨"街道办事处", "履行本办法规定的乡、民族乡、镇人民政府的职责", .responsible⟩
def applies_7a1c3c943ebe_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "街道设立村民委员会的" && review check_7a1c3c943ebe_41 e == .carriedOut
theorem rule_7a1c3c943ebe_41 (s : String → Bool) (e : Evidence) :
    applies_7a1c3c943ebe_41 s e = true ↔ s "街道设立村民委员会的" = true ∧
    e.sameCase = true ∧ e.identity "街道办事处" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行本办法规定的乡、民族乡、镇人民政府的职责" = .yes ∧ e.conditions = .yes ∧ e.action "街道办事处" "履行本办法规定的乡、民族乡、镇人民政府的职责" = .yes := by
  unfold applies_7a1c3c943ebe_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7a1c3c943ebe_41 e
example : tests check_7a1c3c943ebe_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7a1c3c943ebe_41 (fun _ => false) e = false := rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五条（节选）　本市市、区、乡镇（街道）建立河长制，分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
监督、指导与职权范围
-/
def check_c07088b7d566_5 : Rule :=
  ⟨"分级分段组织", "领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作", .responsible⟩
def applies_c07088b7d566_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本市市、区、乡镇（街道）建立河长制" && review check_c07088b7d566_5 e == .carriedOut
theorem rule_c07088b7d566_5 (s : String → Bool) (e : Evidence) :
    applies_c07088b7d566_5 s e = true ↔ s "本市市、区、乡镇（街道）建立河长制" = true ∧
    e.sameCase = true ∧ e.identity "分级分段组织" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作" = .yes ∧ e.conditions = .yes ∧ e.action "分级分段组织" "领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作" = .yes := by
  unfold applies_c07088b7d566_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c07088b7d566_5 e
example : tests check_c07088b7d566_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c07088b7d566_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
