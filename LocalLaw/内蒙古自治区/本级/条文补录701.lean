import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十五条（节选）　任何单位或者个人不得为侵犯他人专利权、假冒专利行为提供资金、场所、生产设备以及运输、销售、广告等便利条件。
普遍禁止
-/
def check_732d5ae21aba_25 : Rule := ⟨.publicActors, "任何单位或者个人", "为侵犯他人专利权、假冒专利行为提供资金、场所、生产设备以及运输、销售、广告等便利条件", true⟩
theorem rule_732d5ae21aba_25 (xs : List Entry) :
    review check_732d5ae21aba_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_732d5ae21aba_25 x :=
  witness _ _
example : tests check_732d5ae21aba_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十四条（节选）　各级人民政府应当支持、鼓励单位和个人采用先进科学技术发展苗木生产，培育优良种苗，为义务植树提供合格苗木。
各级职责
-/
def check_8070c128766c_14 : Rule := ⟨.localLevels, "各级人民政府", "支持、鼓励单位和个人采用先进科学技术发展苗木生产，培育优良种苗，为义务植树提供合格苗木", false⟩
theorem rule_8070c128766c_14 (xs : List Entry) :
    review check_8070c128766c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8070c128766c_14 x :=
  witness _ _
example : tests check_8070c128766c_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二十四条（节选）　任何组织和个人不得利用乌兰牧骑名义和影响力，从事危害国家文化安全、损害社会公共利益和其他违反法律法规的活动。
普遍禁止
-/
def check_72351ed1f65a_24 : Rule := ⟨.publicActors, "任何组织和个人", "利用乌兰牧骑名义和影响力，从事危害国家文化安全、损害社会公共利益和其他违反法律法规的活动", true⟩
theorem rule_72351ed1f65a_24 (xs : List Entry) :
    review check_72351ed1f65a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72351ed1f65a_24 x :=
  witness _ _
example : tests check_72351ed1f65a_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十二条（节选）　任何组织和个人不得擅自使用中国供销合作社标识或者以其他方式侵犯中国供销合作社标识专用权。
普遍禁止
-/
def check_a4a016223cd9_12 : Rule := ⟨.publicActors, "任何组织和个人", "擅自使用中国供销合作社标识或者以其他方式侵犯中国供销合作社标识专用权", true⟩
theorem rule_a4a016223cd9_12 (xs : List Entry) :
    review check_a4a016223cd9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4a016223cd9_12 x :=
  witness _ _
example : tests check_a4a016223cd9_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十三条（节选）　任何单位或者个人不得挤占、挪用项目资金。
普遍禁止
-/
def check_fc13c1e6f29c_23 : Rule := ⟨.publicActors, "任何单位或者个人", "挤占、挪用项目资金", true⟩
theorem rule_fc13c1e6f29c_23 (xs : List Entry) :
    review check_fc13c1e6f29c_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc13c1e6f29c_23 x :=
  witness _ _
example : tests check_fc13c1e6f29c_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二十二条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当严格执行法律法规和有关决议决定，依法向人民代表大会及其常务委员会报告全方位建设模范自治区工作，自觉接受人大监督。
各级职责
-/
def check_930d1af38599_22 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "严格执行法律法规和有关决议决定，依法向人民代表大会及其常务委员会报告全方位建设模范自治区工作，自觉接受人大监督", false⟩
theorem rule_930d1af38599_22 (xs : List Entry) :
    review check_930d1af38599_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_930d1af38599_22 x :=
  witness _ _
example : tests check_930d1af38599_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十四条（节选）　各级人民政府应当统筹城乡建设布局规划和公共服务资源配置，加强互嵌式社会结构和社区环境建设，创造更加完善的各族人民共居共学、共建共享、共事共乐的社会条件，逐步实现各民族在空间、文化、经济、社会、心理等方面的全方位嵌入。
各级职责
-/
def check_930d1af38599_54 : Rule := ⟨.localLevels, "各级人民政府", "统筹城乡建设布局规划和公共服务资源配置，加强互嵌式社会结构和社区环境建设，创造更加完善的各族人民共居共学、共建共享、共事共乐的社会条件，逐步实现各民族在空间、文化、经济、社会、心理等方面的全方位嵌入", false⟩
theorem rule_930d1af38599_54 (xs : List Entry) :
    review check_930d1af38599_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_930d1af38599_54 x :=
  witness _ _
example : tests check_930d1af38599_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第三十三条（节选）　任何组织和个人不得以欺诈、窃取、利诱、胁迫和侵入计算机网络等非法手段获取公共信用信息。
普遍禁止
-/
def check_d3c87271b1e8_33 : Rule := ⟨.publicActors, "任何组织和个人", "以欺诈、窃取、利诱、胁迫和侵入计算机网络等非法手段获取公共信用信息", true⟩
theorem rule_d3c87271b1e8_33 (xs : List Entry) :
    review check_d3c87271b1e8_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3c87271b1e8_33 x :=
  witness _ _
