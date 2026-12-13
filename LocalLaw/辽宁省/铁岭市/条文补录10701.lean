import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第八条（节选）　公民应当遵守法律法规，尊重公序良俗，践行市民公约、村规民约、学生守则、行业规范等文明行为规范，积极参与传统美德、社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。
主语或事项与履行记录
-/
def check_e609d94b809c_8 : Rule :=
  ⟨"公民", .subject, "应当遵守法律法规，尊重公序良俗，践行市民公约、村规民约、学生守则、行业规范等文明行为规范，积极参与传统美德、社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为"⟩
theorem rule_e609d94b809c_8 (e : Evidence) :
    review check_e609d94b809c_8 e = .supports ↔ e.scope check_e609d94b809c_8.lead = .yes ∧
      e.subject check_e609d94b809c_8.lead = .yes ∧ frameMatches check_e609d94b809c_8 e = .yes ∧ e.excepted = .no ∧
      found check_e609d94b809c_8 e true = true ∧ found check_e609d94b809c_8 e false = false :=
  support_iff check_e609d94b809c_8 e
example : tests check_e609d94b809c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十六条（节选）　风电项目的选址选线，应当避让法律、法规和相关规划明确规定避让的区域。
主语或事项与履行记录
-/
def check_4799a4c8793f_16 : Rule :=
  ⟨"风电项目的选址选线，", .subject, "应当避让法律、法规和相关规划明确规定避让的区域"⟩
theorem rule_4799a4c8793f_16 (e : Evidence) :
    review check_4799a4c8793f_16 e = .supports ↔ e.scope check_4799a4c8793f_16.lead = .yes ∧
      e.subject check_4799a4c8793f_16.lead = .yes ∧ frameMatches check_4799a4c8793f_16 e = .yes ∧ e.excepted = .no ∧
      found check_4799a4c8793f_16 e true = true ∧ found check_4799a4c8793f_16 e false = false :=
  support_iff check_4799a4c8793f_16 e
example : tests check_4799a4c8793f_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
