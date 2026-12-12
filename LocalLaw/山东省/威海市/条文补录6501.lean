import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会会议通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_8dabf71afec6_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会会议通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_8dabf71afec6_65 (e : Evidence) :
    review check_8dabf71afec6_65 e = .matched ↔ confirmed check_8dabf71afec6_65 e :=
  matched_iff check_8dabf71afec6_65 e
example : tests check_8dabf71afec6_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十六条（节选）　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_8dabf71afec6_66 : Rule :=
  ⟨"地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8dabf71afec6_66 (e : Evidence) :
    review check_8dabf71afec6_66 e = .matched ↔ confirmed check_8dabf71afec6_66 e :=
  matched_iff check_8dabf71afec6_66 e
example : tests check_8dabf71afec6_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十七条（节选）　本条例由市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_8dabf71afec6_77 : Rule :=
  ⟨"本条例", false, .standing, "市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_8dabf71afec6_77 (e : Evidence) :
    review check_8dabf71afec6_77 e = .matched ↔ confirmed check_8dabf71afec6_77 e :=
  matched_iff check_8dabf71afec6_77 e
example : tests check_8dabf71afec6_77 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十四条（节选）　城乡供水设施以结算水表为界，结算水表及其以外的供水设施，由城乡供水单位负责维护管理；
明示承办与办理环节
-/
def check_0aad0ee87cbc_24 : Rule :=
  ⟨"城乡供水设施以结算水表为界，结算水表及其以外的供水设施，", false, .unit, "城乡供水单位", .operation, "负责维护管理"⟩
theorem rule_0aad0ee87cbc_24 (e : Evidence) :
    review check_0aad0ee87cbc_24 e = .matched ↔ confirmed check_0aad0ee87cbc_24 e :=
  matched_iff check_0aad0ee87cbc_24 e
example : tests check_0aad0ee87cbc_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十五条（节选）　山体保护专项规划的修改应当由原编制机关提出方案，
明示承办与办理环节
-/
def check_59c3e7be575d_15 : Rule :=
  ⟨"山体保护专项规划的修改应当", false, .body, "原编制机关", .drafting, "提出方案"⟩
theorem rule_59c3e7be575d_15 (e : Evidence) :
    review check_59c3e7be575d_15 e = .matched ↔ confirmed check_59c3e7be575d_15 e :=
  matched_iff check_59c3e7be575d_15 e
example : tests check_59c3e7be575d_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第三十二条（节选）　违反本条例规定，未履行修复治理责任的，由自然资源行政主管部门责令限期修复治理；
明示承办与办理环节
-/
def check_59c3e7be575d_32 : Rule :=
  ⟨"违反本条例规定，未履行修复治理责任的，", false, .department, "自然资源行政主管部门", .order, "责令限期修复治理"⟩
theorem rule_59c3e7be575d_32 (e : Evidence) :
    review check_59c3e7be575d_32 e = .matched ↔ confirmed check_59c3e7be575d_32 e :=
  matched_iff check_59c3e7be575d_32 e
example : tests check_59c3e7be575d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
