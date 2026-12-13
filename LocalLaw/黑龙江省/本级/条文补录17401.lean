import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十八条（节选）　需要事先让消费者知晓的，应当在外包装上标明，或者预先向消费者提供有关资料；
条件或办理时点对应的完整前件与应办分支
-/
def check_d5e72f3df432_18 : Rule :=
  ⟨"需要事先让消费者知晓的", "应当在外包装上标明，或者预先向消费者提供有关资料", .duty⟩
theorem rule_d5e72f3df432_18 (e : Evidence) :
    applyRule check_d5e72f3df432_18 e = result check_d5e72f3df432_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_18.response = .yes :=
  triggered_iff check_d5e72f3df432_18 e
example : tests check_d5e72f3df432_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十条（节选）　情节严重的，依照《产品质量法》吊销营业执照。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d5e72f3df432_30 : Rule :=
  ⟨"情节严重的", "依照《产品质量法》吊销营业执照", .referral⟩
theorem rule_d5e72f3df432_30 (e : Evidence) :
    applyRule check_d5e72f3df432_30 e = result check_d5e72f3df432_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_30.response = .yes :=
  triggered_iff check_d5e72f3df432_30 e
example : tests check_d5e72f3df432_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十一条（节选）　情节严重的，依照《产品质量法》吊销营业执照。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d5e72f3df432_31 : Rule :=
  ⟨"情节严重的", "依照《产品质量法》吊销营业执照", .referral⟩
theorem rule_d5e72f3df432_31 (e : Evidence) :
    applyRule check_d5e72f3df432_31 e = result check_d5e72f3df432_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_31.response = .yes :=
  triggered_iff check_d5e72f3df432_31 e
example : tests check_d5e72f3df432_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十二条（节选）　情节严重的，依照《产品质量法》吊销营业执照。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d5e72f3df432_32 : Rule :=
  ⟨"情节严重的", "依照《产品质量法》吊销营业执照", .referral⟩
theorem rule_d5e72f3df432_32 (e : Evidence) :
    applyRule check_d5e72f3df432_32 e = result check_d5e72f3df432_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_32.response = .yes :=
  triggered_iff check_d5e72f3df432_32 e
example : tests check_d5e72f3df432_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十六条（节选）　确需使用财政资金的，由同级财政统筹解决。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d525f3e32ae3_46 : Rule :=
  ⟨"确需使用财政资金的", "由同级财政统筹解决", .assignment⟩
theorem rule_d525f3e32ae3_46 (e : Evidence) :
    applyRule check_d525f3e32ae3_46 e = result check_d525f3e32ae3_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d525f3e32ae3_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d525f3e32ae3_46.response = .yes :=
  triggered_iff check_d525f3e32ae3_46 e
example : tests check_d525f3e32ae3_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十八条（节选）　法律、行政法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c19d20ccd193_28 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_c19d20ccd193_28 (e : Evidence) :
    applyRule check_c19d20ccd193_28 e = result check_c19d20ccd193_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c19d20ccd193_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c19d20ccd193_28.response = .yes :=
  triggered_iff check_c19d20ccd193_28 e
example : tests check_c19d20ccd193_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十八条（节选）　要求导游垫付或者向导游收取费用的，由旅游主管部门按照《中华人民共和国旅游法》及相关法律、法规等规定处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1d49744e4d96_58 : Rule :=
  ⟨"要求导游垫付或者向导游收取费用的", "由旅游主管部门按照《中华人民共和国旅游法》及相关法律、法规等规定处理", .assignment⟩
theorem rule_1d49744e4d96_58 (e : Evidence) :
    applyRule check_1d49744e4d96_58 e = result check_1d49744e4d96_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d49744e4d96_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d49744e4d96_58.response = .yes :=
  triggered_iff check_1d49744e4d96_58 e
example : tests check_1d49744e4d96_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十条（节选）　未取得《特种行业许可证》擅自开办特种行业的，或者已取得《特种行业许可证》的经营者，违反国家有关管理规定且情节严重的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_864f6caba34a_40 : Rule :=
  ⟨"未取得《特种行业许可证》擅自开办特种行业的，或者已取得《特种行业许可证》的经营者，违反国家有关管理规定且情节严重的", "依照《中华人民共和国治安管理处罚法》的有关规定处罚", .referral⟩
