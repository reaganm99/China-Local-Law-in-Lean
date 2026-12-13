import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第三十四条（节选）　国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由相关单位依法责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f9df0532b0de_34 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由相关单位依法责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_f9df0532b0de_34 (e : Evidence) :
    (review check_f9df0532b0de_34 e = .supervisorBranch ∨ review check_f9df0532b0de_34 e = .otherBranch) ↔
      identified check_f9df0532b0de_34 e :=
  identified_iff check_f9df0532b0de_34 e
example : tests check_f9df0532b0de_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第二十九条（节选）　相关主管部门以及其他有关单位在春砂仁保护发展工作中未按照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d2e7cee29fa4_29 : Rule :=
  ⟨"相关主管部门以及其他有关单位在春砂仁保护发展工作中未按照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_d2e7cee29fa4_29 (e : Evidence) :
    (review check_d2e7cee29fa4_29 e = .supervisorBranch ∨ review check_d2e7cee29fa4_29 e = .otherBranch) ↔
      identified check_d2e7cee29fa4_29 e :=
  identified_iff check_d2e7cee29fa4_29 e
example : tests check_d2e7cee29fa4_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
