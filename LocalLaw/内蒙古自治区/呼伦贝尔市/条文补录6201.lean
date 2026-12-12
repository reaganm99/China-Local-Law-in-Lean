import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第四条（节选）　任何单位和个人均有权对违法养犬行为进行劝阻、举报和投诉，相关部门接到举报、投诉后应当及时处理，
履行时间限定核对
-/
def check_3802efd37c2e_4 : Rule :=
  ⟨"任何单位和个人均有权对违法养犬行为进行劝阻、举报和投诉，相关部门接到举报、投诉后应当", "处理", .timely, none⟩
theorem rule_3802efd37c2e_4 (e : Evidence) :
    review check_3802efd37c2e_4 e = .met ↔ fulfilled check_3802efd37c2e_4 e :=
  met_iff check_3802efd37c2e_4 e
example : tests check_3802efd37c2e_4 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十七条（节选）　发展公共交通，提高公共交通出行比例，每年新增或者更新的城市公共汽车应当优先选用新能源或者清洁能源机动车。
履行方式限定核对
-/
def check_41f11edd2e60_27 : Rule :=
  ⟨"发展公共交通，提高公共交通出行比例，每年新增或者更新的城市公共汽车应当", "选用新能源或者清洁能源机动车", .priority, none⟩
theorem rule_41f11edd2e60_27 (e : Evidence) :
    review check_41f11edd2e60_27 e = .met ↔ fulfilled check_41f11edd2e60_27 e :=
  met_iff check_41f11edd2e60_27 e
example : tests check_41f11edd2e60_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
