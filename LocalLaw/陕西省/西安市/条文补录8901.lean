import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十八条（节选）　违反本条例第二十七条、第二十八条规定，在重点保护区、控制保护区内从事违法建设活动的，由城市轨道交通管理机构责令停止作业，
责令停止事项核对
-/
def check_8b2372de0ece_58 : Rule :=
  ⟨"违反本条例第二十七条、第二十八条规定，在重点保护区、控制保护区内从事违法建设活动的", "城市轨道交通管理机构", "停止作业", .unspecified⟩
theorem rule_8b2372de0ece_58 (e : Evidence) :
    review check_8b2372de0ece_58 e = .matched ↔ confirmed check_8b2372de0ece_58 e :=
  matched_iff check_8b2372de0ece_58 e
example : tests check_8b2372de0ece_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十一条（节选）　违反本条例第三十二条规定，施工单位进行的作业活动跨越或者穿越城市轨道交通设施，未书面征求城市轨道交通管理机构意见的，由城市轨道交通管理机构责令停止作业，
责令停止事项核对
-/
def check_8b2372de0ece_61 : Rule :=
  ⟨"违反本条例第三十二条规定，施工单位进行的作业活动跨越或者穿越城市轨道交通设施，未书面征求城市轨道交通管理机构意见的", "城市轨道交通管理机构", "停止作业", .unspecified⟩
theorem rule_8b2372de0ece_61 (e : Evidence) :
    review check_8b2372de0ece_61 e = .matched ↔ confirmed check_8b2372de0ece_61 e :=
  matched_iff check_8b2372de0ece_61 e
example : tests check_8b2372de0ece_61 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第六十条（节选）　违反本条例第十六条规定，擅自开工建设的，由生态环境主管部门责令停止建设，
责令停止事项核对
-/
def check_13c7196527c7_60 : Rule :=
  ⟨"违反本条例第十六条规定，擅自开工建设的", "生态环境主管部门", "停止建设", .unspecified⟩
theorem rule_13c7196527c7_60 (e : Evidence) :
    review check_13c7196527c7_60 e = .matched ↔ confirmed check_13c7196527c7_60 e :=
  matched_iff check_13c7196527c7_60 e
example : tests check_13c7196527c7_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百零三条（节选）　违反本条例第二十八条规定，业主委员会及其组成人员实施相关禁止行为的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；
责令限期改正事项核对
-/
def check_299bd6a0a564_103 : Rule :=
  ⟨"违反本条例第二十八条规定，业主委员会及其组成人员实施相关禁止行为的", "区县物业管理行政主管部门或者开发区管理委员会", "改正", .deadline⟩
theorem rule_299bd6a0a564_103 (e : Evidence) :
    review check_299bd6a0a564_103 e = .matched ↔ confirmed check_299bd6a0a564_103 e :=
  matched_iff check_299bd6a0a564_103 e
example : tests check_299bd6a0a564_103 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百零七条（节选）　违反本条例第六十九条第一款规定，专业经营单位拒不承担维修、养护责任的，由区县物业管理行政主管部门或者开发区管理委员会责令限期改正；
责令限期改正事项核对
-/
def check_299bd6a0a564_107 : Rule :=
  ⟨"违反本条例第六十九条第一款规定，专业经营单位拒不承担维修、养护责任的", "区县物业管理行政主管部门或者开发区管理委员会", "改正", .deadline⟩
theorem rule_299bd6a0a564_107 (e : Evidence) :
    review check_299bd6a0a564_107 e = .matched ↔ confirmed check_299bd6a0a564_107 e :=
  matched_iff check_299bd6a0a564_107 e
example : tests check_299bd6a0a564_107 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第二十一条（节选）　有关法律、法规没有规定的，由市场监管、新闻出版、广播电视等部门责令改正。
责令改正事项核对
-/
def check_9bda1af5ee4e_21 : Rule :=
  ⟨"有关法律、法规没有规定的", "市场监管、新闻出版、广播电视等部门", "改正", .unspecified⟩
theorem rule_9bda1af5ee4e_21 (e : Evidence) :
    review check_9bda1af5ee4e_21 e = .matched ↔ confirmed check_9bda1af5ee4e_21 e :=
  matched_iff check_9bda1af5ee4e_21 e
example : tests check_9bda1af5ee4e_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第二十九条（节选）　违反本条例规定，有关部门和单位未履行税收协助义务的，由同级人民政府责令限期履行；
责令限期改正事项核对
-/
def check_a364d2d0eba5_29 : Rule :=
  ⟨"违反本条例规定，有关部门和单位未履行税收协助义务的", "同级人民政府", "履行", .deadline⟩
theorem rule_a364d2d0eba5_29 (e : Evidence) :
    review check_a364d2d0eba5_29 e = .matched ↔ confirmed check_a364d2d0eba5_29 e :=
  matched_iff check_a364d2d0eba5_29 e
example : tests check_a364d2d0eba5_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十一条（节选）　企业违反国家有关财务会计制度，在法定的会计账册以外另立账册，提供虚假的财务报告的，由财政或者税务行政管理部门责令改正，
责令改正事项核对
-/
def check_76c98eb6d021_41 : Rule :=
  ⟨"企业违反国家有关财务会计制度，在法定的会计账册以外另立账册，提供虚假的财务报告的", "财政或者税务行政管理部门", "改正", .unspecified⟩
theorem rule_76c98eb6d021_41 (e : Evidence) :
    review check_76c98eb6d021_41 e = .matched ↔ confirmed check_76c98eb6d021_41 e :=
  matched_iff check_76c98eb6d021_41 e
example : tests check_76c98eb6d021_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
