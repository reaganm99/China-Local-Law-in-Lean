import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十三条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_8fdd60fcc0de_23 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_8fdd60fcc0de_23 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_8fdd60fcc0de_23 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_8fdd60fcc0de_23]
example : listedBodies_8fdd60fcc0de_23 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_8fdd60fcc0de_23 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_8fdd60fcc0de_23 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_8fdd60fcc0de_23 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十七条（节选）　科研机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1fe9cc259ca2_17 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研机构", check who "高等院校")
theorem rule_1fe9cc259ca2_17 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1fe9cc259ca2_17 i r = (some true, some false) ↔
      r i "科研机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_1fe9cc259ca2_17]
example : listedBodies_1fe9cc259ca2_17 2 (fun i s => some (i == 2 && s == "科研机构")) = (some true, some false) := by decide
example : listedBodies_1fe9cc259ca2_17 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_1fe9cc259ca2_17 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1fe9cc259ca2_17 2 (fun _ s => if s == "科研机构" then some true else none) = (some true, none) := by decide

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十三条（节选）　科研机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1fe9cc259ca2_23 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研机构", check who "高等院校")
theorem rule_1fe9cc259ca2_23 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1fe9cc259ca2_23 i r = (some true, some false) ↔
      r i "科研机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_1fe9cc259ca2_23]
example : listedBodies_1fe9cc259ca2_23 2 (fun i s => some (i == 2 && s == "科研机构")) = (some true, some false) := by decide
example : listedBodies_1fe9cc259ca2_23 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_1fe9cc259ca2_23 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1fe9cc259ca2_23 2 (fun _ s => if s == "科研机构" then some true else none) = (some true, none) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五条（节选）　宗教团体、宗教院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_8ac7202f8442_5 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教院校")
theorem rule_8ac7202f8442_5 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_8ac7202f8442_5 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教院校" = some false := by simp [listedBodies_8ac7202f8442_5]
example : listedBodies_8ac7202f8442_5 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_8ac7202f8442_5 2 (fun _ s => some (s == "宗教院校")) = (some false, some true) := by decide
example : listedBodies_8ac7202f8442_5 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_8ac7202f8442_5 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十四条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_7ed7c9915be5_24 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_7ed7c9915be5_24 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_7ed7c9915be5_24 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_7ed7c9915be5_24]
example : listedBodies_7ed7c9915be5_24 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_7ed7c9915be5_24 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_7ed7c9915be5_24 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_7ed7c9915be5_24 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十四条（节选）　单位和劳动者
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4b98b7353f48_14 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "单位", check who "劳动者")
theorem rule_4b98b7353f48_14 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4b98b7353f48_14 i r = (some true, some false) ↔
      r i "单位" = some true ∧ r i "劳动者" = some false := by simp [listedBodies_4b98b7353f48_14]
example : listedBodies_4b98b7353f48_14 2 (fun i s => some (i == 2 && s == "单位")) = (some true, some false) := by decide
example : listedBodies_4b98b7353f48_14 2 (fun _ s => some (s == "劳动者")) = (some false, some true) := by decide
example : listedBodies_4b98b7353f48_14 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4b98b7353f48_14 2 (fun _ s => if s == "单位" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
