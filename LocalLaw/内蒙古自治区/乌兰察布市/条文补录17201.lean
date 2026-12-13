import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十六条（节选）　市人民政府以及察右中旗、察右后旗、卓资县人民政府应当建立辉腾锡勒草原防火责任制，规定草原防火期，制定草原、林木防火扑火预案，配备防火基础设施设备，切实做好草原、林木火灾的预防和扑救工作。
明确要求的主语或事项与履行记录
-/
def check_7453f5508b8e_16 : Rule :=
  ⟨"市人民政府以及察右中旗、察右后旗、卓资县人民政府", .subject, "应当建立辉腾锡勒草原防火责任制，规定草原防火期，制定草原、林木防火扑火预案，配备防火基础设施设备，切实做好草原、林木火灾的预防和扑救工作"⟩
theorem rule_7453f5508b8e_16 (e : Evidence) :
    review check_7453f5508b8e_16 e = .supports ↔ e.scope check_7453f5508b8e_16.lead = .yes ∧
      e.subject check_7453f5508b8e_16.lead = .yes ∧ frameMatches check_7453f5508b8e_16 e = .yes ∧ e.excepted = .no ∧
      found check_7453f5508b8e_16 e true = true ∧ found check_7453f5508b8e_16 e false = false :=
  support_iff check_7453f5508b8e_16 e
example : tests check_7453f5508b8e_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
