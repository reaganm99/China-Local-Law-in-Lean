import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第二十六条（节选）　企业、医疗机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4702428dd60a_26 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "企业", check who "医疗机构")
theorem rule_4702428dd60a_26 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4702428dd60a_26 i r = (some true, some false) ↔
      r i "企业" = some true ∧ r i "医疗机构" = some false := by simp [listedBodies_4702428dd60a_26]
example : listedBodies_4702428dd60a_26 2 (fun i s => some (i == 2 && s == "企业")) = (some true, some false) := by decide
example : listedBodies_4702428dd60a_26 2 (fun _ s => some (s == "医疗机构")) = (some false, some true) := by decide
example : listedBodies_4702428dd60a_26 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4702428dd60a_26 2 (fun _ s => if s == "企业" then some true else none) = (some true, none) := by decide

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第六条（节选）　农业科研单位、有关学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_84fb2e1917f4_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业科研单位", check who "有关学校")
theorem rule_84fb2e1917f4_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_84fb2e1917f4_6 i r = (some true, some false) ↔
      r i "农业科研单位" = some true ∧ r i "有关学校" = some false := by simp [listedBodies_84fb2e1917f4_6]
example : listedBodies_84fb2e1917f4_6 2 (fun i s => some (i == 2 && s == "农业科研单位")) = (some true, some false) := by decide
example : listedBodies_84fb2e1917f4_6 2 (fun _ s => some (s == "有关学校")) = (some false, some true) := by decide
example : listedBodies_84fb2e1917f4_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_84fb2e1917f4_6 2 (fun _ s => if s == "农业科研单位" then some true else none) = (some true, none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第六条（节选）　宗教团体、宗教院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5ca8e990f689_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教院校")
theorem rule_5ca8e990f689_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5ca8e990f689_6 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教院校" = some false := by simp [listedBodies_5ca8e990f689_6]
example : listedBodies_5ca8e990f689_6 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_5ca8e990f689_6 2 (fun _ s => some (s == "宗教院校")) = (some false, some true) := by decide
example : listedBodies_5ca8e990f689_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5ca8e990f689_6 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十六条（节选）　宗教活动场所、宗教团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5ca8e990f689_36 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教活动场所", check who "宗教团体")
theorem rule_5ca8e990f689_36 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5ca8e990f689_36 i r = (some true, some false) ↔
      r i "宗教活动场所" = some true ∧ r i "宗教团体" = some false := by simp [listedBodies_5ca8e990f689_36]
example : listedBodies_5ca8e990f689_36 2 (fun i s => some (i == 2 && s == "宗教活动场所")) = (some true, some false) := by decide
example : listedBodies_5ca8e990f689_36 2 (fun _ s => some (s == "宗教团体")) = (some false, some true) := by decide
example : listedBodies_5ca8e990f689_36 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5ca8e990f689_36 2 (fun _ s => if s == "宗教活动场所" then some true else none) = (some true, none) := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e270f298d61e_20 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_e270f298d61e_20 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e270f298d61e_20 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_e270f298d61e_20]
example : listedBodies_e270f298d61e_20 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_e270f298d61e_20 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_e270f298d61e_20 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e270f298d61e_20 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十一条（节选）　协会、仲裁机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5c30ecbae853_21 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "协会", check who "仲裁机构")
theorem rule_5c30ecbae853_21 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5c30ecbae853_21 i r = (some true, some false) ↔
      r i "协会" = some true ∧ r i "仲裁机构" = some false := by simp [listedBodies_5c30ecbae853_21]
example : listedBodies_5c30ecbae853_21 2 (fun i s => some (i == 2 && s == "协会")) = (some true, some false) := by decide
example : listedBodies_5c30ecbae853_21 2 (fun _ s => some (s == "仲裁机构")) = (some false, some true) := by decide
example : listedBodies_5c30ecbae853_21 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5c30ecbae853_21 2 (fun _ s => if s == "协会" then some true else none) = (some true, none) := by decide

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第十八条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_48c96caf5639_18 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_48c96caf5639_18 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_48c96caf5639_18 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_48c96caf5639_18]
example : listedBodies_48c96caf5639_18 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_48c96caf5639_18 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_48c96caf5639_18 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_48c96caf5639_18 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