example : tests check_d3c87271b1e8_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十二条（节选）　任何单位、个人不得向安装技防产品或者建设技防系统的单位、个人指定技防产品的品牌、销售单位、安装单位和技防系统的设计单位、施工单位、维修单位。
普遍禁止
-/
def check_6747831494dc_12 : Rule := ⟨.publicActors, "任何单位、个人", "向安装技防产品或者建设技防系统的单位、个人指定技防产品的品牌、销售单位、安装单位和技防系统的设计单位、施工单位、维修单位", true⟩
theorem rule_6747831494dc_12 (xs : List Entry) :
    review check_6747831494dc_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6747831494dc_12 x :=
  witness _ _
example : tests check_6747831494dc_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第四十二条（节选）　任何单位和个人不得非法干预或者阻挠质量监督工作。
普遍禁止
-/
def check_a1c634755d37_42 : Rule := ⟨.publicActors, "任何单位和个人", "非法干预或者阻挠质量监督工作", true⟩
theorem rule_a1c634755d37_42 (xs : List Entry) :
    review check_a1c634755d37_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1c634755d37_42 x :=
  witness _ _
example : tests check_a1c634755d37_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十二条（节选）　任何单位和个人不得限定救援服务机构和救援服务事项。
普遍禁止
-/
def check_4efbf2d4673e_42 : Rule := ⟨.publicActors, "任何单位和个人", "限定救援服务机构和救援服务事项", true⟩
theorem rule_4efbf2d4673e_42 (xs : List Entry) :
    review check_4efbf2d4673e_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4efbf2d4673e_42 x :=
  witness _ _
example : tests check_4efbf2d4673e_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第三十条（节选）　任何单位和个人不得截留、挤占、挪用农业节水灌溉建设资金。
普遍禁止
-/
def check_39abc3102604_30 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挤占、挪用农业节水灌溉建设资金", true⟩
theorem rule_39abc3102604_30 (xs : List Entry) :
    review check_39abc3102604_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39abc3102604_30 x :=
  witness _ _
example : tests check_39abc3102604_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第四条（节选）　各级人民政府及有关部门应当在各自职责范围内，加强种子执法和监督，依法惩处侵害种子使用者、生产经营者权益和侵犯植物新品种权的违法行为。
各级职责
-/
def check_f5708e579131_4 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "在各自职责范围内，加强种子执法和监督，依法惩处侵害种子使用者、生产经营者权益和侵犯植物新品种权的违法行为", false⟩
theorem rule_f5708e579131_4 (xs : List Entry) :
    review check_f5708e579131_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5708e579131_4 x :=
  witness _ _
example : tests check_f5708e579131_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二十一条（节选）　任何单位和个人不得阻挠和干扰供水设施的抢修。
普遍禁止
-/
def check_0448ab8b6778_21 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠和干扰供水设施的抢修", true⟩
theorem rule_0448ab8b6778_21 (xs : List Entry) :
    review check_0448ab8b6778_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0448ab8b6778_21 x :=
  witness _ _
example : tests check_0448ab8b6778_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第十一条（节选）　各级人民政府应当将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育。
各级职责
-/
def check_ac0b4c0a419e_11 : Rule := ⟨.localLevels, "各级人民政府", "将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育", false⟩
theorem rule_ac0b4c0a419e_11 (xs : List Entry) :
    review check_ac0b4c0a419e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac0b4c0a419e_11 x :=
  witness _ _
example : tests check_ac0b4c0a419e_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三十七条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_7af522fa468a_37 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_7af522fa468a_37 (xs : List Entry) :
    review check_7af522fa468a_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7af522fa468a_37 x :=
  witness _ _
example : tests check_7af522fa468a_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十一条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
普遍禁止
-/
def check_36263f3e8730_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物", true⟩
theorem rule_36263f3e8730_31 (xs : List Entry) :
    review check_36263f3e8730_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36263f3e8730_31 x :=
  witness _ _
example : tests check_36263f3e8730_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十八条（节选）　任何单位和个人不得采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁。
普遍禁止
-/
def check_ffa789dfe62e_38 : Rule := ⟨.publicActors, "任何单位和个人", "采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁", true⟩
theorem rule_ffa789dfe62e_38 (xs : List Entry) :
    review check_ffa789dfe62e_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffa789dfe62e_38 x :=
  witness _ _
example : tests check_ffa789dfe62e_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十条（节选）　任何单位或者个人不得压制和打击报复投诉举报人。
普遍禁止
-/
def check_e14b1fca1121_10 : Rule := ⟨.publicActors, "任何单位或者个人", "压制和打击报复投诉举报人", true⟩
theorem rule_e14b1fca1121_10 (xs : List Entry) :
    review check_e14b1fca1121_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e14b1fca1121_10 x :=
  witness _ _
example : tests check_e14b1fca1121_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第八条（节选）　任何单位和个人不得涂改、出租、出借、转让、出卖资质证书。
普遍禁止
-/
def check_d7887108c40f_8 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、出租、出借、转让、出卖资质证书", true⟩
theorem rule_d7887108c40f_8 (xs : List Entry) :
    review check_d7887108c40f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7887108c40f_8 x :=
  witness _ _
