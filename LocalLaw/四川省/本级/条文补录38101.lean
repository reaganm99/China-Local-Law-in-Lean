import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十九条（节选）　自贸试验区有序探索知识产权证券化，完善知识产权质押等融资模式。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对完善融资模式的列举项，不将探索证券化视为已实施。第一项取「自贸试验区」这类主体或条件，第二项取「知识产权质押」这类对应事项。
def listedPair_ad3144615eaa_39 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["知识产权质押"] : List String).contains item
theorem rule_ad3144615eaa_39 (s i : String) :
    listedPair_ad3144615eaa_39 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["知识产权质押"] : List String) := by
  simp only [listedPair_ad3144615eaa_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_39 "自贸试验区" "知识产权质押" = true := by decide
example : listedPair_ad3144615eaa_39 "自贸试验区" "知识产权质押" = true := by decide
example : listedPair_ad3144615eaa_39 "自贸试验区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_39 "未列对象" "知识产权质押" = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十一条（节选）　自贸试验区建立与其他自贸试验区协同开放机制，实行制度对接、产业协同、平台共建。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对与本区建立协同开放机制的具体形式。第一项取「其他自贸试验区」这类主体或条件，第二项取「制度对接」这类对应事项。
def listedPair_ad3144615eaa_51 (scope item : String) : Bool :=
  (["其他自贸试验区"] : List String).contains scope && (["制度对接", "产业协同", "平台共建"] : List String).contains item
theorem rule_ad3144615eaa_51 (s i : String) :
    listedPair_ad3144615eaa_51 s i = true ↔ s ∈ (["其他自贸试验区"] : List String) ∧ i ∈ (["制度对接", "产业协同", "平台共建"] : List String) := by
  simp only [listedPair_ad3144615eaa_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_51 "其他自贸试验区" "制度对接" = true := by decide
example : listedPair_ad3144615eaa_51 "其他自贸试验区" "平台共建" = true := by decide
example : listedPair_ad3144615eaa_51 "其他自贸试验区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_51 "未列对象" "平台共建" = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十二条（节选）　自贸试验区加强与沿海地区协同发展，建设与东部产业配套协作的高端制造业、现代服务业和临港产业基地，发展内外贸同船运输、国轮捎带业务，实现与沿海口岸的沟通合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限协同发展中与东部产业配套协作的基地类型。第一项取「沿海地区」这类主体或条件，第二项取「高端制造业」这类对应事项。
def listedPair_ad3144615eaa_52 (scope item : String) : Bool :=
  (["沿海地区"] : List String).contains scope && (["高端制造业", "现代服务业", "临港产业"] : List String).contains item
theorem rule_ad3144615eaa_52 (s i : String) :
    listedPair_ad3144615eaa_52 s i = true ↔ s ∈ (["沿海地区"] : List String) ∧ i ∈ (["高端制造业", "现代服务业", "临港产业"] : List String) := by
  simp only [listedPair_ad3144615eaa_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_52 "沿海地区" "高端制造业" = true := by decide
example : listedPair_ad3144615eaa_52 "沿海地区" "临港产业" = true := by decide
example : listedPair_ad3144615eaa_52 "沿海地区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_52 "未列对象" "临港产业" = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十四条（节选）　自贸试验区加强与沿江地区协同发展，深入推进川南临港片区国家对外开放口岸建设，深化与长江中下游港口合作，建立与沿江重要枢纽城市高效联运模式，实现成果共享、监管互认、业务互通。
区域协作及地方政策中明确对应的对象与事项
-/
-- 仅处理沿江地区协同发展中的深化合作对象。第一项取「自贸试验区」这类主体或条件，第二项取「长江中下游港口」这类对应事项。
def listedPair_ad3144615eaa_54 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["长江中下游港口"] : List String).contains item
theorem rule_ad3144615eaa_54 (s i : String) :
    listedPair_ad3144615eaa_54 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["长江中下游港口"] : List String) := by
  simp only [listedPair_ad3144615eaa_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_54 "自贸试验区" "长江中下游港口" = true := by decide
example : listedPair_ad3144615eaa_54 "自贸试验区" "长江中下游港口" = true := by decide
example : listedPair_ad3144615eaa_54 "自贸试验区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_54 "未列对象" "长江中下游港口" = false := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十二条（节选）　通过国际贸易"单一窗口"，为申报人提供进出口货物申报、运输工具申报、税费支付、贸易许可和原产地证书申领等全流程电子化服务，为进出境人员提供便利化服务，完善在线收付汇、出口退税申报、商品溯源等功能，共享国际贸易链条信息，支持扩大跨部门联网核查监管证件范围。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对国际贸易单一窗口向申报人提供的服务。第一项取「申报人」这类主体或条件，第二项取「进出口货物申报」这类对应事项。
def listedPair_09cb5b8524e2_32 (scope item : String) : Bool :=
  (["申报人"] : List String).contains scope && (["进出口货物申报", "运输工具申报", "税费支付"] : List String).contains item
theorem rule_09cb5b8524e2_32 (s i : String) :
    listedPair_09cb5b8524e2_32 s i = true ↔ s ∈ (["申报人"] : List String) ∧ i ∈ (["进出口货物申报", "运输工具申报", "税费支付"] : List String) := by
  simp only [listedPair_09cb5b8524e2_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_09cb5b8524e2_32 "申报人" "进出口货物申报" = true := by decide
example : listedPair_09cb5b8524e2_32 "申报人" "税费支付" = true := by decide
example : listedPair_09cb5b8524e2_32 "申报人" "未列事项" = false := by decide
example : listedPair_09cb5b8524e2_32 "未列对象" "税费支付" = false := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十五条（节选）　依托国家统一平台，与其他省、自治区、直辖市共同促进数字认证、电子证照等跨区域互通互认，支撑政务服务跨区域协同。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限依托国家统一平台的跨区域互通互认。第一项取「其他省」这类主体或条件，第二项取「数字认证」这类对应事项。
def listedPair_183c35c39f87_65 (scope item : String) : Bool :=
  (["其他省", "自治区", "直辖市"] : List String).contains scope && (["数字认证", "电子证照"] : List String).contains item
theorem rule_183c35c39f87_65 (s i : String) :
    listedPair_183c35c39f87_65 s i = true ↔ s ∈ (["其他省", "自治区", "直辖市"] : List String) ∧ i ∈ (["数字认证", "电子证照"] : List String) := by
  simp only [listedPair_183c35c39f87_65, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_183c35c39f87_65 "其他省" "数字认证" = true := by decide
example : listedPair_183c35c39f87_65 "直辖市" "电子证照" = true := by decide
example : listedPair_183c35c39f87_65 "其他省" "未列事项" = false := by decide
example : listedPair_183c35c39f87_65 "未列对象" "电子证照" = false := by decide

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五条（节选）　成都高新技术产业开发区管理委员会（以下简称管委会）为示范区管理机构，履行建设国家自主创新示范区职责，行使成都市人民政府赋予的规划、教育、科技、财政、土地、生态环境、市场监管等经济和社会管理权限。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对指定的管理机构身份。第一项取「成都高新技术产业开发区管理委员会」这类主体或条件，第二项取「示范区管理机构」这类对应事项。
def listedPair_98d30541d00d_5 (scope item : String) : Bool :=
  (["成都高新技术产业开发区管理委员会"] : List String).contains scope && (["示范区管理机构"] : List String).contains item
theorem rule_98d30541d00d_5 (s i : String) :
    listedPair_98d30541d00d_5 s i = true ↔ s ∈ (["成都高新技术产业开发区管理委员会"] : List String) ∧ i ∈ (["示范区管理机构"] : List String) := by
  simp only [listedPair_98d30541d00d_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_98d30541d00d_5 "成都高新技术产业开发区管理委员会" "示范区管理机构" = true := by decide
example : listedPair_98d30541d00d_5 "成都高新技术产业开发区管理委员会" "示范区管理机构" = true := by decide
example : listedPair_98d30541d00d_5 "成都高新技术产业开发区管理委员会" "未列事项" = false := by decide
example : listedPair_98d30541d00d_5 "未列对象" "示范区管理机构" = false := by decide

end LocalLaw.Supplement
