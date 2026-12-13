import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十二条（节选）　违反本条例规定，因保护不力，导致已经列入保护名录的传统村落、古镇、古村、历史地段被列入濒危名单的，由市、区人民政府或者江北新区管理机构按照管理权限通报批评；未按期整改或者整改不到位，致使传统村落、古镇、古村、历史地段退出保护名录的，由有权机关对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_9c6f3c48c5e0_52 : Rule :=
  ⟨"违反本条例规定，因保护不力，导致已经列入保护名录的传统村落、古镇、古村、历史地段被列入濒危名单的，由市、区人民政府或者江北新区管理机构按照管理权限通报批评；未按期整改或者整改不到位，致使传统村落、古镇、古村、历史地段退出保护名录的，由有权机关", none, "给予处分"⟩
theorem rule_9c6f3c48c5e0_52 (e : Evidence) :
    (review check_9c6f3c48c5e0_52 e = .supervisorBranch ∨ review check_9c6f3c48c5e0_52 e = .otherBranch) ↔
      identified check_9c6f3c48c5e0_52 e :=
  identified_iff check_9c6f3c48c5e0_52 e
example : tests check_9c6f3c48c5e0_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十条（节选）　市、县、区、镇人民政府及有关工作部门未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象与直接责任核对
-/
def check_7d869faea8dd_30 : Rule :=
  ⟨"市、县、区、镇人民政府及有关工作部门未依照本条例规定履行职责的，", none, "依法给予行政处分"⟩
theorem rule_7d869faea8dd_30 (e : Evidence) :
    (review check_7d869faea8dd_30 e = .supervisorBranch ∨ review check_7d869faea8dd_30 e = .otherBranch) ↔
      identified check_7d869faea8dd_30 e :=
  identified_iff check_7d869faea8dd_30 e
example : tests check_7d869faea8dd_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十四条（节选）　违反本条例规定，基层兽医机构及其工作人员未建立动物强制免疫档案的，由兽医主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象与直接责任核对
-/
def check_7d869faea8dd_34 : Rule :=
  ⟨"违反本条例规定，基层兽医机构及其工作人员未建立动物强制免疫档案的，由兽医主管部门责令改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_7d869faea8dd_34 (e : Evidence) :
    (review check_7d869faea8dd_34 e = .supervisorBranch ∨ review check_7d869faea8dd_34 e = .otherBranch) ↔
      identified check_7d869faea8dd_34 e :=
  identified_iff check_7d869faea8dd_34 e
example : tests check_7d869faea8dd_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第五十三条（节选）　有下列情形之一的，应当责令改正，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
处分对象与直接责任核对
-/
def check_6c0d80ebec7c_53 : Rule :=
  ⟨"有下列情形之一的，应当责令改正，", none, "依法给予行政处分"⟩
theorem rule_6c0d80ebec7c_53 (e : Evidence) :
    (review check_6c0d80ebec7c_53 e = .supervisorBranch ∨ review check_6c0d80ebec7c_53 e = .otherBranch) ↔
      identified check_6c0d80ebec7c_53 e :=
  identified_iff check_6c0d80ebec7c_53 e
example : tests check_6c0d80ebec7c_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
