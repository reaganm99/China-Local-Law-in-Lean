import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第八条（节选）　专业技术人员所在单位在继续教育中的职责：（一）贯彻继续教育法规，并根据继续教育规划、计划，结合本单位实际，制定具体实施办法；（二）确立与本单位密切相关的学习内容；（三）保证专业技术人员接受继续教育的时间，并按照规定或者约定提供必要的经费和条件；（四）保证专业技术人员接受继续教育期间，享受本单位在岗人员同等工资、社会保险和其他福利待遇。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a0da3fb73045_8 : Rule :=
  ⟨"专业技术人员所在单位在继续教育中的职责：", .role, ["贯彻继续教育法规，并根据继续教育规划、计划，结合本单位实际，制定具体实施办法", "确立与本单位密切相关的学习内容", "保证专业技术人员接受继续教育的时间，并按照规定或者约定提供必要的经费和条件", "保证专业技术人员接受继续教育期间，享受本单位在岗人员同等工资、社会保险和其他福利待遇"]⟩
theorem rule_a0da3fb73045_8 (e : Evidence) :
    confirmed check_a0da3fb73045_8 e = true ↔ e.sameCase = true ∧ e.common check_a0da3fb73045_8.head = .yes ∧
      (∃ s ∈ check_a0da3fb73045_8.items, matched check_a0da3fb73045_8 e s = true) ∧
      (requiresAll check_a0da3fb73045_8.mode = true → ∀ s ∈ check_a0da3fb73045_8.items, accounted check_a0da3fb73045_8 e s = true) :=
  confirmed_iff check_a0da3fb73045_8 e
set_option maxRecDepth 4096 in
example : tests check_a0da3fb73045_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十四条（节选）　开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主实行同行评议：（一）中医药科研项目评审、成果评价；（二）中医药团体或者个人表彰、奖励的评审；（三）中医药专业技术职务任职资格的评审；（四）中医药医疗、教学、科研机构的评审；（五）中医类医疗损害鉴定；（六）其他与中医药相关的评审、评估、鉴定等活动。
连续编号分项核对·列举事项的分项归属
-/
def check_d630eb2dfddc_54 : Rule :=
  ⟨"开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主实行同行评议：", .candidate, ["中医药科研项目评审、成果评价", "中医药团体或者个人表彰、奖励的评审", "中医药专业技术职务任职资格的评审", "中医药医疗、教学、科研机构的评审", "中医类医疗损害鉴定", "其他与中医药相关的评审、评估、鉴定等活动"]⟩
theorem rule_d630eb2dfddc_54 (e : Evidence) :
    confirmed check_d630eb2dfddc_54 e = true ↔ e.sameCase = true ∧ e.common check_d630eb2dfddc_54.head = .yes ∧
      (∃ s ∈ check_d630eb2dfddc_54.items, matched check_d630eb2dfddc_54 e s = true) ∧
      (requiresAll check_d630eb2dfddc_54.mode = true → ∀ s ∈ check_d630eb2dfddc_54.items, accounted check_d630eb2dfddc_54 e s = true) :=
  confirmed_iff check_d630eb2dfddc_54 e
set_option maxRecDepth 4096 in
example : tests check_d630eb2dfddc_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十一条（节选）　产品或者其包装上的标识应当真实，并符合下列要求：（一）有产品执行标准、产品质量检验合格证明；（二）有中文标明的产品名称、生产者名称和地址；属于委托或者授权生产的，还应当标明委托方或者授权方名称和地址；（三）根据产品特点和使用要求，需要标明产品规格、等级、所含主要成份的名称和含量的，用中文相应予以标明；需要事先让消费者知晓的，应当在外包装上标明，或者预先向消费者提供有关资料；（四）限期使用的产品，应当在显著位置清晰地标明生产日期和安全使用期或者标明失效日期；（五）使用不当，容易造成产品本身损坏或者可能危及人身、财产安全的产品，应当有警示标志或者中文警示说明；（六）实行生产许可证制度的产品，应当有生产许可证标志和编号；（七）实行强制性产品认证制度的产品，应当有认证标志；（八）实行能源效率标识管理制度的产品，应当有能源效率标识；（九）实行商品条码强制性标注管理的产品，应当有商品条码；（十）根据国家和本市有关规定应当标明的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_0dd2d8b7571c_11 : Rule :=
  ⟨"产品或者其包装上的标识应当真实，并符合下列要求：", .candidate, ["有产品执行标准、产品质量检验合格证明", "有中文标明的产品名称、生产者名称和地址；属于委托或者授权生产的，还应当标明委托方或者授权方名称和地址", "根据产品特点和使用要求，需要标明产品规格、等级、所含主要成份的名称和含量的，用中文相应予以标明；需要事先让消费者知晓的，应当在外包装上标明，或者预先向消费者提供有关资料", "限期使用的产品，应当在显著位置清晰地标明生产日期和安全使用期或者标明失效日期", "使用不当，容易造成产品本身损坏或者可能危及人身、财产安全的产品，应当有警示标志或者中文警示说明", "实行生产许可证制度的产品，应当有生产许可证标志和编号", "实行强制性产品认证制度的产品，应当有认证标志", "实行能源效率标识管理制度的产品，应当有能源效率标识", "实行商品条码强制性标注管理的产品，应当有商品条码", "根据国家和本市有关规定应当标明的其他内容"]⟩
theorem rule_0dd2d8b7571c_11 (e : Evidence) :
    confirmed check_0dd2d8b7571c_11 e = true ↔ e.sameCase = true ∧ e.common check_0dd2d8b7571c_11.head = .yes ∧
      (∃ s ∈ check_0dd2d8b7571c_11.items, matched check_0dd2d8b7571c_11 e s = true) ∧
      (requiresAll check_0dd2d8b7571c_11.mode = true → ∀ s ∈ check_0dd2d8b7571c_11.items, accounted check_0dd2d8b7571c_11 e s = true) :=
  confirmed_iff check_0dd2d8b7571c_11 e
set_option maxRecDepth 4096 in
example : tests check_0dd2d8b7571c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第六条（节选）　下列事项不作为代表议案提出：（一）中央国家机关职权范围内的事项；（二）地方行政机关、监察机关、审判机关、检察机关职权范围内的事项；（三）区县（自治县）和乡、民族乡、镇人民代表大会职权范围内的事项；（四）政党、社会团体、企业事业单位和个人的事务；（五）不属于市人民代表大会职权范围内的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_60e5784da9e6_6 : Rule :=
  ⟨"下列事项不作为代表议案提出：", .candidate, ["中央国家机关职权范围内的事项", "地方行政机关、监察机关、审判机关、检察机关职权范围内的事项", "区县（自治县）和乡、民族乡、镇人民代表大会职权范围内的事项", "政党、社会团体、企业事业单位和个人的事务", "不属于市人民代表大会职权范围内的其他事项"]⟩
theorem rule_60e5784da9e6_6 (e : Evidence) :
    confirmed check_60e5784da9e6_6 e = true ↔ e.sameCase = true ∧ e.common check_60e5784da9e6_6.head = .yes ∧
      (∃ s ∈ check_60e5784da9e6_6.items, matched check_60e5784da9e6_6 e s = true) ∧
      (requiresAll check_60e5784da9e6_6.mode = true → ∀ s ∈ check_60e5784da9e6_6.items, accounted check_60e5784da9e6_6 e s = true) :=
  confirmed_iff check_60e5784da9e6_6 e
set_option maxRecDepth 4096 in
example : tests check_60e5784da9e6_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十九条（节选）　人民调解委员会不得调解下列纠纷：（一）法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用民间调解方式解决的；（二）人民法院、公安机关或者其他行政机关已经受理或者解决的。
连续编号分项核对·列举禁令的行为命中
-/
def check_d7c2c61d3d90_19 : Rule :=
  ⟨"人民调解委员会不得调解下列纠纷：", .prohibited, ["法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用民间调解方式解决的", "人民法院、公安机关或者其他行政机关已经受理或者解决的"]⟩
theorem rule_d7c2c61d3d90_19 (e : Evidence) :
    confirmed check_d7c2c61d3d90_19 e = true ↔ e.sameCase = true ∧ e.common check_d7c2c61d3d90_19.head = .yes ∧
      (∃ s ∈ check_d7c2c61d3d90_19.items, matched check_d7c2c61d3d90_19 e s = true) ∧
      (requiresAll check_d7c2c61d3d90_19.mode = true → ∀ s ∈ check_d7c2c61d3d90_19.items, accounted check_d7c2c61d3d90_19 e s = true) :=
  confirmed_iff check_d7c2c61d3d90_19 e
set_option maxRecDepth 4096 in
example : tests check_d7c2c61d3d90_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十六条（节选）　供用电设施的运行维护管理及安全责任范围的责任分界点按下列各项确定：（一）公用低压线路供电的，以供电接户线用户端最后支持物为分界点，支持物属供电企业；（二）十千伏及以下公用高压线路供电的，以用户厂界外或配电室前的第一断路器或第一支持物为分界点，第一断路器或第一支持物属供电企业；（三）三十五千伏及以上公用高压线路供电的，以用户厂界外或用户变电站外第一基电杆为分界点，第一基电杆属供电企业；（四）采用电缆供电的，本着便于维护管理的原则，分界点由供电企业与用户协商确定；（五）产权属于用户且由用户运行维护的线路，以公用线路分支杆或专用线路接引的公用变电站外第一基电杆为分界点，专用线路第一基电杆属用户。
连续编号分项核对·列举事项的分项归属
-/
def check_9b38fdc929af_26 : Rule :=
  ⟨"供用电设施的运行维护管理及安全责任范围的责任分界点按下列各项确定：", .candidate, ["公用低压线路供电的，以供电接户线用户端最后支持物为分界点，支持物属供电企业", "十千伏及以下公用高压线路供电的，以用户厂界外或配电室前的第一断路器或第一支持物为分界点，第一断路器或第一支持物属供电企业", "三十五千伏及以上公用高压线路供电的，以用户厂界外或用户变电站外第一基电杆为分界点，第一基电杆属供电企业", "采用电缆供电的，本着便于维护管理的原则，分界点由供电企业与用户协商确定", "产权属于用户且由用户运行维护的线路，以公用线路分支杆或专用线路接引的公用变电站外第一基电杆为分界点，专用线路第一基电杆属用户"]⟩
theorem rule_9b38fdc929af_26 (e : Evidence) :
    confirmed check_9b38fdc929af_26 e = true ↔ e.sameCase = true ∧ e.common check_9b38fdc929af_26.head = .yes ∧
      (∃ s ∈ check_9b38fdc929af_26.items, matched check_9b38fdc929af_26 e s = true) ∧
      (requiresAll check_9b38fdc929af_26.mode = true → ∀ s ∈ check_9b38fdc929af_26.items, accounted check_9b38fdc929af_26 e s = true) :=
  confirmed_iff check_9b38fdc929af_26 e
set_option maxRecDepth 4096 in
example : tests check_9b38fdc929af_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第十七条（节选）　经认定的重大科技成果转化项目可享受下列优惠：（一）优先获得贷款贴息和科技成果转化资金、基金或风险基金的支持；（二）项目用地，应当符合土地利用总体规划和年度用地计划，经县级以上人民政府批准，可以划拨或有偿使用。
连续编号分项核对·列举事项的分项归属
-/
def check_a891e7501187_17 : Rule :=
  ⟨"经认定的重大科技成果转化项目可享受下列优惠：", .candidate, ["优先获得贷款贴息和科技成果转化资金、基金或风险基金的支持", "项目用地，应当符合土地利用总体规划和年度用地计划，经县级以上人民政府批准，可以划拨或有偿使用"]⟩
theorem rule_a891e7501187_17 (e : Evidence) :
    confirmed check_a891e7501187_17 e = true ↔ e.sameCase = true ∧ e.common check_a891e7501187_17.head = .yes ∧
      (∃ s ∈ check_a891e7501187_17.items, matched check_a891e7501187_17 e s = true) ∧
      (requiresAll check_a891e7501187_17.mode = true → ∀ s ∈ check_a891e7501187_17.items, accounted check_a891e7501187_17 e s = true) :=
  confirmed_iff check_a891e7501187_17 e
set_option maxRecDepth 4096 in
example : tests check_a891e7501187_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第三十六条（节选）　监察委员会受理下列信访事项：（一）对监察委员会工作的批评、建议、意见；（二）对监察对象不依法履职，违反秉公用权、廉洁从政从业以及道德操守等规定，涉嫌贪污贿赂、滥用职权、玩忽职守、权力寻租、利益输送、徇私舞弊以及浪费国家资财等职务违法犯罪行为的控告检举；（三）监察对象对监察委员会涉及本人的处理决定不服，提出的申诉；（四）被调查人及其近亲属对监察委员会及其工作人员违反法律法规、侵害被调查人合法权益的行为，提出的申诉；（五）依法应当由监察委员会受理的其他信访事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1c2cf33144fc_36 : Rule :=
  ⟨"监察委员会受理下列信访事项：", .candidate, ["对监察委员会工作的批评、建议、意见", "对监察对象不依法履职，违反秉公用权、廉洁从政从业以及道德操守等规定，涉嫌贪污贿赂、滥用职权、玩忽职守、权力寻租、利益输送、徇私舞弊以及浪费国家资财等职务违法犯罪行为的控告检举", "监察对象对监察委员会涉及本人的处理决定不服，提出的申诉", "被调查人及其近亲属对监察委员会及其工作人员违反法律法规、侵害被调查人合法权益的行为，提出的申诉", "依法应当由监察委员会受理的其他信访事项"]⟩
theorem rule_1c2cf33144fc_36 (e : Evidence) :
    confirmed check_1c2cf33144fc_36 e = true ↔ e.sameCase = true ∧ e.common check_1c2cf33144fc_36.head = .yes ∧
      (∃ s ∈ check_1c2cf33144fc_36.items, matched check_1c2cf33144fc_36 e s = true) ∧
      (requiresAll check_1c2cf33144fc_36.mode = true → ∀ s ∈ check_1c2cf33144fc_36.items, accounted check_1c2cf33144fc_36 e s = true) :=
  confirmed_iff check_1c2cf33144fc_36 e
set_option maxRecDepth 4096 in
example : tests check_1c2cf33144fc_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十九条（节选）　在保障道路交通安全、畅通的前提下，按照集约利用、审慎合理的原则，城市管理部门可以会同公安机关等有关部门在城市道路范围内合理设置路内停车泊位，并遵守下列规定：（一）按照相关标准划设路内停车泊位标志和标线，对停车泊位实施编号管理；（二）在人行道设置路内停车泊位等设施的，应当规范设置车辆进出通道，按照相关技术标准设置车辆出入口；（三）符合国家和本市路内停车泊位设置规范的其他要求。
连续编号分项核对·列举事项的分项归属
-/
def check_6771ebc2688f_19 : Rule :=
  ⟨"在保障道路交通安全、畅通的前提下，按照集约利用、审慎合理的原则，城市管理部门可以会同公安机关等有关部门在城市道路范围内合理设置路内停车泊位，并遵守下列规定：", .candidate, ["按照相关标准划设路内停车泊位标志和标线，对停车泊位实施编号管理", "在人行道设置路内停车泊位等设施的，应当规范设置车辆进出通道，按照相关技术标准设置车辆出入口", "符合国家和本市路内停车泊位设置规范的其他要求"]⟩
theorem rule_6771ebc2688f_19 (e : Evidence) :
    confirmed check_6771ebc2688f_19 e = true ↔ e.sameCase = true ∧ e.common check_6771ebc2688f_19.head = .yes ∧
      (∃ s ∈ check_6771ebc2688f_19.items, matched check_6771ebc2688f_19 e s = true) ∧
      (requiresAll check_6771ebc2688f_19.mode = true → ∀ s ∈ check_6771ebc2688f_19.items, accounted check_6771ebc2688f_19 e s = true) :=
  confirmed_iff check_6771ebc2688f_19 e
set_option maxRecDepth 4096 in
example : tests check_6771ebc2688f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第九条（节选）　下列公共场所的室外区域禁止吸烟：（一）中小学校、托幼机构、儿童福利院、少年宫、青少年活动中心、培训机构等以未成年人为主要活动人群的公共场所；（二）妇幼保健机构、儿童医院；（三）公共体育场馆、运动健身场所、演出场所；（四）公共交通工具的等候区；（五）法律、法规规定的其他禁止吸烟场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_7f803890da3c_9 : Rule :=
  ⟨"下列公共场所的室外区域禁止吸烟：", .prohibited, ["中小学校、托幼机构、儿童福利院、少年宫、青少年活动中心、培训机构等以未成年人为主要活动人群的公共场所", "妇幼保健机构、儿童医院", "公共体育场馆、运动健身场所、演出场所", "公共交通工具的等候区", "法律、法规规定的其他禁止吸烟场所"]⟩
theorem rule_7f803890da3c_9 (e : Evidence) :
    confirmed check_7f803890da3c_9 e = true ↔ e.sameCase = true ∧ e.common check_7f803890da3c_9.head = .yes ∧
      (∃ s ∈ check_7f803890da3c_9.items, matched check_7f803890da3c_9 e s = true) ∧
      (requiresAll check_7f803890da3c_9.mode = true → ∀ s ∈ check_7f803890da3c_9.items, accounted check_7f803890da3c_9 e s = true) :=
  confirmed_iff check_7f803890da3c_9 e
set_option maxRecDepth 4096 in
example : tests check_7f803890da3c_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第十条（节选）　本条例第九条规定以外的公共场所的室外区域可以设置吸烟区，设置吸烟区应当符合下列条件：（一）符合消防安全要求；（二）避开人群密集区域和行人必经的主要通道；（三）设置明显的吸烟区标识和指引标识；（四）配置收集烟灰、烟蒂等的器具，并配备吸烟有害健康的宣传资料。
连续编号分项核对·列举事项的分项归属
-/
def check_7f803890da3c_10 : Rule :=
  ⟨"本条例第九条规定以外的公共场所的室外区域可以设置吸烟区，设置吸烟区应当符合下列条件：", .candidate, ["符合消防安全要求", "避开人群密集区域和行人必经的主要通道", "设置明显的吸烟区标识和指引标识", "配置收集烟灰、烟蒂等的器具，并配备吸烟有害健康的宣传资料"]⟩