theorem rule_864f6caba34a_40 (e : Evidence) :
    applyRule check_864f6caba34a_40 e = result check_864f6caba34a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_864f6caba34a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_864f6caba34a_40.response = .yes :=
  triggered_iff check_864f6caba34a_40 e
example : tests check_864f6caba34a_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十三条（节选）　公路发生交通事故时，属地内的有关部门应在最短时间内赶赴现场，疏导交通，完成现场勘查后，由公安交通管理部门或公路管理机构负责清障。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_847340ced319_33 : Rule :=
  ⟨"公路发生交通事故时，属地内的有关部门应在最短时间内赶赴现场，疏导交通，完成现场勘查后", "由公安交通管理部门或公路管理机构负责清障", .assignment⟩
theorem rule_847340ced319_33 (e : Evidence) :
    applyRule check_847340ced319_33 e = result check_847340ced319_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_847340ced319_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_847340ced319_33.response = .yes :=
  triggered_iff check_847340ced319_33 e
example : tests check_847340ced319_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十六条（节选）　期满不起诉又不履行的，由县（市）承包合同仲裁委员会提请人民法院强制执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0df572eb6a0a_26 : Rule :=
  ⟨"期满不起诉又不履行的", "由县（市）承包合同仲裁委员会提请人民法院强制执行", .assignment⟩
theorem rule_0df572eb6a0a_26 (e : Evidence) :
    applyRule check_0df572eb6a0a_26 e = result check_0df572eb6a0a_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0df572eb6a0a_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0df572eb6a0a_26.response = .yes :=
  triggered_iff check_0df572eb6a0a_26 e
example : tests check_0df572eb6a0a_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十七条（节选）　拒不改正的，由县级以上乡镇企业行政管理部门建议有关机关对直接责任人给予处分，接受建议的机关应当在三个月内做出决定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_be3312706a53_27 : Rule :=
  ⟨"拒不改正的", "由县级以上乡镇企业行政管理部门建议有关机关对直接责任人给予处分，接受建议的机关应当在三个月内做出决定", .assignment⟩
theorem rule_be3312706a53_27 (e : Evidence) :
    applyRule check_be3312706a53_27 e = result check_be3312706a53_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be3312706a53_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be3312706a53_27.response = .yes :=
  triggered_iff check_be3312706a53_27 e
example : tests check_be3312706a53_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第八条（节选）　审核合格后，由省级主管部门统一送交省司法行政部门备案，编入鉴定人和鉴定机构名册并予以公告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a7757cac9279_8 : Rule :=
  ⟨"审核合格后", "由省级主管部门统一送交省司法行政部门备案，编入鉴定人和鉴定机构名册并予以公告", .assignment⟩
theorem rule_a7757cac9279_8 (e : Evidence) :
    applyRule check_a7757cac9279_8 e = result check_a7757cac9279_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7757cac9279_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7757cac9279_8.response = .yes :=
  triggered_iff check_a7757cac9279_8 e
example : tests check_a7757cac9279_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第五十七条（节选）　本条例未作规定的，法律、行政法规对城乡规划的制定、实施、修改、管理、监督以及行政处罚已作规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2f5df1a2147b_57 : Rule :=
  ⟨"本条例未作规定的，法律、行政法规对城乡规划的制定、实施、修改、管理、监督以及行政处罚已作规定的", "从其规定", .referral⟩
theorem rule_2f5df1a2147b_57 (e : Evidence) :
    applyRule check_2f5df1a2147b_57 e = result check_2f5df1a2147b_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f5df1a2147b_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f5df1a2147b_57.response = .yes :=
  triggered_iff check_2f5df1a2147b_57 e
example : tests check_2f5df1a2147b_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十二条（节选）　出租人和承租人另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_4e963ceef32e_42 : Rule :=
  ⟨"出租人和承租人另有约定的", "从其约定", .referral⟩
