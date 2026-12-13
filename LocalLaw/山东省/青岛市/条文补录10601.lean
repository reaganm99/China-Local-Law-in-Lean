import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十三条（节选）　县级市的公摊面积比例，由当地人民政府根据本地实际确定，报市人民政府备案。
明列事项的承办核对
-/
def check_a5073362bb07_23 : Rule :=
  ⟨"县级市的公摊面积比例", .matter, "当地人民政府根据本地实际确定，报市人民政府备案"⟩
theorem rule_a5073362bb07_23 (e : Evidence) :
    review check_a5073362bb07_23 e = .recorded ↔ e.scope check_a5073362bb07_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a5073362bb07_23 e = .yes ∧ e.office check_a5073362bb07_23.handling = .yes ∧
      e.action check_a5073362bb07_23.handling = .yes :=
  recorded_iff check_a5073362bb07_23 e
example : tests check_a5073362bb07_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十六条（节选）　房屋征收部门与被征收人、公有房屋承租人在征收补偿方案确定的征收补偿协议签订期限内达不成补偿协议，或者被征收房屋产权不明确的，由房屋征收部门按照征收补偿方案提出补偿意见，报请作出房屋征收决定的人民政府作出补偿决定，并在房屋征收范围内予以公告。
明示前提的承办核对
-/
def check_a5073362bb07_36 : Rule :=
  ⟨"房屋征收部门与被征收人、公有房屋承租人在征收补偿方案确定的征收补偿协议签订期限内达不成补偿协议，或者被征收房屋产权不明确的", .ifCase, "房屋征收部门按照征收补偿方案提出补偿意见，报请作出房屋征收决定的人民政府作出补偿决定，并在房屋征收范围内予以公告"⟩
theorem rule_a5073362bb07_36 (e : Evidence) :
    review check_a5073362bb07_36 e = .recorded ↔ e.scope check_a5073362bb07_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a5073362bb07_36 e = .yes ∧ e.office check_a5073362bb07_36.handling = .yes ∧
      e.action check_a5073362bb07_36.handling = .yes :=
  recorded_iff check_a5073362bb07_36 e
example : tests check_a5073362bb07_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十四条（节选）　国家机关和依法属于审计监督对象的其他单位的下属单位主要负责人的经济责任审计，由其内部审计机构或者指定的内设机构负责。
明列事项的承办核对
-/
def check_f4da8b1917eb_24 : Rule :=
  ⟨"国家机关和依法属于审计监督对象的其他单位的下属单位主要负责人的经济责任审计", .matter, "其内部审计机构或者指定的内设机构负责"⟩
theorem rule_f4da8b1917eb_24 (e : Evidence) :
    review check_f4da8b1917eb_24 e = .recorded ↔ e.scope check_f4da8b1917eb_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f4da8b1917eb_24 e = .yes ∧ e.office check_f4da8b1917eb_24.handling = .yes ∧
      e.action check_f4da8b1917eb_24.handling = .yes :=
  recorded_iff check_f4da8b1917eb_24 e
example : tests check_f4da8b1917eb_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十七条（节选）　参加城乡居民基本养老保险的重度残疾人，由市、区（市）人民政府按照规定的标准代缴养老保险费。
明列事项的承办核对
-/
def check_99d386e0fb91_37 : Rule :=
  ⟨"参加城乡居民基本养老保险的重度残疾人", .matter, "市、区（市）人民政府按照规定的标准代缴养老保险费"⟩
theorem rule_99d386e0fb91_37 (e : Evidence) :
    review check_99d386e0fb91_37 e = .recorded ↔ e.scope check_99d386e0fb91_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_99d386e0fb91_37 e = .yes ∧ e.office check_99d386e0fb91_37.handling = .yes ∧
      e.action check_99d386e0fb91_37.handling = .yes :=
  recorded_iff check_99d386e0fb91_37 e
example : tests check_99d386e0fb91_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十九条（节选）　物业管理区域内业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行业主大会职责。
明示前提的承办核对
-/
def check_8eaa158c8689_19 : Rule :=
  ⟨"物业管理区域内业主人数较少且经全体业主一致同意决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会职责"⟩
theorem rule_8eaa158c8689_19 (e : Evidence) :
    review check_8eaa158c8689_19 e = .recorded ↔ e.scope check_8eaa158c8689_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8eaa158c8689_19 e = .yes ∧ e.office check_8eaa158c8689_19.handling = .yes ∧
      e.action check_8eaa158c8689_19.handling = .yes :=
  recorded_iff check_8eaa158c8689_19 e
example : tests check_8eaa158c8689_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
