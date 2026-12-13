import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四十四条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e89c8cff8cf9_44 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_e89c8cff8cf9_44 (e : Evidence) :
    (review check_e89c8cff8cf9_44 e = .supervisorBranch ∨ review check_e89c8cff8cf9_44 e = .otherBranch) ↔
      identified check_e89c8cff8cf9_44 e :=
  identified_iff check_e89c8cff8cf9_44 e
example : tests check_e89c8cff8cf9_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四十五条（节选）　国家机关及其工作人员违反本条例，有下列行为之一的，由其主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_e89c8cff8cf9_45 : Rule :=
  ⟨"国家机关及其工作人员违反本条例，有下列行为之一的，由其主管机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_e89c8cff8cf9_45 (e : Evidence) :
    (review check_e89c8cff8cf9_45 e = .supervisorBranch ∨ review check_e89c8cff8cf9_45 e = .otherBranch) ↔
      identified check_e89c8cff8cf9_45 e :=
  identified_iff check_e89c8cff8cf9_45 e
example : tests check_e89c8cff8cf9_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十五条（节选）　违反本条例规定，国家机关及其工作人员未履行公共文化服务保障职责的，由其上级机关或者主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_944564c8d6fe_45 : Rule :=
  ⟨"违反本条例规定，国家机关及其工作人员未履行公共文化服务保障职责的，由其上级机关或者主管部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_944564c8d6fe_45 (e : Evidence) :
    (review check_944564c8d6fe_45 e = .supervisorBranch ∨ review check_944564c8d6fe_45 e = .otherBranch) ↔
      identified check_944564c8d6fe_45 e :=
  identified_iff check_944564c8d6fe_45 e
example : tests check_944564c8d6fe_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十七条（节选）　违反本条例规定，侵占、挤占、挪用、擅自拆除公共文化设施，或者拆除公共文化设施未按照规定重建的，由其上级机关或者主管部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_944564c8d6fe_47 : Rule :=
  ⟨"违反本条例规定，侵占、挤占、挪用、擅自拆除公共文化设施，或者拆除公共文化设施未按照规定重建的，由其上级机关或者主管部门责令限期改正;情节严重的，", none, "依法给予处分"⟩
theorem rule_944564c8d6fe_47 (e : Evidence) :
    (review check_944564c8d6fe_47 e = .supervisorBranch ∨ review check_944564c8d6fe_47 e = .otherBranch) ↔
      identified check_944564c8d6fe_47 e :=
  identified_iff check_944564c8d6fe_47 e
example : tests check_944564c8d6fe_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十八条（节选）　违反本条例规定，新建、改建、扩建居民住宅区，建设规划主管部门未按照规定同步审查该居民住宅区公共文化设施建设设计方案的，由其上级机关或者主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_944564c8d6fe_48 : Rule :=
  ⟨"违反本条例规定，新建、改建、扩建居民住宅区，建设规划主管部门未按照规定同步审查该居民住宅区公共文化设施建设设计方案的，由其上级机关或者主管部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_944564c8d6fe_48 (e : Evidence) :
    (review check_944564c8d6fe_48 e = .supervisorBranch ∨ review check_944564c8d6fe_48 e = .otherBranch) ↔
      identified check_944564c8d6fe_48 e :=
  identified_iff check_944564c8d6fe_48 e
example : tests check_944564c8d6fe_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十九条（节选）　违反本条例规定，侵占、挪用公共文化服务资金的，由其上级机关或者主管部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_944564c8d6fe_49 : Rule :=
  ⟨"违反本条例规定，侵占、挪用公共文化服务资金的，由其上级机关或者主管部门责令限期改正;情节严重的，", none, "依法给予处分"⟩
theorem rule_944564c8d6fe_49 (e : Evidence) :
    (review check_944564c8d6fe_49 e = .supervisorBranch ∨ review check_944564c8d6fe_49 e = .otherBranch) ↔
      identified check_944564c8d6fe_49 e :=
  identified_iff check_944564c8d6fe_49 e
example : tests check_944564c8d6fe_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第五十五条（节选）　城乡规划报送审批前，城乡规划主管部门未按程序公示、听证等，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_8182a9dcd187_55 : Rule :=
  ⟨"城乡规划报送审批前，城乡规划主管部门未按程序公示、听证等，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；", none, "依法给予行政处分"⟩
