import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第七条（节选）　科协及所属学会（协会、研究会，下同）接受委托，组织相关科学技术工作者承担或参加科技项目评估、科技成果鉴定、专业技术职务资格评审和科技新产品鉴定、自然灾害损失鉴定、技术标准制定与修改等事务。
地方职责、权利范围及政策适用事项
-/
-- 以接受委托为前提，核对组织科技工作者可承担或参加的事务。第一项取「科协」这类主体或条件，第二项取「科技项目评估」这类对应事项。
def listedPair_c65493e8105c_7 (scope item : String) : Bool :=
  (["科协", "所属学会"] : List String).contains scope && (["科技项目评估", "科技成果鉴定", "专业技术职务资格评审"] : List String).contains item
theorem rule_c65493e8105c_7 (s i : String) :
    listedPair_c65493e8105c_7 s i = true ↔ s ∈ (["科协", "所属学会"] : List String) ∧ i ∈ (["科技项目评估", "科技成果鉴定", "专业技术职务资格评审"] : List String) := by
  simp only [listedPair_c65493e8105c_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c65493e8105c_7 "科协" "科技项目评估" = true := by decide
example : listedPair_c65493e8105c_7 "所属学会" "专业技术职务资格评审" = true := by decide
example : listedPair_c65493e8105c_7 "科协" "未列事项" = false := by decide
example : listedPair_c65493e8105c_7 "未列对象" "专业技术职务资格评审" = false := by decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四条（节选）　科普工作是公益事业,是科学技术工作的重要组成部分，是科教兴省的一项战略任务。
地方职责、权利范围及政策适用事项
-/
-- 核对公益性质及其组成归属。第一项取「科普工作」这类主体或条件，第二项取「公益事业」这类对应事项。
def listedPair_5fb3084b58f7_4 (scope item : String) : Bool :=
  (["科普工作"] : List String).contains scope && (["公益事业", "科学技术工作"] : List String).contains item
theorem rule_5fb3084b58f7_4 (s i : String) :
    listedPair_5fb3084b58f7_4 s i = true ↔ s ∈ (["科普工作"] : List String) ∧ i ∈ (["公益事业", "科学技术工作"] : List String) := by
  simp only [listedPair_5fb3084b58f7_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5fb3084b58f7_4 "科普工作" "公益事业" = true := by decide
example : listedPair_5fb3084b58f7_4 "科普工作" "科学技术工作" = true := by decide
example : listedPair_5fb3084b58f7_4 "科普工作" "未列事项" = false := by decide
example : listedPair_5fb3084b58f7_4 "未列对象" "科学技术工作" = false := by decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第九条（节选）　耕地承包方和耕地使用者应当按照国家、省的有关规定和合同约定，科学合理使用耕地,自觉履行耕地保护义务，对他人损害耕地的行为有权予以制止并要求赔偿。
地方职责、权利范围及政策适用事项
-/
-- 限按国家和省有关规定及合同约定的义务。第一项取「耕地承包方」这类主体或条件，第二项取「科学合理使用耕地」这类对应事项。
def listedPair_cb770fcd9e39_9 (scope item : String) : Bool :=
  (["耕地承包方", "耕地使用者"] : List String).contains scope && (["科学合理使用耕地", "自觉履行耕地保护义务"] : List String).contains item
theorem rule_cb770fcd9e39_9 (s i : String) :
    listedPair_cb770fcd9e39_9 s i = true ↔ s ∈ (["耕地承包方", "耕地使用者"] : List String) ∧ i ∈ (["科学合理使用耕地", "自觉履行耕地保护义务"] : List String) := by
  simp only [listedPair_cb770fcd9e39_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb770fcd9e39_9 "耕地承包方" "科学合理使用耕地" = true := by decide
example : listedPair_cb770fcd9e39_9 "耕地使用者" "自觉履行耕地保护义务" = true := by decide
example : listedPair_cb770fcd9e39_9 "耕地承包方" "未列事项" = false := by decide
example : listedPair_cb770fcd9e39_9 "未列对象" "自觉履行耕地保护义务" = false := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二十条（节选）　邮政企业应当在其营业场所公示或者以其他方式公布其服务种类、营业时间、收费项目、资费标准、邮件和汇款的查询以及损失赔偿办法、营业窗口销售的邮政用品用具价格、禁止寄递或者限制寄递物品的规定，以及用户对其服务质量的投诉办法。
地方职责、权利范围及政策适用事项
-/
-- 核对应在营业场所公示或以其他方式公布的项目。第一项取「邮政企业」这类主体或条件，第二项取「服务种类」这类对应事项。
def listedPair_1189bf0ba1b8_20 (scope item : String) : Bool :=
  (["邮政企业"] : List String).contains scope && (["服务种类", "营业时间", "收费项目", "资费标准", "损失赔偿办法"] : List String).contains item
theorem rule_1189bf0ba1b8_20 (s i : String) :
    listedPair_1189bf0ba1b8_20 s i = true ↔ s ∈ (["邮政企业"] : List String) ∧ i ∈ (["服务种类", "营业时间", "收费项目", "资费标准", "损失赔偿办法"] : List String) := by
  simp only [listedPair_1189bf0ba1b8_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1189bf0ba1b8_20 "邮政企业" "服务种类" = true := by decide
example : listedPair_1189bf0ba1b8_20 "邮政企业" "损失赔偿办法" = true := by decide
example : listedPair_1189bf0ba1b8_20 "邮政企业" "未列事项" = false := by decide
example : listedPair_1189bf0ba1b8_20 "未列对象" "损失赔偿办法" = false := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第四十四条（节选）　抗震救灾所需资金和物资，通过国家救助、生产自救、社会捐赠、公民互助、保险理赔和自筹、信贷等多种方式筹集解决。
地方职责、权利范围及政策适用事项
-/
-- 限抗震救灾筹集渠道。第一项取「资金」这类主体或条件，第二项取「国家救助」这类对应事项。
def listedPair_8120980145dc_44 (scope item : String) : Bool :=
  (["资金", "物资"] : List String).contains scope && (["国家救助", "生产自救", "社会捐赠", "公民互助"] : List String).contains item
theorem rule_8120980145dc_44 (s i : String) :
    listedPair_8120980145dc_44 s i = true ↔ s ∈ (["资金", "物资"] : List String) ∧ i ∈ (["国家救助", "生产自救", "社会捐赠", "公民互助"] : List String) := by
  simp only [listedPair_8120980145dc_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8120980145dc_44 "资金" "国家救助" = true := by decide
example : listedPair_8120980145dc_44 "物资" "公民互助" = true := by decide
example : listedPair_8120980145dc_44 "资金" "未列事项" = false := by decide
example : listedPair_8120980145dc_44 "未列对象" "公民互助" = false := by decide

end LocalLaw.Supplement
