import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十六条（节选）　对重点处理的代表建议、批评和意见，由本级人大常委会领导按照分工负责督办，县级以上地方各级人大专门委员会、常委会工作机构会同有关部门跟踪督办。
监督、指导与职权范围
-/
def check_e934690c6559_26 : Rule :=
  ⟨"本级人大常委会", "领导按照分工负责督办", .responsible⟩
def applies_e934690c6559_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "对重点处理的代表建议、批评和意见" && review check_e934690c6559_26 e == .carriedOut
theorem rule_e934690c6559_26 (s : String → Bool) (e : Evidence) :
    applies_e934690c6559_26 s e = true ↔ s "对重点处理的代表建议、批评和意见" = true ∧
    e.sameCase = true ∧ e.identity "本级人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "领导按照分工负责督办" = .yes ∧ e.conditions = .yes ∧ e.action "本级人大常委会" "领导按照分工负责督办" = .yes := by
  unfold applies_e934690c6559_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e934690c6559_26 e
example : tests check_e934690c6559_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e934690c6559_26 (fun _ => false) e = false := rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第四条（节选）　省人民政府农业、林业行政部门主管本行政区域内园艺植物新品种的保护管理工作，按照职责分工，分别负责园艺植物新品种的注册登记工作。
职责分配中的具体承办事项
-/
def check_d5fb545428a6_4 : Rule :=
  ⟨"省人民政府农业、林业行政部门", "主管本行政区域内园艺植物新品种的保护管理工作", .responsible⟩
def applies_d5fb545428a6_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d5fb545428a6_4 e == .carriedOut
theorem rule_d5fb545428a6_4 (s : String → Bool) (e : Evidence) :
    applies_d5fb545428a6_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府农业、林业行政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主管本行政区域内园艺植物新品种的保护管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府农业、林业行政部门" "主管本行政区域内园艺植物新品种的保护管理工作" = .yes := by
  unfold applies_d5fb545428a6_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d5fb545428a6_4 e
example : tests check_d5fb545428a6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d5fb545428a6_4 (fun _ => false) e = false := rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第五条（节选）　各级人民政府要加强对行政事业性收费工作的统一领导，各级物价、财政行政主管部门主管行政事业性收费工作。
职责分配中的具体承办事项
-/
def check_fc47210bdaa4_5 : Rule :=
  ⟨"各级物价、财政行政主管部门", "主管行政事业性收费工作", .responsible⟩
def applies_fc47210bdaa4_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各级人民政府要加强对行政事业性收费工作的统一领导" && review check_fc47210bdaa4_5 e == .carriedOut
theorem rule_fc47210bdaa4_5 (s : String → Bool) (e : Evidence) :
    applies_fc47210bdaa4_5 s e = true ↔ s "各级人民政府要加强对行政事业性收费工作的统一领导" = true ∧
    e.sameCase = true ∧ e.identity "各级物价、财政行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主管行政事业性收费工作" = .yes ∧ e.conditions = .yes ∧ e.action "各级物价、财政行政主管部门" "主管行政事业性收费工作" = .yes := by
  unfold applies_fc47210bdaa4_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fc47210bdaa4_5 e
example : tests check_fc47210bdaa4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fc47210bdaa4_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
