import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十三条（节选）　自贸试验区应当依托国际航空网络和文化旅游优势,吸引国际高端医疗企业和研发机构集聚，以健康检查、慢病治疗康复、中医养生保健、整形美容、先进医疗技术研发和孵化为重点,培育康复、健身、养生与休闲旅游融合发展新业态。
地方制度、责任单位和适用事项
-/
-- 依托国际航空网络和文旅优势吸引集聚的对象。第一项取「自贸试验区」这类主体或条件，第二项取「国际高端医疗企业」这类对应事项。
def listedPair_47349151b751_43 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["国际高端医疗企业", "研发机构"] : List String).contains item
theorem rule_47349151b751_43 (s i : String) :
    listedPair_47349151b751_43 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["国际高端医疗企业", "研发机构"] : List String) := by
  simp only [listedPair_47349151b751_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_47349151b751_43 "自贸试验区" "国际高端医疗企业" = true := by decide
example : listedPair_47349151b751_43 "自贸试验区" "研发机构" = true := by decide
example : listedPair_47349151b751_43 "自贸试验区" "未列事项" = false := by decide
example : listedPair_47349151b751_43 "未列对象" "研发机构" = false := by decide

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十八条（节选）　中原农谷应当引育种业领域高端人才，依托国家、省级重大人才项目，加快引进和培育一批国际学术前沿的科学家、学科领军人才和创新团队；
地方制度、责任单位和适用事项
-/
-- 引育种业高端人才所依托的重大人才项目层级。第一项取「中原农谷」这类主体或条件，第二项取「国家」这类对应事项。
def listedPair_1fe9cc259ca2_18 (scope item : String) : Bool :=
  (["中原农谷"] : List String).contains scope && (["国家", "省级"] : List String).contains item
theorem rule_1fe9cc259ca2_18 (s i : String) :
    listedPair_1fe9cc259ca2_18 s i = true ↔ s ∈ (["中原农谷"] : List String) ∧ i ∈ (["国家", "省级"] : List String) := by
  simp only [listedPair_1fe9cc259ca2_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1fe9cc259ca2_18 "中原农谷" "国家" = true := by decide
example : listedPair_1fe9cc259ca2_18 "中原农谷" "省级" = true := by decide
example : listedPair_1fe9cc259ca2_18 "中原农谷" "未列事项" = false := by decide
example : listedPair_1fe9cc259ca2_18 "未列对象" "省级" = false := by decide

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第一条（节选）　为了健全我省乡、民族乡、镇（以下简称"乡镇"）人民代表大会制度，充分发挥基层国家权力机关的作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。
地方制度、责任单位和适用事项
-/
-- 省内人大制度规定中的简称范围。第一项取「乡镇」这类主体或条件，第二项取「乡」这类对应事项。
def listedPair_5e05bcc8fbce_1 (scope item : String) : Bool :=
  (["乡镇"] : List String).contains scope && (["乡", "民族乡", "镇"] : List String).contains item
theorem rule_5e05bcc8fbce_1 (s i : String) :
    listedPair_5e05bcc8fbce_1 s i = true ↔ s ∈ (["乡镇"] : List String) ∧ i ∈ (["乡", "民族乡", "镇"] : List String) := by
  simp only [listedPair_5e05bcc8fbce_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5e05bcc8fbce_1 "乡镇" "乡" = true := by decide
example : listedPair_5e05bcc8fbce_1 "乡镇" "镇" = true := by decide
example : listedPair_5e05bcc8fbce_1 "乡镇" "未列事项" = false := by decide
example : listedPair_5e05bcc8fbce_1 "未列对象" "镇" = false := by decide

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第三条（节选）　代表提出建议、批评和意见，是执行代表职务，反映人民群众的意见和要求，参加管理国家事务、管理经济和文化事业、管理社会事务的重要形式。
地方制度、责任单位和适用事项
-/
-- 提出所列事项属于执行代表职务。第一项取「代表」这类主体或条件，第二项取「建议」这类对应事项。
def listedPair_399f28a2a29b_3 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["建议", "批评", "意见"] : List String).contains item
theorem rule_399f28a2a29b_3 (s i : String) :
    listedPair_399f28a2a29b_3 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["建议", "批评", "意见"] : List String) := by
  simp only [listedPair_399f28a2a29b_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_399f28a2a29b_3 "代表" "建议" = true := by decide
example : listedPair_399f28a2a29b_3 "代表" "意见" = true := by decide
example : listedPair_399f28a2a29b_3 "代表" "未列事项" = false := by decide
example : listedPair_399f28a2a29b_3 "未列对象" "意见" = false := by decide

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十四条（节选）　本办法各市、县（市、区）人大常委会，乡、民族乡、镇人大主席团可参照执行。
地方制度、责任单位和适用事项
-/
-- 核对可参照执行本办法的基层层级及机构。第一项取「乡」这类主体或条件，第二项取「人大主席团」这类对应事项。
def listedPair_a88871655d06_14 (scope item : String) : Bool :=
  (["乡", "民族乡", "镇"] : List String).contains scope && (["人大主席团"] : List String).contains item
theorem rule_a88871655d06_14 (s i : String) :
    listedPair_a88871655d06_14 s i = true ↔ s ∈ (["乡", "民族乡", "镇"] : List String) ∧ i ∈ (["人大主席团"] : List String) := by
  simp only [listedPair_a88871655d06_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a88871655d06_14 "乡" "人大主席团" = true := by decide
example : listedPair_a88871655d06_14 "镇" "人大主席团" = true := by decide
example : listedPair_a88871655d06_14 "乡" "未列事项" = false := by decide
example : listedPair_a88871655d06_14 "未列对象" "人大主席团" = false := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十二条（节选）　工资集体协商一般采用协商会议的形式。
地方制度、责任单位和适用事项
-/
-- 一般采用的形式，不排除其他形式。第一项取「工资集体协商」这类主体或条件，第二项取「协商会议」这类对应事项。
def listedPair_1cd99d1303c2_22 (scope item : String) : Bool :=
  (["工资集体协商"] : List String).contains scope && (["协商会议"] : List String).contains item
theorem rule_1cd99d1303c2_22 (s i : String) :
    listedPair_1cd99d1303c2_22 s i = true ↔ s ∈ (["工资集体协商"] : List String) ∧ i ∈ (["协商会议"] : List String) := by
  simp only [listedPair_1cd99d1303c2_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1cd99d1303c2_22 "工资集体协商" "协商会议" = true := by decide
example : listedPair_1cd99d1303c2_22 "工资集体协商" "协商会议" = true := by decide
example : listedPair_1cd99d1303c2_22 "工资集体协商" "未列事项" = false := by decide
example : listedPair_1cd99d1303c2_22 "未列对象" "协商会议" = false := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三条（节选）　公路分为国家干线公路（以下简称国道），省级干线公路（以下简称省道），县道、乡道、村道。
地方制度、责任单位和适用事项
-/
-- 法定道路分类。第一项取「公路」这类主体或条件，第二项取「国家干线公路」这类对应事项。
def listedPair_23b4da955db5_3 (scope item : String) : Bool :=
  (["公路"] : List String).contains scope && (["国家干线公路", "省级干线公路", "县道", "乡道", "村道"] : List String).contains item
theorem rule_23b4da955db5_3 (s i : String) :
    listedPair_23b4da955db5_3 s i = true ↔ s ∈ (["公路"] : List String) ∧ i ∈ (["国家干线公路", "省级干线公路", "县道", "乡道", "村道"] : List String) := by
  simp only [listedPair_23b4da955db5_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_23b4da955db5_3 "公路" "国家干线公路" = true := by decide
example : listedPair_23b4da955db5_3 "公路" "村道" = true := by decide
example : listedPair_23b4da955db5_3 "公路" "未列事项" = false := by decide
example : listedPair_23b4da955db5_3 "未列对象" "村道" = false := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第四十一条（节选）　高速公路的管理办法，另行规定。
地方制度、责任单位和适用事项
-/
-- 该类道路管理办法的制定安排。第一项取「高速公路」这类主体或条件，第二项取「另行规定」这类对应事项。
def listedPair_23b4da955db5_41 (scope item : String) : Bool :=
  (["高速公路"] : List String).contains scope && (["另行规定"] : List String).contains item
theorem rule_23b4da955db5_41 (s i : String) :
    listedPair_23b4da955db5_41 s i = true ↔ s ∈ (["高速公路"] : List String) ∧ i ∈ (["另行规定"] : List String) := by
  simp only [listedPair_23b4da955db5_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_23b4da955db5_41 "高速公路" "另行规定" = true := by decide
example : listedPair_23b4da955db5_41 "高速公路" "另行规定" = true := by decide
example : listedPair_23b4da955db5_41 "高速公路" "未列事项" = false := by decide
example : listedPair_23b4da955db5_41 "未列对象" "另行规定" = false := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第九条（节选）　省医学科学院设立理事会，实行理事会决策下的院长负责制，采用以研究院所、创新平台、附属医院和基金会等为主体的运行模式。
地方制度、责任单位和适用事项
-/
-- 前者为决策安排，后者为其下的治理制度。第一项取「省医学科学院」这类主体或条件，第二项取「理事会决策」这类对应事项。
def listedPair_724feb0f9d73_9 (scope item : String) : Bool :=
  (["省医学科学院"] : List String).contains scope && (["理事会决策", "院长负责制"] : List String).contains item
theorem rule_724feb0f9d73_9 (s i : String) :
    listedPair_724feb0f9d73_9 s i = true ↔ s ∈ (["省医学科学院"] : List String) ∧ i ∈ (["理事会决策", "院长负责制"] : List String) := by
  simp only [listedPair_724feb0f9d73_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_724feb0f9d73_9 "省医学科学院" "理事会决策" = true := by decide
example : listedPair_724feb0f9d73_9 "省医学科学院" "院长负责制" = true := by decide
example : listedPair_724feb0f9d73_9 "省医学科学院" "未列事项" = false := by decide
example : listedPair_724feb0f9d73_9 "未列对象" "院长负责制" = false := by decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第三条（节选）　代表视察采取集中视察、专题视察、持证视察等形式进行。
地方制度、责任单位和适用事项
-/
-- 视察的可用形式。第一项取「代表视察」这类主体或条件，第二项取「集中视察」这类对应事项。
def listedPair_79487aff9e8d_3 (scope item : String) : Bool :=
  (["代表视察"] : List String).contains scope && (["集中视察", "专题视察", "持证视察"] : List String).contains item
theorem rule_79487aff9e8d_3 (s i : String) :
    listedPair_79487aff9e8d_3 s i = true ↔ s ∈ (["代表视察"] : List String) ∧ i ∈ (["集中视察", "专题视察", "持证视察"] : List String) := by
  simp only [listedPair_79487aff9e8d_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_79487aff9e8d_3 "代表视察" "集中视察" = true := by decide
example : listedPair_79487aff9e8d_3 "代表视察" "持证视察" = true := by decide
example : listedPair_79487aff9e8d_3 "代表视察" "未列事项" = false := by decide
example : listedPair_79487aff9e8d_3 "未列对象" "持证视察" = false := by decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十一条（节选）　代表视察时，被视察单位应认真接待，如实汇报情况，回答代表提出的问题。
地方制度、责任单位和适用事项
-/
-- 代表视察时的并列职责。第一项取「被视察单位」这类主体或条件，第二项取「认真接待」这类对应事项。
def listedPair_79487aff9e8d_21 (scope item : String) : Bool :=
  (["被视察单位"] : List String).contains scope && (["认真接待", "如实汇报情况", "回答代表提出的问题"] : List String).contains item
theorem rule_79487aff9e8d_21 (s i : String) :
    listedPair_79487aff9e8d_21 s i = true ↔ s ∈ (["被视察单位"] : List String) ∧ i ∈ (["认真接待", "如实汇报情况", "回答代表提出的问题"] : List String) := by
  simp only [listedPair_79487aff9e8d_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_79487aff9e8d_21 "被视察单位" "认真接待" = true := by decide
example : listedPair_79487aff9e8d_21 "被视察单位" "回答代表提出的问题" = true := by decide
example : listedPair_79487aff9e8d_21 "被视察单位" "未列事项" = false := by decide
example : listedPair_79487aff9e8d_21 "未列对象" "回答代表提出的问题" = false := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五条（节选）　出让和转让土地使用权不含地下资源、埋藏物和市政公用设施。
地方制度、责任单位和适用事项
-/
-- 两类土地使用权交易均不包含的对象。第一项取「出让」这类主体或条件，第二项取「地下资源」这类对应事项。
def listedPair_169e13b00238_5 (scope item : String) : Bool :=
  (["出让", "转让"] : List String).contains scope && (["地下资源", "埋藏物", "市政公用设施"] : List String).contains item
theorem rule_169e13b00238_5 (s i : String) :
    listedPair_169e13b00238_5 s i = true ↔ s ∈ (["出让", "转让"] : List String) ∧ i ∈ (["地下资源", "埋藏物", "市政公用设施"] : List String) := by
  simp only [listedPair_169e13b00238_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_169e13b00238_5 "出让" "地下资源" = true := by decide
example : listedPair_169e13b00238_5 "转让" "市政公用设施" = true := by decide
example : listedPair_169e13b00238_5 "出让" "未列事项" = false := by decide
example : listedPair_169e13b00238_5 "未列对象" "市政公用设施" = false := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十七条（节选）　土地使用权抵押的，地上建筑物、其他附着物随之抵押。
地方制度、责任单位和适用事项
-/
-- 首句随之抵押的对象。第一项取「土地使用权抵押」这类主体或条件，第二项取「地上建筑物」这类对应事项。
def listedPair_169e13b00238_37 (scope item : String) : Bool :=
  (["土地使用权抵押"] : List String).contains scope && (["地上建筑物", "其他附着物"] : List String).contains item
theorem rule_169e13b00238_37 (s i : String) :
    listedPair_169e13b00238_37 s i = true ↔ s ∈ (["土地使用权抵押"] : List String) ∧ i ∈ (["地上建筑物", "其他附着物"] : List String) := by
  simp only [listedPair_169e13b00238_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_169e13b00238_37 "土地使用权抵押" "地上建筑物" = true := by decide
example : listedPair_169e13b00238_37 "土地使用权抵押" "其他附着物" = true := by decide
example : listedPair_169e13b00238_37 "土地使用权抵押" "未列事项" = false := by decide
example : listedPair_169e13b00238_37 "未列对象" "其他附着物" = false := by decide

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二十条（节选）　乡、村、组集体经济组织从其举办企业的以工补农、建农的资金中提取一定数额用于本乡、本村、本组农业技术推广的投入。
地方制度、责任单位和适用事项
-/
-- 相应集体经济组织从规定资金中提取的本地投入用途。第一项取「乡」这类主体或条件，第二项取「农业技术推广」这类对应事项。
def listedPair_961dcc051eac_20 (scope item : String) : Bool :=
  (["乡", "村", "组"] : List String).contains scope && (["农业技术推广"] : List String).contains item
theorem rule_961dcc051eac_20 (s i : String) :
    listedPair_961dcc051eac_20 s i = true ↔ s ∈ (["乡", "村", "组"] : List String) ∧ i ∈ (["农业技术推广"] : List String) := by
  simp only [listedPair_961dcc051eac_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_961dcc051eac_20 "乡" "农业技术推广" = true := by decide
example : listedPair_961dcc051eac_20 "组" "农业技术推广" = true := by decide
example : listedPair_961dcc051eac_20 "乡" "未列事项" = false := by decide
example : listedPair_961dcc051eac_20 "未列对象" "农业技术推广" = false := by decide

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四条（节选）　国家和社会对伤残军人、因公致残人员以及其他为维护国家和人民利益致残的人员实行特别保障，给予优待和抚恤。
地方制度、责任单位和适用事项
-/
-- 国家和社会给予的特别保障。第一项取「伤残军人」这类主体或条件，第二项取「优待」这类对应事项。
def listedPair_69a281abd2c7_4 (scope item : String) : Bool :=
  (["伤残军人", "因公致残人员", "其他为维护国家和人民利益致残的人员"] : List String).contains scope && (["优待", "抚恤"] : List String).contains item
theorem rule_69a281abd2c7_4 (s i : String) :
    listedPair_69a281abd2c7_4 s i = true ↔ s ∈ (["伤残军人", "因公致残人员", "其他为维护国家和人民利益致残的人员"] : List String) ∧ i ∈ (["优待", "抚恤"] : List String) := by
  simp only [listedPair_69a281abd2c7_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_69a281abd2c7_4 "伤残军人" "优待" = true := by decide
example : listedPair_69a281abd2c7_4 "其他为维护国家和人民利益致残的人员" "抚恤" = true := by decide
example : listedPair_69a281abd2c7_4 "伤残军人" "未列事项" = false := by decide
example : listedPair_69a281abd2c7_4 "未列对象" "抚恤" = false := by decide

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十条（节选）　生产建设项目在建设过程中发生的水土流失防治费用，从基本建设投资中列支；
地方制度、责任单位和适用事项
-/
-- 生产建设项目水土流失防治费用列支。第一项取「建设过程中」这类主体或条件，第二项取「基本建设投资」这类对应事项。
def listedPair_2b68b592b27e_30 (scope item : String) : Bool :=
  (["建设过程中"] : List String).contains scope && (["基本建设投资"] : List String).contains item
theorem rule_2b68b592b27e_30 (s i : String) :
    listedPair_2b68b592b27e_30 s i = true ↔ s ∈ (["建设过程中"] : List String) ∧ i ∈ (["基本建设投资"] : List String) := by
  simp only [listedPair_2b68b592b27e_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2b68b592b27e_30 "建设过程中" "基本建设投资" = true := by decide
example : listedPair_2b68b592b27e_30 "建设过程中" "基本建设投资" = true := by decide
example : listedPair_2b68b592b27e_30 "建设过程中" "未列事项" = false := by decide
example : listedPair_2b68b592b27e_30 "未列对象" "基本建设投资" = false := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十一条（节选）　培育和发展矿产资源中介服务组织。
地方制度、责任单位和适用事项
-/
-- 政策支持的发展事项。第一项取「矿产资源中介服务组织」这类主体或条件，第二项取「培育」这类对应事项。
def listedPair_82a48a07c49f_51 (scope item : String) : Bool :=
  (["矿产资源中介服务组织"] : List String).contains scope && (["培育", "发展"] : List String).contains item
theorem rule_82a48a07c49f_51 (s i : String) :
    listedPair_82a48a07c49f_51 s i = true ↔ s ∈ (["矿产资源中介服务组织"] : List String) ∧ i ∈ (["培育", "发展"] : List String) := by
  simp only [listedPair_82a48a07c49f_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_82a48a07c49f_51 "矿产资源中介服务组织" "培育" = true := by decide
example : listedPair_82a48a07c49f_51 "矿产资源中介服务组织" "发展" = true := by decide
example : listedPair_82a48a07c49f_51 "矿产资源中介服务组织" "未列事项" = false := by decide
example : listedPair_82a48a07c49f_51 "未列对象" "发展" = false := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十六条（节选）　农村广播电视覆盖网络的建设由县、乡、村三级负责，采取卫星接收、无线转播、有线广播、有线电视等多种技术手段，逐步扩大农村广播电视覆盖面。
地方制度、责任单位和适用事项
-/
-- 负责建设的三个层级。第一项取「县」这类主体或条件，第二项取「农村广播电视覆盖网络」这类对应事项。
def listedPair_ea0cb3dc4372_26 (scope item : String) : Bool :=
  (["县", "乡", "村"] : List String).contains scope && (["农村广播电视覆盖网络"] : List String).contains item
theorem rule_ea0cb3dc4372_26 (s i : String) :
    listedPair_ea0cb3dc4372_26 s i = true ↔ s ∈ (["县", "乡", "村"] : List String) ∧ i ∈ (["农村广播电视覆盖网络"] : List String) := by
  simp only [listedPair_ea0cb3dc4372_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea0cb3dc4372_26 "县" "农村广播电视覆盖网络" = true := by decide
example : listedPair_ea0cb3dc4372_26 "村" "农村广播电视覆盖网络" = true := by decide
example : listedPair_ea0cb3dc4372_26 "县" "未列事项" = false := by decide
example : listedPair_ea0cb3dc4372_26 "未列对象" "农村广播电视覆盖网络" = false := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十一条（节选）　本条例关于施工许可、建筑施工企业资质审查和建筑工程发包、承包、禁止转包，以及建筑工程监理、建筑工程安全和质量管理的规定，同时适用于其他专业建筑工程的建筑活动。
地方制度、责任单位和适用事项
-/
-- 相关规定扩展适用的建筑活动。第一项取「施工许可」这类主体或条件，第二项取「其他专业建筑工程」这类对应事项。
def listedPair_7e283fb819b8_61 (scope item : String) : Bool :=
  (["施工许可", "建筑施工企业资质审查", "禁止转包", "建筑工程监理", "建筑工程安全和质量管理"] : List String).contains scope && (["其他专业建筑工程"] : List String).contains item
theorem rule_7e283fb819b8_61 (s i : String) :
    listedPair_7e283fb819b8_61 s i = true ↔ s ∈ (["施工许可", "建筑施工企业资质审查", "禁止转包", "建筑工程监理", "建筑工程安全和质量管理"] : List String) ∧ i ∈ (["其他专业建筑工程"] : List String) := by
  simp only [listedPair_7e283fb819b8_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7e283fb819b8_61 "施工许可" "其他专业建筑工程" = true := by decide
example : listedPair_7e283fb819b8_61 "建筑工程安全和质量管理" "其他专业建筑工程" = true := by decide
example : listedPair_7e283fb819b8_61 "施工许可" "未列事项" = false := by decide
example : listedPair_7e283fb819b8_61 "未列对象" "其他专业建筑工程" = false := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十三条（节选）　志愿服务的范围主要包括扶贫济困、扶老救孤、恤病助残、应急救援、环境保护、文化体育、法律援助、助医助学、拥军优属、治安防范、科普宣传、乡风文明、社区服务、心理咨询、文明劝导和大型赛会等社会公益服务。
地方制度、责任单位和适用事项
-/
-- 主要范围的部分明列项目。第一项取「志愿服务」这类主体或条件，第二项取「扶贫济困」这类对应事项。
def listedPair_e57ef731a3a7_23 (scope item : String) : Bool :=
  (["志愿服务"] : List String).contains scope && (["扶贫济困", "扶老救孤", "恤病助残", "应急救援", "环境保护", "文化体育", "法律援助", "助医助学"] : List String).contains item
theorem rule_e57ef731a3a7_23 (s i : String) :
    listedPair_e57ef731a3a7_23 s i = true ↔ s ∈ (["志愿服务"] : List String) ∧ i ∈ (["扶贫济困", "扶老救孤", "恤病助残", "应急救援", "环境保护", "文化体育", "法律援助", "助医助学"] : List String) := by
  simp only [listedPair_e57ef731a3a7_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e57ef731a3a7_23 "志愿服务" "扶贫济困" = true := by decide
example : listedPair_e57ef731a3a7_23 "志愿服务" "助医助学" = true := by decide
example : listedPair_e57ef731a3a7_23 "志愿服务" "未列事项" = false := by decide
example : listedPair_e57ef731a3a7_23 "未列对象" "助医助学" = false := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十七条（节选）　倡导为他人提供必要的帮助或者救助，鼓励具备急救技能的公民，对需要急救的人员实施紧急现场救护。
地方制度、责任单位和适用事项
-/
-- 鼓励现场救护中的主体和对象，非一般强制义务。第一项取「具备急救技能的公民」这类主体或条件，第二项取「需要急救的人员」这类对应事项。
def listedPair_ac54bbdeaf28_27 (scope item : String) : Bool :=
  (["具备急救技能的公民"] : List String).contains scope && (["需要急救的人员"] : List String).contains item
theorem rule_ac54bbdeaf28_27 (s i : String) :
    listedPair_ac54bbdeaf28_27 s i = true ↔ s ∈ (["具备急救技能的公民"] : List String) ∧ i ∈ (["需要急救的人员"] : List String) := by
  simp only [listedPair_ac54bbdeaf28_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ac54bbdeaf28_27 "具备急救技能的公民" "需要急救的人员" = true := by decide
example : listedPair_ac54bbdeaf28_27 "具备急救技能的公民" "需要急救的人员" = true := by decide
example : listedPair_ac54bbdeaf28_27 "具备急救技能的公民" "未列事项" = false := by decide
example : listedPair_ac54bbdeaf28_27 "未列对象" "需要急救的人员" = false := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第九条（节选）　暂住证为持证人在暂住地合法居住的有效证件。
地方制度、责任单位和适用事项
-/
-- 限持证人在暂住地的证明用途。第一项取「暂住证」这类主体或条件，第二项取「暂住地合法居住」这类对应事项。
def listedPair_97a24fc89460_9 (scope item : String) : Bool :=
  (["暂住证"] : List String).contains scope && (["暂住地合法居住"] : List String).contains item
theorem rule_97a24fc89460_9 (s i : String) :
    listedPair_97a24fc89460_9 s i = true ↔ s ∈ (["暂住证"] : List String) ∧ i ∈ (["暂住地合法居住"] : List String) := by
  simp only [listedPair_97a24fc89460_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_97a24fc89460_9 "暂住证" "暂住地合法居住" = true := by decide
example : listedPair_97a24fc89460_9 "暂住证" "暂住地合法居住" = true := by decide
example : listedPair_97a24fc89460_9 "暂住证" "未列事项" = false := by decide
example : listedPair_97a24fc89460_9 "未列对象" "暂住地合法居住" = false := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第七条（节选）　森林、林木、林地的经营单位和个人，在其经营范围内承担森林防灭火责任。
地方制度、责任单位和适用事项
-/
-- 经营单位和个人在其经营范围内承担的责任。第一项取「森林」这类主体或条件，第二项取「森林防灭火责任」这类对应事项。
def listedPair_af5eaa2da33e_7 (scope item : String) : Bool :=
  (["森林", "林木", "林地"] : List String).contains scope && (["森林防灭火责任"] : List String).contains item
theorem rule_af5eaa2da33e_7 (s i : String) :
    listedPair_af5eaa2da33e_7 s i = true ↔ s ∈ (["森林", "林木", "林地"] : List String) ∧ i ∈ (["森林防灭火责任"] : List String) := by
  simp only [listedPair_af5eaa2da33e_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af5eaa2da33e_7 "森林" "森林防灭火责任" = true := by decide
example : listedPair_af5eaa2da33e_7 "林地" "森林防灭火责任" = true := by decide
example : listedPair_af5eaa2da33e_7 "森林" "未列事项" = false := by decide
example : listedPair_af5eaa2da33e_7 "未列对象" "森林防灭火责任" = false := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十八条（节选）　森林高火险期内，严禁在林区及其边缘吸烟、野炊、烧荒、燃放烟花爆竹、销售燃放孔明灯、上坟烧纸、祭祀送灯、使用明火照明等一切野外用火。
地方制度、责任单位和适用事项
-/
-- 限森林高火险期严禁实施的部分行为。第一项取「林区」这类主体或条件，第二项取「吸烟」这类对应事项。
def listedPair_af5eaa2da33e_28 (scope item : String) : Bool :=
  (["林区", "边缘"] : List String).contains scope && (["吸烟", "野炊", "烧荒", "上坟烧纸"] : List String).contains item
theorem rule_af5eaa2da33e_28 (s i : String) :
    listedPair_af5eaa2da33e_28 s i = true ↔ s ∈ (["林区", "边缘"] : List String) ∧ i ∈ (["吸烟", "野炊", "烧荒", "上坟烧纸"] : List String) := by
  simp only [listedPair_af5eaa2da33e_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af5eaa2da33e_28 "林区" "吸烟" = true := by decide
example : listedPair_af5eaa2da33e_28 "边缘" "上坟烧纸" = true := by decide
example : listedPair_af5eaa2da33e_28 "林区" "未列事项" = false := by decide
example : listedPair_af5eaa2da33e_28 "未列对象" "上坟烧纸" = false := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第二十四条（节选）　管道燃气经营企业对其供气范围内的燃气设施承担运行、维护、抢修和更新改造的责任。
地方制度、责任单位和适用事项
-/
-- 限供气范围内燃气设施的责任。第一项取「管道燃气经营企业」这类主体或条件，第二项取「运行」这类对应事项。
def listedPair_1132a22bf4fd_24 (scope item : String) : Bool :=
  (["管道燃气经营企业"] : List String).contains scope && (["运行", "维护", "抢修", "更新改造"] : List String).contains item
theorem rule_1132a22bf4fd_24 (s i : String) :
    listedPair_1132a22bf4fd_24 s i = true ↔ s ∈ (["管道燃气经营企业"] : List String) ∧ i ∈ (["运行", "维护", "抢修", "更新改造"] : List String) := by
  simp only [listedPair_1132a22bf4fd_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1132a22bf4fd_24 "管道燃气经营企业" "运行" = true := by decide
example : listedPair_1132a22bf4fd_24 "管道燃气经营企业" "更新改造" = true := by decide
example : listedPair_1132a22bf4fd_24 "管道燃气经营企业" "未列事项" = false := by decide
example : listedPair_1132a22bf4fd_24 "未列对象" "更新改造" = false := by decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二条（节选）　爱国卫生工作是增强社会卫生意识，消除危害健康因素，改善环境和生活质量，除害防病，提高全民卫生素质和健康水平的社会性卫生活动。
地方制度、责任单位和适用事项
-/
-- 定义中的工作目标。第一项取「爱国卫生工作」这类主体或条件，第二项取「增强社会卫生意识」这类对应事项。
def listedPair_7c426a115fcb_2 (scope item : String) : Bool :=
  (["爱国卫生工作"] : List String).contains scope && (["增强社会卫生意识", "消除危害健康因素", "改善环境和生活质量", "除害防病"] : List String).contains item
theorem rule_7c426a115fcb_2 (s i : String) :
    listedPair_7c426a115fcb_2 s i = true ↔ s ∈ (["爱国卫生工作"] : List String) ∧ i ∈ (["增强社会卫生意识", "消除危害健康因素", "改善环境和生活质量", "除害防病"] : List String) := by
  simp only [listedPair_7c426a115fcb_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7c426a115fcb_2 "爱国卫生工作" "增强社会卫生意识" = true := by decide
example : listedPair_7c426a115fcb_2 "爱国卫生工作" "除害防病" = true := by decide
example : listedPair_7c426a115fcb_2 "爱国卫生工作" "未列事项" = false := by decide
example : listedPair_7c426a115fcb_2 "未列对象" "除害防病" = false := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十八条（节选）　查获的赌博财物、非法所得和赌具，一律予以没收。
地方制度、责任单位和适用事项
-/
-- 限查获的相应物品。第一项取「赌博财物」这类主体或条件，第二项取「没收」这类对应事项。
def listedPair_0c0869e07a9b_18 (scope item : String) : Bool :=
  (["赌博财物", "非法所得", "赌具"] : List String).contains scope && (["没收"] : List String).contains item
theorem rule_0c0869e07a9b_18 (s i : String) :
    listedPair_0c0869e07a9b_18 s i = true ↔ s ∈ (["赌博财物", "非法所得", "赌具"] : List String) ∧ i ∈ (["没收"] : List String) := by
  simp only [listedPair_0c0869e07a9b_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0c0869e07a9b_18 "赌博财物" "没收" = true := by decide
example : listedPair_0c0869e07a9b_18 "赌具" "没收" = true := by decide
example : listedPair_0c0869e07a9b_18 "赌博财物" "未列事项" = false := by decide
example : listedPair_0c0869e07a9b_18 "未列对象" "没收" = false := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十条（节选）　赌博形成的债权、债务，一律无效。
地方制度、责任单位和适用事项
-/
-- 仅限赌博所形成的关系。第一项取「债权」这类主体或条件，第二项取「无效」这类对应事项。
def listedPair_0c0869e07a9b_20 (scope item : String) : Bool :=
  (["债权", "债务"] : List String).contains scope && (["无效"] : List String).contains item
theorem rule_0c0869e07a9b_20 (s i : String) :
    listedPair_0c0869e07a9b_20 s i = true ↔ s ∈ (["债权", "债务"] : List String) ∧ i ∈ (["无效"] : List String) := by
  simp only [listedPair_0c0869e07a9b_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0c0869e07a9b_20 "债权" "无效" = true := by decide
example : listedPair_0c0869e07a9b_20 "债务" "无效" = true := by decide
example : listedPair_0c0869e07a9b_20 "债权" "未列事项" = false := by decide
example : listedPair_0c0869e07a9b_20 "未列对象" "无效" = false := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第十三条（节选）　露天矿山企业开采矿产资源应当按照有关技术规范、规程等采取以下措施，同步开展污染防治、地质灾害防治、水土保持、风险防范等综合治理：（一）根据实际需要采取遮盖、洒水、密闭、局部抽风和安装除尘装置等措施，控制粉尘、扬尘等污染；
地方制度、责任单位和适用事项
-/
-- 开采过程中应同步开展的工作。第一项取「露天矿山企业」这类主体或条件，第二项取「污染防治」这类对应事项。
def listedPair_b8bf1e4c36dc_13 (scope item : String) : Bool :=
  (["露天矿山企业"] : List String).contains scope && (["污染防治", "地质灾害防治", "水土保持"] : List String).contains item
theorem rule_b8bf1e4c36dc_13 (s i : String) :
    listedPair_b8bf1e4c36dc_13 s i = true ↔ s ∈ (["露天矿山企业"] : List String) ∧ i ∈ (["污染防治", "地质灾害防治", "水土保持"] : List String) := by
  simp only [listedPair_b8bf1e4c36dc_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b8bf1e4c36dc_13 "露天矿山企业" "污染防治" = true := by decide
example : listedPair_b8bf1e4c36dc_13 "露天矿山企业" "水土保持" = true := by decide
example : listedPair_b8bf1e4c36dc_13 "露天矿山企业" "未列事项" = false := by decide
example : listedPair_b8bf1e4c36dc_13 "未列对象" "水土保持" = false := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十条（节选）　从事餐饮服务的小经营店，其粗加工、烹饪、餐饮具清洗消毒、食品原材料贮存等场所应当有明确区分，加工生食、熟食的用具和容器应当分开使用。
地方制度、责任单位和适用事项
-/
-- 小经营店须明确区分的场所用途。第一项取「餐饮服务」这类主体或条件，第二项取「粗加工」这类对应事项。
def listedPair_a3d89c95c867_30 (scope item : String) : Bool :=
  (["餐饮服务"] : List String).contains scope && (["粗加工", "烹饪", "餐饮具清洗消毒", "食品原材料贮存"] : List String).contains item
theorem rule_a3d89c95c867_30 (s i : String) :
    listedPair_a3d89c95c867_30 s i = true ↔ s ∈ (["餐饮服务"] : List String) ∧ i ∈ (["粗加工", "烹饪", "餐饮具清洗消毒", "食品原材料贮存"] : List String) := by
  simp only [listedPair_a3d89c95c867_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a3d89c95c867_30 "餐饮服务" "粗加工" = true := by decide
example : listedPair_a3d89c95c867_30 "餐饮服务" "食品原材料贮存" = true := by decide
example : listedPair_a3d89c95c867_30 "餐饮服务" "未列事项" = false := by decide
example : listedPair_a3d89c95c867_30 "未列对象" "食品原材料贮存" = false := by decide

end LocalLaw.Supplement
