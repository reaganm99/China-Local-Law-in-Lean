import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第九条（节选）　职工购买、建造自住住房申请住房公积金贷款的，应当同时符合下列条件：（一）申请贷款前缴存住房公积金达到规定期限；（二）自有资金支付购房款不低于规定比例；（三）具有稳定的经济收入和贷款偿还能力；（四）无尚未还清并可能影响贷款偿还能力的债务。
逐项履行和适用性核对
-/
def check_0ef1299d72aa_9 : Rule :=
  ⟨"职工购买、建造自住住房申请住房公积金贷款的，应当同时符合下列条件：", .joint, "申请贷款前缴存住房公积金达到规定期限", "自有资金支付购房款不低于规定比例", ["具有稳定的经济收入和贷款偿还能力",
   "无尚未还清并可能影响贷款偿还能力的债务"]⟩
theorem rule_0ef1299d72aa_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0ef1299d72aa_9 s xs = hit check_0ef1299d72aa_9.mode ↔
      s = .yes ∧ xs.length = count check_0ef1299d72aa_9 ∧ witness check_0ef1299d72aa_9.mode ∈ xs :=
  hit_iff check_0ef1299d72aa_9 s xs
example : tests check_0ef1299d72aa_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二十六条（节选）　乘客遇有下列情况之一时，可拒绝支付车费：（一）租乘的中、小客车无计价器或者有计价器不使用的；（二）驾驶员不出具车费发票或者有关凭证的；（三）租乘的客车在起步费里程内发生故障，无法完成运送服务的。
择一事由和适用性核对
-/
def check_b73823c17155_26 : Rule :=
  ⟨"乘客遇有下列情况之一时，可拒绝支付车费：", .trigger, "租乘的中、小客车无计价器或者有计价器不使用的", "驾驶员不出具车费发票或者有关凭证的", ["租乘的客车在起步费里程内发生故障，无法完成运送服务的"]⟩
theorem rule_b73823c17155_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b73823c17155_26 s xs = hit check_b73823c17155_26.mode ↔
      s = .yes ∧ xs.length = count check_b73823c17155_26 ∧ witness check_b73823c17155_26.mode ∈ xs :=
  hit_iff check_b73823c17155_26 s xs
example : tests check_b73823c17155_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十二条（节选）　经营者应当建立、健全车辆租赁服务管理制度，并遵守下列规定：（一）按照批准的经营范围营业；（二）按照市物价部门核定的标准收费；（三）使用由市交通行政管理部门会同市税务部门印制的车费发票；（四）按照规定向市运输管理处填报车辆租赁服务统计报表；（五）按照规定缴纳相关税、费。
逐项履行和适用性核对
-/
def check_b73823c17155_32 : Rule :=
  ⟨"经营者应当建立、健全车辆租赁服务管理制度，并遵守下列规定：", .joint, "按照批准的经营范围营业", "按照市物价部门核定的标准收费", ["使用由市交通行政管理部门会同市税务部门印制的车费发票",
   "按照规定向市运输管理处填报车辆租赁服务统计报表",
   "按照规定缴纳相关税、费"]⟩
theorem rule_b73823c17155_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b73823c17155_32 s xs = hit check_b73823c17155_32.mode ↔
      s = .yes ∧ xs.length = count check_b73823c17155_32 ∧ witness check_b73823c17155_32.mode ∈ xs :=
  hit_iff check_b73823c17155_32 s xs
example : tests check_b73823c17155_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十六条（节选）　劳动合同期限内，有下列情形之一的，劳动合同中止履行：（一）劳动者应征入伍或者履行国家规定的其他法定义务的；（二）劳动者暂时无法履行劳动合同的义务，但仍有继续履行条件和可能的；（三）法律、法规规定的或者劳动合同约定的其他情形。
择一事由和适用性核对
-/
def check_0c5515efa38c_26 : Rule :=
  ⟨"劳动合同期限内，有下列情形之一的，劳动合同中止履行：", .trigger, "劳动者应征入伍或者履行国家规定的其他法定义务的", "劳动者暂时无法履行劳动合同的义务，但仍有继续履行条件和可能的", ["法律、法规规定的或者劳动合同约定的其他情形"]⟩