theorem rule_7f803890da3c_10 (e : Evidence) :
    confirmed check_7f803890da3c_10 e = true ↔ e.sameCase = true ∧ e.common check_7f803890da3c_10.head = .yes ∧
      (∃ s ∈ check_7f803890da3c_10.items, matched check_7f803890da3c_10 e s = true) ∧
      (requiresAll check_7f803890da3c_10.mode = true → ∀ s ∈ check_7f803890da3c_10.items, accounted check_7f803890da3c_10 e s = true) :=
  confirmed_iff check_7f803890da3c_10 e
set_option maxRecDepth 4096 in
example : tests check_7f803890da3c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十五条（节选）　经调查，农业机械的适用性、安全性、可靠性不符合国家、行业和本市有关规定的，由市农业农村主管部门按照下列规定处理：（一）属于购买者可以享受财政专项资金补贴的产品的，按照有关规定处理；（二）产品质量不符合法律法规规定的，应当同时移送市场监督管理部门依法处理。
连续编号分项核对·列举事项的分项归属
-/
def check_546193f402a3_25 : Rule :=
  ⟨"经调查，农业机械的适用性、安全性、可靠性不符合国家、行业和本市有关规定的，由市农业农村主管部门按照下列规定处理：", .candidate, ["属于购买者可以享受财政专项资金补贴的产品的，按照有关规定处理", "产品质量不符合法律法规规定的，应当同时移送市场监督管理部门依法处理"]⟩
theorem rule_546193f402a3_25 (e : Evidence) :
    confirmed check_546193f402a3_25 e = true ↔ e.sameCase = true ∧ e.common check_546193f402a3_25.head = .yes ∧
      (∃ s ∈ check_546193f402a3_25.items, matched check_546193f402a3_25 e s = true) ∧
      (requiresAll check_546193f402a3_25.mode = true → ∀ s ∈ check_546193f402a3_25.items, accounted check_546193f402a3_25 e s = true) :=
  confirmed_iff check_546193f402a3_25 e
set_option maxRecDepth 4096 in
example : tests check_546193f402a3_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第六条（节选）　农民享有下列初级卫生保健的权利：（一）参与本社区的初级卫生保健活动；（二）要求创建符合卫生的生产、生活环境；（三）要求提供卫生食品和安全饮用水；（四）得到预防、保健和康复服务；（五）得到基本医疗服务；（六）得到精神卫生服务；（七）获得损害健康的赔偿；（八）其他有利于增进健康的权利。
连续编号分项核对·列举事项的分项归属
-/
def check_d6e6436cdffa_6 : Rule :=
  ⟨"农民享有下列初级卫生保健的权利：", .candidate, ["参与本社区的初级卫生保健活动", "要求创建符合卫生的生产、生活环境", "要求提供卫生食品和安全饮用水", "得到预防、保健和康复服务", "得到基本医疗服务", "得到精神卫生服务", "获得损害健康的赔偿", "其他有利于增进健康的权利"]⟩
theorem rule_d6e6436cdffa_6 (e : Evidence) :
    confirmed check_d6e6436cdffa_6 e = true ↔ e.sameCase = true ∧ e.common check_d6e6436cdffa_6.head = .yes ∧
      (∃ s ∈ check_d6e6436cdffa_6.items, matched check_d6e6436cdffa_6 e s = true) ∧
      (requiresAll check_d6e6436cdffa_6.mode = true → ∀ s ∈ check_d6e6436cdffa_6.items, accounted check_d6e6436cdffa_6 e s = true) :=
  confirmed_iff check_d6e6436cdffa_6 e
set_option maxRecDepth 4096 in
example : tests check_d6e6436cdffa_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第九条（节选）　人力资源社会保障主管部门对下列事项实施劳动保障监察：（一）用人单位制定直接涉及劳动者切身利益的劳动保障规章制度及其执行的情况；（二）用人单位招（聘）用劳动者扣押居民身份证、学历证、专业技术资格证、职业资格证、社会保障卡等证件，要求劳动者提供担保或者以其他名义向劳动者收取保证金、押金等财物的情况；（三）用人单位建立用工档案的情况；（四）用人单位与劳动者订立和解除劳动合同，为劳动者出具解除或者终止劳动合同证明，办理劳动者档案和社会保险关系转移手续以及执行集体合同有关规定的情况；（五）用人单位支付劳动者劳动报酬、经济补偿、赔偿金以及遵守和执行最低工资标准规定的情况；（六）用人单位遵守工作时间、休息休假规定的情况；（七）用人单位遵守女职工和未成年工特殊劳动保护以及禁止使用童工规定的情况；（八）用人单位遵守职业培训和招用技术工种规定的情况；（九）用人单位参加社会保险和缴纳社会保险费的情况；（十）劳务派遣单位和用工单位遵守劳务派遣有关规定的情况；（十一）人力资源服务机构、职业技能培训机构、职业技能鉴定机构等遵守有关专门规定的情况；（十二）有关组织和人员遵守和执行社会保险基金、就业专项资金管理相关规定的情况；（十三）法律、法规规定的其他劳动保障监督检查事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4a656ddb1a62_9 : Rule :=
  ⟨"人力资源社会保障主管部门对下列事项实施劳动保障监察：", .candidate, ["用人单位制定直接涉及劳动者切身利益的劳动保障规章制度及其执行的情况", "用人单位招（聘）用劳动者扣押居民身份证、学历证、专业技术资格证、职业资格证、社会保障卡等证件，要求劳动者提供担保或者以其他名义向劳动者收取保证金、押金等财物的情况", "用人单位建立用工档案的情况", "用人单位与劳动者订立和解除劳动合同，为劳动者出具解除或者终止劳动合同证明，办理劳动者档案和社会保险关系转移手续以及执行集体合同有关规定的情况", "用人单位支付劳动者劳动报酬、经济补偿、赔偿金以及遵守和执行最低工资标准规定的情况", "用人单位遵守工作时间、休息休假规定的情况", "用人单位遵守女职工和未成年工特殊劳动保护以及禁止使用童工规定的情况", "用人单位遵守职业培训和招用技术工种规定的情况", "用人单位参加社会保险和缴纳社会保险费的情况", "劳务派遣单位和用工单位遵守劳务派遣有关规定的情况", "人力资源服务机构、职业技能培训机构、职业技能鉴定机构等遵守有关专门规定的情况", "有关组织和人员遵守和执行社会保险基金、就业专项资金管理相关规定的情况", "法律、法规规定的其他劳动保障监督检查事项"]⟩
theorem rule_4a656ddb1a62_9 (e : Evidence) :
    confirmed check_4a656ddb1a62_9 e = true ↔ e.sameCase = true ∧ e.common check_4a656ddb1a62_9.head = .yes ∧
      (∃ s ∈ check_4a656ddb1a62_9.items, matched check_4a656ddb1a62_9 e s = true) ∧
      (requiresAll check_4a656ddb1a62_9.mode = true → ∀ s ∈ check_4a656ddb1a62_9.items, accounted check_4a656ddb1a62_9 e s = true) :=
  confirmed_iff check_4a656ddb1a62_9 e
set_option maxRecDepth 4096 in
example : tests check_4a656ddb1a62_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十六条（节选）　市人力资源社会保障主管部门负责对下列用人单位的劳动保障监察：（一）住所地在主城区的中央和市属国有企业及国有控股企业；（二）住所地在主城区的中央直属和市直属的国家机关、事业单位、社会团体。
连续编号分项核对·列举事项的分项归属
-/
def check_4a656ddb1a62_16 : Rule :=
  ⟨"市人力资源社会保障主管部门负责对下列用人单位的劳动保障监察：", .candidate, ["住所地在主城区的中央和市属国有企业及国有控股企业", "住所地在主城区的中央直属和市直属的国家机关、事业单位、社会团体"]⟩
theorem rule_4a656ddb1a62_16 (e : Evidence) :
    confirmed check_4a656ddb1a62_16 e = true ↔ e.sameCase = true ∧ e.common check_4a656ddb1a62_16.head = .yes ∧
      (∃ s ∈ check_4a656ddb1a62_16.items, matched check_4a656ddb1a62_16 e s = true) ∧
      (requiresAll check_4a656ddb1a62_16.mode = true → ∀ s ∈ check_4a656ddb1a62_16.items, accounted check_4a656ddb1a62_16 e s = true) :=
  confirmed_iff check_4a656ddb1a62_16 e
set_option maxRecDepth 4096 in
example : tests check_4a656ddb1a62_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二十八条（节选）　实施劳动保障监察，有权采取下列措施：（一）对事实清楚、证据确凿的违反劳动保障法律、法规的行为，可以当场予以纠正；（二）进入与监察事项相关的场所进行检查、调查；（三）以文字记录、录音、录像、照相、复制等方式收集与监察事项相关的情况和资料；（四）询问与监察事项相关的单位和个人，要求其对调查事项有关的问题作出说明和解释、提供有关证明材料或者文件资料，必要时可以发出询问通知书；（五）对可能被转移、隐匿或者灭失的资料或者物品依法予以登记保存或者查封，并作出处理；（六）委托专业机构对监察事项或者专业性问题进行审计或者鉴定；（七）依法提请人民法院强制执行或者采取财产保全措施；（八）建议有关行政部门、单位依法吊销相关责任单位或者人员的营业执照、执业资格或者责令责任单位停业整顿等；（九）法律、法规规定可以采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_4a656ddb1a62_28 : Rule :=
  ⟨"实施劳动保障监察，有权采取下列措施：", .candidate, ["对事实清楚、证据确凿的违反劳动保障法律、法规的行为，可以当场予以纠正", "进入与监察事项相关的场所进行检查、调查", "以文字记录、录音、录像、照相、复制等方式收集与监察事项相关的情况和资料", "询问与监察事项相关的单位和个人，要求其对调查事项有关的问题作出说明和解释、提供有关证明材料或者文件资料，必要时可以发出询问通知书", "对可能被转移、隐匿或者灭失的资料或者物品依法予以登记保存或者查封，并作出处理", "委托专业机构对监察事项或者专业性问题进行审计或者鉴定", "依法提请人民法院强制执行或者采取财产保全措施", "建议有关行政部门、单位依法吊销相关责任单位或者人员的营业执照、执业资格或者责令责任单位停业整顿等", "法律、法规规定可以采取的其他措施"]⟩
theorem rule_4a656ddb1a62_28 (e : Evidence) :
    confirmed check_4a656ddb1a62_28 e = true ↔ e.sameCase = true ∧ e.common check_4a656ddb1a62_28.head = .yes ∧
      (∃ s ∈ check_4a656ddb1a62_28.items, matched check_4a656ddb1a62_28 e s = true) ∧
      (requiresAll check_4a656ddb1a62_28.mode = true → ∀ s ∈ check_4a656ddb1a62_28.items, accounted check_4a656ddb1a62_28 e s = true) :=
  confirmed_iff check_4a656ddb1a62_28 e
set_option maxRecDepth 4096 in
example : tests check_4a656ddb1a62_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第三十四条（节选）　人力资源社会保障主管部门对违反劳动保障法律、法规的行为，根据调查、检查结果，作出以下处理：（一）对依法应当给予行政处罚的，作出行政处罚决定；（二）对应当改正未改正的，依法责令改正或者作出相应的行政处理决定；（三）对符合本条例第三十二条规定的，撤销案件。
连续编号分项核对·列举事项的分项归属
-/
def check_4a656ddb1a62_34 : Rule :=
  ⟨"人力资源社会保障主管部门对违反劳动保障法律、法规的行为，根据调查、检查结果，作出以下处理：", .candidate, ["对依法应当给予行政处罚的，作出行政处罚决定", "对应当改正未改正的，依法责令改正或者作出相应的行政处理决定", "对符合本条例第三十二条规定的，撤销案件"]⟩
theorem rule_4a656ddb1a62_34 (e : Evidence) :
    confirmed check_4a656ddb1a62_34 e = true ↔ e.sameCase = true ∧ e.common check_4a656ddb1a62_34.head = .yes ∧
      (∃ s ∈ check_4a656ddb1a62_34.items, matched check_4a656ddb1a62_34 e s = true) ∧
      (requiresAll check_4a656ddb1a62_34.mode = true → ∀ s ∈ check_4a656ddb1a62_34.items, accounted check_4a656ddb1a62_34 e s = true) :=
  confirmed_iff check_4a656ddb1a62_34 e
set_option maxRecDepth 4096 in
example : tests check_4a656ddb1a62_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第八条（节选）　国有、集体企业及其控股企业和事业单位以外的其他企业和民办非企业单位应当公开下列事项：（一）单位制订的规章制度；（二）处分和处理职工的情况及理由；（三）职工养老、医疗、工伤、失业、生育以及法律法规规定的其他应当缴纳的社会保险费的缴纳情况；（四）安全生产、劳动保护、环境保护情况；（五）集体合同和工资集体协议的签订、续订、变更和履行情况；（六）其他涉及职工切身利益的法定义务的履行情况。
连续编号分项核对·逐项要求的履行记录
-/
def check_1a19c28aa345_8 : Rule :=
  ⟨"国有、集体企业及其控股企业和事业单位以外的其他企业和民办非企业单位应当公开下列事项：", .duty, ["单位制订的规章制度", "处分和处理职工的情况及理由", "职工养老、医疗、工伤、失业、生育以及法律法规规定的其他应当缴纳的社会保险费的缴纳情况", "安全生产、劳动保护、环境保护情况", "集体合同和工资集体协议的签订、续订、变更和履行情况", "其他涉及职工切身利益的法定义务的履行情况"]⟩
theorem rule_1a19c28aa345_8 (e : Evidence) :
    confirmed check_1a19c28aa345_8 e = true ↔ e.sameCase = true ∧ e.common check_1a19c28aa345_8.head = .yes ∧
      (∃ s ∈ check_1a19c28aa345_8.items, matched check_1a19c28aa345_8 e s = true) ∧
      (requiresAll check_1a19c28aa345_8.mode = true → ∀ s ∈ check_1a19c28aa345_8.items, accounted check_1a19c28aa345_8 e s = true) :=
  confirmed_iff check_1a19c28aa345_8 e
set_option maxRecDepth 4096 in
example : tests check_1a19c28aa345_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第九条（节选）　有下列情形之一，足以造成消费者或者相关公众误解的，属于本条第一款所称引人误解的商业宣传：（一）对商品作片面的宣传或者对比的；（二）忽略前提条件、必要信息使用或者不完全引用第三方数据、结论等内容的；（三）将科学上未定论的观点、现象等作为定论事实的；（四）使用歧义性语言进行宣传的；（五）组织、雇佣他人或者指使他人冒充顾客等进行销售诱导的；（六）其他引人误解的商业宣传。
连续编号分项核对·择一事由的触发
-/
def check_1e0c451093a7_9 : Rule :=
  ⟨"有下列情形之一，足以造成消费者或者相关公众误解的，属于本条第一款所称引人误解的商业宣传：", .reason, ["对商品作片面的宣传或者对比的", "忽略前提条件、必要信息使用或者不完全引用第三方数据、结论等内容的", "将科学上未定论的观点、现象等作为定论事实的", "使用歧义性语言进行宣传的", "组织、雇佣他人或者指使他人冒充顾客等进行销售诱导的", "其他引人误解的商业宣传"]⟩
theorem rule_1e0c451093a7_9 (e : Evidence) :
    confirmed check_1e0c451093a7_9 e = true ↔ e.sameCase = true ∧ e.common check_1e0c451093a7_9.head = .yes ∧
      (∃ s ∈ check_1e0c451093a7_9.items, matched check_1e0c451093a7_9 e s = true) ∧
      (requiresAll check_1e0c451093a7_9.mode = true → ∀ s ∈ check_1e0c451093a7_9.items, accounted check_1e0c451093a7_9 e s = true) :=
  confirmed_iff check_1e0c451093a7_9 e
set_option maxRecDepth 4096 in
example : tests check_1e0c451093a7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十九条（节选）　制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请人大常委会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人大及其常委会、本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门、派出机构制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_db50c4654fe3_39 : Rule :=
  ⟨"制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请人大常委会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人大及其常委会、本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门、派出机构制定的有关规范性文件予以撤销"]⟩
theorem rule_db50c4654fe3_39 (e : Evidence) :
    confirmed check_db50c4654fe3_39 e = true ↔ e.sameCase = true ∧ e.common check_db50c4654fe3_39.head = .yes ∧
      (∃ s ∈ check_db50c4654fe3_39.items, matched check_db50c4654fe3_39 e s = true) ∧
      (requiresAll check_db50c4654fe3_39.mode = true → ∀ s ∈ check_db50c4654fe3_39.items, accounted check_db50c4654fe3_39 e s = true) :=
  confirmed_iff check_db50c4654fe3_39 e
set_option maxRecDepth 4096 in
example : tests check_db50c4654fe3_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十六条（节选）　下列行为应当认定为考试作弊：（一）携带与考试内容相关的文字材料或者存储有与考试内容相关的电子设备参加考试的；（二）在考试中有夹带、抄袭、传递、换卷等行为的；（三）代替他人参加考试、由他人代替本人参加考试或者组织人员替人参加考试的；（四）利用通讯工具组织、策划或者实施传递试题、答案等考试信息行为的；（五）传播、出售保密期内试题、试卷、答案和评分参考的；（六）其他按国家规定应当认定为作弊的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_dcc49163d979_26 : Rule :=
  ⟨"下列行为应当认定为考试作弊：", .candidate, ["携带与考试内容相关的文字材料或者存储有与考试内容相关的电子设备参加考试的", "在考试中有夹带、抄袭、传递、换卷等行为的", "代替他人参加考试、由他人代替本人参加考试或者组织人员替人参加考试的", "利用通讯工具组织、策划或者实施传递试题、答案等考试信息行为的", "传播、出售保密期内试题、试卷、答案和评分参考的", "其他按国家规定应当认定为作弊的行为"]⟩
theorem rule_dcc49163d979_26 (e : Evidence) :
    confirmed check_dcc49163d979_26 e = true ↔ e.sameCase = true ∧ e.common check_dcc49163d979_26.head = .yes ∧
      (∃ s ∈ check_dcc49163d979_26.items, matched check_dcc49163d979_26 e s = true) ∧
      (requiresAll check_dcc49163d979_26.mode = true → ∀ s ∈ check_dcc49163d979_26.items, accounted check_dcc49163d979_26 e s = true) :=
  confirmed_iff check_dcc49163d979_26 e
