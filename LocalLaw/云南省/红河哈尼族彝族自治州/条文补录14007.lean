import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第三十条（节选）　国家机关及其工作人员不依法履行留守儿童关爱保护职责的，由其上级机关或者所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_641f3b59ba48_30 : Rule :=
  ⟨"国家机关及其工作人员不依法履行留守儿童关爱保护职责的，由其上级机关或者所在单位责令改正，", none, "依法给予处分"⟩
theorem rule_641f3b59ba48_30 (e : Evidence) :
    (review check_641f3b59ba48_30 e = .supervisorBranch ∨ review check_641f3b59ba48_30 e = .otherBranch) ↔
      identified check_641f3b59ba48_30 e :=
  identified_iff check_641f3b59ba48_30 e
example : tests check_641f3b59ba48_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
