import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第六条（节选）　社区居民委员会以及物业服务企业、相关社会组织等，应当引导、督促养犬人依法养犬、文明养犬，协助政府相关部门做好养犬管理工作。
主语或事项与履行记录
-/
def check_bac08cd5f46c_6 : Rule :=
  ⟨"社区居民委员会以及物业服务企业、相关社会组织等，", .subject, "应当引导、督促养犬人依法养犬、文明养犬，协助政府相关部门做好养犬管理工作"⟩
theorem rule_bac08cd5f46c_6 (e : Evidence) :
    review check_bac08cd5f46c_6 e = .supports ↔ e.scope check_bac08cd5f46c_6.lead = .yes ∧
      e.subject check_bac08cd5f46c_6.lead = .yes ∧ frameMatches check_bac08cd5f46c_6 e = .yes ∧ e.excepted = .no ∧
      found check_bac08cd5f46c_6 e true = true ∧ found check_bac08cd5f46c_6 e false = false :=
  support_iff check_bac08cd5f46c_6 e
example : tests check_bac08cd5f46c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十五条（节选）　犬只留检场所应当建立犬只领养制度。
主语或事项与履行记录
-/
def check_bac08cd5f46c_25 : Rule :=
  ⟨"犬只留检场所", .subject, "应当建立犬只领养制度"⟩
theorem rule_bac08cd5f46c_25 (e : Evidence) :
    review check_bac08cd5f46c_25 e = .supports ↔ e.scope check_bac08cd5f46c_25.lead = .yes ∧
      e.subject check_bac08cd5f46c_25.lead = .yes ∧ frameMatches check_bac08cd5f46c_25 e = .yes ∧ e.excepted = .no ∧
      found check_bac08cd5f46c_25 e true = true ∧ found check_bac08cd5f46c_25 e false = false :=
  support_iff check_bac08cd5f46c_25 e
example : tests check_bac08cd5f46c_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
