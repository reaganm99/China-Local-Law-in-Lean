import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十三条（节选）　违反本条例第十条第三款规定，生产者、销售者和服务业经营者将不符合产品质量要求的产品作为赠品、奖品的，由质量技术监督部门或者工商行政管理部门按照各自职责责令改正，
责令改正事项核对
-/
def check_0dd2d8b7571c_43 : Rule :=
  ⟨"违反本条例第十条第三款规定，生产者、销售者和服务业经营者将不符合产品质量要求的产品作为赠品、奖品的", "质量技术监督部门或者工商行政管理部门按照各自职责", "改正", .unspecified⟩
theorem rule_0dd2d8b7571c_43 (e : Evidence) :
    review check_0dd2d8b7571c_43 e = .matched ↔ confirmed check_0dd2d8b7571c_43 e :=
  matched_iff check_0dd2d8b7571c_43 e
example : tests check_0dd2d8b7571c_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十八条（节选）　房地产交易管理机构及其工作人员在房地产交易管理工作中，不遵守法定期限及程序的，由住房城乡建设主管部门责令改正，
责令改正事项核对
-/
def check_5ac1555f3637_68 : Rule :=
  ⟨"房地产交易管理机构及其工作人员在房地产交易管理工作中，不遵守法定期限及程序的", "住房城乡建设主管部门", "改正", .unspecified⟩
theorem rule_5ac1555f3637_68 (e : Evidence) :
    review check_5ac1555f3637_68 e = .matched ↔ confirmed check_5ac1555f3637_68 e :=
  matched_iff check_5ac1555f3637_68 e
example : tests check_5ac1555f3637_68 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六十条（节选）　违反本条例第五十条规定，学校以及其他教育机构未开展安全教育的，由教育、人力社保等部门按照各自职责责令其改正；
责令改正事项核对
-/
def check_a76a38920ba6_60 : Rule :=
  ⟨"违反本条例第五十条规定，学校以及其他教育机构未开展安全教育的", "教育、人力社保等部门按照各自职责", "其改正", .unspecified⟩
theorem rule_a76a38920ba6_60 (e : Evidence) :
    review check_a76a38920ba6_60 e = .matched ↔ confirmed check_a76a38920ba6_60 e :=
  matched_iff check_a76a38920ba6_60 e
example : tests check_a76a38920ba6_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十九条（节选）　被审计单位违反本条例第三十九条规定，拒不整改或者整改时弄虚作假的，由审计机关责令改正；
责令改正事项核对
-/
def check_81c1be8200d1_49 : Rule :=
  ⟨"被审计单位违反本条例第三十九条规定，拒不整改或者整改时弄虚作假的", "审计机关", "改正", .unspecified⟩
theorem rule_81c1be8200d1_49 (e : Evidence) :
    review check_81c1be8200d1_49 e = .matched ↔ confirmed check_81c1be8200d1_49 e :=
  matched_iff check_81c1be8200d1_49 e
example : tests check_81c1be8200d1_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十二条（节选）　国家机关、国家工作人员在文明行为促进工作中不履行、不正确履行职责的，由其上级主管机关、所在单位责令改正，
责令改正事项核对
-/
def check_5d1e7e210deb_52 : Rule :=
  ⟨"国家机关、国家工作人员在文明行为促进工作中不履行、不正确履行职责的", "其上级主管机关、所在单位", "改正", .unspecified⟩
theorem rule_5d1e7e210deb_52 (e : Evidence) :
    review check_5d1e7e210deb_52 e = .matched ↔ confirmed check_5d1e7e210deb_52 e :=
  matched_iff check_5d1e7e210deb_52 e
example : tests check_5d1e7e210deb_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十九条（节选）　违反本条例第十二条、第十三条、第十四条规定的地方标准制定程序，市、区县（自治县）有关行政主管部门擅自批准、编号、发布地方标准的，由市标准化行政主管部门责令限期改正；
责令限期改正事项核对
-/
def check_3439c55e06f6_39 : Rule :=
  ⟨"违反本条例第十二条、第十三条、第十四条规定的地方标准制定程序，市、区县（自治县）有关行政主管部门擅自批准、编号、发布地方标准的", "市标准化行政主管部门", "改正", .deadline⟩
theorem rule_3439c55e06f6_39 (e : Evidence) :
    review check_3439c55e06f6_39 e = .matched ↔ confirmed check_3439c55e06f6_39 e :=
  matched_iff check_3439c55e06f6_39 e
