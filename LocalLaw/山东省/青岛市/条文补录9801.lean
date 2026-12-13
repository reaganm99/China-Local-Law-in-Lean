import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十五条（节选）　配套建设的公办初中、小学由政府投资并组织建设。
办理事项与权限核对
-/
def check_ac34d7313b31_15 : Rule :=
  ⟨"配套建设的公办初中、小学", "政府投资并组织", none, "建设", false⟩
theorem rule_ac34d7313b31_15 (e : Evidence) :
    review check_ac34d7313b31_15 e = seen check_ac34d7313b31_15 ↔
    e.scope check_ac34d7313b31_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ac34d7313b31_15.principal = .yes ∧ e.competent check_ac34d7313b31_15.principal check_ac34d7313b31_15.act = .yes ∧
    partnerStatus check_ac34d7313b31_15 e = .yes ∧ e.recorded check_ac34d7313b31_15.act = .yes :=
  seen_iff check_ac34d7313b31_15 e
example : tests check_ac34d7313b31_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十条（节选）　具体办法由市人民代表大会常务委员会制定。
办理事项与权限核对
-/
def check_7c242b95790f_20 : Rule :=
  ⟨"具体办法", "市人民代表大会常务委员会", none, "制定", false⟩
theorem rule_7c242b95790f_20 (e : Evidence) :
    review check_7c242b95790f_20 e = seen check_7c242b95790f_20 ↔
    e.scope check_7c242b95790f_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7c242b95790f_20.principal = .yes ∧ e.competent check_7c242b95790f_20.principal check_7c242b95790f_20.act = .yes ∧
    partnerStatus check_7c242b95790f_20 e = .yes ∧ e.recorded check_7c242b95790f_20.act = .yes :=
  seen_iff check_7c242b95790f_20 e
example : tests check_7c242b95790f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第六条（节选）　逾期登记者，须交纳逾期费，拒绝登记者，其房产视为产权不清，由房管机关予以代管。
办理事项与权限核对
-/
def check_4b8f453a6c21_6 : Rule :=
  ⟨"逾期登记者，须交纳逾期费，拒绝登记者，其房产视为产权不清，", "房管机关", none, "予以代管", false⟩
theorem rule_4b8f453a6c21_6 (e : Evidence) :
    review check_4b8f453a6c21_6 e = seen check_4b8f453a6c21_6 ↔
    e.scope check_4b8f453a6c21_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4b8f453a6c21_6.principal = .yes ∧ e.competent check_4b8f453a6c21_6.principal check_4b8f453a6c21_6.act = .yes ∧
    partnerStatus check_4b8f453a6c21_6 e = .yes ∧ e.recorded check_4b8f453a6c21_6.act = .yes :=
  seen_iff check_4b8f453a6c21_6 e
example : tests check_4b8f453a6c21_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十六条（节选）　租赁合同中应明确规定租赁双方的权利和义务，以及其他约定事项和违约责任等，租赁合同的格式由青岛市房产管理局统一印制。
办理事项与权限核对
-/
def check_4b8f453a6c21_16 : Rule :=
  ⟨"租赁合同中应明确规定租赁双方的权利和义务，以及其他约定事项和违约责任等，租赁合同的格式", "青岛市房产管理局", none, "统一印制", false⟩
theorem rule_4b8f453a6c21_16 (e : Evidence) :
    review check_4b8f453a6c21_16 e = seen check_4b8f453a6c21_16 ↔
    e.scope check_4b8f453a6c21_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4b8f453a6c21_16.principal = .yes ∧ e.competent check_4b8f453a6c21_16.principal check_4b8f453a6c21_16.act = .yes ∧
    partnerStatus check_4b8f453a6c21_16 e = .yes ∧ e.recorded check_4b8f453a6c21_16.act = .yes :=
  seen_iff check_4b8f453a6c21_16 e
example : tests check_4b8f453a6c21_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十一条（节选）　对实行执法责任制工作成绩显著的，由上级执法机关给予表彰、奖励。
办理事项与权限核对
-/
def check_10df6be815cc_11 : Rule :=
  ⟨"对实行执法责任制工作成绩显著的，", "上级执法机关", none, "给予表彰、奖励", false⟩
theorem rule_10df6be815cc_11 (e : Evidence) :
    review check_10df6be815cc_11 e = seen check_10df6be815cc_11 ↔
    e.scope check_10df6be815cc_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_10df6be815cc_11.principal = .yes ∧ e.competent check_10df6be815cc_11.principal check_10df6be815cc_11.act = .yes ∧
    partnerStatus check_10df6be815cc_11 e = .yes ∧ e.recorded check_10df6be815cc_11.act = .yes :=
  seen_iff check_10df6be815cc_11 e
example : tests check_10df6be815cc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十条（节选）　森林火险区的具体范围由市人民政府划定。
办理事项与权限核对
-/
def check_2dab0be2905e_10 : Rule :=
  ⟨"森林火险区的具体范围", "市人民政府", none, "划定", false⟩
theorem rule_2dab0be2905e_10 (e : Evidence) :
    review check_2dab0be2905e_10 e = seen check_2dab0be2905e_10 ↔
    e.scope check_2dab0be2905e_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2dab0be2905e_10.principal = .yes ∧ e.competent check_2dab0be2905e_10.principal check_2dab0be2905e_10.act = .yes ∧
    partnerStatus check_2dab0be2905e_10 e = .yes ∧ e.recorded check_2dab0be2905e_10.act = .yes :=
  seen_iff check_2dab0be2905e_10 e
example : tests check_2dab0be2905e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
