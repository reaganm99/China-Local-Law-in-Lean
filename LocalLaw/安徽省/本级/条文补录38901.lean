import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十二条（节选）　对财政资金支持的科技计划项目，科学技术、发展改革等行政部门根据情况与项目承担单位约定专利目标，将目标实现情况纳入科技项目验收内容。
地方职责、权利范围及政策适用事项
-/
-- 财政支持的科技计划项目中可根据情况与承担单位约定目标的部门类型。第一项取「科学技术」这类主体或条件，第二项取「专利目标」这类对应事项。
def listedPair_f5980266d9bc_12 (scope item : String) : Bool :=
  (["科学技术", "发展改革"] : List String).contains scope && (["专利目标"] : List String).contains item
theorem rule_f5980266d9bc_12 (s i : String) :
    listedPair_f5980266d9bc_12 s i = true ↔ s ∈ (["科学技术", "发展改革"] : List String) ∧ i ∈ (["专利目标"] : List String) := by
  simp only [listedPair_f5980266d9bc_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f5980266d9bc_12 "科学技术" "专利目标" = true := by decide
example : listedPair_f5980266d9bc_12 "发展改革" "专利目标" = true := by decide
example : listedPair_f5980266d9bc_12 "科学技术" "未列事项" = false := by decide
example : listedPair_f5980266d9bc_12 "未列对象" "专利目标" = false := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十六条（节选）　船长在保障水上人身财产安全、船舶保安、防治船舶污染水域方面，具有独立决定权，并负有最终责任。
地方职责、权利范围及政策适用事项
-/
-- 核对有船长时其独立决定权和最终责任的事项范围。第一项取「船长」这类主体或条件，第二项取「保障水上人身财产安全」这类对应事项。
def listedPair_43af8a84b3e8_16 (scope item : String) : Bool :=
  (["船长"] : List String).contains scope && (["保障水上人身财产安全", "船舶保安", "防治船舶污染水域"] : List String).contains item
theorem rule_43af8a84b3e8_16 (s i : String) :
    listedPair_43af8a84b3e8_16 s i = true ↔ s ∈ (["船长"] : List String) ∧ i ∈ (["保障水上人身财产安全", "船舶保安", "防治船舶污染水域"] : List String) := by
  simp only [listedPair_43af8a84b3e8_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_43af8a84b3e8_16 "船长" "保障水上人身财产安全" = true := by decide
example : listedPair_43af8a84b3e8_16 "船长" "防治船舶污染水域" = true := by decide
example : listedPair_43af8a84b3e8_16 "船长" "未列事项" = false := by decide
example : listedPair_43af8a84b3e8_16 "未列对象" "防治船舶污染水域" = false := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三条（节选）　矿产资源属于国家所有。
地方职责、权利范围及政策适用事项
-/
-- 限矿产资源国家所有的权属类别，不以土地权属作限制。第一项取「矿产资源」这类主体或条件，第二项取「国家所有」这类对应事项。
def listedPair_a5e857bb1b65_3 (scope item : String) : Bool :=
  (["矿产资源"] : List String).contains scope && (["国家所有"] : List String).contains item
theorem rule_a5e857bb1b65_3 (s i : String) :
    listedPair_a5e857bb1b65_3 s i = true ↔ s ∈ (["矿产资源"] : List String) ∧ i ∈ (["国家所有"] : List String) := by
  simp only [listedPair_a5e857bb1b65_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a5e857bb1b65_3 "矿产资源" "国家所有" = true := by decide
example : listedPair_a5e857bb1b65_3 "矿产资源" "国家所有" = true := by decide
example : listedPair_a5e857bb1b65_3 "矿产资源" "未列事项" = false := by decide
example : listedPair_a5e857bb1b65_3 "未列对象" "国家所有" = false := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十五条（节选）　坚持把红色资源作为坚定理想信念的生动教材，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，实施革命文物保护利用工程，弘扬伟大建党精神，推动大别山精神、新四军精神、淮海战役精神、渡江精神、小岗精神等研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
地方职责、权利范围及政策适用事项
-/
-- 限作为教材开展教育的明列领域。第一项取「红色资源」这类主体或条件，第二项取「党史」这类对应事项。
def listedPair_e62c607305a7_25 (scope item : String) : Bool :=
  (["红色资源"] : List String).contains scope && (["党史", "新中国史", "改革开放史"] : List String).contains item
theorem rule_e62c607305a7_25 (s i : String) :
    listedPair_e62c607305a7_25 s i = true ↔ s ∈ (["红色资源"] : List String) ∧ i ∈ (["党史", "新中国史", "改革开放史"] : List String) := by
  simp only [listedPair_e62c607305a7_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e62c607305a7_25 "红色资源" "党史" = true := by decide
example : listedPair_e62c607305a7_25 "红色资源" "改革开放史" = true := by decide
example : listedPair_e62c607305a7_25 "红色资源" "未列事项" = false := by decide
example : listedPair_e62c607305a7_25 "未列对象" "改革开放史" = false := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第十二条（节选）　评审委员会由平安建设工作机构、法院、检察院、教育、公安、民政、司法行政、财政、人力资源和社会保障、卫生健康、退役军人事务等部门的专业人员和人大代表、政协委员以及其他方面的人员组成。
地方职责、权利范围及政策适用事项
-/
-- 列明部分组成单位类别。第一项取「评审委员会」这类主体或条件，第二项取「平安建设工作机构」这类对应事项。
def listedPair_24a5bc6495e9_12 (scope item : String) : Bool :=
  (["评审委员会"] : List String).contains scope && (["平安建设工作机构", "法院", "检察院", "教育", "公安", "民政", "司法行政"] : List String).contains item
theorem rule_24a5bc6495e9_12 (s i : String) :
    listedPair_24a5bc6495e9_12 s i = true ↔ s ∈ (["评审委员会"] : List String) ∧ i ∈ (["平安建设工作机构", "法院", "检察院", "教育", "公安", "民政", "司法行政"] : List String) := by
  simp only [listedPair_24a5bc6495e9_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_24a5bc6495e9_12 "评审委员会" "平安建设工作机构" = true := by decide
example : listedPair_24a5bc6495e9_12 "评审委员会" "司法行政" = true := by decide
example : listedPair_24a5bc6495e9_12 "评审委员会" "未列事项" = false := by decide
example : listedPair_24a5bc6495e9_12 "未列对象" "司法行政" = false := by decide

end LocalLaw.Supplement
