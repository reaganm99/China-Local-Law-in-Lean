import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第三条（节选）　信阳毛尖茶加工工艺、品质特征按照信阳毛尖茶国家标准执行。
明示办理依据和办理记录
-/
def check_c7aa218003b2_3 : Rule :=
  ⟨"信阳毛尖茶加工工艺、品质特征", .standard, "按照信阳毛尖茶国家标准", "执行"⟩
theorem rule_c7aa218003b2_3 (e : Evidence) :
    review check_c7aa218003b2_3 e = .recorded ↔ e.scope check_c7aa218003b2_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c7aa218003b2_3 e = .yes ∧ e.record check_c7aa218003b2_3.action = .yes ∧
      e.follows check_c7aa218003b2_3.basis check_c7aa218003b2_3.action = .yes :=
  recorded_iff check_c7aa218003b2_3 e
example : tests check_c7aa218003b2_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第四十三条（节选）　羊山新区、信阳高新区、潢川开发区、南湾湖风景区、鸡公山管理区、上天梯管理区等按照市人民政府要求做好停车场规划、建设和管理工作。
明示办理依据和办理记录
-/
def check_878f8b2750ab_43 : Rule :=
  ⟨"羊山新区、信阳高新区、潢川开发区、南湾湖风景区、鸡公山管理区、上天梯管理区等", .standard, "按照市人民政府要求", "做好停车场规划、建设和管理工作"⟩
theorem rule_878f8b2750ab_43 (e : Evidence) :
    review check_878f8b2750ab_43 e = .recorded ↔ e.scope check_878f8b2750ab_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_878f8b2750ab_43 e = .yes ∧ e.record check_878f8b2750ab_43.action = .yes ∧
      e.follows check_878f8b2750ab_43.basis check_878f8b2750ab_43.action = .yes :=
  recorded_iff check_878f8b2750ab_43 e
example : tests check_878f8b2750ab_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第九条（节选）　大气污染防治按照属地管理、分级负责的原则，建立和完善市、县（区）、乡（镇）、街道办事处和基层群众性自治组织齐抓共管的大气生态环境监管机制。
明示办理依据和办理记录
-/
def check_ea33ca1693db_9 : Rule :=
  ⟨"大气污染防治", .standard, "按照属地管理、分级负责的原则", "建立和完善市、县（区）、乡（镇）、街道办事处和基层群众性自治组织齐抓共管的大气生态环境监管机制"⟩
theorem rule_ea33ca1693db_9 (e : Evidence) :
    review check_ea33ca1693db_9 e = .recorded ↔ e.scope check_ea33ca1693db_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ea33ca1693db_9 e = .yes ∧ e.record check_ea33ca1693db_9.action = .yes ∧
      e.follows check_ea33ca1693db_9.basis check_ea33ca1693db_9.action = .yes :=
  recorded_iff check_ea33ca1693db_9 e
example : tests check_ea33ca1693db_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第三十九条（节选）　在国土空间总体规划实施以前，继续按照城乡规划和土地利用总体规划执行。
明示办理依据和办理记录
-/
def check_ea33ca1693db_39 : Rule :=
  ⟨"在国土空间总体规划实施以前，继续", .standard, "按照城乡规划和土地利用总体规划", "执行"⟩
theorem rule_ea33ca1693db_39 (e : Evidence) :
    review check_ea33ca1693db_39 e = .recorded ↔ e.scope check_ea33ca1693db_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ea33ca1693db_39 e = .yes ∧ e.record check_ea33ca1693db_39.action = .yes ∧
      e.follows check_ea33ca1693db_39.basis check_ea33ca1693db_39.action = .yes :=
  recorded_iff check_ea33ca1693db_39 e
example : tests check_ea33ca1693db_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
