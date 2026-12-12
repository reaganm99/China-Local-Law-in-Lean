import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第三十一条（节选）　违反本条例第十九条第二款规定，临时建设者未按照批准内容进行临时建设，在规划预留的中小学校、幼儿园建设用地上建造永久性建筑物、构筑物和其他设施的，由自然资源和规划主管部门责令停止建设、限期拆除，
明示承办与办理环节
-/
def check_b5a4d57e07a4_31 : Rule :=
  ⟨"违反本条例第十九条第二款规定，临时建设者未按照批准内容进行临时建设，在规划预留的中小学校、幼儿园建设用地上建造永久性建筑物、构筑物和其他设施的，", false, .department, "自然资源和规划主管部门", .order, "责令停止建设、限期拆除"⟩
theorem rule_b5a4d57e07a4_31 (e : Evidence) :
    review check_b5a4d57e07a4_31 e = .matched ↔ confirmed check_b5a4d57e07a4_31 e :=
  matched_iff check_b5a4d57e07a4_31 e
example : tests check_b5a4d57e07a4_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第四十条（节选）　本条例的具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_e0227a6c11db_40 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_e0227a6c11db_40 (e : Evidence) :
    review check_e0227a6c11db_40 e = .matched ↔ confirmed check_e0227a6c11db_40 e :=
  matched_iff check_e0227a6c11db_40 e
example : tests check_e0227a6c11db_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规的规定，需要进一步明确具体含义，或者施行后出现新的情况需要明确适用依据的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_f499fe853f4c_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规的规定，需要进一步明确具体含义，或者施行后出现新的情况需要明确适用依据的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_f499fe853f4c_52 (e : Evidence) :
    review check_f499fe853f4c_52 e = .matched ↔ confirmed check_f499fe853f4c_52 e :=
  matched_iff check_f499fe853f4c_52 e
example : tests check_f499fe853f4c_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第三十九条（节选）　本条例的具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_f3a2a7d50f39_39 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_f3a2a7d50f39_39 (e : Evidence) :
    review check_f3a2a7d50f39_39 e = .matched ↔ confirmed check_f3a2a7d50f39_39 e :=
  matched_iff check_f3a2a7d50f39_39 e
example : tests check_f3a2a7d50f39_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