theorem rule_0c5515efa38c_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c5515efa38c_26 s xs = hit check_0c5515efa38c_26.mode ↔
      s = .yes ∧ xs.length = count check_0c5515efa38c_26 ∧ witness check_0c5515efa38c_26.mode ∈ xs :=
  hit_iff check_0c5515efa38c_26 s xs
example : tests check_0c5515efa38c_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十八条（节选）　华侨合法权益受到侵害的，可以依法通过下列途径解决：（一）协商和解或者调解解决；（二）申请仲裁；（三）向人民政府有关部门投诉；（四）申请行政裁决、行政复议；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_16b1c498444e_28 : Rule :=
  ⟨"华侨合法权益受到侵害的，可以依法通过下列途径解决：", .option, "协商和解或者调解解决", "申请仲裁", ["向人民政府有关部门投诉",
   "申请行政裁决、行政复议",
   "向人民法院提起诉讼"]⟩
theorem rule_16b1c498444e_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_16b1c498444e_28 s xs = hit check_16b1c498444e_28.mode ↔
      s = .yes ∧ xs.length = count check_16b1c498444e_28 ∧ witness check_16b1c498444e_28.mode ∈ xs :=
  hit_iff check_16b1c498444e_28 s xs
example : tests check_16b1c498444e_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二十三条（节选）　台湾同胞投资者与其他主体发生投资权益争议，或者认为其合法权益受到侵害的，可以通过下列途径解决：（一）协商和解或者调解解决；（二）申请仲裁；（三）向政府有关部门投诉；（四）申请行政裁决、行政复议；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_be7c0a20b66a_23 : Rule :=
  ⟨"台湾同胞投资者与其他主体发生投资权益争议，或者认为其合法权益受到侵害的，可以通过下列途径解决：", .option, "协商和解或者调解解决", "申请仲裁", ["向政府有关部门投诉",
   "申请行政裁决、行政复议",
   "向人民法院提起诉讼"]⟩
theorem rule_be7c0a20b66a_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_be7c0a20b66a_23 s xs = hit check_be7c0a20b66a_23.mode ↔
      s = .yes ∧ xs.length = count check_be7c0a20b66a_23 ∧ witness check_be7c0a20b66a_23.mode ∈ xs :=
  hit_iff check_be7c0a20b66a_23 s xs
example : tests check_be7c0a20b66a_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十条（节选）　有下列情形之一的，可以更名：（一）因区划调整，需要变更区、县、乡、镇、街道、村等名称的；（二）因道路走向发生变化，需要变更路名的；（三）因产权所有人提出申请，需要变更建筑物、构筑物名称的；（四）因路名变更、路型变化或者道路延伸，需要变更门弄号的；（五）经市人民政府或者国务院及其有关部门批准变更地名的。
择一事由和适用性核对
-/
def check_ca0bdcdcb82c_20 : Rule :=
  ⟨"有下列情形之一的，可以更名：", .trigger, "因区划调整，需要变更区、县、乡、镇、街道、村等名称的", "因道路走向发生变化，需要变更路名的", ["因产权所有人提出申请，需要变更建筑物、构筑物名称的",
   "因路名变更、路型变化或者道路延伸，需要变更门弄号的",
   "经市人民政府或者国务院及其有关部门批准变更地名的"]⟩
theorem rule_ca0bdcdcb82c_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ca0bdcdcb82c_20 s xs = hit check_ca0bdcdcb82c_20.mode ↔
      s = .yes ∧ xs.length = count check_ca0bdcdcb82c_20 ∧ witness check_ca0bdcdcb82c_20.mode ∈ xs :=
  hit_iff check_ca0bdcdcb82c_20 s xs