set_option maxRecDepth 4096 in
example : tests check_dcc49163d979_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十三条（节选）　地方金融管理部门发现地方金融组织涉嫌违反监督管理规定，可以采取下列措施：（一）对地方金融组织的董事、监事、高级管理人员、主要股东等进行监管谈话；（二）出具风险提示函；（三）责令公开说明；（四）责令定期报告；（五）通报有关部门和单位；（六）法律、法规和国家规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c676c9272f7e_23 : Rule :=
  ⟨"地方金融管理部门发现地方金融组织涉嫌违反监督管理规定，可以采取下列措施：", .candidate, ["对地方金融组织的董事、监事、高级管理人员、主要股东等进行监管谈话", "出具风险提示函", "责令公开说明", "责令定期报告", "通报有关部门和单位", "法律、法规和国家规定的其他措施"]⟩
theorem rule_c676c9272f7e_23 (e : Evidence) :
    confirmed check_c676c9272f7e_23 e = true ↔ e.sameCase = true ∧ e.common check_c676c9272f7e_23.head = .yes ∧
      (∃ s ∈ check_c676c9272f7e_23.items, matched check_c676c9272f7e_23 e s = true) ∧
      (requiresAll check_c676c9272f7e_23.mode = true → ∀ s ∈ check_c676c9272f7e_23.items, accounted check_c676c9272f7e_23 e s = true) :=
  confirmed_iff check_c676c9272f7e_23 e
set_option maxRecDepth 4096 in
example : tests check_c676c9272f7e_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十一条（节选）　地方金融组织存在重大金融风险隐患或者发生重大金融风险的，市地方金融管理部门可以区别情形，依法采取下列措施：（一）责令暂停部分业务；（二）限制资金运用的规模和方式；（三）暂停批准增设分支机构；（四）督促股东、实际控制人按照有关约定或者承诺履行补充资本和流动性支持等义务；（五）法律、行政法规和国家规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c676c9272f7e_31 : Rule :=
  ⟨"地方金融组织存在重大金融风险隐患或者发生重大金融风险的，市地方金融管理部门可以区别情形，依法采取下列措施：", .candidate, ["责令暂停部分业务", "限制资金运用的规模和方式", "暂停批准增设分支机构", "督促股东、实际控制人按照有关约定或者承诺履行补充资本和流动性支持等义务", "法律、行政法规和国家规定的其他措施"]⟩
theorem rule_c676c9272f7e_31 (e : Evidence) :
    confirmed check_c676c9272f7e_31 e = true ↔ e.sameCase = true ∧ e.common check_c676c9272f7e_31.head = .yes ∧
      (∃ s ∈ check_c676c9272f7e_31.items, matched check_c676c9272f7e_31 e s = true) ∧
      (requiresAll check_c676c9272f7e_31.mode = true → ∀ s ∈ check_c676c9272f7e_31.items, accounted check_c676c9272f7e_31 e s = true) :=
  confirmed_iff check_c676c9272f7e_31 e
set_option maxRecDepth 4096 in
example : tests check_c676c9272f7e_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十六条（节选）　市人民政府及有关部门会同国务院金融管理部门在渝机构采取下列措施，构建具有区域辐射力的金融市场体系：（一）支持符合条件的企业依法发行股票、债券以及其他融资工具开展投融资，支持企业扩大直接融资规模，提高直接融资比重；（二）支持区域性股权市场开展上市孵化培育、股权登记托管以及挂牌交易等业务，建设专精特新专板；（三）支持开展担保、不良资产处置、创业投资和私募股权投资等领域的跨区域合作；（四）支持保险业机构根据国家政策和市场需求开展保险产品与服务创新；（五）建立健全征信体系，推动公共信用信息与金融信息共享整合；（六）国家和本市规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c676c9272f7e_36 : Rule :=
  ⟨"市人民政府及有关部门会同国务院金融管理部门在渝机构采取下列措施，构建具有区域辐射力的金融市场体系：", .candidate, ["支持符合条件的企业依法发行股票、债券以及其他融资工具开展投融资，支持企业扩大直接融资规模，提高直接融资比重", "支持区域性股权市场开展上市孵化培育、股权登记托管以及挂牌交易等业务，建设专精特新专板", "支持开展担保、不良资产处置、创业投资和私募股权投资等领域的跨区域合作", "支持保险业机构根据国家政策和市场需求开展保险产品与服务创新", "建立健全征信体系，推动公共信用信息与金融信息共享整合", "国家和本市规定的其他措施"]⟩
theorem rule_c676c9272f7e_36 (e : Evidence) :
    confirmed check_c676c9272f7e_36 e = true ↔ e.sameCase = true ∧ e.common check_c676c9272f7e_36.head = .yes ∧
      (∃ s ∈ check_c676c9272f7e_36.items, matched check_c676c9272f7e_36 e s = true) ∧
      (requiresAll check_c676c9272f7e_36.mode = true → ∀ s ∈ check_c676c9272f7e_36.items, accounted check_c676c9272f7e_36 e s = true) :=
  confirmed_iff check_c676c9272f7e_36 e
set_option maxRecDepth 4096 in
example : tests check_c676c9272f7e_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十四条（节选）　市城乡规划主管部门负责以下建设项目的规划管理:（一）主城区的建设项目；（二）跨区县（自治县）的建设项目；（三）法律、法规规定由市城乡规划主管部门管理的建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_be7bfb6ca5d0_44 : Rule :=
  ⟨"市城乡规划主管部门负责以下建设项目的规划管理:", .candidate, ["主城区的建设项目", "跨区县（自治县）的建设项目", "法律、法规规定由市城乡规划主管部门管理的建设项目"]⟩
theorem rule_be7bfb6ca5d0_44 (e : Evidence) :
    confirmed check_be7bfb6ca5d0_44 e = true ↔ e.sameCase = true ∧ e.common check_be7bfb6ca5d0_44.head = .yes ∧
      (∃ s ∈ check_be7bfb6ca5d0_44.items, matched check_be7bfb6ca5d0_44 e s = true) ∧
      (requiresAll check_be7bfb6ca5d0_44.mode = true → ∀ s ∈ check_be7bfb6ca5d0_44.items, accounted check_be7bfb6ca5d0_44 e s = true) :=
  confirmed_iff check_be7bfb6ca5d0_44 e
set_option maxRecDepth 4096 in
example : tests check_be7bfb6ca5d0_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第九条（节选）　新设立的房地产开发企业在领取企业法人营业执照后，向市住房城乡建设主管部门提交下列材料申请核定二级资质：（一）房地产开发企业资质申报表；（二）专业管理、技术人员的职称证件及相关证明资料；（三）建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明；（四）法律、法规规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_3f74a22250d8_9 : Rule :=
  ⟨"新设立的房地产开发企业在领取企业法人营业执照后，向市住房城乡建设主管部门提交下列材料申请核定二级资质：", .candidate, ["房地产开发企业资质申报表", "专业管理、技术人员的职称证件及相关证明资料", "建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明", "法律、法规规定的其他材料"]⟩
theorem rule_3f74a22250d8_9 (e : Evidence) :
    confirmed check_3f74a22250d8_9 e = true ↔ e.sameCase = true ∧ e.common check_3f74a22250d8_9.head = .yes ∧
      (∃ s ∈ check_3f74a22250d8_9.items, matched check_3f74a22250d8_9 e s = true) ∧
      (requiresAll check_3f74a22250d8_9.mode = true → ∀ s ∈ check_3f74a22250d8_9.items, accounted check_3f74a22250d8_9 e s = true) :=
  confirmed_iff check_3f74a22250d8_9 e