theorem rule_4e963ceef32e_42 (e : Evidence) :
    applyRule check_4e963ceef32e_42 e = result check_4e963ceef32e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e963ceef32e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e963ceef32e_42.response = .yes :=
  triggered_iff check_4e963ceef32e_42 e
example : tests check_4e963ceef32e_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十一条（节选）　经批准接建使原建筑物损坏的，由新建单位负责修复。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3cb78e362f64_11 : Rule :=
  ⟨"经批准接建使原建筑物损坏的", "由新建单位负责修复", .assignment⟩
theorem rule_3cb78e362f64_11 (e : Evidence) :
    applyRule check_3cb78e362f64_11 e = result check_3cb78e362f64_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cb78e362f64_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cb78e362f64_11.response = .yes :=
  triggered_iff check_3cb78e362f64_11 e
example : tests check_3cb78e362f64_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3cb78e362f64_43 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_3cb78e362f64_43 (e : Evidence) :
    applyRule check_3cb78e362f64_43 e = result check_3cb78e362f64_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cb78e362f64_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cb78e362f64_43.response = .yes :=
  triggered_iff check_3cb78e362f64_43 e
example : tests check_3cb78e362f64_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十六条（节选）　过去省内有关规定与本条例有抵触的，按本条例执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3cb78e362f64_46 : Rule :=
  ⟨"过去省内有关规定与本条例有抵触的", "按本条例执行", .referral⟩
theorem rule_3cb78e362f64_46 (e : Evidence) :
    applyRule check_3cb78e362f64_46 e = result check_3cb78e362f64_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cb78e362f64_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cb78e362f64_46.response = .yes :=
  triggered_iff check_3cb78e362f64_46 e
example : tests check_3cb78e362f64_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第五十条（节选）　法律、行政法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_fe251720b6fc_50 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_fe251720b6fc_50 (e : Evidence) :
    applyRule check_fe251720b6fc_50 e = result check_fe251720b6fc_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe251720b6fc_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe251720b6fc_50.response = .yes :=
  triggered_iff check_fe251720b6fc_50 e
example : tests check_fe251720b6fc_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十一条（节选）　需要诉讼时，由各级人民政府法律援助机构提供法律援助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7cfc5bd2fa3b_21 : Rule :=
  ⟨"需要诉讼时", "由各级人民政府法律援助机构提供法律援助", .assignment⟩
theorem rule_7cfc5bd2fa3b_21 (e : Evidence) :
    applyRule check_7cfc5bd2fa3b_21 e = result check_7cfc5bd2fa3b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfc5bd2fa3b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfc5bd2fa3b_21.response = .yes :=
  triggered_iff check_7cfc5bd2fa3b_21 e
example : tests check_7cfc5bd2fa3b_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十七条（节选）　捐赠人进行虚假捐赠的，受赠人采取不正当手段取得不合理捐赠的，由有关部门进行纠正，并责令对所造成的损失予以赔偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7cfc5bd2fa3b_27 : Rule :=
  ⟨"捐赠人进行虚假捐赠的，受赠人采取不正当手段取得不合理捐赠的", "由有关部门进行纠正，并责令对所造成的损失予以赔偿", .assignment⟩
theorem rule_7cfc5bd2fa3b_27 (e : Evidence) :
    applyRule check_7cfc5bd2fa3b_27 e = result check_7cfc5bd2fa3b_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfc5bd2fa3b_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfc5bd2fa3b_27.response = .yes :=
  triggered_iff check_7cfc5bd2fa3b_27 e
example : tests check_7cfc5bd2fa3b_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十九条（节选）　指使捐赠人偷逃税款的，由上级人民政府及其有关部门依照有关规定予以查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7cfc5bd2fa3b_29 : Rule :=
  ⟨"指使捐赠人偷逃税款的", "由上级人民政府及其有关部门依照有关规定予以查处", .assignment⟩
theorem rule_7cfc5bd2fa3b_29 (e : Evidence) :
    applyRule check_7cfc5bd2fa3b_29 e = result check_7cfc5bd2fa3b_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfc5bd2fa3b_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfc5bd2fa3b_29.response = .yes :=
  triggered_iff check_7cfc5bd2fa3b_29 e
