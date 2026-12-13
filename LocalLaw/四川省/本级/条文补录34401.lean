import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十九条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b7a8eaecd83d_19 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_b7a8eaecd83d_19 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b7a8eaecd83d_19 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_b7a8eaecd83d_19]
example : listedBodies_b7a8eaecd83d_19 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_b7a8eaecd83d_19 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_b7a8eaecd83d_19 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b7a8eaecd83d_19 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十二条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_77dc3832dd4d_32 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_77dc3832dd4d_32 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_77dc3832dd4d_32 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_77dc3832dd4d_32]
example : listedBodies_77dc3832dd4d_32 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_77dc3832dd4d_32 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_77dc3832dd4d_32 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_77dc3832dd4d_32 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第七条（节选）　消费者、有关组织
地方条款列举的两类主体及其身份归属
-/
def listedBodies_cbb4cd943c9c_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "消费者", check who "有关组织")
theorem rule_cbb4cd943c9c_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_cbb4cd943c9c_7 i r = (some true, some false) ↔
      r i "消费者" = some true ∧ r i "有关组织" = some false := by simp [listedBodies_cbb4cd943c9c_7]
example : listedBodies_cbb4cd943c9c_7 2 (fun i s => some (i == 2 && s == "消费者")) = (some true, some false) := by decide
example : listedBodies_cbb4cd943c9c_7 2 (fun _ s => some (s == "有关组织")) = (some false, some true) := by decide
example : listedBodies_cbb4cd943c9c_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_cbb4cd943c9c_7 2 (fun _ s => if s == "消费者" then some true else none) = (some true, none) := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十五条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_32913db28e93_25 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_32913db28e93_25 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_32913db28e93_25 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_32913db28e93_25]
example : listedBodies_32913db28e93_25 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_32913db28e93_25 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_32913db28e93_25 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_32913db28e93_25 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三十条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e334d9eded5e_30 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_e334d9eded5e_30 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e334d9eded5e_30 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_e334d9eded5e_30]
example : listedBodies_e334d9eded5e_30 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_e334d9eded5e_30 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_e334d9eded5e_30 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e334d9eded5e_30 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十四条（节选）　科研院所、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_87c33af3c91a_24 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研院所", check who "高等院校")
theorem rule_87c33af3c91a_24 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_87c33af3c91a_24 i r = (some true, some false) ↔
      r i "科研院所" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_87c33af3c91a_24]
example : listedBodies_87c33af3c91a_24 2 (fun i s => some (i == 2 && s == "科研院所")) = (some true, some false) := by decide
example : listedBodies_87c33af3c91a_24 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_87c33af3c91a_24 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_87c33af3c91a_24 2 (fun _ s => if s == "科研院所" then some true else none) = (some true, none) := by decide

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十条（节选）　监察机关、审判机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3442ad3a94db_10 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "监察机关", check who "审判机关")
theorem rule_3442ad3a94db_10 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3442ad3a94db_10 i r = (some true, some false) ↔
      r i "监察机关" = some true ∧ r i "审判机关" = some false := by simp [listedBodies_3442ad3a94db_10]
example : listedBodies_3442ad3a94db_10 2 (fun i s => some (i == 2 && s == "监察机关")) = (some true, some false) := by decide
example : listedBodies_3442ad3a94db_10 2 (fun _ s => some (s == "审判机关")) = (some false, some true) := by decide
example : listedBodies_3442ad3a94db_10 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3442ad3a94db_10 2 (fun _ s => if s == "监察机关" then some true else none) = (some true, none) := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十四条（节选）　自然人、法人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1228c84fcc44_14 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "自然人", check who "法人")
theorem rule_1228c84fcc44_14 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1228c84fcc44_14 i r = (some true, some false) ↔
      r i "自然人" = some true ∧ r i "法人" = some false := by simp [listedBodies_1228c84fcc44_14]
example : listedBodies_1228c84fcc44_14 2 (fun i s => some (i == 2 && s == "自然人")) = (some true, some false) := by decide
example : listedBodies_1228c84fcc44_14 2 (fun _ s => some (s == "法人")) = (some false, some true) := by decide
example : listedBodies_1228c84fcc44_14 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1228c84fcc44_14 2 (fun _ s => if s == "自然人" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
