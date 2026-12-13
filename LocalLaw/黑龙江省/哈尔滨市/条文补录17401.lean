import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第二十条（节选）　无法或者不需要用于教育教学和其他教育功能的，由市、县（市）人民政府依法收回。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_88fd3e1c00e3_20 : Rule :=
  ⟨"无法或者不需要用于教育教学和其他教育功能的", "由市、县（市）人民政府依法收回", .assignment⟩
theorem rule_88fd3e1c00e3_20 (e : Evidence) :
    applyRule check_88fd3e1c00e3_20 e = result check_88fd3e1c00e3_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88fd3e1c00e3_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88fd3e1c00e3_20.response = .yes :=
  triggered_iff check_88fd3e1c00e3_20 e
example : tests check_88fd3e1c00e3_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十九条（节选）　养犬人未遵守犬只外出规定,致使犬只因交通事故伤亡的，由养犬人自行承担损失。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fe3a14d16910_39 : Rule :=
  ⟨"养犬人未遵守犬只外出规定,致使犬只因交通事故伤亡的", "由养犬人自行承担损失", .assignment⟩
theorem rule_fe3a14d16910_39 (e : Evidence) :
    applyRule check_fe3a14d16910_39 e = result check_fe3a14d16910_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe3a14d16910_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe3a14d16910_39.response = .yes :=
  triggered_iff check_fe3a14d16910_39 e
example : tests check_fe3a14d16910_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五十三条（节选）　养犬人违反本条例规定饲养烈性犬、大型犬的，由公安机关没收犬只。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fe3a14d16910_53 : Rule :=
  ⟨"养犬人违反本条例规定饲养烈性犬、大型犬的", "由公安机关没收犬只", .assignment⟩
theorem rule_fe3a14d16910_53 (e : Evidence) :
    applyRule check_fe3a14d16910_53 e = result check_fe3a14d16910_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe3a14d16910_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe3a14d16910_53.response = .yes :=
  triggered_iff check_fe3a14d16910_53 e
example : tests check_fe3a14d16910_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十二条（节选）　男方在女方提出离婚、拒绝或者终止恋爱关系后，以及在解除夫妻关系后，不得对女方及其亲属施以纠缠、骚扰、侮辱、威胁、打骂等行为。
条件或办理时点对应的完整前件与禁止分支
-/
def check_7cb2c352e524_22 : Rule :=
  ⟨"男方在女方提出离婚、拒绝或者终止恋爱关系后，以及在解除夫妻关系后", "不得对女方及其亲属施以纠缠、骚扰、侮辱、威胁、打骂等行为", .ban⟩
theorem rule_7cb2c352e524_22 (e : Evidence) :
    applyRule check_7cb2c352e524_22 e = result check_7cb2c352e524_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cb2c352e524_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cb2c352e524_22.response = .yes :=
  triggered_iff check_7cb2c352e524_22 e
example : tests check_7cb2c352e524_22 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第四十四条（节选）　构成违反治安管理行为的，由公安机关依法给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1f3345a79058_44 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_1f3345a79058_44 (e : Evidence) :
    applyRule check_1f3345a79058_44 e = result check_1f3345a79058_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f3345a79058_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f3345a79058_44.response = .yes :=
  triggered_iff check_1f3345a79058_44 e
example : tests check_1f3345a79058_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
