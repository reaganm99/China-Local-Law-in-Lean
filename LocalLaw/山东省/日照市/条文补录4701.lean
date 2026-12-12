import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十七条（节选）　市、区人民政府应当整合海洋自然资源和海洋人文资源，开发海上旅游产品，完善海水浴场、公共沙滩、游艇码头等旅游基础设施，打造迎日祈福、赶海观潮、滨海露营、海港观光、游船体验、海上垂钓、海洋主题公园等旅游项目，培育海洋旅游特色品牌。
层级履行核对
-/
def check_6d8022041311_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "整合海洋自然资源和海洋人文资源，开发海上旅游产品，完善海水浴场、公共沙滩、游艇码头等旅游基础设施，打造迎日祈福、赶海观潮、滨海露营、海港观光、游船体验、海上垂钓、海洋主题公园等旅游项目，培育海洋旅游特色品牌"⟩
theorem rule_6d8022041311_17 (e : Evidence) :
    review check_6d8022041311_17 e = .differentLevel ↔
    (e check_6d8022041311_17).area = .yes ∧ ∃ k, (e check_6d8022041311_17).category = some k ∧
      k ∉ check_6d8022041311_17.named := other_level_iff check_6d8022041311_17 e
example : tests check_6d8022041311_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十八条（节选）　市、县（区）人民政府应当整合婚纱摄影、住宿餐饮、旅游景区、旅行社等资源，培育特色婚拍基地、婚恋目的地和蜜月旅行精品线路，举办特色婚恋旅游活动，构建婚恋旅游全产业链条。
层级履行核对
-/
def check_6d8022041311_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合婚纱摄影、住宿餐饮、旅游景区、旅行社等资源，培育特色婚拍基地、婚恋目的地和蜜月旅行精品线路，举办特色婚恋旅游活动，构建婚恋旅游全产业链条"⟩
theorem rule_6d8022041311_28 (e : Evidence) :
    review check_6d8022041311_28 e = .differentLevel ↔
    (e check_6d8022041311_28).area = .yes ∧ ∃ k, (e check_6d8022041311_28).category = some k ∧
      k ∉ check_6d8022041311_28.named := other_level_iff check_6d8022041311_28 e
example : tests check_6d8022041311_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十九条（节选）　市、县（区）人民政府应当发挥本区域工业特色，鼓励符合条件的工业遗产、工业园区等开展工业旅游，支持钢铁、汽车、酿造等企业开发观光工厂、工业博物馆、工业文化体验馆、工业研学科普中心等工业旅游项目。
层级履行核对
-/
def check_6d8022041311_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "发挥本区域工业特色，鼓励符合条件的工业遗产、工业园区等开展工业旅游，支持钢铁、汽车、酿造等企业开发观光工厂、工业博物馆、工业文化体验馆、工业研学科普中心等工业旅游项目"⟩
theorem rule_6d8022041311_29 (e : Evidence) :
    review check_6d8022041311_29 e = .differentLevel ↔
    (e check_6d8022041311_29).area = .yes ∧ ∃ k, (e check_6d8022041311_29).category = some k ∧
      k ∉ check_6d8022041311_29.named := other_level_iff check_6d8022041311_29 e
example : tests check_6d8022041311_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十一条（节选）　市、县（区）人民政府应当培育夜间旅游品牌，引导夜市、夜游、夜购、夜演等夜间消费业态发展，支持有条件的景区、场馆开展夜间游览服务，鼓励城镇广场、商业街区、文化场所等依法设立夜市，培育发展夜间旅游消费集聚区。
层级履行核对
-/
def check_6d8022041311_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "培育夜间旅游品牌，引导夜市、夜游、夜购、夜演等夜间消费业态发展，支持有条件的景区、场馆开展夜间游览服务，鼓励城镇广场、商业街区、文化场所等依法设立夜市，培育发展夜间旅游消费集聚区"⟩
theorem rule_6d8022041311_31 (e : Evidence) :
    review check_6d8022041311_31 e = .differentLevel ↔
    (e check_6d8022041311_31).area = .yes ∧ ∃ k, (e check_6d8022041311_31).category = some k ∧
      k ∉ check_6d8022041311_31.named := other_level_iff check_6d8022041311_31 e