example : tests check_d7887108c40f_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十条（节选）　各级人民政府应当加强对煤炭销售网点和散煤运输的监督检查，依法取缔劣质煤炭销售网点，查处散煤违规运输和直送行为。
各级职责
-/
def check_d4b55fb3a4a9_30 : Rule := ⟨.localLevels, "各级人民政府", "加强对煤炭销售网点和散煤运输的监督检查，依法取缔劣质煤炭销售网点，查处散煤违规运输和直送行为", false⟩
theorem rule_d4b55fb3a4a9_30 (xs : List Entry) :
    review check_d4b55fb3a4a9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4b55fb3a4a9_30 x :=
  witness _ _
example : tests check_d4b55fb3a4a9_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十九条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_2e018201071f_49 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_2e018201071f_49 (xs : List Entry) :
    review check_2e018201071f_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e018201071f_49 x :=
  witness _ _
example : tests check_2e018201071f_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第四条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，组织推进乡村振兴战略实施，协调解决乡村振兴工作中的重大问题，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_fdeaff023468_4 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，组织推进乡村振兴战略实施，协调解决乡村振兴工作中的重大问题，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_fdeaff023468_4 (xs : List Entry) :
    review check_fdeaff023468_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdeaff023468_4 x :=
  witness _ _
example : tests check_fdeaff023468_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第二十三条（节选）　各级人民政府应当发挥普通高校、职业院校、农业广播电视学校等作用，强化对乡村产业振兴带头人、农村牧区实用人才带头人、高素质农牧民等群体的系统性培育，提高农牧民教育培训实效。
各级职责
-/
def check_fdeaff023468_23 : Rule := ⟨.localLevels, "各级人民政府", "发挥普通高校、职业院校、农业广播电视学校等作用，强化对乡村产业振兴带头人、农村牧区实用人才带头人、高素质农牧民等群体的系统性培育，提高农牧民教育培训实效", false⟩
theorem rule_fdeaff023468_23 (xs : List Entry) :
    review check_fdeaff023468_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdeaff023468_23 x :=
  witness _ _
example : tests check_fdeaff023468_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第三十四条（节选）　各级人民政府应当加强苏木乡镇人民政府社会管理和服务能力建设，把苏木乡镇建成乡村治理中心、农村牧区服务中心、乡村经济中心。
各级职责
-/
def check_fdeaff023468_34 : Rule := ⟨.localLevels, "各级人民政府", "加强苏木乡镇人民政府社会管理和服务能力建设，把苏木乡镇建成乡村治理中心、农村牧区服务中心、乡村经济中心", false⟩
theorem rule_fdeaff023468_34 (xs : List Entry) :
    review check_fdeaff023468_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdeaff023468_34 x :=
  witness _ _
example : tests check_fdeaff023468_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十一条（节选）　任何单位和个人不得采取以租代征方式占用农村牧区集体土地或者未经法定程序批准先行用地。
普遍禁止
-/
def check_b4e427d19eb2_21 : Rule := ⟨.publicActors, "任何单位和个人", "采取以租代征方式占用农村牧区集体土地或者未经法定程序批准先行用地", true⟩
theorem rule_b4e427d19eb2_21 (xs : List Entry) :
    review check_b4e427d19eb2_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4e427d19eb2_21 x :=
  witness _ _
example : tests check_b4e427d19eb2_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第三条（节选）　任何组织或者个人不得干涉他人学习和使用国家通用语言文字。
普遍禁止
-/
def check_8b478eeaee30_3 : Rule := ⟨.publicActors, "任何组织或者个人", "干涉他人学习和使用国家通用语言文字", true⟩
theorem rule_8b478eeaee30_3 (xs : List Entry) :
    review check_8b478eeaee30_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b478eeaee30_3 x :=
  witness _ _
example : tests check_8b478eeaee30_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五十二条（节选）　任何单位和个人不得以未婚、结婚、离婚、丧偶等为由，侵害女性农牧民的宅基地相关权益。
普遍禁止
-/
def check_6e04ed47fe64_52 : Rule := ⟨.publicActors, "任何单位和个人", "以未婚、结婚、离婚、丧偶等为由，侵害女性农牧民的宅基地相关权益", true⟩
theorem rule_6e04ed47fe64_52 (xs : List Entry) :
    review check_6e04ed47fe64_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e04ed47fe64_52 x :=
  witness _ _
example : tests check_6e04ed47fe64_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十四条（节选）　各级人民政府应当落实基本养老保险、基本医疗保险、工伤保险、失业保险和生育保险等社会保险制度，建立健全分层分类的社会救助体系。
各级职责
-/
def check_f4b089e6a679_44 : Rule := ⟨.localLevels, "各级人民政府", "落实基本养老保险、基本医疗保险、工伤保险、失业保险和生育保险等社会保险制度，建立健全分层分类的社会救助体系", false⟩
theorem rule_f4b089e6a679_44 (xs : List Entry) :
    review check_f4b089e6a679_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4b089e6a679_44 x :=
  witness _ _
