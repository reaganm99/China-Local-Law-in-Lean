import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十二条（节选）　石化产业基地应当加强应急救援指挥中心、灭火救援应急中心和医疗应急救援中心等基础设施建设，建立应急、环保、消防、医疗、公安、交通等多部门联动应急综合响应平台，形成综合应急救援体系。
明确要求的主语或事项与履行记录
-/
def check_b1fcfe8310a3_22 : Rule :=
  ⟨"石化产业基地", .subject, "应当加强应急救援指挥中心、灭火救援应急中心和医疗应急救援中心等基础设施建设，建立应急、环保、消防、医疗、公安、交通等多部门联动应急综合响应平台，形成综合应急救援体系"⟩
theorem rule_b1fcfe8310a3_22 (e : Evidence) :
    review check_b1fcfe8310a3_22 e = .supports ↔ e.scope check_b1fcfe8310a3_22.lead = .yes ∧
      e.subject check_b1fcfe8310a3_22.lead = .yes ∧ frameMatches check_b1fcfe8310a3_22 e = .yes ∧ e.excepted = .no ∧
      found check_b1fcfe8310a3_22 e true = true ∧ found check_b1fcfe8310a3_22 e false = false :=
  support_iff check_b1fcfe8310a3_22 e
example : tests check_b1fcfe8310a3_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十五条（节选）　石化产业基地应当制定应急救援总体预案以及专项预案，与市人民政府组织制定的本行政区域内总体应急救援预案相衔接，每半年至少组织开展一次综合事故应急救援演练，及时根据应急救援演练实际效果调整应急救援预案。
明确要求的主语或事项与履行记录
-/
def check_b1fcfe8310a3_25 : Rule :=
  ⟨"石化产业基地", .subject, "应当制定应急救援总体预案以及专项预案，与市人民政府组织制定的本行政区域内总体应急救援预案相衔接，每半年至少组织开展一次综合事故应急救援演练，及时根据应急救援演练实际效果调整应急救援预案"⟩
theorem rule_b1fcfe8310a3_25 (e : Evidence) :
    review check_b1fcfe8310a3_25 e = .supports ↔ e.scope check_b1fcfe8310a3_25.lead = .yes ∧
      e.subject check_b1fcfe8310a3_25.lead = .yes ∧ frameMatches check_b1fcfe8310a3_25 e = .yes ∧ e.excepted = .no ∧
      found check_b1fcfe8310a3_25 e true = true ∧ found check_b1fcfe8310a3_25 e false = false :=
  support_iff check_b1fcfe8310a3_25 e
example : tests check_b1fcfe8310a3_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
