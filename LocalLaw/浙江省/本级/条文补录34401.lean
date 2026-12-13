import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十六条（节选）　研究开发机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5ba7229fe39b_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "研究开发机构", check who "高等院校")
theorem rule_5ba7229fe39b_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5ba7229fe39b_16 i r = (some true, some false) ↔
      r i "研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_5ba7229fe39b_16]
example : listedBodies_5ba7229fe39b_16 2 (fun i s => some (i == 2 && s == "研究开发机构")) = (some true, some false) := by decide
example : listedBodies_5ba7229fe39b_16 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_5ba7229fe39b_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5ba7229fe39b_16 2 (fun _ s => if s == "研究开发机构" then some true else none) = (some true, none) := by decide

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十五条（节选）　高级中学、中等职业学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_bf0e4d708f81_15 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高级中学", check who "中等职业学校")
theorem rule_bf0e4d708f81_15 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_bf0e4d708f81_15 i r = (some true, some false) ↔
      r i "高级中学" = some true ∧ r i "中等职业学校" = some false := by simp [listedBodies_bf0e4d708f81_15]
example : listedBodies_bf0e4d708f81_15 2 (fun i s => some (i == 2 && s == "高级中学")) = (some true, some false) := by decide
example : listedBodies_bf0e4d708f81_15 2 (fun _ s => some (s == "中等职业学校")) = (some false, some true) := by decide
example : listedBodies_bf0e4d708f81_15 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_bf0e4d708f81_15 2 (fun _ s => if s == "高级中学" then some true else none) = (some true, none) := by decide

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第六条（节选）　农业技术推广机构与农业科研单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_f05d2daff2d5_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业技术推广机构", check who "农业科研单位")
theorem rule_f05d2daff2d5_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_f05d2daff2d5_6 i r = (some true, some false) ↔
      r i "农业技术推广机构" = some true ∧ r i "农业科研单位" = some false := by simp [listedBodies_f05d2daff2d5_6]
example : listedBodies_f05d2daff2d5_6 2 (fun i s => some (i == 2 && s == "农业技术推广机构")) = (some true, some false) := by decide
example : listedBodies_f05d2daff2d5_6 2 (fun _ s => some (s == "农业科研单位")) = (some false, some true) := by decide
example : listedBodies_f05d2daff2d5_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_f05d2daff2d5_6 2 (fun _ s => if s == "农业技术推广机构" then some true else none) = (some true, none) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十二条（节选）　所有人、经营人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e6d1aa177d08_32 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "所有人", check who "经营人")
theorem rule_e6d1aa177d08_32 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e6d1aa177d08_32 i r = (some true, some false) ↔
      r i "所有人" = some true ∧ r i "经营人" = some false := by simp [listedBodies_e6d1aa177d08_32]
example : listedBodies_e6d1aa177d08_32 2 (fun i s => some (i == 2 && s == "所有人")) = (some true, some false) := by decide
example : listedBodies_e6d1aa177d08_32 2 (fun _ s => some (s == "经营人")) = (some false, some true) := by decide
example : listedBodies_e6d1aa177d08_32 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e6d1aa177d08_32 2 (fun _ s => if s == "所有人" then some true else none) = (some true, none) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十六条（节选）　公安机关、国家安全机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e6d1aa177d08_36 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "国家安全机关")
theorem rule_e6d1aa177d08_36 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e6d1aa177d08_36 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "国家安全机关" = some false := by simp [listedBodies_e6d1aa177d08_36]
example : listedBodies_e6d1aa177d08_36 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_e6d1aa177d08_36 2 (fun _ s => some (s == "国家安全机关")) = (some false, some true) := by decide
example : listedBodies_e6d1aa177d08_36 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e6d1aa177d08_36 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十八条（节选）　工会与有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_685ed0246023_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "工会", check who "有关部门")
theorem rule_685ed0246023_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_685ed0246023_28 i r = (some true, some false) ↔
      r i "工会" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_685ed0246023_28]
example : listedBodies_685ed0246023_28 2 (fun i s => some (i == 2 && s == "工会")) = (some true, some false) := by decide
example : listedBodies_685ed0246023_28 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_685ed0246023_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_685ed0246023_28 2 (fun _ s => if s == "工会" then some true else none) = (some true, none) := by decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十六条（节选）　公安机关、人民法院
地方条款列举的两类主体及其身份归属
-/
def listedBodies_87c4c658a4ee_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "人民法院")
theorem rule_87c4c658a4ee_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_87c4c658a4ee_16 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "人民法院" = some false := by simp [listedBodies_87c4c658a4ee_16]
example : listedBodies_87c4c658a4ee_16 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_87c4c658a4ee_16 2 (fun _ s => some (s == "人民法院")) = (some false, some true) := by decide
example : listedBodies_87c4c658a4ee_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_87c4c658a4ee_16 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
