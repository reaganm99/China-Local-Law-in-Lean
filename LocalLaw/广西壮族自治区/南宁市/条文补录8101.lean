import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十六条（节选）　公园门票、交通客运、游乐项目价格实行明码标价，经营者应当在售票地点公示价格及优惠政策。
在字限定与同案行为核对
-/
def check_53f630ee850d_26 : Rule :=
  ⟨"公园门票、交通客运、游乐项目价格实行明码标价，经营者", false, .setting, "售票地点", "公示", "价格及优惠政策"⟩
theorem rule_53f630ee850d_26 (e : Evidence) :
    review check_53f630ee850d_26 e = .matched ↔ confirmed check_53f630ee850d_26 e :=
  matched_iff check_53f630ee850d_26 e
example : tests check_53f630ee850d_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究答复，
对字限定与同案行为核对
-/
def check_1cf7b48db569_60 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究答复"⟩
theorem rule_1cf7b48db569_60 (e : Evidence) :
    review check_1cf7b48db569_60 e = .matched ↔ confirmed check_1cf7b48db569_60 e :=
  matched_iff check_1cf7b48db569_60 e
example : tests check_1cf7b48db569_60 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十条（节选）　城市轨道交通线路初期运营期满一年，城市轨道交通运营单位应当向市交通运输行政主管部门报送初期运营报告，
向字限定与同案行为核对
-/
def check_809b243de5be_20 : Rule :=
  ⟨"城市轨道交通线路初期运营期满一年，城市轨道交通运营单位", false, .toward, "市交通运输行政主管部门", "报送", "初期运营报告"⟩
theorem rule_809b243de5be_20 (e : Evidence) :
    review check_809b243de5be_20 e = .matched ↔ confirmed check_809b243de5be_20 e :=
  matched_iff check_809b243de5be_20 e
example : tests check_809b243de5be_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十六条（节选）　新建、改建、扩建的市政设施竣工后三个月内，建设单位应当向市政主管部门申报验收移交使用，
向字限定与同案行为核对
-/
def check_8307063fe04e_46 : Rule :=
  ⟨"新建、改建、扩建的市政设施竣工后三个月内，建设单位", false, .toward, "市政主管部门", "申报", "验收移交使用"⟩
theorem rule_8307063fe04e_46 (e : Evidence) :
    review check_8307063fe04e_46 e = .matched ↔ confirmed check_8307063fe04e_46 e :=
  matched_iff check_8307063fe04e_46 e
example : tests check_8307063fe04e_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处应当与农民集体所有的水库的管理人签订安全管理责任状；
与字限定与同案行为核对
-/
def check_1577178cee66_10 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", false, .withParty, "农民集体所有的水库的管理人", "签订", "安全管理责任状"⟩
theorem rule_1577178cee66_10 (e : Evidence) :
    review check_1577178cee66_10 e = .matched ↔ confirmed check_1577178cee66_10 e :=
  matched_iff check_1577178cee66_10 e
example : tests check_1577178cee66_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第十三条（节选）　管道燃气经营企业为居民用户开通燃气前，应当对燃气表后燃气设施进行检测，
对字限定与同案行为核对
-/
def check_03e98c852a3e_13 : Rule :=
  ⟨"管道燃气经营企业为居民用户开通燃气前，", false, .regarding, "燃气表后燃气设施", "进行", "检测"⟩
theorem rule_03e98c852a3e_13 (e : Evidence) :
    review check_03e98c852a3e_13 e = .matched ↔ confirmed check_03e98c852a3e_13 e :=
  matched_iff check_03e98c852a3e_13 e
example : tests check_03e98c852a3e_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第二十条（节选）　燃气经营企业向用户使用的燃气钢瓶充装燃气时，应当对气瓶钢印标记和盛装气体性质的一致性进行确认，
对字限定与同案行为核对
-/
def check_03e98c852a3e_20 : Rule :=
  ⟨"燃气经营企业向用户使用的燃气钢瓶充装燃气时，", false, .regarding, "气瓶钢印标记和盛装气体性质的一致性", "进行", "确认"⟩
theorem rule_03e98c852a3e_20 (e : Evidence) :
    review check_03e98c852a3e_20 e = .matched ↔ confirmed check_03e98c852a3e_20 e :=
  matched_iff check_03e98c852a3e_20 e
example : tests check_03e98c852a3e_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第十一条（节选）　公民献血的，血站应当为献血者现场提供营养品，
为字限定与同案行为核对
-/
def check_5e714a29ce6d_11 : Rule :=
  ⟨"公民献血的，血站", false, .forParty, "献血者现场", "提供", "营养品"⟩
theorem rule_5e714a29ce6d_11 (e : Evidence) :
    review check_5e714a29ce6d_11 e = .matched ↔ confirmed check_5e714a29ce6d_11 e :=
  matched_iff check_5e714a29ce6d_11 e
example : tests check_5e714a29ce6d_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
