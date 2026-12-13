import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十四条（节选）　自治州、县（市）人民政府及其有关部门、精神文明建设工作机构应当利用报纸、广播、电视、网络等媒体，以及公共场所广告设施和公共交通工具广告媒介，宣传文明行为规范、文明礼仪，刊播公益广告，倡导文明理念。
主语或事项与履行记录
-/
def check_2c428dda46f2_34 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门、精神文明建设工作机构", .subject, "应当利用报纸、广播、电视、网络等媒体，以及公共场所广告设施和公共交通工具广告媒介，宣传文明行为规范、文明礼仪，刊播公益广告，倡导文明理念"⟩
theorem rule_2c428dda46f2_34 (e : Evidence) :
    review check_2c428dda46f2_34 e = .supports ↔ e.scope check_2c428dda46f2_34.lead = .yes ∧
      e.subject check_2c428dda46f2_34.lead = .yes ∧ frameMatches check_2c428dda46f2_34 e = .yes ∧ e.excepted = .no ∧
      found check_2c428dda46f2_34 e true = true ∧ found check_2c428dda46f2_34 e false = false :=
  support_iff check_2c428dda46f2_34 e
example : tests check_2c428dda46f2_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
