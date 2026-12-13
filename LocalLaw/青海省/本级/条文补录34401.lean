import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第八条（节选）　主任委员、副主任委员
地方条款列举的两类主体及其身份归属
-/
def listedBodies_68dd06430c95_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任委员", check who "副主任委员")
theorem rule_68dd06430c95_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_68dd06430c95_8 i r = (some true, some false) ↔
      r i "主任委员" = some true ∧ r i "副主任委员" = some false := by simp [listedBodies_68dd06430c95_8]
example : listedBodies_68dd06430c95_8 2 (fun i s => some (i == 2 && s == "主任委员")) = (some true, some false) := by decide
example : listedBodies_68dd06430c95_8 2 (fun _ s => some (s == "副主任委员")) = (some false, some true) := by decide
example : listedBodies_68dd06430c95_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_68dd06430c95_8 2 (fun _ s => if s == "主任委员" then some true else none) = (some true, none) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十二条（节选）　宗教活动场所、宗教团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_f3c20823b84a_42 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教活动场所", check who "宗教团体")
theorem rule_f3c20823b84a_42 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_f3c20823b84a_42 i r = (some true, some false) ↔
      r i "宗教活动场所" = some true ∧ r i "宗教团体" = some false := by simp [listedBodies_f3c20823b84a_42]
example : listedBodies_f3c20823b84a_42 2 (fun i s => some (i == 2 && s == "宗教活动场所")) = (some true, some false) := by decide
example : listedBodies_f3c20823b84a_42 2 (fun _ s => some (s == "宗教团体")) = (some false, some true) := by decide
example : listedBodies_f3c20823b84a_42 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_f3c20823b84a_42 2 (fun _ s => if s == "宗教活动场所" then some true else none) = (some true, none) := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十八条（节选）　所有人、管理人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_74002ef5e9ea_18 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "所有人", check who "管理人")
theorem rule_74002ef5e9ea_18 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_74002ef5e9ea_18 i r = (some true, some false) ↔
      r i "所有人" = some true ∧ r i "管理人" = some false := by simp [listedBodies_74002ef5e9ea_18]
example : listedBodies_74002ef5e9ea_18 2 (fun i s => some (i == 2 && s == "所有人")) = (some true, some false) := by decide
example : listedBodies_74002ef5e9ea_18 2 (fun _ s => some (s == "管理人")) = (some false, some true) := by decide
example : listedBodies_74002ef5e9ea_18 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_74002ef5e9ea_18 2 (fun _ s => if s == "所有人" then some true else none) = (some true, none) := by decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第十一条（节选）　科学技术研究开发机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_522700cae99f_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等院校")
theorem rule_522700cae99f_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_522700cae99f_11 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_522700cae99f_11]
example : listedBodies_522700cae99f_11 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_522700cae99f_11 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_522700cae99f_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_522700cae99f_11 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
