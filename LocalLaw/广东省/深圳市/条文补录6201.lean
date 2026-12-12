import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第七条（节选）　市人民政府计划、财政部门应当及时向计划预算委员会通报计划预算编制的情况，
履行时间限定核对
-/
def check_4900fe93bf39_7 : Rule :=
  ⟨"市人民政府计划、财政部门应当", "向计划预算委员会通报计划预算编制的情况", .timely, none⟩
theorem rule_4900fe93bf39_7 (e : Evidence) :
    review check_4900fe93bf39_7 e = .met ↔ fulfilled check_4900fe93bf39_7 e :=
  met_iff check_4900fe93bf39_7 e
example : tests check_4900fe93bf39_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第八条（节选）　计划预算委员会应当及时了解计划、预算编制情况，
履行时间限定核对
-/
def check_4900fe93bf39_8 : Rule :=
  ⟨"计划预算委员会应当", "了解计划、预算编制情况", .timely, none⟩
theorem rule_4900fe93bf39_8 (e : Evidence) :
    review check_4900fe93bf39_8 e = .met ↔ fulfilled check_4900fe93bf39_8 e :=
  met_iff check_4900fe93bf39_8 e
example : tests check_4900fe93bf39_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第三十条（节选）　代表被限制人身自由时，应当主动表明代表身份，
履行方式限定核对
-/
def check_a6ad4f9b4303_30 : Rule :=
  ⟨"代表被限制人身自由时，应当", "表明代表身份", .proactive, none⟩
theorem rule_a6ad4f9b4303_30 (e : Evidence) :
    review check_a6ad4f9b4303_30 e = .met ↔ fulfilled check_a6ad4f9b4303_30 e :=
  met_iff check_a6ad4f9b4303_30 e
example : tests check_a6ad4f9b4303_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四条（节选）　特许经营应当优先保证公共利益不受损害。
履行方式限定核对
-/
def check_0549520b35d8_4 : Rule :=
  ⟨"特许经营应当", "保证公共利益不受损害", .priority, none⟩
theorem rule_0549520b35d8_4 (e : Evidence) :
    review check_0549520b35d8_4 e = .met ↔ fulfilled check_0549520b35d8_4 e :=
  met_iff check_0549520b35d8_4 e
example : tests check_0549520b35d8_4 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
