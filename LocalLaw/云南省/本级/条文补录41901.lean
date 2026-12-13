import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第一条（节选）　为发展专业技术人员继续教育事业，不断提高专业技术人员的科学技术水平，推动我省经济建设和社会发展，
地方条文中可独立核对的职责、事项和对象
-/
-- 立法目的的两项内容。第一项取「专业技术人员继续教育」这类主体或条件，第二项取「提高专业技术人员的科学技术水平」这类对应事项。
def listedPair_8d91c83b2b61_1 (scope item : String) : Bool :=
  (["专业技术人员继续教育"] : List String).contains scope && (["提高专业技术人员的科学技术水平", "经济建设和社会发展"] : List String).contains item
theorem rule_8d91c83b2b61_1 (s i : String) :
    listedPair_8d91c83b2b61_1 s i = true ↔ s ∈ (["专业技术人员继续教育"] : List String) ∧ i ∈ (["提高专业技术人员的科学技术水平", "经济建设和社会发展"] : List String) := by
  simp only [listedPair_8d91c83b2b61_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d91c83b2b61_1 "专业技术人员继续教育" "提高专业技术人员的科学技术水平" = true := by decide
example : listedPair_8d91c83b2b61_1 "专业技术人员继续教育" "经济建设和社会发展" = true := by decide
example : listedPair_8d91c83b2b61_1 "专业技术人员继续教育" "未列事项" = false := by decide
example : listedPair_8d91c83b2b61_1 "未列对象" "经济建设和社会发展" = false := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四十三条（节选）　违反本条例第二十条、第三十三条规定的，给予警告，
地方条文中可独立核对的职责、事项和对象
-/
-- 违反所列条文时的警告处理，其他后果另计。第一项取「第二十条」这类主体或条件，第二项取「警告」这类对应事项。
def listedPair_2599469c35d0_43 (scope item : String) : Bool :=
  (["第二十条", "第三十三条"] : List String).contains scope && (["警告"] : List String).contains item
theorem rule_2599469c35d0_43 (s i : String) :
    listedPair_2599469c35d0_43 s i = true ↔ s ∈ (["第二十条", "第三十三条"] : List String) ∧ i ∈ (["警告"] : List String) := by
  simp only [listedPair_2599469c35d0_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2599469c35d0_43 "第二十条" "警告" = true := by decide
example : listedPair_2599469c35d0_43 "第三十三条" "警告" = true := by decide
example : listedPair_2599469c35d0_43 "第二十条" "未列事项" = false := by decide
example : listedPair_2599469c35d0_43 "未列对象" "警告" = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十二条（节选）　国防教育应当按照下列规定组织实施：（一）对国防教育的普及对象，主要利用新闻媒体和国防教育日、重要节日、纪念日等时机进行宣传、普及；
地方条文中可独立核对的职责、事项和对象
-/
-- 面向普及对象开展宣传的时机。第一项取「普及对象」这类主体或条件，第二项取「国防教育日」这类对应事项。
def listedPair_d16edf810fe1_12 (scope item : String) : Bool :=
  (["普及对象"] : List String).contains scope && (["国防教育日", "重要节日", "纪念日"] : List String).contains item
theorem rule_d16edf810fe1_12 (s i : String) :
    listedPair_d16edf810fe1_12 s i = true ↔ s ∈ (["普及对象"] : List String) ∧ i ∈ (["国防教育日", "重要节日", "纪念日"] : List String) := by
  simp only [listedPair_d16edf810fe1_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d16edf810fe1_12 "普及对象" "国防教育日" = true := by decide
example : listedPair_d16edf810fe1_12 "普及对象" "纪念日" = true := by decide
example : listedPair_d16edf810fe1_12 "普及对象" "未列事项" = false := by decide
example : listedPair_d16edf810fe1_12 "未列对象" "纪念日" = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十四条（节选）　公民是自己健康的第一责任人，应当主动了解防艾知识，培养健康文明的生活方式，提高自我防范意识，
地方条文中可独立核对的职责、事项和对象
-/
-- 公民健康责任明列的事项。第一项取「公民」这类主体或条件，第二项取「主动了解防艾知识」这类对应事项。
def listedPair_e18947a3f914_14 (scope item : String) : Bool :=
  (["公民"] : List String).contains scope && (["主动了解防艾知识", "培养健康文明的生活方式", "提高自我防范意识"] : List String).contains item
theorem rule_e18947a3f914_14 (s i : String) :
    listedPair_e18947a3f914_14 s i = true ↔ s ∈ (["公民"] : List String) ∧ i ∈ (["主动了解防艾知识", "培养健康文明的生活方式", "提高自我防范意识"] : List String) := by
  simp only [listedPair_e18947a3f914_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e18947a3f914_14 "公民" "主动了解防艾知识" = true := by decide
example : listedPair_e18947a3f914_14 "公民" "提高自我防范意识" = true := by decide
example : listedPair_e18947a3f914_14 "公民" "未列事项" = false := by decide
example : listedPair_e18947a3f914_14 "未列对象" "提高自我防范意识" = false := by decide

end LocalLaw.Supplement