example : tests check_f4b089e6a679_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十二条（节选）　任何组织和个人不得截留、拖欠、剥夺妇女依法获得的集体经济组织收益、土地征收补偿安置或者征用补偿费用。
普遍禁止
-/
def check_f4b089e6a679_52 : Rule := ⟨.publicActors, "任何组织和个人", "截留、拖欠、剥夺妇女依法获得的集体经济组织收益、土地征收补偿安置或者征用补偿费用", true⟩
theorem rule_f4b089e6a679_52 (xs : List Entry) :
    review check_f4b089e6a679_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4b089e6a679_52 x :=
  witness _ _
example : tests check_f4b089e6a679_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十四条（节选）　各级人民政府应当确保居住在当地城镇符合就业条件的归侨、侨眷家庭至少有一人就业。
各级职责
-/
def check_a6b2de6fe3bb_14 : Rule := ⟨.localLevels, "各级人民政府", "确保居住在当地城镇符合就业条件的归侨、侨眷家庭至少有一人就业", false⟩
theorem rule_a6b2de6fe3bb_14 (xs : List Entry) :
    review check_a6b2de6fe3bb_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6b2de6fe3bb_14 x :=
  witness _ _
example : tests check_a6b2de6fe3bb_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十条（节选）　任何组织或者个人不得以任何理由指定、委派、撤换嘎查村民委员会成员。
普遍禁止
-/
def check_701d4899eb57_10 : Rule := ⟨.publicActors, "任何组织或者个人", "以任何理由指定、委派、撤换嘎查村民委员会成员", true⟩
theorem rule_701d4899eb57_10 (xs : List Entry) :
    review check_701d4899eb57_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_701d4899eb57_10 x :=
  witness _ _
example : tests check_701d4899eb57_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五十一条（节选）　任何组织或者个人不得指定、委派或者撤换嘎查村民代表。
普遍禁止
-/
def check_701d4899eb57_51 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换嘎查村民代表", true⟩
theorem rule_701d4899eb57_51 (xs : List Entry) :
    review check_701d4899eb57_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_701d4899eb57_51 x :=
  witness _ _
example : tests check_701d4899eb57_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第七条（节选）　各级人民政府及有关部门应当加强森林资源保护的宣传教育和知识普及工作，增强公众保护森林资源意识。
各级职责
-/
def check_b5fc6387a56f_7 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加强森林资源保护的宣传教育和知识普及工作，增强公众保护森林资源意识", false⟩
theorem rule_b5fc6387a56f_7 (xs : List Entry) :
    review check_b5fc6387a56f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5fc6387a56f_7 x :=
  witness _ _
example : tests check_b5fc6387a56f_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十六条（节选）　各级人民政府应当组织开展多样化义务植树活动，提供必要的条件和保障，提高公众参与度。
各级职责
-/
def check_b5fc6387a56f_26 : Rule := ⟨.localLevels, "各级人民政府", "组织开展多样化义务植树活动，提供必要的条件和保障，提高公众参与度", false⟩
theorem rule_b5fc6387a56f_26 (xs : List Entry) :
    review check_b5fc6387a56f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5fc6387a56f_26 x :=
  witness _ _
example : tests check_b5fc6387a56f_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十七条（节选）　任何单位和个人不得非法占用、损坏盲道及其配套设施。
普遍禁止
-/
def check_19b0aed66228_47 : Rule := ⟨.publicActors, "任何单位和个人", "非法占用、损坏盲道及其配套设施", true⟩
theorem rule_19b0aed66228_47 (xs : List Entry) :
    review check_19b0aed66228_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19b0aed66228_47 x :=
  witness _ _
example : tests check_19b0aed66228_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十一条（节选）　各级人民政府以及旗县级以上人民政府有关部门应当采取多种措施，加强对婚前医学检查的宣传和引导。
县级以上职责
-/
def check_1465f11e94df_11 : Rule := ⟨.countyUp, "各级人民政府以及旗县级以上人民政府有关部门", "采取多种措施，加强对婚前医学检查的宣传和引导", false⟩
theorem rule_1465f11e94df_11 (xs : List Entry) :
    review check_1465f11e94df_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1465f11e94df_11 x :=
  witness _ _
example : tests check_1465f11e94df_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第九条（节选）　各级人民政府应当加强污水集中处理，鼓励使用再生水，实现污水处理再利用。
各级职责
-/
def check_f3810f119ebd_9 : Rule := ⟨.localLevels, "各级人民政府", "加强污水集中处理，鼓励使用再生水，实现污水处理再利用", false⟩
theorem rule_f3810f119ebd_9 (xs : List Entry) :
    review check_f3810f119ebd_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3810f119ebd_9 x :=
  witness _ _
example : tests check_f3810f119ebd_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十一条（节选）　各级人民政府及其有关部门应当加强牧区水利建设，保证建设资金足额落实。
各级职责
-/
def check_f3810f119ebd_11 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "加强牧区水利建设，保证建设资金足额落实", false⟩
theorem rule_f3810f119ebd_11 (xs : List Entry) :
    review check_f3810f119ebd_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3810f119ebd_11 x :=
  witness _ _
