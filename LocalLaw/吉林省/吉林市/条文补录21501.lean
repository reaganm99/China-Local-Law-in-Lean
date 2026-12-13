import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第三条（节选）　市人民政府统一领导全市的养犬管理工作，保证犬只管理必要的人员和经费，配备相应的犬只管理设施设备。
监督、指导与职权范围
-/
def check_c3481f729050_3 : Rule :=
  ⟨"市人民政府", "统一领导全市的养犬管理工作", .responsible⟩
def applies_c3481f729050_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c3481f729050_3 e == .carriedOut
theorem rule_c3481f729050_3 (s : String → Bool) (e : Evidence) :
    applies_c3481f729050_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一领导全市的养犬管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府" "统一领导全市的养犬管理工作" = .yes := by
  unfold applies_c3481f729050_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c3481f729050_3 e
example : tests check_c3481f729050_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c3481f729050_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
