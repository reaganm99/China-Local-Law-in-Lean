import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六十五条（节选）　县级以上人民政府违反本条例，未履行对义务教育经费保障职责的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_98ff8c4e68c3_65 : Rule :=
  ⟨"县级以上人民政府违反本条例，未履行对义务教育经费保障职责的，由上级人民政府责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_98ff8c4e68c3_65 (e : Evidence) :
    (review check_98ff8c4e68c3_65 e = .supervisorBranch ∨ review check_98ff8c4e68c3_65 e = .otherBranch) ↔
      identified check_98ff8c4e68c3_65 e :=
  identified_iff check_98ff8c4e68c3_65 e
example : tests check_98ff8c4e68c3_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十三条（节选）　违反本条例规定，公共人力资源服务机构向劳动者收取费用的，由其主管机关责令限期改正，将违法收取的费用退还劳动者，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f5bceec54f28_43 : Rule :=
  ⟨"违反本条例规定，公共人力资源服务机构向劳动者收取费用的，由其主管机关责令限期改正，将违法收取的费用退还劳动者，并", none, "依法给予处分"⟩
theorem rule_f5bceec54f28_43 (e : Evidence) :
    (review check_f5bceec54f28_43 e = .supervisorBranch ∨ review check_f5bceec54f28_43 e = .otherBranch) ↔
      identified check_f5bceec54f28_43 e :=
  identified_iff check_f5bceec54f28_43 e
example : tests check_f5bceec54f28_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十六条（节选）　违反本条例第六十条规定，未履行报告义务的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_4a21d4f72ac0_66 : Rule :=
  ⟨"违反本条例第六十条规定，未履行报告义务的，依法", none, "给予处分"⟩
theorem rule_4a21d4f72ac0_66 (e : Evidence) :
    (review check_4a21d4f72ac0_66 e = .supervisorBranch ∨ review check_4a21d4f72ac0_66 e = .otherBranch) ↔
      identified check_4a21d4f72ac0_66 e :=
  identified_iff check_4a21d4f72ac0_66 e
example : tests check_4a21d4f72ac0_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第五十一条（节选）　违反本条例规定，公共文化体育设施管理单位未按照规定向学生开放的，由其主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a63d5fe1ef8c_51 : Rule :=
  ⟨"违反本条例规定，公共文化体育设施管理单位未按照规定向学生开放的，由其主管部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_a63d5fe1ef8c_51 (e : Evidence) :
    (review check_a63d5fe1ef8c_51 e = .supervisorBranch ∨ review check_a63d5fe1ef8c_51 e = .otherBranch) ↔
      identified check_a63d5fe1ef8c_51 e :=
  identified_iff check_a63d5fe1ef8c_51 e
example : tests check_a63d5fe1ef8c_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三十五条（节选）　各级人民政府以及农业农村、林业、不动产登记等主管部门及其工作人员和其他有关人员，在农村土地承包经营管理工作中有下列行为之一，给承包经营当事人造成损失的，依法承担损害赔偿责任，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_8d42223c7d3d_35 : Rule :=
  ⟨"各级人民政府以及农业农村、林业、不动产登记等主管部门及其工作人员和其他有关人员，在农村土地承包经营管理工作中有下列行为之一，给承包经营当事人造成损失的，依法承担损害赔偿责任，", none, "依法给予处分"⟩
theorem rule_8d42223c7d3d_35 (e : Evidence) :
    (review check_8d42223c7d3d_35 e = .supervisorBranch ∨ review check_8d42223c7d3d_35 e = .otherBranch) ↔
      identified check_8d42223c7d3d_35 e :=
  identified_iff check_8d42223c7d3d_35 e
example : tests check_8d42223c7d3d_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十一条（节选）　违反本办法规定，耕地开垦义务人在规定期限内拒不开垦耕地，也不缴纳耕地开垦费的，由县级以上人民政府土地行政主管部门责令其限期开垦耕地或者补缴耕地开垦费；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_feb9c044a4c4_51 : Rule :=
  ⟨"违反本办法规定，耕地开垦义务人在规定期限内拒不开垦耕地，也不缴纳耕地开垦费的，由县级以上人民政府土地行政主管部门责令其限期开垦耕地或者补缴耕地开垦费；逾期不改正的，", none, "依法给予行政处分"⟩
theorem rule_feb9c044a4c4_51 (e : Evidence) :
    (review check_feb9c044a4c4_51 e = .supervisorBranch ∨ review check_feb9c044a4c4_51 e = .otherBranch) ↔
      identified check_feb9c044a4c4_51 e :=
  identified_iff check_feb9c044a4c4_51 e
example : tests check_feb9c044a4c4_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第三十四条（节选）　机关、团体、企业事业单位和其他社会组织未依照本条例规定开展法治宣传教育的，由全民普法依法治理工作领导机构予以通报批评，责令改正；其中，负有法治宣传教育职责的机关不依法履行职责、情节严重的，由有关主管机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4a81bc7ce7e2_34 : Rule :=
  ⟨"机关、团体、企业事业单位和其他社会组织未依照本条例规定开展法治宣传教育的，由全民普法依法治理工作领导机构予以通报批评，责令改正；其中，负有法治宣传教育职责的机关不依法履行职责、情节严重的，由有关主管机关", none, "依法给予处分"⟩
theorem rule_4a81bc7ce7e2_34 (e : Evidence) :
    (review check_4a81bc7ce7e2_34 e = .supervisorBranch ∨ review check_4a81bc7ce7e2_34 e = .otherBranch) ↔
      identified check_4a81bc7ce7e2_34 e :=
  identified_iff check_4a81bc7ce7e2_34 e
example : tests check_4a81bc7ce7e2_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十七条（节选）　违反本条例规定，有关部门和单位无正当理由不提供涉税信息或者不履行税收协助义务的，由其上级主管机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9dc624140249_37 : Rule :=
  ⟨"违反本条例规定，有关部门和单位无正当理由不提供涉税信息或者不履行税收协助义务的，由其上级主管机关责令改正；", none, "依法给予处分"⟩
theorem rule_9dc624140249_37 (e : Evidence) :
    (review check_9dc624140249_37 e = .supervisorBranch ∨ review check_9dc624140249_37 e = .otherBranch) ↔
      identified check_9dc624140249_37 e :=
  identified_iff check_9dc624140249_37 e
example : tests check_9dc624140249_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第六十九条（节选）　地震灾区的县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_b9015641e74c_69 : Rule :=
  ⟨"地震灾区的县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_b9015641e74c_69 (e : Evidence) :
    (review check_b9015641e74c_69 e = .supervisorBranch ∨ review check_b9015641e74c_69 e = .otherBranch) ↔
      identified check_b9015641e74c_69 e :=
  identified_iff check_b9015641e74c_69 e
example : tests check_b9015641e74c_69 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
