import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十六条（节选）　违反本条例第七条规定的，由企业所在地乡、镇或者区农村合作经济管理部门责令改正；
责令改正事项核对
-/
def check_60370634f57d_56 : Rule :=
  ⟨"违反本条例第七条规定的", "企业所在地乡、镇或者区农村合作经济管理部门", "改正", .unspecified⟩
theorem rule_60370634f57d_56 (e : Evidence) :
    review check_60370634f57d_56 e = .matched ↔ confirmed check_60370634f57d_56 e :=
  matched_iff check_60370634f57d_56 e
example : tests check_60370634f57d_56 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十八条（节选）　违反本条例第十六条规定，将集体财产低价折股、低价出售的，由企业所在地乡、镇或者区农村合作经济管理部门责令改正。
责令改正事项核对
-/
def check_60370634f57d_58 : Rule :=
  ⟨"违反本条例第十六条规定，将集体财产低价折股、低价出售的", "企业所在地乡、镇或者区农村合作经济管理部门", "改正", .unspecified⟩
theorem rule_60370634f57d_58 (e : Evidence) :
    review check_60370634f57d_58 e = .matched ↔ confirmed check_60370634f57d_58 e :=
  matched_iff check_60370634f57d_58 e
example : tests check_60370634f57d_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十五条（节选）　违反本办法第十八条第一款、第二十一条第四款规定，对无法定理由拒绝招用妇女、对妇女提高招用标准，违法变更、解除或者终止与女职工签订的劳动合同或者聘用合同，侵害妇女劳动权益的，由其所在单位或者上级机关责令改正，
责令改正事项核对
-/
def check_608c67bfe4b5_45 : Rule :=
  ⟨"违反本办法第十八条第一款、第二十一条第四款规定，对无法定理由拒绝招用妇女、对妇女提高招用标准，违法变更、解除或者终止与女职工签订的劳动合同或者聘用合同，侵害妇女劳动权益的", "其所在单位或者上级机关", "改正", .unspecified⟩
theorem rule_608c67bfe4b5_45 (e : Evidence) :
    review check_608c67bfe4b5_45 e = .matched ↔ confirmed check_608c67bfe4b5_45 e :=
  matched_iff check_608c67bfe4b5_45 e
example : tests check_608c67bfe4b5_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十七条（节选）　有违反本办法其他行为的，由市或者区档案行政管理部门责令限期改正，
责令限期改正事项核对
-/
def check_0a6927abf77a_37 : Rule :=
  ⟨"有违反本办法其他行为的", "市或者区档案行政管理部门", "改正", .deadline⟩
theorem rule_0a6927abf77a_37 (e : Evidence) :
    review check_0a6927abf77a_37 e = .matched ↔ confirmed check_0a6927abf77a_37 e :=
  matched_iff check_0a6927abf77a_37 e
example : tests check_0a6927abf77a_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第八十三条（节选）　违反本条例第三十三条第二款规定，建设单位或者施工单位发生变更未重新领取施工许可证施工的，由住房城乡建设或者专业工程行政主管部门责令改正，
责令改正事项核对
-/
def check_635dcb8af2d1_83 : Rule :=
  ⟨"违反本条例第三十三条第二款规定，建设单位或者施工单位发生变更未重新领取施工许可证施工的", "住房城乡建设或者专业工程行政主管部门", "改正", .unspecified⟩
theorem rule_635dcb8af2d1_83 (e : Evidence) :
    review check_635dcb8af2d1_83 e = .matched ↔ confirmed check_635dcb8af2d1_83 e :=
  matched_iff check_635dcb8af2d1_83 e
example : tests check_635dcb8af2d1_83 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第八十四条（节选）　违反本条例第三十四条第一款规定，施工单位允许其他单位或者个人通过挂靠方式，以本单位的名义承揽工程的，由住房城乡建设或者专业工程行政主管部门责令改正，
责令改正事项核对
-/
def check_635dcb8af2d1_84 : Rule :=
  ⟨"违反本条例第三十四条第一款规定，施工单位允许其他单位或者个人通过挂靠方式，以本单位的名义承揽工程的", "住房城乡建设或者专业工程行政主管部门", "改正", .unspecified⟩
