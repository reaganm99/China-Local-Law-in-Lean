import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十一条（节选）　展销会的举办者、柜台的出租者对销售的产品质量承担连带责任。
地方制度涉及的职责范围与受益对象
-/
-- 限销售的产品质量所承担的责任类型。第一项取「展销会的举办者」这类主体或条件，第二项取「连带责任」这类对应事项。
def listedPair_8cdc854803cc_21 (scope item : String) : Bool :=
  (["展销会的举办者", "柜台的出租者"] : List String).contains scope && (["连带责任"] : List String).contains item
theorem rule_8cdc854803cc_21 (s i : String) :
    listedPair_8cdc854803cc_21 s i = true ↔ s ∈ (["展销会的举办者", "柜台的出租者"] : List String) ∧ i ∈ (["连带责任"] : List String) := by
  simp only [listedPair_8cdc854803cc_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8cdc854803cc_21 "展销会的举办者" "连带责任" = true := by decide
example : listedPair_8cdc854803cc_21 "柜台的出租者" "连带责任" = true := by decide
example : listedPair_8cdc854803cc_21 "展销会的举办者" "未列事项" = false := by decide
example : listedPair_8cdc854803cc_21 "未列对象" "连带责任" = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第十条（节选）　地区人大工作委员会的办公设施以及经费、交通工具等，由地区行政公署统筹解决，列入本地区的年度计划和财政预算。
地方制度涉及的职责范围与受益对象
-/
-- 限地区人大工作委员会所需资源的统筹解决主体。第一项取「办公设施」这类主体或条件，第二项取「地区行政公署」这类对应事项。
def listedPair_949dfec127d7_10 (scope item : String) : Bool :=
  (["办公设施", "经费", "交通工具"] : List String).contains scope && (["地区行政公署"] : List String).contains item
theorem rule_949dfec127d7_10 (s i : String) :
    listedPair_949dfec127d7_10 s i = true ↔ s ∈ (["办公设施", "经费", "交通工具"] : List String) ∧ i ∈ (["地区行政公署"] : List String) := by
  simp only [listedPair_949dfec127d7_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_949dfec127d7_10 "办公设施" "地区行政公署" = true := by decide
example : listedPair_949dfec127d7_10 "交通工具" "地区行政公署" = true := by decide
example : listedPair_949dfec127d7_10 "办公设施" "未列事项" = false := by decide
example : listedPair_949dfec127d7_10 "未列对象" "地区行政公署" = false := by decide

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十二条（节选）　县（市、区）公共图书馆实行总分馆制，负责对所属分馆的业务指导和资源调配，承担所属分馆或者基层服务点的文献资源统一采购、编目、配送、通借通还和人员培训。
地方制度涉及的职责范围与受益对象
-/
-- 限县级公共图书馆承担的文献资源和人员工作。第一项取「所属分馆」这类主体或条件，第二项取「统一采购」这类对应事项。
def listedPair_31c23086a215_12 (scope item : String) : Bool :=
  (["所属分馆", "基层服务点"] : List String).contains scope && (["统一采购", "编目", "配送", "通借通还", "人员培训"] : List String).contains item
theorem rule_31c23086a215_12 (s i : String) :
    listedPair_31c23086a215_12 s i = true ↔ s ∈ (["所属分馆", "基层服务点"] : List String) ∧ i ∈ (["统一采购", "编目", "配送", "通借通还", "人员培训"] : List String) := by
  simp only [listedPair_31c23086a215_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_31c23086a215_12 "所属分馆" "统一采购" = true := by decide
example : listedPair_31c23086a215_12 "基层服务点" "人员培训" = true := by decide
example : listedPair_31c23086a215_12 "所属分馆" "未列事项" = false := by decide
example : listedPair_31c23086a215_12 "未列对象" "人员培训" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十六条（节选）　人身安全保护令案件由申请人或者被申请人居住地、家庭暴力发生地的基层人民法院管辖。
地方制度涉及的职责范围与受益对象
-/
-- 限双方居住地的法院管辖，家庭暴力发生地是另一独立依据。第一项取「申请人」这类主体或条件，第二项取「基层人民法院」这类对应事项。
def listedPair_52977c5b15ff_26 (scope item : String) : Bool :=
  (["申请人", "被申请人"] : List String).contains scope && (["基层人民法院"] : List String).contains item
theorem rule_52977c5b15ff_26 (s i : String) :
    listedPair_52977c5b15ff_26 s i = true ↔ s ∈ (["申请人", "被申请人"] : List String) ∧ i ∈ (["基层人民法院"] : List String) := by
  simp only [listedPair_52977c5b15ff_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_52977c5b15ff_26 "申请人" "基层人民法院" = true := by decide
example : listedPair_52977c5b15ff_26 "被申请人" "基层人民法院" = true := by decide
example : listedPair_52977c5b15ff_26 "申请人" "未列事项" = false := by decide
example : listedPair_52977c5b15ff_26 "未列对象" "基层人民法院" = false := by decide

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第五条（节选）　勘查投入按照单个探矿权进行核算，根据地质勘查合同、原始勘查资料、实际工作量、勘查费用收付款凭证等确定。
地方制度涉及的职责范围与受益对象
-/
-- 核对投入核算单位和确定投入的依据。第一项取「单个探矿权」这类主体或条件，第二项取「地质勘查合同」这类对应事项。
def listedPair_55eebc574f1b_5 (scope item : String) : Bool :=
  (["单个探矿权"] : List String).contains scope && (["地质勘查合同", "原始勘查资料", "实际工作量", "勘查费用收付款凭证"] : List String).contains item
theorem rule_55eebc574f1b_5 (s i : String) :
    listedPair_55eebc574f1b_5 s i = true ↔ s ∈ (["单个探矿权"] : List String) ∧ i ∈ (["地质勘查合同", "原始勘查资料", "实际工作量", "勘查费用收付款凭证"] : List String) := by
  simp only [listedPair_55eebc574f1b_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_55eebc574f1b_5 "单个探矿权" "地质勘查合同" = true := by decide
example : listedPair_55eebc574f1b_5 "单个探矿权" "勘查费用收付款凭证" = true := by decide
example : listedPair_55eebc574f1b_5 "单个探矿权" "未列事项" = false := by decide
example : listedPair_55eebc574f1b_5 "未列对象" "勘查费用收付款凭证" = false := by decide

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十三条（节选）　对自然灾害、事故灾难、公共卫生事件、社会安全事件、涉外突发事件等导致的失信行为以及非主观故意、轻微偶发失信行为应当宽容审慎进行认定、记录和惩戒。
地方制度涉及的职责范围与受益对象
-/
-- 限该事件导致的失信行为应当宽容审慎处理的环节。第一项取「自然灾害」这类主体或条件，第二项取「认定」这类对应事项。
def listedPair_e1a22fb29741_33 (scope item : String) : Bool :=
  (["自然灾害", "事故灾难", "公共卫生事件", "社会安全事件", "涉外突发事件"] : List String).contains scope && (["认定", "记录", "惩戒"] : List String).contains item
theorem rule_e1a22fb29741_33 (s i : String) :
    listedPair_e1a22fb29741_33 s i = true ↔ s ∈ (["自然灾害", "事故灾难", "公共卫生事件", "社会安全事件", "涉外突发事件"] : List String) ∧ i ∈ (["认定", "记录", "惩戒"] : List String) := by
  simp only [listedPair_e1a22fb29741_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e1a22fb29741_33 "自然灾害" "认定" = true := by decide
example : listedPair_e1a22fb29741_33 "涉外突发事件" "惩戒" = true := by decide
example : listedPair_e1a22fb29741_33 "自然灾害" "未列事项" = false := by decide
example : listedPair_e1a22fb29741_33 "未列对象" "惩戒" = false := by decide

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十一条（节选）　企业工会主席、副主席、组织员、委员、女工委员会主任、委员按民主选举的方式产生。
地方制度涉及的职责范围与受益对象
-/
-- 核对企业工会领导和委员的产生方式。第一项取「企业工会主席」这类主体或条件，第二项取「民主选举」这类对应事项。
def listedPair_f13fb516ab1d_11 (scope item : String) : Bool :=
  (["企业工会主席", "副主席", "组织员", "委员", "女工委员会主任"] : List String).contains scope && (["民主选举"] : List String).contains item
theorem rule_f13fb516ab1d_11 (s i : String) :
    listedPair_f13fb516ab1d_11 s i = true ↔ s ∈ (["企业工会主席", "副主席", "组织员", "委员", "女工委员会主任"] : List String) ∧ i ∈ (["民主选举"] : List String) := by
  simp only [listedPair_f13fb516ab1d_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f13fb516ab1d_11 "企业工会主席" "民主选举" = true := by decide
example : listedPair_f13fb516ab1d_11 "女工委员会主任" "民主选举" = true := by decide
example : listedPair_f13fb516ab1d_11 "企业工会主席" "未列事项" = false := by decide
example : listedPair_f13fb516ab1d_11 "未列对象" "民主选举" = false := by decide

end LocalLaw.Supplement
