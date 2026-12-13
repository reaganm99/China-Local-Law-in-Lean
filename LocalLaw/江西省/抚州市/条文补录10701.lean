import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十九条（节选）　报刊、广播、电视、网络等媒体、户外广告设施经营管理单位和文艺团体，应当开展专题宣传、发布公益广告或者演出优秀剧目等，宣传文明行为规范，传播文明行为先进事迹，批评不文明行为。
主语或事项与履行记录
-/
def check_fa826f46ec5b_19 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体、户外广告设施经营管理单位和文艺团体，", .subject, "应当开展专题宣传、发布公益广告或者演出优秀剧目等，宣传文明行为规范，传播文明行为先进事迹，批评不文明行为"⟩
theorem rule_fa826f46ec5b_19 (e : Evidence) :
    review check_fa826f46ec5b_19 e = .supports ↔ e.scope check_fa826f46ec5b_19.lead = .yes ∧
      e.subject check_fa826f46ec5b_19.lead = .yes ∧ frameMatches check_fa826f46ec5b_19 e = .yes ∧ e.excepted = .no ∧
      found check_fa826f46ec5b_19 e true = true ∧ found check_fa826f46ec5b_19 e false = false :=
  support_iff check_fa826f46ec5b_19 e
example : tests check_fa826f46ec5b_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第八条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规，以及常务委员会作出的本市地方性法规解释，应当报省人民代表大会常务委员会批准。
主语或事项与履行记录
-/
def check_69034bfeb53f_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改、废止地方性法规，以及常务委员会作出的本市地方性法规解释，", .subject, "应当报省人民代表大会常务委员会批准"⟩
theorem rule_69034bfeb53f_8 (e : Evidence) :
    review check_69034bfeb53f_8 e = .supports ↔ e.scope check_69034bfeb53f_8.lead = .yes ∧
      e.subject check_69034bfeb53f_8.lead = .yes ∧ frameMatches check_69034bfeb53f_8 e = .yes ∧ e.excepted = .no ∧
      found check_69034bfeb53f_8 e true = true ∧ found check_69034bfeb53f_8 e false = false :=
  support_iff check_69034bfeb53f_8 e
example : tests check_69034bfeb53f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
