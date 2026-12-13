import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十八条（节选）　管理专利工作的部门认定展会参展者侵犯专利权的，展会参展者应当立即停止侵权行为。
前件与履行记录
-/
def check_6ee21cddb671_18 : Rule :=
  ⟨"管理专利工作的部门认定展会参展者侵犯专利权的，展会参展者", .condition, "应当立即停止侵权行为"⟩
theorem rule_6ee21cddb671_18 (e : Evidence) :
    review check_6ee21cddb671_18 e = .supports ↔ e.scope check_6ee21cddb671_18.lead = .yes ∧
      e.subject check_6ee21cddb671_18.lead = .yes ∧ frameMatches check_6ee21cddb671_18 e = .yes ∧ e.excepted = .no ∧
      found check_6ee21cddb671_18 e true = true ∧ found check_6ee21cddb671_18 e false = false :=
  support_iff check_6ee21cddb671_18 e
example : tests check_6ee21cddb671_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第二条（节选）　市人大常委会讨论、决定重大事项，应当坚持中国共产党的领导，坚持人民主体地位，坚持全面依法治市，坚持从本行政区域实际出发，围绕加快汕头经济特区发展、建设省域副中心城市、打造现代化沿海经济带重要发展极，依照法定权限和程序行使职权。
主语或事项与履行记录
-/
def check_a3f05af6d4be_2 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", .subject, "应当坚持中国共产党的领导，坚持人民主体地位，坚持全面依法治市，坚持从本行政区域实际出发，围绕加快汕头经济特区发展、建设省域副中心城市、打造现代化沿海经济带重要发展极，依照法定权限和程序行使职权"⟩
theorem rule_a3f05af6d4be_2 (e : Evidence) :
    review check_a3f05af6d4be_2 e = .supports ↔ e.scope check_a3f05af6d4be_2.lead = .yes ∧
      e.subject check_a3f05af6d4be_2.lead = .yes ∧ frameMatches check_a3f05af6d4be_2 e = .yes ∧ e.excepted = .no ∧
      found check_a3f05af6d4be_2 e true = true ∧ found check_a3f05af6d4be_2 e false = false :=
  support_iff check_a3f05af6d4be_2 e
example : tests check_a3f05af6d4be_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第二十一条（节选）　本市实行环境卫生责任区制度，市容环境卫生行政主管部门以及镇人民政府（街道办事处）应当按照规定职责，做好城市公共区域环境卫生工作。
主语或事项与履行记录
-/
def check_e05c9160648f_21 : Rule :=
  ⟨"本市实行环境卫生责任区制度，市容环境卫生行政主管部门以及镇人民政府（街道办事处）", .subject, "应当按照规定职责，做好城市公共区域环境卫生工作"⟩
theorem rule_e05c9160648f_21 (e : Evidence) :
    review check_e05c9160648f_21 e = .supports ↔ e.scope check_e05c9160648f_21.lead = .yes ∧
      e.subject check_e05c9160648f_21.lead = .yes ∧ frameMatches check_e05c9160648f_21 e = .yes ∧ e.excepted = .no ∧
      found check_e05c9160648f_21 e true = true ∧ found check_e05c9160648f_21 e false = false :=
  support_iff check_e05c9160648f_21 e
example : tests check_e05c9160648f_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十七条（节选）　基础教育学校通过兴办校办产业、开展勤工俭学和社会服务等形式获取的收入（包括校办产业减免的税、费部分），应当主要用于改善办学条件，补充学校公用经费的不足。
主语或事项与履行记录
-/
def check_807c81afc841_17 : Rule :=
  ⟨"基础教育学校通过兴办校办产业、开展勤工俭学和社会服务等形式获取的收入（包括校办产业减免的税、费部分），", .subject, "应当主要用于改善办学条件，补充学校公用经费的不足"⟩
theorem rule_807c81afc841_17 (e : Evidence) :
    review check_807c81afc841_17 e = .supports ↔ e.scope check_807c81afc841_17.lead = .yes ∧
      e.subject check_807c81afc841_17.lead = .yes ∧ frameMatches check_807c81afc841_17 e = .yes ∧ e.excepted = .no ∧
      found check_807c81afc841_17 e true = true ∧ found check_807c81afc841_17 e false = false :=
  support_iff check_807c81afc841_17 e
example : tests check_807c81afc841_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十八条（节选）　市、区（县）级河长制工作机构应当组成考核工作组，对河长制责任单位以及下一级总河长、河长推行河长制目标任务完成情况和河长履职情况进行考核。
主语或事项与履行记录
-/
def check_41ed45dc8920_28 : Rule :=
  ⟨"市、区（县）级河长制工作机构", .subject, "应当组成考核工作组，对河长制责任单位以及下一级总河长、河长推行河长制目标任务完成情况和河长履职情况进行考核"⟩
theorem rule_41ed45dc8920_28 (e : Evidence) :
    review check_41ed45dc8920_28 e = .supports ↔ e.scope check_41ed45dc8920_28.lead = .yes ∧
      e.subject check_41ed45dc8920_28.lead = .yes ∧ frameMatches check_41ed45dc8920_28 e = .yes ∧ e.excepted = .no ∧
      found check_41ed45dc8920_28 e true = true ∧ found check_41ed45dc8920_28 e false = false :=
  support_iff check_41ed45dc8920_28 e
example : tests check_41ed45dc8920_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十九条（节选）　市、区（县）人民政府及其有关部门应当营造开放包容、良性竞争的市场氛围，支持各地餐饮经营者在本行政区域内投资发展，满足社会公众多元化餐饮需求。
主语或事项与履行记录
-/
def check_ec445cf7a004_19 : Rule :=
  ⟨"市、区（县）人民政府及其有关部门", .subject, "应当营造开放包容、良性竞争的市场氛围，支持各地餐饮经营者在本行政区域内投资发展，满足社会公众多元化餐饮需求"⟩
theorem rule_ec445cf7a004_19 (e : Evidence) :
    review check_ec445cf7a004_19 e = .supports ↔ e.scope check_ec445cf7a004_19.lead = .yes ∧
      e.subject check_ec445cf7a004_19.lead = .yes ∧ frameMatches check_ec445cf7a004_19 e = .yes ∧ e.excepted = .no ∧
      found check_ec445cf7a004_19 e true = true ∧ found check_ec445cf7a004_19 e false = false :=
  support_iff check_ec445cf7a004_19 e
example : tests check_ec445cf7a004_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十一条（节选）　法规应当规定明确的施行日期。
主语或事项与履行记录
-/
def check_93fd6904b1ab_61 : Rule :=
  ⟨"法规", .subject, "应当规定明确的施行日期"⟩
theorem rule_93fd6904b1ab_61 (e : Evidence) :
    review check_93fd6904b1ab_61 e = .supports ↔ e.scope check_93fd6904b1ab_61.lead = .yes ∧
      e.subject check_93fd6904b1ab_61.lead = .yes ∧ frameMatches check_93fd6904b1ab_61 e = .yes ∧ e.excepted = .no ∧
      found check_93fd6904b1ab_61 e true = true ∧ found check_93fd6904b1ab_61 e false = false :=
  support_iff check_93fd6904b1ab_61 e
example : tests check_93fd6904b1ab_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
