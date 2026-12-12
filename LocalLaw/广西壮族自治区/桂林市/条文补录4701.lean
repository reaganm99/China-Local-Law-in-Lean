import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十三条（节选）　市、县级人民政府应当优化喀斯特景观资源保护范围内种植业结构与布局，鼓励和支持农林业生产者选用兼有经济价值和景观价值的喀斯特乡土植物，控制和减少容易造成水土流失的经济农林作物的种植。
层级履行核对
-/
def check_1b515a7a18f3_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化喀斯特景观资源保护范围内种植业结构与布局，鼓励和支持农林业生产者选用兼有经济价值和景观价值的喀斯特乡土植物，控制和减少容易造成水土流失的经济农林作物的种植"⟩
theorem rule_1b515a7a18f3_23 (e : Evidence) :
    review check_1b515a7a18f3_23 e = .differentLevel ↔
    (e check_1b515a7a18f3_23).area = .yes ∧ ∃ k, (e check_1b515a7a18f3_23).category = some k ∧
      k ∉ check_1b515a7a18f3_23.named := other_level_iff check_1b515a7a18f3_23 e
example : tests check_1b515a7a18f3_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十六条（节选）　市、县级人民政府应当利用喀斯特景观资源，发展休养、医养等服务产业，推动健康产业与文化旅游产业融合高质量发展。
层级履行核对
-/
def check_1b515a7a18f3_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用喀斯特景观资源，发展休养、医养等服务产业，推动健康产业与文化旅游产业融合高质量发展"⟩
theorem rule_1b515a7a18f3_26 (e : Evidence) :
    review check_1b515a7a18f3_26 e = .differentLevel ↔
    (e check_1b515a7a18f3_26).area = .yes ∧ ∃ k, (e check_1b515a7a18f3_26).category = some k ∧
      k ∉ check_1b515a7a18f3_26.named := other_level_iff check_1b515a7a18f3_26 e
example : tests check_1b515a7a18f3_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第三条（节选）　市、县（市、区）人民政府应当对本行政区机动车船和非道路移动机械排气污染防治工作负责，建立防治工作协调机制和执法联动机制，协调处理污染防治工作中的重大问题；
层级履行核对
-/
def check_8c644459e7ab_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对本行政区机动车船和非道路移动机械排气污染防治工作负责，建立防治工作协调机制和执法联动机制，协调处理污染防治工作中的重大问题"⟩
theorem rule_8c644459e7ab_3 (e : Evidence) :
    review check_8c644459e7ab_3 e = .differentLevel ↔
    (e check_8c644459e7ab_3).area = .yes ∧ ∃ k, (e check_8c644459e7ab_3).category = some k ∧
      k ∉ check_8c644459e7ab_3.named := other_level_iff check_8c644459e7ab_3 e
example : tests check_8c644459e7ab_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十二条（节选）　市人民政府可以根据本行政区域大气环境质量状况和功能区划的要求，划定禁止使用高排放非道路移动机械的区域，并向社会公告。
层级权限核对
-/
def check_8c644459e7ab_22 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据本行政区域大气环境质量状况和功能区划的要求，划定禁止使用高排放非道路移动机械的区域，并向社会公告"⟩
theorem rule_8c644459e7ab_22 (e : Evidence) :
    review check_8c644459e7ab_22 e = .differentLevel ↔
    (e check_8c644459e7ab_22).area = .yes ∧ ∃ k, (e check_8c644459e7ab_22).category = some k ∧
      k ∉ check_8c644459e7ab_22.named := other_level_iff check_8c644459e7ab_22 e
example : tests check_8c644459e7ab_22 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第四条（节选）　市、县级人民政府可以根据需要划定禁止露天开采砂石土矿产资源的其他区域，并予以公布。
层级权限核对
-/
def check_0e38b0e07293_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据需要划定禁止露天开采砂石土矿产资源的其他区域，并予以公布"⟩
theorem rule_0e38b0e07293_4 (e : Evidence) :
    review check_0e38b0e07293_4 e = .differentLevel ↔
    (e check_0e38b0e07293_4).area = .yes ∧ ∃ k, (e check_0e38b0e07293_4).category = some k ∧
      k ∉ check_0e38b0e07293_4.named := other_level_iff check_0e38b0e07293_4 e
example : tests check_0e38b0e07293_4 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十七条（节选）　市、县级人民政府应当依托红军长征湘江战役红色资源发展红色旅游，培育红色资源旅游景区、线路和产品，推进红军长征湘江战役红色资源传承弘扬与旅游融合发展。
层级履行核对
-/
def check_dc4a1faa0598_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托红军长征湘江战役红色资源发展红色旅游，培育红色资源旅游景区、线路和产品，推进红军长征湘江战役红色资源传承弘扬与旅游融合发展"⟩
theorem rule_dc4a1faa0598_17 (e : Evidence) :
    review check_dc4a1faa0598_17 e = .differentLevel ↔
    (e check_dc4a1faa0598_17).area = .yes ∧ ∃ k, (e check_dc4a1faa0598_17).category = some k ∧
      k ∉ check_dc4a1faa0598_17.named := other_level_iff check_dc4a1faa0598_17 e
example : tests check_dc4a1faa0598_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十八条（节选）　市、县级人民政府应当深入挖掘和广泛收集红军长征湘江战役红色资源，加强市际、县际交流合作，共同开展研究、创作、馆际交流、巡展联展、红色旅游，促进协作共享。
层级履行核对
-/
def check_dc4a1faa0598_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深入挖掘和广泛收集红军长征湘江战役红色资源，加强市际、县际交流合作，共同开展研究、创作、馆际交流、巡展联展、红色旅游，促进协作共享"⟩
theorem rule_dc4a1faa0598_18 (e : Evidence) :
    review check_dc4a1faa0598_18 e = .differentLevel ↔
    (e check_dc4a1faa0598_18).area = .yes ∧ ∃ k, (e check_dc4a1faa0598_18).category = some k ∧
      k ∉ check_dc4a1faa0598_18.named := other_level_iff check_dc4a1faa0598_18 e
example : tests check_dc4a1faa0598_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
