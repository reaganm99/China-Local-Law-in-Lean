import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十条（节选）　每五年进行一次，特殊情况可提前或推迟。
条文明列的对象与对应事项
-/
-- 仅译本条五年周期下特殊情况允许调整的两个方向，特殊情况由外部核定。第一项取「特殊情况」这类主体或条件，第二项取「提前」这类对应事项。
def listedPair_9d7d8f4f1e0e_10 (scope item : String) : Bool :=
  (["特殊情况"] : List String).contains scope && (["提前", "推迟"] : List String).contains item
theorem rule_9d7d8f4f1e0e_10 (s i : String) :
    listedPair_9d7d8f4f1e0e_10 s i = true ↔ s ∈ (["特殊情况"] : List String) ∧ i ∈ (["提前", "推迟"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_10 "特殊情况" "提前" = true := by decide
example : listedPair_9d7d8f4f1e0e_10 "特殊情况" "推迟" = true := by decide
example : listedPair_9d7d8f4f1e0e_10 "特殊情况" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_10 "未列对象" "推迟" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十六条（节选）　人民防空工程所需的防护设备应当采用国家定点企业生产的人民防空专用设备，
条文明列的对象与对应事项
-/
-- 仅核对本条规定的采购来源和设备类别，施工要求另计。第一项取「人民防空工程所需的防护设备」这类主体或条件，第二项取「国家定点企业生产的人民防空专用设备」这类对应事项。
def listedPair_9d7d8f4f1e0e_16 (scope item : String) : Bool :=
  (["人民防空工程所需的防护设备"] : List String).contains scope && (["国家定点企业生产的人民防空专用设备"] : List String).contains item
theorem rule_9d7d8f4f1e0e_16 (s i : String) :
    listedPair_9d7d8f4f1e0e_16 s i = true ↔ s ∈ (["人民防空工程所需的防护设备"] : List String) ∧ i ∈ (["国家定点企业生产的人民防空专用设备"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_16 "人民防空工程所需的防护设备" "国家定点企业生产的人民防空专用设备" = true := by decide
example : listedPair_9d7d8f4f1e0e_16 "人民防空工程所需的防护设备" "国家定点企业生产的人民防空专用设备" = true := by decide
example : listedPair_9d7d8f4f1e0e_16 "人民防空工程所需的防护设备" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_16 "未列对象" "国家定点企业生产的人民防空专用设备" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十八条（节选）　（二）工程内部整洁，无渗漏水，空气新鲜，饮水符合卫生要求；
条文明列的对象与对应事项
-/
-- 仅译本条第二项维护卫生要求，外部核实各项是否满足。第一项取「工程内部」这类主体或条件，第二项取「整洁」这类对应事项。
def listedPair_9d7d8f4f1e0e_18 (scope item : String) : Bool :=
  (["工程内部"] : List String).contains scope && (["整洁", "无渗漏水", "空气新鲜", "饮水符合卫生要求"] : List String).contains item
theorem rule_9d7d8f4f1e0e_18 (s i : String) :
    listedPair_9d7d8f4f1e0e_18 s i = true ↔ s ∈ (["工程内部"] : List String) ∧ i ∈ (["整洁", "无渗漏水", "空气新鲜", "饮水符合卫生要求"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_18 "工程内部" "整洁" = true := by decide
example : listedPair_9d7d8f4f1e0e_18 "工程内部" "饮水符合卫生要求" = true := by decide
example : listedPair_9d7d8f4f1e0e_18 "工程内部" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_18 "未列对象" "饮水符合卫生要求" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十一条（节选）　平时由各主管部门组建、培训和管理，
条文明列的对象与对应事项
-/
-- 仅译平时主管部门对群众防空组织的三项职责。第一项取「各主管部门」这类主体或条件，第二项取「组建」这类对应事项。
def listedPair_9d7d8f4f1e0e_31 (scope item : String) : Bool :=
  (["各主管部门"] : List String).contains scope && (["组建", "培训", "管理"] : List String).contains item
theorem rule_9d7d8f4f1e0e_31 (s i : String) :
    listedPair_9d7d8f4f1e0e_31 s i = true ↔ s ∈ (["各主管部门"] : List String) ∧ i ∈ (["组建", "培训", "管理"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_31 "各主管部门" "组建" = true := by decide
example : listedPair_9d7d8f4f1e0e_31 "各主管部门" "管理" = true := by decide
example : listedPair_9d7d8f4f1e0e_31 "各主管部门" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_31 "未列对象" "管理" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十三条（节选）　群众防空组织战时的主要任务是消除空袭后果，减少损失，保护人民生命财产安全，恢复城市生产、生活秩序，稳定社会等。
条文明列的对象与对应事项
-/
-- 仅译本条列举的战时民生与社会秩序任务。第一项取「群众防空组织」这类主体或条件，第二项取「保护人民生命财产安全」这类对应事项。
def listedPair_9d7d8f4f1e0e_33 (scope item : String) : Bool :=
  (["群众防空组织"] : List String).contains scope && (["保护人民生命财产安全", "恢复城市生产、生活秩序", "稳定社会"] : List String).contains item
theorem rule_9d7d8f4f1e0e_33 (s i : String) :
    listedPair_9d7d8f4f1e0e_33 s i = true ↔ s ∈ (["群众防空组织"] : List String) ∧ i ∈ (["保护人民生命财产安全", "恢复城市生产、生活秩序", "稳定社会"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_33 "群众防空组织" "保护人民生命财产安全" = true := by decide
example : listedPair_9d7d8f4f1e0e_33 "群众防空组织" "稳定社会" = true := by decide
example : listedPair_9d7d8f4f1e0e_33 "群众防空组织" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_33 "未列对象" "稳定社会" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十二条（节选）　矿山企业应当建立爆破管理制度。
条文明列的对象与对应事项
-/
-- 仅核对矿山企业须建立管理制度的义务。第一项取「矿山企业」这类主体或条件，第二项取「建立爆破管理制度」这类对应事项。
def listedPair_0e915245e41b_22 (scope item : String) : Bool :=
  (["矿山企业"] : List String).contains scope && (["建立爆破管理制度"] : List String).contains item
theorem rule_0e915245e41b_22 (s i : String) :
    listedPair_0e915245e41b_22 s i = true ↔ s ∈ (["矿山企业"] : List String) ∧ i ∈ (["建立爆破管理制度"] : List String) := by
  simp only [listedPair_0e915245e41b_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e915245e41b_22 "矿山企业" "建立爆破管理制度" = true := by decide
example : listedPair_0e915245e41b_22 "矿山企业" "建立爆破管理制度" = true := by decide
example : listedPair_0e915245e41b_22 "矿山企业" "未列事项" = false := by decide
example : listedPair_0e915245e41b_22 "未列对象" "建立爆破管理制度" = false := by decide

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十条（节选）　（四）排放废水、废气、废渣和其他污染物；
条文明列的对象与对应事项
-/
-- 仅译岩画保护范围和建设控制地带内第四项禁止排放的三种污染物，其他污染物另计。第一项取「排放」这类主体或条件，第二项取「废水」这类对应事项。
def listedPair_67b64eb1b442_20 (scope item : String) : Bool :=
  (["排放"] : List String).contains scope && (["废水", "废气", "废渣"] : List String).contains item
theorem rule_67b64eb1b442_20 (s i : String) :
    listedPair_67b64eb1b442_20 s i = true ↔ s ∈ (["排放"] : List String) ∧ i ∈ (["废水", "废气", "废渣"] : List String) := by
  simp only [listedPair_67b64eb1b442_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_67b64eb1b442_20 "排放" "废水" = true := by decide
example : listedPair_67b64eb1b442_20 "排放" "废渣" = true := by decide
example : listedPair_67b64eb1b442_20 "排放" "未列事项" = false := by decide
example : listedPair_67b64eb1b442_20 "未列对象" "废渣" = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第三十一条（节选）　烟花爆竹经营，包括批发、零售及临时零售。
条文明列的对象与对应事项
-/
-- 仅译本条第二句的经营活动分类。第一项取「烟花爆竹经营」这类主体或条件，第二项取「批发」这类对应事项。
def listedPair_26f009961dfc_31 (scope item : String) : Bool :=
  (["烟花爆竹经营"] : List String).contains scope && (["批发", "零售", "临时零售"] : List String).contains item
theorem rule_26f009961dfc_31 (s i : String) :
    listedPair_26f009961dfc_31 s i = true ↔ s ∈ (["烟花爆竹经营"] : List String) ∧ i ∈ (["批发", "零售", "临时零售"] : List String) := by
  simp only [listedPair_26f009961dfc_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26f009961dfc_31 "烟花爆竹经营" "批发" = true := by decide
example : listedPair_26f009961dfc_31 "烟花爆竹经营" "临时零售" = true := by decide
example : listedPair_26f009961dfc_31 "烟花爆竹经营" "未列事项" = false := by decide
example : listedPair_26f009961dfc_31 "未列对象" "临时零售" = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十二条（节选）　禁止在食品、饮料中掺入、添加罂粟壳、罂粟籽、罂粟苗等毒品原植物。
条文明列的对象与对应事项
-/
-- 仅在所涉物品已确认属于原条款指明的禁加物品时核对食品饮料禁令，不外推至其他物品。第一项取「食品」这类主体或条件，第二项取「掺入」这类对应事项。
def listedPair_031f7a523a6c_12 (scope item : String) : Bool :=
  (["食品", "饮料"] : List String).contains scope && (["掺入", "添加"] : List String).contains item
theorem rule_031f7a523a6c_12 (s i : String) :
    listedPair_031f7a523a6c_12 s i = true ↔ s ∈ (["食品", "饮料"] : List String) ∧ i ∈ (["掺入", "添加"] : List String) := by
  simp only [listedPair_031f7a523a6c_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_031f7a523a6c_12 "食品" "掺入" = true := by decide
example : listedPair_031f7a523a6c_12 "饮料" "添加" = true := by decide
example : listedPair_031f7a523a6c_12 "食品" "未列事项" = false := by decide
example : listedPair_031f7a523a6c_12 "未列对象" "添加" = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十二条（节选）　接种单位接种疫苗应当遵守预防接种工作规范和接种方案，并在其接种场所的显著位置公示第一类疫苗的品种和接种方法。
条文明列的对象与对应事项
-/
-- 仅核对接种单位须在接种场所显著位置公示的两类信息，限第一类疫苗，不涉及如何接种。第一项取「接种单位」这类主体或条件，第二项取「第一类疫苗的品种」这类对应事项。
def listedPair_e7c441122edf_12 (scope item : String) : Bool :=
  (["接种单位"] : List String).contains scope && (["第一类疫苗的品种", "接种方法"] : List String).contains item
theorem rule_e7c441122edf_12 (s i : String) :
    listedPair_e7c441122edf_12 s i = true ↔ s ∈ (["接种单位"] : List String) ∧ i ∈ (["第一类疫苗的品种", "接种方法"] : List String) := by
  simp only [listedPair_e7c441122edf_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e7c441122edf_12 "接种单位" "第一类疫苗的品种" = true := by decide
example : listedPair_e7c441122edf_12 "接种单位" "接种方法" = true := by decide
example : listedPair_e7c441122edf_12 "接种单位" "未列事项" = false := by decide
example : listedPair_e7c441122edf_12 "未列对象" "接种方法" = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十九条（节选）　（一）国家免疫规划，是指按照国家或者自治区确定的疫苗品种、免疫程序或者接种方案，在人群中有计划地进行预防接种，
条文明列的对象与对应事项
-/
-- 只核对国家免疫规划定义中所列确定主体与事项，具体内容另核。第一项取「国家」这类主体或条件，第二项取「疫苗品种」这类对应事项。
def listedPair_e7c441122edf_49 (scope item : String) : Bool :=
  (["国家", "自治区"] : List String).contains scope && (["疫苗品种", "免疫程序", "接种方案"] : List String).contains item
theorem rule_e7c441122edf_49 (s i : String) :
    listedPair_e7c441122edf_49 s i = true ↔ s ∈ (["国家", "自治区"] : List String) ∧ i ∈ (["疫苗品种", "免疫程序", "接种方案"] : List String) := by
  simp only [listedPair_e7c441122edf_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e7c441122edf_49 "国家" "疫苗品种" = true := by decide
example : listedPair_e7c441122edf_49 "自治区" "接种方案" = true := by decide
example : listedPair_e7c441122edf_49 "国家" "未列事项" = false := by decide
example : listedPair_e7c441122edf_49 "未列对象" "接种方案" = false := by decide

end LocalLaw.Supplement
