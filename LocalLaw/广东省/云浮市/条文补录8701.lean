import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十七条（节选）　各级人民政府、有关部门及其工作人员未依法履行本条例所规定职责的，由有关机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e2026add92f2_27 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员未依法履行本条例所规定职责的，由有关机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e2026add92f2_27 (e : Evidence) :
    (review check_e2026add92f2_27 e = .supervisorBranch ∨ review check_e2026add92f2_27 e = .otherBranch) ↔
      identified check_e2026add92f2_27 e :=
  identified_iff check_e2026add92f2_27 e
example : tests check_e2026add92f2_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第三十一条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d797307f3cdf_31 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_d797307f3cdf_31 (e : Evidence) :
    (review check_d797307f3cdf_31 e = .supervisorBranch ∨ review check_d797307f3cdf_31 e = .otherBranch) ↔
      identified check_d797307f3cdf_31 e :=
  identified_iff check_d797307f3cdf_31 e
example : tests check_d797307f3cdf_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
