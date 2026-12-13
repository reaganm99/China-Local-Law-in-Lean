import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第三条（节选）　省人大常委会人事任免工作机构（以下简称任免工作机构）承担任前审查和任后监督的具体工作。
职责分配中的具体承办事项
-/
def check_696ac2433f5d_3 : Rule :=
  ⟨"省人大常委会人事任免工作机构（以下简称任免工作机构）", "承担任前审查和任后监督的具体工作", .responsible⟩
def applies_696ac2433f5d_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_696ac2433f5d_3 e == .carriedOut
theorem rule_696ac2433f5d_3 (s : String → Bool) (e : Evidence) :
    applies_696ac2433f5d_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人大常委会人事任免工作机构（以下简称任免工作机构）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "承担任前审查和任后监督的具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人大常委会人事任免工作机构（以下简称任免工作机构）" "承担任前审查和任后监督的具体工作" = .yes := by
  unfold applies_696ac2433f5d_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_696ac2433f5d_3 e
example : tests check_696ac2433f5d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_696ac2433f5d_3 (fun _ => false) e = false := rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十条（节选）　副秘书长协助秘书长工作。
协同办理与事项范围
-/
def check_718df954bca4_20 : Rule :=
  ⟨"副秘书长", "协助秘书长工作", .responsible⟩
def applies_718df954bca4_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_718df954bca4_20 e == .carriedOut
theorem rule_718df954bca4_20 (s : String → Bool) (e : Evidence) :
    applies_718df954bca4_20 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "副秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助秘书长工作" = .yes ∧ e.conditions = .yes ∧ e.action "副秘书长" "协助秘书长工作" = .yes := by
  unfold applies_718df954bca4_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_718df954bca4_20 e
example : tests check_718df954bca4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_718df954bca4_20 (fun _ => false) e = false := rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第二十八条（节选）　县级以上人民政府农业机械行政主管部门所属的农业机械安全监督管理机构（以下简称农机监理机构）具体负责实施本行政区域内农业机械安全监督管理工作。
职责分配中的具体承办事项
-/
def check_ad99656251ee_28 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门所属的农业机械安全监督管理机构（以下简称农机监理机构）", "具体负责实施本行政区域内农业机械安全监督管理工作", .responsible⟩
def applies_ad99656251ee_28 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ad99656251ee_28 e == .carriedOut
theorem rule_ad99656251ee_28 (s : String → Bool) (e : Evidence) :
    applies_ad99656251ee_28 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府农业机械行政主管部门所属的农业机械安全监督管理机构（以下简称农机监理机构）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "具体负责实施本行政区域内农业机械安全监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府农业机械行政主管部门所属的农业机械安全监督管理机构（以下简称农机监理机构）" "具体负责实施本行政区域内农业机械安全监督管理工作" = .yes := by
  unfold applies_ad99656251ee_28
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ad99656251ee_28 e
example : tests check_ad99656251ee_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ad99656251ee_28 (fun _ => false) e = false := rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十条（节选）　征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织，由本级卫生健康部门、公安机关分别负责实施，相关单位予以协助。
指定承办关系与权限
-/
def check_57076d6f3e8a_20 : Rule :=
  ⟨"征集地的县级以上人民政府征兵办公室", "征兵体格检查、政治考核", .responsible⟩
def applies_57076d6f3e8a_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_57076d6f3e8a_20 e == .carriedOut
theorem rule_57076d6f3e8a_20 (s : String → Bool) (e : Evidence) :
    applies_57076d6f3e8a_20 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "征集地的县级以上人民政府征兵办公室" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "征兵体格检查、政治考核" = .yes ∧ e.conditions = .yes ∧ e.action "征集地的县级以上人民政府征兵办公室" "征兵体格检查、政治考核" = .yes := by
  unfold applies_57076d6f3e8a_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_57076d6f3e8a_20 e
example : tests check_57076d6f3e8a_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_57076d6f3e8a_20 (fun _ => false) e = false := rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第八条（节选）　省、市、县（市、区）、乡镇（街道）建立河长、湖长制，分级分段组织领导本行政区域内河道湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
监督、指导与职权范围
-/
def check_4cf22a455649_8 : Rule :=
  ⟨"分级分段组织", "领导本行政区域内河道湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作", .responsible⟩
def applies_4cf22a455649_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "省、市、县（市、区）、乡镇（街道）建立河长、湖长制" && review check_4cf22a455649_8 e == .carriedOut
theorem rule_4cf22a455649_8 (s : String → Bool) (e : Evidence) :
    applies_4cf22a455649_8 s e = true ↔ s "省、市、县（市、区）、乡镇（街道）建立河长、湖长制" = true ∧
    e.sameCase = true ∧ e.identity "分级分段组织" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "领导本行政区域内河道湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作" = .yes ∧ e.conditions = .yes ∧ e.action "分级分段组织" "领导本行政区域内河道湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作" = .yes := by
  unfold applies_4cf22a455649_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4cf22a455649_8 e
example : tests check_4cf22a455649_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4cf22a455649_8 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
