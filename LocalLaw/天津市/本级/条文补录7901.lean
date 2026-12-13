import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十五条（节选）　经审查，认为规范性文件不存在本条例第十五条规定的情形，但是有下列情形之一的，法制工作委员会可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_0c36f6d1d318_35 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第十五条规定的情形，但是有下列情形之一的，法制工作委员会可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_0c36f6d1d318_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c36f6d1d318_35 s xs = hit check_0c36f6d1d318_35.mode ↔
      s = .yes ∧ xs.length = count check_0c36f6d1d318_35 ∧ witness check_0c36f6d1d318_35.mode ∈ xs :=
  hit_iff check_0c36f6d1d318_35 s xs
example : tests check_0c36f6d1d318_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十七条（节选）　职工有下列情形之一的，可以申请提取职工住房公积金账户内的存储余额：（一）购买、建造、翻建、大修自有住房的；（二）偿还购房贷款本息的；（三）支付自住住房房租的；（四）离休、退休的；（五）完全丧失劳动能力并与所在单位终止劳动关系的；（六）到国外或者港、澳、台地区定居的；（七）市人民政府规定的其他情形。
择一事由和适用性核对
-/
def check_545467a8a381_27 : Rule :=
  ⟨"职工有下列情形之一的，可以申请提取职工住房公积金账户内的存储余额：", .trigger, "购买、建造、翻建、大修自有住房的", "偿还购房贷款本息的", ["支付自住住房房租的",
   "离休、退休的",
   "完全丧失劳动能力并与所在单位终止劳动关系的",
   "到国外或者港、澳、台地区定居的",
   "市人民政府规定的其他情形"]⟩
theorem rule_545467a8a381_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_545467a8a381_27 s xs = hit check_545467a8a381_27.mode ↔
      s = .yes ∧ xs.length = count check_545467a8a381_27 ∧ witness check_545467a8a381_27.mode ∈ xs :=
  hit_iff check_545467a8a381_27 s xs
example : tests check_545467a8a381_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第三十二条（节选）　华侨、华侨投资设立的企业、华侨社会组织在本市的合法权益受到侵犯的，可以依法通过下列途径解决：（一）协商和解或者申请调解；（二）向侨务部门或者其他有关部门投诉；（三）申请仲裁；（四）申请行政裁决、行政复议；（五）向人民法院提起诉讼；（六）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_afcb3a1cbe7d_32 : Rule :=
  ⟨"华侨、华侨投资设立的企业、华侨社会组织在本市的合法权益受到侵犯的，可以依法通过下列途径解决：", .option, "协商和解或者申请调解", "向侨务部门或者其他有关部门投诉", ["申请仲裁",
   "申请行政裁决、行政复议",
   "向人民法院提起诉讼",
   "法律、法规规定的其他途径"]⟩
theorem rule_afcb3a1cbe7d_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_afcb3a1cbe7d_32 s xs = hit check_afcb3a1cbe7d_32.mode ↔
      s = .yes ∧ xs.length = count check_afcb3a1cbe7d_32 ∧ witness check_afcb3a1cbe7d_32.mode ∈ xs :=
  hit_iff check_afcb3a1cbe7d_32 s xs
example : tests check_afcb3a1cbe7d_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十二条（节选）　建成五十年以上的建筑，有下列情形之一的，可以确定为历史风貌建筑：（一）建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色和科学价值；（二）反映本市历史文化和民俗传统，具有时代特色和地域特色；（三）具有异国建筑风格特点；（四）著名建筑师的代表作品；（五）在革命发展史上具有特殊纪念意义；（六）在产业发展史上具有代表性的作坊、商铺、厂房和仓库等；（七）名人故居；（八）其他具有特殊历史意义的建筑。
择一事由和适用性核对
-/
def check_69180cb24895_12 : Rule :=
  ⟨"建成五十年以上的建筑，有下列情形之一的，可以确定为历史风貌建筑：", .trigger, "建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色和科学价值", "反映本市历史文化和民俗传统，具有时代特色和地域特色", ["具有异国建筑风格特点",
   "著名建筑师的代表作品",
   "在革命发展史上具有特殊纪念意义",
   "在产业发展史上具有代表性的作坊、商铺、厂房和仓库等",
   "名人故居",
   "其他具有特殊历史意义的建筑"]⟩
theorem rule_69180cb24895_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_69180cb24895_12 s xs = hit check_69180cb24895_12.mode ↔
      s = .yes ∧ xs.length = count check_69180cb24895_12 ∧ witness check_69180cb24895_12.mode ∈ xs :=
  hit_iff check_69180cb24895_12 s xs