example : tests check_ca0bdcdcb82c_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十一条（节选）　市规划资源、水务、住房城乡建设、交通等行政管理部门在各自职责范围内履行监督检查职责时，有权采取下列措施：（一）向有关单位和个人查阅、复制有关资料；（二）要求被检查单位或者个人就有关问题作出说明；（三）进入被检查单位或者个人的生产场所进行调查；（四）法律、行政法规规定的其他措施。
逐项可选行为核对
-/
def check_655bb45f217c_31 : Rule :=
  ⟨"市规划资源、水务、住房城乡建设、交通等行政管理部门在各自职责范围内履行监督检查职责时，有权采取下列措施：", .option, "向有关单位和个人查阅、复制有关资料", "要求被检查单位或者个人就有关问题作出说明", ["进入被检查单位或者个人的生产场所进行调查",
   "法律、行政法规规定的其他措施"]⟩
theorem rule_655bb45f217c_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_655bb45f217c_31 s xs = hit check_655bb45f217c_31.mode ↔
      s = .yes ∧ xs.length = count check_655bb45f217c_31 ∧ witness check_655bb45f217c_31.mode ∈ xs :=
  hit_iff check_655bb45f217c_31 s xs
example : tests check_655bb45f217c_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十七条（节选）　堆放易产生扬尘污染的物料的港口、码头、堆场、混凝土搅拌站和露天仓库等场所应当采取围挡、遮盖、密闭和其他防治扬尘污染的措施，并符合下列防尘要求：（一）地面进行硬化处理；（二）采用混凝土围墙或者天棚储库，库内配备喷淋或者其他抑尘措施；（三）采用输送设备作业的，应当在落料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用；（四）在出口处设置车辆清洗的专用场地，配备运输车辆冲洗保洁设施；（五）划分料区和道路界限，及时清除散落的物料，保持道路整洁，并及时清洗。
逐项履行和适用性核对
-/
def check_8cf39f0bccc5_57 : Rule :=
  ⟨"堆放易产生扬尘污染的物料的港口、码头、堆场、混凝土搅拌站和露天仓库等场所应当采取围挡、遮盖、密闭和其他防治扬尘污染的措施，并符合下列防尘要求：", .joint, "地面进行硬化处理", "采用混凝土围墙或者天棚储库，库内配备喷淋或者其他抑尘措施", ["采用输送设备作业的，应当在落料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用",
   "在出口处设置车辆清洗的专用场地，配备运输车辆冲洗保洁设施",
   "划分料区和道路界限，及时清除散落的物料，保持道路整洁，并及时清洗"]⟩
theorem rule_8cf39f0bccc5_57 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8cf39f0bccc5_57 s xs = hit check_8cf39f0bccc5_57.mode ↔
      s = .yes ∧ xs.length = count check_8cf39f0bccc5_57 ∧ witness check_8cf39f0bccc5_57.mode ∈ xs :=
  hit_iff check_8cf39f0bccc5_57 s xs
example : tests check_8cf39f0bccc5_57 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十二条（节选）　农民专业合作社成员符合下列情形之一的，计入农民成员比例：（一）具有农业户口的；（二）具有土地承包经营权证的；（三）具有农村集体经济组织成员证明的。
择一事由和适用性核对
-/
def check_e04cbaf9dbe2_12 : Rule :=
  ⟨"农民专业合作社成员符合下列情形之一的，计入农民成员比例：", .trigger, "具有农业户口的", "具有土地承包经营权证的", ["具有农村集体经济组织成员证明的"]⟩
theorem rule_e04cbaf9dbe2_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e04cbaf9dbe2_12 s xs = hit check_e04cbaf9dbe2_12.mode ↔
      s = .yes ∧ xs.length = count check_e04cbaf9dbe2_12 ∧ witness check_e04cbaf9dbe2_12.mode ∈ xs :=
  hit_iff check_e04cbaf9dbe2_12 s xs
example : tests check_e04cbaf9dbe2_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十二条（节选）　对符合以下条件之一的农民专业合作社，在财政补助、贷款贴息等方面优先给予支持：（一）具有良好农业规范、食品安全管理体系认证、质量管理体系认证的；（二）具有绿色食品、有机产品认证的；（三）具有农产品地理标志的；（四）具有地方特色农产品品牌的。
择一事由和适用性核对
-/
def check_e04cbaf9dbe2_32 : Rule :=
  ⟨"对符合以下条件之一的农民专业合作社，在财政补助、贷款贴息等方面优先给予支持：", .trigger, "具有良好农业规范、食品安全管理体系认证、质量管理体系认证的", "具有绿色食品、有机产品认证的", ["具有农产品地理标志的",
   "具有地方特色农产品品牌的"]⟩
