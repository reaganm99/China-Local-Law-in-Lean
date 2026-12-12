import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十九条（节选）　建设项目应当与环境相协调，
协调关系核对
-/
def check_66a9e790836c_19 : Rule := ⟨"建设项目", .relation, "与", "环境", "相协调"⟩
theorem rule_66a9e790836c_19 (e : Evidence) :
    review check_66a9e790836c_19 e = .met ↔ fulfilled check_66a9e790836c_19 e :=
  met_iff check_66a9e790836c_19 e
example : tests check_66a9e790836c_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十六条（节选）　政府有关部门，应当根据国家的产业政策和省的有关规定，对个体工商户和私营企业在投资方向、产品结构、科技信息等方面提供指导、咨询和服务。
遵照依据核对
-/
def check_0ba4a75d5e8c_26 : Rule := ⟨"政府有关部门，", .source, "根据", "国家的产业政策和省的有关规定", "对个体工商户和私营企业在投资方向、产品结构、科技信息等方面提供指导、咨询和服务"⟩
theorem rule_0ba4a75d5e8c_26 (e : Evidence) :
    review check_0ba4a75d5e8c_26 e = .met ↔ fulfilled check_0ba4a75d5e8c_26 e :=
  met_iff check_0ba4a75d5e8c_26 e
example : tests check_0ba4a75d5e8c_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十七条（节选）　在丽江古城经营的店铺，其招牌、门面装修、店内设施、照明灯具和光色应当与古城风貌、氛围相协调。
协调关系核对
-/
def check_94c6a4fb732b_27 : Rule := ⟨"在丽江古城经营的店铺，其招牌、门面装修、店内设施、照明灯具和光色", .relation, "与", "古城风貌、氛围", "相协调"⟩
theorem rule_94c6a4fb732b_27 (e : Evidence) :
    review check_94c6a4fb732b_27 e = .met ↔ fulfilled check_94c6a4fb732b_27 e :=
  met_iff check_94c6a4fb732b_27 e
example : tests check_94c6a4fb732b_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十二条（节选）　工资集体协商应当采用协商会议形式进行。
明示途径核对
-/
def check_0cffaca70271_22 : Rule := ⟨"工资集体协商", .means, "采用", "协商会议形式", "进行"⟩
theorem rule_0cffaca70271_22 (e : Evidence) :
    review check_0cffaca70271_22 e = .met ↔ fulfilled check_0cffaca70271_22 e :=
  met_iff check_0cffaca70271_22 e
example : tests check_0cffaca70271_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第九条（节选）　城镇新建的居民区，必须按人均不低于0.2平方米的用地指标规划建设公共体育设施。
遵照依据核对
-/
def check_700b1c6fe47b_9 : Rule := ⟨"城镇新建的居民区，", .source, "按", "人均不低于0.2平方米的用地指标规划", "建设公共体育设施"⟩
theorem rule_700b1c6fe47b_9 (e : Evidence) :
    review check_700b1c6fe47b_9 e = .met ↔ fulfilled check_700b1c6fe47b_9 e :=
  met_iff check_700b1c6fe47b_9 e
example : tests check_700b1c6fe47b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五条（节选）　促进民族自治地方科学技术进步必须根据建立社会主义市场经济体制的需要，改革科学技术体制，
遵照依据核对
-/
def check_7a5747c9611a_5 : Rule := ⟨"促进民族自治地方科学技术进步", .source, "根据", "建立社会主义市场经济体制的需要", "改革科学技术体制"⟩
theorem rule_7a5747c9611a_5 (e : Evidence) :
    review check_7a5747c9611a_5 e = .met ↔ fulfilled check_7a5747c9611a_5 e :=
  met_iff check_7a5747c9611a_5 e
example : tests check_7a5747c9611a_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第十二条（节选）　新建、改建、扩建居民住宅区、移民搬迁安置点，应当按照国家和省有关规定、标准，规划和建设配套的公共文化设施。
遵照依据核对
-/
def check_e2cb45fe740c_12 : Rule := ⟨"新建、改建、扩建居民住宅区、移民搬迁安置点，", .source, "按照", "国家和省有关规定、标准", "规划和建设配套的公共文化设施"⟩
theorem rule_e2cb45fe740c_12 (e : Evidence) :
    review check_e2cb45fe740c_12 e = .met ↔ fulfilled check_e2cb45fe740c_12 e :=
  met_iff check_e2cb45fe740c_12 e
example : tests check_e2cb45fe740c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十六条（节选）　新型农村合作医疗的保障水平应当与筹资水平相适应。
适应关系核对
-/
def check_60583ffdd8c4_26 : Rule := ⟨"新型农村合作医疗的保障水平", .relation, "与", "筹资水平", "相适应"⟩
theorem rule_60583ffdd8c4_26 (e : Evidence) :
    review check_60583ffdd8c4_26 e = .met ↔ fulfilled check_60583ffdd8c4_26 e :=
  met_iff check_60583ffdd8c4_26 e
example : tests check_60583ffdd8c4_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第八条（节选）　联名提出的，领衔代表应当采取适当方式，使参加联名的代表了解建议、批评和意见的内容；
明示途径核对
-/
def check_e934690c6559_8 : Rule := ⟨"联名提出的，领衔代表", .means, "采取", "适当方式", "使参加联名的代表了解建议、批评和意见的内容"⟩
theorem rule_e934690c6559_8 (e : Evidence) :
    review check_e934690c6559_8 e = .met ↔ fulfilled check_e934690c6559_8 e :=
  met_iff check_e934690c6559_8 e
