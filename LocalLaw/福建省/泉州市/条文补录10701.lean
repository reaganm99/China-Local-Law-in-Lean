import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十七条（节选）　骑楼建筑的修缮、加固、翻建应当委托具有相应资质的设计单位、施工单位负责建筑设计和工程施工。
主语或事项与履行记录
-/
def check_b690f3e35f83_17 : Rule :=
  ⟨"骑楼建筑的修缮、加固、翻建", .subject, "应当委托具有相应资质的设计单位、施工单位负责建筑设计和工程施工"⟩
theorem rule_b690f3e35f83_17 (e : Evidence) :
    review check_b690f3e35f83_17 e = .supports ↔ e.scope check_b690f3e35f83_17.lead = .yes ∧
      e.subject check_b690f3e35f83_17.lead = .yes ∧ frameMatches check_b690f3e35f83_17 e = .yes ∧ e.excepted = .no ∧
      found check_b690f3e35f83_17 e true = true ∧ found check_b690f3e35f83_17 e false = false :=
  support_iff check_b690f3e35f83_17 e
example : tests check_b690f3e35f83_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十三条（节选）　市、县（市、区）住房和城乡建设主管部门应当对纳入保护名录的历史文化街区、历史建筑建立保护档案。
主语或事项与履行记录
-/
def check_5233eeaf1b03_13 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门", .subject, "应当对纳入保护名录的历史文化街区、历史建筑建立保护档案"⟩
theorem rule_5233eeaf1b03_13 (e : Evidence) :
    review check_5233eeaf1b03_13 e = .supports ↔ e.scope check_5233eeaf1b03_13.lead = .yes ∧
      e.subject check_5233eeaf1b03_13.lead = .yes ∧ frameMatches check_5233eeaf1b03_13 e = .yes ∧ e.excepted = .no ∧
      found check_5233eeaf1b03_13 e true = true ∧ found check_5233eeaf1b03_13 e false = false :=
  support_iff check_5233eeaf1b03_13 e
example : tests check_5233eeaf1b03_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十条（节选）　在建设控制地带内的新建建（构）筑物，应当符合保护规划确定的建设控制要求。
主语或事项与履行记录
-/
def check_5233eeaf1b03_20 : Rule :=
  ⟨"在建设控制地带内的新建建（构）筑物，", .subject, "应当符合保护规划确定的建设控制要求"⟩
theorem rule_5233eeaf1b03_20 (e : Evidence) :
    review check_5233eeaf1b03_20 e = .supports ↔ e.scope check_5233eeaf1b03_20.lead = .yes ∧
      e.subject check_5233eeaf1b03_20.lead = .yes ∧ frameMatches check_5233eeaf1b03_20 e = .yes ∧ e.excepted = .no ∧
      found check_5233eeaf1b03_20 e true = true ∧ found check_5233eeaf1b03_20 e false = false :=
  support_iff check_5233eeaf1b03_20 e
example : tests check_5233eeaf1b03_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十九条（节选）　户外广告以及招牌、电子显示屏、拱门、霓虹灯、灯箱、实物造型等户外设施，应当内容健康、语言规范、外形美观，防止噪音和光污染，符合城市容貌标准、技术规范和安全要求。
主语或事项与履行记录
-/
def check_b6387b71898a_19 : Rule :=
  ⟨"户外广告以及招牌、电子显示屏、拱门、霓虹灯、灯箱、实物造型等户外设施，", .subject, "应当内容健康、语言规范、外形美观，防止噪音和光污染，符合城市容貌标准、技术规范和安全要求"⟩
theorem rule_b6387b71898a_19 (e : Evidence) :
    review check_b6387b71898a_19 e = .supports ↔ e.scope check_b6387b71898a_19.lead = .yes ∧
      e.subject check_b6387b71898a_19.lead = .yes ∧ frameMatches check_b6387b71898a_19 e = .yes ∧ e.excepted = .no ∧
      found check_b6387b71898a_19 e true = true ∧ found check_b6387b71898a_19 e false = false :=
  support_iff check_b6387b71898a_19 e
example : tests check_b6387b71898a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