theorem rule_635dcb8af2d1_84 (e : Evidence) :
    review check_635dcb8af2d1_84 e = .matched ↔ confirmed check_635dcb8af2d1_84 e :=
  matched_iff check_635dcb8af2d1_84 e
example : tests check_635dcb8af2d1_84 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第九十五条（节选）　违反本条例第五十三条规定，建设单位未按照规定设置永久性标识的，由住房城乡建设或者专业工程行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_635dcb8af2d1_95 : Rule :=
  ⟨"违反本条例第五十三条规定，建设单位未按照规定设置永久性标识的", "住房城乡建设或者专业工程行政主管部门", "改正", .deadline⟩
theorem rule_635dcb8af2d1_95 (e : Evidence) :
    review check_635dcb8af2d1_95 e = .matched ↔ confirmed check_635dcb8af2d1_95 e :=
  matched_iff check_635dcb8af2d1_95 e
example : tests check_635dcb8af2d1_95 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第九十八条（节选）　违反本条例第五十八条第三款规定，合同双方订立背离备案合同实质性内容协议的，由住房城乡建设、规划或者专业工程行政主管部门责令改正，
责令改正事项核对
-/
def check_635dcb8af2d1_98 : Rule :=
  ⟨"违反本条例第五十八条第三款规定，合同双方订立背离备案合同实质性内容协议的", "住房城乡建设、规划或者专业工程行政主管部门", "改正", .unspecified⟩
theorem rule_635dcb8af2d1_98 (e : Evidence) :
    review check_635dcb8af2d1_98 e = .matched ↔ confirmed check_635dcb8af2d1_98 e :=
  matched_iff check_635dcb8af2d1_98 e
example : tests check_635dcb8af2d1_98 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第六十二条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正，
责令改正事项核对
-/
def check_f169fc7964b5_62 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", "其上级主管部门、监察机关或者所在单位", "改正", .unspecified⟩
theorem rule_f169fc7964b5_62 (e : Evidence) :
    review check_f169fc7964b5_62 e = .matched ↔ confirmed check_f169fc7964b5_62 e :=
  matched_iff check_f169fc7964b5_62 e
example : tests check_f169fc7964b5_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第五条（节选）　未经许可擅自从事或者组织从事网络预约出租汽车客运经营的，由交通行政执法部门责令停止经营，
责令停止事项核对
-/
def check_55e51e2ce587_5 : Rule :=
  ⟨"未经许可擅自从事或者组织从事网络预约出租汽车客运经营的", "交通行政执法部门", "停止经营", .unspecified⟩
theorem rule_55e51e2ce587_5 (e : Evidence) :
    review check_55e51e2ce587_5 e = .matched ↔ confirmed check_55e51e2ce587_5 e :=
  matched_iff check_55e51e2ce587_5 e
example : tests check_55e51e2ce587_5 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第九十六条（节选）　违反本条例第七十四条规定，物业服务人挪用、侵占公共收益的，由区住房和城乡建设或者房屋主管部门责令退还，
责令改正事项核对
-/
def check_f6387d871123_96 : Rule :=
  ⟨"违反本条例第七十四条规定，物业服务人挪用、侵占公共收益的", "区住房和城乡建设或者房屋主管部门", "退还", .unspecified⟩
theorem rule_f6387d871123_96 (e : Evidence) :
    review check_f6387d871123_96 e = .matched ↔ confirmed check_f6387d871123_96 e :=
  matched_iff check_f6387d871123_96 e
example : tests check_f6387d871123_96 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五十三条（节选）　精神卫生工作的相关行政部门及其工作人员有玩忽职守、徇私舞弊、滥用职权等违法行为的，由有关部门责令改正，
责令改正事项核对
-/
def check_20a816d10e6c_53 : Rule :=
  ⟨"精神卫生工作的相关行政部门及其工作人员有玩忽职守、徇私舞弊、滥用职权等违法行为的", "有关部门", "改正", .unspecified⟩
theorem rule_20a816d10e6c_53 (e : Evidence) :
    review check_20a816d10e6c_53 e = .matched ↔ confirmed check_20a816d10e6c_53 e :=
  matched_iff check_20a816d10e6c_53 e
example : tests check_20a816d10e6c_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