example : tests check_7cfc5bd2fa3b_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十七条（节选）　尚未制定国家标准的，执行行业标准；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ba49bb382bdf_27 : Rule :=
  ⟨"尚未制定国家标准的", "执行行业标准", .referral⟩
theorem rule_ba49bb382bdf_27 (e : Evidence) :
    applyRule check_ba49bb382bdf_27 e = result check_ba49bb382bdf_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba49bb382bdf_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba49bb382bdf_27.response = .yes :=
  triggered_iff check_ba49bb382bdf_27 e
example : tests check_ba49bb382bdf_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十七条（节选）　待工会建立后，按照工会经费管理规定返还。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d15cef4cd80c_27 : Rule :=
  ⟨"待工会建立后", "按照工会经费管理规定返还", .referral⟩
theorem rule_d15cef4cd80c_27 (e : Evidence) :
    applyRule check_d15cef4cd80c_27 e = result check_d15cef4cd80c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d15cef4cd80c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d15cef4cd80c_27.response = .yes :=
  triggered_iff check_d15cef4cd80c_27 e
example : tests check_d15cef4cd80c_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第八十五条（节选）　县级以上人民政府和有关部门、单位及其工作人员在促进数字经济发展中不依法履行职责、不落实本条例规定的，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_40d861e5aaf1_85 : Rule :=
  ⟨"县级以上人民政府和有关部门、单位及其工作人员在促进数字经济发展中不依法履行职责、不落实本条例规定的，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关依法给予处分", .assignment⟩
theorem rule_40d861e5aaf1_85 (e : Evidence) :
    applyRule check_40d861e5aaf1_85 e = result check_40d861e5aaf1_85.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40d861e5aaf1_85.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40d861e5aaf1_85.response = .yes :=
  triggered_iff check_40d861e5aaf1_85 e
example : tests check_40d861e5aaf1_85 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十条（节选）　符合烈士条件的，依照有关规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ca5fde6b4452_40 : Rule :=
  ⟨"符合烈士条件的", "依照有关规定办理", .referral⟩
theorem rule_ca5fde6b4452_40 (e : Evidence) :
    applyRule check_ca5fde6b4452_40 e = result check_ca5fde6b4452_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5fde6b4452_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5fde6b4452_40.response = .yes :=
  triggered_iff check_ca5fde6b4452_40 e
example : tests check_ca5fde6b4452_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十五条（节选）　用人单位未参加工伤保险的，由用人单位按照工伤保险待遇的项目、标准支付费用；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_918676760e8d_35 : Rule :=
  ⟨"用人单位未参加工伤保险的", "由用人单位按照工伤保险待遇的项目、标准支付费用", .assignment⟩
theorem rule_918676760e8d_35 (e : Evidence) :
    applyRule check_918676760e8d_35 e = result check_918676760e8d_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_918676760e8d_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_918676760e8d_35.response = .yes :=
  triggered_iff check_918676760e8d_35 e
example : tests check_918676760e8d_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十八条（节选）　本条例在执行中与国家有关规定有抵触时，执行国家有关规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_8db6c6f9919e_38 : Rule :=
  ⟨"本条例在执行中与国家有关规定有抵触时", "执行国家有关规定", .referral⟩
theorem rule_8db6c6f9919e_38 (e : Evidence) :
    applyRule check_8db6c6f9919e_38 e = result check_8db6c6f9919e_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8db6c6f9919e_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8db6c6f9919e_38.response = .yes :=
  triggered_iff check_8db6c6f9919e_38 e
example : tests check_8db6c6f9919e_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十九条（节选）　拒不改正的，由所在单位作出处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_eb04d6a5d824_29 : Rule :=
  ⟨"拒不改正的", "由所在单位作出处理", .assignment⟩
theorem rule_eb04d6a5d824_29 (e : Evidence) :
    applyRule check_eb04d6a5d824_29 e = result check_eb04d6a5d824_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb04d6a5d824_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb04d6a5d824_29.response = .yes :=
  triggered_iff check_eb04d6a5d824_29 e
