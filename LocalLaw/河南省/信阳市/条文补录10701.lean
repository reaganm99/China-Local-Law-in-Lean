import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第九条（节选）　传统村落的保护和利用，应当调动村民参与的积极性，保障村民的合法权益。
主语或事项与履行记录
-/
def check_ef7065c37e97_9 : Rule :=
  ⟨"传统村落的保护和利用，", .subject, "应当调动村民参与的积极性，保障村民的合法权益"⟩
theorem rule_ef7065c37e97_9 (e : Evidence) :
    review check_ef7065c37e97_9 e = .supports ↔ e.scope check_ef7065c37e97_9.lead = .yes ∧
      e.subject check_ef7065c37e97_9.lead = .yes ∧ frameMatches check_ef7065c37e97_9 e = .yes ∧ e.excepted = .no ∧
      found check_ef7065c37e97_9 e true = true ∧ found check_ef7065c37e97_9 e false = false :=
  support_iff check_ef7065c37e97_9 e
example : tests check_ef7065c37e97_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第二十一条（节选）　对传统村落保护范围内的建筑物、构筑物等保护对象，应当区分不同情况，采取相应措施，实行分类保护。
主语或事项与履行记录
-/
def check_ef7065c37e97_21 : Rule :=
  ⟨"对传统村落保护范围内的建筑物、构筑物等保护对象，", .subject, "应当区分不同情况，采取相应措施，实行分类保护"⟩
theorem rule_ef7065c37e97_21 (e : Evidence) :
    review check_ef7065c37e97_21 e = .supports ↔ e.scope check_ef7065c37e97_21.lead = .yes ∧
      e.subject check_ef7065c37e97_21.lead = .yes ∧ frameMatches check_ef7065c37e97_21 e = .yes ∧ e.excepted = .no ∧
      found check_ef7065c37e97_21 e true = true ∧ found check_ef7065c37e97_21 e false = false :=
  support_iff check_ef7065c37e97_21 e
example : tests check_ef7065c37e97_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十六条（节选）　城镇亮化应当以功能性为主、兼具艺术性，体现绿色照明，保持整体协调美观。
主语或事项与履行记录
-/
def check_37343e54f7f2_16 : Rule :=
  ⟨"城镇亮化", .subject, "应当以功能性为主、兼具艺术性，体现绿色照明，保持整体协调美观"⟩
theorem rule_37343e54f7f2_16 (e : Evidence) :
    review check_37343e54f7f2_16 e = .supports ↔ e.scope check_37343e54f7f2_16.lead = .yes ∧
      e.subject check_37343e54f7f2_16.lead = .yes ∧ frameMatches check_37343e54f7f2_16 e = .yes ∧ e.excepted = .no ∧
      found check_37343e54f7f2_16 e true = true ∧ found check_37343e54f7f2_16 e false = false :=
  support_iff check_37343e54f7f2_16 e
example : tests check_37343e54f7f2_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四条（节选）　城乡社区治理工作应当系统设计、整体推进，建立健全权责明晰、指挥一体、条块协同、资源下沉、数字赋能的城乡社区治理体系，优化县（区）治理结构，规范街道（乡镇）机构设置，选优配强城乡社区工作者队伍，畅通线上线下协同联动指挥系统。
主语或事项与履行记录
-/
def check_dc728825f41d_4 : Rule :=
  ⟨"城乡社区治理工作", .subject, "应当系统设计、整体推进，建立健全权责明晰、指挥一体、条块协同、资源下沉、数字赋能的城乡社区治理体系，优化县（区）治理结构，规范街道（乡镇）机构设置，选优配强城乡社区工作者队伍，畅通线上线下协同联动指挥系统"⟩
theorem rule_dc728825f41d_4 (e : Evidence) :
    review check_dc728825f41d_4 e = .supports ↔ e.scope check_dc728825f41d_4.lead = .yes ∧
      e.subject check_dc728825f41d_4.lead = .yes ∧ frameMatches check_dc728825f41d_4 e = .yes ∧ e.excepted = .no ∧
      found check_dc728825f41d_4 e true = true ∧ found check_dc728825f41d_4 e false = false :=
  support_iff check_dc728825f41d_4 e
example : tests check_dc728825f41d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十二条（节选）　市、县、区人民政府以及街道办事处、乡镇人民政府和居（村）民委员会，应当以社会主义核心价值观为引领，开展群众性精神文明创建和新时代文明实践活动，弘扬大别山精神，宣传选树道德模范、身边好人等先进典型，培育崇德向善的邻里文化，倡导家庭家教家风建设，提高城乡社区德治水平。
主语或事项与履行记录
-/
def check_dc728825f41d_32 : Rule :=
  ⟨"市、县、区人民政府以及街道办事处、乡镇人民政府和居（村）民委员会，", .subject, "应当以社会主义核心价值观为引领，开展群众性精神文明创建和新时代文明实践活动，弘扬大别山精神，宣传选树道德模范、身边好人等先进典型，培育崇德向善的邻里文化，倡导家庭家教家风建设，提高城乡社区德治水平"⟩
theorem rule_dc728825f41d_32 (e : Evidence) :
    review check_dc728825f41d_32 e = .supports ↔ e.scope check_dc728825f41d_32.lead = .yes ∧
      e.subject check_dc728825f41d_32.lead = .yes ∧ frameMatches check_dc728825f41d_32 e = .yes ∧ e.excepted = .no ∧
      found check_dc728825f41d_32 e true = true ∧ found check_dc728825f41d_32 e false = false :=
  support_iff check_dc728825f41d_32 e
example : tests check_dc728825f41d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十五条（节选）　城市中心城区内人口密集区、环境脆弱敏感区周边的钢铁、水泥、冶炼、铸造、砖瓦、非金属矿物加工等行业中的高排放、高污染项目，应当限期搬迁、升级改造或者转型、退出。
主语或事项与履行记录
-/
def check_ea33ca1693db_15 : Rule :=
  ⟨"城市中心城区内人口密集区、环境脆弱敏感区周边的钢铁、水泥、冶炼、铸造、砖瓦、非金属矿物加工等行业中的高排放、高污染项目，", .subject, "应当限期搬迁、升级改造或者转型、退出"⟩
theorem rule_ea33ca1693db_15 (e : Evidence) :
    review check_ea33ca1693db_15 e = .supports ↔ e.scope check_ea33ca1693db_15.lead = .yes ∧
      e.subject check_ea33ca1693db_15.lead = .yes ∧ frameMatches check_ea33ca1693db_15 e = .yes ∧ e.excepted = .no ∧
      found check_ea33ca1693db_15 e true = true ∧ found check_ea33ca1693db_15 e false = false :=
  support_iff check_ea33ca1693db_15 e
example : tests check_ea33ca1693db_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