theorem rule_e04cbaf9dbe2_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e04cbaf9dbe2_32 s xs = hit check_e04cbaf9dbe2_32.mode ↔
      s = .yes ∧ xs.length = count check_e04cbaf9dbe2_32 ∧ witness check_e04cbaf9dbe2_32.mode ∈ xs :=
  hit_iff check_e04cbaf9dbe2_32 s xs
example : tests check_e04cbaf9dbe2_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十八条（节选）　旅行社经与旅游者协商一致或者应旅游者要求指定具体购物场所、安排另行付费旅游项目的，应当与旅游者签订书面合同，并遵守下列规范：（一）不得影响同一团队其他旅游者的行程安排；（二）不得通过指定具体购物场所和安排另行付费旅游项目获取回扣等不正当利益；（三）具体购物场所、另行付费旅游项目经营场所应当同时面向其他社会公众开放；（四）事先向旅游者明示具体购物场所、另行付费旅游项目的基本信息及可能存在的消费风险。
逐项履行和适用性核对
-/
def check_e522a675232f_48 : Rule :=
  ⟨"旅行社经与旅游者协商一致或者应旅游者要求指定具体购物场所、安排另行付费旅游项目的，应当与旅游者签订书面合同，并遵守下列规范：", .joint, "不得影响同一团队其他旅游者的行程安排", "不得通过指定具体购物场所和安排另行付费旅游项目获取回扣等不正当利益", ["具体购物场所、另行付费旅游项目经营场所应当同时面向其他社会公众开放",
   "事先向旅游者明示具体购物场所、另行付费旅游项目的基本信息及可能存在的消费风险"]⟩
theorem rule_e522a675232f_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e522a675232f_48 s xs = hit check_e522a675232f_48.mode ↔
      s = .yes ∧ xs.length = count check_e522a675232f_48 ∧ witness check_e522a675232f_48.mode ∈ xs :=
  hit_iff check_e522a675232f_48 s xs