example : tests check_69180cb24895_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十五条（节选）　规划资源部门履行监督检查职责时，有权采取下列措施：（一）要求被检查的单位或者个人提供有关土地权利的文件和资料，进行查阅或者予以复制；（二）要求被检查的单位或者个人就有关土地权利的问题作出说明；（三）进入被检查单位或者个人非法占用的土地现场进行勘测；（四）责令非法占用土地的单位或者个人停止违反土地管理法律、法规、规章的行为。
逐项可选行为核对
-/
def check_a4b35057b5bb_65 : Rule :=
  ⟨"规划资源部门履行监督检查职责时，有权采取下列措施：", .option, "要求被检查的单位或者个人提供有关土地权利的文件和资料，进行查阅或者予以复制", "要求被检查的单位或者个人就有关土地权利的问题作出说明", ["进入被检查单位或者个人非法占用的土地现场进行勘测",
   "责令非法占用土地的单位或者个人停止违反土地管理法律、法规、规章的行为"]⟩
theorem rule_a4b35057b5bb_65 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a4b35057b5bb_65 s xs = hit check_a4b35057b5bb_65.mode ↔
      s = .yes ∧ xs.length = count check_a4b35057b5bb_65 ∧ witness check_a4b35057b5bb_65.mode ∈ xs :=
  hit_iff check_a4b35057b5bb_65 s xs
example : tests check_a4b35057b5bb_65 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第三十二条（节选）　建设工程质量监督机构履行监督检查职责时，有权采取下列措施：（一）要求被检查单位提供有关工程质量的文件和资料；（二）进入施工现场进行质量检查；（三）发现存在工程质量隐患时，责令被检查单位就该质量隐患进行整改，其中涉及结构安全隐患的，责令停工整改；（四）查封、扣押施工现场存在质量问题的建筑材料、建筑构配件和设备；（五）法律、法规规定建设工程质量监督检查的其他措施。
逐项可选行为核对
-/
def check_300eb0c46c61_32 : Rule :=
  ⟨"建设工程质量监督机构履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位提供有关工程质量的文件和资料", "进入施工现场进行质量检查", ["发现存在工程质量隐患时，责令被检查单位就该质量隐患进行整改，其中涉及结构安全隐患的，责令停工整改",
   "查封、扣押施工现场存在质量问题的建筑材料、建筑构配件和设备",
   "法律、法规规定建设工程质量监督检查的其他措施"]⟩
theorem rule_300eb0c46c61_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_300eb0c46c61_32 s xs = hit check_300eb0c46c61_32.mode ↔
      s = .yes ∧ xs.length = count check_300eb0c46c61_32 ∧ witness check_300eb0c46c61_32.mode ∈ xs :=
  hit_iff check_300eb0c46c61_32 s xs
example : tests check_300eb0c46c61_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十条（节选）　商品房经营者应当严格遵守有关法律、法规和合同约定，不得有下列欺诈消费者行为：（一）未取得商品房销售许可证或者预售许可证，将房屋作为商品房出售；（二）将已经售出的商品房又销售给其他消费者；（三）销售被依法查封、限制转移的商品房。
逐项禁止与行为发生核对
-/
def check_25aa9dd86caf_30 : Rule :=
  ⟨"商品房经营者应当严格遵守有关法律、法规和合同约定，不得有下列欺诈消费者行为：", .ban, "未取得商品房销售许可证或者预售许可证，将房屋作为商品房出售", "将已经售出的商品房又销售给其他消费者", ["销售被依法查封、限制转移的商品房"]⟩
theorem rule_25aa9dd86caf_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_25aa9dd86caf_30 s xs = hit check_25aa9dd86caf_30.mode ↔
      s = .yes ∧ xs.length = count check_25aa9dd86caf_30 ∧ witness check_25aa9dd86caf_30.mode ∈ xs :=
  hit_iff check_25aa9dd86caf_30 s xs
example : tests check_25aa9dd86caf_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十四条（节选）　办理渔港内施工手续，应当提交以下材料：（一）施工项目申请书；（二）施工项目设计方案并附施工设计图；（三）需要的其他证明材料。
逐项履行和适用性核对
-/
def check_d30e0f7c973c_24 : Rule :=
  ⟨"办理渔港内施工手续，应当提交以下材料：", .joint, "施工项目申请书", "施工项目设计方案并附施工设计图", ["需要的其他证明材料"]⟩
theorem rule_d30e0f7c973c_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d30e0f7c973c_24 s xs = hit check_d30e0f7c973c_24.mode ↔
      s = .yes ∧ xs.length = count check_d30e0f7c973c_24 ∧ witness check_d30e0f7c973c_24.mode ∈ xs :=
  hit_iff check_d30e0f7c973c_24 s xs
example : tests check_d30e0f7c973c_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第二十六条（节选）　燃气经营企业应当建立健全安全保障制度，并遵守下列规定：（一）执行国家和本市对燃气设施运行、维护、抢修和更新改造的有关规定；（二）制定保障方案，明确长期、稳定的气源和供气保障措施；（三）对承担管理责任的燃气设施进行巡查、维护、检修和检验，及时消除安全事故隐患，并根据生产运行状况，对燃气设施进行安全评估；（四）对从业人员进行安全生产教育和培训。
逐项履行和适用性核对
-/
def check_df29656f29ec_26 : Rule :=
  ⟨"燃气经营企业应当建立健全安全保障制度，并遵守下列规定：", .joint, "执行国家和本市对燃气设施运行、维护、抢修和更新改造的有关规定", "制定保障方案，明确长期、稳定的气源和供气保障措施", ["对承担管理责任的燃气设施进行巡查、维护、检修和检验，及时消除安全事故隐患，并根据生产运行状况，对燃气设施进行安全评估",
   "对从业人员进行安全生产教育和培训"]⟩
