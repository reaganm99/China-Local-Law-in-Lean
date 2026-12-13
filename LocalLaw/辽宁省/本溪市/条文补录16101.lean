import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第十一条（节选）　当事人对行政处罚不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_00c9a1bca066_11 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_00c9a1bca066_11 (e : Evidence) :
    applyRule check_00c9a1bca066_11 e = result check_00c9a1bca066_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00c9a1bca066_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00c9a1bca066_11.response = .yes :=
  triggered_iff check_00c9a1bca066_11 e
example : tests check_00c9a1bca066_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十一条（节选）　商品房交付使用后，买受人认为商品房的权属登记面积与合同载明面积不符的，可向房产行政主管部门申请核准。
分句明示条件·完整前件与可选分支
-/
def check_20d1ccc376ad_21 : Rule :=
  ⟨"商品房交付使用后，买受人认为商品房的权属登记面积与合同载明面积不符的", "可向房产行政主管部门申请核准", .option⟩
theorem rule_20d1ccc376ad_21 (e : Evidence) :
    applyRule check_20d1ccc376ad_21 e = result check_20d1ccc376ad_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20d1ccc376ad_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20d1ccc376ad_21.response = .yes :=
  triggered_iff check_20d1ccc376ad_21 e
example : tests check_20d1ccc376ad_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第三十八条（节选）　违反本条例第二十九条规定，物业服务企业或房屋管理单位，对管辖区域内房屋室内装饰装修活动中违反本条例的行为不予制止、不及时向业主委员会或有关行政管理部门报告、或违反禁止性行为规定的，由市房产行政主管部门依照相关法律法规的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_41179af19f2f_38 : Rule :=
  ⟨"违反本条例第二十九条规定，物业服务企业或房屋管理单位，对管辖区域内房屋室内装饰装修活动中违反本条例的行为不予制止、不及时向业主委员会或有关行政管理部门报告、或违反禁止性行为规定的", "由市房产行政主管部门依照相关法律法规的规定予以处罚", .assignment⟩
theorem rule_41179af19f2f_38 (e : Evidence) :
    applyRule check_41179af19f2f_38 e = result check_41179af19f2f_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41179af19f2f_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41179af19f2f_38.response = .yes :=
  triggered_iff check_41179af19f2f_38 e
example : tests check_41179af19f2f_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十三条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_2665932de1b0_53 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_2665932de1b0_53 (e : Evidence) :
    applyRule check_2665932de1b0_53 e = result check_2665932de1b0_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2665932de1b0_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2665932de1b0_53.response = .yes :=
  triggered_iff check_2665932de1b0_53 e
example : tests check_2665932de1b0_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第五十条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_8e4aec44149c_50 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_8e4aec44149c_50 (e : Evidence) :
    applyRule check_8e4aec44149c_50 e = result check_8e4aec44149c_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e4aec44149c_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e4aec44149c_50.response = .yes :=
  triggered_iff check_8e4aec44149c_50 e
example : tests check_8e4aec44149c_50 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第六十三条（节选）　当事人对行政处罚决定不服的，可依法申请复议或向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_cc71a3922a2c_63 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或向人民法院提起诉讼", .option⟩
theorem rule_cc71a3922a2c_63 (e : Evidence) :
    applyRule check_cc71a3922a2c_63 e = result check_cc71a3922a2c_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc71a3922a2c_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc71a3922a2c_63.response = .yes :=
  triggered_iff check_cc71a3922a2c_63 e
example : tests check_cc71a3922a2c_63 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十九条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_fd4160b97f50_29 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_fd4160b97f50_29 (e : Evidence) :
    applyRule check_fd4160b97f50_29 e = result check_fd4160b97f50_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd4160b97f50_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd4160b97f50_29.response = .yes :=
  triggered_iff check_fd4160b97f50_29 e
example : tests check_fd4160b97f50_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第三十一条（节选）　当事人对行政处罚不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_98ce71ba8d75_31 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_98ce71ba8d75_31 (e : Evidence) :
    applyRule check_98ce71ba8d75_31 e = result check_98ce71ba8d75_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98ce71ba8d75_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98ce71ba8d75_31.response = .yes :=
  triggered_iff check_98ce71ba8d75_31 e
example : tests check_98ce71ba8d75_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
