import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第七条（节选）　国有、国有控股企业职工（代表）大会除行使第六条规定的职权外，还行使下列职权：（一）听取和审议企业生产经营、发展规划、安全生产、企业财务会计报告、企业章程草案、重大技术改造和基本建设方案、重组改制等报告；（二）民主评议企业中层以上管理人员；（三）选举职工董事、职工监事；（四）法律法规规定的其他权利。
逐项权利行使核对
-/
def check_aa984d44aca1_7 : Rule :=
  ⟨"国有、国有控股企业职工（代表）大会除行使第六条规定的职权外，还行使下列职权：", .right, "听取和审议企业生产经营、发展规划、安全生产、企业财务会计报告、企业章程草案、重大技术改造和基本建设方案、重组改制等报告", "民主评议企业中层以上管理人员", ["选举职工董事、职工监事",
   "法律法规规定的其他权利"]⟩
theorem rule_aa984d44aca1_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_aa984d44aca1_7 s xs = hit check_aa984d44aca1_7.mode ↔
      s = .yes ∧ xs.length = count check_aa984d44aca1_7 ∧ witness check_aa984d44aca1_7.mode ∈ xs :=
  hit_iff check_aa984d44aca1_7 s xs
example : tests check_aa984d44aca1_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十八条（节选）　任何单位和个人不得从事下列用电行为：（一）擅自使用已办理暂停或者已查封的电力设备的；（二）擅自增加用电设备容量或者未补办增容手续的；（三）擅自迁移、改变或者操作供电企业的供电设施和辅助设施的；（四）使用淘汰或者质量不合格的用电设备，用电设备产生的谐波超出标准，危害用电安全的；（五）拒不执行限电方案的；（六）擅自改变用电类别的；（七）其他违法用电的。
逐项禁止与行为发生核对
-/
def check_83a6481c4672_28 : Rule :=
  ⟨"任何单位和个人不得从事下列用电行为：", .ban, "擅自使用已办理暂停或者已查封的电力设备的", "擅自增加用电设备容量或者未补办增容手续的", ["擅自迁移、改变或者操作供电企业的供电设施和辅助设施的",
   "使用淘汰或者质量不合格的用电设备，用电设备产生的谐波超出标准，危害用电安全的",
   "拒不执行限电方案的",
   "擅自改变用电类别的",
   "其他违法用电的"]⟩
theorem rule_83a6481c4672_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_83a6481c4672_28 s xs = hit check_83a6481c4672_28.mode ↔
      s = .yes ∧ xs.length = count check_83a6481c4672_28 ∧ witness check_83a6481c4672_28.mode ∈ xs :=
  hit_iff check_83a6481c4672_28 s xs
example : tests check_83a6481c4672_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十条（节选）　发包方有下列行为之一的，应当按承包合同规定向承包方支付违约金、赔偿金：（一）不按承包合同规定为生产经营活动提供服务的；（二）非法干涉承包方正常生产经营活动的；（三）擅自变更或者解除承包合同的；（四）有其他违约行为的。
择一事由和适用性核对
-/
def check_5a3e4f3f5065_20 : Rule :=
  ⟨"发包方有下列行为之一的，应当按承包合同规定向承包方支付违约金、赔偿金：", .trigger, "不按承包合同规定为生产经营活动提供服务的", "非法干涉承包方正常生产经营活动的", ["擅自变更或者解除承包合同的",
   "有其他违约行为的"]⟩
theorem rule_5a3e4f3f5065_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5a3e4f3f5065_20 s xs = hit check_5a3e4f3f5065_20.mode ↔
      s = .yes ∧ xs.length = count check_5a3e4f3f5065_20 ∧ witness check_5a3e4f3f5065_20.mode ∈ xs :=
  hit_iff check_5a3e4f3f5065_20 s xs
example : tests check_5a3e4f3f5065_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十一条（节选）　承包方有下列行为之一的，应当按承包合同规定向发包方支付违约金、赔偿金：（一）对承包的资源、生产资料进行破坏性、掠夺性生产经营或者放弃生产经营的；（二）出卖承包的生产资料或者擅自改变其用途的；（三）对承包的生产资料使用管理不当，造成损坏或者丢失的；（四）不按承包合同规定交纳承包费，承担依法确定的筹资筹劳的；（五）擅自转包、转让承包合同的；（六）有其他违约行为的。
择一事由和适用性核对
-/
def check_5a3e4f3f5065_21 : Rule :=
  ⟨"承包方有下列行为之一的，应当按承包合同规定向发包方支付违约金、赔偿金：", .trigger, "对承包的资源、生产资料进行破坏性、掠夺性生产经营或者放弃生产经营的", "出卖承包的生产资料或者擅自改变其用途的", ["对承包的生产资料使用管理不当，造成损坏或者丢失的",
   "不按承包合同规定交纳承包费，承担依法确定的筹资筹劳的",
   "擅自转包、转让承包合同的",
   "有其他违约行为的"]⟩