set_option maxRecDepth 4096 in
example : tests check_3f74a22250d8_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第七条（节选）　失业保险基金由下列各项构成:（一）单位和职工缴纳的失业保险费；（二）失业保险基金的孳息；（三）按规定收取的失业保险费滞纳金；（四）财政补贴；（五）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_e06597f54209_7 : Rule :=
  ⟨"失业保险基金由下列各项构成:", .candidate, ["单位和职工缴纳的失业保险费", "失业保险基金的孳息", "按规定收取的失业保险费滞纳金", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_e06597f54209_7 (e : Evidence) :
    confirmed check_e06597f54209_7 e = true ↔ e.sameCase = true ∧ e.common check_e06597f54209_7.head = .yes ∧
      (∃ s ∈ check_e06597f54209_7.items, matched check_e06597f54209_7 e s = true) ∧
      (requiresAll check_e06597f54209_7.mode = true → ∀ s ∈ check_e06597f54209_7.items, accounted check_e06597f54209_7 e s = true) :=
  confirmed_iff check_e06597f54209_7 e
set_option maxRecDepth 4096 in
example : tests check_e06597f54209_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十四条（节选）　失业保险基金用于失业人员的下列支出:（一）失业保险金；（二）领取失业保险金期间的门诊、住院医疗补助金；（三）领取失业保险金期间死亡人员的丧葬补助金及其供养的配偶、直系亲属的抚恤金；（四）农民合同工终止或解除劳动关系后的一次性生活补助金；（五）领取失业保险金期间接受职业培训、职业介绍的补贴；（六）国务院规定或者批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_e06597f54209_14 : Rule :=
  ⟨"失业保险基金用于失业人员的下列支出:", .candidate, ["失业保险金", "领取失业保险金期间的门诊、住院医疗补助金", "领取失业保险金期间死亡人员的丧葬补助金及其供养的配偶、直系亲属的抚恤金", "农民合同工终止或解除劳动关系后的一次性生活补助金", "领取失业保险金期间接受职业培训、职业介绍的补贴", "国务院规定或者批准的与失业保险有关的其他费用"]⟩
theorem rule_e06597f54209_14 (e : Evidence) :
    confirmed check_e06597f54209_14 e = true ↔ e.sameCase = true ∧ e.common check_e06597f54209_14.head = .yes ∧
      (∃ s ∈ check_e06597f54209_14.items, matched check_e06597f54209_14 e s = true) ∧
      (requiresAll check_e06597f54209_14.mode = true → ∀ s ∈ check_e06597f54209_14.items, accounted check_e06597f54209_14 e s = true) :=
  confirmed_iff check_e06597f54209_14 e
set_option maxRecDepth 4096 in
example : tests check_e06597f54209_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十八条（节选）　具备下列条件的失业人员，可以领取失业保险金:（一）按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满一年以上的；（二）在法定劳动年龄内非因本人意愿中断就业的；（三）已按规定办理失业和求职登记的。
连续编号分项核对·列举事项的分项归属
-/
def check_e06597f54209_18 : Rule :=
  ⟨"具备下列条件的失业人员，可以领取失业保险金:", .candidate, ["按照规定参加失业保险，所在单位和本人已按照规定履行缴费义务满一年以上的", "在法定劳动年龄内非因本人意愿中断就业的", "已按规定办理失业和求职登记的"]⟩
theorem rule_e06597f54209_18 (e : Evidence) :
    confirmed check_e06597f54209_18 e = true ↔ e.sameCase = true ∧ e.common check_e06597f54209_18.head = .yes ∧
      (∃ s ∈ check_e06597f54209_18.items, matched check_e06597f54209_18 e s = true) ∧
      (requiresAll check_e06597f54209_18.mode = true → ∀ s ∈ check_e06597f54209_18.items, accounted check_e06597f54209_18 e s = true) :=
  confirmed_iff check_e06597f54209_18 e
set_option maxRecDepth 4096 in
example : tests check_e06597f54209_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十条（节选）　失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇:（一）重新就业的；（二）应征服兵役的；（三）移居境外的；（四）达到法定退休年龄或享受基本养老保险待遇的；（五）被判刑收监执行或被劳动教养正在执行的；（六）无正当理由，六十日内不到户口所在地失业保险经办机构报告再就业情况的；（七）无正当理由，拒不接受当地人民政府指定的部门或者机构介绍的工作的；（八）有法律、行政法规规定的其他情形的。
连续编号分项核对·择一事由的触发
-/
def check_e06597f54209_20 : Rule :=
  ⟨"失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇:", .reason, ["重新就业的", "应征服兵役的", "移居境外的", "达到法定退休年龄或享受基本养老保险待遇的", "被判刑收监执行或被劳动教养正在执行的", "无正当理由，六十日内不到户口所在地失业保险经办机构报告再就业情况的", "无正当理由，拒不接受当地人民政府指定的部门或者机构介绍的工作的", "有法律、行政法规规定的其他情形的"]⟩
theorem rule_e06597f54209_20 (e : Evidence) :
    confirmed check_e06597f54209_20 e = true ↔ e.sameCase = true ∧ e.common check_e06597f54209_20.head = .yes ∧
      (∃ s ∈ check_e06597f54209_20.items, matched check_e06597f54209_20 e s = true) ∧
      (requiresAll check_e06597f54209_20.mode = true → ∀ s ∈ check_e06597f54209_20.items, accounted check_e06597f54209_20 e s = true) :=
  confirmed_iff check_e06597f54209_20 e
set_option maxRecDepth 4096 in
example : tests check_e06597f54209_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十七条（节选）　生产经营单位的从业人员享有下列权利：（一）依法与生产经营单位签订劳动合同，并在合同中载明保障劳动安全、防止职业危害的事项；（二）了解作业场所、工作岗位存在的危险因素、防范措施和事故应急措施；（三）对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告；（四）拒绝违章指挥或者强令冒险作业；（五）发现直接危及人身安全紧急情况时，停止作业或者采取可能的应急措施后撤离作业现场；（六）因生产安全事故受到损害的，除依法享有工伤保险外，依法提出赔偿要求；（七）无偿使用工作所需的符合国家标准或者行业标准的劳动防护用品；（八）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_a76a38920ba6_37 : Rule :=
  ⟨"生产经营单位的从业人员享有下列权利：", .candidate, ["依法与生产经营单位签订劳动合同，并在合同中载明保障劳动安全、防止职业危害的事项", "了解作业场所、工作岗位存在的危险因素、防范措施和事故应急措施", "对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告", "拒绝违章指挥或者强令冒险作业", "发现直接危及人身安全紧急情况时，停止作业或者采取可能的应急措施后撤离作业现场", "因生产安全事故受到损害的，除依法享有工伤保险外，依法提出赔偿要求", "无偿使用工作所需的符合国家标准或者行业标准的劳动防护用品", "法律、法规规定的其他权利"]⟩
theorem rule_a76a38920ba6_37 (e : Evidence) :
    confirmed check_a76a38920ba6_37 e = true ↔ e.sameCase = true ∧ e.common check_a76a38920ba6_37.head = .yes ∧
      (∃ s ∈ check_a76a38920ba6_37.items, matched check_a76a38920ba6_37 e s = true) ∧
      (requiresAll check_a76a38920ba6_37.mode = true → ∀ s ∈ check_a76a38920ba6_37.items, accounted check_a76a38920ba6_37 e s = true) :=
  confirmed_iff check_a76a38920ba6_37 e
set_option maxRecDepth 4096 in
example : tests check_a76a38920ba6_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十五条（节选）　公共图书馆应当倡导、推广全民阅读，可以采取下列方式开展：（一）提供便捷高效的借阅服务，逐步实现本市所有公共图书馆、阅读设施之间图书的通借通还，数字资源与本市其他阅读设备终端的互联互通、共享共用；（二）推荐优秀读物，开展阅读指导、读书交流、演讲诵读、图书互换共享等活动；（三）加强与学校合作，支持和帮助学生开展阅读活动。
连续编号分项核对·列举事项的分项归属
-/
def check_e5e70d0fa486_35 : Rule :=
  ⟨"公共图书馆应当倡导、推广全民阅读，可以采取下列方式开展：", .candidate, ["提供便捷高效的借阅服务，逐步实现本市所有公共图书馆、阅读设施之间图书的通借通还，数字资源与本市其他阅读设备终端的互联互通、共享共用", "推荐优秀读物，开展阅读指导、读书交流、演讲诵读、图书互换共享等活动", "加强与学校合作，支持和帮助学生开展阅读活动"]⟩
theorem rule_e5e70d0fa486_35 (e : Evidence) :
    confirmed check_e5e70d0fa486_35 e = true ↔ e.sameCase = true ∧ e.common check_e5e70d0fa486_35.head = .yes ∧
      (∃ s ∈ check_e5e70d0fa486_35.items, matched check_e5e70d0fa486_35 e s = true) ∧
      (requiresAll check_e5e70d0fa486_35.mode = true → ∀ s ∈ check_e5e70d0fa486_35.items, accounted check_e5e70d0fa486_35 e s = true) :=
  confirmed_iff check_e5e70d0fa486_35 e
set_option maxRecDepth 4096 in
example : tests check_e5e70d0fa486_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十四条（节选）　各级人民政府应从下列资金中确定适当的比例，筹集建立农业技术推广专项资金：（一）国家和地方的财政拨款；（二）国家和地方农业发展基金；（三）国家扶持的区域性开发和基地建设资金、农业综合开发资金；（四）粮食、棉花、油料、经济作物及牲畜等农产品的技术改进费、新品种开发基金；（五）农业技术推广机构的自营收益；（六）集体经济组织的积累、以工补农和以工建农资金；（七）国内外有关组织与个人提供的贷款和捐赠资金；（八）市、区县（自治县）人民政府决定的其它资金。
连续编号分项核对·列举事项的分项归属
-/
def check_103868b70616_24 : Rule :=
  ⟨"各级人民政府应从下列资金中确定适当的比例，筹集建立农业技术推广专项资金：", .candidate, ["国家和地方的财政拨款", "国家和地方农业发展基金", "国家扶持的区域性开发和基地建设资金、农业综合开发资金", "粮食、棉花、油料、经济作物及牲畜等农产品的技术改进费、新品种开发基金", "农业技术推广机构的自营收益", "集体经济组织的积累、以工补农和以工建农资金", "国内外有关组织与个人提供的贷款和捐赠资金", "市、区县（自治县）人民政府决定的其它资金"]⟩
theorem rule_103868b70616_24 (e : Evidence) :
    confirmed check_103868b70616_24 e = true ↔ e.sameCase = true ∧ e.common check_103868b70616_24.head = .yes ∧
      (∃ s ∈ check_103868b70616_24.items, matched check_103868b70616_24 e s = true) ∧
      (requiresAll check_103868b70616_24.mode = true → ∀ s ∈ check_103868b70616_24.items, accounted check_103868b70616_24 e s = true) :=
  confirmed_iff check_103868b70616_24 e
set_option maxRecDepth 4096 in
example : tests check_103868b70616_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十七条（节选）　公安机关可以采取下列措施，协助人民法院执行人身安全保护令：（一）督促被申请人遵守人身安全保护令；（二）被申请人违反人身安全保护令的，接警后及时出警制止违法行为，救助、保护受害人，并搜集、固定证据；（三）发现被申请人违反人身安全保护令的，将情况通报人民法院；（四）其他协助执行措施。
连续编号分项核对·列举事项的分项归属
-/
def check_dc0456dfb0b0_37 : Rule :=
  ⟨"公安机关可以采取下列措施，协助人民法院执行人身安全保护令：", .candidate, ["督促被申请人遵守人身安全保护令", "被申请人违反人身安全保护令的，接警后及时出警制止违法行为，救助、保护受害人，并搜集、固定证据", "发现被申请人违反人身安全保护令的，将情况通报人民法院", "其他协助执行措施"]⟩
theorem rule_dc0456dfb0b0_37 (e : Evidence) :
    confirmed check_dc0456dfb0b0_37 e = true ↔ e.sameCase = true ∧ e.common check_dc0456dfb0b0_37.head = .yes ∧
      (∃ s ∈ check_dc0456dfb0b0_37.items, matched check_dc0456dfb0b0_37 e s = true) ∧
      (requiresAll check_dc0456dfb0b0_37.mode = true → ∀ s ∈ check_dc0456dfb0b0_37.items, accounted check_dc0456dfb0b0_37 e s = true) :=
  confirmed_iff check_dc0456dfb0b0_37 e
set_option maxRecDepth 4096 in
example : tests check_dc0456dfb0b0_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十八条（节选）　村（居）民委员会、妇女联合会、学校以及其他有协助执行义务的组织可以采取下列措施，协助人民法院执行人身安全保护令：（一）在人身安全保护令有效期内进行定期查访，并将查访情况向人民法院反馈；（二）发现被申请人违反人身安全保护令的，对其进行批评教育，帮助受害人及时与人民法院、公安机关联系；（三）对被申请人进行法治教育，必要时对被申请人、受害人进行心理辅导；（四）其他协助执行措施。
连续编号分项核对·列举事项的分项归属
-/
def check_dc0456dfb0b0_38 : Rule :=
  ⟨"村（居）民委员会、妇女联合会、学校以及其他有协助执行义务的组织可以采取下列措施，协助人民法院执行人身安全保护令：", .candidate, ["在人身安全保护令有效期内进行定期查访，并将查访情况向人民法院反馈", "发现被申请人违反人身安全保护令的，对其进行批评教育，帮助受害人及时与人民法院、公安机关联系", "对被申请人进行法治教育，必要时对被申请人、受害人进行心理辅导", "其他协助执行措施"]⟩
theorem rule_dc0456dfb0b0_38 (e : Evidence) :
    confirmed check_dc0456dfb0b0_38 e = true ↔ e.sameCase = true ∧ e.common check_dc0456dfb0b0_38.head = .yes ∧
      (∃ s ∈ check_dc0456dfb0b0_38.items, matched check_dc0456dfb0b0_38 e s = true) ∧
      (requiresAll check_dc0456dfb0b0_38.mode = true → ∀ s ∈ check_dc0456dfb0b0_38.items, accounted check_dc0456dfb0b0_38 e s = true) :=
  confirmed_iff check_dc0456dfb0b0_38 e
set_option maxRecDepth 4096 in
example : tests check_dc0456dfb0b0_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十一条（节选）　人大常委会监督工作计划的监督议题，根据有关法律、法规的规定和下列途径反映的问题确定：（一）本级人大常委会在执法检查中发现的突出问题；（二）本级人大代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题；（三）本级人大常委会组成人员提出的比较集中的问题；（四）本级人大专门委员会、常委会工作机构在调研中发现的突出问题；（五）公民、法人和其他组织来信来访集中反映的问题；（六）公民、法人和其他组织向人大常委会反映人民政府、监察委员会、人民法院和人民检察院等制定的文件存在的突出问题；（七）向社会公开征集到的突出问题；（八）社会普遍关注的其他问题；（九）本级人大常委会认为应当纳入的监督议题。
连续编号分项核对·列举事项的分项归属
-/
def check_5da8a2c44507_11 : Rule :=
  ⟨"人大常委会监督工作计划的监督议题，根据有关法律、法规的规定和下列途径反映的问题确定：", .candidate, ["本级人大常委会在执法检查中发现的突出问题", "本级人大代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题", "本级人大常委会组成人员提出的比较集中的问题", "本级人大专门委员会、常委会工作机构在调研中发现的突出问题", "公民、法人和其他组织来信来访集中反映的问题", "公民、法人和其他组织向人大常委会反映人民政府、监察委员会、人民法院和人民检察院等制定的文件存在的突出问题", "向社会公开征集到的突出问题", "社会普遍关注的其他问题", "本级人大常委会认为应当纳入的监督议题"]⟩
theorem rule_5da8a2c44507_11 (e : Evidence) :
    confirmed check_5da8a2c44507_11 e = true ↔ e.sameCase = true ∧ e.common check_5da8a2c44507_11.head = .yes ∧
      (∃ s ∈ check_5da8a2c44507_11.items, matched check_5da8a2c44507_11 e s = true) ∧
      (requiresAll check_5da8a2c44507_11.mode = true → ∀ s ∈ check_5da8a2c44507_11.items, accounted check_5da8a2c44507_11 e s = true) :=
  confirmed_iff check_5da8a2c44507_11 e
set_option maxRecDepth 4096 in
example : tests check_5da8a2c44507_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十四条（节选）　本办法所称财政经济工作监督，是指人大常委会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_5da8a2c44507_24 : Rule :=
  ⟨"本办法所称财政经济工作监督，是指人大常委会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_5da8a2c44507_24 (e : Evidence) :
    confirmed check_5da8a2c44507_24 e = true ↔ e.sameCase = true ∧ e.common check_5da8a2c44507_24.head = .yes ∧
      (∃ s ∈ check_5da8a2c44507_24.items, matched check_5da8a2c44507_24 e s = true) ∧
      (requiresAll check_5da8a2c44507_24.mode = true → ∀ s ∈ check_5da8a2c44507_24.items, accounted check_5da8a2c44507_24 e s = true) :=
  confirmed_iff check_5da8a2c44507_24 e
set_option maxRecDepth 4096 in
example : tests check_5da8a2c44507_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第六条（节选）　人民法院在民事、行政诉讼中行使职权时有下列情形之一并造成损害的，受害人有取得国家赔偿的权利：（一）违法采取拘留、罚款等强制措施的；（二）当事人申请财产保全符合法律规定，应当依法采取保全措施而未采取保全措施，或者明显超过申请人申请保全数额保全被申请人可分割的财产的；（三）违法采取或者解除保全措施，或者保全案外人财产的；（四）违法查封、扣押财物，或者对查封、扣押财物不履行监管职责，导致损毁、灭失等后果的；（五）依法应当采取评估、拍卖措施而未采取，将财物强行变卖或者以物抵债的；（六）违反法律规定先予执行的；（七）执行尚未发生法律效力的判决、裁定、民事制裁决定等法律文书的；（八）对已经发现的被执行人财产未在合理期限内采取执行措施，导致被执行的财产流失的；（九）明显超过申请数额和范围执行，或者违法执行案外人财产且无法执行回转的；（十）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_c9128369c006_6 : Rule :=
  ⟨"人民法院在民事、行政诉讼中行使职权时有下列情形之一并造成损害的，受害人有取得国家赔偿的权利：", .reason, ["违法采取拘留、罚款等强制措施的", "当事人申请财产保全符合法律规定，应当依法采取保全措施而未采取保全措施，或者明显超过申请人申请保全数额保全被申请人可分割的财产的", "违法采取或者解除保全措施，或者保全案外人财产的", "违法查封、扣押财物，或者对查封、扣押财物不履行监管职责，导致损毁、灭失等后果的", "依法应当采取评估、拍卖措施而未采取，将财物强行变卖或者以物抵债的", "违反法律规定先予执行的", "执行尚未发生法律效力的判决、裁定、民事制裁决定等法律文书的", "对已经发现的被执行人财产未在合理期限内采取执行措施，导致被执行的财产流失的", "明显超过申请数额和范围执行，或者违法执行案外人财产且无法执行回转的", "法律、法规规定的其他情形"]⟩
theorem rule_c9128369c006_6 (e : Evidence) :
    confirmed check_c9128369c006_6 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_6.head = .yes ∧
      (∃ s ∈ check_c9128369c006_6.items, matched check_c9128369c006_6 e s = true) ∧
      (requiresAll check_c9128369c006_6.mode = true → ∀ s ∈ check_c9128369c006_6.items, accounted check_c9128369c006_6 e s = true) :=
  confirmed_iff check_c9128369c006_6 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第九条（节选）　赔偿请求人提起国家赔偿符合下列条件的，赔偿义务机关应当受理：（一）赔偿请求人具有国家赔偿法规定的主体资格；（二）有明确的赔偿义务机关；（三）属于国家赔偿法和本办法规定的赔偿范围；（四）有具体的赔偿请求、事实和理由；（五）在法定期限内提出。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_9 : Rule :=
  ⟨"赔偿请求人提起国家赔偿符合下列条件的，赔偿义务机关应当受理：", .candidate, ["赔偿请求人具有国家赔偿法规定的主体资格", "有明确的赔偿义务机关", "属于国家赔偿法和本办法规定的赔偿范围", "有具体的赔偿请求、事实和理由", "在法定期限内提出"]⟩
theorem rule_c9128369c006_9 (e : Evidence) :
    confirmed check_c9128369c006_9 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_9.head = .yes ∧
      (∃ s ∈ check_c9128369c006_9.items, matched check_c9128369c006_9 e s = true) ∧
      (requiresAll check_c9128369c006_9.mode = true → ∀ s ∈ check_c9128369c006_9.items, accounted check_c9128369c006_9 e s = true) :=
  confirmed_iff check_c9128369c006_9 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十八条（节选）　赔偿义务机关办理赔偿案件，应当根据具体情况作出以下决定：（一）行政行为违法造成损害后果或者实施行政行为过程中事实行为造成损害后果的，依法作出赔偿的决定；（二）行政行为不违法，或者行政行为违法未造成损害后果的，依法作出不予赔偿的决定；（三）行政不作为的理由不成立，或者未造成损害后果的，依法作出驳回赔偿请求的决定。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_18 : Rule :=
  ⟨"赔偿义务机关办理赔偿案件，应当根据具体情况作出以下决定：", .candidate, ["行政行为违法造成损害后果或者实施行政行为过程中事实行为造成损害后果的，依法作出赔偿的决定", "行政行为不违法，或者行政行为违法未造成损害后果的，依法作出不予赔偿的决定", "行政不作为的理由不成立，或者未造成损害后果的，依法作出驳回赔偿请求的决定"]⟩
theorem rule_c9128369c006_18 (e : Evidence) :
    confirmed check_c9128369c006_18 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_18.head = .yes ∧
      (∃ s ∈ check_c9128369c006_18.items, matched check_c9128369c006_18 e s = true) ∧
      (requiresAll check_c9128369c006_18.mode = true → ∀ s ∈ check_c9128369c006_18.items, accounted check_c9128369c006_18 e s = true) :=
  confirmed_iff check_c9128369c006_18 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十九条（节选）　复议机关经复议，应当根据具体情况作出以下复议决定：（一）赔偿决定认定事实清楚，适用法律正确，赔偿标准得当的，决定予以维持；（二）赔偿决定认定事实不清，或者适用法律错误的，撤销赔偿决定，重新决定；（三）赔偿义务机关逾期未作出赔偿决定的，责令其限期作出赔偿决定，或者直接作出赔偿决定。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_29 : Rule :=
  ⟨"复议机关经复议，应当根据具体情况作出以下复议决定：", .candidate, ["赔偿决定认定事实清楚，适用法律正确，赔偿标准得当的，决定予以维持", "赔偿决定认定事实不清，或者适用法律错误的，撤销赔偿决定，重新决定", "赔偿义务机关逾期未作出赔偿决定的，责令其限期作出赔偿决定，或者直接作出赔偿决定"]⟩
theorem rule_c9128369c006_29 (e : Evidence) :
    confirmed check_c9128369c006_29 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_29.head = .yes ∧
      (∃ s ∈ check_c9128369c006_29.items, matched check_c9128369c006_29 e s = true) ∧
      (requiresAll check_c9128369c006_29.mode = true → ∀ s ∈ check_c9128369c006_29.items, accounted check_c9128369c006_29 e s = true) :=
  confirmed_iff check_c9128369c006_29 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十六条（节选）　人民法院经审理，应当根据具体情况作出以下裁判：（一）赔偿义务机关的不予受理决定或者驳回申请决定正确的，判决予以维持；（二）赔偿义务机关的不予受理决定或者驳回赔偿申请决定错误的，撤销决定，责令其依法受理或者继续办理，或者依法作出是否赔偿的判决；（三）赔偿义务机关作出的赔偿决定正确的，判决予以维持或者驳回诉讼请求；（四）赔偿义务机关作出的赔偿决定错误，或者赔偿方式、项目或者标准不当的，撤销赔偿决定，依法作出判决；（五）赔偿义务机关逾期未作出赔偿决定的，依法作出是否赔偿的判决。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_36 : Rule :=
  ⟨"人民法院经审理，应当根据具体情况作出以下裁判：", .candidate, ["赔偿义务机关的不予受理决定或者驳回申请决定正确的，判决予以维持", "赔偿义务机关的不予受理决定或者驳回赔偿申请决定错误的，撤销决定，责令其依法受理或者继续办理，或者依法作出是否赔偿的判决", "赔偿义务机关作出的赔偿决定正确的，判决予以维持或者驳回诉讼请求", "赔偿义务机关作出的赔偿决定错误，或者赔偿方式、项目或者标准不当的，撤销赔偿决定，依法作出判决", "赔偿义务机关逾期未作出赔偿决定的，依法作出是否赔偿的判决"]⟩
theorem rule_c9128369c006_36 (e : Evidence) :
    confirmed check_c9128369c006_36 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_36.head = .yes ∧
      (∃ s ∈ check_c9128369c006_36.items, matched check_c9128369c006_36 e s = true) ∧
      (requiresAll check_c9128369c006_36.mode = true → ∀ s ∈ check_c9128369c006_36.items, accounted check_c9128369c006_36 e s = true) :=
  confirmed_iff check_c9128369c006_36 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十七条（节选）　赔偿请求人向赔偿委员会申请作出赔偿决定，应当递交赔偿申请书，同时提供以下法律文书和证明材料：（一）赔偿义务机关作出的决定书、复议机关作出的复议决定书；（二）赔偿义务机关或者复议机关逾期未作出决定的，应当提供赔偿义务机关或者复议机关对赔偿申请的收讫证明材料；（三）赔偿申请所涉及的相关法律文书；（四）赔偿义务机关职权行为侵犯赔偿请求人合法权益造成损害的证明材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_c9128369c006_37 : Rule :=
  ⟨"赔偿请求人向赔偿委员会申请作出赔偿决定，应当递交赔偿申请书，同时提供以下法律文书和证明材料：", .duty, ["赔偿义务机关作出的决定书、复议机关作出的复议决定书", "赔偿义务机关或者复议机关逾期未作出决定的，应当提供赔偿义务机关或者复议机关对赔偿申请的收讫证明材料", "赔偿申请所涉及的相关法律文书", "赔偿义务机关职权行为侵犯赔偿请求人合法权益造成损害的证明材料"]⟩
theorem rule_c9128369c006_37 (e : Evidence) :
    confirmed check_c9128369c006_37 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_37.head = .yes ∧
      (∃ s ∈ check_c9128369c006_37.items, matched check_c9128369c006_37 e s = true) ∧
      (requiresAll check_c9128369c006_37.mode = true → ∀ s ∈ check_c9128369c006_37.items, accounted check_c9128369c006_37 e s = true) :=
  confirmed_iff check_c9128369c006_37 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十三条（节选）　赔偿委员会经审理，应当根据具体情况作出以下决定：（一）赔偿义务机关或者复议机关的不予受理决定或者驳回赔偿申请决定正确的，决定驳回赔偿申请；（二）赔偿义务机关赔偿决定或者复议机关复议决定正确的，决定予以维持；（三）赔偿义务机关赔偿决定或者复议机关复议决定错误的，决定予以撤销并作出是否赔偿的决定；（四）赔偿义务机关或者复议机关拒收赔偿申请，或者收到赔偿申请逾期不作出决定的，责令其限期作出是否赔偿的决定，或者直接作出是否赔偿的决定。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_43 : Rule :=
  ⟨"赔偿委员会经审理，应当根据具体情况作出以下决定：", .candidate, ["赔偿义务机关或者复议机关的不予受理决定或者驳回赔偿申请决定正确的，决定驳回赔偿申请", "赔偿义务机关赔偿决定或者复议机关复议决定正确的，决定予以维持", "赔偿义务机关赔偿决定或者复议机关复议决定错误的，决定予以撤销并作出是否赔偿的决定", "赔偿义务机关或者复议机关拒收赔偿申请，或者收到赔偿申请逾期不作出决定的，责令其限期作出是否赔偿的决定，或者直接作出是否赔偿的决定"]⟩
theorem rule_c9128369c006_43 (e : Evidence) :
    confirmed check_c9128369c006_43 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_43.head = .yes ∧
      (∃ s ∈ check_c9128369c006_43.items, matched check_c9128369c006_43 e s = true) ∧
      (requiresAll check_c9128369c006_43.mode = true → ∀ s ∈ check_c9128369c006_43.items, accounted check_c9128369c006_43 e s = true) :=
  confirmed_iff check_c9128369c006_43 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十八条（节选）　确定精神损害抚慰金，应当考虑下列因素：（一）侵权行为的具体情节；（二）侵权行为的社会影响；（三）受害人的家庭经济状况、年龄、性别、职业、民族、宗教等与精神利益相关的因素；（四）受害人遭受损害的程度；（五）本市社会经济发展水平。
连续编号分项核对·列举事项的分项归属
-/
def check_c9128369c006_48 : Rule :=
  ⟨"确定精神损害抚慰金，应当考虑下列因素：", .candidate, ["侵权行为的具体情节", "侵权行为的社会影响", "受害人的家庭经济状况、年龄、性别、职业、民族、宗教等与精神利益相关的因素", "受害人遭受损害的程度", "本市社会经济发展水平"]⟩
theorem rule_c9128369c006_48 (e : Evidence) :
    confirmed check_c9128369c006_48 e = true ↔ e.sameCase = true ∧ e.common check_c9128369c006_48.head = .yes ∧
      (∃ s ∈ check_c9128369c006_48.items, matched check_c9128369c006_48 e s = true) ∧
      (requiresAll check_c9128369c006_48.mode = true → ∀ s ∈ check_c9128369c006_48.items, accounted check_c9128369c006_48 e s = true) :=
  confirmed_iff check_c9128369c006_48 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十六条（节选）　村民委员会的主要职责：（一）召集村民会议和村民代表会议，并报告工作；（二）执行村民会议和村民代表会议的决定；（三）组织编制、实施本村经济和社会发展规划以及年度计划；（四）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；（五）依法管理本村属于村农民集体所有的土地、河滩、水面、林木、水利设施和其他财产，引导村民合理利用自然资源，保护和改善生态环境；（六）支持集体经济组织依法独立进行经济活动，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益；（七）宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务、爱护公共财产，维护村民的合法权益，促进男女平等，做好计划生育工作；（八）发展文化教育，普及科技知识，提高村民的文化素质，树立社会主义新风尚；（九）办理本村的公共事务和公益事业，组织维护村容村貌和公共卫生，改善居住环境；（十）组织实施村民自治章程、村规民约，依法调解民间纠纷，促进村际、村民、民族团结和家庭和睦，协助人民政府维护本村的社会治安和生产生活秩序；（十一）支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设；（十二）向国家机关反映村民的意见、要求和提出建议；（十三）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_ec5f7c1f0bbc_16 : Rule :=
  ⟨"村民委员会的主要职责：", .role, ["召集村民会议和村民代表会议，并报告工作", "执行村民会议和村民代表会议的决定", "组织编制、实施本村经济和社会发展规划以及年度计划", "支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展", "依法管理本村属于村农民集体所有的土地、河滩、水面、林木、水利设施和其他财产，引导村民合理利用自然资源，保护和改善生态环境", "支持集体经济组织依法独立进行经济活动，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益", "宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务、爱护公共财产，维护村民的合法权益，促进男女平等，做好计划生育工作", "发展文化教育，普及科技知识，提高村民的文化素质，树立社会主义新风尚", "办理本村的公共事务和公益事业，组织维护村容村貌和公共卫生，改善居住环境", "组织实施村民自治章程、村规民约，依法调解民间纠纷，促进村际、村民、民族团结和家庭和睦，协助人民政府维护本村的社会治安和生产生活秩序", "支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设", "向国家机关反映村民的意见、要求和提出建议", "法律、法规规定的其他职责"]⟩
theorem rule_ec5f7c1f0bbc_16 (e : Evidence) :
    confirmed check_ec5f7c1f0bbc_16 e = true ↔ e.sameCase = true ∧ e.common check_ec5f7c1f0bbc_16.head = .yes ∧
      (∃ s ∈ check_ec5f7c1f0bbc_16.items, matched check_ec5f7c1f0bbc_16 e s = true) ∧
      (requiresAll check_ec5f7c1f0bbc_16.mode = true → ∀ s ∈ check_ec5f7c1f0bbc_16.items, accounted check_ec5f7c1f0bbc_16 e s = true) :=
  confirmed_iff check_ec5f7c1f0bbc_16 e
set_option maxRecDepth 4096 in
example : tests check_ec5f7c1f0bbc_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十四条（节选）　涉及村民小组利益的下列事项，经村民小组会议讨论决定方可办理：（一）本村民小组享受误工补贴的人员及补贴标准；（二）本组集体经济所得收益的使用方案；（三）本组公益事业的兴办和筹资筹劳方案及建设承包方案；（四）组集体土地承包经营方案；（五）组集体经济项目的立项、承包方案；（六）征地补偿费的使用、分配方案；（七）以借贷、租赁、抵押或者其他方式处分组集体财产，组集体所有土地的征收征用以及各项补偿费的使用、分配方案；（八）村民小组会议认为应当由村民小组会议讨论决定的涉及村民小组利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_ec5f7c1f0bbc_24 : Rule :=
  ⟨"涉及村民小组利益的下列事项，经村民小组会议讨论决定方可办理：", .candidate, ["本村民小组享受误工补贴的人员及补贴标准", "本组集体经济所得收益的使用方案", "本组公益事业的兴办和筹资筹劳方案及建设承包方案", "组集体土地承包经营方案", "组集体经济项目的立项、承包方案", "征地补偿费的使用、分配方案", "以借贷、租赁、抵押或者其他方式处分组集体财产，组集体所有土地的征收征用以及各项补偿费的使用、分配方案", "村民小组会议认为应当由村民小组会议讨论决定的涉及村民小组利益的其他事项"]⟩
theorem rule_ec5f7c1f0bbc_24 (e : Evidence) :
    confirmed check_ec5f7c1f0bbc_24 e = true ↔ e.sameCase = true ∧ e.common check_ec5f7c1f0bbc_24.head = .yes ∧
      (∃ s ∈ check_ec5f7c1f0bbc_24.items, matched check_ec5f7c1f0bbc_24 e s = true) ∧
      (requiresAll check_ec5f7c1f0bbc_24.mode = true → ∀ s ∈ check_ec5f7c1f0bbc_24.items, accounted check_ec5f7c1f0bbc_24 e s = true) :=
  confirmed_iff check_ec5f7c1f0bbc_24 e
set_option maxRecDepth 4096 in
example : tests check_ec5f7c1f0bbc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第五条（节选）　市和区县（自治县）卫生行政部门主管本辖区的母婴保健工作，其主要职责是：（一）制定并组织实施本行政区域母婴保健工作发展规划和计划；（二）按照国务院卫生行政部门规定的条件和技术标准，对申请开展母婴保健技术服务的医疗保健机构和人员进行审批和考核；（三）对从事母婴保健技术服务的医疗保健机构和人员进行监督管理，核发母婴保健技术服务执业许可证和相应的合格证书；（四）对贯彻母婴保健法和本办法的情况进行监督检查；（五）依照母婴保健法和本办法进行行政处罚。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e957d3c4857e_5 : Rule :=
  ⟨"市和区县（自治县）卫生行政部门主管本辖区的母婴保健工作，其主要职责是：", .role, ["制定并组织实施本行政区域母婴保健工作发展规划和计划", "按照国务院卫生行政部门规定的条件和技术标准，对申请开展母婴保健技术服务的医疗保健机构和人员进行审批和考核", "对从事母婴保健技术服务的医疗保健机构和人员进行监督管理，核发母婴保健技术服务执业许可证和相应的合格证书", "对贯彻母婴保健法和本办法的情况进行监督检查", "依照母婴保健法和本办法进行行政处罚"]⟩
theorem rule_e957d3c4857e_5 (e : Evidence) :
    confirmed check_e957d3c4857e_5 e = true ↔ e.sameCase = true ∧ e.common check_e957d3c4857e_5.head = .yes ∧
      (∃ s ∈ check_e957d3c4857e_5.items, matched check_e957d3c4857e_5 e s = true) ∧
      (requiresAll check_e957d3c4857e_5.mode = true → ∀ s ∈ check_e957d3c4857e_5.items, accounted check_e957d3c4857e_5 e s = true) :=
  confirmed_iff check_e957d3c4857e_5 e
set_option maxRecDepth 4096 in
example : tests check_e957d3c4857e_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十五条（节选）　医疗保健机构应当在卫生行政部门划定的服务区域内，为七周岁以下儿童提供下列保健服务：（一）对新生儿进行家庭访视，建立儿童系统保健手册；（二）提供母乳喂养、合理膳食等科学育儿知识；（三）定期进行体格检查，并对体弱儿进行专案管理；（四）开展新生儿疾病筛查、诊治工作；（五）为儿童进行乙肝、卡介苗等预防接种；（六）开展儿童口腔、眼睛、耳及心理保健服务；（七）防治小儿肺炎、腹泻、贫血、佝偻、缺碘等疾病；（八）市以上卫生行政部门规定的其他服务内容。
连续编号分项核对·逐项要求的履行记录
-/
def check_e957d3c4857e_25 : Rule :=
  ⟨"医疗保健机构应当在卫生行政部门划定的服务区域内，为七周岁以下儿童提供下列保健服务：", .duty, ["对新生儿进行家庭访视，建立儿童系统保健手册", "提供母乳喂养、合理膳食等科学育儿知识", "定期进行体格检查，并对体弱儿进行专案管理", "开展新生儿疾病筛查、诊治工作", "为儿童进行乙肝、卡介苗等预防接种", "开展儿童口腔、眼睛、耳及心理保健服务", "防治小儿肺炎、腹泻、贫血、佝偻、缺碘等疾病", "市以上卫生行政部门规定的其他服务内容"]⟩
theorem rule_e957d3c4857e_25 (e : Evidence) :
    confirmed check_e957d3c4857e_25 e = true ↔ e.sameCase = true ∧ e.common check_e957d3c4857e_25.head = .yes ∧
      (∃ s ∈ check_e957d3c4857e_25.items, matched check_e957d3c4857e_25 e s = true) ∧
      (requiresAll check_e957d3c4857e_25.mode = true → ∀ s ∈ check_e957d3c4857e_25.items, accounted check_e957d3c4857e_25 e s = true) :=
  confirmed_iff check_e957d3c4857e_25 e
set_option maxRecDepth 4096 in
example : tests check_e957d3c4857e_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十一条（节选）　下列区域应当划定为水土流失重点预防区：（一）三峡水库生态屏障区、重要支流水土保持规划区，其他大中型水库水土保持规划区；（二）一、二级饮用水源保护区，水源涵养区，江河源头区；（三）自然保护区、风景名胜区、地质公园、森林公园的规划范围，文物保护单位的保护范围；（四）机场、港口、铁路管理范围和保护范围，二级以上公路的建筑控制区；（五）连片面积较大、植被覆盖良好的二十五度以上陡坡地；（六）其他水土流失潜在危险较大、对区域防洪安全、水资源安全、生态安全或者人类生产生活有重大影响的生态较为脆弱或者敏感的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_8216a44c56b8_11 : Rule :=
  ⟨"下列区域应当划定为水土流失重点预防区：", .candidate, ["三峡水库生态屏障区、重要支流水土保持规划区，其他大中型水库水土保持规划区", "一、二级饮用水源保护区，水源涵养区，江河源头区", "自然保护区、风景名胜区、地质公园、森林公园的规划范围，文物保护单位的保护范围", "机场、港口、铁路管理范围和保护范围，二级以上公路的建筑控制区", "连片面积较大、植被覆盖良好的二十五度以上陡坡地", "其他水土流失潜在危险较大、对区域防洪安全、水资源安全、生态安全或者人类生产生活有重大影响的生态较为脆弱或者敏感的区域"]⟩
theorem rule_8216a44c56b8_11 (e : Evidence) :
    confirmed check_8216a44c56b8_11 e = true ↔ e.sameCase = true ∧ e.common check_8216a44c56b8_11.head = .yes ∧
      (∃ s ∈ check_8216a44c56b8_11.items, matched check_8216a44c56b8_11 e s = true) ∧
      (requiresAll check_8216a44c56b8_11.mode = true → ∀ s ∈ check_8216a44c56b8_11.items, accounted check_8216a44c56b8_11 e s = true) :=
  confirmed_iff check_8216a44c56b8_11 e
set_option maxRecDepth 4096 in
example : tests check_8216a44c56b8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十七条（节选）　在下列区域，禁止可能造成水土流失的生产建设活动：（一）崩塌、滑坡危险区，泥石流易发区；（二）一、二级饮用水源保护区，水源涵养区，江河源头区；（三）法律、法规规定的其他水土流失严重、生态脆弱的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_8216a44c56b8_17 : Rule :=
  ⟨"在下列区域，禁止可能造成水土流失的生产建设活动：", .prohibited, ["崩塌、滑坡危险区，泥石流易发区", "一、二级饮用水源保护区，水源涵养区，江河源头区", "法律、法规规定的其他水土流失严重、生态脆弱的区域"]⟩
theorem rule_8216a44c56b8_17 (e : Evidence) :
    confirmed check_8216a44c56b8_17 e = true ↔ e.sameCase = true ∧ e.common check_8216a44c56b8_17.head = .yes ∧
      (∃ s ∈ check_8216a44c56b8_17.items, matched check_8216a44c56b8_17 e s = true) ∧
      (requiresAll check_8216a44c56b8_17.mode = true → ∀ s ∈ check_8216a44c56b8_17.items, accounted check_8216a44c56b8_17 e s = true) :=
  confirmed_iff check_8216a44c56b8_17 e
set_option maxRecDepth 4096 in
example : tests check_8216a44c56b8_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二十条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）违反本办法第十三条、第十六条规定的；（四）在进行中危害公共安全或者严重破坏社会秩序的。
连续编号分项核对·择一事由的触发
-/
def check_bdcd4dad9c90_20 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "违反本办法第十三条、第十六条规定的", "在进行中危害公共安全或者严重破坏社会秩序的"]⟩
theorem rule_bdcd4dad9c90_20 (e : Evidence) :
    confirmed check_bdcd4dad9c90_20 e = true ↔ e.sameCase = true ∧ e.common check_bdcd4dad9c90_20.head = .yes ∧
      (∃ s ∈ check_bdcd4dad9c90_20.items, matched check_bdcd4dad9c90_20 e s = true) ∧
      (requiresAll check_bdcd4dad9c90_20.mode = true → ∀ s ∈ check_bdcd4dad9c90_20.items, accounted check_bdcd4dad9c90_20 e s = true) :=
  confirmed_iff check_bdcd4dad9c90_20 e
