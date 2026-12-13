import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第六十条（节选）　违反本条例第二十六条第一款、第二款规定，有关部门在办理项目选址、环境影响评价手续之前未征求知识城管委会意见的，由上级行政机关或者监察机关责令改正；
责令改正事项核对
-/
def check_49c462488d24_60 : Rule :=
  ⟨"违反本条例第二十六条第一款、第二款规定，有关部门在办理项目选址、环境影响评价手续之前未征求知识城管委会意见的", "上级行政机关或者监察机关", "改正", .unspecified⟩
theorem rule_49c462488d24_60 (e : Evidence) :
    review check_49c462488d24_60 e = .matched ↔ confirmed check_49c462488d24_60 e :=
  matched_iff check_49c462488d24_60 e
example : tests check_49c462488d24_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十九条（节选）　违反本条例第十一条第二款规定的，由教育行政管理部门责令限期改正；
责令限期改正事项核对
-/
def check_f8e710213dd4_39 : Rule :=
  ⟨"违反本条例第十一条第二款规定的", "教育行政管理部门", "改正", .deadline⟩
theorem rule_f8e710213dd4_39 (e : Evidence) :
    review check_f8e710213dd4_39 e = .matched ↔ confirmed check_f8e710213dd4_39 e :=
  matched_iff check_f8e710213dd4_39 e
example : tests check_f8e710213dd4_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十八条（节选）　用人单位违反本办法第七条规定，阻挠上级工会帮助、指导职工组建工会，或者阻挠、限制职工依法参加和组织工会的，由人力资源和社会保障部门责令限期改正；
责令限期改正事项核对
-/
def check_74b8b6e1b7e0_28 : Rule :=
  ⟨"用人单位违反本办法第七条规定，阻挠上级工会帮助、指导职工组建工会，或者阻挠、限制职工依法参加和组织工会的", "人力资源和社会保障部门", "改正", .deadline⟩
theorem rule_74b8b6e1b7e0_28 (e : Evidence) :
    review check_74b8b6e1b7e0_28 e = .matched ↔ confirmed check_74b8b6e1b7e0_28 e :=
  matched_iff check_74b8b6e1b7e0_28 e
example : tests check_74b8b6e1b7e0_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第四十八条（节选）　巡游出租汽车经营者擅自转让经营权、变更主体名称的，由交通行政主管部门责令改正，
责令改正事项核对
-/
def check_78c65d315673_48 : Rule :=
  ⟨"巡游出租汽车经营者擅自转让经营权、变更主体名称的", "交通行政主管部门", "改正", .unspecified⟩
theorem rule_78c65d315673_48 (e : Evidence) :
    review check_78c65d315673_48 e = .matched ↔ confirmed check_78c65d315673_48 e :=
  matched_iff check_78c65d315673_48 e
example : tests check_78c65d315673_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十八条（节选）　违反本条例第二十条第二款规定，派赠烟草制品的，由市场监督管理部门责令停止派赠行为，
责令停止事项核对
-/
def check_6da637f67460_28 : Rule :=
  ⟨"违反本条例第二十条第二款规定，派赠烟草制品的", "市场监督管理部门", "停止派赠行为", .unspecified⟩
theorem rule_6da637f67460_28 (e : Evidence) :
    review check_6da637f67460_28 e = .matched ↔ confirmed check_6da637f67460_28 e :=
  matched_iff check_6da637f67460_28 e
example : tests check_6da637f67460_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十九条（节选）　镇人民政府、街道办事处、其他行政管理部门及其工作人员违反本条例规定，不依法履行职责的，由上级主管机关或者监察机关责令改正，
责令改正事项核对
-/
def check_0297df22a88d_99 : Rule :=
  ⟨"镇人民政府、街道办事处、其他行政管理部门及其工作人员违反本条例规定，不依法履行职责的", "上级主管机关或者监察机关", "改正", .unspecified⟩
theorem rule_0297df22a88d_99 (e : Evidence) :
    review check_0297df22a88d_99 e = .matched ↔ confirmed check_0297df22a88d_99 e :=
  matched_iff check_0297df22a88d_99 e
example : tests check_0297df22a88d_99 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第二十七条（节选）　有关部门及其工作人员违反本条例，未依法履行职责的，由本级人民政府或者上级人民政府有关部门、监察机关责令改正，
责令改正事项核对
-/
def check_3a5b581ffc8d_27 : Rule :=
  ⟨"有关部门及其工作人员违反本条例，未依法履行职责的", "本级人民政府或者上级人民政府有关部门、监察机关", "改正", .unspecified⟩
theorem rule_3a5b581ffc8d_27 (e : Evidence) :
    review check_3a5b581ffc8d_27 e = .matched ↔ confirmed check_3a5b581ffc8d_27 e :=
  matched_iff check_3a5b581ffc8d_27 e
example : tests check_3a5b581ffc8d_27 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十六条（节选）　市科学技术协会和市社会科学界联合会违反本条例第二十四条、第二十五条规定，在市科普基地、市社会科学普及基地认定工作中滥用职权、玩忽职守、徇私舞弊的，由主管机关或者监察机关责令改正；
责令改正事项核对
-/
def check_4b067e99f7ea_36 : Rule :=
  ⟨"市科学技术协会和市社会科学界联合会违反本条例第二十四条、第二十五条规定，在市科普基地、市社会科学普及基地认定工作中滥用职权、玩忽职守、徇私舞弊的", "主管机关或者监察机关", "改正", .unspecified⟩
theorem rule_4b067e99f7ea_36 (e : Evidence) :
    review check_4b067e99f7ea_36 e = .matched ↔ confirmed check_4b067e99f7ea_36 e :=
  matched_iff check_4b067e99f7ea_36 e
example : tests check_4b067e99f7ea_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十二条（节选）　国家机关和有关单位的工作人员违反本条例第三十三条规定，不如实、及时提供有关文件、资料、财物账目或者不对相关问题作出解释和说明的，由其上级主管部门、监察机关或者所在单位责令限期改正；
责令限期改正事项核对
-/
def check_d5f65e098446_42 : Rule :=
  ⟨"国家机关和有关单位的工作人员违反本条例第三十三条规定，不如实、及时提供有关文件、资料、财物账目或者不对相关问题作出解释和说明的", "其上级主管部门、监察机关或者所在单位", "改正", .deadline⟩
theorem rule_d5f65e098446_42 (e : Evidence) :
    review check_d5f65e098446_42 e = .matched ↔ confirmed check_d5f65e098446_42 e :=
  matched_iff check_d5f65e098446_42 e
example : tests check_d5f65e098446_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
