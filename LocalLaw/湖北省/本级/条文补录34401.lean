import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第十一条（节选）　生产者或者销售者
地方条款列举的两类主体及其身份归属
-/
def listedBodies_8b7b746f2e6a_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "生产者", check who "销售者")
theorem rule_8b7b746f2e6a_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_8b7b746f2e6a_11 i r = (some true, some false) ↔
      r i "生产者" = some true ∧ r i "销售者" = some false := by simp [listedBodies_8b7b746f2e6a_11]
example : listedBodies_8b7b746f2e6a_11 2 (fun i s => some (i == 2 && s == "生产者")) = (some true, some false) := by decide
example : listedBodies_8b7b746f2e6a_11 2 (fun _ s => some (s == "销售者")) = (some false, some true) := by decide
example : listedBodies_8b7b746f2e6a_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_8b7b746f2e6a_11 2 (fun _ s => if s == "生产者" then some true else none) = (some true, none) := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第七条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_767fbe7d3fb1_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_767fbe7d3fb1_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_767fbe7d3fb1_7 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_767fbe7d3fb1_7]
example : listedBodies_767fbe7d3fb1_7 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_767fbe7d3fb1_7 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_767fbe7d3fb1_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_767fbe7d3fb1_7 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十六条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_f5ce9bba9c43_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_f5ce9bba9c43_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_f5ce9bba9c43_16 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_f5ce9bba9c43_16]
example : listedBodies_f5ce9bba9c43_16 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_f5ce9bba9c43_16 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_f5ce9bba9c43_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_f5ce9bba9c43_16 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
