import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第四十二条（节选）　市、县（市）区人民政府有关部门违反本条例规定，有下列行为之一的，由其上一级行政部门或者本级监察机关责令改正；拒不改正的，取消其当年度评先评优资格，并对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_ff2f8f34ec24_42 : Rule :=
  ⟨"市、县（市）区人民政府有关部门违反本条例规定，有下列行为之一的，由其上一级行政部门或者本级监察机关责令改正；拒不改正的，取消其当年度评先评优资格，并", none, "依法给予行政处分"⟩
theorem rule_ff2f8f34ec24_42 (e : Evidence) :
    (review check_ff2f8f34ec24_42 e = .supervisorBranch ∨ review check_ff2f8f34ec24_42 e = .otherBranch) ↔
      identified check_ff2f8f34ec24_42 e :=
  identified_iff check_ff2f8f34ec24_42 e
example : tests check_ff2f8f34ec24_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十三条（节选）　市、县（市）区人民政府有关部门违反本条例第二十三条第一款规定，对于不能在六个月内办理兑现的事项，未予以书面说明的，由上一级行政主管部门或者本级人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a9054735f30c_43 : Rule :=
  ⟨"市、县（市）区人民政府有关部门违反本条例第二十三条第一款规定，对于不能在六个月内办理兑现的事项，未予以书面说明的，由上一级行政主管部门或者本级人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_a9054735f30c_43 (e : Evidence) :
    (review check_a9054735f30c_43 e = .supervisorBranch ∨ review check_a9054735f30c_43 e = .otherBranch) ↔
      identified check_a9054735f30c_43 e :=
  identified_iff check_a9054735f30c_43 e
example : tests check_a9054735f30c_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十四条（节选）　市、县（市）区人民政府有关部门及其工作人员违反本条例第三十九条第一款、第四十条规定行为之一的，由上一级行政主管部门或者本级人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a9054735f30c_44 : Rule :=
  ⟨"市、县（市）区人民政府有关部门及其工作人员违反本条例第三十九条第一款、第四十条规定行为之一的，由上一级行政主管部门或者本级人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_a9054735f30c_44 (e : Evidence) :
    (review check_a9054735f30c_44 e = .supervisorBranch ∨ review check_a9054735f30c_44 e = .otherBranch) ↔
      identified check_a9054735f30c_44 e :=
  identified_iff check_a9054735f30c_44 e
example : tests check_a9054735f30c_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十六条（节选）　城乡规划主管部门超越职权或者对不符合法定条件的申请人核发建设工程规划核实合格证明，或者未在法定期限内核发建设工程规划核实合格证明的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_17f0adbb0342_56 : Rule :=
  ⟨"城乡规划主管部门超越职权或者对不符合法定条件的申请人核发建设工程规划核实合格证明，或者未在法定期限内核发建设工程规划核实合格证明的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_17f0adbb0342_56 (e : Evidence) :
    (review check_17f0adbb0342_56 e = .supervisorBranch ∨ review check_17f0adbb0342_56 e = .otherBranch) ↔
      identified check_17f0adbb0342_56 e :=
  identified_iff check_17f0adbb0342_56 e
example : tests check_17f0adbb0342_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
