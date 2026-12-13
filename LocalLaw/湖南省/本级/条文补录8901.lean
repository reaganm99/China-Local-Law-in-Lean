import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第四十二条（节选）　行政部门和法律、法规授权的组织违反本条例规定，强制使用或者指定配套销售商品和服务、擅自制定价格或者进行价格干预的，由人民政府或者有关主管部门责令改正，
责令改正事项核对
-/
def check_44b241a4025d_42 : Rule :=
  ⟨"行政部门和法律、法规授权的组织违反本条例规定，强制使用或者指定配套销售商品和服务、擅自制定价格或者进行价格干预的", "人民政府或者有关主管部门", "改正", .unspecified⟩
theorem rule_44b241a4025d_42 (e : Evidence) :
    review check_44b241a4025d_42 e = .matched ↔ confirmed check_44b241a4025d_42 e :=
  matched_iff check_44b241a4025d_42 e
example : tests check_44b241a4025d_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第十四条（节选）　学校挤占体育课程、以非体育类活动替代体育课程或者未按照国家和省有关规定开齐开足体育课程的，由县级以上人民政府教育行政部门责令限期改正；
责令限期改正事项核对
-/
def check_62cbda9d1911_14 : Rule :=
  ⟨"学校挤占体育课程、以非体育类活动替代体育课程或者未按照国家和省有关规定开齐开足体育课程的", "县级以上人民政府教育行政部门", "改正", .deadline⟩
theorem rule_62cbda9d1911_14 (e : Evidence) :
    review check_62cbda9d1911_14 e = .matched ↔ confirmed check_62cbda9d1911_14 e :=
  matched_iff check_62cbda9d1911_14 e
example : tests check_62cbda9d1911_14 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十六条（节选）　违反本条例第二十二条规定，全民健身场地配备和使用的全民健身设施不符合国家安全、环保、卫生标准的，或者违反本条例第二十五条第二款规定，经营性的体育健身服务场所聘用的从事体育健身指导的体育专业技术人员未取得国家职业资格证书的，由县级以上人民政府体育主管部门或者其他有关部门责令限期改正；
责令限期改正事项核对
-/
def check_b53a8b4113ec_36 : Rule :=
  ⟨"违反本条例第二十二条规定，全民健身场地配备和使用的全民健身设施不符合国家安全、环保、卫生标准的，或者违反本条例第二十五条第二款规定，经营性的体育健身服务场所聘用的从事体育健身指导的体育专业技术人员未取得国家职业资格证书的", "县级以上人民政府体育主管部门或者其他有关部门", "改正", .deadline⟩
theorem rule_b53a8b4113ec_36 (e : Evidence) :
    review check_b53a8b4113ec_36 e = .matched ↔ confirmed check_b53a8b4113ec_36 e :=
  matched_iff check_b53a8b4113ec_36 e
example : tests check_b53a8b4113ec_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十七条（节选）　国家机关及其工作人员在妇女权益保障工作中，未依法履行职责的，由其所在单位或者上级主管部门责令改正；
责令改正事项核对
-/
def check_e1ec24e0b964_27 : Rule :=
  ⟨"国家机关及其工作人员在妇女权益保障工作中，未依法履行职责的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_e1ec24e0b964_27 (e : Evidence) :
    review check_e1ec24e0b964_27 e = .matched ↔ confirmed check_e1ec24e0b964_27 e :=
  matched_iff check_e1ec24e0b964_27 e
example : tests check_e1ec24e0b964_27 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十九条（节选）　负有家庭教育工作职责的政府部门、机构不履行家庭教育指导工作职责的，由其上级机关或者主管单位责令限期改正；
责令限期改正事项核对
-/
def check_1a7c0d9fe3ff_29 : Rule :=
  ⟨"负有家庭教育工作职责的政府部门、机构不履行家庭教育指导工作职责的", "其上级机关或者主管单位", "改正", .deadline⟩
theorem rule_1a7c0d9fe3ff_29 (e : Evidence) :
    review check_1a7c0d9fe3ff_29 e = .matched ↔ confirmed check_1a7c0d9fe3ff_29 e :=
  matched_iff check_1a7c0d9fe3ff_29 e
example : tests check_1a7c0d9fe3ff_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第十五条（节选）　未按照建设工程规划许可证的规定进行建设的，由城市、县人民政府城乡规划主管部门责令停止建设，
责令停止事项核对
-/
def check_908427f30307_15 : Rule :=
  ⟨"未按照建设工程规划许可证的规定进行建设的", "城市、县人民政府城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_908427f30307_15 (e : Evidence) :
    review check_908427f30307_15 e = .matched ↔ confirmed check_908427f30307_15 e :=
  matched_iff check_908427f30307_15 e
example : tests check_908427f30307_15 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十四条（节选）　违反本条例第三十四条第二款规定，监督机构及其监督人员未经考核或者考核不合格实施监督的，由省人民政府建设行政主管部门或者交通、水利等行政主管部门责令改正；
责令改正事项核对
-/
def check_c7d028f60503_44 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，监督机构及其监督人员未经考核或者考核不合格实施监督的", "省人民政府建设行政主管部门或者交通、水利等行政主管部门", "改正", .unspecified⟩
theorem rule_c7d028f60503_44 (e : Evidence) :
    review check_c7d028f60503_44 e = .matched ↔ confirmed check_c7d028f60503_44 e :=
  matched_iff check_c7d028f60503_44 e
example : tests check_c7d028f60503_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第三十三条（节选）　违反本条例第二十条规定，侵占、破坏防护林的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为；
责令停止事项核对
-/
def check_ef5783cf724e_33 : Rule :=
  ⟨"违反本条例第二十条规定，侵占、破坏防护林的", "省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_ef5783cf724e_33 (e : Evidence) :
    review check_ef5783cf724e_33 e = .matched ↔ confirmed check_ef5783cf724e_33 e :=
  matched_iff check_ef5783cf724e_33 e
example : tests check_ef5783cf724e_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第四十六条（节选）　违反本条例第二十九条规定破坏正常的供用电秩序或者第三十八条规定不按时恢复供电的，由电力行政主管部门责令改正，
责令改正事项核对
-/
def check_bde946273f03_46 : Rule :=
  ⟨"违反本条例第二十九条规定破坏正常的供用电秩序或者第三十八条规定不按时恢复供电的", "电力行政主管部门", "改正", .unspecified⟩
theorem rule_bde946273f03_46 (e : Evidence) :
    review check_bde946273f03_46 e = .matched ↔ confirmed check_bde946273f03_46 e :=
  matched_iff check_bde946273f03_46 e
example : tests check_bde946273f03_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
