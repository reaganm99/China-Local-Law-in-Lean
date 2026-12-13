import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五十四条（节选）　环境卫生、住房和城乡建设、生态环境、农业农村等有关主管部门违反本条例规定，未履行生活垃圾管理相应职责的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9a13eacbc090_54 : Rule :=
  ⟨"环境卫生、住房和城乡建设、生态环境、农业农村等有关主管部门违反本条例规定，未履行生活垃圾管理相应职责的，由本级人民政府或者上级人民政府有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_9a13eacbc090_54 (e : Evidence) :
    (review check_9a13eacbc090_54 e = .supervisorBranch ∨ review check_9a13eacbc090_54 e = .otherBranch) ↔
      identified check_9a13eacbc090_54 e :=
  identified_iff check_9a13eacbc090_54 e
example : tests check_9a13eacbc090_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
