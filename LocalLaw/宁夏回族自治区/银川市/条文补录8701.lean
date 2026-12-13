import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十九条（节选）　行政管理部门及其工作人员有下列情形之一的，由其上一级行政管理部门或者本级人民政府依法责令改正，情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分；
处分对象与直接责任核对
-/
def check_00995239f6f3_39 : Rule :=
  ⟨"行政管理部门及其工作人员有下列情形之一的，由其上一级行政管理部门或者本级人民政府依法责令改正，情节严重的，", none, "给予行政处分"⟩
theorem rule_00995239f6f3_39 (e : Evidence) :
    (review check_00995239f6f3_39 e = .supervisorBranch ∨ review check_00995239f6f3_39 e = .otherBranch) ↔
      identified check_00995239f6f3_39 e :=
  identified_iff check_00995239f6f3_39 e
example : tests check_00995239f6f3_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第十七条（节选）　乡（镇）人民政府或者县（区、市）人民政府有关行政主管部门违反本条例规定，由本级人民政府、上级人民政府有关行政主管部门或者监察机关依据职责责令改正，通报批评，并对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_4396f13557cf_17 : Rule :=
  ⟨"乡（镇）人民政府或者县（区、市）人民政府有关行政主管部门违反本条例规定，由本级人民政府、上级人民政府有关行政主管部门或者监察机关依据职责责令改正，通报批评，并", none, "依法给予行政处分"⟩
theorem rule_4396f13557cf_17 (e : Evidence) :
    (review check_4396f13557cf_17 e = .supervisorBranch ∨ review check_4396f13557cf_17 e = .otherBranch) ↔
      identified check_4396f13557cf_17 e :=
  identified_iff check_4396f13557cf_17 e
example : tests check_4396f13557cf_17 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
