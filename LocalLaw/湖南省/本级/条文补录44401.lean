import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十九条（节选）　职工方和企业方可以就工资分配制度以及下列内容进行集体协商：（一）本企业最低工资标准；
适用对象与法定事项的地方条文列举
-/
-- 仅译双方可以集体协商的两类事项，不赋予单方决定权。第一项取「职工方」这类主体或条件，第二项取「工资分配制度」这类对应事项。
def listedPair_89b834292f78_19 (scope item : String) : Bool :=
  (["职工方", "企业方"] : List String).contains scope && (["工资分配制度", "本企业最低工资标准"] : List String).contains item
theorem rule_89b834292f78_19 (s i : String) :
    listedPair_89b834292f78_19 s i = true ↔ s ∈ (["职工方", "企业方"] : List String) ∧ i ∈ (["工资分配制度", "本企业最低工资标准"] : List String) := by
  simp only [listedPair_89b834292f78_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_89b834292f78_19 "职工方" "工资分配制度" = true := by decide
example : listedPair_89b834292f78_19 "企业方" "本企业最低工资标准" = true := by decide
example : listedPair_89b834292f78_19 "职工方" "未列事项" = false := by decide
example : listedPair_89b834292f78_19 "未列对象" "本企业最低工资标准" = false := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第四十条（节选）　军事港口和渔业港口不适用本办法。
适用对象与法定事项的地方条文列举
-/
-- 本条明列的适用排除对象。第一项取「军事港口」这类主体或条件，第二项取「不适用本办法」这类对应事项。
def listedPair_45418695b22d_40 (scope item : String) : Bool :=
  (["军事港口", "渔业港口"] : List String).contains scope && (["不适用本办法"] : List String).contains item
theorem rule_45418695b22d_40 (s i : String) :
    listedPair_45418695b22d_40 s i = true ↔ s ∈ (["军事港口", "渔业港口"] : List String) ∧ i ∈ (["不适用本办法"] : List String) := by
  simp only [listedPair_45418695b22d_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_45418695b22d_40 "军事港口" "不适用本办法" = true := by decide
example : listedPair_45418695b22d_40 "渔业港口" "不适用本办法" = true := by decide
example : listedPair_45418695b22d_40 "军事港口" "未列事项" = false := by decide
example : listedPair_45418695b22d_40 "未列对象" "不适用本办法" = false := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第七条（节选）　鼓励和支持林业有害生物防治检疫科学研究，引进、推广和应用先进技术，提高防治检疫科技水平。
适用对象与法定事项的地方条文列举
-/
-- 只表示对先进技术引进、推广和应用的鼓励与支持。第一项取「林业有害生物防治检疫」这类主体或条件，第二项取「引进」这类对应事项。
def listedPair_0dada6e1046a_7 (scope item : String) : Bool :=
  (["林业有害生物防治检疫"] : List String).contains scope && (["引进", "推广", "应用"] : List String).contains item
theorem rule_0dada6e1046a_7 (s i : String) :
    listedPair_0dada6e1046a_7 s i = true ↔ s ∈ (["林业有害生物防治检疫"] : List String) ∧ i ∈ (["引进", "推广", "应用"] : List String) := by
  simp only [listedPair_0dada6e1046a_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0dada6e1046a_7 "林业有害生物防治检疫" "引进" = true := by decide
example : listedPair_0dada6e1046a_7 "林业有害生物防治检疫" "应用" = true := by decide
example : listedPair_0dada6e1046a_7 "林业有害生物防治检疫" "未列事项" = false := by decide
example : listedPair_0dada6e1046a_7 "未列对象" "应用" = false := by decide

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十六条（节选）　科研开发机构、高等院校应当通过举办讲座、开放实验室、提供咨询等形式，向社会宣传科学思想、科学方法和科学知识。
适用对象与法定事项的地方条文列举
-/
-- 条列机构面向社会开展科普的示例形式。第一项取「科研开发机构」这类主体或条件，第二项取「举办讲座」这类对应事项。
def listedPair_b78ca03ad620_16 (scope item : String) : Bool :=
  (["科研开发机构", "高等院校"] : List String).contains scope && (["举办讲座", "开放实验室", "提供咨询"] : List String).contains item
theorem rule_b78ca03ad620_16 (s i : String) :
    listedPair_b78ca03ad620_16 s i = true ↔ s ∈ (["科研开发机构", "高等院校"] : List String) ∧ i ∈ (["举办讲座", "开放实验室", "提供咨询"] : List String) := by
  simp only [listedPair_b78ca03ad620_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b78ca03ad620_16 "科研开发机构" "举办讲座" = true := by decide
example : listedPair_b78ca03ad620_16 "高等院校" "提供咨询" = true := by decide
example : listedPair_b78ca03ad620_16 "科研开发机构" "未列事项" = false := by decide
example : listedPair_b78ca03ad620_16 "未列对象" "提供咨询" = false := by decide

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十四条（节选）　鼓励企业建立有利于技术创新的分配制度，对科学技术人员及有关管理人员实行高薪聘任、技术入股、股权奖励等激励机制。
适用对象与法定事项的地方条文列举
-/
-- 鼓励企业实行的激励机制及适用人员。第一项取「科学技术人员」这类主体或条件，第二项取「高薪聘任」这类对应事项。
def listedPair_93489db5f353_24 (scope item : String) : Bool :=
  (["科学技术人员", "有关管理人员"] : List String).contains scope && (["高薪聘任", "技术入股", "股权奖励"] : List String).contains item
theorem rule_93489db5f353_24 (s i : String) :
    listedPair_93489db5f353_24 s i = true ↔ s ∈ (["科学技术人员", "有关管理人员"] : List String) ∧ i ∈ (["高薪聘任", "技术入股", "股权奖励"] : List String) := by
  simp only [listedPair_93489db5f353_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_93489db5f353_24 "科学技术人员" "高薪聘任" = true := by decide
example : listedPair_93489db5f353_24 "有关管理人员" "股权奖励" = true := by decide
example : listedPair_93489db5f353_24 "科学技术人员" "未列事项" = false := by decide
example : listedPair_93489db5f353_24 "未列对象" "股权奖励" = false := by decide

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第一条（节选）　为了保护和合理利用野生动植物资源，拯救濒临灭绝的物种，保持自然生态平衡，维护生物安全和生态安全，切实保障人民群众生命健康安全，根据宪法和法律的有关规定，结合我省实际情况，制定本条例。
适用对象与法定事项的地方条文列举
-/
-- 仅列本条例制定依据及部分共同立法目的。第一项取「宪法」这类主体或条件，第二项取「拯救濒临灭绝的物种」这类对应事项。
def listedPair_34c58cabc6c3_1 (scope item : String) : Bool :=
  (["宪法", "法律"] : List String).contains scope && (["拯救濒临灭绝的物种", "保持自然生态平衡", "维护生物安全和生态安全"] : List String).contains item
theorem rule_34c58cabc6c3_1 (s i : String) :
    listedPair_34c58cabc6c3_1 s i = true ↔ s ∈ (["宪法", "法律"] : List String) ∧ i ∈ (["拯救濒临灭绝的物种", "保持自然生态平衡", "维护生物安全和生态安全"] : List String) := by
  simp only [listedPair_34c58cabc6c3_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34c58cabc6c3_1 "宪法" "拯救濒临灭绝的物种" = true := by decide
example : listedPair_34c58cabc6c3_1 "法律" "维护生物安全和生态安全" = true := by decide
example : listedPair_34c58cabc6c3_1 "宪法" "未列事项" = false := by decide
example : listedPair_34c58cabc6c3_1 "未列对象" "维护生物安全和生态安全" = false := by decide

end LocalLaw.Supplement
