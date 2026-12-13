import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十一条（节选）　发包方、承包方
地方条款列举的两类主体及其身份归属
-/
def listedBodies_0df572eb6a0a_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "发包方", check who "承包方")
theorem rule_0df572eb6a0a_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_0df572eb6a0a_11 i r = (some true, some false) ↔
      r i "发包方" = some true ∧ r i "承包方" = some false := by simp [listedBodies_0df572eb6a0a_11]
example : listedBodies_0df572eb6a0a_11 2 (fun i s => some (i == 2 && s == "发包方")) = (some true, some false) := by decide
example : listedBodies_0df572eb6a0a_11 2 (fun _ s => some (s == "承包方")) = (some false, some true) := by decide
example : listedBodies_0df572eb6a0a_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_0df572eb6a0a_11 2 (fun _ s => if s == "发包方" then some true else none) = (some true, none) := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三条（节选）　机关、人民团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1f71c0aa5ab6_3 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "机关", check who "人民团体")
theorem rule_1f71c0aa5ab6_3 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1f71c0aa5ab6_3 i r = (some true, some false) ↔
      r i "机关" = some true ∧ r i "人民团体" = some false := by simp [listedBodies_1f71c0aa5ab6_3]
example : listedBodies_1f71c0aa5ab6_3 2 (fun i s => some (i == 2 && s == "机关")) = (some true, some false) := by decide
example : listedBodies_1f71c0aa5ab6_3 2 (fun _ s => some (s == "人民团体")) = (some false, some true) := by decide
example : listedBodies_1f71c0aa5ab6_3 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1f71c0aa5ab6_3 2 (fun _ s => if s == "机关" then some true else none) = (some true, none) := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十六条（节选）　机关、人民团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1f71c0aa5ab6_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "机关", check who "人民团体")
theorem rule_1f71c0aa5ab6_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1f71c0aa5ab6_16 i r = (some true, some false) ↔
      r i "机关" = some true ∧ r i "人民团体" = some false := by simp [listedBodies_1f71c0aa5ab6_16]
example : listedBodies_1f71c0aa5ab6_16 2 (fun i s => some (i == 2 && s == "机关")) = (some true, some false) := by decide
example : listedBodies_1f71c0aa5ab6_16 2 (fun _ s => some (s == "人民团体")) = (some false, some true) := by decide
example : listedBodies_1f71c0aa5ab6_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1f71c0aa5ab6_16 2 (fun _ s => if s == "机关" then some true else none) = (some true, none) := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十七条（节选）　机关、人民团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1f71c0aa5ab6_17 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "机关", check who "人民团体")
theorem rule_1f71c0aa5ab6_17 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1f71c0aa5ab6_17 i r = (some true, some false) ↔
      r i "机关" = some true ∧ r i "人民团体" = some false := by simp [listedBodies_1f71c0aa5ab6_17]
example : listedBodies_1f71c0aa5ab6_17 2 (fun i s => some (i == 2 && s == "机关")) = (some true, some false) := by decide
example : listedBodies_1f71c0aa5ab6_17 2 (fun _ s => some (s == "人民团体")) = (some false, some true) := by decide
example : listedBodies_1f71c0aa5ab6_17 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1f71c0aa5ab6_17 2 (fun _ s => if s == "机关" then some true else none) = (some true, none) := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十一条（节选）　高等院校和高级中学
地方条款列举的两类主体及其身份归属
-/
def listedBodies_6a34983e078d_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "高级中学")
theorem rule_6a34983e078d_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_6a34983e078d_11 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "高级中学" = some false := by simp [listedBodies_6a34983e078d_11]
example : listedBodies_6a34983e078d_11 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_6a34983e078d_11 2 (fun _ s => some (s == "高级中学")) = (some false, some true) := by decide
example : listedBodies_6a34983e078d_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_6a34983e078d_11 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