theorem rule_df29656f29ec_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_df29656f29ec_26 s xs = hit check_df29656f29ec_26.mode ↔
      s = .yes ∧ xs.length = count check_df29656f29ec_26 ∧ witness check_df29656f29ec_26.mode ∈ xs :=
  hit_iff check_df29656f29ec_26 s xs
example : tests check_df29656f29ec_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十二条（节选）　受检单位应当履行下列义务:（一）做好检验前的准备工作，使特种设备处于适合的待检状态，提供安全的检验环境，并确定专人做好检验配合工作；（二）提供符合安全技术规范要求的有关资料和文件，并对其真实性、完整性和准确性负责；（三）对检验人员发现的缺陷和问题提出处理或者整改措施并且负责落实，及时向检验机构书面反馈处理或者整改情况，并且如实提供重大缺陷处理或者整改情况的资料。
逐项履行和适用性核对
-/
def check_d171608ee244_42 : Rule :=
  ⟨"受检单位应当履行下列义务:", .joint, "做好检验前的准备工作，使特种设备处于适合的待检状态，提供安全的检验环境，并确定专人做好检验配合工作", "提供符合安全技术规范要求的有关资料和文件，并对其真实性、完整性和准确性负责", ["对检验人员发现的缺陷和问题提出处理或者整改措施并且负责落实，及时向检验机构书面反馈处理或者整改情况，并且如实提供重大缺陷处理或者整改情况的资料"]⟩
theorem rule_d171608ee244_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d171608ee244_42 s xs = hit check_d171608ee244_42.mode ↔
      s = .yes ∧ xs.length = count check_d171608ee244_42 ∧ witness check_d171608ee244_42.mode ∈ xs :=
  hit_iff check_d171608ee244_42 s xs
example : tests check_d171608ee244_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第九条（节选）　在绿色生态屏障一级管控区内从事旅游等活动，应当遵守有关规定，不得有下列破坏生态环境的行为：（一）损害树木花草或者绿化设施；（二）擅自张贴、喷涂广告；（三）擅自摆摊、设点经营；（四）随地乱扔垃圾、乱刻乱画等不文明行为；（五）其他破坏生态环境的行为。
逐项禁止与行为发生核对
-/
def check_61ba3e15cbbf_9 : Rule :=
  ⟨"在绿色生态屏障一级管控区内从事旅游等活动，应当遵守有关规定，不得有下列破坏生态环境的行为：", .ban, "损害树木花草或者绿化设施", "擅自张贴、喷涂广告", ["擅自摆摊、设点经营",
   "随地乱扔垃圾、乱刻乱画等不文明行为",
   "其他破坏生态环境的行为"]⟩
theorem rule_61ba3e15cbbf_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_61ba3e15cbbf_9 s xs = hit check_61ba3e15cbbf_9.mode ↔
      s = .yes ∧ xs.length = count check_61ba3e15cbbf_9 ∧ witness check_61ba3e15cbbf_9.mode ∈ xs :=
  hit_iff check_61ba3e15cbbf_9 s xs
example : tests check_61ba3e15cbbf_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十二条（节选）　市、区人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将预算草案的初步方案提交本级人大财经委员会进行初步审查，并提供下列材料：（一）上一年度预算执行情况；（二）预算草案报告；（三）预算收支总表；（四）预算编制的主要依据和有关说明；（五）重点支出和重大投资项目预算安排；（六）部门预算草案；（七）政府债务情况表;（八）财政转移支付安排;（九）在具体编制预算草案过程中征求意见建议的情况；（十）其他相关材料。
逐项履行和适用性核对
-/
def check_83d7a4b95db2_12 : Rule :=
  ⟨"市、区人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将预算草案的初步方案提交本级人大财经委员会进行初步审查，并提供下列材料：", .joint, "上一年度预算执行情况", "预算草案报告", ["预算收支总表",
   "预算编制的主要依据和有关说明",
   "重点支出和重大投资项目预算安排",
   "部门预算草案",
   "政府债务情况表",
   "财政转移支付安排",
   "在具体编制预算草案过程中征求意见建议的情况",
   "其他相关材料"]⟩
theorem rule_83d7a4b95db2_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_83d7a4b95db2_12 s xs = hit check_83d7a4b95db2_12.mode ↔
      s = .yes ∧ xs.length = count check_83d7a4b95db2_12 ∧ witness check_83d7a4b95db2_12.mode ∈ xs :=
  hit_iff check_83d7a4b95db2_12 s xs
example : tests check_83d7a4b95db2_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
