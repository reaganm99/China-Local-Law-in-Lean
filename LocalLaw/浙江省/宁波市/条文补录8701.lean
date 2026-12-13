import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十八条（节选）　国家机关或者依法具有行政管理职能的组织及其工作人员违反本条例规定，未依法履行职责，违法使用、允许他人使用或者泄露履行公务过程中所知悉的技术秘密的，由其上级主管部门或者所在单位责令改正，并由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5bdcca577067_18 : Rule :=
  ⟨"国家机关或者依法具有行政管理职能的组织及其工作人员违反本条例规定，未依法履行职责，违法使用、允许他人使用或者泄露履行公务过程中所知悉的技术秘密的，由其上级主管部门或者所在单位责令改正，并由有权机关", none, "依法给予处分"⟩
theorem rule_5bdcca577067_18 (e : Evidence) :
    (review check_5bdcca577067_18 e = .supervisorBranch ∨ review check_5bdcca577067_18 e = .otherBranch) ↔
      identified check_5bdcca577067_18 e :=
  identified_iff check_5bdcca577067_18 e
example : tests check_5bdcca577067_18 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第三十二条（节选）　违反本条例规定，有关行政主管部门及其工作人员在余姚江水污染防治工作中未依法履行职责的，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9ffaadf3ac04_32 : Rule :=
  ⟨"违反本条例规定，有关行政主管部门及其工作人员在余姚江水污染防治工作中未依法履行职责的，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关", none, "依法给予处分"⟩
theorem rule_9ffaadf3ac04_32 (e : Evidence) :
    (review check_9ffaadf3ac04_32 e = .supervisorBranch ∨ review check_9ffaadf3ac04_32 e = .otherBranch) ↔
      identified check_9ffaadf3ac04_32 e :=
  identified_iff check_9ffaadf3ac04_32 e
example : tests check_9ffaadf3ac04_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第三十七条（节选）　违反本条例规定，承担全民阅读促进工作职责的各级人民政府和新闻出版、文化旅游等主管部门及其工作人员有下列情形的，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_5d7c07634606_37 : Rule :=
  ⟨"违反本条例规定，承担全民阅读促进工作职责的各级人民政府和新闻出版、文化旅游等主管部门及其工作人员有下列情形的，由其所在单位或者上级机关、监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_5d7c07634606_37 (e : Evidence) :
    (review check_5d7c07634606_37 e = .supervisorBranch ∨ review check_5d7c07634606_37 e = .otherBranch) ↔
      identified check_5d7c07634606_37 e :=
  identified_iff check_5d7c07634606_37 e
example : tests check_5d7c07634606_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第五十六条（节选）　违反本条例规定，有关部门、镇（乡）人民政府、街道办事处及其工作人员，未依法履行法定职责，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分:
处分对象与直接责任核对
-/
def check_4308aac2db1e_56 : Rule :=
  ⟨"违反本条例规定，有关部门、镇（乡）人民政府、街道办事处及其工作人员，未依法履行法定职责，有下列情形之一的，由有权机关", none, "依法给予处分"⟩
theorem rule_4308aac2db1e_56 (e : Evidence) :
    (review check_4308aac2db1e_56 e = .supervisorBranch ∨ review check_4308aac2db1e_56 e = .otherBranch) ↔
      identified check_4308aac2db1e_56 e :=
  identified_iff check_4308aac2db1e_56 e
example : tests check_4308aac2db1e_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第五十七条（节选）　违反本条例的规定，有关主管部门、乡（镇）人民政府、街道办事处及其工作人员，未依法履行法定职责的，由其上级主管部门或者所在单位责令改正；造成后果的，由有权机关对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_1532cc55f251_57 : Rule :=
  ⟨"违反本条例的规定，有关主管部门、乡（镇）人民政府、街道办事处及其工作人员，未依法履行法定职责的，由其上级主管部门或者所在单位责令改正；造成后果的，由有权机关", none, "给予处分"⟩
theorem rule_1532cc55f251_57 (e : Evidence) :
    (review check_1532cc55f251_57 e = .supervisorBranch ∨ review check_1532cc55f251_57 e = .otherBranch) ↔
      identified check_1532cc55f251_57 e :=
  identified_iff check_1532cc55f251_57 e
example : tests check_1532cc55f251_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十六条（节选）　教育行政主管部门和其他有关行政部门及其工作人员违反本条例规定，在职业教育校企合作促进工作中玩忽职守、滥用职权、徇私舞弊的，由上级机关或者其他有权机关责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_e16403980e23_26 : Rule :=
  ⟨"教育行政主管部门和其他有关行政部门及其工作人员违反本条例规定，在职业教育校企合作促进工作中玩忽职守、滥用职权、徇私舞弊的，由上级机关或者其他有权机关责令改正，并", none, "依法给予处分"⟩
theorem rule_e16403980e23_26 (e : Evidence) :
    (review check_e16403980e23_26 e = .supervisorBranch ∨ review check_e16403980e23_26 e = .otherBranch) ↔
      identified check_e16403980e23_26 e :=
  identified_iff check_e16403980e23_26 e
example : tests check_e16403980e23_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
