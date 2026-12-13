import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第九条（节选）　新建、改建、扩建建筑物供热用热设施以及其他建设项目涉及供热工程的，应当符合供热专项规划、国家相关建设规范和安全附属设施要求。
完整前件与应办分支
-/
def check_81004d15fdac_9 : Rule :=
  ⟨"新建、改建、扩建建筑物供热用热设施以及其他建设项目涉及供热工程的", "应当符合供热专项规划、国家相关建设规范和安全附属设施要求", .duty⟩
theorem rule_81004d15fdac_9 (e : Evidence) :
    applyRule check_81004d15fdac_9 e = result check_81004d15fdac_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81004d15fdac_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81004d15fdac_9.response = .yes :=
  triggered_iff check_81004d15fdac_9 e
example : tests check_81004d15fdac_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十三条（节选）　养犬人的相关信息发生变更或者饲养的犬只死亡的，应当自变更或者死亡之日起十五日内，到犬只登记部门办理变更登记或者注销手续。
完整前件与应办分支
-/
def check_3ff74e0b5e16_23 : Rule :=
  ⟨"养犬人的相关信息发生变更或者饲养的犬只死亡的", "应当自变更或者死亡之日起十五日内，到犬只登记部门办理变更登记或者注销手续", .duty⟩
theorem rule_3ff74e0b5e16_23 (e : Evidence) :
    applyRule check_3ff74e0b5e16_23 e = result check_3ff74e0b5e16_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ff74e0b5e16_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ff74e0b5e16_23.response = .yes :=
  triggered_iff check_3ff74e0b5e16_23 e
example : tests check_3ff74e0b5e16_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十八条（节选）　在严格管理区内饲养的犬只生育幼犬的，养犬人应当在幼犬出生后九十天内，将超过限养数量的犬只送交符合本条例规定的其他个人、单位饲养或者送交犬只收容留检场所。
完整前件与应办分支
-/
def check_3ff74e0b5e16_28 : Rule :=
  ⟨"在严格管理区内饲养的犬只生育幼犬的", "养犬人应当在幼犬出生后九十天内，将超过限养数量的犬只送交符合本条例规定的其他个人、单位饲养或者送交犬只收容留检场所", .duty⟩
theorem rule_3ff74e0b5e16_28 (e : Evidence) :
    applyRule check_3ff74e0b5e16_28 e = result check_3ff74e0b5e16_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ff74e0b5e16_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ff74e0b5e16_28.response = .yes :=
  triggered_iff check_3ff74e0b5e16_28 e
example : tests check_3ff74e0b5e16_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十六条（节选）　对违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3ff74e0b5e16_46 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_3ff74e0b5e16_46 (e : Evidence) :
    applyRule check_3ff74e0b5e16_46 e = result check_3ff74e0b5e16_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ff74e0b5e16_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ff74e0b5e16_46.response = .yes :=
  triggered_iff check_3ff74e0b5e16_46 e
example : tests check_3ff74e0b5e16_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十八条（节选）　法律、行政法规和甘肃省地方性法规对古树名木保护管理另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_c4951651c347_38 : Rule :=
  ⟨"法律、行政法规和甘肃省地方性法规对古树名木保护管理另有规定的", "依照其规定", .referral⟩
theorem rule_c4951651c347_38 (e : Evidence) :
    applyRule check_c4951651c347_38 e = result check_c4951651c347_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4951651c347_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4951651c347_38.response = .yes :=
  triggered_iff check_c4951651c347_38 e
example : tests check_c4951651c347_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十六条（节选）　建设单位未出售或者未附赠的停车泊位、车库，业主要求承租的，建设单位应当予以出租。
完整前件与应办分支
-/
def check_2801b7164ddf_16 : Rule :=
  ⟨"建设单位未出售或者未附赠的停车泊位、车库，业主要求承租的", "建设单位应当予以出租", .duty⟩
theorem rule_2801b7164ddf_16 (e : Evidence) :
    applyRule check_2801b7164ddf_16 e = result check_2801b7164ddf_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2801b7164ddf_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2801b7164ddf_16.response = .yes :=
  triggered_iff check_2801b7164ddf_16 e
example : tests check_2801b7164ddf_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十七条（节选）　公共待建土地、空闲厂区、边角空地、尚未交付使用的道路等场所闲置的，可以由县（市）人民政府依法设置临时停车场。
完整前件与可选分支
-/
def check_2801b7164ddf_17 : Rule :=
  ⟨"公共待建土地、空闲厂区、边角空地、尚未交付使用的道路等场所闲置的", "可以由县（市）人民政府依法设置临时停车场", .option⟩
theorem rule_2801b7164ddf_17 (e : Evidence) :
    applyRule check_2801b7164ddf_17 e = result check_2801b7164ddf_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2801b7164ddf_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2801b7164ddf_17.response = .yes :=
  triggered_iff check_2801b7164ddf_17 e
example : tests check_2801b7164ddf_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十九条（节选）　停车设施经营者未按照规定开具发票的，停车人有权拒付停车费。
完整前件与行权分支
-/
def check_2801b7164ddf_29 : Rule :=
  ⟨"停车设施经营者未按照规定开具发票的", "停车人有权拒付停车费", .right⟩
theorem rule_2801b7164ddf_29 (e : Evidence) :
    applyRule check_2801b7164ddf_29 e = result check_2801b7164ddf_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2801b7164ddf_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2801b7164ddf_29.response = .yes :=
  triggered_iff check_2801b7164ddf_29 e
example : tests check_2801b7164ddf_29 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