example : tests check_6d8022041311_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十三条（节选）　市、县（区）人民政府应当鼓励和支持城乡居民、企业或者其他社会力量参与建设、改造和经营旅游民宿，开发生态景观、生态乡居、生态度假、生态种养、生态科普、生态康养等多类型旅游民宿产品，培育旅游民宿集聚区。
层级履行核对
-/
def check_6d8022041311_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "鼓励和支持城乡居民、企业或者其他社会力量参与建设、改造和经营旅游民宿，开发生态景观、生态乡居、生态度假、生态种养、生态科普、生态康养等多类型旅游民宿产品，培育旅游民宿集聚区"⟩
theorem rule_6d8022041311_33 (e : Evidence) :
    review check_6d8022041311_33 e = .differentLevel ↔
    (e check_6d8022041311_33).area = .yes ∧ ∃ k, (e check_6d8022041311_33).category = some k ∧
      k ∉ check_6d8022041311_33.named := other_level_iff check_6d8022041311_33 e
example : tests check_6d8022041311_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十五条（节选）　市、县（区）人民政府应当调整能源结构，做好电力、天然气管网规划，积极推进气代煤、电代煤工作，推广清洁能源使用。
层级履行核对
-/
def check_0246cfbb068a_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "调整能源结构，做好电力、天然气管网规划，积极推进气代煤、电代煤工作，推广清洁能源使用"⟩
theorem rule_0246cfbb068a_15 (e : Evidence) :
    review check_0246cfbb068a_15 e = .differentLevel ↔
    (e check_0246cfbb068a_15).area = .yes ∧ ∃ k, (e check_0246cfbb068a_15).category = some k ∧
      k ∉ check_0246cfbb068a_15.named := other_level_iff check_0246cfbb068a_15 e
example : tests check_0246cfbb068a_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十七条（节选）　市、县（区）人民政府应当优化城市功能和布局，优先发展公共交通，加强城市步道和自行车交通系统建设，倡导公众绿色、低碳出行。
层级履行核对
-/
def check_0246cfbb068a_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "优化城市功能和布局，优先发展公共交通，加强城市步道和自行车交通系统建设，倡导公众绿色、低碳出行"⟩
theorem rule_0246cfbb068a_27 (e : Evidence) :
    review check_0246cfbb068a_27 e = .differentLevel ↔
    (e check_0246cfbb068a_27).area = .yes ∧ ∃ k, (e check_0246cfbb068a_27).category = some k ∧
      k ∉ check_0246cfbb068a_27.named := other_level_iff check_0246cfbb068a_27 e
example : tests check_0246cfbb068a_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十八条（节选）　市、县（区）人民政府应当根据防治扬尘污染的需要，划定禁止从事砂、石、粘土开采和加工等易产生扬尘污染活动的区域。
层级履行核对
-/
def check_0246cfbb068a_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据防治扬尘污染的需要，划定禁止从事砂、石、粘土开采和加工等易产生扬尘污染活动的区域"⟩
theorem rule_0246cfbb068a_38 (e : Evidence) :
    review check_0246cfbb068a_38 e = .differentLevel ↔
    (e check_0246cfbb068a_38).area = .yes ∧ ∃ k, (e check_0246cfbb068a_38).category = some k ∧
      k ∉ check_0246cfbb068a_38.named := other_level_iff check_0246cfbb068a_38 e
example : tests check_0246cfbb068a_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十二条（节选）　市、县（区）人民政府文物行政部门应当根据文物普查情况，会同自然资源和规划、水利、海洋发展等部门，在埋藏文物丰富的区域依法划定地下文物保护区和水下文物保护区，报本级人民政府核定公布，并纳入国土空间规划。
层级履行核对
-/
def check_02008b6a3c1d_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文物行政部门"), false, .duty, "根据文物普查情况，会同自然资源和规划、水利、海洋发展等部门，在埋藏文物丰富的区域依法划定地下文物保护区和水下文物保护区，报本级人民政府核定公布，并纳入国土空间规划"⟩
theorem rule_02008b6a3c1d_12 (e : Evidence) :
    review check_02008b6a3c1d_12 e = .differentLevel ↔
    (e check_02008b6a3c1d_12).area = .yes ∧ ∃ k, (e check_02008b6a3c1d_12).category = some k ∧
      k ∉ check_02008b6a3c1d_12.named := other_level_iff check_02008b6a3c1d_12 e
example : tests check_02008b6a3c1d_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十三条（节选）　市、县（区）人民政府应当依法合理划定、公布本级文物保护单位的保护范围，作出标志说明，建立记录档案，设立专门机构或者落实专人管理。
层级履行核对
-/
def check_02008b6a3c1d_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依法合理划定、公布本级文物保护单位的保护范围，作出标志说明，建立记录档案，设立专门机构或者落实专人管理"⟩
theorem rule_02008b6a3c1d_13 (e : Evidence) :
    review check_02008b6a3c1d_13 e = .differentLevel ↔
    (e check_02008b6a3c1d_13).area = .yes ∧ ∃ k, (e check_02008b6a3c1d_13).category = some k ∧
      k ∉ check_02008b6a3c1d_13.named := other_level_iff check_02008b6a3c1d_13 e
