import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第四条（节选）　宗教团体、宗教活动场所
地方条款列举的两类主体及其身份归属
-/
def listedBodies_6d7e5fd787dc_4 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教活动场所")
theorem rule_6d7e5fd787dc_4 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_6d7e5fd787dc_4 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教活动场所" = some false := by simp [listedBodies_6d7e5fd787dc_4]
example : listedBodies_6d7e5fd787dc_4 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_6d7e5fd787dc_4 2 (fun _ s => some (s == "宗教活动场所")) = (some false, some true) := by decide
example : listedBodies_6d7e5fd787dc_4 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_6d7e5fd787dc_4 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
