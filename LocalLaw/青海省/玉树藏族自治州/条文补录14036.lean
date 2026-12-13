import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十条（节选）　任何组织和个人不得擅自设置、移动、涂改或者损毁标志牌。
并列主体的禁止行为
-/
def check_2523b0ec3d4b_20 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "擅自设置、移动、涂改或者损毁标志牌"⟩
theorem rule_2523b0ec3d4b_20 (e : Evidence) :
    assess check_2523b0ec3d4b_20 e = judge check_2523b0ec3d4b_20.mode .yes ↔ e.applied check_2523b0ec3d4b_20.context = .yes ∧
      (∃ c ∈ check_2523b0ec3d4b_20.categories, e.identity c = .yes) ∧ e.observed check_2523b0ec3d4b_20.action = .yes :=
  observed_iff check_2523b0ec3d4b_20 e
example : tests check_2523b0ec3d4b_20 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十七条（节选）　任何单位和个人不得侵占、损坏树木、花草、雕塑和其他景观设施。
并列主体的禁止行为
-/
def check_925c3ed63582_27 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、损坏树木、花草、雕塑和其他景观设施"⟩
theorem rule_925c3ed63582_27 (e : Evidence) :
    assess check_925c3ed63582_27 e = judge check_925c3ed63582_27.mode .yes ↔ e.applied check_925c3ed63582_27.context = .yes ∧
      (∃ c ∈ check_925c3ed63582_27.categories, e.identity c = .yes) ∧ e.observed check_925c3ed63582_27.action = .yes :=
  observed_iff check_925c3ed63582_27 e
example : tests check_925c3ed63582_27 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十条（节选）　产生生活垃圾、餐厨垃圾的单位和个人应当按照规定的地点、时间等要求，将生活垃圾、餐厨垃圾投放到指定的垃圾容器内或者收集场所，并按照县(市)人民政府规定的收费标准缴纳垃圾处理费。
并列主体的行为义务
-/
def check_925c3ed63582_30 : Rule :=
  ⟨"产生生活垃圾、餐厨垃圾的单位和个人", [.unit, .individual], .duty, "按照规定的地点、时间等要求，将生活垃圾、餐厨垃圾投放到指定的垃圾容器内或者收集场所，并按照县(市)人民政府规定的收费标准缴纳垃圾处理费"⟩
theorem rule_925c3ed63582_30 (e : Evidence) :
    assess check_925c3ed63582_30 e = judge check_925c3ed63582_30.mode .yes ↔ e.applied check_925c3ed63582_30.context = .yes ∧
      (∃ c ∈ check_925c3ed63582_30.categories, e.identity c = .yes) ∧ e.observed check_925c3ed63582_30.action = .yes :=
  observed_iff check_925c3ed63582_30 e
example : tests check_925c3ed63582_30 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十六条（节选）　任何单位和个人不得擅自在江河、湖泊新建、改建或者扩大排污口。
并列主体的禁止行为
-/
def check_5548bee23828_26 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自在江河、湖泊新建、改建或者扩大排污口"⟩
theorem rule_5548bee23828_26 (e : Evidence) :
    assess check_5548bee23828_26 e = judge check_5548bee23828_26.mode .yes ↔ e.applied check_5548bee23828_26.context = .yes ∧
      (∃ c ∈ check_5548bee23828_26.categories, e.identity c = .yes) ∧ e.observed check_5548bee23828_26.action = .yes :=
  observed_iff check_5548bee23828_26 e
example : tests check_5548bee23828_26 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
