import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十六条（节选）　虐待犬只的，由公安机关责令改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8d9d6755b5dc_56 : Rule :=
  ⟨"虐待犬只的", "由公安机关责令改正", .assignment⟩
theorem rule_8d9d6755b5dc_56 (e : Evidence) :
    applyRule check_8d9d6755b5dc_56 e = result check_8d9d6755b5dc_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9d6755b5dc_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9d6755b5dc_56.response = .yes :=
  triggered_iff check_8d9d6755b5dc_56 e
example : tests check_8d9d6755b5dc_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十一条（节选）　患者确无能力支付医疗急救费用的，急救中心（站）、急救网络医院和有关医疗机构在实施救治后，可以依据国家和地方有关规定向疾病应急救助基金、道路交通事故社会救助基金、城乡医疗救助基金等申请补助。
条件或办理时点对应的完整前件与可选分支
-/
def check_02613bc8e383_41 : Rule :=
  ⟨"患者确无能力支付医疗急救费用的，急救中心（站）、急救网络医院和有关医疗机构在实施救治后", "可以依据国家和地方有关规定向疾病应急救助基金、道路交通事故社会救助基金、城乡医疗救助基金等申请补助", .option⟩
theorem rule_02613bc8e383_41 (e : Evidence) :
    applyRule check_02613bc8e383_41 e = result check_02613bc8e383_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02613bc8e383_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02613bc8e383_41.response = .yes :=
  triggered_iff check_02613bc8e383_41 e
example : tests check_02613bc8e383_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十二条（节选）　公民、法人或者其他组织向医疗急救事业进行公益捐赠的，依法享受相应的企业所得税和个人所得税优惠政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_02613bc8e383_42 : Rule :=
  ⟨"公民、法人或者其他组织向医疗急救事业进行公益捐赠的", "依法享受相应的企业所得税和个人所得税优惠政策", .referral⟩
theorem rule_02613bc8e383_42 (e : Evidence) :
    applyRule check_02613bc8e383_42 e = result check_02613bc8e383_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02613bc8e383_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02613bc8e383_42.response = .yes :=
  triggered_iff check_02613bc8e383_42 e
example : tests check_02613bc8e383_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十五条（节选）　违反本条例第十六条规定的，管护责任单位和管护责任人发现古树名木生长异常未及时报告的，由古树名木行政主管部门进行批评教育，并责令改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0b4e1c458090_25 : Rule :=
  ⟨"违反本条例第十六条规定的，管护责任单位和管护责任人发现古树名木生长异常未及时报告的", "由古树名木行政主管部门进行批评教育，并责令改正", .assignment⟩
theorem rule_0b4e1c458090_25 (e : Evidence) :
    applyRule check_0b4e1c458090_25 e = result check_0b4e1c458090_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b4e1c458090_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b4e1c458090_25.response = .yes :=
  triggered_iff check_0b4e1c458090_25 e
example : tests check_0b4e1c458090_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二十条（节选）　当事人对行政处罚不服的，可依法申请复议或者提起诉讼，逾期既不申请复议又不提起诉讼的，由作出处罚决定的行政机关申请人民法院强制执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8a78364c442b_20 : Rule :=
  ⟨"当事人对行政处罚不服的，可依法申请复议或者提起诉讼，逾期既不申请复议又不提起诉讼的", "由作出处罚决定的行政机关申请人民法院强制执行", .assignment⟩
theorem rule_8a78364c442b_20 (e : Evidence) :
    applyRule check_8a78364c442b_20 e = result check_8a78364c442b_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a78364c442b_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a78364c442b_20.response = .yes :=
  triggered_iff check_8a78364c442b_20 e
example : tests check_8a78364c442b_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
