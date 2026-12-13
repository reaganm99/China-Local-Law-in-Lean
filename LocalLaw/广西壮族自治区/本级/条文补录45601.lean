import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十一条（节选）　勤务警务辅助人员可以协助从事下列工作：（一）预防、制止违法犯罪活动；
公共服务及行政工作列举的职责
-/
-- 第一项针对违法犯罪活动的协助权限，未授予独立执法权限。第一项取「勤务警务辅助人员」这类主体或条件，第二项取「预防」这类对应事项。
def listedPair_0725ff15442c_11 (scope item : String) : Bool :=
  (["勤务警务辅助人员"] : List String).contains scope && (["预防", "制止"] : List String).contains item
theorem rule_0725ff15442c_11 (s i : String) :
    listedPair_0725ff15442c_11 s i = true ↔ s ∈ (["勤务警务辅助人员"] : List String) ∧ i ∈ (["预防", "制止"] : List String) := by
  simp only [listedPair_0725ff15442c_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0725ff15442c_11 "勤务警务辅助人员" "预防" = true := by decide
example : listedPair_0725ff15442c_11 "勤务警务辅助人员" "制止" = true := by decide
example : listedPair_0725ff15442c_11 "勤务警务辅助人员" "未列事项" = false := by decide
example : listedPair_0725ff15442c_11 "未列对象" "制止" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十三条（节选）　国家综合性消防救援队、专职消防队除完成火灾扑救任务外，应当参加以抢救人员生命为主的危险化学品泄漏、道路交通事故、地震及其次生灾害、建筑坍塌、生产安全事故、空难、爆炸及恐怖事件等重大灾害事故和群众遇险事件的应急救援工作，
公共服务及行政工作列举的职责
-/
-- 仅核对应当参加的以抢救人员生命为主的重大灾害事故救援，参与配合事项另计。第一项取「国家综合性消防救援队」这类主体或条件，第二项取「道路交通事故」这类对应事项。
def listedPair_c72ecc48ed37_53 (scope item : String) : Bool :=
  (["国家综合性消防救援队", "专职消防队"] : List String).contains scope && (["道路交通事故", "地震及其次生灾害", "建筑坍塌", "生产安全事故", "空难"] : List String).contains item
theorem rule_c72ecc48ed37_53 (s i : String) :
    listedPair_c72ecc48ed37_53 s i = true ↔ s ∈ (["国家综合性消防救援队", "专职消防队"] : List String) ∧ i ∈ (["道路交通事故", "地震及其次生灾害", "建筑坍塌", "生产安全事故", "空难"] : List String) := by
  simp only [listedPair_c72ecc48ed37_53, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c72ecc48ed37_53 "国家综合性消防救援队" "道路交通事故" = true := by decide
example : listedPair_c72ecc48ed37_53 "专职消防队" "空难" = true := by decide
example : listedPair_c72ecc48ed37_53 "国家综合性消防救援队" "未列事项" = false := by decide
example : listedPair_c72ecc48ed37_53 "未列对象" "空难" = false := by decide

end LocalLaw.Supplement
