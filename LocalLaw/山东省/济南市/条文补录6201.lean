import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十三条（节选）　路面出现破损应当及时修复。
履行时间限定核对
-/
def check_62465ef20e47_23 : Rule :=
  ⟨"路面出现破损应当", "修复", .timely, none⟩
theorem rule_62465ef20e47_23 (e : Evidence) :
    review check_62465ef20e47_23 e = .met ↔ fulfilled check_62465ef20e47_23 e :=
  met_iff check_62465ef20e47_23 e
example : tests check_62465ef20e47_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十七条（节选）　城市行道树应当定期修剪，
履行时间限定核对
-/
def check_62465ef20e47_47 : Rule :=
  ⟨"城市行道树应当", "修剪", .periodic, none⟩
theorem rule_62465ef20e47_47 (e : Evidence) :
    review check_62465ef20e47_47 e = .met ↔ fulfilled check_62465ef20e47_47 e :=
  met_iff check_62465ef20e47_47 e
example : tests check_62465ef20e47_47 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第七条（节选）　本规定第六条第三项规定的基础资料，城建档案管理机构应当及时收集。
履行时间限定核对
-/
def check_5c7b1c73ca37_7 : Rule :=
  ⟨"本规定第六条第三项规定的基础资料，城建档案管理机构应当", "收集", .timely, none⟩
theorem rule_5c7b1c73ca37_7 (e : Evidence) :
    review check_5c7b1c73ca37_7 e = .met ↔ fulfilled check_5c7b1c73ca37_7 e :=
  met_iff check_5c7b1c73ca37_7 e
example : tests check_5c7b1c73ca37_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十九条（节选）　因燃气管道设施抢修等紧急情况影响供气的，燃气经营企业应当及时告知用户，
履行时间限定核对
-/
def check_828f9557fba9_19 : Rule :=
  ⟨"因燃气管道设施抢修等紧急情况影响供气的，燃气经营企业应当", "告知用户", .timely, none⟩
theorem rule_828f9557fba9_19 (e : Evidence) :
    review check_828f9557fba9_19 e = .met ↔ fulfilled check_828f9557fba9_19 e :=
  met_iff check_828f9557fba9_19 e
example : tests check_828f9557fba9_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十六条（节选）　物业管理区域内规划用于停放汽车的车位（库）应当优先投入使用，
履行方式限定核对
-/
def check_6a0924ef5b6d_76 : Rule :=
  ⟨"物业管理区域内规划用于停放汽车的车位（库）应当", "投入使用", .priority, none⟩
theorem rule_6a0924ef5b6d_76 (e : Evidence) :
    review check_6a0924ef5b6d_76 e = .met ↔ fulfilled check_6a0924ef5b6d_76 e :=
  met_iff check_6a0924ef5b6d_76 e
example : tests check_6a0924ef5b6d_76 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十条（节选）　学校、幼儿园、医院、商场、大型文体活动场馆等人员密集场所的建（构）筑物，应当优先进行改造或者抗震加固。
履行方式限定核对
-/
def check_6130f85cc416_30 : Rule :=
  ⟨"学校、幼儿园、医院、商场、大型文体活动场馆等人员密集场所的建（构）筑物，应当", "进行改造或者抗震加固", .priority, none⟩
theorem rule_6130f85cc416_30 (e : Evidence) :
    review check_6130f85cc416_30 e = .met ↔ fulfilled check_6130f85cc416_30 e :=
  met_iff check_6130f85cc416_30 e
example : tests check_6130f85cc416_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
