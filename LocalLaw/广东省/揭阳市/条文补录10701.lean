import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十条（节选）　市、县（市、区）人民政府应当每年安排一定的资金，加强苗木生产基地建设，扶持和发展苗木生产，保障全民义务植树所需苗木。
主语或事项与履行记录
-/
def check_1c6400d2e016_10 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当每年安排一定的资金，加强苗木生产基地建设，扶持和发展苗木生产，保障全民义务植树所需苗木"⟩
theorem rule_1c6400d2e016_10 (e : Evidence) :
    review check_1c6400d2e016_10 e = .supports ↔ e.scope check_1c6400d2e016_10.lead = .yes ∧
      e.subject check_1c6400d2e016_10.lead = .yes ∧ frameMatches check_1c6400d2e016_10 e = .yes ∧ e.excepted = .no ∧
      found check_1c6400d2e016_10 e true = true ∧ found check_1c6400d2e016_10 e false = false :=
  support_iff check_1c6400d2e016_10 e
example : tests check_1c6400d2e016_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十七条（节选）　市、县（市、区）人民政府应当丰富和创新全民义务植树形式，充分利用互联网科技手段，推动全民义务植树与互联网等现代传播技术的融合发展。
主语或事项与履行记录
-/
def check_1c6400d2e016_17 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当丰富和创新全民义务植树形式，充分利用互联网科技手段，推动全民义务植树与互联网等现代传播技术的融合发展"⟩
theorem rule_1c6400d2e016_17 (e : Evidence) :
    review check_1c6400d2e016_17 e = .supports ↔ e.scope check_1c6400d2e016_17.lead = .yes ∧
      e.subject check_1c6400d2e016_17.lead = .yes ∧ frameMatches check_1c6400d2e016_17 e = .yes ∧ e.excepted = .no ∧
      found check_1c6400d2e016_17 e true = true ∧ found check_1c6400d2e016_17 e false = false :=
  support_iff check_1c6400d2e016_17 e
example : tests check_1c6400d2e016_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第四十二条（节选）　生态环境主管部门以及其他负有水环境保护监督管理职责的部门之间应当实现信息共享。
主语或事项与履行记录
-/
def check_ff3fc6fe5f77_42 : Rule :=
  ⟨"生态环境主管部门以及其他负有水环境保护监督管理职责的部门之间", .subject, "应当实现信息共享"⟩
theorem rule_ff3fc6fe5f77_42 (e : Evidence) :
    review check_ff3fc6fe5f77_42 e = .supports ↔ e.scope check_ff3fc6fe5f77_42.lead = .yes ∧
      e.subject check_ff3fc6fe5f77_42.lead = .yes ∧ frameMatches check_ff3fc6fe5f77_42 e = .yes ∧ e.excepted = .no ∧
      found check_ff3fc6fe5f77_42 e true = true ∧ found check_ff3fc6fe5f77_42 e false = false :=
  support_iff check_ff3fc6fe5f77_42 e
example : tests check_ff3fc6fe5f77_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