example : tests check_e934690c6559_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十条（节选）　口岸查验机构应当按照实用为主、厉行节约的原则，实现口岸资源集约利用、设施共享共用。
遵照依据核对
-/
def check_0d599cdc0152_10 : Rule := ⟨"口岸查验机构", .source, "按照", "实用为主、厉行节约的原则", "实现口岸资源集约利用、设施共享共用"⟩
theorem rule_0d599cdc0152_10 (e : Evidence) :
    review check_0d599cdc0152_10 e = .met ↔ fulfilled check_0d599cdc0152_10 e :=
  met_iff check_0d599cdc0152_10 e
example : tests check_0d599cdc0152_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二十九条（节选）　产生大宗工业固体废物的单位应当采取有效措施，减少大宗工业固体废物的产生量，
明示途径核对
-/
def check_88f520676101_29 : Rule := ⟨"产生大宗工业固体废物的单位", .means, "采取", "有效措施", "减少大宗工业固体废物的产生量"⟩
theorem rule_88f520676101_29 (e : Evidence) :
    review check_88f520676101_29 e = .met ↔ fulfilled check_88f520676101_29 e :=
  met_iff check_88f520676101_29 e
example : tests check_88f520676101_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十条（节选）　开展国防教育，应当按照国家的有关规定和实际情况，确定相应的教育内容和时间，
遵照依据核对
-/
def check_d16edf810fe1_10 : Rule := ⟨"开展国防教育，", .source, "按照", "国家的有关规定和实际情况", "确定相应的教育内容和时间"⟩
theorem rule_d16edf810fe1_10 (e : Evidence) :
    review check_d16edf810fe1_10 e = .met ↔ fulfilled check_d16edf810fe1_10 e :=
  met_iff check_d16edf810fe1_10 e
example : tests check_d16edf810fe1_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当结合区域功能定位和土壤污染防治需要，科学布局生活污水和生活垃圾处理、固体废物处置、废旧物资再利用等设施和场所；
结合情形核对
-/
def check_ab2f3d2a2ddd_13 : Rule := ⟨"县级以上人民政府及其有关部门", .circumstance, "结合", "区域功能定位和土壤污染防治需要", "科学布局生活污水和生活垃圾处理、固体废物处置、废旧物资再利用等设施和场所"⟩
theorem rule_ab2f3d2a2ddd_13 (e : Evidence) :
    review check_ab2f3d2a2ddd_13 e = .met ↔ fulfilled check_ab2f3d2a2ddd_13 e :=
  met_iff check_ab2f3d2a2ddd_13 e
example : tests check_ab2f3d2a2ddd_13 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十三条（节选）　地热水资源的开发利用，必须按统一的规划实施。
遵照依据核对
-/
def check_edc736bcaab6_13 : Rule := ⟨"地热水资源的开发利用，", .source, "按", "统一的规划", "实施"⟩
theorem rule_edc736bcaab6_13 (e : Evidence) :
    review check_edc736bcaab6_13 e = .met ↔ fulfilled check_edc736bcaab6_13 e :=
  met_iff check_edc736bcaab6_13 e
example : tests check_edc736bcaab6_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十一条（节选）　交通、能源、水利、通信等重大基础设施建设规划应当与相应的城镇体系规划相衔接。
衔接关系核对
-/
def check_bba0e05a6b9b_11 : Rule := ⟨"交通、能源、水利、通信等重大基础设施建设规划", .relation, "与", "相应的城镇体系规划", "相衔接"⟩
theorem rule_bba0e05a6b9b_11 (e : Evidence) :
    review check_bba0e05a6b9b_11 e = .met ↔ fulfilled check_bba0e05a6b9b_11 e :=
  met_iff check_bba0e05a6b9b_11 e
example : tests check_bba0e05a6b9b_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十三条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_7174976d2d29_23 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_7174976d2d29_23 (e : Evidence) :
    review check_7174976d2d29_23 e = .met ↔ fulfilled check_7174976d2d29_23 e :=
  met_iff check_7174976d2d29_23 e
example : tests check_7174976d2d29_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十八条（节选）　从事房屋建筑、市政基础设施建设、水利工程施工、道路建设工程施工、建（构）筑物拆除、园林绿化、物料运输和堆放等可能产生扬尘污染活动的，施工单位应当采取防尘抑尘措施，防止产生扬尘污染，
明示途径核对
-/
def check_7174976d2d29_28 : Rule := ⟨"从事房屋建筑、市政基础设施建设、水利工程施工、道路建设工程施工、建（构）筑物拆除、园林绿化、物料运输和堆放等可能产生扬尘污染活动的，施工单位", .means, "采取", "防尘抑尘措施", "防止产生扬尘污染"⟩
theorem rule_7174976d2d29_28 (e : Evidence) :
    review check_7174976d2d29_28 e = .met ↔ fulfilled check_7174976d2d29_28 e :=
  met_iff check_7174976d2d29_28 e
example : tests check_7174976d2d29_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十四条（节选）　代表的活动经费应当按照财政预算管理相关规定使用，
遵照依据核对
-/
def check_45c62a798ac7_34 : Rule := ⟨"代表的活动经费", .source, "按照", "财政预算", "管理相关规定使用"⟩
theorem rule_45c62a798ac7_34 (e : Evidence) :
    review check_45c62a798ac7_34 e = .met ↔ fulfilled check_45c62a798ac7_34 e :=
  met_iff check_45c62a798ac7_34 e
example : tests check_45c62a798ac7_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十二条（节选）　企业、事业单位职工代表大会中的妇女代表所占比例应当与本单位女职工所占的比例相适应。
适应关系核对
-/
def check_8db231baf677_12 : Rule := ⟨"企业、事业单位职工代表大会中的妇女代表所占比例", .relation, "与", "本单位女职工所占的比例", "相适应"⟩
theorem rule_8db231baf677_12 (e : Evidence) :
    review check_8db231baf677_12 e = .met ↔ fulfilled check_8db231baf677_12 e :=
  met_iff check_8db231baf677_12 e
