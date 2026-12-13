import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十一条（节选）　科研院所、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d4664004c6ae_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研院所", check who "高等学校")
theorem rule_d4664004c6ae_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d4664004c6ae_11 i r = (some true, some false) ↔
      r i "科研院所" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_d4664004c6ae_11]
example : listedBodies_d4664004c6ae_11 2 (fun i s => some (i == 2 && s == "科研院所")) = (some true, some false) := by decide
example : listedBodies_d4664004c6ae_11 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_d4664004c6ae_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d4664004c6ae_11 2 (fun _ s => if s == "科研院所" then some true else none) = (some true, none) := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十七条（节选）　有关部门、单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4857007dc93b_37 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "有关部门", check who "单位")
theorem rule_4857007dc93b_37 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4857007dc93b_37 i r = (some true, some false) ↔
      r i "有关部门" = some true ∧ r i "单位" = some false := by simp [listedBodies_4857007dc93b_37]
example : listedBodies_4857007dc93b_37 2 (fun i s => some (i == 2 && s == "有关部门")) = (some true, some false) := by decide
example : listedBodies_4857007dc93b_37 2 (fun _ s => some (s == "单位")) = (some false, some true) := by decide
example : listedBodies_4857007dc93b_37 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4857007dc93b_37 2 (fun _ s => if s == "有关部门" then some true else none) = (some true, none) := by decide

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第八条（节选）　管理机构、公安机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a3235f4120e7_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "管理机构", check who "公安机关")
theorem rule_a3235f4120e7_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a3235f4120e7_8 i r = (some true, some false) ↔
      r i "管理机构" = some true ∧ r i "公安机关" = some false := by simp [listedBodies_a3235f4120e7_8]
example : listedBodies_a3235f4120e7_8 2 (fun i s => some (i == 2 && s == "管理机构")) = (some true, some false) := by decide
example : listedBodies_a3235f4120e7_8 2 (fun _ s => some (s == "公安机关")) = (some false, some true) := by decide
example : listedBodies_a3235f4120e7_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a3235f4120e7_8 2 (fun _ s => if s == "管理机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