set_option maxRecDepth 4096 in
example : tests check_bdcd4dad9c90_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十六条（节选）　市、区县（自治县）人民政府及其有关部门通过下列方式，加强设计之都城市品牌建设，扩大工业设计的社会认知度和影响力：（一）设立设计之都标识，统一对外宣传形象；（二）推进工业设计创意公园、街区建设；（三）兴办设计体验馆和科普基地；（四）建设设计社区（乡村）服务站；（五）开展工业设计公益讲座、展览、体验等；（六）其他加强设计之都城市品牌建设的方式。
连续编号分项核对·列举事项的分项归属
-/
def check_0603ba94536e_16 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门通过下列方式，加强设计之都城市品牌建设，扩大工业设计的社会认知度和影响力：", .candidate, ["设立设计之都标识，统一对外宣传形象", "推进工业设计创意公园、街区建设", "兴办设计体验馆和科普基地", "建设设计社区（乡村）服务站", "开展工业设计公益讲座、展览、体验等", "其他加强设计之都城市品牌建设的方式"]⟩
theorem rule_0603ba94536e_16 (e : Evidence) :
    confirmed check_0603ba94536e_16 e = true ↔ e.sameCase = true ∧ e.common check_0603ba94536e_16.head = .yes ∧
      (∃ s ∈ check_0603ba94536e_16.items, matched check_0603ba94536e_16 e s = true) ∧
      (requiresAll check_0603ba94536e_16.mode = true → ∀ s ∈ check_0603ba94536e_16.items, accounted check_0603ba94536e_16 e s = true) :=
  confirmed_iff check_0603ba94536e_16 e
set_option maxRecDepth 4096 in
example : tests check_0603ba94536e_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十条（节选）　市、区县（自治县）人民政府应当从节能专项资金和有关专项资金中安排专门经费，用于支持下列建筑节能工作：（一）建筑节能的科学技术研究、标准制定和示范工程；（二）既有建筑节能改造技术的推广应用；（三）可再生能源在建筑中的应用；（四）绿色建筑的推广应用；（五）促进节能型的建筑结构、材料、设备和产品的产业化。
连续编号分项核对·列举事项的分项归属
-/
def check_16d9b2888cc0_30 : Rule :=
  ⟨"市、区县（自治县）人民政府应当从节能专项资金和有关专项资金中安排专门经费，用于支持下列建筑节能工作：", .candidate, ["建筑节能的科学技术研究、标准制定和示范工程", "既有建筑节能改造技术的推广应用", "可再生能源在建筑中的应用", "绿色建筑的推广应用", "促进节能型的建筑结构、材料、设备和产品的产业化"]⟩
theorem rule_16d9b2888cc0_30 (e : Evidence) :
    confirmed check_16d9b2888cc0_30 e = true ↔ e.sameCase = true ∧ e.common check_16d9b2888cc0_30.head = .yes ∧
      (∃ s ∈ check_16d9b2888cc0_30.items, matched check_16d9b2888cc0_30 e s = true) ∧
      (requiresAll check_16d9b2888cc0_30.mode = true → ∀ s ∈ check_16d9b2888cc0_30.items, accounted check_16d9b2888cc0_30 e s = true) :=
  confirmed_iff check_16d9b2888cc0_30 e
set_option maxRecDepth 4096 in
example : tests check_16d9b2888cc0_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第九条（节选）　按照国家有关规定，必须进行招标的工程建设项目包括：（一）大型基础设施、公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的项目。
连续编号分项核对·列举事项的分项归属
-/
def check_52e643524797_9 : Rule :=
  ⟨"按照国家有关规定，必须进行招标的工程建设项目包括：", .candidate, ["大型基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目"]⟩
theorem rule_52e643524797_9 (e : Evidence) :
    confirmed check_52e643524797_9 e = true ↔ e.sameCase = true ∧ e.common check_52e643524797_9.head = .yes ∧
      (∃ s ∈ check_52e643524797_9.items, matched check_52e643524797_9 e s = true) ∧
      (requiresAll check_52e643524797_9.mode = true → ∀ s ∈ check_52e643524797_9.items, accounted check_52e643524797_9 e s = true) :=
  confirmed_iff check_52e643524797_9 e
set_option maxRecDepth 4096 in
example : tests check_52e643524797_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十一条（节选）　有下列情形之一的，按照国家有关规定可以不进行招标：（一）涉及国家安全、国家秘密、抢险救灾；（二）基础设施建设项目使用以工代赈专项资金；（三）需要采用不可替代的专利或者专有技术；（四）采购人依法能够自行建设、生产或者提供；（五）已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供；（六）需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求；（七）国家规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_52e643524797_11 : Rule :=
  ⟨"有下列情形之一的，按照国家有关规定可以不进行招标：", .reason, ["涉及国家安全、国家秘密、抢险救灾", "基础设施建设项目使用以工代赈专项资金", "需要采用不可替代的专利或者专有技术", "采购人依法能够自行建设、生产或者提供", "已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供", "需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求", "国家规定的其他情形"]⟩
