import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十三条（节选）　生产者、销售者
地方条款列举的两类主体及其身份归属
-/
def listedBodies_8eac5d407c67_33 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "生产者", check who "销售者")
theorem rule_8eac5d407c67_33 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_8eac5d407c67_33 i r = (some true, some false) ↔
      r i "生产者" = some true ∧ r i "销售者" = some false := by simp [listedBodies_8eac5d407c67_33]
example : listedBodies_8eac5d407c67_33 2 (fun i s => some (i == 2 && s == "生产者")) = (some true, some false) := by decide
example : listedBodies_8eac5d407c67_33 2 (fun _ s => some (s == "销售者")) = (some false, some true) := by decide
example : listedBodies_8eac5d407c67_33 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_8eac5d407c67_33 2 (fun _ s => if s == "生产者" then some true else none) = (some true, none) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十四条（节选）　高等院校、科学技术研究开发机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_2f3252d08cc9_44 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "科学技术研究开发机构")
theorem rule_2f3252d08cc9_44 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_2f3252d08cc9_44 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "科学技术研究开发机构" = some false := by simp [listedBodies_2f3252d08cc9_44]
example : listedBodies_2f3252d08cc9_44 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_2f3252d08cc9_44 2 (fun _ s => some (s == "科学技术研究开发机构")) = (some false, some true) := by decide
example : listedBodies_2f3252d08cc9_44 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_2f3252d08cc9_44 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二条（节选）　社会组织以及个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a0809deadbb0_2 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "社会组织", check who "个人")
theorem rule_a0809deadbb0_2 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a0809deadbb0_2 i r = (some true, some false) ↔
      r i "社会组织" = some true ∧ r i "个人" = some false := by simp [listedBodies_a0809deadbb0_2]
example : listedBodies_a0809deadbb0_2 2 (fun i s => some (i == 2 && s == "社会组织")) = (some true, some false) := by decide
example : listedBodies_a0809deadbb0_2 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_a0809deadbb0_2 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a0809deadbb0_2 2 (fun _ s => if s == "社会组织" then some true else none) = (some true, none) := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十五条（节选）　行政机关与司法机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c63a87e21e80_15 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "行政机关", check who "司法机关")
theorem rule_c63a87e21e80_15 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c63a87e21e80_15 i r = (some true, some false) ↔
      r i "行政机关" = some true ∧ r i "司法机关" = some false := by simp [listedBodies_c63a87e21e80_15]
example : listedBodies_c63a87e21e80_15 2 (fun i s => some (i == 2 && s == "行政机关")) = (some true, some false) := by decide
example : listedBodies_c63a87e21e80_15 2 (fun _ s => some (s == "司法机关")) = (some false, some true) := by decide
example : listedBodies_c63a87e21e80_15 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c63a87e21e80_15 2 (fun _ s => if s == "行政机关" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
