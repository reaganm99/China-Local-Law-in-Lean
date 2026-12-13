import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第三十条（节选）　文物部门、规划和自然资源部门以及其他有关部门在北京中轴线保护工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b7cac74d8305_30 : Rule :=
  ⟨"文物部门、规划和自然资源部门以及其他有关部门在北京中轴线保护工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_b7cac74d8305_30 (e : Evidence) :
    (review check_b7cac74d8305_30 e = .supervisorBranch ∨ review check_b7cac74d8305_30 e = .otherBranch) ↔
      identified check_b7cac74d8305_30 e :=
  identified_iff check_b7cac74d8305_30 e
example : tests check_b7cac74d8305_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十八条（节选）　市交通行政管理部门、市公路管理机构不依法或者不正当履行公路管理职责的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_45c91a7b44e6_58 : Rule :=
  ⟨"市交通行政管理部门、市公路管理机构不依法或者不正当履行公路管理职责的，由其上级行政机关或者监察机关责令改正，", none, "依法给予行政处分"⟩
theorem rule_45c91a7b44e6_58 (e : Evidence) :
    (review check_45c91a7b44e6_58 e = .supervisorBranch ∨ review check_45c91a7b44e6_58 e = .otherBranch) ↔
      identified check_45c91a7b44e6_58 e :=
  identified_iff check_45c91a7b44e6_58 e
example : tests check_45c91a7b44e6_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十七条（节选）　市人民政府有关部门和区、县人民政府及其有关部门违反本办法第十六条、第十七条、第十九条规定的，由市人民政府或者所属区、县人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_92bcc0147d61_57 : Rule :=
  ⟨"市人民政府有关部门和区、县人民政府及其有关部门违反本办法第十六条、第十七条、第十九条规定的，由市人民政府或者所属区、县人民政府责令限期改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_92bcc0147d61_57 (e : Evidence) :
    (review check_92bcc0147d61_57 e = .supervisorBranch ∨ review check_92bcc0147d61_57 e = .otherBranch) ↔
      identified check_92bcc0147d61_57 e :=
  identified_iff check_92bcc0147d61_57 e
example : tests check_92bcc0147d61_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十二条（节选）　不履行法定职责的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_eece1816ecf7_12 : Rule :=
  ⟨"不履行法定职责的，由所在单位或者上级主管部门", none, "依法给予处分"⟩
theorem rule_eece1816ecf7_12 (e : Evidence) :
    (review check_eece1816ecf7_12 e = .supervisorBranch ∨ review check_eece1816ecf7_12 e = .otherBranch) ↔
      identified check_eece1816ecf7_12 e :=
  identified_iff check_eece1816ecf7_12 e
example : tests check_eece1816ecf7_12 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