theorem rule_52e643524797_11 (e : Evidence) :
    confirmed check_52e643524797_11 e = true ↔ e.sameCase = true ∧ e.common check_52e643524797_11.head = .yes ∧
      (∃ s ∈ check_52e643524797_11.items, matched check_52e643524797_11 e s = true) ∧
      (requiresAll check_52e643524797_11.mode = true → ∀ s ∈ check_52e643524797_11.items, accounted check_52e643524797_11 e s = true) :=
  confirmed_iff check_52e643524797_11 e
set_option maxRecDepth 4096 in
example : tests check_52e643524797_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十六条（节选）　文明用餐，营造浪费可耻、节约光荣的社会风尚方面，遵守下列行为规范：（一）不违法食用野生动物及其制品制作的食品；（二）讲究餐桌礼仪，提倡使用公筷公勺，不强行劝酒；（三）集中供餐的单位建立健全制止餐饮浪费工作机制，优化供餐方式，做到按用餐人数采购、配餐，制止浪费行为；（四）餐饮行业协会加强行业自律，建立健全行业规范，引导餐饮经营者自觉开展反食品浪费活动；（五）餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐、剩余打包；（六）个人用餐自觉践行“光盘行动”；（七）其他文明用餐，防止餐饮浪费的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_5d1e7e210deb_16 : Rule :=
  ⟨"文明用餐，营造浪费可耻、节约光荣的社会风尚方面，遵守下列行为规范：", .candidate, ["不违法食用野生动物及其制品制作的食品", "讲究餐桌礼仪，提倡使用公筷公勺，不强行劝酒", "集中供餐的单位建立健全制止餐饮浪费工作机制，优化供餐方式，做到按用餐人数采购、配餐，制止浪费行为", "餐饮行业协会加强行业自律，建立健全行业规范，引导餐饮经营者自觉开展反食品浪费活动", "餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐、剩余打包", "个人用餐自觉践行“光盘行动”", "其他文明用餐，防止餐饮浪费的行为规范"]⟩
theorem rule_5d1e7e210deb_16 (e : Evidence) :
    confirmed check_5d1e7e210deb_16 e = true ↔ e.sameCase = true ∧ e.common check_5d1e7e210deb_16.head = .yes ∧
      (∃ s ∈ check_5d1e7e210deb_16.items, matched check_5d1e7e210deb_16 e s = true) ∧
      (requiresAll check_5d1e7e210deb_16.mode = true → ∀ s ∈ check_5d1e7e210deb_16.items, accounted check_5d1e7e210deb_16 e s = true) :=
  confirmed_iff check_5d1e7e210deb_16 e
set_option maxRecDepth 4096 in
example : tests check_5d1e7e210deb_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十七条（节选）　文明旅游方面，遵守下列行为规范：（一）爱护英雄烈士以及历史文化人物纪念设施，不破坏、污损；（二）尊重当地文化传统、宗教信仰和风俗习惯；（三）爱护文物古迹、自然景观、公共设施；（四）遵守景区规定，不违规攀爬，不违规采摘、采挖景区植物，不违规向动物投喂食物、伤害动物；（五）维护景区安全，不违规野外用火；（六）其他文明旅游的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_5d1e7e210deb_17 : Rule :=
  ⟨"文明旅游方面，遵守下列行为规范：", .candidate, ["爱护英雄烈士以及历史文化人物纪念设施，不破坏、污损", "尊重当地文化传统、宗教信仰和风俗习惯", "爱护文物古迹、自然景观、公共设施", "遵守景区规定，不违规攀爬，不违规采摘、采挖景区植物，不违规向动物投喂食物、伤害动物", "维护景区安全，不违规野外用火", "其他文明旅游的行为规范"]⟩
theorem rule_5d1e7e210deb_17 (e : Evidence) :
    confirmed check_5d1e7e210deb_17 e = true ↔ e.sameCase = true ∧ e.common check_5d1e7e210deb_17.head = .yes ∧
      (∃ s ∈ check_5d1e7e210deb_17.items, matched check_5d1e7e210deb_17 e s = true) ∧
      (requiresAll check_5d1e7e210deb_17.mode = true → ∀ s ∈ check_5d1e7e210deb_17.items, accounted check_5d1e7e210deb_17 e s = true) :=
  confirmed_iff check_5d1e7e210deb_17 e
set_option maxRecDepth 4096 in
example : tests check_5d1e7e210deb_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十四条（节选）　档案主管部门应当对档案馆以及机关、团体、企业事业单位和其他组织执行档案法律法规的情况进行监督检查，可以围绕下列档案进行重点监督检查：（一）具有永久保存价值的档案；（二）重大活动和突发事件档案；（三）珍贵红色档案；（四）发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案；（五）其他需要进行重点监督检查的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_c2fc4ef72123_44 : Rule :=
  ⟨"档案主管部门应当对档案馆以及机关、团体、企业事业单位和其他组织执行档案法律法规的情况进行监督检查，可以围绕下列档案进行重点监督检查：", .candidate, ["具有永久保存价值的档案", "重大活动和突发事件档案", "珍贵红色档案", "发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案", "其他需要进行重点监督检查的档案"]⟩
theorem rule_c2fc4ef72123_44 (e : Evidence) :
    confirmed check_c2fc4ef72123_44 e = true ↔ e.sameCase = true ∧ e.common check_c2fc4ef72123_44.head = .yes ∧
      (∃ s ∈ check_c2fc4ef72123_44.items, matched check_c2fc4ef72123_44 e s = true) ∧
      (requiresAll check_c2fc4ef72123_44.mode = true → ∀ s ∈ check_c2fc4ef72123_44.items, accounted check_c2fc4ef72123_44 e s = true) :=
  confirmed_iff check_c2fc4ef72123_44 e
set_option maxRecDepth 4096 in
example : tests check_c2fc4ef72123_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十七条（节选）　各级人民政府和社会采取下列措施，丰富残疾人的精神文化生活：（一）有计划地新建、扩建和改建适合残疾人活动的文化、体育和娱乐场所；（二）公共媒体应当无偿刊登、播放宣传残疾人事业的公益广告；（三）市、区县（自治县）有条件的公共图书馆应当设立盲文读物、盲人有声读物图书室，并根据盲人的实际需要，增加盲文读物和有声读物种类、数量；（四）建立志愿者根据需要为残疾人提供帮助和服务的制度；（五）体育场（馆）、影剧院、广场等公共活动场所应当为开展残疾人体育训练、体育比赛和文艺演出等活动提供方便并减免相关费用。
连续编号分项核对·列举事项的分项归属
-/
def check_f2bf49c1e2d0_27 : Rule :=
  ⟨"各级人民政府和社会采取下列措施，丰富残疾人的精神文化生活：", .candidate, ["有计划地新建、扩建和改建适合残疾人活动的文化、体育和娱乐场所", "公共媒体应当无偿刊登、播放宣传残疾人事业的公益广告", "市、区县（自治县）有条件的公共图书馆应当设立盲文读物、盲人有声读物图书室，并根据盲人的实际需要，增加盲文读物和有声读物种类、数量", "建立志愿者根据需要为残疾人提供帮助和服务的制度", "体育场（馆）、影剧院、广场等公共活动场所应当为开展残疾人体育训练、体育比赛和文艺演出等活动提供方便并减免相关费用"]⟩
theorem rule_f2bf49c1e2d0_27 (e : Evidence) :
    confirmed check_f2bf49c1e2d0_27 e = true ↔ e.sameCase = true ∧ e.common check_f2bf49c1e2d0_27.head = .yes ∧
      (∃ s ∈ check_f2bf49c1e2d0_27.items, matched check_f2bf49c1e2d0_27 e s = true) ∧
      (requiresAll check_f2bf49c1e2d0_27.mode = true → ∀ s ∈ check_f2bf49c1e2d0_27.items, accounted check_f2bf49c1e2d0_27 e s = true) :=
  confirmed_iff check_f2bf49c1e2d0_27 e
set_option maxRecDepth 4096 in
example : tests check_f2bf49c1e2d0_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十四条（节选）　禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动：（一）修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站；（二）存放金属堆积物；（三）种植高大植物；（四）从事掘土、采砂、采石等改变地形地貌的活动；（五）修建影响机场电磁环境的建（构）筑物或者其他设施；（六）国务院民用航空主管部门规定的其他影响民用机场电磁环境的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_aeaff8dfa986_44 : Rule :=
  ⟨"禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动：", .candidate, ["修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站", "存放金属堆积物", "种植高大植物", "从事掘土、采砂、采石等改变地形地貌的活动", "修建影响机场电磁环境的建（构）筑物或者其他设施", "国务院民用航空主管部门规定的其他影响民用机场电磁环境的行为"]⟩
theorem rule_aeaff8dfa986_44 (e : Evidence) :
    confirmed check_aeaff8dfa986_44 e = true ↔ e.sameCase = true ∧ e.common check_aeaff8dfa986_44.head = .yes ∧
      (∃ s ∈ check_aeaff8dfa986_44.items, matched check_aeaff8dfa986_44 e s = true) ∧
      (requiresAll check_aeaff8dfa986_44.mode = true → ∀ s ∈ check_aeaff8dfa986_44.items, accounted check_aeaff8dfa986_44 e s = true) :=
  confirmed_iff check_aeaff8dfa986_44 e
set_option maxRecDepth 4096 in
example : tests check_aeaff8dfa986_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第九条（节选）　船舶、浮动设施的所有人、经营人应当履行下列职责：（一）建立健全内部安全监督机构，配备安全管理人员；（二）依照规定配备船员。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9ab1719119f5_9 : Rule :=
  ⟨"船舶、浮动设施的所有人、经营人应当履行下列职责：", .role, ["建立健全内部安全监督机构，配备安全管理人员", "依照规定配备船员"]⟩
theorem rule_9ab1719119f5_9 (e : Evidence) :
    confirmed check_9ab1719119f5_9 e = true ↔ e.sameCase = true ∧ e.common check_9ab1719119f5_9.head = .yes ∧
      (∃ s ∈ check_9ab1719119f5_9.items, matched check_9ab1719119f5_9 e s = true) ∧
      (requiresAll check_9ab1719119f5_9.mode = true → ∀ s ∈ check_9ab1719119f5_9.items, accounted check_9ab1719119f5_9 e s = true) :=
  confirmed_iff check_9ab1719119f5_9 e
set_option maxRecDepth 4096 in
example : tests check_9ab1719119f5_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十条（节选）　区县（自治县）人民政府应当按照下列标准划定水文监测环境保护范围，并设立地面标志向社会公布：（一）水文测站监测断面上、下游各五百米，河道两岸历史最高洪水水位以内的区域；（二）观测场所周围五十米的区域；（三）监测设施周围二十米的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_0a720ed8e961_30 : Rule :=
  ⟨"区县（自治县）人民政府应当按照下列标准划定水文监测环境保护范围，并设立地面标志向社会公布：", .candidate, ["水文测站监测断面上、下游各五百米，河道两岸历史最高洪水水位以内的区域", "观测场所周围五十米的区域", "监测设施周围二十米的区域"]⟩
theorem rule_0a720ed8e961_30 (e : Evidence) :
    confirmed check_0a720ed8e961_30 e = true ↔ e.sameCase = true ∧ e.common check_0a720ed8e961_30.head = .yes ∧
      (∃ s ∈ check_0a720ed8e961_30.items, matched check_0a720ed8e961_30 e s = true) ∧
      (requiresAll check_0a720ed8e961_30.mode = true → ∀ s ∈ check_0a720ed8e961_30.items, accounted check_0a720ed8e961_30 e s = true) :=
  confirmed_iff check_0a720ed8e961_30 e
set_option maxRecDepth 4096 in
example : tests check_0a720ed8e961_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十七条（节选）　市规划自然资源主管部门负责组织实施下列基础测绘工作：（一）建设和维护全市测绘基准体系，包含平面控制网、高程控制网、卫星导航定位基准服务系统及其设施；（二）全市基础航空摄影；（三）获取和处理全市航空航天遥感数据资源；（四）测制和更新全市1∶2000、1∶5000、1∶10000基本比例尺地图、影像图和数字化产品；（五）本市应急测绘、地图及地理信息公共服务和重点水域水下地形测绘；（六）建立、维护和更新市级实景三维数据库、测绘地理信息数据库及地理信息公共服务平台等地理空间信息基础设施；（七）国家和本市确定的应当由市规划自然资源主管部门负责的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_df27ece25c7e_17 : Rule :=
  ⟨"市规划自然资源主管部门负责组织实施下列基础测绘工作：", .candidate, ["建设和维护全市测绘基准体系，包含平面控制网、高程控制网、卫星导航定位基准服务系统及其设施", "全市基础航空摄影", "获取和处理全市航空航天遥感数据资源", "测制和更新全市1∶2000、1∶5000、1∶10000基本比例尺地图、影像图和数字化产品", "本市应急测绘、地图及地理信息公共服务和重点水域水下地形测绘", "建立、维护和更新市级实景三维数据库、测绘地理信息数据库及地理信息公共服务平台等地理空间信息基础设施", "国家和本市确定的应当由市规划自然资源主管部门负责的其他基础测绘工作"]⟩
theorem rule_df27ece25c7e_17 (e : Evidence) :
    confirmed check_df27ece25c7e_17 e = true ↔ e.sameCase = true ∧ e.common check_df27ece25c7e_17.head = .yes ∧
      (∃ s ∈ check_df27ece25c7e_17.items, matched check_df27ece25c7e_17 e s = true) ∧
      (requiresAll check_df27ece25c7e_17.mode = true → ∀ s ∈ check_df27ece25c7e_17.items, accounted check_df27ece25c7e_17 e s = true) :=
  confirmed_iff check_df27ece25c7e_17 e
set_option maxRecDepth 4096 in
example : tests check_df27ece25c7e_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十八条（节选）　区县（自治县）规划自然资源主管部门负责组织实施下列基础测绘工作：（一）建立和维护本行政区域平面控制网、高程控制网；（二）根据需要获取和处理航空航天遥感数据资源；（三）测制和更新本行政区域1∶500、1∶1000基本比例尺地图、影像图和数字化产品，根据需要测制和更新本行政区域1∶2000基本比例尺地图、影像图和数字化产品；（四）本行政区域应急测绘、地图及地理信息公共服务；（五）建立、维护和更新本行政区域实景三维数据库、测绘地理信息数据库及地理信息公共服务平台等地理空间信息基础设施，并与市级平台对接融合；（六）国家、市和区县（自治县）确定的应当由区县（自治县）规划自然资源主管部门负责的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_df27ece25c7e_18 : Rule :=
  ⟨"区县（自治县）规划自然资源主管部门负责组织实施下列基础测绘工作：", .candidate, ["建立和维护本行政区域平面控制网、高程控制网", "根据需要获取和处理航空航天遥感数据资源", "测制和更新本行政区域1∶500、1∶1000基本比例尺地图、影像图和数字化产品，根据需要测制和更新本行政区域1∶2000基本比例尺地图、影像图和数字化产品", "本行政区域应急测绘、地图及地理信息公共服务", "建立、维护和更新本行政区域实景三维数据库、测绘地理信息数据库及地理信息公共服务平台等地理空间信息基础设施，并与市级平台对接融合", "国家、市和区县（自治县）确定的应当由区县（自治县）规划自然资源主管部门负责的其他基础测绘工作"]⟩
theorem rule_df27ece25c7e_18 (e : Evidence) :
    confirmed check_df27ece25c7e_18 e = true ↔ e.sameCase = true ∧ e.common check_df27ece25c7e_18.head = .yes ∧
      (∃ s ∈ check_df27ece25c7e_18.items, matched check_df27ece25c7e_18 e s = true) ∧
      (requiresAll check_df27ece25c7e_18.mode = true → ∀ s ∈ check_df27ece25c7e_18.items, accounted check_df27ece25c7e_18 e s = true) :=
  confirmed_iff check_df27ece25c7e_18 e
set_option maxRecDepth 4096 in
example : tests check_df27ece25c7e_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十五条（节选）　烟草专卖行政主管部门在依法查处违反烟草专卖法律、法规案件时，可以行使以下职权：（一）对涉嫌违反烟草专卖法律、法规的当事人、证人以及有关单位和个人依法进行调查、询问，并要求其在笔录上签名或盖章；（二）查阅、抄录或复制与违法案件有关的文件、资料，并可以通过其他合法手段获取有关证据材料；（三）在依法设立的铁路、公路、水上等检查站或经市人民政府批准设立的临时检查站，对涉嫌违法运输烟草专卖品的行为进行检查；（四）查处辖区内的违法案件，对涉案烟草专卖品的生产、储存、经营场所和运输工具进行检查，必要时可以对涉案的烟草专卖品或其他财物予以先行登记保存。
连续编号分项核对·列举事项的分项归属
-/
def check_a833291cc530_25 : Rule :=
  ⟨"烟草专卖行政主管部门在依法查处违反烟草专卖法律、法规案件时，可以行使以下职权：", .candidate, ["对涉嫌违反烟草专卖法律、法规的当事人、证人以及有关单位和个人依法进行调查、询问，并要求其在笔录上签名或盖章", "查阅、抄录或复制与违法案件有关的文件、资料，并可以通过其他合法手段获取有关证据材料", "在依法设立的铁路、公路、水上等检查站或经市人民政府批准设立的临时检查站，对涉嫌违法运输烟草专卖品的行为进行检查", "查处辖区内的违法案件，对涉案烟草专卖品的生产、储存、经营场所和运输工具进行检查，必要时可以对涉案的烟草专卖品或其他财物予以先行登记保存"]⟩
theorem rule_a833291cc530_25 (e : Evidence) :
    confirmed check_a833291cc530_25 e = true ↔ e.sameCase = true ∧ e.common check_a833291cc530_25.head = .yes ∧
      (∃ s ∈ check_a833291cc530_25.items, matched check_a833291cc530_25 e s = true) ∧
      (requiresAll check_a833291cc530_25.mode = true → ∀ s ∈ check_a833291cc530_25.items, accounted check_a833291cc530_25 e s = true) :=
  confirmed_iff check_a833291cc530_25 e
