import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门应当围绕产业发展制定相关规划和引导政策，培育产业集群，完善产业园区基础设施和公用配套设施建设，建立健全产业集群统筹协调和服务保障机制，促进产业发展和人居环境改善，推进产城融合和新型城镇化建设。
层级履行核对
-/
def check_5098b20a3cfb_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "围绕产业发展制定相关规划和引导政策，培育产业集群，完善产业园区基础设施和公用配套设施建设，建立健全产业集群统筹协调和服务保障机制，促进产业发展和人居环境改善，推进产城融合和新型城镇化建设"⟩
theorem rule_5098b20a3cfb_5 (e : Evidence) :
    review check_5098b20a3cfb_5 e = .differentLevel ↔
    (e check_5098b20a3cfb_5).area = .yes ∧ ∃ k, (e check_5098b20a3cfb_5).category = some k ∧
      k ∉ check_5098b20a3cfb_5.named := other_level_iff check_5098b20a3cfb_5 e
example : tests check_5098b20a3cfb_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当为市场主体信用修复提供支持，帮助市场主体依法修复信用。
层级履行核对
-/
def check_5098b20a3cfb_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "为市场主体信用修复提供支持，帮助市场主体依法修复信用"⟩
theorem rule_5098b20a3cfb_14 (e : Evidence) :
    review check_5098b20a3cfb_14 e = .differentLevel ↔
    (e check_5098b20a3cfb_14).area = .yes ∧ ∃ k, (e check_5098b20a3cfb_14).category = some k ∧
      k ∉ check_5098b20a3cfb_14.named := other_level_iff check_5098b20a3cfb_14 e
example : tests check_5098b20a3cfb_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第五条（节选）　市、县（市、区）人民政府负责传统村落的保护和监督管理工作，将传统村落保护纳入城乡建设总体规划，建立传统村落保护协调机制，加大对传统村落保护的投入和扶持。
层级职责核对
-/
def check_654e8fc2e62e_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "传统村落的保护和监督管理工作，将传统村落保护纳入城乡建设总体规划，建立传统村落保护协调机制，加大对传统村落保护的投入和扶持"⟩
theorem rule_654e8fc2e62e_5 (e : Evidence) :
    review check_654e8fc2e62e_5 e = .differentLevel ↔
    (e check_654e8fc2e62e_5).area = .yes ∧ ∃ k, (e check_654e8fc2e62e_5).category = some k ∧
      k ∉ check_654e8fc2e62e_5.named := other_level_iff check_654e8fc2e62e_5 e
example : tests check_654e8fc2e62e_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十四条（节选）　市、县（市）人民政府应当在北流河流域采取保护天然林、封山育林、营造水源涵养林等措施，加强公益林保护管理，提高公益林质量。
层级履行核对
-/
def check_2494185dbe1c_14 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "在北流河流域采取保护天然林、封山育林、营造水源涵养林等措施，加强公益林保护管理，提高公益林质量"⟩
theorem rule_2494185dbe1c_14 (e : Evidence) :
    review check_2494185dbe1c_14 e = .differentLevel ↔
    (e check_2494185dbe1c_14).area = .yes ∧ ∃ k, (e check_2494185dbe1c_14).category = some k ∧
      k ∉ check_2494185dbe1c_14.named := other_level_iff check_2494185dbe1c_14 e
example : tests check_2494185dbe1c_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第十五条（节选）　市、县（市、区）人民政府应当根据污染减排和水质改善的需要编制南流江水污染防治规划或者工作方案，开展畜禽养殖污染防治、生活污染防治、工业污染防治、农业面源污染治理、河道河岸综合治理等工作。
层级履行核对
-/
def check_1a77aa2fed82_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据污染减排和水质改善的需要编制南流江水污染防治规划或者工作方案，开展畜禽养殖污染防治、生活污染防治、工业污染防治、农业面源污染治理、河道河岸综合治理等工作"⟩
theorem rule_1a77aa2fed82_15 (e : Evidence) :
    review check_1a77aa2fed82_15 e = .differentLevel ↔
    (e check_1a77aa2fed82_15).area = .yes ∧ ∃ k, (e check_1a77aa2fed82_15).category = some k ∧
      k ∉ check_1a77aa2fed82_15.named := other_level_iff check_1a77aa2fed82_15 e
