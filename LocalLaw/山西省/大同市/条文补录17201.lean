import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第七十一条（节选）　代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，应当及时在市主要新闻媒体、常务委员会公报和大同人大网刊载。
明确要求的主语或事项与履行记录
-/
def check_c1021ec9d121_71 : Rule :=
  ⟨"代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，", .subject, "应当及时在市主要新闻媒体、常务委员会公报和大同人大网刊载"⟩
theorem rule_c1021ec9d121_71 (e : Evidence) :
    review check_c1021ec9d121_71 e = .supports ↔ e.scope check_c1021ec9d121_71.lead = .yes ∧
      e.subject check_c1021ec9d121_71.lead = .yes ∧ frameMatches check_c1021ec9d121_71 e = .yes ∧ e.excepted = .no ∧
      found check_c1021ec9d121_71 e true = true ∧ found check_c1021ec9d121_71 e false = false :=
  support_iff check_c1021ec9d121_71 e
example : tests check_c1021ec9d121_71 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第十二条（节选）　在用机动车排气定期检验应当与机动车安全技术定期检验同步进行。
明确要求的主语或事项与履行记录
-/
def check_cdff58aa8f4d_12 : Rule :=
  ⟨"在用机动车排气定期检验", .subject, "应当与机动车安全技术定期检验同步进行"⟩
theorem rule_cdff58aa8f4d_12 (e : Evidence) :
    review check_cdff58aa8f4d_12 e = .supports ↔ e.scope check_cdff58aa8f4d_12.lead = .yes ∧
      e.subject check_cdff58aa8f4d_12.lead = .yes ∧ frameMatches check_cdff58aa8f4d_12 e = .yes ∧ e.excepted = .no ∧
      found check_cdff58aa8f4d_12 e true = true ∧ found check_cdff58aa8f4d_12 e false = false :=
  support_iff check_cdff58aa8f4d_12 e
example : tests check_cdff58aa8f4d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十六条（节选）　具有合法的固定经营场所，建筑面积三百平方米以下，位于住宅建筑底部首层或者首层及二层，具有销售、服务性质的商店、饮食店、洗衣店、美容美发店等商业服务网点，应当明确专职或者兼职消防安全员，落实消防安全措施，配备灭火器，设置电气线路断路器，使用合格的电气设备、燃气设施，及时消除火灾隐患，发生火灾时组织引导人员疏散，扑救初起火灾。
明确要求的主语或事项与履行记录
-/
def check_117594f21418_16 : Rule :=
  ⟨"具有合法的固定经营场所，建筑面积三百平方米以下，位于住宅建筑底部首层或者首层及二层，具有销售、服务性质的商店、饮食店、洗衣店、美容美发店等商业服务网点，", .subject, "应当明确专职或者兼职消防安全员，落实消防安全措施，配备灭火器，设置电气线路断路器，使用合格的电气设备、燃气设施，及时消除火灾隐患，发生火灾时组织引导人员疏散，扑救初起火灾"⟩
theorem rule_117594f21418_16 (e : Evidence) :
    review check_117594f21418_16 e = .supports ↔ e.scope check_117594f21418_16.lead = .yes ∧
      e.subject check_117594f21418_16.lead = .yes ∧ frameMatches check_117594f21418_16 e = .yes ∧ e.excepted = .no ∧
      found check_117594f21418_16 e true = true ∧ found check_117594f21418_16 e false = false :=
  support_iff check_117594f21418_16 e
example : tests check_117594f21418_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
