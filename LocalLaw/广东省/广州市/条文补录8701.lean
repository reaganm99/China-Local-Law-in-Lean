import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第十九条（节选）　各级人民政府有关行政管理部门及其工作人员违反本条例规定，未依法履行职责的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8a8bb6c8741e_19 : Rule :=
  ⟨"各级人民政府有关行政管理部门及其工作人员违反本条例规定，未依法履行职责的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_8a8bb6c8741e_19 (e : Evidence) :
    (review check_8a8bb6c8741e_19 e = .supervisorBranch ∨ review check_8a8bb6c8741e_19 e = .otherBranch) ↔
      identified check_8a8bb6c8741e_19 e :=
  identified_iff check_8a8bb6c8741e_19 e
example : tests check_8a8bb6c8741e_19 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第七十二条（节选）　违反本条例第四十三条第一款、第二款规定，有关部门在办理项目选址、环境影响评价手续之前未征求南沙新区管理机构意见的，由上级行政机关或者有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2779f59e98d6_72 : Rule :=
  ⟨"违反本条例第四十三条第一款、第二款规定，有关部门在办理项目选址、环境影响评价手续之前未征求南沙新区管理机构意见的，由上级行政机关或者有关部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_2779f59e98d6_72 (e : Evidence) :
    (review check_2779f59e98d6_72 e = .supervisorBranch ∨ review check_2779f59e98d6_72 e = .otherBranch) ↔
      identified check_2779f59e98d6_72 e :=
  identified_iff check_2779f59e98d6_72 e
example : tests check_2779f59e98d6_72 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四十三条（节选）　城市管理综合执法机关不制止聘用人员实施行政处罚、行政强制，情节严重的，或者安排聘用人员实施行政处罚、行政强制的，由其上级行政机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_cc21165aaf13_43 : Rule :=
  ⟨"城市管理综合执法机关不制止聘用人员实施行政处罚、行政强制，情节严重的，或者安排聘用人员实施行政处罚、行政强制的，由其上级行政机关或者监察机关", none, "依法给予行政处分"⟩
theorem rule_cc21165aaf13_43 (e : Evidence) :
    (review check_cc21165aaf13_43 e = .supervisorBranch ∨ review check_cc21165aaf13_43 e = .otherBranch) ↔
      identified check_cc21165aaf13_43 e :=
  identified_iff check_cc21165aaf13_43 e
example : tests check_cc21165aaf13_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十八条（节选）　幼儿园违反本条例第四十八条规定，拒不接受年检或者年检不合格的，由区教育行政部门责令限期改正；逾期不改正或者整改后仍不合格的，责令停止招生、停止办园，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9d783a2744d0_58 : Rule :=
  ⟨"幼儿园违反本条例第四十八条规定，拒不接受年检或者年检不合格的，由区教育行政部门责令限期改正；逾期不改正或者整改后仍不合格的，责令停止招生、停止办园，", none, "依法给予处分"⟩
theorem rule_9d783a2744d0_58 (e : Evidence) :
    (review check_9d783a2744d0_58 e = .supervisorBranch ∨ review check_9d783a2744d0_58 e = .otherBranch) ↔
      identified check_9d783a2744d0_58 e :=
  identified_iff check_9d783a2744d0_58 e
example : tests check_9d783a2744d0_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十五条（节选）　有下列行为之一的，由同级人民政府或者有关部门责令退还、限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员，给予处分。
处分对象与直接责任核对
-/
def check_82e2f0530a7e_25 : Rule :=
  ⟨"有下列行为之一的，由同级人民政府或者有关部门责令退还、限期改正；情节严重的，", none, "给予处分"⟩
theorem rule_82e2f0530a7e_25 (e : Evidence) :
    (review check_82e2f0530a7e_25 e = .supervisorBranch ∨ review check_82e2f0530a7e_25 e = .otherBranch) ↔
      identified check_82e2f0530a7e_25 e :=
  identified_iff check_82e2f0530a7e_25 e
example : tests check_82e2f0530a7e_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十八条（节选）　水工程管理单位违反本条例第四十五条第三款规定，拒不执行水量调度方案和调度指令的，由市水务行政主管部门责令改正、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d74ff28c1361_58 : Rule :=
  ⟨"水工程管理单位违反本条例第四十五条第三款规定，拒不执行水量调度方案和调度指令的，由市水务行政主管部门责令改正、通报批评；", none, "依法给予处分"⟩
theorem rule_d74ff28c1361_58 (e : Evidence) :
    (review check_d74ff28c1361_58 e = .supervisorBranch ∨ review check_d74ff28c1361_58 e = .otherBranch) ↔
      identified check_d74ff28c1361_58 e :=
  identified_iff check_d74ff28c1361_58 e
example : tests check_d74ff28c1361_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
