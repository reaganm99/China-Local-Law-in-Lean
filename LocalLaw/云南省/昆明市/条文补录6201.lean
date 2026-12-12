import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十四条（节选）　政府投资举办或者公建民营的养老机构应当优先保障特困老年人的养老服务需求，
履行方式限定核对
-/
def check_314241a8136c_24 : Rule :=
  ⟨"政府投资举办或者公建民营的养老机构应当", "保障特困老年人的养老服务需求", .priority, none⟩
theorem rule_314241a8136c_24 (e : Evidence) :
    review check_314241a8136c_24 e = .met ↔ fulfilled check_314241a8136c_24 e :=
  met_iff check_314241a8136c_24 e
example : tests check_314241a8136c_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十五条（节选）　城市内的化粪池应当定期清掏，
履行时间限定核对
-/
def check_b2c1eed80d09_35 : Rule :=
  ⟨"城市内的化粪池应当", "清掏", .periodic, none⟩
theorem rule_b2c1eed80d09_35 (e : Evidence) :
    review check_b2c1eed80d09_35 e = .met ↔ fulfilled check_b2c1eed80d09_35 e :=
  met_iff check_b2c1eed80d09_35 e
example : tests check_b2c1eed80d09_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第十一条（节选）　涉及集体和村民利益的重大事项，应当及时公布；
履行时间限定核对
-/
def check_b486ba50a4e7_11 : Rule :=
  ⟨"涉及集体和村民利益的重大事项，应当", "公布", .timely, none⟩
theorem rule_b486ba50a4e7_11 (e : Evidence) :
    review check_b486ba50a4e7_11 e = .met ↔ fulfilled check_b486ba50a4e7_11 e :=
  met_iff check_b486ba50a4e7_11 e
example : tests check_b486ba50a4e7_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四十二条（节选）　共有收益资金用于物业公共部位及共用设施设备维修支出，若住宅专项维修资金余额不足首期应筹集金额百分之三十的，共有收益金额应当优先用于补充住宅专项维修资金，
履行方式限定核对
-/
def check_d9b6de488bcc_42 : Rule :=
  ⟨"共有收益资金用于物业公共部位及共用设施设备维修支出，若住宅专项维修资金余额不足首期应筹集金额百分之三十的，共有收益金额应当", "用于补充住宅专项维修资金", .priority, none⟩
theorem rule_d9b6de488bcc_42 (e : Evidence) :
    review check_d9b6de488bcc_42 e = .met ↔ fulfilled check_d9b6de488bcc_42 e :=
  met_iff check_d9b6de488bcc_42 e
example : tests check_d9b6de488bcc_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三十六条（节选）　石林风景名胜区管理机构无权处理的，应当及时移送或者通报有权处理的行政主管部门，
履行时间限定核对
-/
def check_55771e4f3040_36 : Rule :=
  ⟨"石林风景名胜区管理机构无权处理的，应当", "移送或者通报有权处理的行政主管部门", .timely, none⟩
theorem rule_55771e4f3040_36 (e : Evidence) :
    review check_55771e4f3040_36 e = .met ↔ fulfilled check_55771e4f3040_36 e :=
  met_iff check_55771e4f3040_36 e
example : tests check_55771e4f3040_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
