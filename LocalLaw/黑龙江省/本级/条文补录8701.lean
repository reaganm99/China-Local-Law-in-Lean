import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第五十八条（节选）　违反本条例规定，县级以上人民政府及其相关部门徇私舞弊、滥用职权、玩忽职守的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ff926fcc50f5_58 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府及其相关部门徇私舞弊、滥用职权、玩忽职守的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_ff926fcc50f5_58 (e : Evidence) :
    (review check_ff926fcc50f5_58 e = .supervisorBranch ∨ review check_ff926fcc50f5_58 e = .otherBranch) ↔
      identified check_ff926fcc50f5_58 e :=
  identified_iff check_ff926fcc50f5_58 e
example : tests check_ff926fcc50f5_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第六十九条（节选）　各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2774f6746c99_69 : Rule :=
  ⟨"各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_2774f6746c99_69 (e : Evidence) :
    (review check_2774f6746c99_69 e = .supervisorBranch ∨ review check_2774f6746c99_69 e = .otherBranch) ↔
      identified check_2774f6746c99_69 e :=
  identified_iff check_2774f6746c99_69 e
example : tests check_2774f6746c99_69 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十九条（节选）　县级以上人民政府应当定期组织对促进旅游业发展工作情况进行监督检查，对未按照本条例规定履行有关工作职责的，责令限期整改；未按照要求组织整改或者整改不到位的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1d49744e4d96_59 : Rule :=
  ⟨"县级以上人民政府应当定期组织对促进旅游业发展工作情况进行监督检查，对未按照本条例规定履行有关工作职责的，责令限期整改；未按照要求组织整改或者整改不到位的，", none, "依法给予处分"⟩
theorem rule_1d49744e4d96_59 (e : Evidence) :
    (review check_1d49744e4d96_59 e = .supervisorBranch ∨ review check_1d49744e4d96_59 e = .otherBranch) ↔
      identified check_1d49744e4d96_59 e :=
  identified_iff check_1d49744e4d96_59 e
example : tests check_1d49744e4d96_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第八十条（节选）　各级人民政府和有关部门及其工作人员在促进民营经济发展工作中，不作为、乱作为、互相推诿，或者违反平等对待规定的，或者滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ed5cd00fb3b2_80 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员在促进民营经济发展工作中，不作为、乱作为、互相推诿，或者违反平等对待规定的，或者滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_ed5cd00fb3b2_80 (e : Evidence) :
    (review check_ed5cd00fb3b2_80 e = .supervisorBranch ∨ review check_ed5cd00fb3b2_80 e = .otherBranch) ↔
      identified check_ed5cd00fb3b2_80 e :=
  identified_iff check_ed5cd00fb3b2_80 e
example : tests check_ed5cd00fb3b2_80 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第四十二条（节选）　各级人民政府以及有关部门在促进革命老区振兴发展工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1c689c164d0a_42 : Rule :=
  ⟨"各级人民政府以及有关部门在促进革命老区振兴发展工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_1c689c164d0a_42 (e : Evidence) :
    (review check_1c689c164d0a_42 e = .supervisorBranch ∨ review check_1c689c164d0a_42 e = .otherBranch) ↔
      identified check_1c689c164d0a_42 e :=
  identified_iff check_1c689c164d0a_42 e
example : tests check_1c689c164d0a_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
