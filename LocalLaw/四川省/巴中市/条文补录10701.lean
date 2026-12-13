import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十三条（节选）　乡镇人民政府（街道办事处）应当统筹设置或者确定大件垃圾集散点，用于收集床架、床垫、沙发、衣柜以及其他体积较大、整体性较强、需拆解处理的废旧生活办公器具。
主语或事项与履行记录
-/
def check_d3b3ec594ca7_13 : Rule :=
  ⟨"乡镇人民政府（街道办事处）", .subject, "应当统筹设置或者确定大件垃圾集散点，用于收集床架、床垫、沙发、衣柜以及其他体积较大、整体性较强、需拆解处理的废旧生活办公器具"⟩
theorem rule_d3b3ec594ca7_13 (e : Evidence) :
    review check_d3b3ec594ca7_13 e = .supports ↔ e.scope check_d3b3ec594ca7_13.lead = .yes ∧
      e.subject check_d3b3ec594ca7_13.lead = .yes ∧ frameMatches check_d3b3ec594ca7_13 e = .yes ∧ e.excepted = .no ∧
      found check_d3b3ec594ca7_13 e true = true ∧ found check_d3b3ec594ca7_13 e false = false :=
  support_iff check_d3b3ec594ca7_13 e
example : tests check_d3b3ec594ca7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十五条（节选）　乡镇人民政府（街道办事处）应当合理规划、规范建设其他生活垃圾收储转运站，组织村（居）民委员会合理设置其他生活垃圾收集点，配备必要的垃圾收运车辆、垃圾清扫工具等环境卫生保洁设施设备。
主语或事项与履行记录
-/
def check_d3b3ec594ca7_15 : Rule :=
  ⟨"乡镇人民政府（街道办事处）", .subject, "应当合理规划、规范建设其他生活垃圾收储转运站，组织村（居）民委员会合理设置其他生活垃圾收集点，配备必要的垃圾收运车辆、垃圾清扫工具等环境卫生保洁设施设备"⟩
theorem rule_d3b3ec594ca7_15 (e : Evidence) :
    review check_d3b3ec594ca7_15 e = .supports ↔ e.scope check_d3b3ec594ca7_15.lead = .yes ∧
      e.subject check_d3b3ec594ca7_15.lead = .yes ∧ frameMatches check_d3b3ec594ca7_15 e = .yes ∧ e.excepted = .no ∧
      found check_d3b3ec594ca7_15 e true = true ∧ found check_d3b3ec594ca7_15 e false = false :=
  support_iff check_d3b3ec594ca7_15 e
example : tests check_d3b3ec594ca7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
