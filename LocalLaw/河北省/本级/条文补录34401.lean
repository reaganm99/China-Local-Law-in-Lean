import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十条（节选）　宗教活动场所、宗教团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_111af4b3a8ea_40 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教活动场所", check who "宗教团体")
theorem rule_111af4b3a8ea_40 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_111af4b3a8ea_40 i r = (some true, some false) ↔
      r i "宗教活动场所" = some true ∧ r i "宗教团体" = some false := by simp [listedBodies_111af4b3a8ea_40]
example : listedBodies_111af4b3a8ea_40 2 (fun i s => some (i == 2 && s == "宗教活动场所")) = (some true, some false) := by decide
example : listedBodies_111af4b3a8ea_40 2 (fun _ s => some (s == "宗教团体")) = (some false, some true) := by decide
example : listedBodies_111af4b3a8ea_40 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_111af4b3a8ea_40 2 (fun _ s => if s == "宗教活动场所" then some true else none) = (some true, none) := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第十九条（节选）　有关单位和个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_028a31227bda_19 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "有关单位", check who "个人")
theorem rule_028a31227bda_19 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_028a31227bda_19 i r = (some true, some false) ↔
      r i "有关单位" = some true ∧ r i "个人" = some false := by simp [listedBodies_028a31227bda_19]
example : listedBodies_028a31227bda_19 2 (fun i s => some (i == 2 && s == "有关单位")) = (some true, some false) := by decide
example : listedBodies_028a31227bda_19 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_028a31227bda_19 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_028a31227bda_19 2 (fun _ s => if s == "有关单位" then some true else none) = (some true, none) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十八条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a3679e52960b_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_a3679e52960b_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a3679e52960b_28 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_a3679e52960b_28]
example : listedBodies_a3679e52960b_28 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_a3679e52960b_28 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_a3679e52960b_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a3679e52960b_28 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十六条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_899137d7a792_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_899137d7a792_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_899137d7a792_16 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_899137d7a792_16]
example : listedBodies_899137d7a792_16 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_899137d7a792_16 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_899137d7a792_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_899137d7a792_16 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十三条（节选）　法人和非法人组织
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c80fa973b298_13 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "法人", check who "非法人组织")
theorem rule_c80fa973b298_13 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c80fa973b298_13 i r = (some true, some false) ↔
      r i "法人" = some true ∧ r i "非法人组织" = some false := by simp [listedBodies_c80fa973b298_13]
example : listedBodies_c80fa973b298_13 2 (fun i s => some (i == 2 && s == "法人")) = (some true, some false) := by decide
example : listedBodies_c80fa973b298_13 2 (fun _ s => some (s == "非法人组织")) = (some false, some true) := by decide
example : listedBodies_c80fa973b298_13 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c80fa973b298_13 2 (fun _ s => if s == "法人" then some true else none) = (some true, none) := by decide

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十八条（节选）　科研机构和高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c3cbbfd622d8_38 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研机构", check who "高等学校")
theorem rule_c3cbbfd622d8_38 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c3cbbfd622d8_38 i r = (some true, some false) ↔
      r i "科研机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_c3cbbfd622d8_38]
example : listedBodies_c3cbbfd622d8_38 2 (fun i s => some (i == 2 && s == "科研机构")) = (some true, some false) := by decide
example : listedBodies_c3cbbfd622d8_38 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_c3cbbfd622d8_38 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c3cbbfd622d8_38 2 (fun _ s => if s == "科研机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
