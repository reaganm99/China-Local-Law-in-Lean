import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第五条（节选）　市、县（区）人民政府卫生健康行政主管部门应当负责所辖区域内的黑热病防治工作，开展对基层医疗机构医护人员的培训，确定黑热病定点医院，诊断、救治确诊和疑似黑热病病例，做好媒介监测工作，适时进行流行风险研判并对干预措施予以效果评估。
明确要求的主语或事项与履行记录
-/
def check_1ee0c16b754a_5 : Rule :=
  ⟨"市、县（区）人民政府卫生健康行政主管部门", .subject, "应当负责所辖区域内的黑热病防治工作，开展对基层医疗机构医护人员的培训，确定黑热病定点医院，诊断、救治确诊和疑似黑热病病例，做好媒介监测工作，适时进行流行风险研判并对干预措施予以效果评估"⟩
theorem rule_1ee0c16b754a_5 (e : Evidence) :
    review check_1ee0c16b754a_5 e = .supports ↔ e.scope check_1ee0c16b754a_5.lead = .yes ∧
      e.subject check_1ee0c16b754a_5.lead = .yes ∧ frameMatches check_1ee0c16b754a_5 e = .yes ∧ e.excepted = .no ∧
      found check_1ee0c16b754a_5 e true = true ∧ found check_1ee0c16b754a_5 e false = false :=
  support_iff check_1ee0c16b754a_5 e
example : tests check_1ee0c16b754a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
