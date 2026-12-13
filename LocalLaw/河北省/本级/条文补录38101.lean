import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第十一条（节选）　本省加强与北京市、天津市和其他地区的交流合作，深化商事制度协同改革，推进协同监管，强化政务服务合作，促进跨境贸易协同开放发展，推动知识产权全链条协同保护，破解制约经营主体发展的区域性体制机制障碍，推动资源共享、互认互通、高效协作、同事同标、协同开放，共同营造京津冀一流营商环境，促进区域协同发展。
区域协作及地方政策中明确对应的对象与事项
-/
-- 本省与列明地区交流合作中的事项。第一项取「北京市」这类主体或条件，第二项取「商事制度协同改革」这类对应事项。
def listedPair_3fa898fd068d_11 (scope item : String) : Bool :=
  (["北京市", "天津市"] : List String).contains scope && (["商事制度协同改革", "协同监管", "政务服务合作"] : List String).contains item
theorem rule_3fa898fd068d_11 (s i : String) :
    listedPair_3fa898fd068d_11 s i = true ↔ s ∈ (["北京市", "天津市"] : List String) ∧ i ∈ (["商事制度协同改革", "协同监管", "政务服务合作"] : List String) := by
  simp only [listedPair_3fa898fd068d_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3fa898fd068d_11 "北京市" "商事制度协同改革" = true := by decide
example : listedPair_3fa898fd068d_11 "天津市" "政务服务合作" = true := by decide
example : listedPair_3fa898fd068d_11 "北京市" "未列事项" = false := by decide
example : listedPair_3fa898fd068d_11 "未列对象" "政务服务合作" = false := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第八条（节选）　加强与北京市、天津市献血工作合作，推动实现信息互通共享，在血液使用、宣传招募、技术培训、血液质量管理等方面共享经验、统一标准、深化合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限献血工作跨地区合作的信息共享目标。第一项取「北京市」这类主体或条件，第二项取「信息互通共享」这类对应事项。
def listedPair_f605177db084_8 (scope item : String) : Bool :=
  (["北京市", "天津市"] : List String).contains scope && (["信息互通共享"] : List String).contains item
theorem rule_f605177db084_8 (s i : String) :
    listedPair_f605177db084_8 s i = true ↔ s ∈ (["北京市", "天津市"] : List String) ∧ i ∈ (["信息互通共享"] : List String) := by
  simp only [listedPair_f605177db084_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f605177db084_8 "北京市" "信息互通共享" = true := by decide
example : listedPair_f605177db084_8 "天津市" "信息互通共享" = true := by decide
example : listedPair_f605177db084_8 "北京市" "未列事项" = false := by decide
example : listedPair_f605177db084_8 "未列对象" "信息互通共享" = false := by decide

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十七条（节选）　雄安新区应当推动开放型平台、"一带一路"国际合作平台建设，推动与相关国家和地区的交流合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 新区应推动建设的平台，国际合作平台限原文指定倡议。第一项取「雄安新区」这类主体或条件，第二项取「开放型平台」这类对应事项。
def listedPair_c3cbbfd622d8_47 (scope item : String) : Bool :=
  (["雄安新区"] : List String).contains scope && (["开放型平台", "国际合作平台"] : List String).contains item
theorem rule_c3cbbfd622d8_47 (s i : String) :
    listedPair_c3cbbfd622d8_47 s i = true ↔ s ∈ (["雄安新区"] : List String) ∧ i ∈ (["开放型平台", "国际合作平台"] : List String) := by
  simp only [listedPair_c3cbbfd622d8_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c3cbbfd622d8_47 "雄安新区" "开放型平台" = true := by decide
example : listedPair_c3cbbfd622d8_47 "雄安新区" "国际合作平台" = true := by decide
example : listedPair_c3cbbfd622d8_47 "雄安新区" "未列事项" = false := by decide
example : listedPair_c3cbbfd622d8_47 "未列对象" "国际合作平台" = false := by decide

end LocalLaw.Supplement