example : tests check_02008b6a3c1d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十七条（节选）　市、县（区）人民政府应当保障公民、法人和其他组织合理利用文物的合法权益。
层级履行核对
-/
def check_02008b6a3c1d_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障公民、法人和其他组织合理利用文物的合法权益"⟩
theorem rule_02008b6a3c1d_27 (e : Evidence) :
    review check_02008b6a3c1d_27 e = .differentLevel ↔
    (e check_02008b6a3c1d_27).area = .yes ∧ ∃ k, (e check_02008b6a3c1d_27).category = some k ∧
      k ∉ check_02008b6a3c1d_27.named := other_level_iff check_02008b6a3c1d_27 e
example : tests check_02008b6a3c1d_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十四条（节选）　市、县（区）人民政府应当支持和鼓励茶叶生产经营者，依托日照绿茶地理标志品牌创建企业特色品牌。
层级履行核对
-/
def check_c8919a5c769c_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持和鼓励茶叶生产经营者，依托日照绿茶地理标志品牌创建企业特色品牌"⟩
theorem rule_c8919a5c769c_24 (e : Evidence) :
    review check_c8919a5c769c_24 e = .differentLevel ↔
    (e check_c8919a5c769c_24).area = .yes ∧ ∃ k, (e check_c8919a5c769c_24).category = some k ∧
      k ∉ check_c8919a5c769c_24.named := other_level_iff check_c8919a5c769c_24 e
example : tests check_c8919a5c769c_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第八条（节选）　市、县（区）人民政府应当加强公共交通基础设施建设，推动机动车停车信息化、智能化、共享化，优化公共交通网络，为公众绿色出行提供条件，引导公众选择公共交通出行，减缓机动车停车压力。
层级履行核对
-/
def check_59751a7ced43_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强公共交通基础设施建设，推动机动车停车信息化、智能化、共享化，优化公共交通网络，为公众绿色出行提供条件，引导公众选择公共交通出行，减缓机动车停车压力"⟩
theorem rule_59751a7ced43_8 (e : Evidence) :
    review check_59751a7ced43_8 e = .differentLevel ↔
    (e check_59751a7ced43_8).area = .yes ∧ ∃ k, (e check_59751a7ced43_8).category = some k ∧
      k ∉ check_59751a7ced43_8.named := other_level_iff check_59751a7ced43_8 e
example : tests check_59751a7ced43_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十八条（节选）　市、县（区）人民政府应当对社会力量投资建设公共停车场在规划、建设等方面给予支持。
层级履行核对
-/
def check_59751a7ced43_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对社会力量投资建设公共停车场在规划、建设等方面给予支持"⟩
theorem rule_59751a7ced43_18 (e : Evidence) :
    review check_59751a7ced43_18 e = .differentLevel ↔
    (e check_59751a7ced43_18).area = .yes ∧ ∃ k, (e check_59751a7ced43_18).category = some k ∧
      k ∉ check_59751a7ced43_18.named := other_level_iff check_59751a7ced43_18 e
example : tests check_59751a7ced43_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十九条（节选）　市、县（区）人民政府应当建立生活垃圾分类考核激励机制，对成绩突出的单位和个人按照有关规定给予表扬或者奖励。
层级履行核对
-/
def check_39147acbc030_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立生活垃圾分类考核激励机制，对成绩突出的单位和个人按照有关规定给予表扬或者奖励"⟩
theorem rule_39147acbc030_39 (e : Evidence) :
    review check_39147acbc030_39 e = .differentLevel ↔
    (e check_39147acbc030_39).area = .yes ∧ ∃ k, (e check_39147acbc030_39).category = some k ∧
      k ∉ check_39147acbc030_39.named := other_level_iff check_39147acbc030_39 e
example : tests check_39147acbc030_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十五条（节选）　市、县（区）人民政府应当根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止污染物直接排入饮用水水体。
层级履行核对
-/
def check_bf14dc861168_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止污染物直接排入饮用水水体"⟩
theorem rule_bf14dc861168_25 (e : Evidence) :
    review check_bf14dc861168_25 e = .differentLevel ↔
    (e check_bf14dc861168_25).area = .yes ∧ ∃ k, (e check_bf14dc861168_25).category = some k ∧
      k ∉ check_bf14dc861168_25.named := other_level_iff check_bf14dc861168_25 e
example : tests check_bf14dc861168_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