theorem rule_8182a9dcd187_55 (e : Evidence) :
    (review check_8182a9dcd187_55 e = .supervisorBranch ∨ review check_8182a9dcd187_55 e = .otherBranch) ↔
      identified check_8182a9dcd187_55 e :=
  identified_iff check_8182a9dcd187_55 e
example : tests check_8182a9dcd187_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十七条（节选）　各级人民政府未依法履行学校安全管理职责的，由上级人民政府责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_baff3bd55a11_47 : Rule :=
  ⟨"各级人民政府未依法履行学校安全管理职责的，由上级人民政府责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_baff3bd55a11_47 (e : Evidence) :
    (review check_baff3bd55a11_47 e = .supervisorBranch ∨ review check_baff3bd55a11_47 e = .otherBranch) ↔
      identified check_baff3bd55a11_47 e :=
  identified_iff check_baff3bd55a11_47 e
example : tests check_baff3bd55a11_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十八条（节选）　县级以上人民政府有关部门未依法履行学校安全管理职责的，由本级人民政府或者上级主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_baff3bd55a11_48 : Rule :=
  ⟨"县级以上人民政府有关部门未依法履行学校安全管理职责的，由本级人民政府或者上级主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_baff3bd55a11_48 (e : Evidence) :
    (review check_baff3bd55a11_48 e = .supervisorBranch ∨ review check_baff3bd55a11_48 e = .otherBranch) ↔
      identified check_baff3bd55a11_48 e :=
  identified_iff check_baff3bd55a11_48 e
example : tests check_baff3bd55a11_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第五十六条（节选）　国家机关、事业单位未在规定期限内支付中小企业货物、工程、服务款项的，由其上级机关、主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d76a19df33c5_56 : Rule :=
  ⟨"国家机关、事业单位未在规定期限内支付中小企业货物、工程、服务款项的，由其上级机关、主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_d76a19df33c5_56 (e : Evidence) :
    (review check_d76a19df33c5_56 e = .supervisorBranch ∨ review check_d76a19df33c5_56 e = .otherBranch) ↔
      identified check_d76a19df33c5_56 e :=
  identified_iff check_d76a19df33c5_56 e
example : tests check_d76a19df33c5_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十四条（节选）　广告审查机关对违法的广告内容作出审查批准决定的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级机关、监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_926344260f0c_24 : Rule :=
  ⟨"广告审查机关对违法的广告内容作出审查批准决定的，", some "由其所在单位或者上级机关、监察机关", "依法给予处分"⟩
theorem rule_926344260f0c_24 (e : Evidence) :
    (review check_926344260f0c_24 e = .supervisorBranch ∨ review check_926344260f0c_24 e = .otherBranch) ↔
      identified check_926344260f0c_24 e :=
  identified_iff check_926344260f0c_24 e
example : tests check_926344260f0c_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第五十一条（节选）　广播电视播出机构、广播电视传送服务单位未按照国家和省有关规定履行广播电视公共服务的职责和义务的，由县级以上人民政府广播电视行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_361ff688f952_51 : Rule :=
  ⟨"广播电视播出机构、广播电视传送服务单位未按照国家和省有关规定履行广播电视公共服务的职责和义务的，由县级以上人民政府广播电视行政部门责令改正，", none, "依法给予处分"⟩
theorem rule_361ff688f952_51 (e : Evidence) :
    (review check_361ff688f952_51 e = .supervisorBranch ∨ review check_361ff688f952_51 e = .otherBranch) ↔
      identified check_361ff688f952_51 e :=
  identified_iff check_361ff688f952_51 e
example : tests check_361ff688f952_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第五十一条（节选）　国家机关及其工作人员违反本条例规定的，由其主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_43035e93b678_51 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定的，由其主管机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_43035e93b678_51 (e : Evidence) :
    (review check_43035e93b678_51 e = .supervisorBranch ∨ review check_43035e93b678_51 e = .otherBranch) ↔
      identified check_43035e93b678_51 e :=
  identified_iff check_43035e93b678_51 e
example : tests check_43035e93b678_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