example : tests check_8db231baf677_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第三条（节选）　学校和其他教育机构应当根据国家和本省的有关规定，自主进行教师管理工作。
遵照依据核对
-/
def check_de55a09ceed6_3 : Rule := ⟨"学校和其他教育机构", .source, "根据", "国家和本省的有关规定", "自主进行教师管理工作"⟩
theorem rule_de55a09ceed6_3 (e : Evidence) :
    review check_de55a09ceed6_3 e = .met ↔ fulfilled check_de55a09ceed6_3 e :=
  met_iff check_de55a09ceed6_3 e
example : tests check_de55a09ceed6_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第九条（节选）　上级财政应当通过一般性财政转移支付、专项财政转移支付、民族优惠政策财政转移支付以及国家确定的其他方式，加大对民族自治地方财政转移支付的力度，
明示途径核对
-/
def check_f6470282491c_9 : Rule := ⟨"上级财政", .means, "通过", "一般性财政转移支付、专项财政转移支付、民族优惠政策财政转移支付以及国家确定的其他方式", "加大对民族自治地方财政转移支付的力度"⟩
theorem rule_f6470282491c_9 (e : Evidence) :
    review check_f6470282491c_9 e = .met ↔ fulfilled check_f6470282491c_9 e :=
  met_iff check_f6470282491c_9 e
example : tests check_f6470282491c_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十五条（节选）　因采矿和建设，使原有植被受到破坏的，必须采取措施，恢复表土层和植被，
明示途径核对
-/
def check_0ce113956418_15 : Rule := ⟨"因采矿和建设，使原有植被受到破坏的，", .means, "采取", "措施", "恢复表土层和植被"⟩
theorem rule_0ce113956418_15 (e : Evidence) :
    review check_0ce113956418_15 e = .met ↔ fulfilled check_0ce113956418_15 e :=
  met_iff check_0ce113956418_15 e
example : tests check_0ce113956418_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十三条（节选）　在水能丰富的河流，应当按照批准的规划，有计划地进行多目标梯级开发。
遵照依据核对
-/
def check_69744c08ff10_13 : Rule := ⟨"在水能丰富的河流，", .source, "按照", "批准的规划", "有计划地进行多目标梯级开发"⟩
theorem rule_69744c08ff10_13 (e : Evidence) :
    review check_69744c08ff10_13 e = .met ↔ fulfilled check_69744c08ff10_13 e :=
  met_iff check_69744c08ff10_13 e
example : tests check_69744c08ff10_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第六条（节选）　县级以上人民政府及其教育行政部门应当通过举办双语幼儿园、民族学校、民族部（班）、少数民族预科教育等多种办学形式，发展具有少数民族教育特色并能适应民族地区经济社会发展的学前教育、义务教育、普通高中教育、职业教育、高等教育、特殊教育；
明示途径核对
-/
def check_e0f5dbee46f3_6 : Rule := ⟨"县级以上人民政府及其教育行政部门", .means, "通过", "举办双语幼儿园、民族学校、民族部（班）、少数民族预科教育等多种办学形式", "发展具有少数民族教育特色并能适应民族地区经济社会发展的学前教育、义务教育、普通高中教育、职业教育、高等教育、特殊教育"⟩
theorem rule_e0f5dbee46f3_6 (e : Evidence) :
    review check_e0f5dbee46f3_6 e = .met ↔ fulfilled check_e0f5dbee46f3_6 e :=
  met_iff check_e0f5dbee46f3_6 e
example : tests check_e0f5dbee46f3_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三条（节选）　建设工程勘察、设计应当与社会、经济发展水平相适应，
适应关系核对
-/
def check_15849bb47fa9_3 : Rule := ⟨"建设工程勘察、设计", .relation, "与", "社会、经济发展水平", "相适应"⟩
theorem rule_15849bb47fa9_3 (e : Evidence) :
    review check_15849bb47fa9_3 e = .met ↔ fulfilled check_15849bb47fa9_3 e :=
  met_iff check_15849bb47fa9_3 e
example : tests check_15849bb47fa9_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十六条（节选）　地震重点监视防御区县级以上建设行政主管部门、地震工作主管部门应当通过科普教育宣传、建设抗震样板房、技术培训等多种方式，指导村（居）民自建房屋进行抗震设防。
明示途径核对
-/
def check_6f45621a6835_36 : Rule := ⟨"地震重点监视防御区县级以上建设行政主管部门、地震工作主管部门", .means, "通过", "科普教育宣传、建设抗震样板房、技术培训等多种方式", "指导村（居）民自建房屋进行抗震设防"⟩
theorem rule_6f45621a6835_36 (e : Evidence) :
    review check_6f45621a6835_36 e = .met ↔ fulfilled check_6f45621a6835_36 e :=
  met_iff check_6f45621a6835_36 e
example : tests check_6f45621a6835_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十四条（节选）　各级科技计划项目均可进入技术市场公开招标，招标应当按照平等、择优、公正的原则进行。
遵照依据核对
-/
def check_082ac1a05497_14 : Rule := ⟨"各级科技计划项目均可进入技术市场公开招标，招标", .source, "按照", "平等、择优、公正的原则", "进行"⟩
theorem rule_082ac1a05497_14 (e : Evidence) :
    review check_082ac1a05497_14 e = .met ↔ fulfilled check_082ac1a05497_14 e :=
  met_iff check_082ac1a05497_14 e
