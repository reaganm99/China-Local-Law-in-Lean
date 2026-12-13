import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第八条（节选）　未按本条例规定制定、修改、报批中原科技城总体规划或者未履行本条例规定的其他职责的，由有权机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_118ab34e5335_8 : Rule :=
  ⟨"未按本条例规定制定、修改、报批中原科技城总体规划或者未履行本条例规定的其他职责的，由有权机关依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_118ab34e5335_8 (e : Evidence) :
    (review check_118ab34e5335_8 e = .supervisorBranch ∨ review check_118ab34e5335_8 e = .otherBranch) ↔
      identified check_118ab34e5335_8 e :=
  identified_iff check_118ab34e5335_8 e
example : tests check_118ab34e5335_8 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十八条（节选）　各级人民政府和有关部门对下列行为，依法及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_5c94361fb9ef_48 : Rule :=
  ⟨"各级人民政府和有关部门对下列行为，依法及时予以纠正，并", none, "依法给予处分"⟩
theorem rule_5c94361fb9ef_48 (e : Evidence) :
    (review check_5c94361fb9ef_48 e = .supervisorBranch ∨ review check_5c94361fb9ef_48 e = .otherBranch) ↔
      identified check_5c94361fb9ef_48 e :=
  identified_iff check_5c94361fb9ef_48 e
example : tests check_5c94361fb9ef_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第四十七条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_60274f72c4ac_47 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_60274f72c4ac_47 (e : Evidence) :
    (review check_60274f72c4ac_47 e = .supervisorBranch ∨ review check_60274f72c4ac_47 e = .otherBranch) ↔
      identified check_60274f72c4ac_47 e :=
  identified_iff check_60274f72c4ac_47 e
example : tests check_60274f72c4ac_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第三十五条（节选）　违反本条例规定，财政部门、税务机关及其工作人员不履行或者不依法履行职责的，有关部门和单位无正当理由不提供涉税信息或者不履行税收协助义务的，由其主管机关责令改正；造成不良后果或者影响的，由主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_79443357d75e_35 : Rule :=
  ⟨"违反本条例规定，财政部门、税务机关及其工作人员不履行或者不依法履行职责的，有关部门和单位无正当理由不提供涉税信息或者不履行税收协助义务的，由其主管机关责令改正；造成不良后果或者影响的，由主管机关或者监察机关", none, "依法给予处分"⟩
theorem rule_79443357d75e_35 (e : Evidence) :
    (review check_79443357d75e_35 e = .supervisorBranch ∨ review check_79443357d75e_35 e = .otherBranch) ↔
      identified check_79443357d75e_35 e :=
  identified_iff check_79443357d75e_35 e
example : tests check_79443357d75e_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十六条（节选）　县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常履行职责，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1674a4dea68b_66 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常履行职责，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_1674a4dea68b_66 (e : Evidence) :
    (review check_1674a4dea68b_66 e = .supervisorBranch ∨ review check_1674a4dea68b_66 e = .otherBranch) ↔
      identified check_1674a4dea68b_66 e :=
  identified_iff check_1674a4dea68b_66 e
example : tests check_1674a4dea68b_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十五条（节选）　在扶贫对象精准识别工作中不作为、乱作为，未按照规定程序将符合条件的农村居民纳入扶贫对象或者故意将不符合条件的农村居民纳入扶贫对象的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_67d22869f36d_65 : Rule :=
  ⟨"在扶贫对象精准识别工作中不作为、乱作为，未按照规定程序将符合条件的农村居民纳入扶贫对象或者故意将不符合条件的农村居民纳入扶贫对象的，", none, "依法给予处分"⟩
theorem rule_67d22869f36d_65 (e : Evidence) :
    (review check_67d22869f36d_65 e = .supervisorBranch ∨ review check_67d22869f36d_65 e = .otherBranch) ↔
      identified check_67d22869f36d_65 e :=
  identified_iff check_67d22869f36d_65 e
example : tests check_67d22869f36d_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四十三条（节选）　法律援助机构未按照补贴标准向法律援助人员支付补贴的，由县级以上人民政府司法行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_72ee10df47e5_43 : Rule :=
  ⟨"法律援助机构未按照补贴标准向法律援助人员支付补贴的，由县级以上人民政府司法行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_72ee10df47e5_43 (e : Evidence) :
    (review check_72ee10df47e5_43 e = .supervisorBranch ∨ review check_72ee10df47e5_43 e = .otherBranch) ↔
      identified check_72ee10df47e5_43 e :=
  identified_iff check_72ee10df47e5_43 e
example : tests check_72ee10df47e5_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第六十三条（节选）　违反本条例规定，有关单位未按照有关法律、法规和国家有关标准进行地震监测台网建设，或者擅自中止或者终止地震监测台网运行的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_8ce0bf711ffe_63 : Rule :=
  ⟨"违反本条例规定，有关单位未按照有关法律、法规和国家有关标准进行地震监测台网建设，或者擅自中止或者终止地震监测台网运行的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_8ce0bf711ffe_63 (e : Evidence) :
    (review check_8ce0bf711ffe_63 e = .supervisorBranch ∨ review check_8ce0bf711ffe_63 e = .otherBranch) ↔
      identified check_8ce0bf711ffe_63 e :=
  identified_iff check_8ce0bf711ffe_63 e
example : tests check_8ce0bf711ffe_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
