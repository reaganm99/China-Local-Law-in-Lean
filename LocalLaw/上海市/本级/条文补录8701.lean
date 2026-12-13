import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十七条（节选）　违反本条例规定，各级人民政府及其有关部门未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_59b5edb871ff_67 : Rule :=
  ⟨"违反本条例规定，各级人民政府及其有关部门未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_59b5edb871ff_67 (e : Evidence) :
    (review check_59b5edb871ff_67 e = .supervisorBranch ∨ review check_59b5edb871ff_67 e = .otherBranch) ↔
      identified check_59b5edb871ff_67 e :=
  identified_iff check_59b5edb871ff_67 e
example : tests check_59b5edb871ff_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第四十一条（节选）　有关行政管理部门违反本条例的规定，拒不履行执法协作职责的，由本级人民政府或者上级主管部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_36f69333fd7f_41 : Rule :=
  ⟨"有关行政管理部门违反本条例的规定，拒不履行执法协作职责的，由本级人民政府或者上级主管部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_36f69333fd7f_41 (e : Evidence) :
    (review check_36f69333fd7f_41 e = .supervisorBranch ∨ review check_36f69333fd7f_41 e = .otherBranch) ↔
      identified check_36f69333fd7f_41 e :=
  identified_iff check_36f69333fd7f_41 e
example : tests check_36f69333fd7f_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七十五条（节选）　生态环境部门和其他有关行政管理部门应当依法履行监督管理职责，有下列违法行为的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
处分对象与直接责任核对
-/
def check_8cf39f0bccc5_75 : Rule :=
  ⟨"生态环境部门和其他有关行政管理部门应当依法履行监督管理职责，有下列违法行为的，由所在单位或者上级主管部门", none, "依法给予行政处分"⟩
theorem rule_8cf39f0bccc5_75 (e : Evidence) :
    (review check_8cf39f0bccc5_75 e = .supervisorBranch ∨ review check_8cf39f0bccc5_75 e = .otherBranch) ↔
      identified check_8cf39f0bccc5_75 e :=
  identified_iff check_8cf39f0bccc5_75 e
example : tests check_8cf39f0bccc5_75 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第四十七条（节选）　侵占、挪用义务教育经费或者向学校非法收取、摊派费用的，依法由上级人民政府或者其教育行政部门、财政部门、价格行政部门和审计机关根据职责分工责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3cfef4b3db1f_47 : Rule :=
  ⟨"侵占、挪用义务教育经费或者向学校非法收取、摊派费用的，依法由上级人民政府或者其教育行政部门、财政部门、价格行政部门和审计机关根据职责分工责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_3cfef4b3db1f_47 (e : Evidence) :
    (review check_3cfef4b3db1f_47 e = .supervisorBranch ∨ review check_3cfef4b3db1f_47 e = .otherBranch) ↔
      identified check_3cfef4b3db1f_47 e :=
  identified_iff check_3cfef4b3db1f_47 e
example : tests check_3cfef4b3db1f_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十七条（节选）　负有公共服务职责的部门和单位未依法提供无障碍社会服务的，由本级人民政府或者上级主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8ffd735b1987_77 : Rule :=
  ⟨"负有公共服务职责的部门和单位未依法提供无障碍社会服务的，由本级人民政府或者上级主管部门责令限期改正；逾期未改正的，", none, "依法给予处分"⟩
theorem rule_8ffd735b1987_77 (e : Evidence) :
    (review check_8ffd735b1987_77 e = .supervisorBranch ∨ review check_8ffd735b1987_77 e = .otherBranch) ↔
      identified check_8ffd735b1987_77 e :=
  identified_iff check_8ffd735b1987_77 e
example : tests check_8ffd735b1987_77 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