example : tests check_082ac1a05497_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十二条（节选）　干旱发生后，县级以上人民政府防汛抗旱指挥机构应当根据抗旱预案的规定，启动相应干旱等级的抗旱应急响应措施，
遵照依据核对
-/
def check_a6530fa5b52f_22 : Rule := ⟨"干旱发生后，县级以上人民政府防汛抗旱指挥机构", .source, "根据", "抗旱预案的规定", "启动相应干旱等级的抗旱应急响应措施"⟩
theorem rule_a6530fa5b52f_22 (e : Evidence) :
    review check_a6530fa5b52f_22 e = .met ↔ fulfilled check_a6530fa5b52f_22 e :=
  met_iff check_a6530fa5b52f_22 e
example : tests check_a6530fa5b52f_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十八条（节选）　限水措施涉及的用水户应当采取相应措施，减少旱灾影响和损失。
明示途径核对
-/
def check_a6530fa5b52f_28 : Rule := ⟨"限水措施涉及的用水户", .means, "采取", "相应措施", "减少旱灾影响和损失"⟩
theorem rule_a6530fa5b52f_28 (e : Evidence) :
    review check_a6530fa5b52f_28 e = .met ↔ fulfilled check_a6530fa5b52f_28 e :=
  met_iff check_a6530fa5b52f_28 e
example : tests check_a6530fa5b52f_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第十七条（节选）　抚仙湖流域国土空间保护和科学利用专项规划是抚仙湖保护和科学利用的规划依据，水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化、风景名胜区等其他规划应当与抚仙湖流域国土空间保护和科学利用专项规划相衔接。
衔接关系核对
-/
def check_825220ef7a38_17 : Rule := ⟨"抚仙湖流域国土空间保护和科学利用专项规划是抚仙湖保护和科学利用的规划依据，水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化、风景名胜区等其他规划", .relation, "与", "抚仙湖流域国土空间保护和科学利用专项规划", "相衔接"⟩
theorem rule_825220ef7a38_17 (e : Evidence) :
    review check_825220ef7a38_17 e = .met ↔ fulfilled check_825220ef7a38_17 e :=
  met_iff check_825220ef7a38_17 e
example : tests check_825220ef7a38_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十九条（节选）　玉溪市、有关县级人民政府及其生态环境、水行政、湖泊管理等部门应当采取有效措施，加大对抚仙湖及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_825220ef7a38_29 : Rule := ⟨"玉溪市、有关县级人民政府及其生态环境、水行政、湖泊管理等部门", .means, "采取", "有效措施", "加大对抚仙湖及入湖河道的水污染防治、监管力度"⟩
theorem rule_825220ef7a38_29 (e : Evidence) :
    review check_825220ef7a38_29 e = .met ↔ fulfilled check_825220ef7a38_29 e :=
  met_iff check_825220ef7a38_29 e
example : tests check_825220ef7a38_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第九条（节选）　招标人应当按照经审批、核准的招标内容组织招标，
遵照依据核对
-/
def check_9f542fa7761f_9 : Rule := ⟨"招标人", .source, "按照", "经审批、核准的招标内容", "组织招标"⟩
theorem rule_9f542fa7761f_9 (e : Evidence) :
    review check_9f542fa7761f_9 e = .met ↔ fulfilled check_9f542fa7761f_9 e :=
  met_iff check_9f542fa7761f_9 e
example : tests check_9f542fa7761f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十二条（节选）　从事散装水泥生产和应用的单位及个人，应当采取有效措施，加强安全生产、清洁生产和环境保护管理，
明示途径核对
-/
def check_8d5c6e2b6953_22 : Rule := ⟨"从事散装水泥生产和应用的单位及个人，", .means, "采取", "有效措施", "加强安全生产、清洁生产和环境保护管理"⟩
theorem rule_8d5c6e2b6953_22 (e : Evidence) :
    review check_8d5c6e2b6953_22 e = .met ↔ fulfilled check_8d5c6e2b6953_22 e :=
  met_iff check_8d5c6e2b6953_22 e
example : tests check_8d5c6e2b6953_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第十七条（节选）　星云湖流域国土空间保护和科学利用专项规划是星云湖保护和科学利用的规划依据，水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化等其他规划应当与星云湖流域国土空间保护和科学利用专项规划相衔接。
衔接关系核对
-/
def check_ca9129c41251_17 : Rule := ⟨"星云湖流域国土空间保护和科学利用专项规划是星云湖保护和科学利用的规划依据，水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化等其他规划", .relation, "与", "星云湖流域国土空间保护和科学利用专项规划", "相衔接"⟩
theorem rule_ca9129c41251_17 (e : Evidence) :
    review check_ca9129c41251_17 e = .met ↔ fulfilled check_ca9129c41251_17 e :=
  met_iff check_ca9129c41251_17 e
example : tests check_ca9129c41251_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十八条（节选）　玉溪市人民政府、江川区人民政府及其生态环境、水行政、湖泊管理等部门应当采取有效措施，加大对星云湖及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_ca9129c41251_28 : Rule := ⟨"玉溪市人民政府、江川区人民政府及其生态环境、水行政、湖泊管理等部门", .means, "采取", "有效措施", "加大对星云湖及入湖河道的水污染防治、监管力度"⟩
theorem rule_ca9129c41251_28 (e : Evidence) :
    review check_ca9129c41251_28 e = .met ↔ fulfilled check_ca9129c41251_28 e :=
  met_iff check_ca9129c41251_28 e
example : tests check_ca9129c41251_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二条（节选）　昭通市人民政府应当根据保护区规划和黑颈鹤越冬栖息规律以及湿地生态功能特点，把黑颈鹤夜宿地和主要觅食的大海子、跳墩河、勒力寨等湿地区域作为重点保护区域。
遵照依据核对
-/
def check_073a43434952_2 : Rule := ⟨"昭通市人民政府", .source, "根据", "保护区规划和黑颈鹤越冬栖息规律以及湿地生态功能特点", "把黑颈鹤夜宿地和主要觅食的大海子、跳墩河、勒力寨等湿地区域作为重点保护区域"⟩
theorem rule_073a43434952_2 (e : Evidence) :
    review check_073a43434952_2 e = .met ↔ fulfilled check_073a43434952_2 e :=
  met_iff check_073a43434952_2 e
