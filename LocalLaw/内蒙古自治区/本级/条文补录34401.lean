import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十八条（节选）　主任委员或者副主任委员
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3f6593e7d9cb_38 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任委员", check who "副主任委员")
theorem rule_3f6593e7d9cb_38 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3f6593e7d9cb_38 i r = (some true, some false) ↔
      r i "主任委员" = some true ∧ r i "副主任委员" = some false := by simp [listedBodies_3f6593e7d9cb_38]
example : listedBodies_3f6593e7d9cb_38 2 (fun i s => some (i == 2 && s == "主任委员")) = (some true, some false) := by decide
example : listedBodies_3f6593e7d9cb_38 2 (fun _ s => some (s == "副主任委员")) = (some false, some true) := by decide
example : listedBodies_3f6593e7d9cb_38 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3f6593e7d9cb_38 2 (fun _ s => if s == "主任委员" then some true else none) = (some true, none) := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十一条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c1c170cfee18_21 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_c1c170cfee18_21 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c1c170cfee18_21 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_c1c170cfee18_21]
example : listedBodies_c1c170cfee18_21 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_c1c170cfee18_21 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_c1c170cfee18_21 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c1c170cfee18_21 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十一条（节选）　科研院所、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_ef5c8663406c_71 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研院所", check who "高等院校")
theorem rule_ef5c8663406c_71 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_ef5c8663406c_71 i r = (some true, some false) ↔
      r i "科研院所" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_ef5c8663406c_71]
example : listedBodies_ef5c8663406c_71 2 (fun i s => some (i == 2 && s == "科研院所")) = (some true, some false) := by decide
example : listedBodies_ef5c8663406c_71 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_ef5c8663406c_71 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_ef5c8663406c_71 2 (fun _ s => if s == "科研院所" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