theorem rule_5a3e4f3f5065_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5a3e4f3f5065_21 s xs = hit check_5a3e4f3f5065_21.mode ↔
      s = .yes ∧ xs.length = count check_5a3e4f3f5065_21 ∧ witness check_5a3e4f3f5065_21.mode ∈ xs :=
  hit_iff check_5a3e4f3f5065_21 s xs
example : tests check_5a3e4f3f5065_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十五条（节选）　生活垃圾经营性处理单位应当遵守下列规定：（一）按照国家标准和规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等；（二）配备符合要求的生活垃圾分类处理设施设备，并保持设施设备正常运转；（三）建立处理台账，记录生活垃圾的种类、数量、运输单位等，并定期向环境卫生主管部门报送相关信息；（四）按照国家有关规定安装使用监测设备，并与所在地生态环境主管部门监测设备联网，实时监测污染物的排放情况，将污染物排放数据实时公开；（五）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_81eb94a0b204_35 : Rule :=
  ⟨"生活垃圾经营性处理单位应当遵守下列规定：", .joint, "按照国家标准和规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等", "配备符合要求的生活垃圾分类处理设施设备，并保持设施设备正常运转", ["建立处理台账，记录生活垃圾的种类、数量、运输单位等，并定期向环境卫生主管部门报送相关信息",
   "按照国家有关规定安装使用监测设备，并与所在地生态环境主管部门监测设备联网，实时监测污染物的排放情况，将污染物排放数据实时公开",
   "法律、法规规定的其他要求"]⟩
theorem rule_81eb94a0b204_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_81eb94a0b204_35 s xs = hit check_81eb94a0b204_35.mode ↔
      s = .yes ∧ xs.length = count check_81eb94a0b204_35 ∧ witness check_81eb94a0b204_35.mode ∈ xs :=
  hit_iff check_81eb94a0b204_35 s xs
example : tests check_81eb94a0b204_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十二条（节选）　储备粮承储主体应当遵守国家有关规定，不得有下列行为：（一）虚报储备粮收储数量；（二）通过以陈顶新、以次充好、低收高转、虚假购销、虚假轮换、违规倒卖等方式，套取储备粮价差和财政补贴，骗取信贷资金；（三）挤占、挪用、克扣财政补贴、信贷资金；（四）以储备粮为债务作担保或者清偿债务；（五）利用储备粮进行除政府委托的储备任务以外的其他商业经营；（六）在储备粮出库时掺杂使假、以次充好、调换标的物，拒不执行出库指令或者阻挠出库；（七）购买国家限定用途的储备粮，违规倒卖或者不按照规定用途处置；（八）擅自动用储备粮；（九）其他违反国家储备粮管理规定的行为。
逐项禁止与行为发生核对
-/
def check_1fdda9137c3d_22 : Rule :=
  ⟨"储备粮承储主体应当遵守国家有关规定，不得有下列行为：", .ban, "虚报储备粮收储数量", "通过以陈顶新、以次充好、低收高转、虚假购销、虚假轮换、违规倒卖等方式，套取储备粮价差和财政补贴，骗取信贷资金", ["挤占、挪用、克扣财政补贴、信贷资金",
   "以储备粮为债务作担保或者清偿债务",
   "利用储备粮进行除政府委托的储备任务以外的其他商业经营",
   "在储备粮出库时掺杂使假、以次充好、调换标的物，拒不执行出库指令或者阻挠出库",
   "购买国家限定用途的储备粮，违规倒卖或者不按照规定用途处置",
   "擅自动用储备粮",
   "其他违反国家储备粮管理规定的行为"]⟩
theorem rule_1fdda9137c3d_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1fdda9137c3d_22 s xs = hit check_1fdda9137c3d_22.mode ↔
      s = .yes ∧ xs.length = count check_1fdda9137c3d_22 ∧ witness check_1fdda9137c3d_22.mode ∈ xs :=
  hit_iff check_1fdda9137c3d_22 s xs
example : tests check_1fdda9137c3d_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十条（节选）　被审计单位应当接受审计监督检查，不得有下列行为：（一）拒绝、拖延或者不如实提供与财政、财务收支有关的情况和资料；（二）伪造、变造、隐匿、毁弃会计凭证、会计账簿、财务会计报告以及其他与财政、财务收支有关的资料；（三）私设会计账簿或者随意变更会计处理方法；（四）转移、隐匿、故意毁损违法取得的资产。
逐项禁止与行为发生核对
-/
def check_4fb2fbdb2a09_30 : Rule :=
  ⟨"被审计单位应当接受审计监督检查，不得有下列行为：", .ban, "拒绝、拖延或者不如实提供与财政、财务收支有关的情况和资料", "伪造、变造、隐匿、毁弃会计凭证、会计账簿、财务会计报告以及其他与财政、财务收支有关的资料", ["私设会计账簿或者随意变更会计处理方法",
   "转移、隐匿、故意毁损违法取得的资产"]⟩
theorem rule_4fb2fbdb2a09_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4fb2fbdb2a09_30 s xs = hit check_4fb2fbdb2a09_30.mode ↔
      s = .yes ∧ xs.length = count check_4fb2fbdb2a09_30 ∧ witness check_4fb2fbdb2a09_30.mode ∈ xs :=
  hit_iff check_4fb2fbdb2a09_30 s xs