example : tests check_073a43434952_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十三条（节选）　单位和个人从事产生油烟、噪声、异味、粉尘污染的饮食、加工、服务等经营活动，应当采取措施，防止对周边环境污染。
明示途径核对
-/
def check_9374027db797_33 : Rule := ⟨"单位和个人从事产生油烟、噪声、异味、粉尘污染的饮食、加工、服务等经营活动，", .means, "采取", "措施", "防止对周边环境污染"⟩
theorem rule_9374027db797_33 (e : Evidence) :
    review check_9374027db797_33 e = .met ↔ fulfilled check_9374027db797_33 e :=
  met_iff check_9374027db797_33 e
example : tests check_9374027db797_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十条（节选）　玉溪市、通海县人民政府及其生态环境、水行政、湖泊管理等部门应当采取有效措施，加大对杞麓湖及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_3987c82b6028_30 : Rule := ⟨"玉溪市、通海县人民政府及其生态环境、水行政、湖泊管理等部门", .means, "采取", "有效措施", "加大对杞麓湖及入湖河道的水污染防治、监管力度"⟩
theorem rule_3987c82b6028_30 (e : Evidence) :
    review check_3987c82b6028_30 e = .met ↔ fulfilled check_3987c82b6028_30 e :=
  met_iff check_3987c82b6028_30 e
example : tests check_3987c82b6028_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第十八条（节选）　森林防火期内，无民事行为能力人和限制民事行为能力人的监护人，应当采取措施，防止被监护人野外用火、玩火。
明示途径核对
-/
def check_329dec0875f5_18 : Rule := ⟨"森林防火期内，无民事行为能力人和限制民事行为能力人的监护人，", .means, "采取", "措施", "防止被监护人野外用火、玩火"⟩
theorem rule_329dec0875f5_18 (e : Evidence) :
    review check_329dec0875f5_18 e = .met ↔ fulfilled check_329dec0875f5_18 e :=
  met_iff check_329dec0875f5_18 e
example : tests check_329dec0875f5_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第七条（节选）　民族乡的人民代表大会依照宪法、法律规定的权限，应当采取适合民族特点的具体措施，加强基层政权建设，
明示途径核对
-/
def check_31b103bfedbe_7 : Rule := ⟨"民族乡的人民代表大会依照宪法、法律规定的权限，", .means, "采取", "适合民族特点的具体措施", "加强基层政权建设"⟩
theorem rule_31b103bfedbe_7 (e : Evidence) :
    review check_31b103bfedbe_7 e = .met ↔ fulfilled check_31b103bfedbe_7 e :=
  met_iff check_31b103bfedbe_7 e
example : tests check_31b103bfedbe_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二十三条（节选）　民族乡应当结合当地实际，发展教育、科技、文化、卫生和体育等社会事业，
结合情形核对
-/
def check_31b103bfedbe_23 : Rule := ⟨"民族乡", .circumstance, "结合", "当地实际", "发展教育、科技、文化、卫生和体育等社会事业"⟩
theorem rule_31b103bfedbe_23 (e : Evidence) :
    review check_31b103bfedbe_23 e = .met ↔ fulfilled check_31b103bfedbe_23 e :=
  met_iff check_31b103bfedbe_23 e
example : tests check_31b103bfedbe_23 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第二十四条（节选）　城市的规划和建设应当根据气候可行性论证结果，合理利用空气污染物扩散气象条件，
遵照依据核对
-/
def check_4ee527aa9bcb_24 : Rule := ⟨"城市的规划和建设", .source, "根据", "气候可行性论证结果", "合理利用空气污染物扩散气象条件"⟩
theorem rule_4ee527aa9bcb_24 (e : Evidence) :
    review check_4ee527aa9bcb_24 e = .met ↔ fulfilled check_4ee527aa9bcb_24 e :=
  met_iff check_4ee527aa9bcb_24 e
example : tests check_4ee527aa9bcb_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第三十条（节选）　省人民政府水行政主管部门应当根据水土保持监测情况，每年发布1次水土保持公告，
遵照依据核对
-/
def check_abd02babb14d_30 : Rule := ⟨"省人民政府水行政主管部门", .source, "根据", "水土保持监测情况", "每年发布1次水土保持公告"⟩
theorem rule_abd02babb14d_30 (e : Evidence) :
    review check_abd02babb14d_30 e = .met ↔ fulfilled check_abd02babb14d_30 e :=
  met_iff check_abd02babb14d_30 e
example : tests check_abd02babb14d_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十五条（节选）　编制泸沽湖自然保护区、风景名胜区、旅游发展等相关规划应当与泸沽湖流域国土空间保护和科学利用专项规划相衔接。
衔接关系核对
-/
def check_73344a18beca_15 : Rule := ⟨"编制泸沽湖自然保护区、风景名胜区、旅游发展等相关规划", .relation, "与", "泸沽湖流域国土空间保护和科学利用专项规划", "相衔接"⟩
theorem rule_73344a18beca_15 (e : Evidence) :
    review check_73344a18beca_15 e = .met ↔ fulfilled check_73344a18beca_15 e :=
  met_iff check_73344a18beca_15 e
example : tests check_73344a18beca_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十条（节选）　市、县人民政府及其有关部门、泸沽湖管理机构应当采取有效措施，加大对泸沽湖以及入湖河道水污染防治、监管力度，
明示途径核对
-/
def check_73344a18beca_30 : Rule := ⟨"市、县人民政府及其有关部门、泸沽湖管理机构", .means, "采取", "有效措施", "加大对泸沽湖以及入湖河道水污染防治、监管力度"⟩
theorem rule_73344a18beca_30 (e : Evidence) :
    review check_73344a18beca_30 e = .met ↔ fulfilled check_73344a18beca_30 e :=
  met_iff check_73344a18beca_30 e