set_option maxRecDepth 4096 in
example : tests check_a833291cc530_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十条（节选）　下列委员部门主要职责：（一）卫生部门负责公共卫生、疾病控制的管理工作；（二）市政部门负责城市市政、市容、环境卫生的管理工作；（三）建设部门负责城市建设项目的卫生管理工作；（四）民航、铁路、交通部门负责机场、港口、码头、车站和公共交通工具的卫生管理工作；（五）旅游、园林、林业等部门按照各自的职责负责星级宾馆、旅游景区（点）的卫生管理工作；（六）工商和商贸部门分别负责集贸市场和商贸餐饮业的卫生管理工作；（七）环保部门负责环境污染的防治工作，对环境保护工作实施统一管理；（八）教育部门负责学校卫生管理工作，督促各类学校开设健康教育课；（九）农业、水利部门和爱卫会办公室负责农村改水改厕和环境卫生整治工作；（十）文化部门负责文化娱乐场所和相关旅游景点（区）的卫生管理工作；（十一）宣传、新闻、广播电视等单位应采取多种形式，搞好爱国卫生宣传、监督和健康知识普及工作；（十二）公安部门负责对在爱国卫生管理中发生的妨碍公务的行为进行查处；（十三）其他各委员部门应按照职责分工，做好爱国卫生管理工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_bd80839530a4_10 : Rule :=
  ⟨"下列委员部门主要职责：", .role, ["卫生部门负责公共卫生、疾病控制的管理工作", "市政部门负责城市市政、市容、环境卫生的管理工作", "建设部门负责城市建设项目的卫生管理工作", "民航、铁路、交通部门负责机场、港口、码头、车站和公共交通工具的卫生管理工作", "旅游、园林、林业等部门按照各自的职责负责星级宾馆、旅游景区（点）的卫生管理工作", "工商和商贸部门分别负责集贸市场和商贸餐饮业的卫生管理工作", "环保部门负责环境污染的防治工作，对环境保护工作实施统一管理", "教育部门负责学校卫生管理工作，督促各类学校开设健康教育课", "农业、水利部门和爱卫会办公室负责农村改水改厕和环境卫生整治工作", "文化部门负责文化娱乐场所和相关旅游景点（区）的卫生管理工作", "宣传、新闻、广播电视等单位应采取多种形式，搞好爱国卫生宣传、监督和健康知识普及工作", "公安部门负责对在爱国卫生管理中发生的妨碍公务的行为进行查处", "其他各委员部门应按照职责分工，做好爱国卫生管理工作"]⟩
theorem rule_bd80839530a4_10 (e : Evidence) :
    confirmed check_bd80839530a4_10 e = true ↔ e.sameCase = true ∧ e.common check_bd80839530a4_10.head = .yes ∧
      (∃ s ∈ check_bd80839530a4_10.items, matched check_bd80839530a4_10 e s = true) ∧
      (requiresAll check_bd80839530a4_10.mode = true → ∀ s ∈ check_bd80839530a4_10.items, accounted check_bd80839530a4_10 e s = true) :=
  confirmed_iff check_bd80839530a4_10 e
set_option maxRecDepth 4096 in
example : tests check_bd80839530a4_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十条（节选）　在下列公共场所除指定的吸烟区外禁止吸烟：（一）各单位的会议室、室内体育场（馆）的观众区和比赛区；（二）影剧院、音乐厅、录像厅（室）、游艺厅（室）、歌（舞）厅；（三）商场（店）、书店、展览馆、图书馆、博物馆、美术馆、科技馆、档案馆的阅览、展示厅（室）；（四）邮政、电信和金融、证券机构的对外营业场所；（五）飞机、火车、轮船及乘客等候室、售票厅。
连续编号分项核对·列举事项的分项归属
-/
def check_bd80839530a4_20 : Rule :=
  ⟨"在下列公共场所除指定的吸烟区外禁止吸烟：", .candidate, ["各单位的会议室、室内体育场（馆）的观众区和比赛区", "影剧院、音乐厅、录像厅（室）、游艺厅（室）、歌（舞）厅", "商场（店）、书店、展览馆、图书馆、博物馆、美术馆、科技馆、档案馆的阅览、展示厅（室）", "邮政、电信和金融、证券机构的对外营业场所", "飞机、火车、轮船及乘客等候室、售票厅"]⟩
theorem rule_bd80839530a4_20 (e : Evidence) :
    confirmed check_bd80839530a4_20 e = true ↔ e.sameCase = true ∧ e.common check_bd80839530a4_20.head = .yes ∧
      (∃ s ∈ check_bd80839530a4_20.items, matched check_bd80839530a4_20 e s = true) ∧
      (requiresAll check_bd80839530a4_20.mode = true → ∀ s ∈ check_bd80839530a4_20.items, accounted check_bd80839530a4_20 e s = true) :=
  confirmed_iff check_bd80839530a4_20 e
set_option maxRecDepth 4096 in
example : tests check_bd80839530a4_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第九十八条（节选）　街道办事处、乡（镇）人民政府根据工作需要，召集由区县（自治县）住房城乡建设主管部门、其他有关部门、公安派出所、居（村）民委员会、专业单位、物业服务企业、业主委员会、业主代表、监事委员会、物业管理专家、人民调解委员会等参加的联席会议，协调解决下列问题：（一）业主委员会不依法履行职责的问题；（二）业主委员会成立和换届过程中出现的问题；（三）履行物业服务合同中出现的重大问题；（四）终止物业服务合同的重大问题；（五）物业服务企业在退出和交接过程中出现的问题；（六）需要协调解决的其他物业管理问题。
连续编号分项核对·列举事项的分项归属
-/
def check_53b44a05d5c7_98 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府根据工作需要，召集由区县（自治县）住房城乡建设主管部门、其他有关部门、公安派出所、居（村）民委员会、专业单位、物业服务企业、业主委员会、业主代表、监事委员会、物业管理专家、人民调解委员会等参加的联席会议，协调解决下列问题：", .candidate, ["业主委员会不依法履行职责的问题", "业主委员会成立和换届过程中出现的问题", "履行物业服务合同中出现的重大问题", "终止物业服务合同的重大问题", "物业服务企业在退出和交接过程中出现的问题", "需要协调解决的其他物业管理问题"]⟩
theorem rule_53b44a05d5c7_98 (e : Evidence) :
    confirmed check_53b44a05d5c7_98 e = true ↔ e.sameCase = true ∧ e.common check_53b44a05d5c7_98.head = .yes ∧
      (∃ s ∈ check_53b44a05d5c7_98.items, matched check_53b44a05d5c7_98 e s = true) ∧
      (requiresAll check_53b44a05d5c7_98.mode = true → ∀ s ∈ check_53b44a05d5c7_98.items, accounted check_53b44a05d5c7_98 e s = true) :=
  confirmed_iff check_53b44a05d5c7_98 e
set_option maxRecDepth 4096 in
example : tests check_53b44a05d5c7_98 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十八条（节选）　本市公共信用信息补充目录应当限制在下列范围内：（一）公共管理和服务中反映信用主体基本情况的登记类信息；（二）反映信用主体信用状况的行政处罚、行政许可、行政确认、行政给付、行政裁决、行政补偿、行政监督检查、约谈等行政行为信息；（三）拒不缴纳依法应当缴纳的税款、社会保险费用、行政事业性收费、政府性基金的信息；（四）司法裁判文书、仲裁文书中反映信用主体信用状况的信息，或者拒不履行生效法律文书确定义务的信息；（五）违反法律、法规，提供虚假材料、隐瞒真实情况，损害社会管理秩序和公共利益的信息；（六）信用主体在行政管理和公共服务中履行承诺情况的信息；（七）信用主体受到表彰奖励以及参加公益慈善活动、志愿服务等信息；（八）本市地方性法规规定的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_380fb232551f_18 : Rule :=
  ⟨"本市公共信用信息补充目录应当限制在下列范围内：", .candidate, ["公共管理和服务中反映信用主体基本情况的登记类信息", "反映信用主体信用状况的行政处罚、行政许可、行政确认、行政给付、行政裁决、行政补偿、行政监督检查、约谈等行政行为信息", "拒不缴纳依法应当缴纳的税款、社会保险费用、行政事业性收费、政府性基金的信息", "司法裁判文书、仲裁文书中反映信用主体信用状况的信息，或者拒不履行生效法律文书确定义务的信息", "违反法律、法规，提供虚假材料、隐瞒真实情况，损害社会管理秩序和公共利益的信息", "信用主体在行政管理和公共服务中履行承诺情况的信息", "信用主体受到表彰奖励以及参加公益慈善活动、志愿服务等信息", "本市地方性法规规定的其他信息"]⟩
theorem rule_380fb232551f_18 (e : Evidence) :
    confirmed check_380fb232551f_18 e = true ↔ e.sameCase = true ∧ e.common check_380fb232551f_18.head = .yes ∧
      (∃ s ∈ check_380fb232551f_18.items, matched check_380fb232551f_18 e s = true) ∧
      (requiresAll check_380fb232551f_18.mode = true → ∀ s ∈ check_380fb232551f_18.items, accounted check_380fb232551f_18 e s = true) :=
  confirmed_iff check_380fb232551f_18 e
set_option maxRecDepth 4096 in
example : tests check_380fb232551f_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十四条（节选）　禁止下列增加企业负担的行为：（一）强制企业提供担保；（二）强求企业赞助、资助、捐赠财物；（三）强制企业参加除法律、行政法规的规定外的保险；（四）强求企业刊登广告和订购报刊、杂志、书籍、音像制品等；（五）强求企业参加学会、协会、研究会等社会团体和不必要的会议，并收取费用；（六）强制企业参加无法律、法规或者规章规定的培训、技术考核等；（七）强制企业出资编写名录、年鉴、大全、画册等图书资料；（八）要求企业购买指定商品、接受指定服务或者为企业指定施工单位；（九）将应由企业自愿接受的咨询、评估、检测等中介服务变为强制性服务，向企业收取费用；（十）要求企业承担不应当由企业开支的差旅费、通讯费、旅游费、餐饮费、会议费、修车费、医疗费、购物费等各种费用；（十一）违反法律、法规和重庆市人民政府的规定，要求企业无偿提供劳务或强行将公益性义务劳动变为向企业摊派财物；（十二）占用或变相占用企业的房产、汽车等财物；（十三）非法增加企业负担的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_e2af3ded93f5_14 : Rule :=
  ⟨"禁止下列增加企业负担的行为：", .prohibited, ["强制企业提供担保", "强求企业赞助、资助、捐赠财物", "强制企业参加除法律、行政法规的规定外的保险", "强求企业刊登广告和订购报刊、杂志、书籍、音像制品等", "强求企业参加学会、协会、研究会等社会团体和不必要的会议，并收取费用", "强制企业参加无法律、法规或者规章规定的培训、技术考核等", "强制企业出资编写名录、年鉴、大全、画册等图书资料", "要求企业购买指定商品、接受指定服务或者为企业指定施工单位", "将应由企业自愿接受的咨询、评估、检测等中介服务变为强制性服务，向企业收取费用", "要求企业承担不应当由企业开支的差旅费、通讯费、旅游费、餐饮费、会议费、修车费、医疗费、购物费等各种费用", "违反法律、法规和重庆市人民政府的规定，要求企业无偿提供劳务或强行将公益性义务劳动变为向企业摊派财物", "占用或变相占用企业的房产、汽车等财物", "非法增加企业负担的其他行为"]⟩
theorem rule_e2af3ded93f5_14 (e : Evidence) :
    confirmed check_e2af3ded93f5_14 e = true ↔ e.sameCase = true ∧ e.common check_e2af3ded93f5_14.head = .yes ∧
      (∃ s ∈ check_e2af3ded93f5_14.items, matched check_e2af3ded93f5_14 e s = true) ∧
      (requiresAll check_e2af3ded93f5_14.mode = true → ∀ s ∈ check_e2af3ded93f5_14.items, accounted check_e2af3ded93f5_14 e s = true) :=
  confirmed_iff check_e2af3ded93f5_14 e
set_option maxRecDepth 4096 in
example : tests check_e2af3ded93f5_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十二条（节选）　科协的职责：（一）组织科学技术工作者开展学术活动，促进自然科学各学科之间以及自然科学与社会科学之间的紧密结合，推动学科发展；（二）开展境内外民间科学技术交流与合作，发展与国际科学技术组织、学术团体及科学技术工作者的友好往来；（三）组织科学技术工作者开展群众性、经常性的科学技术普及活动；开展农村科学技术普及和技术培训，推广农业科学技术成果；开展青少年科学技术普及教育活动；（四）组织科学技术工作者参与科学技术政策、法规和重大科学技术项目的科学论证工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_0f5af2aa51fa_12 : Rule :=
  ⟨"科协的职责：", .role, ["组织科学技术工作者开展学术活动，促进自然科学各学科之间以及自然科学与社会科学之间的紧密结合，推动学科发展", "开展境内外民间科学技术交流与合作，发展与国际科学技术组织、学术团体及科学技术工作者的友好往来", "组织科学技术工作者开展群众性、经常性的科学技术普及活动；开展农村科学技术普及和技术培训，推广农业科学技术成果；开展青少年科学技术普及教育活动", "组织科学技术工作者参与科学技术政策、法规和重大科学技术项目的科学论证工作"]⟩
theorem rule_0f5af2aa51fa_12 (e : Evidence) :
    confirmed check_0f5af2aa51fa_12 e = true ↔ e.sameCase = true ∧ e.common check_0f5af2aa51fa_12.head = .yes ∧
      (∃ s ∈ check_0f5af2aa51fa_12.items, matched check_0f5af2aa51fa_12 e s = true) ∧
      (requiresAll check_0f5af2aa51fa_12.mode = true → ∀ s ∈ check_0f5af2aa51fa_12.items, accounted check_0f5af2aa51fa_12 e s = true) :=
  confirmed_iff check_0f5af2aa51fa_12 e
set_option maxRecDepth 4096 in
example : tests check_0f5af2aa51fa_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十四条（节选）　国有企业及国有控股企业、集体企业及集体控股企业和事业单位的下列事项，依照以下规定进行：（一）生产经营与发展的中长期规划，年度计划及完成情况，财务收支情况，重大技术改造方案，改制、合并、分立方案，出售、租赁、破产和经济性裁员方案等重大事项应当提交职工（代表）大会审议；（二）职工分流及安置方案、集体合同草案、单位的工资支付规定以及其他涉及职工利益的事项应当提交职工（代表）大会审议通过；（三）职工福利基金使用方案等涉及职工福利的重大事项应当提交职工（代表）大会审议决定；（四）集体合同履行情况、社会保险费缴纳情况、住房公积金缴存情况、破产企业整顿方案、单位的业务招待费使用情况、单位担保情况、承包租赁合同执行情况、工程建设项目的招投标情况等应当向职工（代表）大会报告；（五）对单位中层以上管理人员的民主评议由职工（代表）大会组织；（六）进入公司制企业的董事会和监事会的职工代表由职工（代表）大会选举产生。
连续编号分项核对·列举事项的分项归属
-/
def check_a8a6f7291199_34 : Rule :=
  ⟨"国有企业及国有控股企业、集体企业及集体控股企业和事业单位的下列事项，依照以下规定进行：", .candidate, ["生产经营与发展的中长期规划，年度计划及完成情况，财务收支情况，重大技术改造方案，改制、合并、分立方案，出售、租赁、破产和经济性裁员方案等重大事项应当提交职工（代表）大会审议", "职工分流及安置方案、集体合同草案、单位的工资支付规定以及其他涉及职工利益的事项应当提交职工（代表）大会审议通过", "职工福利基金使用方案等涉及职工福利的重大事项应当提交职工（代表）大会审议决定", "集体合同履行情况、社会保险费缴纳情况、住房公积金缴存情况、破产企业整顿方案、单位的业务招待费使用情况、单位担保情况、承包租赁合同执行情况、工程建设项目的招投标情况等应当向职工（代表）大会报告", "对单位中层以上管理人员的民主评议由职工（代表）大会组织", "进入公司制企业的董事会和监事会的职工代表由职工（代表）大会选举产生"]⟩
theorem rule_a8a6f7291199_34 (e : Evidence) :
    confirmed check_a8a6f7291199_34 e = true ↔ e.sameCase = true ∧ e.common check_a8a6f7291199_34.head = .yes ∧
      (∃ s ∈ check_a8a6f7291199_34.items, matched check_a8a6f7291199_34 e s = true) ∧
      (requiresAll check_a8a6f7291199_34.mode = true → ∀ s ∈ check_a8a6f7291199_34.items, accounted check_a8a6f7291199_34 e s = true) :=
  confirmed_iff check_a8a6f7291199_34 e
set_option maxRecDepth 4096 in
example : tests check_a8a6f7291199_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第三十条（节选）　海事管理机构、交通运输主管部门和有关部门加强与毗邻省有关部门协商，共享以下信息：（一）船舶污染监测预警信息；（二）船舶水污染物跨区域接收、转运、处置信息；（三）船舶污染事故处置信息；（四）船舶污染防治信用信息；（五）其他需要共享的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_f2ca92bce3e8_30 : Rule :=
  ⟨"海事管理机构、交通运输主管部门和有关部门加强与毗邻省有关部门协商，共享以下信息：", .candidate, ["船舶污染监测预警信息", "船舶水污染物跨区域接收、转运、处置信息", "船舶污染事故处置信息", "船舶污染防治信用信息", "其他需要共享的信息"]⟩
theorem rule_f2ca92bce3e8_30 (e : Evidence) :
    confirmed check_f2ca92bce3e8_30 e = true ↔ e.sameCase = true ∧ e.common check_f2ca92bce3e8_30.head = .yes ∧
      (∃ s ∈ check_f2ca92bce3e8_30.items, matched check_f2ca92bce3e8_30 e s = true) ∧
      (requiresAll check_f2ca92bce3e8_30.mode = true → ∀ s ∈ check_f2ca92bce3e8_30.items, accounted check_f2ca92bce3e8_30 e s = true) :=
  confirmed_iff check_f2ca92bce3e8_30 e
set_option maxRecDepth 4096 in
example : tests check_f2ca92bce3e8_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第八条（节选）　设立行政事业性收费项目限于下列范围：（一）按照法律、法规、规章规定进行登记、注册、审验、仲裁、鉴定、检验、培训、考试、颁发证照等，有费用支出，确需收费补偿的收取登记费、注册费、审验费、仲裁费、鉴定费、检验费、培训费、考试费、证照费等；（二）特许使用国家资源、公共资源进行经营性活动的收取特许权使用费；（三）对污染或损害环境的收取环境补偿治理费；（四）实施其他特定管理或者提供其他特定服务，确需收费补偿的。
连续编号分项核对·列举事项的分项归属
-/
def check_c7cd60342733_8 : Rule :=
  ⟨"设立行政事业性收费项目限于下列范围：", .candidate, ["按照法律、法规、规章规定进行登记、注册、审验、仲裁、鉴定、检验、培训、考试、颁发证照等，有费用支出，确需收费补偿的收取登记费、注册费、审验费、仲裁费、鉴定费、检验费、培训费、考试费、证照费等", "特许使用国家资源、公共资源进行经营性活动的收取特许权使用费", "对污染或损害环境的收取环境补偿治理费", "实施其他特定管理或者提供其他特定服务，确需收费补偿的"]⟩
