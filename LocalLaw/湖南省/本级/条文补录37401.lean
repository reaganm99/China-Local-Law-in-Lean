import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十七条（节选）　开标由招标人主持，所有投标人以及被邀请的相关行政监督部门参加。
开标主持与列席人员
-/
-- 主持者须为本次招标人，两组参与事实分别就所有投标人和受邀相关部门核定。
def bidOpening_4067b4996b07_27 (host tenderer : Nat) (allBidders invitedDepartments : Bool) : Bool :=
  host == tenderer && allBidders && invitedDepartments
theorem rule_4067b4996b07_27 : bidOpening_4067b4996b07_27 2 2 true true = true ∧ bidOpening_4067b4996b07_27 2 3 true true = false := by decide
example : bidOpening_4067b4996b07_27 2 2 true true = true := by decide
example : bidOpening_4067b4996b07_27 2 3 true true = false := by decide
example : bidOpening_4067b4996b07_27 2 2 false true = false := by decide
example : bidOpening_4067b4996b07_27 2 2 true false = false := by decide

end LocalLaw.Supplement
