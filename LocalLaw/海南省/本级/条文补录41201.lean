import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第九条（节选）　省人民政府和海南军区领导本省征兵工作，根据国务院、中央军委的征兵命令，确定市、县、自治县每年征集新兵的数量、范围、时间和其他要求。
地方机构、程序依据及政策事项
-/
-- 仅核对领导机关归属。第一项取「省人民政府」这类主体或条件，第二项取「本省征兵工作」这类对应事项。
def listedPair_01ae8465a5f7_9 (scope item : String) : Bool :=
  (["省人民政府", "海南军区"] : List String).contains scope && (["本省征兵工作"] : List String).contains item
theorem rule_01ae8465a5f7_9 (s i : String) :
    listedPair_01ae8465a5f7_9 s i = true ↔ s ∈ (["省人民政府", "海南军区"] : List String) ∧ i ∈ (["本省征兵工作"] : List String) := by
  simp only [listedPair_01ae8465a5f7_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_01ae8465a5f7_9 "省人民政府" "本省征兵工作" = true := by decide
example : listedPair_01ae8465a5f7_9 "海南军区" "本省征兵工作" = true := by decide
example : listedPair_01ae8465a5f7_9 "省人民政府" "未列事项" = false := by decide
example : listedPair_01ae8465a5f7_9 "未列对象" "本省征兵工作" = false := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第五十二条（节选）　本条例所称林木种质资源库，是指收集和保存林木种质资源的场所,包括原地保存、异地保存、设施保存等方式。
地方机构、程序依据及政策事项
-/
-- 法定定义所列的方式名称。第一项取「林木种质资源库」这类主体或条件，第二项取「原地保存」这类对应事项。
def listedPair_b74b4ce88ee8_52 (scope item : String) : Bool :=
  (["林木种质资源库"] : List String).contains scope && (["原地保存", "异地保存", "设施保存"] : List String).contains item
theorem rule_b74b4ce88ee8_52 (s i : String) :
    listedPair_b74b4ce88ee8_52 s i = true ↔ s ∈ (["林木种质资源库"] : List String) ∧ i ∈ (["原地保存", "异地保存", "设施保存"] : List String) := by
  simp only [listedPair_b74b4ce88ee8_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b74b4ce88ee8_52 "林木种质资源库" "原地保存" = true := by decide
example : listedPair_b74b4ce88ee8_52 "林木种质资源库" "设施保存" = true := by decide
example : listedPair_b74b4ce88ee8_52 "林木种质资源库" "未列事项" = false := by decide
example : listedPair_b74b4ce88ee8_52 "未列对象" "设施保存" = false := by decide

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第三条（节选）　法制宣传教育的对象是一切有接受教育能力的公民。重点是领导干部、公务员、青少年、农民、社区居民和企业经营管理人员。
地方机构、程序依据及政策事项
-/
-- 以有接受教育能力为前提的重点人群。第一项取「法制宣传教育」这类主体或条件，第二项取「领导干部」这类对应事项。
def listedPair_5f1c1849c1ef_3 (scope item : String) : Bool :=
  (["法制宣传教育"] : List String).contains scope && (["领导干部", "公务员", "青少年", "农民", "社区居民", "企业经营管理人员"] : List String).contains item
theorem rule_5f1c1849c1ef_3 (s i : String) :
    listedPair_5f1c1849c1ef_3 s i = true ↔ s ∈ (["法制宣传教育"] : List String) ∧ i ∈ (["领导干部", "公务员", "青少年", "农民", "社区居民", "企业经营管理人员"] : List String) := by
  simp only [listedPair_5f1c1849c1ef_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f1c1849c1ef_3 "法制宣传教育" "领导干部" = true := by decide
example : listedPair_5f1c1849c1ef_3 "法制宣传教育" "企业经营管理人员" = true := by decide
example : listedPair_5f1c1849c1ef_3 "法制宣传教育" "未列事项" = false := by decide
example : listedPair_5f1c1849c1ef_3 "未列对象" "企业经营管理人员" = false := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第五条（节选）　社会治安综合治理的目标是：社会稳定，重大恶性案件和多发性案件得到控制并逐步下降，社会丑恶现象减少，治安秩序良好，群众有安全感。
地方机构、程序依据及政策事项
-/
-- 列明的部分治理目标。第一项取「社会治安综合治理」这类主体或条件，第二项取「社会稳定」这类对应事项。
def listedPair_87004d71769d_5 (scope item : String) : Bool :=
  (["社会治安综合治理"] : List String).contains scope && (["社会稳定", "社会丑恶现象减少", "治安秩序良好"] : List String).contains item
theorem rule_87004d71769d_5 (s i : String) :
    listedPair_87004d71769d_5 s i = true ↔ s ∈ (["社会治安综合治理"] : List String) ∧ i ∈ (["社会稳定", "社会丑恶现象减少", "治安秩序良好"] : List String) := by
  simp only [listedPair_87004d71769d_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_87004d71769d_5 "社会治安综合治理" "社会稳定" = true := by decide
example : listedPair_87004d71769d_5 "社会治安综合治理" "治安秩序良好" = true := by decide
example : listedPair_87004d71769d_5 "社会治安综合治理" "未列事项" = false := by decide
example : listedPair_87004d71769d_5 "未列对象" "治安秩序良好" = false := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十七条（节选）　每年从省保险组织的人身意外伤害保险费中提取适当比例，作为支持维护社会治安群防群治工作和同违法犯罪分子作斗争致伤致残人员善后工作的专项开支。
地方机构、程序依据及政策事项
-/
-- 每年适当提取后的专项用途，人员限同违法犯罪分子斗争所致。第一项取「人身意外伤害保险费」这类主体或条件，第二项取「群防群治工作」这类对应事项。
def listedPair_87004d71769d_37 (scope item : String) : Bool :=
  (["人身意外伤害保险费"] : List String).contains scope && (["群防群治工作", "致伤致残人员善后工作"] : List String).contains item
theorem rule_87004d71769d_37 (s i : String) :
    listedPair_87004d71769d_37 s i = true ↔ s ∈ (["人身意外伤害保险费"] : List String) ∧ i ∈ (["群防群治工作", "致伤致残人员善后工作"] : List String) := by
  simp only [listedPair_87004d71769d_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_87004d71769d_37 "人身意外伤害保险费" "群防群治工作" = true := by decide
example : listedPair_87004d71769d_37 "人身意外伤害保险费" "致伤致残人员善后工作" = true := by decide
example : listedPair_87004d71769d_37 "人身意外伤害保险费" "未列事项" = false := by decide
example : listedPair_87004d71769d_37 "未列对象" "致伤致残人员善后工作" = false := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十六条（节选）　禁止在红树林湿地内排放有毒有害物质，排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物，或者设置排污口。
地方机构、程序依据及政策事项
-/
-- 禁止排放不符合水污染物排放标准的污水类别。第一项取「红树林湿地」这类主体或条件，第二项取「工业废水」这类对应事项。
def listedPair_81c924884f23_16 (scope item : String) : Bool :=
  (["红树林湿地"] : List String).contains scope && (["工业废水", "生活污水"] : List String).contains item
theorem rule_81c924884f23_16 (s i : String) :
    listedPair_81c924884f23_16 s i = true ↔ s ∈ (["红树林湿地"] : List String) ∧ i ∈ (["工业废水", "生活污水"] : List String) := by
  simp only [listedPair_81c924884f23_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_81c924884f23_16 "红树林湿地" "工业废水" = true := by decide
example : listedPair_81c924884f23_16 "红树林湿地" "生活污水" = true := by decide
example : listedPair_81c924884f23_16 "红树林湿地" "未列事项" = false := by decide
example : listedPair_81c924884f23_16 "未列对象" "生活污水" = false := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十一条（节选）　船舶载运易散发有毒有害气体、粉尘物质等货物，应当按照规定采取密闭或者其他防护措施。
地方机构、程序依据及政策事项
-/
-- 载运首句所列货物时按规定采用的替代选项。第一项取「船舶」这类主体或条件，第二项取「密闭」这类对应事项。
def listedPair_3ea86ae5dc84_31 (scope item : String) : Bool :=
  (["船舶"] : List String).contains scope && (["密闭", "其他防护措施"] : List String).contains item
theorem rule_3ea86ae5dc84_31 (s i : String) :
    listedPair_3ea86ae5dc84_31 s i = true ↔ s ∈ (["船舶"] : List String) ∧ i ∈ (["密闭", "其他防护措施"] : List String) := by
  simp only [listedPair_3ea86ae5dc84_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3ea86ae5dc84_31 "船舶" "密闭" = true := by decide
example : listedPair_3ea86ae5dc84_31 "船舶" "其他防护措施" = true := by decide
example : listedPair_3ea86ae5dc84_31 "船舶" "未列事项" = false := by decide
example : listedPair_3ea86ae5dc84_31 "未列对象" "其他防护措施" = false := by decide

end LocalLaw.Supplement
