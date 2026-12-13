import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十一条（节选）　支持建设石家庄进口药品口岸，
地方条文中可独立核对的职责、事项和对象
-/
-- 原文支持建设口岸的城市与类型。第一项取「石家庄」这类主体或条件，第二项取「进口药品口岸」这类对应事项。
def listedPair_655c23a0381a_31 (scope item : String) : Bool :=
  (["石家庄"] : List String).contains scope && (["进口药品口岸"] : List String).contains item
theorem rule_655c23a0381a_31 (s i : String) :
    listedPair_655c23a0381a_31 s i = true ↔ s ∈ (["石家庄"] : List String) ∧ i ∈ (["进口药品口岸"] : List String) := by
  simp only [listedPair_655c23a0381a_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_655c23a0381a_31 "石家庄" "进口药品口岸" = true := by decide
example : listedPair_655c23a0381a_31 "石家庄" "进口药品口岸" = true := by decide
example : listedPair_655c23a0381a_31 "石家庄" "未列事项" = false := by decide
example : listedPair_655c23a0381a_31 "未列对象" "进口药品口岸" = false := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十七条（节选）　职工方与企业应当每年就下列事项进行集体协商，签订工资专项集体合同：
地方条文中可独立核对的职责、事项和对象
-/
-- 按年协商签约的双方职责。第一项取「职工方」这类主体或条件，第二项取「集体协商」这类对应事项。
def listedPair_2e375e61cdda_17 (scope item : String) : Bool :=
  (["职工方", "企业"] : List String).contains scope && (["集体协商", "签订工资专项集体合同"] : List String).contains item
theorem rule_2e375e61cdda_17 (s i : String) :
    listedPair_2e375e61cdda_17 s i = true ↔ s ∈ (["职工方", "企业"] : List String) ∧ i ∈ (["集体协商", "签订工资专项集体合同"] : List String) := by
  simp only [listedPair_2e375e61cdda_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e375e61cdda_17 "职工方" "集体协商" = true := by decide
example : listedPair_2e375e61cdda_17 "企业" "签订工资专项集体合同" = true := by decide
example : listedPair_2e375e61cdda_17 "职工方" "未列事项" = false := by decide
example : listedPair_2e375e61cdda_17 "未列对象" "签订工资专项集体合同" = false := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十条（节选）　文职辅警可以协助人民警察从事下列行政管理、技术支持、警务保障等工作：（一）文书助理、接线查询、窗口服务、证件办理、信息录入等行政管理工作；
地方条文中可独立核对的职责、事项和对象
-/
-- 依法可协助人民警察办理的行政管理事项。第一项取「文职辅警」这类主体或条件，第二项取「文书助理」这类对应事项。
def listedPair_b4cb86695b0f_10 (scope item : String) : Bool :=
  (["文职辅警"] : List String).contains scope && (["文书助理", "接线查询", "窗口服务", "证件办理", "信息录入"] : List String).contains item
theorem rule_b4cb86695b0f_10 (s i : String) :
    listedPair_b4cb86695b0f_10 s i = true ↔ s ∈ (["文职辅警"] : List String) ∧ i ∈ (["文书助理", "接线查询", "窗口服务", "证件办理", "信息录入"] : List String) := by
  simp only [listedPair_b4cb86695b0f_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b4cb86695b0f_10 "文职辅警" "文书助理" = true := by decide
example : listedPair_b4cb86695b0f_10 "文职辅警" "信息录入" = true := by decide
example : listedPair_b4cb86695b0f_10 "文职辅警" "未列事项" = false := by decide
example : listedPair_b4cb86695b0f_10 "未列对象" "信息录入" = false := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十条（节选）　普及教育的对象应当了解公民的国防义务和权利，
地方条文中可独立核对的职责、事项和对象
-/
-- 应当了解的公民权利义务事项。第一项取「普及教育的对象」这类主体或条件，第二项取「国防义务和权利」这类对应事项。
def listedPair_a614a187900b_10 (scope item : String) : Bool :=
  (["普及教育的对象"] : List String).contains scope && (["国防义务和权利"] : List String).contains item
theorem rule_a614a187900b_10 (s i : String) :
    listedPair_a614a187900b_10 s i = true ↔ s ∈ (["普及教育的对象"] : List String) ∧ i ∈ (["国防义务和权利"] : List String) := by
  simp only [listedPair_a614a187900b_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a614a187900b_10 "普及教育的对象" "国防义务和权利" = true := by decide
example : listedPair_a614a187900b_10 "普及教育的对象" "国防义务和权利" = true := by decide
example : listedPair_a614a187900b_10 "普及教育的对象" "未列事项" = false := by decide
example : listedPair_a614a187900b_10 "未列对象" "国防义务和权利" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第五条（节选）　民兵、预备役工作的主要任务是：（一）建立和巩固民兵、预备役组织；（二）开展民兵、预备役人员政治思想工作；
地方条文中可独立核对的职责、事项和对象
-/
-- 限原文第二项任务。第一项取「民兵、预备役工作」这类主体或条件，第二项取「政治思想工作」这类对应事项。
def listedPair_7b8bcce6671f_5 (scope item : String) : Bool :=
  (["民兵、预备役工作"] : List String).contains scope && (["政治思想工作"] : List String).contains item
theorem rule_7b8bcce6671f_5 (s i : String) :
    listedPair_7b8bcce6671f_5 s i = true ↔ s ∈ (["民兵、预备役工作"] : List String) ∧ i ∈ (["政治思想工作"] : List String) := by
  simp only [listedPair_7b8bcce6671f_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_5 "民兵、预备役工作" "政治思想工作" = true := by decide
example : listedPair_7b8bcce6671f_5 "民兵、预备役工作" "政治思想工作" = true := by decide
example : listedPair_7b8bcce6671f_5 "民兵、预备役工作" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_5 "未列对象" "政治思想工作" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十条（节选）　民兵、预备役人员外出三十天以上的，应当向所在民兵、预备役组织请假，并由所在民兵、预备役组织报上一级民兵、预备役组织备案。
地方条文中可独立核对的职责、事项和对象
-/
-- 限本人向所在组织请假、所在组织向上一级备案两项程序。第一项取「外出三十天以上」这类主体或条件，第二项取「请假」这类对应事项。
def listedPair_7b8bcce6671f_20 (scope item : String) : Bool :=
  (["外出三十天以上"] : List String).contains scope && (["请假", "备案"] : List String).contains item
theorem rule_7b8bcce6671f_20 (s i : String) :
    listedPair_7b8bcce6671f_20 s i = true ↔ s ∈ (["外出三十天以上"] : List String) ∧ i ∈ (["请假", "备案"] : List String) := by
  simp only [listedPair_7b8bcce6671f_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_20 "外出三十天以上" "请假" = true := by decide
example : listedPair_7b8bcce6671f_20 "外出三十天以上" "备案" = true := by decide
example : listedPair_7b8bcce6671f_20 "外出三十天以上" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_20 "未列对象" "备案" = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第八十五条（节选）　本条例所称种质资源包括农作物、林木、水产、
地方条文中可独立核对的职责、事项和对象
-/
-- 本条例所列举的资源类别。第一项取「种质资源」这类主体或条件，第二项取「农作物」这类对应事项。
def listedPair_072129e34398_85 (scope item : String) : Bool :=
  (["种质资源"] : List String).contains scope && (["农作物", "林木", "水产"] : List String).contains item
theorem rule_072129e34398_85 (s i : String) :
    listedPair_072129e34398_85 s i = true ↔ s ∈ (["种质资源"] : List String) ∧ i ∈ (["农作物", "林木", "水产"] : List String) := by
  simp only [listedPair_072129e34398_85, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_072129e34398_85 "种质资源" "农作物" = true := by decide
example : listedPair_072129e34398_85 "种质资源" "水产" = true := by decide
example : listedPair_072129e34398_85 "种质资源" "未列事项" = false := by decide
example : listedPair_072129e34398_85 "未列对象" "水产" = false := by decide

end LocalLaw.Supplement
