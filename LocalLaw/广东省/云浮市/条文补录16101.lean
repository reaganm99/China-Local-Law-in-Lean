import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第三十三条（节选）　违反本条例第十五条第二款规定，在城市市区内的道路、居民区和其他公共区域搭设灵棚，吹打念经，抛撒、焚烧丧葬祭奠物品的，由民政部门予以制止；
分句明示条件·完整前件与指定办理分支
-/
def check_d797307f3cdf_33 : Rule :=
  ⟨"违反本条例第十五条第二款规定，在城市市区内的道路、居民区和其他公共区域搭设灵棚，吹打念经，抛撒、焚烧丧葬祭奠物品的", "由民政部门予以制止", .assignment⟩
theorem rule_d797307f3cdf_33 (e : Evidence) :
    applyRule check_d797307f3cdf_33 e = result check_d797307f3cdf_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d797307f3cdf_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d797307f3cdf_33.response = .yes :=
  triggered_iff check_d797307f3cdf_33 e
example : tests check_d797307f3cdf_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十五条（节选）　因调整畜牧业发展规划、国土空间规划以及划定、调整畜禽禁养区，或者因对污染严重的畜禽养殖密集区域进行综合整治，致使畜禽养殖者遭受经济损失的，由市、县（市、区）人民政府根据损失情况依法予以补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_212ff0d5ddb7_25 : Rule :=
  ⟨"因调整畜牧业发展规划、国土空间规划以及划定、调整畜禽禁养区，或者因对污染严重的畜禽养殖密集区域进行综合整治，致使畜禽养殖者遭受经济损失的", "由市、县（市、区）人民政府根据损失情况依法予以补偿", .assignment⟩
theorem rule_212ff0d5ddb7_25 (e : Evidence) :
    applyRule check_212ff0d5ddb7_25 e = result check_212ff0d5ddb7_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_212ff0d5ddb7_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_212ff0d5ddb7_25.response = .yes :=
  triggered_iff check_212ff0d5ddb7_25 e
example : tests check_212ff0d5ddb7_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