example : tests check_eb04d6a5d824_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十九条（节选）　国家对计算方法另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_70c73e77f330_19 : Rule :=
  ⟨"国家对计算方法另有规定的", "从其规定", .referral⟩
theorem rule_70c73e77f330_19 (e : Evidence) :
    applyRule check_70c73e77f330_19 e = result check_70c73e77f330_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c73e77f330_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c73e77f330_19.response = .yes :=
  triggered_iff check_70c73e77f330_19 e
example : tests check_70c73e77f330_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四十一条（节选）　违反本条例规定，畜禽定点屠宰厂（场）、其他单位或者个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水或者注入其他物质的工具和设备以及违法所得；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3ad135230c5a_41 : Rule :=
  ⟨"违反本条例规定，畜禽定点屠宰厂（场）、其他单位或者个人对畜禽、畜禽产品注水或者注入其他物质的", "由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水或者注入其他物质的工具和设备以及违法所得", .assignment⟩
theorem rule_3ad135230c5a_41 (e : Evidence) :
    applyRule check_3ad135230c5a_41 e = result check_3ad135230c5a_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ad135230c5a_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ad135230c5a_41.response = .yes :=
  triggered_iff check_3ad135230c5a_41 e
example : tests check_3ad135230c5a_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第六十三条（节选）　以调解为名骗取当事人财物的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_982cf178c284_63 : Rule :=
  ⟨"以调解为名骗取当事人财物的", "由公安机关依法处理", .assignment⟩
theorem rule_982cf178c284_63 (e : Evidence) :
    applyRule check_982cf178c284_63 e = result check_982cf178c284_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_982cf178c284_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_982cf178c284_63.response = .yes :=
  triggered_iff check_982cf178c284_63 e
example : tests check_982cf178c284_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第五十六条（节选）　违反本条例规定，粮食应急状态发生时，不服从县级以上人民政府的统一指挥和调度，或者不配合采取应急处置措施的，由县级以上人民政府有关部门依照职责责令改正，给予警告；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7a7488f3677f_56 : Rule :=
  ⟨"违反本条例规定，粮食应急状态发生时，不服从县级以上人民政府的统一指挥和调度，或者不配合采取应急处置措施的", "由县级以上人民政府有关部门依照职责责令改正，给予警告", .assignment⟩
theorem rule_7a7488f3677f_56 (e : Evidence) :
    applyRule check_7a7488f3677f_56 e = result check_7a7488f3677f_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a7488f3677f_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a7488f3677f_56.response = .yes :=
  triggered_iff check_7a7488f3677f_56 e
example : tests check_7a7488f3677f_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十九条（节选）　违反本条例第二十四条第二款规定的，由县级以上市场监督管理部门责令其停止违法行为，没收进入市场的包装物，并可根据情节处以非法经营额３倍以上５倍以下罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b37d833d52df_39 : Rule :=
  ⟨"违反本条例第二十四条第二款规定的", "由县级以上市场监督管理部门责令其停止违法行为，没收进入市场的包装物，并可根据情节处以非法经营额３倍以上５倍以下罚款", .assignment⟩
theorem rule_b37d833d52df_39 (e : Evidence) :
    applyRule check_b37d833d52df_39 e = result check_b37d833d52df_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b37d833d52df_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b37d833d52df_39.response = .yes :=
  triggered_iff check_b37d833d52df_39 e
example : tests check_b37d833d52df_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第九条（节选）　国家重点保护野生药材物种、级别调整时，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_37a3203e9b91_9 : Rule :=
  ⟨"国家重点保护野生药材物种、级别调整时", "从其规定", .referral⟩
theorem rule_37a3203e9b91_9 (e : Evidence) :
    applyRule check_37a3203e9b91_9 e = result check_37a3203e9b91_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37a3203e9b91_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37a3203e9b91_9.response = .yes :=
  triggered_iff check_37a3203e9b91_9 e
example : tests check_37a3203e9b91_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