theorem rule_c7cd60342733_8 (e : Evidence) :
    confirmed check_c7cd60342733_8 e = true ↔ e.sameCase = true ∧ e.common check_c7cd60342733_8.head = .yes ∧
      (∃ s ∈ check_c7cd60342733_8.items, matched check_c7cd60342733_8 e s = true) ∧
      (requiresAll check_c7cd60342733_8.mode = true → ∀ s ∈ check_c7cd60342733_8.items, accounted check_c7cd60342733_8 e s = true) :=
  confirmed_iff check_c7cd60342733_8 e
set_option maxRecDepth 4096 in
example : tests check_c7cd60342733_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第九条（节选）　行政事业性收费标准按以下原则制定：（一）证照费按证照制作、发放的直接成本（包括制证、运输、仓储及合理损耗）确定；（二）注册费、登记费、审验费根据相应的管理工作成本合理确定；（三）仲裁费、检验费、鉴定费、培训费、考试费按直接开支费用确定；（四）特许权使用费按资源、资产的价值并考虑特许经营使用者预期的经济收益情况确定，或者通过招标竞价等方式确定；（五）环境补偿治理费按治理、恢复环境所需费用合理确定；（六）事业性收费根据提供特定服务的内容及其合理耗费，按照以收抵支的原则确定。
连续编号分项核对·列举事项的分项归属
-/
def check_c7cd60342733_9 : Rule :=
  ⟨"行政事业性收费标准按以下原则制定：", .candidate, ["证照费按证照制作、发放的直接成本（包括制证、运输、仓储及合理损耗）确定", "注册费、登记费、审验费根据相应的管理工作成本合理确定", "仲裁费、检验费、鉴定费、培训费、考试费按直接开支费用确定", "特许权使用费按资源、资产的价值并考虑特许经营使用者预期的经济收益情况确定，或者通过招标竞价等方式确定", "环境补偿治理费按治理、恢复环境所需费用合理确定", "事业性收费根据提供特定服务的内容及其合理耗费，按照以收抵支的原则确定"]⟩
theorem rule_c7cd60342733_9 (e : Evidence) :
    confirmed check_c7cd60342733_9 e = true ↔ e.sameCase = true ∧ e.common check_c7cd60342733_9.head = .yes ∧
      (∃ s ∈ check_c7cd60342733_9.items, matched check_c7cd60342733_9 e s = true) ∧
      (requiresAll check_c7cd60342733_9.mode = true → ∀ s ∈ check_c7cd60342733_9.items, accounted check_c7cd60342733_9 e s = true) :=
  confirmed_iff check_c7cd60342733_9 e
set_option maxRecDepth 4096 in
example : tests check_c7cd60342733_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十二条（节选）　行政执法监督机构应当对下列事项进行重点监督：（一）行政执法机构主体资格和行政执法人员资格；（二）行政执法责任制的建立和执行情况；（三）在实施行政许可、认证、征收、处罚、强制、裁决、发放安置补偿费、发放最低生活保障费、保护公民人身权和财产权等行政执法活动中履行法定职责的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_aef139b56dc8_12 : Rule :=
  ⟨"行政执法监督机构应当对下列事项进行重点监督：", .candidate, ["行政执法机构主体资格和行政执法人员资格", "行政执法责任制的建立和执行情况", "在实施行政许可、认证、征收、处罚、强制、裁决、发放安置补偿费、发放最低生活保障费、保护公民人身权和财产权等行政执法活动中履行法定职责的情况"]⟩
theorem rule_aef139b56dc8_12 (e : Evidence) :
    confirmed check_aef139b56dc8_12 e = true ↔ e.sameCase = true ∧ e.common check_aef139b56dc8_12.head = .yes ∧
      (∃ s ∈ check_aef139b56dc8_12.items, matched check_aef139b56dc8_12 e s = true) ∧
      (requiresAll check_aef139b56dc8_12.mode = true → ∀ s ∈ check_aef139b56dc8_12.items, accounted check_aef139b56dc8_12 e s = true) :=
  confirmed_iff check_aef139b56dc8_12 e
set_option maxRecDepth 4096 in
example : tests check_aef139b56dc8_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十五条（节选）　对行政执法工作中的下列问题，按照如下规定处理：（一）对未取得行政执法机构主体资格从事执法工作的，由行政执法监督机构依法纠正，并建议监察机关依法追究有关责任人的行政责任；（二）对未取得行政执法人员资格从事执法工作的，由行政执法监督机构责令其所在的行政执法机构纠正；（三）对未建立和执行行政执法责任制的，由行政执法监督机构责令其纠正，并建议监察机关对行政执法机构负责人问责；（四）对不履行或者不正确履行法定职责的，由行政执法监督机构责令其纠正；造成严重后果的，建议监察机关依法追究有关责任人的行政责任。
连续编号分项核对·列举事项的分项归属
-/
def check_aef139b56dc8_15 : Rule :=
  ⟨"对行政执法工作中的下列问题，按照如下规定处理：", .candidate, ["对未取得行政执法机构主体资格从事执法工作的，由行政执法监督机构依法纠正，并建议监察机关依法追究有关责任人的行政责任", "对未取得行政执法人员资格从事执法工作的，由行政执法监督机构责令其所在的行政执法机构纠正", "对未建立和执行行政执法责任制的，由行政执法监督机构责令其纠正，并建议监察机关对行政执法机构负责人问责", "对不履行或者不正确履行法定职责的，由行政执法监督机构责令其纠正；造成严重后果的，建议监察机关依法追究有关责任人的行政责任"]⟩
theorem rule_aef139b56dc8_15 (e : Evidence) :
    confirmed check_aef139b56dc8_15 e = true ↔ e.sameCase = true ∧ e.common check_aef139b56dc8_15.head = .yes ∧
      (∃ s ∈ check_aef139b56dc8_15.items, matched check_aef139b56dc8_15 e s = true) ∧
      (requiresAll check_aef139b56dc8_15.mode = true → ∀ s ∈ check_aef139b56dc8_15.items, accounted check_aef139b56dc8_15 e s = true) :=
  confirmed_iff check_aef139b56dc8_15 e
set_option maxRecDepth 4096 in
example : tests check_aef139b56dc8_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第六条（节选）　信息系统的运营、使用单位应当履行下列信息系统安全保护职责：（一）遵守计算机信息系统安全保护的有关法律、法规；（二）建立健全计算机信息系统安全管理制度和落实责任制；（三）对管理人员和应用操作人员进行计算机安全教育；（四）落实计算机信息系统安全保护技术措施；（五）按照法律、法规的规定要求如实提供有关计算机信息系统安全保护工作所需的信息、资料和数据文件；（六）协助公安机关查处涉及计算机信息系统安全的违法犯罪案件；（七）建立信息安全事件的等级响应、处置制度；（八）法律、法规规定的其他应当履行的安全保护职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8424cf1e4166_6 : Rule :=
  ⟨"信息系统的运营、使用单位应当履行下列信息系统安全保护职责：", .role, ["遵守计算机信息系统安全保护的有关法律、法规", "建立健全计算机信息系统安全管理制度和落实责任制", "对管理人员和应用操作人员进行计算机安全教育", "落实计算机信息系统安全保护技术措施", "按照法律、法规的规定要求如实提供有关计算机信息系统安全保护工作所需的信息、资料和数据文件", "协助公安机关查处涉及计算机信息系统安全的违法犯罪案件", "建立信息安全事件的等级响应、处置制度", "法律、法规规定的其他应当履行的安全保护职责"]⟩
theorem rule_8424cf1e4166_6 (e : Evidence) :
    confirmed check_8424cf1e4166_6 e = true ↔ e.sameCase = true ∧ e.common check_8424cf1e4166_6.head = .yes ∧
      (∃ s ∈ check_8424cf1e4166_6.items, matched check_8424cf1e4166_6 e s = true) ∧
      (requiresAll check_8424cf1e4166_6.mode = true → ∀ s ∈ check_8424cf1e4166_6.items, accounted check_8424cf1e4166_6 e s = true) :=
  confirmed_iff check_8424cf1e4166_6 e
set_option maxRecDepth 4096 in
example : tests check_8424cf1e4166_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十二条（节选）　不得销售、使用下列计量器具：（一）国家明令淘汰或者禁止使用的；（二）无检定合格印、证，无制造企业名称、地址；（三）准确度不符合国家、市或行业规定的；（四）未经检定或者超过检定证书有效期的；（五）伪造冒用企业名称、地址的；（六）以旧充新、以次充好或者用残次计量器具零配件组装、修理的；（七）国家规定不得销售、使用的其它计量器具。
连续编号分项核对·列举禁令的行为命中
-/
def check_450c84cac489_12 : Rule :=
  ⟨"不得销售、使用下列计量器具：", .prohibited, ["国家明令淘汰或者禁止使用的", "无检定合格印、证，无制造企业名称、地址", "准确度不符合国家、市或行业规定的", "未经检定或者超过检定证书有效期的", "伪造冒用企业名称、地址的", "以旧充新、以次充好或者用残次计量器具零配件组装、修理的", "国家规定不得销售、使用的其它计量器具"]⟩
theorem rule_450c84cac489_12 (e : Evidence) :
    confirmed check_450c84cac489_12 e = true ↔ e.sameCase = true ∧ e.common check_450c84cac489_12.head = .yes ∧
      (∃ s ∈ check_450c84cac489_12.items, matched check_450c84cac489_12 e s = true) ∧
      (requiresAll check_450c84cac489_12.mode = true → ∀ s ∈ check_450c84cac489_12.items, accounted check_450c84cac489_12 e s = true) :=
  confirmed_iff check_450c84cac489_12 e
set_option maxRecDepth 4096 in
example : tests check_450c84cac489_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第三十二条（节选）　有下列情形之一的单位或者个人,由市、区县（自治县）人民政府或者有关部门给予表彰或者奖励:（一）防震减灾宣传教育、科学研究、抗震设防等工作成绩显著的;（二）在抗震救灾活动中，保护或者抢救国家、集体财产和公民生命财产有功的；（三）震情、灾情测报准确和信息传递及时，减轻震灾损失的;（四）其他对防震减灾工作有突出贡献的。
连续编号分项核对·择一事由的触发
-/
def check_552d0ab6a9d8_32 : Rule :=
  ⟨"有下列情形之一的单位或者个人,由市、区县（自治县）人民政府或者有关部门给予表彰或者奖励:", .reason, ["防震减灾宣传教育、科学研究、抗震设防等工作成绩显著的", "在抗震救灾活动中，保护或者抢救国家、集体财产和公民生命财产有功的", "震情、灾情测报准确和信息传递及时，减轻震灾损失的", "其他对防震减灾工作有突出贡献的"]⟩
theorem rule_552d0ab6a9d8_32 (e : Evidence) :
    confirmed check_552d0ab6a9d8_32 e = true ↔ e.sameCase = true ∧ e.common check_552d0ab6a9d8_32.head = .yes ∧
      (∃ s ∈ check_552d0ab6a9d8_32.items, matched check_552d0ab6a9d8_32 e s = true) ∧
      (requiresAll check_552d0ab6a9d8_32.mode = true → ∀ s ∈ check_552d0ab6a9d8_32.items, accounted check_552d0ab6a9d8_32 e s = true) :=
  confirmed_iff check_552d0ab6a9d8_32 e
set_option maxRecDepth 4096 in
example : tests check_552d0ab6a9d8_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当依法履行预防未成年人犯罪工作职责，并指导村（居）民委员会开展下列预防未成年人犯罪工作：（一）动态掌握本辖区内未成年人的监护、就学和就业等情况，并为有困难的未成年人家庭提供必要的帮助；（二）积极开展有针对性的预防未成年人犯罪宣传活动；（三）协助公安机关维护学校、幼儿园周边治安秩序，净化校园周边环境；（四）配合未成年人的父母或者其他监护人对有不良行为、严重不良行为的未成年人进行教育引导；（五）协助司法行政以及有关部门做好接受社区矫正和刑满释放未成年人的安置帮教；（六）预防未成年人犯罪的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_da9d7d22325c_9 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当依法履行预防未成年人犯罪工作职责，并指导村（居）民委员会开展下列预防未成年人犯罪工作：", .candidate, ["动态掌握本辖区内未成年人的监护、就学和就业等情况，并为有困难的未成年人家庭提供必要的帮助", "积极开展有针对性的预防未成年人犯罪宣传活动", "协助公安机关维护学校、幼儿园周边治安秩序，净化校园周边环境", "配合未成年人的父母或者其他监护人对有不良行为、严重不良行为的未成年人进行教育引导", "协助司法行政以及有关部门做好接受社区矫正和刑满释放未成年人的安置帮教", "预防未成年人犯罪的其他工作"]⟩
theorem rule_da9d7d22325c_9 (e : Evidence) :
    confirmed check_da9d7d22325c_9 e = true ↔ e.sameCase = true ∧ e.common check_da9d7d22325c_9.head = .yes ∧
      (∃ s ∈ check_da9d7d22325c_9.items, matched check_da9d7d22325c_9 e s = true) ∧
      (requiresAll check_da9d7d22325c_9.mode = true → ∀ s ∈ check_da9d7d22325c_9.items, accounted check_da9d7d22325c_9 e s = true) :=
  confirmed_iff check_da9d7d22325c_9 e
set_option maxRecDepth 4096 in
example : tests check_da9d7d22325c_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十三条（节选）　禁止食品小作坊生产加工食品添加剂和下列食品：（一）保健食品、特殊医学用途配方食品、婴幼儿配方食品；（二）乳制品、罐头制品、冷冻饮品、果冻、饮料等食品；（三）食用油、油脂及其制品（不含压榨植物油）；（四）酒类（不含粮食酿造酒）；（五）国家和本市禁止生产加工的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_979be1d2888f_13 : Rule :=
  ⟨"禁止食品小作坊生产加工食品添加剂和下列食品：", .prohibited, ["保健食品、特殊医学用途配方食品、婴幼儿配方食品", "乳制品、罐头制品、冷冻饮品、果冻、饮料等食品", "食用油、油脂及其制品（不含压榨植物油）", "酒类（不含粮食酿造酒）", "国家和本市禁止生产加工的其他食品"]⟩
theorem rule_979be1d2888f_13 (e : Evidence) :
    confirmed check_979be1d2888f_13 e = true ↔ e.sameCase = true ∧ e.common check_979be1d2888f_13.head = .yes ∧
      (∃ s ∈ check_979be1d2888f_13.items, matched check_979be1d2888f_13 e s = true) ∧
      (requiresAll check_979be1d2888f_13.mode = true → ∀ s ∈ check_979be1d2888f_13.items, accounted check_979be1d2888f_13 e s = true) :=
  confirmed_iff check_979be1d2888f_13 e
set_option maxRecDepth 4096 in
example : tests check_979be1d2888f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第四十条（节选）　食品药品监督管理部门履行食品小作坊和食品摊贩食品安全监督管理职责，可以采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品，使用的食品添加剂、食品相关产品进行抽样检验或者快速检测；（三）查阅、复制有关合同、票据、账簿、凭证、记录以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_979be1d2888f_40 : Rule :=
  ⟨"食品药品监督管理部门履行食品小作坊和食品摊贩食品安全监督管理职责，可以采取下列措施：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品，使用的食品添加剂、食品相关产品进行抽样检验或者快速检测", "查阅、复制有关合同、票据、账簿、凭证、记录以及其他有关资料", "查封、扣押有证据证明不符合食品安全标准或者存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_979be1d2888f_40 (e : Evidence) :
    confirmed check_979be1d2888f_40 e = true ↔ e.sameCase = true ∧ e.common check_979be1d2888f_40.head = .yes ∧
      (∃ s ∈ check_979be1d2888f_40.items, matched check_979be1d2888f_40 e s = true) ∧
      (requiresAll check_979be1d2888f_40.mode = true → ∀ s ∈ check_979be1d2888f_40.items, accounted check_979be1d2888f_40 e s = true) :=
  confirmed_iff check_979be1d2888f_40 e
set_option maxRecDepth 4096 in
example : tests check_979be1d2888f_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十二条（节选）　商务、文化旅游、体育等部门通过下列方式推动火锅产业与文化旅游融合发展：（一）支持建设具有重庆特色的火锅文化旅游景点和特色美食街区；（二）培育融合火锅非遗技艺展示、文化体验的精品旅游线路；（三）鼓励开发具有重庆特色和市场潜力的火锅文创产品与服务；（四）推动火锅美食体验融入休闲娱乐、节庆展会、赛事活动等；（五）其他推动火锅产业与文化旅游融合发展的产品与服务。
连续编号分项核对·列举事项的分项归属
-/
def check_e17ec1af8ed5_12 : Rule :=
  ⟨"商务、文化旅游、体育等部门通过下列方式推动火锅产业与文化旅游融合发展：", .candidate, ["支持建设具有重庆特色的火锅文化旅游景点和特色美食街区", "培育融合火锅非遗技艺展示、文化体验的精品旅游线路", "鼓励开发具有重庆特色和市场潜力的火锅文创产品与服务", "推动火锅美食体验融入休闲娱乐、节庆展会、赛事活动等", "其他推动火锅产业与文化旅游融合发展的产品与服务"]⟩
theorem rule_e17ec1af8ed5_12 (e : Evidence) :
    confirmed check_e17ec1af8ed5_12 e = true ↔ e.sameCase = true ∧ e.common check_e17ec1af8ed5_12.head = .yes ∧
      (∃ s ∈ check_e17ec1af8ed5_12.items, matched check_e17ec1af8ed5_12 e s = true) ∧
      (requiresAll check_e17ec1af8ed5_12.mode = true → ∀ s ∈ check_e17ec1af8ed5_12.items, accounted check_e17ec1af8ed5_12 e s = true) :=
  confirmed_iff check_e17ec1af8ed5_12 e
set_option maxRecDepth 4096 in
example : tests check_e17ec1af8ed5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