example : tests check_f3810f119ebd_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十二条（节选）　各级人民政府应当组织水行政主管部门和有关部门有计划地开展流域林草植被建设，在山区、沙区积极实行退耕还林还草，加强流域特别是水土流失严重的中上游地区水土保持综合治理。
各级职责
-/
def check_0f110ce352aa_12 : Rule := ⟨.localLevels, "各级人民政府", "组织水行政主管部门和有关部门有计划地开展流域林草植被建设，在山区、沙区积极实行退耕还林还草，加强流域特别是水土流失严重的中上游地区水土保持综合治理", false⟩
theorem rule_0f110ce352aa_12 (xs : List Entry) :
    review check_0f110ce352aa_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f110ce352aa_12 x :=
  witness _ _
example : tests check_0f110ce352aa_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十三条（节选）　各级人民政府应当将防汛抗洪任务逐级落实到有关部门、单位和个人。
各级职责
-/
def check_0f110ce352aa_23 : Rule := ⟨.localLevels, "各级人民政府", "将防汛抗洪任务逐级落实到有关部门、单位和个人", false⟩
theorem rule_0f110ce352aa_23 (xs : List Entry) :
    review check_0f110ce352aa_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f110ce352aa_23 x :=
  witness _ _
example : tests check_0f110ce352aa_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十七条（节选）　各级人民政府应当将河道、湖泊治理和防洪工程设施的建设、维护列为基本建设的重点，纳入财政预算，并随着经济发展，逐步提高财政投入水平。
各级职责
-/
def check_0f110ce352aa_37 : Rule := ⟨.localLevels, "各级人民政府", "将河道、湖泊治理和防洪工程设施的建设、维护列为基本建设的重点，纳入财政预算，并随着经济发展，逐步提高财政投入水平", false⟩
theorem rule_0f110ce352aa_37 (xs : List Entry) :
    review check_0f110ce352aa_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f110ce352aa_37 x :=
  witness _ _
example : tests check_0f110ce352aa_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十二条（节选）　各级人民政府应当加强职业培训体系建设和对职业培训机构的监督管理，提高职业培训的针对性、实效性，提升职业培训的服务质量和水平。
各级职责
-/
def check_2f69495977ac_32 : Rule := ⟨.localLevels, "各级人民政府", "加强职业培训体系建设和对职业培训机构的监督管理，提高职业培训的针对性、实效性，提升职业培训的服务质量和水平", false⟩
theorem rule_2f69495977ac_32 (xs : List Entry) :
    review check_2f69495977ac_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f69495977ac_32 x :=
  witness _ _
example : tests check_2f69495977ac_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十三条（节选）　任何单位或者个人不得收购、销售非法采选、冶炼分离的稀土产品。
普遍禁止
-/
def check_ef5c8663406c_53 : Rule := ⟨.publicActors, "任何单位或者个人", "收购、销售非法采选、冶炼分离的稀土产品", true⟩
theorem rule_ef5c8663406c_53 (xs : List Entry) :
    review check_ef5c8663406c_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef5c8663406c_53 x :=
  witness _ _
example : tests check_ef5c8663406c_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五十七条（节选）　各级人民政府应当推动绿色建筑发展，推进既有建筑节能改造，实行绿色装配式建筑技术与产品评价评估认定、绿色建材质量追溯制度，鼓励使用绿色建材、新型墙体材料、节能设备和节水器具。
各级职责
-/
def check_32c322bcd58d_57 : Rule := ⟨.localLevels, "各级人民政府", "推动绿色建筑发展，推进既有建筑节能改造，实行绿色装配式建筑技术与产品评价评估认定、绿色建材质量追溯制度，鼓励使用绿色建材、新型墙体材料、节能设备和节水器具", false⟩
theorem rule_32c322bcd58d_57 (xs : List Entry) :
    review check_32c322bcd58d_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32c322bcd58d_57 x :=
  witness _ _
example : tests check_32c322bcd58d_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第八十二条（节选）　各级人民政府应当在科学合理保护的前提下，按照系统规划、分区管控、精准监管、动态监测的原则，在自然保护地建立自然教育体验场所和平台，为全社会提供科研、教育、体验、游憩等公共服务。
各级职责
-/
def check_32c322bcd58d_82 : Rule := ⟨.localLevels, "各级人民政府", "在科学合理保护的前提下，按照系统规划、分区管控、精准监管、动态监测的原则，在自然保护地建立自然教育体验场所和平台，为全社会提供科研、教育、体验、游憩等公共服务", false⟩
theorem rule_32c322bcd58d_82 (xs : List Entry) :
    review check_32c322bcd58d_82 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32c322bcd58d_82 x :=
  witness _ _
example : tests check_32c322bcd58d_82 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十二条（节选）　任何组织或者个人不得违背自然人的意愿将其注册为志愿者。
普遍禁止
-/
def check_14c79919037a_12 : Rule := ⟨.publicActors, "任何组织或者个人", "违背自然人的意愿将其注册为志愿者", true⟩
theorem rule_14c79919037a_12 (xs : List Entry) :
    review check_14c79919037a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14c79919037a_12 x :=
  witness _ _
