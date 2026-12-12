import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十条（节选）　太原住房公积金管理委员会应当定期召开会议，
履行时间限定核对
-/
def check_9910a0d76cfa_10 : Rule :=
  ⟨"太原住房公积金管理委员会应当", "召开会议", .periodic, none⟩
theorem rule_9910a0d76cfa_10 (e : Evidence) :
    review check_9910a0d76cfa_10 e = .met ↔ fulfilled check_9910a0d76cfa_10 e :=
  met_iff check_9910a0d76cfa_10 e
example : tests check_9910a0d76cfa_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十条（节选）　市、县（市、区）人民政府在扶持生产、研发和技术改造项目时，同等条件下应当优先扶持在本市实施转化的专利技术项目。
履行方式限定核对
-/
def check_1a7ec86dc159_10 : Rule :=
  ⟨"市、县（市、区）人民政府在扶持生产、研发和技术改造项目时，同等条件下应当", "扶持在本市实施转化的专利技术项目", .priority, none⟩
theorem rule_1a7ec86dc159_10 (e : Evidence) :
    review check_1a7ec86dc159_10 e = .met ↔ fulfilled check_1a7ec86dc159_10 e :=
  met_iff check_1a7ec86dc159_10 e
example : tests check_1a7ec86dc159_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十二条（节选）　使用财政性资金的机关、事业单位采购文化产品和服务时，在同等条件下，应当优先采购拥有自主知识产权的文化产品和具有本地特色的文化服务。
履行方式限定核对
-/
def check_d51a232df57c_42 : Rule :=
  ⟨"使用财政性资金的机关、事业单位采购文化产品和服务时，在同等条件下，应当", "采购拥有自主知识产权的文化产品和具有本地特色的文化服务", .priority, none⟩
theorem rule_d51a232df57c_42 (e : Evidence) :
    review check_d51a232df57c_42 e = .met ↔ fulfilled check_d51a232df57c_42 e :=
  met_iff check_d51a232df57c_42 e
example : tests check_d51a232df57c_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十九条（节选）　农民专业合作社成员按照章程规定转让其账户内出资额和公积金量化份额，应当优先转让给本社其他成员。
履行方式限定核对
-/
def check_e843eefbe43f_19 : Rule :=
  ⟨"农民专业合作社成员按照章程规定转让其账户内出资额和公积金量化份额，应当", "转让给本社其他成员", .priority, none⟩
theorem rule_e843eefbe43f_19 (e : Evidence) :
    review check_e843eefbe43f_19 e = .met ↔ fulfilled check_e843eefbe43f_19 e :=
  met_iff check_e843eefbe43f_19 e
example : tests check_e843eefbe43f_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十一条（节选）　市容环境卫生主管部门设置的生活垃圾站（桶、池）的垃圾，环境卫生专业单位应当按时清运，
履行时间限定核对
-/
def check_978e1ca95937_41 : Rule :=
  ⟨"市容环境卫生主管部门设置的生活垃圾站（桶、池）的垃圾，环境卫生专业单位应当", "清运", .onTime, none⟩
theorem rule_978e1ca95937_41 (e : Evidence) :
    review check_978e1ca95937_41 e = .met ↔ fulfilled check_978e1ca95937_41 e :=
  met_iff check_978e1ca95937_41 e
example : tests check_978e1ca95937_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
