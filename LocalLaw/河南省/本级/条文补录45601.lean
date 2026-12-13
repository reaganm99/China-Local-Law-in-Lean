import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第九条（节选）　反恐怖主义工作领导机构履行下列反恐怖主义工作职责：（一）制定反恐怖主义工作规划、年度计划，研究、协调重大问题，定期向同级党委、政府报告反恐怖主义工作情况；
公共服务及行政工作列举的职责
-/
-- 仅译第一项制定规划及年度计划、协调重大问题的行政职责。第一项取「反恐怖主义工作领导机构」这类主体或条件，第二项取「制定反恐怖主义工作规划」这类对应事项。
def listedPair_0534e4eb8b9b_9 (scope item : String) : Bool :=
  (["反恐怖主义工作领导机构"] : List String).contains scope && (["制定反恐怖主义工作规划", "年度计划", "协调重大问题"] : List String).contains item
theorem rule_0534e4eb8b9b_9 (s i : String) :
    listedPair_0534e4eb8b9b_9 s i = true ↔ s ∈ (["反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["制定反恐怖主义工作规划", "年度计划", "协调重大问题"] : List String) := by
  simp only [listedPair_0534e4eb8b9b_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0534e4eb8b9b_9 "反恐怖主义工作领导机构" "制定反恐怖主义工作规划" = true := by decide
example : listedPair_0534e4eb8b9b_9 "反恐怖主义工作领导机构" "协调重大问题" = true := by decide
example : listedPair_0534e4eb8b9b_9 "反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_0534e4eb8b9b_9 "未列对象" "协调重大问题" = false := by decide

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第六条（节选）　地方气象事业项目主要包括：（一）为当地经济建设和防灾减灾服务的大气探测、气候监测、气象通信、气象卫星遥感、气象灾害预警、森林火险等级预测预报、天气预报制作与发布等项目；
公共服务及行政工作列举的职责
-/
-- 仅译地方气象事业第一项，列出服务目的与项目。第一项取「当地经济建设」这类主体或条件，第二项取「大气探测」这类对应事项。
def listedPair_62eec632d8a4_6 (scope item : String) : Bool :=
  (["当地经济建设", "防灾减灾"] : List String).contains scope && (["大气探测", "气候监测", "气象通信", "气象卫星遥感", "气象灾害预警", "森林火险等级预测预报", "天气预报制作与发布"] : List String).contains item
theorem rule_62eec632d8a4_6 (s i : String) :
    listedPair_62eec632d8a4_6 s i = true ↔ s ∈ (["当地经济建设", "防灾减灾"] : List String) ∧ i ∈ (["大气探测", "气候监测", "气象通信", "气象卫星遥感", "气象灾害预警", "森林火险等级预测预报", "天气预报制作与发布"] : List String) := by
  simp only [listedPair_62eec632d8a4_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_62eec632d8a4_6 "当地经济建设" "大气探测" = true := by decide
example : listedPair_62eec632d8a4_6 "防灾减灾" "天气预报制作与发布" = true := by decide
example : listedPair_62eec632d8a4_6 "当地经济建设" "未列事项" = false := by decide
example : listedPair_62eec632d8a4_6 "未列对象" "天气预报制作与发布" = false := by decide

end LocalLaw.Supplement