example : tests check_14c79919037a_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十七条（节选）　任何组织或者个人不得私分、挪用、截留或者侵占志愿服务活动经费。
普遍禁止
-/
def check_14c79919037a_27 : Rule := ⟨.publicActors, "任何组织或者个人", "私分、挪用、截留或者侵占志愿服务活动经费", true⟩
theorem rule_14c79919037a_27 (xs : List Entry) :
    review check_14c79919037a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14c79919037a_27 x :=
  witness _ _
example : tests check_14c79919037a_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十八条（节选）　任何组织或者个人不得伪造、变造或者出具、使用伪造、变造的志愿服务记录证明。
普遍禁止
-/
def check_14c79919037a_28 : Rule := ⟨.publicActors, "任何组织或者个人", "伪造、变造或者出具、使用伪造、变造的志愿服务记录证明", true⟩
theorem rule_14c79919037a_28 (xs : List Entry) :
    review check_14c79919037a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14c79919037a_28 x :=
  witness _ _
example : tests check_14c79919037a_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第六条（节选）　各级人民政府应当把立德树人成效作为检验学校一切工作的根本标准。
各级职责
-/
def check_b3f9693070ff_6 : Rule := ⟨.localLevels, "各级人民政府", "把立德树人成效作为检验学校一切工作的根本标准", false⟩
theorem rule_b3f9693070ff_6 (xs : List Entry) :
    review check_b3f9693070ff_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3f9693070ff_6 x :=
  witness _ _
example : tests check_b3f9693070ff_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十六条（节选）　各级人民政府应当保障适龄儿童、少年在户籍所在地学校就近入学。
各级职责
-/
def check_b3f9693070ff_26 : Rule := ⟨.localLevels, "各级人民政府", "保障适龄儿童、少年在户籍所在地学校就近入学", false⟩
theorem rule_b3f9693070ff_26 (xs : List Entry) :
    review check_b3f9693070ff_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3f9693070ff_26 x :=
  witness _ _
example : tests check_b3f9693070ff_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第九十条（节选）　各级人民政府应当采取措施，加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益。
各级职责
-/
def check_b3f9693070ff_90 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益", false⟩
theorem rule_b3f9693070ff_90 (xs : List Entry) :
    review check_b3f9693070ff_90 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3f9693070ff_90 x :=
  witness _ _
example : tests check_b3f9693070ff_90 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十八条（节选）　任何单位或者个人不得私自发掘地下埋藏和水下遗存的文物。
普遍禁止
-/
def check_7a8372014cb8_28 : Rule := ⟨.publicActors, "任何单位或者个人", "私自发掘地下埋藏和水下遗存的文物", true⟩
theorem rule_7a8372014cb8_28 (xs : List Entry) :
    review check_7a8372014cb8_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a8372014cb8_28 x :=
  witness _ _
example : tests check_7a8372014cb8_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十条（节选）　任何组织或者个人不得强制未成年人信仰宗教或者参加宗教活动。
普遍禁止
-/
def check_061993441a02_10 : Rule := ⟨.publicActors, "任何组织或者个人", "强制未成年人信仰宗教或者参加宗教活动", true⟩
theorem rule_061993441a02_10 (xs : List Entry) :
    review check_061993441a02_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_061993441a02_10 x :=
  witness _ _
example : tests check_061993441a02_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三条（节选）　各级人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入财政预算，确保档案事业发展与本地区国民经济和社会发展水平相适应。
各级职责
-/
def check_83290b3f8b79_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入财政预算，确保档案事业发展与本地区国民经济和社会发展水平相适应", false⟩
theorem rule_83290b3f8b79_3 (xs : List Entry) :
    review check_83290b3f8b79_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83290b3f8b79_3 x :=
  witness _ _
example : tests check_83290b3f8b79_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十一条（节选）　任何单位和个人不得利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益。
普遍禁止
-/
def check_0905180b55ea_41 : Rule := ⟨.publicActors, "任何单位和个人", "利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益", true⟩
theorem rule_0905180b55ea_41 (xs : List Entry) :
    review check_0905180b55ea_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0905180b55ea_41 x :=
  witness _ _
example : tests check_0905180b55ea_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十六条（节选）　任何单位和个人不得拒报、瞒报和伪造水土保持监测数据。
普遍禁止
-/
def check_5119914f213f_36 : Rule := ⟨.publicActors, "任何单位和个人", "拒报、瞒报和伪造水土保持监测数据", true⟩
theorem rule_5119914f213f_36 (xs : List Entry) :
    review check_5119914f213f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5119914f213f_36 x :=
  witness _ _
example : tests check_5119914f213f_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第三十二条（节选）　任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物。
普遍禁止
-/
def check_1e405dbf05f4_32 : Rule := ⟨.publicActors, "任何单位和个人", "向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物", true⟩
theorem rule_1e405dbf05f4_32 (xs : List Entry) :
    review check_1e405dbf05f4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e405dbf05f4_32 x :=
  witness _ _
