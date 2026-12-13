import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十九条（节选）　村（居）民委员会根据秸秆露天禁烧工作的需要,组织群众将禁止露天焚烧秸秆和秸秆综合利用纳入村规民约，开展创建秸秆露天禁烧和综合利用模范村（屯）活动，并协助有关部门、乡（镇）人民政府、街道办事处做好下列工作：（一）对秸秆露天禁烧和综合利用进行管理；（二）建立秸秆露天禁烧网格化监管体系；（三）建立秸秆露天禁烧值班制度和开展秸秆露天禁烧巡查检查；（四）开展秸秆露天禁烧和综合利用的动员、宣传和教育工作。
连续编号分项核对·列举禁令的行为命中
-/
def check_cc5b01ca839c_19 : Rule :=
  ⟨"村（居）民委员会根据秸秆露天禁烧工作的需要,组织群众将禁止露天焚烧秸秆和秸秆综合利用纳入村规民约，开展创建秸秆露天禁烧和综合利用模范村（屯）活动，并协助有关部门、乡（镇）人民政府、街道办事处做好下列工作：", .prohibited, ["对秸秆露天禁烧和综合利用进行管理", "建立秸秆露天禁烧网格化监管体系", "建立秸秆露天禁烧值班制度和开展秸秆露天禁烧巡查检查", "开展秸秆露天禁烧和综合利用的动员、宣传和教育工作"]⟩
theorem rule_cc5b01ca839c_19 (e : Evidence) :
    confirmed check_cc5b01ca839c_19 e = true ↔ e.sameCase = true ∧ e.common check_cc5b01ca839c_19.head = .yes ∧
      (∃ s ∈ check_cc5b01ca839c_19.items, matched check_cc5b01ca839c_19 e s = true) ∧
      (requiresAll check_cc5b01ca839c_19.mode = true → ∀ s ∈ check_cc5b01ca839c_19.items, accounted check_cc5b01ca839c_19 e s = true) :=
  confirmed_iff check_cc5b01ca839c_19 e
set_option maxRecDepth 4096 in
example : tests check_cc5b01ca839c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十五条（节选）　设在高层建筑内部及地下部分的公共餐饮场所除应当符合法律、法规的规定之外，还应当符合下列要求:（一）炉火、烟道等设施应当与可燃物之间采取防火隔热措施；（二）定期对厨房排油烟管道进行检查、维护和保养，及时消除火灾隐患；（三）建立并保留真实、完整的厨房排油烟管道检查、维护和保养记录。
连续编号分项核对·逐项要求的履行记录
-/
def check_414f7201db68_15 : Rule :=
  ⟨"设在高层建筑内部及地下部分的公共餐饮场所除应当符合法律、法规的规定之外，还应当符合下列要求:", .duty, ["炉火、烟道等设施应当与可燃物之间采取防火隔热措施", "定期对厨房排油烟管道进行检查、维护和保养，及时消除火灾隐患", "建立并保留真实、完整的厨房排油烟管道检查、维护和保养记录"]⟩
theorem rule_414f7201db68_15 (e : Evidence) :
    confirmed check_414f7201db68_15 e = true ↔ e.sameCase = true ∧ e.common check_414f7201db68_15.head = .yes ∧
      (∃ s ∈ check_414f7201db68_15.items, matched check_414f7201db68_15 e s = true) ∧
      (requiresAll check_414f7201db68_15.mode = true → ∀ s ∈ check_414f7201db68_15.items, accounted check_414f7201db68_15 e s = true) :=
  confirmed_iff check_414f7201db68_15 e
set_option maxRecDepth 4096 in
example : tests check_414f7201db68_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
