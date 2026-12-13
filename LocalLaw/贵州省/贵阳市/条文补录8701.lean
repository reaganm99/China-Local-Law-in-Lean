import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第三十一条（节选）　司法行政部门、乡（镇）人民政府、街道办事处、基层人民法院及其工作人员在指导人民调解工作中有违法、违纪行为的，由有关机关责令改正，并且予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_619a5241e8c3_31 : Rule :=
  ⟨"司法行政部门、乡（镇）人民政府、街道办事处、基层人民法院及其工作人员在指导人民调解工作中有违法、违纪行为的，由有关机关责令改正，并且予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_619a5241e8c3_31 (e : Evidence) :
    (review check_619a5241e8c3_31 e = .supervisorBranch ∨ review check_619a5241e8c3_31 e = .otherBranch) ↔
      identified check_619a5241e8c3_31 e :=
  identified_iff check_619a5241e8c3_31 e
example : tests check_619a5241e8c3_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第三十六条（节选）　安全责任单位中的国家机关不履行本条例规定的大数据安全保护职责的，由其上级机关或者有关机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ff4c707c008f_36 : Rule :=
  ⟨"安全责任单位中的国家机关不履行本条例规定的大数据安全保护职责的，由其上级机关或者有关机关责令改正；", none, "依法给予处分"⟩
theorem rule_ff4c707c008f_36 (e : Evidence) :
    (review check_ff4c707c008f_36 e = .supervisorBranch ∨ review check_ff4c707c008f_36 e = .otherBranch) ↔
      identified check_ff4c707c008f_36 e :=
  identified_iff check_ff4c707c008f_36 e
example : tests check_ff4c707c008f_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