example : tests check_1e405dbf05f4_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三条（节选）　各级人民政府应当加强对测绘工作的领导，鼓励并加强测绘科学技术研究，提高测绘科学技术水平。
各级职责
-/
def check_4b2772e0d3f8_3 : Rule := ⟨.localLevels, "各级人民政府", "加强对测绘工作的领导，鼓励并加强测绘科学技术研究，提高测绘科学技术水平", false⟩
theorem rule_4b2772e0d3f8_3 (xs : List Entry) :
    review check_4b2772e0d3f8_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b2772e0d3f8_3 x :=
  witness _ _
example : tests check_4b2772e0d3f8_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十二条（节选）　各级人民政府应当组织开展保护测量标志的宣传教育，采取有效措施加强测量标志的保护。
各级职责
-/
def check_4b2772e0d3f8_42 : Rule := ⟨.localLevels, "各级人民政府", "组织开展保护测量标志的宣传教育，采取有效措施加强测量标志的保护", false⟩
theorem rule_4b2772e0d3f8_42 (xs : List Entry) :
    review check_4b2772e0d3f8_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b2772e0d3f8_42 x :=
  witness _ _
example : tests check_4b2772e0d3f8_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三条（节选）　各级人民政府应当将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
各级职责
-/
def check_f1006d1b24f5_3 : Rule := ⟨.localLevels, "各级人民政府", "将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应", false⟩
theorem rule_f1006d1b24f5_3 (xs : List Entry) :
    review check_f1006d1b24f5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1006d1b24f5_3 x :=
  witness _ _
example : tests check_f1006d1b24f5_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十五条（节选）　各级人民政府应当鼓励有关单位优先安排当地居民参与湿地管护。
各级职责
-/
def check_a1bf5b9fc344_25 : Rule := ⟨.localLevels, "各级人民政府", "鼓励有关单位优先安排当地居民参与湿地管护", false⟩
theorem rule_a1bf5b9fc344_25 (xs : List Entry) :
    review check_a1bf5b9fc344_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1bf5b9fc344_25 x :=
  witness _ _
example : tests check_a1bf5b9fc344_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十九条（节选）　任何单位和个人不得破坏鸟类和水生生物的生存环境。
普遍禁止
-/
def check_a1bf5b9fc344_29 : Rule := ⟨.publicActors, "任何单位和个人", "破坏鸟类和水生生物的生存环境", true⟩
theorem rule_a1bf5b9fc344_29 (xs : List Entry) :
    review check_a1bf5b9fc344_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1bf5b9fc344_29 x :=
  witness _ _
example : tests check_a1bf5b9fc344_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第十六条（节选）　各级人民政府应当组织开展多种形式的吸烟危害健康和公共场所控制吸烟宣传教育工作，推进无烟党政机关、无烟医院、无烟中小学校等无烟环境建设，建立和完善戒烟服务体系。
各级职责
-/
def check_4cac192cc90b_16 : Rule := ⟨.localLevels, "各级人民政府", "组织开展多种形式的吸烟危害健康和公共场所控制吸烟宣传教育工作，推进无烟党政机关、无烟医院、无烟中小学校等无烟环境建设，建立和完善戒烟服务体系", false⟩
theorem rule_4cac192cc90b_16 (xs : List Entry) :
    review check_4cac192cc90b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cac192cc90b_16 x :=
  witness _ _
example : tests check_4cac192cc90b_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十二条（节选）　任何单位和个人不得随意丢弃废旧电动自行车。
普遍禁止
-/
def check_9139632c2e46_12 : Rule := ⟨.publicActors, "任何单位和个人", "随意丢弃废旧电动自行车", true⟩
theorem rule_9139632c2e46_12 (xs : List Entry) :
    review check_9139632c2e46_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9139632c2e46_12 x :=
  witness _ _
example : tests check_9139632c2e46_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十三条（节选）　任何单位和个人不得伪造、变造、买卖电动自行车号牌。
普遍禁止
-/
def check_9139632c2e46_13 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、买卖电动自行车号牌", true⟩
theorem rule_9139632c2e46_13 (xs : List Entry) :
    review check_9139632c2e46_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9139632c2e46_13 x :=
  witness _ _
example : tests check_9139632c2e46_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十三条（节选）　任何单位和个人不得冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌。
普遍禁止
-/
def check_d307f81e550e_13 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌", true⟩
theorem rule_d307f81e550e_13 (xs : List Entry) :
    review check_d307f81e550e_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d307f81e550e_13 x :=
  witness _ _
example : tests check_d307f81e550e_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十条（节选）　各级人民政府和旗县级以上人民政府有关部门、人民法院、人民检察院应当将预防矛盾纠纷贯穿于重大决策、行政执法、司法办案等全过程，规范执法、司法权力运行，加强政务诚信建设，提高执法、司法公信力，预防和减少矛盾纠纷的产生。
县级以上职责
-/
def check_e2f459ca545e_20 : Rule := ⟨.countyUp, "各级人民政府和旗县级以上人民政府有关部门、人民法院、人民检察院", "将预防矛盾纠纷贯穿于重大决策、行政执法、司法办案等全过程，规范执法、司法权力运行，加强政务诚信建设，提高执法、司法公信力，预防和减少矛盾纠纷的产生", false⟩
theorem rule_e2f459ca545e_20 (xs : List Entry) :
    review check_e2f459ca545e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2f459ca545e_20 x :=
  witness _ _
