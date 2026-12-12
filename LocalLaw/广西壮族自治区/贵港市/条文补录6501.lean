import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第五十二条（节选）　违反本条例第三十九条第二款规定，对宠物在户外产生的粪便不及时清除的，由城市市容和环境卫生行政主管部门责令清除，
明示承办与办理环节
-/
def check_cb7414ef6d48_52 : Rule :=
  ⟨"违反本条例第三十九条第二款规定，对宠物在户外产生的粪便不及时清除的，", false, .department, "城市市容和环境卫生行政主管部门", .order, "责令清除"⟩
theorem rule_cb7414ef6d48_52 (e : Evidence) :
    review check_cb7414ef6d48_52 e = .matched ↔ confirmed check_cb7414ef6d48_52 e :=
  matched_iff check_cb7414ef6d48_52 e
example : tests check_cb7414ef6d48_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十七条（节选）　城市道路移交后，在保修期内出现质量问题的，由建设单位组织施工单位保修。
明示承办与办理环节
-/
def check_64044345efd6_17 : Rule :=
  ⟨"城市道路移交后，在保修期内出现质量问题的，", false, .unit, "建设单位", .operation, "组织施工单位保修"⟩
theorem rule_64044345efd6_17 (e : Evidence) :
    review check_64044345efd6_17 e = .matched ↔ confirmed check_64044345efd6_17 e :=
  matched_iff check_64044345efd6_17 e
example : tests check_64044345efd6_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第八条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_220289818c48_8 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_220289818c48_8 (e : Evidence) :
    review check_220289818c48_8 e = .matched ↔ confirmed check_220289818c48_8 e :=
  matched_iff check_220289818c48_8 e
example : tests check_220289818c48_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_220289818c48_58 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_220289818c48_58 (e : Evidence) :
    review check_220289818c48_58 e = .matched ↔ confirmed check_220289818c48_58 e :=
  matched_iff check_220289818c48_58 e
example : tests check_220289818c48_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
