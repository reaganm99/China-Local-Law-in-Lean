import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第八条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d6a58bc94946_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_d6a58bc94946_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d6a58bc94946_8 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_d6a58bc94946_8]
example : listedBodies_d6a58bc94946_8 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_d6a58bc94946_8 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_d6a58bc94946_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d6a58bc94946_8 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十三条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_62a0a78be093_33 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_62a0a78be093_33 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_62a0a78be093_33 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_62a0a78be093_33]
example : listedBodies_62a0a78be093_33 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_62a0a78be093_33 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_62a0a78be093_33 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_62a0a78be093_33 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