example : tests check_73344a18beca_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十八条（节选）　泸沽湖流域应当采取有效措施，转变农业发展方式，
明示途径核对
-/
def check_73344a18beca_48 : Rule := ⟨"泸沽湖流域", .means, "采取", "有效措施", "转变农业发展方式"⟩
theorem rule_73344a18beca_48 (e : Evidence) :
    review check_73344a18beca_48 e = .met ↔ fulfilled check_73344a18beca_48 e :=
  met_iff check_73344a18beca_48 e
example : tests check_73344a18beca_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十条（节选）　在中小企业发展基金中，应当根据需要安排适当数额用于支持中小企业实施清洁生产。
遵照依据核对
-/
def check_a63e96a1814e_10 : Rule := ⟨"在中小企业发展基金中，", .source, "根据", "需要", "安排适当数额用于支持中小企业实施清洁生产"⟩
theorem rule_a63e96a1814e_10 (e : Evidence) :
    review check_a63e96a1814e_10 e = .met ↔ fulfilled check_a63e96a1814e_10 e :=
  met_iff check_a63e96a1814e_10 e
example : tests check_a63e96a1814e_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十五条（节选）　县级以上财政、税务等行政主管部门应当按照国家有关规定，对实施清洁生产的企业，
遵照依据核对
-/
def check_a63e96a1814e_15 : Rule := ⟨"县级以上财政、税务等行政主管部门", .source, "按照", "国家有关规定", "对实施清洁生产的企业"⟩
theorem rule_a63e96a1814e_15 (e : Evidence) :
    review check_a63e96a1814e_15 e = .met ↔ fulfilled check_a63e96a1814e_15 e :=
  met_iff check_a63e96a1814e_15 e
example : tests check_a63e96a1814e_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十九条（节选）　在湿地范围内的建设项目，应当与湿地景观相协调，
协调关系核对
-/
def check_bef07a7c59a9_19 : Rule := ⟨"在湿地范围内的建设项目，", .relation, "与", "湿地景观", "相协调"⟩
theorem rule_bef07a7c59a9_19 (e : Evidence) :
    review check_bef07a7c59a9_19 e = .met ↔ fulfilled check_bef07a7c59a9_19 e :=
  met_iff check_bef07a7c59a9_19 e
example : tests check_bef07a7c59a9_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十四条（节选）　昆明市人民政府、有关县级人民政府及其生态环境、滇池管理等主管部门应当采取有效措施，加大对滇池及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_d6c95ee6fdca_34 : Rule := ⟨"昆明市人民政府、有关县级人民政府及其生态环境、滇池管理等主管部门", .means, "采取", "有效措施", "加大对滇池及入湖河道的水污染防治、监管力度"⟩
theorem rule_d6c95ee6fdca_34 (e : Evidence) :
    review check_d6c95ee6fdca_34 e = .met ↔ fulfilled check_d6c95ee6fdca_34 e :=
  met_iff check_d6c95ee6fdca_34 e
example : tests check_d6c95ee6fdca_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十八条（节选）　牛栏江流域内实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护水污染物排放自动监测设备，
遵照依据核对
-/
def check_2acda9c27ecf_28 : Rule := ⟨"牛栏江流域内实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护水污染物排放自动监测设备"⟩
theorem rule_2acda9c27ecf_28 (e : Evidence) :
    review check_2acda9c27ecf_28 e = .met ↔ fulfilled check_2acda9c27ecf_28 e :=
  met_iff check_2acda9c27ecf_28 e
example : tests check_2acda9c27ecf_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十七条（节选）　省人民政府应当按照国务院下达的总量控制指标进行逐级分解。
遵照依据核对
-/
def check_7c44ac69deaa_37 : Rule := ⟨"省人民政府", .source, "按照", "国务院下达的总量控制指标", "进行逐级分解"⟩
theorem rule_7c44ac69deaa_37 (e : Evidence) :
    review check_7c44ac69deaa_37 e = .met ↔ fulfilled check_7c44ac69deaa_37 e :=
  met_iff check_7c44ac69deaa_37 e
example : tests check_7c44ac69deaa_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十六条（节选）　可能产生电离、电磁辐射污染的企业事业单位和其他生产经营者应当采取有效的污染防治措施，确保电离、电磁辐射强度符合国家规定的标准。
明示途径核对
-/
def check_7c44ac69deaa_46 : Rule := ⟨"可能产生电离、电磁辐射污染的企业事业单位和其他生产经营者", .means, "采取", "有效的污染防治措施", "确保电离、电磁辐射强度符合国家规定的标准"⟩
theorem rule_7c44ac69deaa_46 (e : Evidence) :
    review check_7c44ac69deaa_46 e = .met ↔ fulfilled check_7c44ac69deaa_46 e :=
  met_iff check_7c44ac69deaa_46 e
example : tests check_7c44ac69deaa_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第八条（节选）　县级以上人民政府有关部门、电信管理机构、电信业务经营者、新闻媒体应当通过多种形式，宣传普及电信设施建设保护法律、法规和电信设施安全、电磁辐射等知识，
明示途径核对
-/
def check_8c89f888c171_8 : Rule := ⟨"县级以上人民政府有关部门、电信管理机构、电信业务经营者、新闻媒体", .means, "通过", "多种形式", "宣传普及电信设施建设保护法律、法规和电信设施安全、电磁辐射等知识"⟩
theorem rule_8c89f888c171_8 (e : Evidence) :
    review check_8c89f888c171_8 e = .met ↔ fulfilled check_8c89f888c171_8 e :=
  met_iff check_8c89f888c171_8 e