example : tests check_3439c55e06f6_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四十一条（节选）　团体标准、企业标准不符合本条例第二十一条第二款规定的，由市、区县（自治县）标准化行政主管部门责令限期改正；
责令限期改正事项核对
-/
def check_3439c55e06f6_41 : Rule :=
  ⟨"团体标准、企业标准不符合本条例第二十一条第二款规定的", "市、区县（自治县）标准化行政主管部门", "改正", .deadline⟩
theorem rule_3439c55e06f6_41 (e : Evidence) :
    review check_3439c55e06f6_41 e = .matched ↔ confirmed check_3439c55e06f6_41 e :=
  matched_iff check_3439c55e06f6_41 e
example : tests check_3439c55e06f6_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第七十四条（节选）　违反本条例第四十九条规定，学校以及其他教育机构未开展相关消防安全宣传教育工作的，由教育、人力社保等部门按照各自职责责令其改正；
责令改正事项核对
-/
def check_e044c29a15fc_74 : Rule :=
  ⟨"违反本条例第四十九条规定，学校以及其他教育机构未开展相关消防安全宣传教育工作的", "教育、人力社保等部门按照各自职责", "其改正", .unspecified⟩
theorem rule_e044c29a15fc_74 (e : Evidence) :
    review check_e044c29a15fc_74 e = .matched ↔ confirmed check_e044c29a15fc_74 e :=
  matched_iff check_e044c29a15fc_74 e
example : tests check_e044c29a15fc_74 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零三条（节选）　业主委员会成员未履行本条例规定相关职责的，由物业所在地街道办事处、乡（镇）人民政府责令限期履行；
责令限期改正事项核对
-/
def check_53b44a05d5c7_103 : Rule :=
  ⟨"业主委员会成员未履行本条例规定相关职责的", "物业所在地街道办事处、乡（镇）人民政府", "履行", .deadline⟩
theorem rule_53b44a05d5c7_103 (e : Evidence) :
    review check_53b44a05d5c7_103 e = .matched ↔ confirmed check_53b44a05d5c7_103 e :=
  matched_iff check_53b44a05d5c7_103 e
example : tests check_53b44a05d5c7_103 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五十六条（节选）　国家机关、国家工作人员在生活垃圾管理工作中不履行、不正确履行职责的，由其上级主管机关、所在单位责令改正，
责令改正事项核对
-/
def check_087a2ec4ec71_56 : Rule :=
  ⟨"国家机关、国家工作人员在生活垃圾管理工作中不履行、不正确履行职责的", "其上级主管机关、所在单位", "改正", .unspecified⟩
theorem rule_087a2ec4ec71_56 (e : Evidence) :
    review check_087a2ec4ec71_56 e = .matched ↔ confirmed check_087a2ec4ec71_56 e :=
  matched_iff check_087a2ec4ec71_56 e
example : tests check_087a2ec4ec71_56 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十八条（节选）　各级人民政府及其有关部门不履行或者不正确履行法定职责的，由其上级行政机关责令改正。
责令改正事项核对
-/
def check_7204e72cd1df_28 : Rule :=
  ⟨"各级人民政府及其有关部门不履行或者不正确履行法定职责的", "其上级行政机关", "改正", .unspecified⟩
theorem rule_7204e72cd1df_28 (e : Evidence) :
    review check_7204e72cd1df_28 e = .matched ↔ confirmed check_7204e72cd1df_28 e :=
  matched_iff check_7204e72cd1df_28 e
example : tests check_7204e72cd1df_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五十二条（节选）　违反本条例第三十条第二款规定，在铁路桥梁下实施非法搭建建筑物、构筑物等危害铁路安全的行为的，由规划自然资源、住房城乡建设、水行政、城市管理等部门按照管理权限责令改正，
责令改正事项核对
-/
def check_a86ce9b2de09_52 : Rule :=
  ⟨"违反本条例第三十条第二款规定，在铁路桥梁下实施非法搭建建筑物、构筑物等危害铁路安全的行为的", "规划自然资源、住房城乡建设、水行政、城市管理等部门按照管理权限", "改正", .unspecified⟩
theorem rule_a86ce9b2de09_52 (e : Evidence) :
    review check_a86ce9b2de09_52 e = .matched ↔ confirmed check_a86ce9b2de09_52 e :=
  matched_iff check_a86ce9b2de09_52 e
example : tests check_a86ce9b2de09_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