example : tests check_e2f459ca545e_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十九条（节选）　任何单位和个人不得阻挠、妨碍依法开展的基础性地质调查工作。
普遍禁止
-/
def check_4b2c6d067d90_19 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠、妨碍依法开展的基础性地质调查工作", true⟩
theorem rule_4b2c6d067d90_19 (xs : List Entry) :
    review check_4b2c6d067d90_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b2c6d067d90_19 x :=
  witness _ _
example : tests check_4b2c6d067d90_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第五条（节选）　任何单位和个人不得以科普为名传播有违科学原则和科学精神的内容，从事有损于社会公共利益、道德风尚和公民身心健康的活动。
普遍禁止
-/
def check_f6e0eb5eba3b_5 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名传播有违科学原则和科学精神的内容，从事有损于社会公共利益、道德风尚和公民身心健康的活动", true⟩
theorem rule_f6e0eb5eba3b_5 (xs : List Entry) :
    review check_f6e0eb5eba3b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6e0eb5eba3b_5 x :=
  witness _ _
example : tests check_f6e0eb5eba3b_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十八条（节选）　任何单位和个人不得编造、散布、传播虚假的粮食安全信息。
普遍禁止
-/
def check_feef28811da8_58 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布、传播虚假的粮食安全信息", true⟩
theorem rule_feef28811da8_58 (xs : List Entry) :
    review check_feef28811da8_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_feef28811da8_58 x :=
  witness _ _
example : tests check_feef28811da8_58 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十三条（节选）　任何组织和个人不得盗窃、损毁或者以其他方式侵害红十字会的财产。
普遍禁止
-/
def check_6d56e5c5938b_43 : Rule := ⟨.publicActors, "任何组织和个人", "盗窃、损毁或者以其他方式侵害红十字会的财产", true⟩
theorem rule_6d56e5c5938b_43 (xs : List Entry) :
    review check_6d56e5c5938b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d56e5c5938b_43 x :=
  witness _ _
example : tests check_6d56e5c5938b_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第九条（节选）　任何单位或者个人不得侵占、买卖或者以其他形式非法转让草原。
普遍禁止
-/
def check_0a9b6a3c3d84_9 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、买卖或者以其他形式非法转让草原", true⟩
theorem rule_0a9b6a3c3d84_9 (xs : List Entry) :
    review check_0a9b6a3c3d84_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a9b6a3c3d84_9 x :=
  witness _ _
example : tests check_0a9b6a3c3d84_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第二十一条（节选）　各级人民政府应当将草畜平衡和禁牧休牧制度落实工作纳入年度目标考核，细化考核指标。
各级职责
-/
def check_f8399a4da9b8_21 : Rule := ⟨.localLevels, "各级人民政府", "将草畜平衡和禁牧休牧制度落实工作纳入年度目标考核，细化考核指标", false⟩
theorem rule_f8399a4da9b8_21 (xs : List Entry) :
    review check_f8399a4da9b8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8399a4da9b8_21 x :=
  witness _ _
example : tests check_f8399a4da9b8_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十条（节选）　任何单位和个人不得擅自制作和伪造、盗用、倒卖计量检定印、证。
普遍禁止
-/
def check_67c8054eef66_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自制作和伪造、盗用、倒卖计量检定印、证", true⟩
theorem rule_67c8054eef66_20 (xs : List Entry) :
    review check_67c8054eef66_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c8054eef66_20 x :=
  witness _ _
example : tests check_67c8054eef66_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十条（节选）　任何单位和个人不得强制或者变相强制道路运输经营者购买指定的卫星定位装置和汽车行驶记录仪。
普遍禁止
-/
def check_71cb0ec0684f_10 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制道路运输经营者购买指定的卫星定位装置和汽车行驶记录仪", true⟩
theorem rule_71cb0ec0684f_10 (xs : List Entry) :
    review check_71cb0ec0684f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb0ec0684f_10 x :=
  witness _ _
example : tests check_71cb0ec0684f_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十三条（节选）　各级人民政府应当依法将重要绩效目标、绩效评价结果与预算决算草案同步报送本级人民代表大会或者常务委员会审查。
各级职责
-/
def check_dab818efd14d_33 : Rule := ⟨.localLevels, "各级人民政府", "依法将重要绩效目标、绩效评价结果与预算决算草案同步报送本级人民代表大会或者常务委员会审查", false⟩
theorem rule_dab818efd14d_33 (xs : List Entry) :
    review check_dab818efd14d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dab818efd14d_33 x :=
  witness _ _
example : tests check_dab818efd14d_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第八条（节选）　各级人民政府及其生态环境、水行政等部门应当组织开展饮用水水源保护的宣传教育。
各级职责
-/
def check_c8d78feeb680_8 : Rule := ⟨.localLevels, "各级人民政府及其生态环境、水行政等部门", "组织开展饮用水水源保护的宣传教育", false⟩
theorem rule_c8d78feeb680_8 (xs : List Entry) :
    review check_c8d78feeb680_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8d78feeb680_8 x :=
  witness _ _
example : tests check_c8d78feeb680_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