example : tests check_1a77aa2fed82_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当在南流江流域内规划建设与污水集中处理设施运行相配套的污泥处置设施。
层级履行核对
-/
def check_1a77aa2fed82_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在南流江流域内规划建设与污水集中处理设施运行相配套的污泥处置设施"⟩
theorem rule_1a77aa2fed82_32 (e : Evidence) :
    review check_1a77aa2fed82_32 e = .differentLevel ↔
    (e check_1a77aa2fed82_32).area = .yes ∧ ∃ k, (e check_1a77aa2fed82_32).category = some k ∧
      k ∉ check_1a77aa2fed82_32.named := other_level_iff check_1a77aa2fed82_32 e
example : tests check_1a77aa2fed82_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当依托当地优势，鼓励开发多元化体育旅游产品，支持举办龙舟、狮舞、武术等传统文化体育赛事活动，推动体育与文化和旅游的融合发展。
层级履行核对
-/
def check_7fd1e2458ee1_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依托当地优势，鼓励开发多元化体育旅游产品，支持举办龙舟、狮舞、武术等传统文化体育赛事活动，推动体育与文化和旅游的融合发展"⟩
theorem rule_7fd1e2458ee1_20 (e : Evidence) :
    review check_7fd1e2458ee1_20 e = .differentLevel ↔
    (e check_7fd1e2458ee1_20).area = .yes ∧ ∃ k, (e check_7fd1e2458ee1_20).category = some k ∧
      k ∉ check_7fd1e2458ee1_20.named := other_level_iff check_7fd1e2458ee1_20 e
example : tests check_7fd1e2458ee1_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当传承弘扬玉林特色美食文化，鼓励和支持开展美食评选和推介活动，宣传传统美食，研发美食新品种，打造玉林风味美食文化品牌。
层级履行核对
-/
def check_7fd1e2458ee1_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "传承弘扬玉林特色美食文化，鼓励和支持开展美食评选和推介活动，宣传传统美食，研发美食新品种，打造玉林风味美食文化品牌"⟩
theorem rule_7fd1e2458ee1_23 (e : Evidence) :
    review check_7fd1e2458ee1_23 e = .differentLevel ↔
    (e check_7fd1e2458ee1_23).area = .yes ∧ ∃ k, (e check_7fd1e2458ee1_23).category = some k ∧
      k ∉ check_7fd1e2458ee1_23.named := other_level_iff check_7fd1e2458ee1_23 e
example : tests check_7fd1e2458ee1_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第四条（节选）　市、县（市、区）人民政府负责组织实施本行政区域内法治乡村建设促进工作，将法治乡村建设经费列入本级预算。
层级职责核对
-/
def check_64aa5dbb1016_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织实施本行政区域内法治乡村建设促进工作，将法治乡村建设经费列入本级预算"⟩
theorem rule_64aa5dbb1016_4 (e : Evidence) :
    review check_64aa5dbb1016_4 e = .differentLevel ↔
    (e check_64aa5dbb1016_4).area = .yes ∧ ∃ k, (e check_64aa5dbb1016_4).category = some k ∧
      k ∉ check_64aa5dbb1016_4.named := other_level_iff check_64aa5dbb1016_4 e
example : tests check_64aa5dbb1016_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十四条（节选）　县（市、区）人民政府应当推行镇村法律顾问制度。
层级履行核对
-/
def check_64aa5dbb1016_14 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "推行镇村法律顾问制度"⟩
theorem rule_64aa5dbb1016_14 (e : Evidence) :
    review check_64aa5dbb1016_14 e = .differentLevel ↔
    (e check_64aa5dbb1016_14).area = .yes ∧ ∃ k, (e check_64aa5dbb1016_14).category = some k ∧
      k ∉ check_64aa5dbb1016_14.named := other_level_iff check_64aa5dbb1016_14 e
