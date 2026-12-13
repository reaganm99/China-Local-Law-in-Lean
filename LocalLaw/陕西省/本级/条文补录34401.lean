import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十八条（节选）　公民与法人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5f75d21c9deb_18 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公民", check who "法人")
theorem rule_5f75d21c9deb_18 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5f75d21c9deb_18 i r = (some true, some false) ↔
      r i "公民" = some true ∧ r i "法人" = some false := by simp [listedBodies_5f75d21c9deb_18]
example : listedBodies_5f75d21c9deb_18 2 (fun i s => some (i == 2 && s == "公民")) = (some true, some false) := by decide
example : listedBodies_5f75d21c9deb_18 2 (fun _ s => some (s == "法人")) = (some false, some true) := by decide
example : listedBodies_5f75d21c9deb_18 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5f75d21c9deb_18 2 (fun _ s => if s == "公民" then some true else none) = (some true, none) := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第八条（节选）　国家安全机关或者公安机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_956a310048d6_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家安全机关", check who "公安机关")
theorem rule_956a310048d6_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_956a310048d6_8 i r = (some true, some false) ↔
      r i "国家安全机关" = some true ∧ r i "公安机关" = some false := by simp [listedBodies_956a310048d6_8]
example : listedBodies_956a310048d6_8 2 (fun i s => some (i == 2 && s == "国家安全机关")) = (some true, some false) := by decide
example : listedBodies_956a310048d6_8 2 (fun _ s => some (s == "公安机关")) = (some false, some true) := by decide
example : listedBodies_956a310048d6_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_956a310048d6_8 2 (fun _ s => if s == "国家安全机关" then some true else none) = (some true, none) := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十三条（节选）　国家机关、事业单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_828322b7f24b_13 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "事业单位")
theorem rule_828322b7f24b_13 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_828322b7f24b_13 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "事业单位" = some false := by simp [listedBodies_828322b7f24b_13]
example : listedBodies_828322b7f24b_13 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_828322b7f24b_13 2 (fun _ s => some (s == "事业单位")) = (some false, some true) := by decide
example : listedBodies_828322b7f24b_13 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_828322b7f24b_13 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四条（节选）　宗教团体、宗教活动场所
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c35710361adb_4 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教活动场所")
theorem rule_c35710361adb_4 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c35710361adb_4 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教活动场所" = some false := by simp [listedBodies_c35710361adb_4]
example : listedBodies_c35710361adb_4 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_c35710361adb_4 2 (fun _ s => some (s == "宗教活动场所")) = (some false, some true) := by decide
example : listedBodies_c35710361adb_4 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c35710361adb_4 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第五条（节选）　农业技术推广机构与农业科研单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_62363bf19671_5 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业技术推广机构", check who "农业科研单位")
theorem rule_62363bf19671_5 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_62363bf19671_5 i r = (some true, some false) ↔
      r i "农业技术推广机构" = some true ∧ r i "农业科研单位" = some false := by simp [listedBodies_62363bf19671_5]
example : listedBodies_62363bf19671_5 2 (fun i s => some (i == 2 && s == "农业技术推广机构")) = (some true, some false) := by decide
example : listedBodies_62363bf19671_5 2 (fun _ s => some (s == "农业科研单位")) = (some false, some true) := by decide
example : listedBodies_62363bf19671_5 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_62363bf19671_5 2 (fun _ s => if s == "农业技术推广机构" then some true else none) = (some true, none) := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第七条（节选）　学校和家庭
地方条款列举的两类主体及其身份归属
-/
def listedBodies_77f92a76a749_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "学校", check who "家庭")
theorem rule_77f92a76a749_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_77f92a76a749_7 i r = (some true, some false) ↔
      r i "学校" = some true ∧ r i "家庭" = some false := by simp [listedBodies_77f92a76a749_7]
example : listedBodies_77f92a76a749_7 2 (fun i s => some (i == 2 && s == "学校")) = (some true, some false) := by decide
example : listedBodies_77f92a76a749_7 2 (fun _ s => some (s == "家庭")) = (some false, some true) := by decide
example : listedBodies_77f92a76a749_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_77f92a76a749_7 2 (fun _ s => if s == "学校" then some true else none) = (some true, none) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第八条（节选）　行业协会、科研机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3d8e0b707c23_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "行业协会", check who "科研机构")
theorem rule_3d8e0b707c23_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3d8e0b707c23_8 i r = (some true, some false) ↔
      r i "行业协会" = some true ∧ r i "科研机构" = some false := by simp [listedBodies_3d8e0b707c23_8]
example : listedBodies_3d8e0b707c23_8 2 (fun i s => some (i == 2 && s == "行业协会")) = (some true, some false) := by decide
example : listedBodies_3d8e0b707c23_8 2 (fun _ s => some (s == "科研机构")) = (some false, some true) := by decide
example : listedBodies_3d8e0b707c23_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3d8e0b707c23_8 2 (fun _ s => if s == "行业协会" then some true else none) = (some true, none) := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_39788490fa08_2 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_39788490fa08_2 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_39788490fa08_2 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_39788490fa08_2]
example : listedBodies_39788490fa08_2 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_39788490fa08_2 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_39788490fa08_2 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_39788490fa08_2 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
