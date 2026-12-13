import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第五条（节选）　制定和实施城乡规划，应当突出山、水、林、田、湖、草，城乡交融一体的城市风貌特色，综合考虑人口、资源和环境因素，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，优先发展城乡基础设施和公共服务设施，增加公共绿地和公共空间，符合国防建设、防灾减灾和公共卫生、公共安全的需要。
明确要求的主语或事项与履行记录
-/
def check_f83da281729f_5 : Rule :=
  ⟨"制定和实施城乡规划，", .subject, "应当突出山、水、林、田、湖、草，城乡交融一体的城市风貌特色，综合考虑人口、资源和环境因素，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，优先发展城乡基础设施和公共服务设施，增加公共绿地和公共空间，符合国防建设、防灾减灾和公共卫生、公共安全的需要"⟩
theorem rule_f83da281729f_5 (e : Evidence) :
    review check_f83da281729f_5 e = .supports ↔ e.scope check_f83da281729f_5.lead = .yes ∧
      e.subject check_f83da281729f_5.lead = .yes ∧ frameMatches check_f83da281729f_5 e = .yes ∧ e.excepted = .no ∧
      found check_f83da281729f_5 e true = true ∧ found check_f83da281729f_5 e false = false :=
  support_iff check_f83da281729f_5 e
set_option maxRecDepth 4096 in
example : tests check_f83da281729f_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
