import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第七条（节选）　正常死亡的遗体火化，应提交医疗机构出具的死亡医学证明或者公安、审判机关的死亡证明。
单字义务词与主语或事项与履行记录
-/
def check_cb2c1575f409_7 : Rule :=
  ⟨"正常死亡的遗体火化，", .subject, "应提交医疗机构出具的死亡医学证明或者公安、审判机关的死亡证明"⟩
theorem rule_cb2c1575f409_7 (e : Evidence) :
    review check_cb2c1575f409_7 e = .supports ↔ e.scope check_cb2c1575f409_7.lead = .yes ∧
      e.subject check_cb2c1575f409_7.lead = .yes ∧ frameMatches check_cb2c1575f409_7 e = .yes ∧ e.excepted = .no ∧
      found check_cb2c1575f409_7 e true = true ∧ found check_cb2c1575f409_7 e false = false :=
  support_iff check_cb2c1575f409_7 e
example : tests check_cb2c1575f409_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十一条（节选）　火葬区的医疗单位应建立在本医院死亡人员遗体管理制度，防止遗体被偷运。
单字义务词与主语或事项与履行记录
-/
def check_cb2c1575f409_11 : Rule :=
  ⟨"火葬区的医疗单位", .subject, "应建立在本医院死亡人员遗体管理制度，防止遗体被偷运"⟩
theorem rule_cb2c1575f409_11 (e : Evidence) :
    review check_cb2c1575f409_11 e = .supports ↔ e.scope check_cb2c1575f409_11.lead = .yes ∧
      e.subject check_cb2c1575f409_11.lead = .yes ∧ frameMatches check_cb2c1575f409_11 e = .yes ∧ e.excepted = .no ∧
      found check_cb2c1575f409_11 e true = true ∧ found check_cb2c1575f409_11 e false = false :=
  support_iff check_cb2c1575f409_11 e
example : tests check_cb2c1575f409_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
