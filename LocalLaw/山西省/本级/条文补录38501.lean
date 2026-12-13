import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第二条（节选）　本条例所称万家寨引黄工程，包括输水隧道、渠道、涵（管）、渡槽、泵站、阀室（井）、水闸、调蓄工程、弃渣场、管理站、变电站、监测设备以及输电线路、通信线路、专用公路、标志物等各类配套设施。
地方办理机关、事项与适用对象
-/
-- 核对列举的部分配套设施。第一项取「万家寨引黄工程」这类主体或条件，第二项取「输水隧道」这类对应事项。
def listedPair_8e94426cd2ad_2 (scope item : String) : Bool :=
  (["万家寨引黄工程"] : List String).contains scope && (["输水隧道", "渠道", "涵（管）", "渡槽", "泵站"] : List String).contains item
theorem rule_8e94426cd2ad_2 (s i : String) :
    listedPair_8e94426cd2ad_2 s i = true ↔ s ∈ (["万家寨引黄工程"] : List String) ∧ i ∈ (["输水隧道", "渠道", "涵（管）", "渡槽", "泵站"] : List String) := by
  simp only [listedPair_8e94426cd2ad_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8e94426cd2ad_2 "万家寨引黄工程" "输水隧道" = true := by decide
example : listedPair_8e94426cd2ad_2 "万家寨引黄工程" "泵站" = true := by decide
example : listedPair_8e94426cd2ad_2 "万家寨引黄工程" "未列事项" = false := by decide
example : listedPair_8e94426cd2ad_2 "未列对象" "泵站" = false := by decide

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第七条（节选）　在引黄工程保护范围内，禁止从事第五条第二款第（一）、（二）、（三）项的行为。
地方办理机关、事项与适用对象
-/
-- 限第五条第二款的三项引致禁止行为编号。第一项取「引黄工程保护范围」这类主体或条件，第二项取「第（一）」这类对应事项。
def listedPair_8e94426cd2ad_7 (scope item : String) : Bool :=
  (["引黄工程保护范围"] : List String).contains scope && (["第（一）", "（二）", "（三）"] : List String).contains item
theorem rule_8e94426cd2ad_7 (s i : String) :
    listedPair_8e94426cd2ad_7 s i = true ↔ s ∈ (["引黄工程保护范围"] : List String) ∧ i ∈ (["第（一）", "（二）", "（三）"] : List String) := by
  simp only [listedPair_8e94426cd2ad_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8e94426cd2ad_7 "引黄工程保护范围" "第（一）" = true := by decide
example : listedPair_8e94426cd2ad_7 "引黄工程保护范围" "（三）" = true := by decide
example : listedPair_8e94426cd2ad_7 "引黄工程保护范围" "未列事项" = false := by decide
example : listedPair_8e94426cd2ad_7 "未列对象" "（三）" = false := by decide

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第六条（节选）　人大街道工委办理常务委员会交办的监督、选举以及其他工作。
地方办理机关、事项与适用对象
-/
-- 核对常务委员会交办时明确列出的工作类别。第一项取「人大街道工委」这类主体或条件，第二项取「监督」这类对应事项。
def listedPair_0a8363e350aa_6 (scope item : String) : Bool :=
  (["人大街道工委"] : List String).contains scope && (["监督", "选举"] : List String).contains item
theorem rule_0a8363e350aa_6 (s i : String) :
    listedPair_0a8363e350aa_6 s i = true ↔ s ∈ (["人大街道工委"] : List String) ∧ i ∈ (["监督", "选举"] : List String) := by
  simp only [listedPair_0a8363e350aa_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a8363e350aa_6 "人大街道工委" "监督" = true := by decide
example : listedPair_0a8363e350aa_6 "人大街道工委" "选举" = true := by decide
example : listedPair_0a8363e350aa_6 "人大街道工委" "未列事项" = false := by decide
example : listedPair_0a8363e350aa_6 "未列对象" "选举" = false := by decide

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第五十二条（节选）　常务委员会有关保护妇女儿童合法权益方面的工作，由妇女儿童工作组承办。
地方办理机关、事项与适用对象
-/
-- 限承办常务委员会所涉工作的主体。第一项取「保护妇女儿童合法权益」这类主体或条件，第二项取「妇女儿童工作组」这类对应事项。
def listedPair_091aa65d4696_52 (scope item : String) : Bool :=
  (["保护妇女儿童合法权益"] : List String).contains scope && (["妇女儿童工作组"] : List String).contains item
theorem rule_091aa65d4696_52 (s i : String) :
    listedPair_091aa65d4696_52 s i = true ↔ s ∈ (["保护妇女儿童合法权益"] : List String) ∧ i ∈ (["妇女儿童工作组"] : List String) := by
  simp only [listedPair_091aa65d4696_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_091aa65d4696_52 "保护妇女儿童合法权益" "妇女儿童工作组" = true := by decide
example : listedPair_091aa65d4696_52 "保护妇女儿童合法权益" "妇女儿童工作组" = true := by decide
example : listedPair_091aa65d4696_52 "保护妇女儿童合法权益" "未列事项" = false := by decide
example : listedPair_091aa65d4696_52 "未列对象" "妇女儿童工作组" = false := by decide

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第十六条（节选）　建设省、市、县一体化的在线政务服务平台，实现与省投资项目在线审批监管平台、工程建设项目审批管理平台和省信用信息共享平台的互联互通。
地方办理机关、事项与适用对象
-/
-- 限一体化平台要互联互通的三个对象。第一项取「在线政务服务平台」这类主体或条件，第二项取「省投资项目在线审批监管平台」这类对应事项。
def listedPair_b55ef44ffe1b_16 (scope item : String) : Bool :=
  (["在线政务服务平台"] : List String).contains scope && (["省投资项目在线审批监管平台", "工程建设项目审批管理平台", "省信用信息共享平台"] : List String).contains item
theorem rule_b55ef44ffe1b_16 (s i : String) :
    listedPair_b55ef44ffe1b_16 s i = true ↔ s ∈ (["在线政务服务平台"] : List String) ∧ i ∈ (["省投资项目在线审批监管平台", "工程建设项目审批管理平台", "省信用信息共享平台"] : List String) := by
  simp only [listedPair_b55ef44ffe1b_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b55ef44ffe1b_16 "在线政务服务平台" "省投资项目在线审批监管平台" = true := by decide
example : listedPair_b55ef44ffe1b_16 "在线政务服务平台" "省信用信息共享平台" = true := by decide
example : listedPair_b55ef44ffe1b_16 "在线政务服务平台" "未列事项" = false := by decide
example : listedPair_b55ef44ffe1b_16 "未列对象" "省信用信息共享平台" = false := by decide

end LocalLaw.Supplement
