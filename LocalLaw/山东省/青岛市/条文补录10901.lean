import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二十条（节选）　市、区（市）教育行政部门依照管理权限，负责中小学校校舍场地管理的监督、指导工作。
授权范围和办理记录
-/
def check_ac34d7313b31_20 : Rule :=
  ⟨"市、区（市）教育行政部门", .authorization, "依照管理权限", "负责中小学校校舍场地管理的监督、指导工作"⟩
theorem rule_ac34d7313b31_20 (e : Evidence) :
    review check_ac34d7313b31_20 e = .recorded ↔ e.scope check_ac34d7313b31_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ac34d7313b31_20 e = .yes ∧ e.record check_ac34d7313b31_20.action = .yes ∧
      e.follows check_ac34d7313b31_20.basis check_ac34d7313b31_20.action = .yes :=
  recorded_iff check_ac34d7313b31_20 e
example : tests check_ac34d7313b31_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十七条（节选）　对验收不合格,且在公路管理机构规定期限内不进行整改的,由公路管理机构确定的施工单位按照规定标准代为整改,所需费用由增设平交道口的申请人承担。
明示办理依据和办理记录
-/
def check_f40cfcc2e551_17 : Rule :=
  ⟨"对验收不合格,且在公路管理机构规定期限内不进行整改的,由公路管理机构确定的施工单位", .standard, "按照规定标准", "代为整改,所需费用由增设平交道口的申请人承担"⟩
theorem rule_f40cfcc2e551_17 (e : Evidence) :
    review check_f40cfcc2e551_17 e = .recorded ↔ e.scope check_f40cfcc2e551_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f40cfcc2e551_17 e = .yes ∧ e.record check_f40cfcc2e551_17.action = .yes ∧
      e.follows check_f40cfcc2e551_17.basis check_f40cfcc2e551_17.action = .yes :=
  recorded_iff check_f40cfcc2e551_17 e
example : tests check_f40cfcc2e551_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十二条（节选）　市、区（市）人民政府按照有关规定给予补助。
明示办理依据和办理记录
-/
def check_ad080f2d3d6f_42 : Rule :=
  ⟨"市、区（市）人民政府", .standard, "按照有关规定", "给予补助"⟩
theorem rule_ad080f2d3d6f_42 (e : Evidence) :
    review check_ad080f2d3d6f_42 e = .recorded ↔ e.scope check_ad080f2d3d6f_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad080f2d3d6f_42 e = .yes ∧ e.record check_ad080f2d3d6f_42.action = .yes ∧
      e.follows check_ad080f2d3d6f_42.basis check_ad080f2d3d6f_42.action = .yes :=
  recorded_iff check_ad080f2d3d6f_42 e
example : tests check_ad080f2d3d6f_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十三条（节选）　人大常委会依照本条例对本级执法机关的执法责任制工作进行监督。
明示办理依据和办理记录
-/
def check_10df6be815cc_13 : Rule :=
  ⟨"人大常委会", .standard, "依照本条例", "对本级执法机关的执法责任制工作进行监督"⟩
theorem rule_10df6be815cc_13 (e : Evidence) :
    review check_10df6be815cc_13 e = .recorded ↔ e.scope check_10df6be815cc_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10df6be815cc_13 e = .yes ∧ e.record check_10df6be815cc_13.action = .yes ∧
      e.follows check_10df6be815cc_13.basis check_10df6be815cc_13.action = .yes :=
  recorded_iff check_10df6be815cc_13 e
example : tests check_10df6be815cc_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十条（节选）　残疾学生达五人以上的普通义务教育学校根据实际需要设立资源教室。
所据情况和办理记录
-/
def check_99d386e0fb91_20 : Rule :=
  ⟨"残疾学生达五人以上的普通义务教育学校", .circumstance, "根据实际需要", "设立资源教室"⟩
theorem rule_99d386e0fb91_20 (e : Evidence) :
    review check_99d386e0fb91_20 e = .recorded ↔ e.scope check_99d386e0fb91_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_99d386e0fb91_20 e = .yes ∧ e.record check_99d386e0fb91_20.action = .yes ∧
      e.follows check_99d386e0fb91_20.basis check_99d386e0fb91_20.action = .yes :=
  recorded_iff check_99d386e0fb91_20 e
example : tests check_99d386e0fb91_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十九条（节选）　对核定为最低生活保障边缘的残疾人家庭、有两名以上（含两名）残疾人或者老年残疾人的家庭、重度残疾人家庭按照规定给予补助。
明示办理依据和办理记录
-/
def check_99d386e0fb91_39 : Rule :=
  ⟨"对核定为最低生活保障边缘的残疾人家庭、有两名以上（含两名）残疾人或者老年残疾人的家庭、重度残疾人家庭", .standard, "按照规定", "给予补助"⟩
theorem rule_99d386e0fb91_39 (e : Evidence) :
    review check_99d386e0fb91_39 e = .recorded ↔ e.scope check_99d386e0fb91_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_99d386e0fb91_39 e = .yes ∧ e.record check_99d386e0fb91_39.action = .yes ∧
      e.follows check_99d386e0fb91_39.basis check_99d386e0fb91_39.action = .yes :=
  recorded_iff check_99d386e0fb91_39 e
example : tests check_99d386e0fb91_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第六条（节选）　市人民政府依法确定的轨道交通经营单位依照本条例负责轨道交通建设、运营、开发以及有关管理工作。
明示办理依据和办理记录
-/
def check_b80a31a8a63a_6 : Rule :=
  ⟨"市人民政府依法确定的轨道交通经营单位", .standard, "依照本条例", "负责轨道交通建设、运营、开发以及有关管理工作"⟩
theorem rule_b80a31a8a63a_6 (e : Evidence) :
    review check_b80a31a8a63a_6 e = .recorded ↔ e.scope check_b80a31a8a63a_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b80a31a8a63a_6 e = .yes ∧ e.record check_b80a31a8a63a_6.action = .yes ∧
      e.follows check_b80a31a8a63a_6.basis check_b80a31a8a63a_6.action = .yes :=
  recorded_iff check_b80a31a8a63a_6 e
example : tests check_b80a31a8a63a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
