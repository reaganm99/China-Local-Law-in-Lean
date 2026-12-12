import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十五条（节选）　建筑垃圾和工程渣土必须及时清运并按照规定的地点卸放，
履行时间限定核对
-/
def check_d60bbb56fa37_25 : Rule :=
  ⟨"建筑垃圾和工程渣土必须", "清运并按照规定的地点卸放", .timely, none⟩
theorem rule_d60bbb56fa37_25 (e : Evidence) :
    review check_d60bbb56fa37_25 e = .met ↔ fulfilled check_d60bbb56fa37_25 e :=
  met_iff check_d60bbb56fa37_25 e
example : tests check_d60bbb56fa37_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十二条（节选）　城镇地区居住区、单位、公共厕所等粪便处理设施应当定期清掏。
履行时间限定核对
-/
def check_d60bbb56fa37_32 : Rule :=
  ⟨"城镇地区居住区、单位、公共厕所等粪便处理设施应当", "清掏", .periodic, none⟩
theorem rule_d60bbb56fa37_32 (e : Evidence) :
    review check_d60bbb56fa37_32 e = .met ↔ fulfilled check_d60bbb56fa37_32 e :=
  met_iff check_d60bbb56fa37_32 e
example : tests check_d60bbb56fa37_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十五条（节选）　劳动就业和录用公务员时，同等条件下应当优先录用归侨学生、归侨子女和华侨在本市的子女。
履行方式限定核对
-/
def check_7d9ddf058f06_15 : Rule :=
  ⟨"劳动就业和录用公务员时，同等条件下应当", "录用归侨学生、归侨子女和华侨在本市的子女", .priority, none⟩
theorem rule_7d9ddf058f06_15 (e : Evidence) :
    review check_7d9ddf058f06_15 e = .met ↔ fulfilled check_7d9ddf058f06_15 e :=
  met_iff check_7d9ddf058f06_15 e
example : tests check_7d9ddf058f06_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十九条（节选）　因历史原因使用归侨、侨眷私有房屋的，房屋所有权人要求收回使用权时，使用人所在单位及有关部门应当优先给予安排搬迁。
履行方式限定核对
-/
def check_7d9ddf058f06_19 : Rule :=
  ⟨"因历史原因使用归侨、侨眷私有房屋的，房屋所有权人要求收回使用权时，使用人所在单位及有关部门应当", "给予安排搬迁", .priority, none⟩
theorem rule_7d9ddf058f06_19 (e : Evidence) :
    review check_7d9ddf058f06_19 e = .met ↔ fulfilled check_7d9ddf058f06_19 e :=
  met_iff check_7d9ddf058f06_19 e
example : tests check_7d9ddf058f06_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十一条（节选）　穿越、驶入航道的船舶应当主动避让顺着航道行驶的船舶，
履行方式限定核对
-/
def check_476dde04e2fc_11 : Rule :=
  ⟨"穿越、驶入航道的船舶应当", "避让顺着航道行驶的船舶", .proactive, none⟩
theorem rule_476dde04e2fc_11 (e : Evidence) :
    review check_476dde04e2fc_11 e = .met ↔ fulfilled check_476dde04e2fc_11 e :=
  met_iff check_476dde04e2fc_11 e
example : tests check_476dde04e2fc_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十八条（节选）　申请社会保障性住房，应当如实申报家庭人口、户籍、收入（资产）、住房等相关信息，
履行方式限定核对
-/
def check_8714938a5e45_18 : Rule :=
  ⟨"申请社会保障性住房，应当", "申报家庭人口、户籍、收入（资产）、住房等相关信息", .truthful, none⟩
theorem rule_8714938a5e45_18 (e : Evidence) :
    review check_8714938a5e45_18 e = .met ↔ fulfilled check_8714938a5e45_18 e :=
  met_iff check_8714938a5e45_18 e
example : tests check_8714938a5e45_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
