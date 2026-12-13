import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第二条（节选）　国防教育是建设和巩固国防的基础，是增强民族凝聚力、提高全民素质的重要途径。
公共服务、行业职责与地方适用事项
-/
-- 教育被定位为实现所列目标的重要途径。第一项取「国防教育」这类主体或条件，第二项取「增强民族凝聚力」这类对应事项。
def listedPair_a614a187900b_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["增强民族凝聚力", "提高全民素质"] : List String).contains item
theorem rule_a614a187900b_2 (s i : String) :
    listedPair_a614a187900b_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["增强民族凝聚力", "提高全民素质"] : List String) := by
  simp only [listedPair_a614a187900b_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a614a187900b_2 "国防教育" "增强民族凝聚力" = true := by decide
example : listedPair_a614a187900b_2 "国防教育" "提高全民素质" = true := by decide
example : listedPair_a614a187900b_2 "国防教育" "未列事项" = false := by decide
example : listedPair_a614a187900b_2 "未列对象" "提高全民素质" = false := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第二十八条（节选）　根据国家产业政策，严格控制新建、改建、扩建钢铁、水泥、平板玻璃、化学合成制药、有色金属冶炼、化工等工业项目。
公共服务、行业职责与地方适用事项
-/
-- 根据国家产业政策严格控制的项目，非一概禁止。第一项取「新建」这类主体或条件，第二项取「钢铁」这类对应事项。
def listedPair_72943cdb3206_28 (scope item : String) : Bool :=
  (["新建", "改建", "扩建"] : List String).contains scope && (["钢铁", "水泥", "平板玻璃", "化学合成制药", "有色金属冶炼", "化工"] : List String).contains item
theorem rule_72943cdb3206_28 (s i : String) :
    listedPair_72943cdb3206_28 s i = true ↔ s ∈ (["新建", "改建", "扩建"] : List String) ∧ i ∈ (["钢铁", "水泥", "平板玻璃", "化学合成制药", "有色金属冶炼", "化工"] : List String) := by
  simp only [listedPair_72943cdb3206_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_72943cdb3206_28 "新建" "钢铁" = true := by decide
example : listedPair_72943cdb3206_28 "扩建" "化工" = true := by decide
example : listedPair_72943cdb3206_28 "新建" "未列事项" = false := by decide
example : listedPair_72943cdb3206_28 "未列对象" "化工" = false := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十七条（节选）　在矿山、金属冶炼、建筑施工、运输单位，危险物品生产、经营、储存、装卸单位等高危行业以及其他行业的危险岗位，建立并实施班组内部安全互联互保、班组岗位描述、岗位风险辨识管控、管理人员对班组风险审核、岗位操作前手指口述、作业现场操作前风险确认等制度。
公共服务、行业职责与地方适用事项
-/
-- 部分高危行业须建立实施的班组制度。第一项取「矿山」这类主体或条件，第二项取「班组内部安全互联互保」这类对应事项。
def listedPair_16c5d607e5bb_37 (scope item : String) : Bool :=
  (["矿山", "金属冶炼", "建筑施工", "运输单位"] : List String).contains scope && (["班组内部安全互联互保", "班组岗位描述"] : List String).contains item
theorem rule_16c5d607e5bb_37 (s i : String) :
    listedPair_16c5d607e5bb_37 s i = true ↔ s ∈ (["矿山", "金属冶炼", "建筑施工", "运输单位"] : List String) ∧ i ∈ (["班组内部安全互联互保", "班组岗位描述"] : List String) := by
  simp only [listedPair_16c5d607e5bb_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_16c5d607e5bb_37 "矿山" "班组内部安全互联互保" = true := by decide
example : listedPair_16c5d607e5bb_37 "运输单位" "班组岗位描述" = true := by decide
example : listedPair_16c5d607e5bb_37 "矿山" "未列事项" = false := by decide
example : listedPair_16c5d607e5bb_37 "未列对象" "班组岗位描述" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第四条（节选）　依照法律服兵役和参加民兵组织是公民的光荣义务。
公共服务、行业职责与地方适用事项
-/
-- 依法履行的公民义务。第一项取「公民」这类主体或条件，第二项取「服兵役」这类对应事项。
def listedPair_7b8bcce6671f_4 (scope item : String) : Bool :=
  (["公民"] : List String).contains scope && (["服兵役", "参加民兵组织"] : List String).contains item
theorem rule_7b8bcce6671f_4 (s i : String) :
    listedPair_7b8bcce6671f_4 s i = true ↔ s ∈ (["公民"] : List String) ∧ i ∈ (["服兵役", "参加民兵组织"] : List String) := by
  simp only [listedPair_7b8bcce6671f_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_4 "公民" "服兵役" = true := by decide
example : listedPair_7b8bcce6671f_4 "公民" "参加民兵组织" = true := by decide
example : listedPair_7b8bcce6671f_4 "公民" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_4 "未列对象" "参加民兵组织" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第四十三条（节选）　本条例具体应用中的问题由河北省军区负责解释。
公共服务、行业职责与地方适用事项
-/
-- 负责解释的机关和范围。第一项取「河北省军区」这类主体或条件，第二项取「本条例具体应用中的问题」这类对应事项。
def listedPair_7b8bcce6671f_43 (scope item : String) : Bool :=
  (["河北省军区"] : List String).contains scope && (["本条例具体应用中的问题"] : List String).contains item
theorem rule_7b8bcce6671f_43 (s i : String) :
    listedPair_7b8bcce6671f_43 s i = true ↔ s ∈ (["河北省军区"] : List String) ∧ i ∈ (["本条例具体应用中的问题"] : List String) := by
  simp only [listedPair_7b8bcce6671f_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_43 "河北省军区" "本条例具体应用中的问题" = true := by decide
example : listedPair_7b8bcce6671f_43 "河北省军区" "本条例具体应用中的问题" = true := by decide
example : listedPair_7b8bcce6671f_43 "河北省军区" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_43 "未列对象" "本条例具体应用中的问题" = false := by decide

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第十二条（节选）　本省通过多种形式开展国家安全法治宣传教育，增强全民国家安全意识。
公共服务、行业职责与地方适用事项
-/
-- 本省开展普法的目的。第一项取「国家安全法治宣传教育」这类主体或条件，第二项取「增强全民国家安全意识」这类对应事项。
def listedPair_413d8c4abd9b_12 (scope item : String) : Bool :=
  (["国家安全法治宣传教育"] : List String).contains scope && (["增强全民国家安全意识"] : List String).contains item
theorem rule_413d8c4abd9b_12 (s i : String) :
    listedPair_413d8c4abd9b_12 s i = true ↔ s ∈ (["国家安全法治宣传教育"] : List String) ∧ i ∈ (["增强全民国家安全意识"] : List String) := by
  simp only [listedPair_413d8c4abd9b_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_413d8c4abd9b_12 "国家安全法治宣传教育" "增强全民国家安全意识" = true := by decide
example : listedPair_413d8c4abd9b_12 "国家安全法治宣传教育" "增强全民国家安全意识" = true := by decide
example : listedPair_413d8c4abd9b_12 "国家安全法治宣传教育" "未列事项" = false := by decide
example : listedPair_413d8c4abd9b_12 "未列对象" "增强全民国家安全意识" = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十五条（节选）　育种创新坚持市场导向、政府推动、科技引领、企业主导、产学研结合，构建梯次分明、分工协作、适度竞争的创新体系，以高产优质、抗逆广适为方向，创新提升优势品种，着力培育特色品种，依法依规有序推进生物育种产业化应用。
公共服务、行业职责与地方适用事项
-/
-- 产业创新原则。第一项取「育种创新」这类主体或条件，第二项取「市场导向」这类对应事项。
def listedPair_072129e34398_15 (scope item : String) : Bool :=
  (["育种创新"] : List String).contains scope && (["市场导向", "政府推动", "科技引领", "企业主导", "产学研结合"] : List String).contains item
theorem rule_072129e34398_15 (s i : String) :
    listedPair_072129e34398_15 s i = true ↔ s ∈ (["育种创新"] : List String) ∧ i ∈ (["市场导向", "政府推动", "科技引领", "企业主导", "产学研结合"] : List String) := by
  simp only [listedPair_072129e34398_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_072129e34398_15 "育种创新" "市场导向" = true := by decide
example : listedPair_072129e34398_15 "育种创新" "产学研结合" = true := by decide
example : listedPair_072129e34398_15 "育种创新" "未列事项" = false := by decide
example : listedPair_072129e34398_15 "未列对象" "产学研结合" = false := by decide

end LocalLaw.Supplement