example : tests check_64aa5dbb1016_14 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第三条（节选）　市、县（市、区）人民政府应当采取措施，禁止生产、销售和使用含磷洗涤用品。
层级履行核对
-/
def check_52205bd049f5_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施，禁止生产、销售和使用含磷洗涤用品"⟩
theorem rule_52205bd049f5_3 (e : Evidence) :
    review check_52205bd049f5_3 e = .differentLevel ↔
    (e check_52205bd049f5_3).area = .yes ∧ ∃ k, (e check_52205bd049f5_3).category = some k ∧
      k ∉ check_52205bd049f5_3.named := other_level_iff check_52205bd049f5_3 e
example : tests check_52205bd049f5_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立禁止生产、销售和使用含磷洗涤用品工作的协调联动机制，协调处理禁止生产、销售和使用含磷洗涤用品工作中的重大问题。
层级履行核对
-/
def check_52205bd049f5_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立禁止生产、销售和使用含磷洗涤用品工作的协调联动机制，协调处理禁止生产、销售和使用含磷洗涤用品工作中的重大问题"⟩
theorem rule_52205bd049f5_5 (e : Evidence) :
    review check_52205bd049f5_5 e = .differentLevel ↔
    (e check_52205bd049f5_5).area = .yes ∧ ∃ k, (e check_52205bd049f5_5).category = some k ∧
      k ∉ check_52205bd049f5_5.named := other_level_iff check_52205bd049f5_5 e
example : tests check_52205bd049f5_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第九条（节选）　市、县（市、区）人民政府应当在秸秆全时禁烧区边界设立警示标志。
层级履行核对
-/
def check_3d3bfb6d609e_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在秸秆全时禁烧区边界设立警示标志"⟩
theorem rule_3d3bfb6d609e_9 (e : Evidence) :
    review check_3d3bfb6d609e_9 e = .differentLevel ↔
    (e check_3d3bfb6d609e_9).area = .yes ∧ ∃ k, (e check_3d3bfb6d609e_9).category = some k ∧
      k ∉ check_3d3bfb6d609e_9.named := other_level_iff check_3d3bfb6d609e_9 e
example : tests check_3d3bfb6d609e_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十八条（节选）　市、县（市、区）人民政府应当推广秸秆燃料化循环利用模式，支持企业技术升级，逐步提高秸秆掺烧比重，增加农作物秸秆使用量。
层级履行核对
-/
def check_3d3bfb6d609e_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推广秸秆燃料化循环利用模式，支持企业技术升级，逐步提高秸秆掺烧比重，增加农作物秸秆使用量"⟩
theorem rule_3d3bfb6d609e_18 (e : Evidence) :
    review check_3d3bfb6d609e_18 e = .differentLevel ↔
    (e check_3d3bfb6d609e_18).area = .yes ∧ ∃ k, (e check_3d3bfb6d609e_18).category = some k ∧
      k ∉ check_3d3bfb6d609e_18.named := other_level_iff check_3d3bfb6d609e_18 e
example : tests check_3d3bfb6d609e_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当支持、鼓励个人以及企业、农业经营者和其他社会组织，在本行政区域内建立适宜本地发展的专业化秸秆收集、储存、运输、转化利用体系。
层级履行核对
-/
def check_3d3bfb6d609e_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持、鼓励个人以及企业、农业经营者和其他社会组织，在本行政区域内建立适宜本地发展的专业化秸秆收集、储存、运输、转化利用体系"⟩
theorem rule_3d3bfb6d609e_22 (e : Evidence) :
    review check_3d3bfb6d609e_22 e = .differentLevel ↔
    (e check_3d3bfb6d609e_22).area = .yes ∧ ∃ k, (e check_3d3bfb6d609e_22).category = some k ∧
      k ∉ check_3d3bfb6d609e_22.named := other_level_iff check_3d3bfb6d609e_22 e
example : tests check_3d3bfb6d609e_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
