import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第三十一条（节选）　市、镇人民政府（街道办事处）应当构建亲清新型政商关系，建立常态高效的市场主体意见征集机制和企业服务专员机制，畅通政商信息快捷交流渠道，采用多种方式及时听取和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题。
主语或事项与履行记录
-/
def check_1b25e04c884f_31 : Rule :=
  ⟨"市、镇人民政府（街道办事处）", .subject, "应当构建亲清新型政商关系，建立常态高效的市场主体意见征集机制和企业服务专员机制，畅通政商信息快捷交流渠道，采用多种方式及时听取和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题"⟩
theorem rule_1b25e04c884f_31 (e : Evidence) :
    review check_1b25e04c884f_31 e = .supports ↔ e.scope check_1b25e04c884f_31.lead = .yes ∧
      e.subject check_1b25e04c884f_31.lead = .yes ∧ frameMatches check_1b25e04c884f_31 e = .yes ∧ e.excepted = .no ∧
      found check_1b25e04c884f_31 e true = true ∧ found check_1b25e04c884f_31 e false = false :=
  support_iff check_1b25e04c884f_31 e
example : tests check_1b25e04c884f_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_77da23ff9927_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_77da23ff9927_7 (e : Evidence) :
    review check_77da23ff9927_7 e = .supports ↔ e.scope check_77da23ff9927_7.lead = .yes ∧
      e.subject check_77da23ff9927_7.lead = .yes ∧ frameMatches check_77da23ff9927_7 e = .yes ∧ e.excepted = .no ∧
      found check_77da23ff9927_7 e true = true ∧ found check_77da23ff9927_7 e false = false :=
  support_iff check_77da23ff9927_7 e
example : tests check_77da23ff9927_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十条（节选）　市相关部门履行的其他行政管理和行业监管职责，应当依法继续履行。
主语或事项与履行记录
-/
def check_ddb2befdfc25_10 : Rule :=
  ⟨"市相关部门履行的其他行政管理和行业监管职责，", .subject, "应当依法继续履行"⟩
theorem rule_ddb2befdfc25_10 (e : Evidence) :
    review check_ddb2befdfc25_10 e = .supports ↔ e.scope check_ddb2befdfc25_10.lead = .yes ∧
      e.subject check_ddb2befdfc25_10.lead = .yes ∧ frameMatches check_ddb2befdfc25_10 e = .yes ∧ e.excepted = .no ∧
      found check_ddb2befdfc25_10 e true = true ∧ found check_ddb2befdfc25_10 e false = false :=
  support_iff check_ddb2befdfc25_10 e
example : tests check_ddb2befdfc25_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十二条（节选）　江心岛（洲）所在地镇人民政府（街道办事处）应当因地制宜，采取切实可行的措施保护江心岛（洲），防止其被洪潮和海水倒灌侵蚀，减少新增水土流失。
主语或事项与履行记录
-/
def check_de37a1221e66_12 : Rule :=
  ⟨"江心岛（洲）所在地镇人民政府（街道办事处）", .subject, "应当因地制宜，采取切实可行的措施保护江心岛（洲），防止其被洪潮和海水倒灌侵蚀，减少新增水土流失"⟩
theorem rule_de37a1221e66_12 (e : Evidence) :
    review check_de37a1221e66_12 e = .supports ↔ e.scope check_de37a1221e66_12.lead = .yes ∧
      e.subject check_de37a1221e66_12.lead = .yes ∧ frameMatches check_de37a1221e66_12 e = .yes ∧ e.excepted = .no ∧
      found check_de37a1221e66_12 e true = true ∧ found check_de37a1221e66_12 e false = false :=
  support_iff check_de37a1221e66_12 e
example : tests check_de37a1221e66_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第十三条（节选）　筹备组应当拟订管理规约草案和业主大会议事规则草案，确定业主委员会委员候选人产生办法和名单，以及开展其他准备工作。
主语或事项与履行记录
-/
def check_0c0536d35958_13 : Rule :=
  ⟨"筹备组", .subject, "应当拟订管理规约草案和业主大会议事规则草案，确定业主委员会委员候选人产生办法和名单，以及开展其他准备工作"⟩
theorem rule_0c0536d35958_13 (e : Evidence) :
    review check_0c0536d35958_13 e = .supports ↔ e.scope check_0c0536d35958_13.lead = .yes ∧
      e.subject check_0c0536d35958_13.lead = .yes ∧ frameMatches check_0c0536d35958_13 e = .yes ∧ e.excepted = .no ∧
      found check_0c0536d35958_13 e true = true ∧ found check_0c0536d35958_13 e false = false :=
  support_iff check_0c0536d35958_13 e
example : tests check_0c0536d35958_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十二条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当搭建循环经济发展平台扶持再生资源回收处理企业，以再生资源加工利用为重点，鼓励发展环保产业，规范发展再生资源集散交易市场，提高规模化、专业化经营水平，推动再生资源回收利用向产业化方向发展。
主语或事项与履行记录
-/
def check_01c1ef5b7e52_12 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .subject, "应当搭建循环经济发展平台扶持再生资源回收处理企业，以再生资源加工利用为重点，鼓励发展环保产业，规范发展再生资源集散交易市场，提高规模化、专业化经营水平，推动再生资源回收利用向产业化方向发展"⟩
theorem rule_01c1ef5b7e52_12 (e : Evidence) :
    review check_01c1ef5b7e52_12 e = .supports ↔ e.scope check_01c1ef5b7e52_12.lead = .yes ∧
      e.subject check_01c1ef5b7e52_12.lead = .yes ∧ frameMatches check_01c1ef5b7e52_12 e = .yes ∧ e.excepted = .no ∧
      found check_01c1ef5b7e52_12 e true = true ∧ found check_01c1ef5b7e52_12 e false = false :=
  support_iff check_01c1ef5b7e52_12 e
example : tests check_01c1ef5b7e52_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十六条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当结合区域大气环境特征和二氧化硫、氮氧化物、可吸入颗粒物（PM10）、细颗粒物（PM2.5）、臭氧等污染现状，建立跨区域大气污染治理工作机制，采取区域联动执法等措施加强大气污染防治，控制或者逐步削减大气污染物的排放量，使区域大气环境质量达到国家规定的标准并逐步改善。
主语或事项与履行记录
-/
def check_01c1ef5b7e52_26 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .subject, "应当结合区域大气环境特征和二氧化硫、氮氧化物、可吸入颗粒物（PM10）、细颗粒物（PM2.5）、臭氧等污染现状，建立跨区域大气污染治理工作机制，采取区域联动执法等措施加强大气污染防治，控制或者逐步削减大气污染物的排放量，使区域大气环境质量达到国家规定的标准并逐步改善"⟩
theorem rule_01c1ef5b7e52_26 (e : Evidence) :
    review check_01c1ef5b7e52_26 e = .supports ↔ e.scope check_01c1ef5b7e52_26.lead = .yes ∧
      e.subject check_01c1ef5b7e52_26.lead = .yes ∧ frameMatches check_01c1ef5b7e52_26 e = .yes ∧ e.excepted = .no ∧
      found check_01c1ef5b7e52_26 e true = true ∧ found check_01c1ef5b7e52_26 e false = false :=
  support_iff check_01c1ef5b7e52_26 e
set_option maxRecDepth 4096 in
example : tests check_01c1ef5b7e52_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