example : tests check_8c89f888c171_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十二条（节选）　电力线路的设计、建设单位在现有技术和自然条件允许的情况下，应当采取增加杆塔高度、缩短档距等措施，保障居住人的安全和正常生活的空间，
明示途径核对
-/
def check_b5cedd6ce132_32 : Rule := ⟨"电力线路的设计、建设单位在现有技术和自然条件允许的情况下，", .means, "采取", "增加杆塔高度、缩短档距等措施", "保障居住人的安全和正常生活的空间"⟩
theorem rule_b5cedd6ce132_32 (e : Evidence) :
    review check_b5cedd6ce132_32 e = .met ↔ fulfilled check_b5cedd6ce132_32 e :=
  met_iff check_b5cedd6ce132_32 e
example : tests check_b5cedd6ce132_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十六条（节选）　当事人应当按照约定履行自愿达成的和解、调解协议，
遵照依据核对
-/
def check_107e7062defb_36 : Rule := ⟨"当事人", .source, "按照", "约定", "履行自愿达成的和解、调解协议"⟩
theorem rule_107e7062defb_36 (e : Evidence) :
    review check_107e7062defb_36 e = .met ↔ fulfilled check_107e7062defb_36 e :=
  met_iff check_107e7062defb_36 e
example : tests check_107e7062defb_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第二十条（节选）　对暂时不能利用的矿石和暂时不能综合回收的共生、伴生矿产应当采取有效的保护措施，防止资源损失、破坏。
明示途径核对
-/
def check_6f9021159113_20 : Rule := ⟨"对暂时不能利用的矿石和暂时不能综合回收的共生、伴生矿产", .means, "采取", "有效的保护措施", "防止资源损失、破坏"⟩
theorem rule_6f9021159113_20 (e : Evidence) :
    review check_6f9021159113_20 e = .met ↔ fulfilled check_6f9021159113_20 e :=
  met_iff check_6f9021159113_20 e
example : tests check_6f9021159113_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第二十三条（节选）　图书馆（室）、博物馆（院）、文化馆（站）、美术馆、纪念馆、展览馆、科技馆（站）、体育馆（场）、工人文化宫、青少年活动中心、妇女儿童活动中心等公共服务单位，应当采取多种形式开展社会科学普及活动。
明示途径核对
-/
def check_60ebaf5d7016_23 : Rule := ⟨"图书馆（室）、博物馆（院）、文化馆（站）、美术馆、纪念馆、展览馆、科技馆（站）、体育馆（场）、工人文化宫、青少年活动中心、妇女儿童活动中心等公共服务单位，", .means, "采取", "多种形式", "开展社会科学普及活动"⟩
theorem rule_60ebaf5d7016_23 (e : Evidence) :
    review check_60ebaf5d7016_23 e = .met ↔ fulfilled check_60ebaf5d7016_23 e :=
  met_iff check_60ebaf5d7016_23 e
example : tests check_60ebaf5d7016_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十五条（节选）　编制程海水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化等相关规划应当与程海流域国土空间保护和科学利用专项规划相衔接。
衔接关系核对
-/
def check_aa0082819e1f_15 : Rule := ⟨"编制程海水环境保护治理、水资源利用、旅游发展、乡村振兴、新型城镇化等相关规划", .relation, "与", "程海流域国土空间保护和科学利用专项规划", "相衔接"⟩
theorem rule_aa0082819e1f_15 (e : Evidence) :
    review check_aa0082819e1f_15 e = .met ↔ fulfilled check_aa0082819e1f_15 e :=
  met_iff check_aa0082819e1f_15 e
example : tests check_aa0082819e1f_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十七条（节选）　丽江市、永胜县人民政府及其有关部门、程海管理机构应当采取有效措施，加大对程海及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_aa0082819e1f_27 : Rule := ⟨"丽江市、永胜县人民政府及其有关部门、程海管理机构", .means, "采取", "有效措施", "加大对程海及入湖河道的水污染防治、监管力度"⟩
theorem rule_aa0082819e1f_27 (e : Evidence) :
    review check_aa0082819e1f_27 e = .met ↔ fulfilled check_aa0082819e1f_27 e :=
  met_iff check_aa0082819e1f_27 e
example : tests check_aa0082819e1f_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位和其他组织、个体工商户，以及本省在省外、境外设立的企业事业单位和其他组织等统计调查对象，必须依照统计法律、法规和统计制度的规定，如实提供统计资料。
遵照依据核对
-/
def check_db7f0d5d78cf_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位和其他组织、个体工商户，以及本省在省外、境外设立的企业事业单位和其他组织等统计调查对象，", .source, "依照", "统计法律、法规和统计制度的规定", "如实提供统计资料"⟩
theorem rule_db7f0d5d78cf_2 (e : Evidence) :
    review check_db7f0d5d78cf_2 e = .met ↔ fulfilled check_db7f0d5d78cf_2 e :=
  met_iff check_db7f0d5d78cf_2 e
example : tests check_db7f0d5d78cf_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十六条（节选）　工程造林、城市绿化必须根据各级人民政府的绿化造林规划编制施工设计，
遵照依据核对
-/
def check_7b28f62dd237_16 : Rule := ⟨"工程造林、城市绿化", .source, "根据", "各级人民政府的绿化造林规划", "编制施工设计"⟩
theorem rule_7b28f62dd237_16 (e : Evidence) :
    review check_7b28f62dd237_16 e = .met ↔ fulfilled check_7b28f62dd237_16 e :=
  met_iff check_7b28f62dd237_16 e