example : tests check_e522a675232f_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六十四条（节选）　旅游者与旅游经营者发生争议的，旅游者可以通过以下途径解决：（一）与旅游经营者协商；（二）向消费者协会、旅游行业协会投诉；（三）向旅游、市场监管等行政管理部门投诉；（四）旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，申请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_e522a675232f_64 : Rule :=
  ⟨"旅游者与旅游经营者发生争议的，旅游者可以通过以下途径解决：", .option, "与旅游经营者协商", "向消费者协会、旅游行业协会投诉", ["向旅游、市场监管等行政管理部门投诉",
   "旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，申请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_e522a675232f_64 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e522a675232f_64 s xs = hit check_e522a675232f_64.mode ↔
      s = .yes ∧ xs.length = count check_e522a675232f_64 ∧ witness check_e522a675232f_64.mode ∈ xs :=
  hit_iff check_e522a675232f_64 s xs
example : tests check_e522a675232f_64 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十四条（节选）　处置单位应当执行行业规范和操作规范，并遵守下列规定：（一）保持生活垃圾处置设施、设备正常运行，对接收的生活垃圾及时进行处置；（二）按照技术标准分类处置生活垃圾，不得将已分类的生活垃圾混合处置；（三）对废水、废气、废渣、噪声以及周边土壤污染等进行处理，并按照规定进行环境修复；（四）定期向绿化市容部门报送接收、处置生活垃圾的来源、数量、类别等信息。
逐项履行和适用性核对
-/
def check_247de5fb2342_34 : Rule :=
  ⟨"处置单位应当执行行业规范和操作规范，并遵守下列规定：", .joint, "保持生活垃圾处置设施、设备正常运行，对接收的生活垃圾及时进行处置", "按照技术标准分类处置生活垃圾，不得将已分类的生活垃圾混合处置", ["对废水、废气、废渣、噪声以及周边土壤污染等进行处理，并按照规定进行环境修复",
   "定期向绿化市容部门报送接收、处置生活垃圾的来源、数量、类别等信息"]⟩
theorem rule_247de5fb2342_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_247de5fb2342_34 s xs = hit check_247de5fb2342_34.mode ↔
      s = .yes ∧ xs.length = count check_247de5fb2342_34 ∧ witness check_247de5fb2342_34.mode ∈ xs :=
  hit_iff check_247de5fb2342_34 s xs
example : tests check_247de5fb2342_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十九条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（二）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（三）取得传承、传播工作或者其他活动相应的报酬；（四）与非物质文化遗产保护相关的其他权利。
逐项权利行使核对
-/
def check_866ab8169fa6_29 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人享有下列权利：", .right, "开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "合理利用非物质文化遗产代表性项目，提供相关产品和服务", ["取得传承、传播工作或者其他活动相应的报酬",
   "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_866ab8169fa6_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_866ab8169fa6_29 s xs = hit check_866ab8169fa6_29.mode ↔
      s = .yes ∧ xs.length = count check_866ab8169fa6_29 ∧ witness check_866ab8169fa6_29.mode ∈ xs :=
  hit_iff check_866ab8169fa6_29 s xs
example : tests check_866ab8169fa6_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十二条（节选）　非物质文化遗产代表性项目的保护单位享有下列权利：（一）对非物质文化遗产代表性项目进行研究；（二）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（三）向文化行政管理部门推荐非物质文化遗产代表性项目的代表性传承人；（四）与非物质文化遗产保护相关的其他权利。
逐项权利行使核对
-/
def check_866ab8169fa6_32 : Rule :=
  ⟨"非物质文化遗产代表性项目的保护单位享有下列权利：", .right, "对非物质文化遗产代表性项目进行研究", "合理利用非物质文化遗产代表性项目，提供相关产品和服务", ["向文化行政管理部门推荐非物质文化遗产代表性项目的代表性传承人",
   "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_866ab8169fa6_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_866ab8169fa6_32 s xs = hit check_866ab8169fa6_32.mode ↔
      s = .yes ∧ xs.length = count check_866ab8169fa6_32 ∧ witness check_866ab8169fa6_32.mode ∈ xs :=
  hit_iff check_866ab8169fa6_32 s xs
example : tests check_866ab8169fa6_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第三十五条（节选）　食用农产品批发交易市场、标准化菜市场等场所除履行法律、法规、规章规定的职责外，还应当合理划定功能区，加强基础设施建设，配备食品安全设施设备，保持场内环境卫生整洁，并遵守下列规定：（一）设立食品安全信息公示牌，配备专职食品安全管理员；（二）建立入场食品经营者档案，并查验入场经营食品相关证明材料；（三）指导并督促入场食品经营者建立食品经营记录；（四）明确入场食品经营者的食品安全责任；（五）按规定将相关信息上传至本市食品安全信息追溯平台。
逐项履行和适用性核对
-/
def check_aabc3adf7d85_35 : Rule :=
  ⟨"食用农产品批发交易市场、标准化菜市场等场所除履行法律、法规、规章规定的职责外，还应当合理划定功能区，加强基础设施建设，配备食品安全设施设备，保持场内环境卫生整洁，并遵守下列规定：", .joint, "设立食品安全信息公示牌，配备专职食品安全管理员", "建立入场食品经营者档案，并查验入场经营食品相关证明材料", ["指导并督促入场食品经营者建立食品经营记录",
   "明确入场食品经营者的食品安全责任",
   "按规定将相关信息上传至本市食品安全信息追溯平台"]⟩
theorem rule_aabc3adf7d85_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_aabc3adf7d85_35 s xs = hit check_aabc3adf7d85_35.mode ↔
      s = .yes ∧ xs.length = count check_aabc3adf7d85_35 ∧ witness check_aabc3adf7d85_35.mode ∈ xs :=
  hit_iff check_aabc3adf7d85_35 s xs
example : tests check_aabc3adf7d85_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
