import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第三条（节选）　青海湖景区范围以国务院批准的《青海湖国家级风景名胜区总体规划》确定的范围为准。
制度、人员、事项和地区的法定对应
-/
-- 范围以国务院批准的规划为准。第一项取「青海湖景区」这类主体或条件，第二项取「青海湖国家级风景名胜区总体规划」这类对应事项。
def listedPair_ca7e241896f9_3 (scope item : String) : Bool :=
  (["青海湖景区"] : List String).contains scope && (["青海湖国家级风景名胜区总体规划"] : List String).contains item
theorem rule_ca7e241896f9_3 (s i : String) :
    listedPair_ca7e241896f9_3 s i = true ↔ s ∈ (["青海湖景区"] : List String) ∧ i ∈ (["青海湖国家级风景名胜区总体规划"] : List String) := by
  simp only [listedPair_ca7e241896f9_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca7e241896f9_3 "青海湖景区" "青海湖国家级风景名胜区总体规划" = true := by decide
example : listedPair_ca7e241896f9_3 "青海湖景区" "青海湖国家级风景名胜区总体规划" = true := by decide
example : listedPair_ca7e241896f9_3 "青海湖景区" "未列事项" = false := by decide
example : listedPair_ca7e241896f9_3 "未列对象" "青海湖国家级风景名胜区总体规划" = false := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第四条（节选）　青海湖流域生态环境保护以维护生物多样性和保护自然生态系统为目标，以水体、湿地、植被、野生动物为重点，妥善处理生态环境保护与经济建设和农牧民利益的关系，全面规划，统一领导，分级负责，归口管理。
制度、人员、事项和地区的法定对应
-/
-- 保护重点。第一项取「青海湖流域生态环境保护」这类主体或条件，第二项取「水体」这类对应事项。
def listedPair_4ca40e61779d_4 (scope item : String) : Bool :=
  (["青海湖流域生态环境保护"] : List String).contains scope && (["水体", "湿地", "植被", "野生动物"] : List String).contains item
theorem rule_4ca40e61779d_4 (s i : String) :
    listedPair_4ca40e61779d_4 s i = true ↔ s ∈ (["青海湖流域生态环境保护"] : List String) ∧ i ∈ (["水体", "湿地", "植被", "野生动物"] : List String) := by
  simp only [listedPair_4ca40e61779d_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4ca40e61779d_4 "青海湖流域生态环境保护" "水体" = true := by decide
example : listedPair_4ca40e61779d_4 "青海湖流域生态环境保护" "野生动物" = true := by decide
example : listedPair_4ca40e61779d_4 "青海湖流域生态环境保护" "未列事项" = false := by decide
example : listedPair_4ca40e61779d_4 "未列对象" "野生动物" = false := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十二条（节选）　乡、民族乡、镇人民代表大会每次会议举行预备会议，通过会议议程、选举主席团和其他事项。
制度、人员、事项和地区的法定对应
-/
-- 每次人大会议预备会议列明事项。第一项取「乡」这类主体或条件，第二项取「通过会议议程」这类对应事项。
def listedPair_9b97a36c3f65_12 (scope item : String) : Bool :=
  (["乡", "民族乡", "镇"] : List String).contains scope && (["通过会议议程", "选举主席团"] : List String).contains item
theorem rule_9b97a36c3f65_12 (s i : String) :
    listedPair_9b97a36c3f65_12 s i = true ↔ s ∈ (["乡", "民族乡", "镇"] : List String) ∧ i ∈ (["通过会议议程", "选举主席团"] : List String) := by
  simp only [listedPair_9b97a36c3f65_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b97a36c3f65_12 "乡" "通过会议议程" = true := by decide
example : listedPair_9b97a36c3f65_12 "镇" "选举主席团" = true := by decide
example : listedPair_9b97a36c3f65_12 "乡" "未列事项" = false := by decide
example : listedPair_9b97a36c3f65_12 "未列对象" "选举主席团" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十四条（节选）　批准撤换西宁市、海东市、各自治州人民法院院长职务。
制度、人员、事项和地区的法定对应
-/
-- 批准撤换职务的对应地区，检察机关另计。第一项取「西宁市」这类主体或条件，第二项取「人民法院院长职务」这类对应事项。
def listedPair_68dd06430c95_14 (scope item : String) : Bool :=
  (["西宁市", "海东市", "各自治州"] : List String).contains scope && (["人民法院院长职务"] : List String).contains item
theorem rule_68dd06430c95_14 (s i : String) :
    listedPair_68dd06430c95_14 s i = true ↔ s ∈ (["西宁市", "海东市", "各自治州"] : List String) ∧ i ∈ (["人民法院院长职务"] : List String) := by
  simp only [listedPair_68dd06430c95_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_68dd06430c95_14 "西宁市" "人民法院院长职务" = true := by decide
example : listedPair_68dd06430c95_14 "各自治州" "人民法院院长职务" = true := by decide
example : listedPair_68dd06430c95_14 "西宁市" "未列事项" = false := by decide
example : listedPair_68dd06430c95_14 "未列对象" "人民法院院长职务" = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第四条（节选）　儿童免疫实行有计划的免疫预防接种和预防接种证制度。
制度、人员、事项和地区的法定对应
-/
-- 原文明列的行政制度。第一项取「儿童免疫」这类主体或条件，第二项取「有计划的免疫预防接种」这类对应事项。
def listedPair_b889432c816e_4 (scope item : String) : Bool :=
  (["儿童免疫"] : List String).contains scope && (["有计划的免疫预防接种", "预防接种证制度"] : List String).contains item
theorem rule_b889432c816e_4 (s i : String) :
    listedPair_b889432c816e_4 s i = true ↔ s ∈ (["儿童免疫"] : List String) ∧ i ∈ (["有计划的免疫预防接种", "预防接种证制度"] : List String) := by
  simp only [listedPair_b889432c816e_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b889432c816e_4 "儿童免疫" "有计划的免疫预防接种" = true := by decide
example : listedPair_b889432c816e_4 "儿童免疫" "预防接种证制度" = true := by decide
example : listedPair_b889432c816e_4 "儿童免疫" "未列事项" = false := by decide
example : listedPair_b889432c816e_4 "未列对象" "预防接种证制度" = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十二条（节选）　儿童计划免疫专用的冷链设备，列入使用单位的固定资产，必须用于儿童计划免疫工作，严禁挪作他用。
制度、人员、事项和地区的法定对应
-/
-- 专用于儿童计划免疫的设备纳入使用单位的资产类别。第一项取「冷链设备」这类主体或条件，第二项取「固定资产」这类对应事项。
def listedPair_b889432c816e_12 (scope item : String) : Bool :=
  (["冷链设备"] : List String).contains scope && (["固定资产"] : List String).contains item
theorem rule_b889432c816e_12 (s i : String) :
    listedPair_b889432c816e_12 s i = true ↔ s ∈ (["冷链设备"] : List String) ∧ i ∈ (["固定资产"] : List String) := by
  simp only [listedPair_b889432c816e_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b889432c816e_12 "冷链设备" "固定资产" = true := by decide
example : listedPair_b889432c816e_12 "冷链设备" "固定资产" = true := by decide
example : listedPair_b889432c816e_12 "冷链设备" "未列事项" = false := by decide
example : listedPair_b889432c816e_12 "未列对象" "固定资产" = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十六条（节选）　户籍管理机关、托幼机构、小学在办理儿童落户、入托、入学手续时，应当查验《预防接种证》，发现未按规定接种的儿童，应当通知当地预防保健机构及时补种。
制度、人员、事项和地区的法定对应
-/
-- 分别办理儿童落户入托入学时查验的证件。第一项取「户籍管理机关」这类主体或条件，第二项取「预防接种证」这类对应事项。
def listedPair_b889432c816e_16 (scope item : String) : Bool :=
  (["户籍管理机关", "托幼机构", "小学"] : List String).contains scope && (["预防接种证"] : List String).contains item
theorem rule_b889432c816e_16 (s i : String) :
    listedPair_b889432c816e_16 s i = true ↔ s ∈ (["户籍管理机关", "托幼机构", "小学"] : List String) ∧ i ∈ (["预防接种证"] : List String) := by
  simp only [listedPair_b889432c816e_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b889432c816e_16 "户籍管理机关" "预防接种证" = true := by decide
example : listedPair_b889432c816e_16 "小学" "预防接种证" = true := by decide
example : listedPair_b889432c816e_16 "户籍管理机关" "未列事项" = false := by decide
example : listedPair_b889432c816e_16 "未列对象" "预防接种证" = false := by decide

end LocalLaw.Supplement
