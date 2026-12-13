import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十七条（节选）　办事机构、工作机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e2fabd448f96_27 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "办事机构", check who "工作机构")
theorem rule_e2fabd448f96_27 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e2fabd448f96_27 i r = (some true, some false) ↔
      r i "办事机构" = some true ∧ r i "工作机构" = some false := by simp [listedBodies_e2fabd448f96_27]
example : listedBodies_e2fabd448f96_27 2 (fun i s => some (i == 2 && s == "办事机构")) = (some true, some false) := by decide
example : listedBodies_e2fabd448f96_27 2 (fun _ s => some (s == "工作机构")) = (some false, some true) := by decide
example : listedBodies_e2fabd448f96_27 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e2fabd448f96_27 2 (fun _ s => if s == "办事机构" then some true else none) = (some true, none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十二条（节选）　司法机关、仲裁机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b6b5b679d27a_32 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "司法机关", check who "仲裁机构")
theorem rule_b6b5b679d27a_32 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b6b5b679d27a_32 i r = (some true, some false) ↔
      r i "司法机关" = some true ∧ r i "仲裁机构" = some false := by simp [listedBodies_b6b5b679d27a_32]
example : listedBodies_b6b5b679d27a_32 2 (fun i s => some (i == 2 && s == "司法机关")) = (some true, some false) := by decide
example : listedBodies_b6b5b679d27a_32 2 (fun _ s => some (s == "仲裁机构")) = (some false, some true) := by decide
example : listedBodies_b6b5b679d27a_32 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b6b5b679d27a_32 2 (fun _ s => if s == "司法机关" then some true else none) = (some true, none) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二条（节选）　自然人、法人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_0b7b3c3720a4_2 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "自然人", check who "法人")
theorem rule_0b7b3c3720a4_2 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_0b7b3c3720a4_2 i r = (some true, some false) ↔
      r i "自然人" = some true ∧ r i "法人" = some false := by simp [listedBodies_0b7b3c3720a4_2]
example : listedBodies_0b7b3c3720a4_2 2 (fun i s => some (i == 2 && s == "自然人")) = (some true, some false) := by decide
example : listedBodies_0b7b3c3720a4_2 2 (fun _ s => some (s == "法人")) = (some false, some true) := by decide
example : listedBodies_0b7b3c3720a4_2 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_0b7b3c3720a4_2 2 (fun _ s => if s == "自然人" then some true else none) = (some true, none) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五条（节选）　宗教团体、宗教院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_35d9f85b351c_5 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教团体", check who "宗教院校")
theorem rule_35d9f85b351c_5 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_35d9f85b351c_5 i r = (some true, some false) ↔
      r i "宗教团体" = some true ∧ r i "宗教院校" = some false := by simp [listedBodies_35d9f85b351c_5]
example : listedBodies_35d9f85b351c_5 2 (fun i s => some (i == 2 && s == "宗教团体")) = (some true, some false) := by decide
example : listedBodies_35d9f85b351c_5 2 (fun _ s => some (s == "宗教院校")) = (some false, some true) := by decide
example : listedBodies_35d9f85b351c_5 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_35d9f85b351c_5 2 (fun _ s => if s == "宗教团体" then some true else none) = (some true, none) := by decide

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第七条（节选）　农业技术推广机构与农业科研单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_ca67efd60384_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业技术推广机构", check who "农业科研单位")
theorem rule_ca67efd60384_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_ca67efd60384_7 i r = (some true, some false) ↔
      r i "农业技术推广机构" = some true ∧ r i "农业科研单位" = some false := by simp [listedBodies_ca67efd60384_7]
example : listedBodies_ca67efd60384_7 2 (fun i s => some (i == 2 && s == "农业技术推广机构")) = (some true, some false) := by decide
example : listedBodies_ca67efd60384_7 2 (fun _ s => some (s == "农业科研单位")) = (some false, some true) := by decide
example : listedBodies_ca67efd60384_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_ca67efd60384_7 2 (fun _ s => if s == "农业技术推广机构" then some true else none) = (some true, none) := by decide

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十六条（节选）　高等学校、科研机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d012392b9e7c_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等学校", check who "科研机构")
theorem rule_d012392b9e7c_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d012392b9e7c_16 i r = (some true, some false) ↔
      r i "高等学校" = some true ∧ r i "科研机构" = some false := by simp [listedBodies_d012392b9e7c_16]
example : listedBodies_d012392b9e7c_16 2 (fun i s => some (i == 2 && s == "高等学校")) = (some true, some false) := by decide
example : listedBodies_d012392b9e7c_16 2 (fun _ s => some (s == "科研机构")) = (some false, some true) := by decide
example : listedBodies_d012392b9e7c_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d012392b9e7c_16 2 (fun _ s => if s == "高等学校" then some true else none) = (some true, none) := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十三条（节选）　高等院校、科研机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3c2745aeaba3_13 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "科研机构")
theorem rule_3c2745aeaba3_13 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3c2745aeaba3_13 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "科研机构" = some false := by simp [listedBodies_3c2745aeaba3_13]
example : listedBodies_3c2745aeaba3_13 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_3c2745aeaba3_13 2 (fun _ s => some (s == "科研机构")) = (some false, some true) := by decide
example : listedBodies_3c2745aeaba3_13 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3c2745aeaba3_13 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十一条（节选）　有关部门、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_04dab6aed38c_21 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "有关部门", check who "社会团体")
theorem rule_04dab6aed38c_21 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_04dab6aed38c_21 i r = (some true, some false) ↔
      r i "有关部门" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_04dab6aed38c_21]
example : listedBodies_04dab6aed38c_21 2 (fun i s => some (i == 2 && s == "有关部门")) = (some true, some false) := by decide
example : listedBodies_04dab6aed38c_21 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_04dab6aed38c_21 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_04dab6aed38c_21 2 (fun _ s => if s == "有关部门" then some true else none) = (some true, none) := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第七十二条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_1ee820d50066_72 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_1ee820d50066_72 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_1ee820d50066_72 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_1ee820d50066_72]
example : listedBodies_1ee820d50066_72 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_1ee820d50066_72 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_1ee820d50066_72 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_1ee820d50066_72 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
