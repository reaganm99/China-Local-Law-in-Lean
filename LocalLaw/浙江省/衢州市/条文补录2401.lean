import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十四条（节选）　活动时间、地点和主题应当提前向社会公告。
公示公开要求
-/
def check_599152f2ac93_14 : Rule := ⟨"活动时间、地点和主题", some "提前", "向社会", none, .publish, "公告", ""⟩
theorem rule_599152f2ac93_14 (e : Evidence) :
    review check_599152f2ac93_14 e = .missing ↔ gap check_599152f2ac93_14 e :=
  gap_iff check_599152f2ac93_14 e
example : tests check_599152f2ac93_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d830d133f043_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d830d133f043_35 (e : Evidence) :
    review check_d830d133f043_35 e = .missing ↔ gap check_d830d133f043_35 e :=
  gap_iff check_d830d133f043_35 e
example : tests check_d830d133f043_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十条（节选）　南孔文化资源名录应当载明南孔文化资源的名称、年代、类型、所在地、历史价值、保护责任人以及保护要求等内容；
登记备案要求
-/
def check_a7216d840af1_10 : Rule := ⟨"南孔文化资源名录", none, "", none, .register, "载明", "南孔文化资源的名称、年代、类型、所在地、历史价值、保护责任人以及保护要求等内容"⟩
theorem rule_a7216d840af1_10 (e : Evidence) :
    review check_a7216d840af1_10 e = .missing ↔ gap check_a7216d840af1_10 e :=
  gap_iff check_a7216d840af1_10 e
example : tests check_a7216d840af1_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四条（节选）　市人民政府应当将国际花园城市促进工作情况向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_6479b605db2b_4 : Rule := ⟨"市人民政府", none, "将国际花园城市促进工作情况向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_6479b605db2b_4 (e : Evidence) :
    review check_6479b605db2b_4 e = .missing ↔ gap check_6479b605db2b_4 e :=
  gap_iff check_6479b605db2b_4 e
example : tests check_6479b605db2b_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第十二条（节选）　首次业主大会会议召开后，业主大会筹备组应当将筹备经费的使用情况向全体业主公布。
公示公开要求
-/
def check_40bd46e35bce_12 : Rule := ⟨"首次业主大会会议召开后，业主大会筹备组", none, "将筹备经费的使用情况", some "向全体业主", .publish, "公布", ""⟩
theorem rule_40bd46e35bce_12 (e : Evidence) :
    review check_40bd46e35bce_12 e = .missing ↔ gap check_40bd46e35bce_12 e :=
  gap_iff check_40bd46e35bce_12 e
example : tests check_40bd46e35bce_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第十五条（节选）　业主委员会委员候选人名单附个人情况介绍，应当在物业管理区域内显著位置公示，
公示公开要求
-/
def check_40bd46e35bce_15 : Rule := ⟨"业主委员会委员候选人名单附个人情况介绍，", none, "在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_40bd46e35bce_15 (e : Evidence) :
    review check_40bd46e35bce_15 e = .missing ↔ gap check_40bd46e35bce_15 e :=
  gap_iff check_40bd46e35bce_15 e
example : tests check_40bd46e35bce_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十七条（节选）　物业服务人应当将承接查验的结果在物业管理区域内显著位置公示，
公示公开要求
-/
def check_40bd46e35bce_27 : Rule := ⟨"物业服务人", none, "将承接查验的结果在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_40bd46e35bce_27 (e : Evidence) :
    review check_40bd46e35bce_27 e = .missing ↔ gap check_40bd46e35bce_27 e :=
  gap_iff check_40bd46e35bce_27 e
example : tests check_40bd46e35bce_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
