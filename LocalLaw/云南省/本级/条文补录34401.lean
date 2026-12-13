import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第七条（节选）　宗教团体、宗教院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e4e4c62831a2_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教院校")
theorem rule_e4e4c62831a2_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e4e4c62831a2_7 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教院校" = some false := by simp [listedBodies_e4e4c62831a2_7]
example : listedBodies_e4e4c62831a2_7 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_e4e4c62831a2_7 2 (fun _ s => some (s == "宗教院校")) = (some false, some true) := by decide
example : listedBodies_e4e4c62831a2_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e4e4c62831a2_7 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十一条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_422f3b11db0d_21 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_422f3b11db0d_21 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_422f3b11db0d_21 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_422f3b11db0d_21]
example : listedBodies_422f3b11db0d_21 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_422f3b11db0d_21 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_422f3b11db0d_21 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_422f3b11db0d_21 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
