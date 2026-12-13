import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第七条（节选）　市文物、规划、建设管理、国土资源、环境保护、综合执法、公安、林业、旅游、工商、水务、交通等有关部门和尖草坪区、阳曲县人民政府按照各自职责做好景区的有关工作，并根据有关法律、法规及本办法的规定实施行政处罚。
明示公职主体的承办范围
-/
def check_bf479d4cf2c6_7 : Rule :=
  ⟨"市文物、规划、建设管理、国土资源、环境保护、综合执法、公安、林业、旅游、工商、水务、交通等有关部门和尖草坪区、阳曲县人民政府", "按照各自职责做好景区的有关工作，并根据有关法律、法规及本办法的规定实施行政处罚", .responsible⟩
def applies_bf479d4cf2c6_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bf479d4cf2c6_7 e == .carriedOut
theorem rule_bf479d4cf2c6_7 (s : String → Bool) (e : Evidence) :
    applies_bf479d4cf2c6_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市文物、规划、建设管理、国土资源、环境保护、综合执法、公安、林业、旅游、工商、水务、交通等有关部门和尖草坪区、阳曲县人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照各自职责做好景区的有关工作，并根据有关法律、法规及本办法的规定实施行政处罚" = .yes ∧ e.conditions = .yes ∧ e.action "市文物、规划、建设管理、国土资源、环境保护、综合执法、公安、林业、旅游、工商、水务、交通等有关部门和尖草坪区、阳曲县人民政府" "按照各自职责做好景区的有关工作，并根据有关法律、法规及本办法的规定实施行政处罚" = .yes := by
  unfold applies_bf479d4cf2c6_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bf479d4cf2c6_7 e
example : tests check_bf479d4cf2c6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bf479d4cf2c6_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
