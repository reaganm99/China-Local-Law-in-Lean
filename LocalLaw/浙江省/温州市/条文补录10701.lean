import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门应当对邀请非公有制经济组织及人士参加会议、前往非公有制经济组织开展调研等活动合理统筹，规范行政执法检查和数据报送，减轻非公有制经济组织、非公有制经济人士精力负担。
主语或事项与履行记录
-/
def check_9fe79acee7f5_28 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门", .subject, "应当对邀请非公有制经济组织及人士参加会议、前往非公有制经济组织开展调研等活动合理统筹，规范行政执法检查和数据报送，减轻非公有制经济组织、非公有制经济人士精力负担"⟩
theorem rule_9fe79acee7f5_28 (e : Evidence) :
    review check_9fe79acee7f5_28 e = .supports ↔ e.scope check_9fe79acee7f5_28.lead = .yes ∧
      e.subject check_9fe79acee7f5_28.lead = .yes ∧ frameMatches check_9fe79acee7f5_28 e = .yes ∧ e.excepted = .no ∧
      found check_9fe79acee7f5_28 e true = true ∧ found check_9fe79acee7f5_28 e false = false :=
  support_iff check_9fe79acee7f5_28 e
example : tests check_9fe79acee7f5_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十条（节选）　市、县（市、区）人民政府及其体育行政部门应当丰富全民健身活动形式，持续构建适合各年龄段、不同群体的全民健身赛事活动体系，推进棋类、游泳、羽毛球等优势体育项目，组织、推广具有本市特色的全民系列赛等品牌赛事，鼓励和引导公民参与全民健身活动。
主语或事项与履行记录
-/
def check_3a8e44e9d056_20 : Rule :=
  ⟨"市、县（市、区）人民政府及其体育行政部门", .subject, "应当丰富全民健身活动形式，持续构建适合各年龄段、不同群体的全民健身赛事活动体系，推进棋类、游泳、羽毛球等优势体育项目，组织、推广具有本市特色的全民系列赛等品牌赛事，鼓励和引导公民参与全民健身活动"⟩
theorem rule_3a8e44e9d056_20 (e : Evidence) :
    review check_3a8e44e9d056_20 e = .supports ↔ e.scope check_3a8e44e9d056_20.lead = .yes ∧
      e.subject check_3a8e44e9d056_20.lead = .yes ∧ frameMatches check_3a8e44e9d056_20 e = .yes ∧ e.excepted = .no ∧
      found check_3a8e44e9d056_20 e true = true ∧ found check_3a8e44e9d056_20 e false = false :=
  support_iff check_3a8e44e9d056_20 e
example : tests check_3a8e44e9d056_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第六条（节选）　制定地方性法规应当充分发扬民主，坚持立法公开，保障人民通过多种渠道参与立法活动。
主语或事项与履行记录
-/
def check_e2036c93dbaf_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当充分发扬民主，坚持立法公开，保障人民通过多种渠道参与立法活动"⟩
theorem rule_e2036c93dbaf_6 (e : Evidence) :
    review check_e2036c93dbaf_6 e = .supports ↔ e.scope check_e2036c93dbaf_6.lead = .yes ∧
      e.subject check_e2036c93dbaf_6.lead = .yes ∧ frameMatches check_e2036c93dbaf_6 e = .yes ∧ e.excepted = .no ∧
      found check_e2036c93dbaf_6 e true = true ∧ found check_e2036c93dbaf_6 e false = false :=
  support_iff check_e2036c93dbaf_6 e
example : tests check_e2036c93dbaf_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第六条（节选）　编制教育设施布局专项规划，应当依据国土空间总体规划、教育事业发展专项规划等，综合考虑本行政区域人口结构和分布及其变化、现有教育资源配置、自然和文化资源利用、城镇化发展趋势等因素，科学统筹安排教育设施的空间布局、用地规模、建设标准等内容。
主语或事项与履行记录
-/
def check_3a601538e98a_6 : Rule :=
  ⟨"编制教育设施布局专项规划，", .subject, "应当依据国土空间总体规划、教育事业发展专项规划等，综合考虑本行政区域人口结构和分布及其变化、现有教育资源配置、自然和文化资源利用、城镇化发展趋势等因素，科学统筹安排教育设施的空间布局、用地规模、建设标准等内容"⟩
theorem rule_3a601538e98a_6 (e : Evidence) :
    review check_3a601538e98a_6 e = .supports ↔ e.scope check_3a601538e98a_6.lead = .yes ∧
      e.subject check_3a601538e98a_6.lead = .yes ∧ frameMatches check_3a601538e98a_6 e = .yes ∧ e.excepted = .no ∧
      found check_3a601538e98a_6 e true = true ∧ found check_3a601538e98a_6 e false = false :=
  support_iff check_3a601538e98a_6 e
example : tests check_3a601538e98a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十八条（节选）　对泰顺廊桥的利用应当合理、适度，依法保障其原有使用功能，实行旅游者、利用者容量控制，确保泰顺廊桥和公民人身财产安全。
主语或事项与履行记录
-/
def check_b8aa228f2dde_18 : Rule :=
  ⟨"对泰顺廊桥的利用", .subject, "应当合理、适度，依法保障其原有使用功能，实行旅游者、利用者容量控制，确保泰顺廊桥和公民人身财产安全"⟩
theorem rule_b8aa228f2dde_18 (e : Evidence) :
    review check_b8aa228f2dde_18 e = .supports ↔ e.scope check_b8aa228f2dde_18.lead = .yes ∧
      e.subject check_b8aa228f2dde_18.lead = .yes ∧ frameMatches check_b8aa228f2dde_18 e = .yes ∧ e.excepted = .no ∧
      found check_b8aa228f2dde_18 e true = true ∧ found check_b8aa228f2dde_18 e false = false :=
  support_iff check_b8aa228f2dde_18 e
example : tests check_b8aa228f2dde_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
