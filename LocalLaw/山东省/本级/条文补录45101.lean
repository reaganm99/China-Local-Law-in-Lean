import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三条（节选）　军事设施保护实行分类保护、确保重点的方针，遵循军地共管、协调发展的原则。
地方条文的公共服务对象和行政事项
-/
-- 只译该项工作的共同管理与发展原则。第一项取「军事设施保护」这类主体或条件，第二项取「军地共管」这类对应事项。
def listedPair_09fa367ed826_3 (scope item : String) : Bool :=
  (["军事设施保护"] : List String).contains scope && (["军地共管", "协调发展"] : List String).contains item
theorem rule_09fa367ed826_3 (s i : String) :
    listedPair_09fa367ed826_3 s i = true ↔ s ∈ (["军事设施保护"] : List String) ∧ i ∈ (["军地共管", "协调发展"] : List String) := by
  simp only [listedPair_09fa367ed826_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_09fa367ed826_3 "军事设施保护" "军地共管" = true := by decide
example : listedPair_09fa367ed826_3 "军事设施保护" "协调发展" = true := by decide
example : listedPair_09fa367ed826_3 "军事设施保护" "未列事项" = false := by decide
example : listedPair_09fa367ed826_3 "未列对象" "协调发展" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十条（节选）　军事禁区、军事管理区的确定及其范围的划定，以及军事禁区外围安全控制范围的划定，适用《中华人民共和国军事设施保护法》《中华人民共和国军事设施保护法实施办法》和国家其他有关规定。
地方条文的公共服务对象和行政事项
-/
-- 仅列区域确定与范围划定适用的两部依据文件。第一项取「军事禁区」这类主体或条件，第二项取「《中华人民共和国军事设施保护法》」这类对应事项。
def listedPair_09fa367ed826_10 (scope item : String) : Bool :=
  (["军事禁区", "军事管理区"] : List String).contains scope && (["《中华人民共和国军事设施保护法》", "《中华人民共和国军事设施保护法实施办法》"] : List String).contains item
theorem rule_09fa367ed826_10 (s i : String) :
    listedPair_09fa367ed826_10 s i = true ↔ s ∈ (["军事禁区", "军事管理区"] : List String) ∧ i ∈ (["《中华人民共和国军事设施保护法》", "《中华人民共和国军事设施保护法实施办法》"] : List String) := by
  simp only [listedPair_09fa367ed826_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_09fa367ed826_10 "军事禁区" "《中华人民共和国军事设施保护法》" = true := by decide
example : listedPair_09fa367ed826_10 "军事管理区" "《中华人民共和国军事设施保护法实施办法》" = true := by decide
example : listedPair_09fa367ed826_10 "军事禁区" "未列事项" = false := by decide
example : listedPair_09fa367ed826_10 "未列对象" "《中华人民共和国军事设施保护法实施办法》" = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十条（节选）　人民防空通信、警报设施平时应当为抢险救灾服务。
地方条文的公共服务对象和行政事项
-/
-- 民防通信警报设施在非战时的公益用途。第一项取「平时」这类主体或条件，第二项取「抢险救灾」这类对应事项。
def listedPair_ff7f1656ee46_30 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["抢险救灾"] : List String).contains item
theorem rule_ff7f1656ee46_30 (s i : String) :
    listedPair_ff7f1656ee46_30 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["抢险救灾"] : List String) := by
  simp only [listedPair_ff7f1656ee46_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff7f1656ee46_30 "平时" "抢险救灾" = true := by decide
example : listedPair_ff7f1656ee46_30 "平时" "抢险救灾" = true := by decide
example : listedPair_ff7f1656ee46_30 "平时" "未列事项" = false := by decide
example : listedPair_ff7f1656ee46_30 "未列对象" "抢险救灾" = false := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十三条（节选）　公安、发展改革、交通运输、农业、商务、卫生和计划生育、环境保护、工商行政管理、质量技术监督、食品药品监督管理、安全生产监督管理、海关等部门应当在职责范围内，加强对麻醉药品、精神药品、易制毒化学品及其生产经营者的监督管理，建立信息共享、动态管理、流向追溯、责任倒查等制度，提高管理效能。
地方条文的公共服务对象和行政事项
-/
-- 限各主管部门在本条职责范围内应当建立的管理制度。第一项取「公安」这类主体或条件，第二项取「信息共享」这类对应事项。
def listedPair_6858842852fa_23 (scope item : String) : Bool :=
  (["公安", "发展改革", "交通运输", "农业", "商务", "卫生和计划生育", "环境保护", "工商行政管理", "质量技术监督", "食品药品监督管理", "安全生产监督管理", "海关"] : List String).contains scope && (["信息共享", "动态管理", "流向追溯", "责任倒查"] : List String).contains item
theorem rule_6858842852fa_23 (s i : String) :
    listedPair_6858842852fa_23 s i = true ↔ s ∈ (["公安", "发展改革", "交通运输", "农业", "商务", "卫生和计划生育", "环境保护", "工商行政管理", "质量技术监督", "食品药品监督管理", "安全生产监督管理", "海关"] : List String) ∧ i ∈ (["信息共享", "动态管理", "流向追溯", "责任倒查"] : List String) := by
  simp only [listedPair_6858842852fa_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6858842852fa_23 "公安" "信息共享" = true := by decide
example : listedPair_6858842852fa_23 "海关" "责任倒查" = true := by decide
example : listedPair_6858842852fa_23 "公安" "未列事项" = false := by decide
example : listedPair_6858842852fa_23 "未列对象" "责任倒查" = false := by decide

end LocalLaw.Supplement