example : tests check_7b28f62dd237_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第六条（节选）　高等职业学校教育是高等教育的重要组成部分，应当结合高等教育的改革、调整，积极发展。
结合情形核对
-/
def check_89cfef37425b_6 : Rule := ⟨"高等职业学校教育是高等教育的重要组成部分，", .circumstance, "结合", "高等教育的改革、调整", "积极发展"⟩
theorem rule_89cfef37425b_6 (e : Evidence) :
    review check_89cfef37425b_6 e = .met ↔ fulfilled check_89cfef37425b_6 e :=
  met_iff check_89cfef37425b_6 e
example : tests check_89cfef37425b_6 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十条（节选）　县级以上人民政府编制的国民经济和社会发展规划、城镇体系规划、城镇总体规划和重大建设项目的布局，应当与当地水资源条件相适应。
适应关系核对
-/
def check_61bb90e5f8bb_10 : Rule := ⟨"县级以上人民政府编制的国民经济和社会发展规划、城镇体系规划、城镇总体规划和重大建设项目的布局，", .relation, "与", "当地水资源条件", "相适应"⟩
theorem rule_61bb90e5f8bb_10 (e : Evidence) :
    review check_61bb90e5f8bb_10 e = .met ↔ fulfilled check_61bb90e5f8bb_10 e :=
  met_iff check_61bb90e5f8bb_10 e
example : tests check_61bb90e5f8bb_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十四条（节选）　建筑物的设计和建造应当与太阳能等新能源的利用相结合。
结合关系核对
-/
def check_cd5dce7ffe4d_14 : Rule := ⟨"建筑物的设计和建造", .relation, "与", "太阳能等新能源的利用", "相结合"⟩
theorem rule_cd5dce7ffe4d_14 (e : Evidence) :
    review check_cd5dce7ffe4d_14 e = .met ↔ fulfilled check_cd5dce7ffe4d_14 e :=
  met_iff check_cd5dce7ffe4d_14 e
example : tests check_cd5dce7ffe4d_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十二条（节选）　入湖河道所在地州（市）、县（市、区）人民政府应当采取措施，完善截污治污体系，
明示途径核对
-/
def check_4579c6346962_22 : Rule := ⟨"入湖河道所在地州（市）、县（市、区）人民政府", .means, "采取", "措施", "完善截污治污体系"⟩
theorem rule_4579c6346962_22 (e : Evidence) :
    review check_4579c6346962_22 e = .met ↔ fulfilled check_4579c6346962_22 e :=
  met_iff check_4579c6346962_22 e
example : tests check_4579c6346962_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十六条（节选）　入湖河道所在地州（市）、县（市、区）人民政府应当通过水系连通、生态补水、改善河道周边环境等措施，增加入湖河道水量，
明示途径核对
-/
def check_4579c6346962_26 : Rule := ⟨"入湖河道所在地州（市）、县（市、区）人民政府", .means, "通过", "水系连通、生态补水、改善河道周边环境等措施", "增加入湖河道水量"⟩
theorem rule_4579c6346962_26 (e : Evidence) :
    review check_4579c6346962_26 e = .met ↔ fulfilled check_4579c6346962_26 e :=
  met_iff check_4579c6346962_26 e
example : tests check_4579c6346962_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第十一条（节选）　编制防震减灾规划应当通过书面、会议、网络等方式，征求有关部门、单位、专家和社会公众的意见。
明示途径核对
-/
def check_d4cbab675a47_11 : Rule := ⟨"编制防震减灾规划", .means, "通过", "书面、会议、网络等方式", "征求有关部门、单位、专家和社会公众的意见"⟩
theorem rule_d4cbab675a47_11 (e : Evidence) :
    review check_d4cbab675a47_11 e = .met ↔ fulfilled check_d4cbab675a47_11 e :=
  met_iff check_d4cbab675a47_11 e
example : tests check_d4cbab675a47_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三十条（节选）　昆明市人民政府及其生态环境、水行政、管理机构等部门应当采取有效措施，加大对阳宗海及入湖河道的水污染防治、监管力度，
明示途径核对
-/
def check_a6c1c93fcfac_30 : Rule := ⟨"昆明市人民政府及其生态环境、水行政、管理机构等部门", .means, "采取", "有效措施", "加大对阳宗海及入湖河道的水污染防治、监管力度"⟩
theorem rule_a6c1c93fcfac_30 (e : Evidence) :
    review check_a6c1c93fcfac_30 e = .met ↔ fulfilled check_a6c1c93fcfac_30 e :=
  met_iff check_a6c1c93fcfac_30 e
example : tests check_a6c1c93fcfac_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十三条（节选）　阳宗海保护区内向大气排放污染物，应当采取脱硫、脱硝、除尘、防尘等有效防治大气污染的措施，符合国家规定的排放标准。
明示途径核对
-/
def check_a6c1c93fcfac_53 : Rule := ⟨"阳宗海保护区内向大气排放污染物，", .means, "采取", "脱硫、脱硝、除尘、防尘等有效防治大气污染的措施", "符合国家规定的排放标准"⟩
theorem rule_a6c1c93fcfac_53 (e : Evidence) :
    review check_a6c1c93fcfac_53 e = .met ↔ fulfilled check_a6c1c93fcfac_53 e :=
  met_iff check_a6c1c93fcfac_53 e
example : tests check_a6c1c93fcfac_53 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十四条（节选）　阳宗海保护区产业结构和布局应当与生态系统和资源环境承载能力相适应。
适应关系核对
-/
def check_a6c1c93fcfac_54 : Rule := ⟨"阳宗海保护区产业结构和布局", .relation, "与", "生态系统和资源环境承载能力", "相适应"⟩
theorem rule_a6c1c93fcfac_54 (e : Evidence) :
    review check_a6c1c93fcfac_54 e = .met ↔ fulfilled check_a6c1c93fcfac_54 e :=
  met_iff check_a6c1c93fcfac_54 e
example : tests check_a6c1c93fcfac_54 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