example : tests check_4fb2fbdb2a09_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十条（节选）　执收单位应当遵守下列规定：（一）向社会公布本单位征收的非税收入的依据、项目、标准、对象、期限和程序；（二）及时、足额收缴非税收入；（三）记录、汇总、核对非税收入收缴情况，并定期报送同级财政部门；（四）接受财政、审计、价格等部门的检查，如实提供资料、反映情况；（五）其他非税收入管理的有关规定。
逐项履行和适用性核对
-/
def check_fbc7bc9088fc_10 : Rule :=
  ⟨"执收单位应当遵守下列规定：", .joint, "向社会公布本单位征收的非税收入的依据、项目、标准、对象、期限和程序", "及时、足额收缴非税收入", ["记录、汇总、核对非税收入收缴情况，并定期报送同级财政部门",
   "接受财政、审计、价格等部门的检查，如实提供资料、反映情况",
   "其他非税收入管理的有关规定"]⟩
theorem rule_fbc7bc9088fc_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fbc7bc9088fc_10 s xs = hit check_fbc7bc9088fc_10.mode ↔
      s = .yes ∧ xs.length = count check_fbc7bc9088fc_10 ∧ witness check_fbc7bc9088fc_10.mode ∈ xs :=
  hit_iff check_fbc7bc9088fc_10 s xs
example : tests check_fbc7bc9088fc_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十条（节选）　气象灾害防御规划应当包括下列内容：（一）气象灾害防御的原则和目标任务；（二）气象灾害现状、影响评估和发展趋势；（三）气象灾害易发区域、易发时段和重点防御区域；（四）气象灾害的分类防御要求；（五）气象灾害防御工程设施的建设和管理；（六）气象灾害防御非工程措施；（七）应当纳入防御规划的其他内容。
逐项履行和适用性核对
-/
def check_3041c040a94d_10 : Rule :=
  ⟨"气象灾害防御规划应当包括下列内容：", .joint, "气象灾害防御的原则和目标任务", "气象灾害现状、影响评估和发展趋势", ["气象灾害易发区域、易发时段和重点防御区域",
   "气象灾害的分类防御要求",
   "气象灾害防御工程设施的建设和管理",
   "气象灾害防御非工程措施",
   "应当纳入防御规划的其他内容"]⟩
theorem rule_3041c040a94d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3041c040a94d_10 s xs = hit check_3041c040a94d_10.mode ↔
      s = .yes ∧ xs.length = count check_3041c040a94d_10 ∧ witness check_3041c040a94d_10.mode ∈ xs :=
  hit_iff check_3041c040a94d_10 s xs
example : tests check_3041c040a94d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十七条（节选）　绿色建筑的运营应当符合下列规定：（一）节能、节水等设施设备运行正常；（二）节能、节水、环境维护等管理制度健全；（三）供暖、通风、空调、供水、供气、照明等设备的分项能耗的监测系统运行正常，自动计量、记录完整；（四）规范设置垃圾容器和标识，分类收集生活废弃物。
逐项履行和适用性核对
-/
def check_91cf92da8b5d_17 : Rule :=
  ⟨"绿色建筑的运营应当符合下列规定：", .joint, "节能、节水等设施设备运行正常", "节能、节水、环境维护等管理制度健全", ["供暖、通风、空调、供水、供气、照明等设备的分项能耗的监测系统运行正常，自动计量、记录完整",
   "规范设置垃圾容器和标识，分类收集生活废弃物"]⟩
theorem rule_91cf92da8b5d_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_91cf92da8b5d_17 s xs = hit check_91cf92da8b5d_17.mode ↔
      s = .yes ∧ xs.length = count check_91cf92da8b5d_17 ∧ witness check_91cf92da8b5d_17.mode ∈ xs :=
  hit_iff check_91cf92da8b5d_17 s xs
example : tests check_91cf92da8b5d_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十九条（节选）　提供互联网公共上网服务的单位，应当遵守下列规定：（一）安装并运行国家规定的计算机信息安全管理系统；（二）对上网人员进行实名登记并记录其上网信息，登记和记录的内容保存时间不少于六十日，在保存期内不得修改或者删除。
逐项履行和适用性核对
-/
def check_9eda0f7342eb_19 : Rule :=
  ⟨"提供互联网公共上网服务的单位，应当遵守下列规定：", .joint, "安装并运行国家规定的计算机信息安全管理系统", "对上网人员进行实名登记并记录其上网信息，登记和记录的内容保存时间不少于六十日，在保存期内不得修改或者删除", []⟩
theorem rule_9eda0f7342eb_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9eda0f7342eb_19 s xs = hit check_9eda0f7342eb_19.mode ↔
      s = .yes ∧ xs.length = count check_9eda0f7342eb_19 ∧ witness check_9eda0f7342eb_19.mode ∈ xs :=
  hit_iff check_9eda0f7342eb_19 s xs
example : tests check_9eda0f7342eb_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
