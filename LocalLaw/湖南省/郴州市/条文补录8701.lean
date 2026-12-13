import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十六条（节选）　违反本条例规定，国家机关及其工作人员在历史文化名城、名镇、名村保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_4b5aa0d8d87f_36 : Rule :=
  ⟨"违反本条例规定，国家机关及其工作人员在历史文化名城、名镇、名村保护工作中有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_4b5aa0d8d87f_36 (e : Evidence) :
    (review check_4b5aa0d8d87f_36 e = .supervisorBranch ∨ review check_4b5aa0d8d87f_36 e = .otherBranch) ↔
      identified check_4b5aa0d8d87f_36 e :=
  identified_iff check_4b5aa0d8d87f_36 e
example : tests check_4b5aa0d8d87f_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十八条（节选）　违反本条例规定，无权批准而非法批准、超越权限批准或者违反法定程序批准在苏仙岭―万华岩风景名胜区内进行建设的，其批准文件无效，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2e11101802d3_38 : Rule :=
  ⟨"违反本条例规定，无权批准而非法批准、超越权限批准或者违反法定程序批准在苏仙岭―万华岩风景名胜区内进行建设的，其批准文件无效，", none, "依法给予处分"⟩
theorem rule_2e11101802d3_38 (e : Evidence) :
    (review check_2e11101802d3_38 e = .supervisorBranch ∨ review check_2e11101802d3_38 e = .otherBranch) ↔
      identified check_2e11101802d3_38 e :=
  identified_iff check_2e11101802d3_38 e
example : tests check_2e11101802d3_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
