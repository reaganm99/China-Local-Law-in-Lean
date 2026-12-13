import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十二条（节选）　挖掘道路应当先割后挖。
主语或事项与履行记录
-/
def check_a8236ae3b22d_32 : Rule :=
  ⟨"挖掘道路", .subject, "应当先割后挖"⟩
theorem rule_a8236ae3b22d_32 (e : Evidence) :
    review check_a8236ae3b22d_32 e = .supports ↔ e.scope check_a8236ae3b22d_32.lead = .yes ∧
      e.subject check_a8236ae3b22d_32.lead = .yes ∧ frameMatches check_a8236ae3b22d_32 e = .yes ∧ e.excepted = .no ∧
      found check_a8236ae3b22d_32 e true = true ∧ found check_a8236ae3b22d_32 e false = false :=
  support_iff check_a8236ae3b22d_32 e
example : tests check_a8236ae3b22d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第八条（节选）　具备遗体统一存放条件的县（市）、区，应当将遗体统一存放到民政部门的殡仪服务机构。
主语或事项与履行记录
-/
def check_4c6156388635_8 : Rule :=
  ⟨"具备遗体统一存放条件的县（市）、区，", .subject, "应当将遗体统一存放到民政部门的殡仪服务机构"⟩
theorem rule_4c6156388635_8 (e : Evidence) :
    review check_4c6156388635_8 e = .supports ↔ e.scope check_4c6156388635_8.lead = .yes ∧
      e.subject check_4c6156388635_8.lead = .yes ∧ frameMatches check_4c6156388635_8 e = .yes ∧ e.excepted = .no ∧
      found check_4c6156388635_8 e true = true ∧ found check_4c6156388635_8 e false = false :=
  support_iff check_4c6156388635_8 e
example : tests check_4c6156388635_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
