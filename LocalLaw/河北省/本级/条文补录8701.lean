import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第六十条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5e84e09d7002_60 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_5e84e09d7002_60 (e : Evidence) :
    (review check_5e84e09d7002_60 e = .supervisorBranch ∨ review check_5e84e09d7002_60 e = .otherBranch) ↔
      identified check_5e84e09d7002_60 e :=
  identified_iff check_5e84e09d7002_60 e
example : tests check_5e84e09d7002_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第二十三条（节选）　县级以上人民政府负责建筑市场监督管理的部门及其工作人员未依法履行建筑市场监督管理职责，有下列情形之一的，由其上级主管部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_3689c9359565_23 : Rule :=
  ⟨"县级以上人民政府负责建筑市场监督管理的部门及其工作人员未依法履行建筑市场监督管理职责，有下列情形之一的，由其上级主管部门或者监察机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_3689c9359565_23 (e : Evidence) :
    (review check_3689c9359565_23 e = .supervisorBranch ∨ review check_3689c9359565_23 e = .otherBranch) ↔
      identified check_3689c9359565_23 e :=
  identified_iff check_3689c9359565_23 e
example : tests check_3689c9359565_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十七条（节选）　违反本条例规定，机关、事业单位、国有企业以法定代表人或者主要负责人变更、履行内部付款流程，或者在合同未作约定的情况下以等待竣工验收批复、决算审计等为由拒绝或者迟延支付账款的，由其上级机关、主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3fa898fd068d_67 : Rule :=
  ⟨"违反本条例规定，机关、事业单位、国有企业以法定代表人或者主要负责人变更、履行内部付款流程，或者在合同未作约定的情况下以等待竣工验收批复、决算审计等为由拒绝或者迟延支付账款的，由其上级机关、主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_3fa898fd068d_67 (e : Evidence) :
    (review check_3fa898fd068d_67 e = .supervisorBranch ∨ review check_3fa898fd068d_67 e = .otherBranch) ↔
      identified check_3fa898fd068d_67 e :=
  identified_iff check_3fa898fd068d_67 e
example : tests check_3fa898fd068d_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第三十五条（节选）　违反本条例规定，县级以上人民政府及其有关部门、地方金融监管机构发现风险没有及时提示和处置的，或者有其他滥用职权、玩忽职守、徇私舞弊等行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_62e00ae2e86d_35 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府及其有关部门、地方金融监管机构发现风险没有及时提示和处置的，或者有其他滥用职权、玩忽职守、徇私舞弊等行为的，", none, "依法给予处分"⟩
theorem rule_62e00ae2e86d_35 (e : Evidence) :
    (review check_62e00ae2e86d_35 e = .supervisorBranch ∨ review check_62e00ae2e86d_35 e = .otherBranch) ↔
      identified check_62e00ae2e86d_35 e :=
  identified_iff check_62e00ae2e86d_35 e
example : tests check_62e00ae2e86d_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十二条（节选）　县级以上人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门及其工作人员不履行本条例规定职责的，由有关机关责令改正;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2d720dfe8d41_32 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门及其工作人员不履行本条例规定职责的，由有关机关责令改正;情节严重的，", none, "依法给予处分"⟩
theorem rule_2d720dfe8d41_32 (e : Evidence) :
    (review check_2d720dfe8d41_32 e = .supervisorBranch ∨ review check_2d720dfe8d41_32 e = .otherBranch) ↔
      identified check_2d720dfe8d41_32 e :=
  identified_iff check_2d720dfe8d41_32 e
example : tests check_2d720dfe8d41_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第四十三条（节选）　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者所在单位责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_011995cd4a72_43 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者所在单位责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_011995cd4a72_43 (e : Evidence) :
    (review check_011995cd4a72_43 e = .supervisorBranch ∨ review check_011995cd4a72_43 e = .otherBranch) ↔
      identified check_011995cd4a72_43 e :=
  identified_iff check_011995cd4a72_43 e
example : tests check_011995cd4a72_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
