import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十五条（节选）　旅游区内的经营服务网点和公用服务设施，由旅游区管理机构会同有关部门依据旅游区规划统一布点，并与周围景观相协调。
明列事项的承办核对
-/
def check_84e558ed9ea2_15 : Rule :=
  ⟨"旅游区内的经营服务网点和公用服务设施", .matter, "旅游区管理机构会同有关部门依据旅游区规划统一布点，并与周围景观相协调"⟩
theorem rule_84e558ed9ea2_15 (e : Evidence) :
    review check_84e558ed9ea2_15 e = .recorded ↔ e.scope check_84e558ed9ea2_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84e558ed9ea2_15 e = .yes ∧ e.office check_84e558ed9ea2_15.handling = .yes ∧
      e.action check_84e558ed9ea2_15.handling = .yes :=
  recorded_iff check_84e558ed9ea2_15 e
example : tests check_84e558ed9ea2_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第十九条（节选）　铁路、公路及其管理范围，水域及其沿岸，机场、车站、商场、超市、宾馆、旅店、旅游景区、文化体育场所、展览展销场地、便民市场、个体摊点、停车场等场所的环境卫生，由管理单位或者经营者负责。
明列事项的承办核对
-/
def check_0a0afbdea6a5_19 : Rule :=
  ⟨"铁路、公路及其管理范围，水域及其沿岸，机场、车站、商场、超市、宾馆、旅店、旅游景区、文化体育场所、展览展销场地、便民市场、个体摊点、停车场等场所的环境卫生", .matter, "管理单位或者经营者负责"⟩
theorem rule_0a0afbdea6a5_19 (e : Evidence) :
    review check_0a0afbdea6a5_19 e = .recorded ↔ e.scope check_0a0afbdea6a5_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a0afbdea6a5_19 e = .yes ∧ e.office check_0a0afbdea6a5_19.handling = .yes ∧
      e.action check_0a0afbdea6a5_19.handling = .yes :=
  recorded_iff check_0a0afbdea6a5_19 e
example : tests check_0a0afbdea6a5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四十五条（节选）　相关部门工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由所在单位或者纪检监察机关对相关责任人给予处理。
明示前提的承办核对
-/
def check_54c40e0d3ebe_45 : Rule :=
  ⟨"相关部门工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", .ifCase, "所在单位或者纪检监察机关对相关责任人给予处理"⟩
theorem rule_54c40e0d3ebe_45 (e : Evidence) :
    review check_54c40e0d3ebe_45 e = .recorded ↔ e.scope check_54c40e0d3ebe_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_54c40e0d3ebe_45 e = .yes ∧ e.office check_54c40e0d3ebe_45.handling = .yes ∧
      e.action check_54c40e0d3ebe_45.handling = .yes :=
  recorded_iff check_54c40e0d3ebe_45 e
example : tests check_54c40e0d3ebe_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十条（节选）　实施禁牧、休牧的草原，由市、县（市、区）人民政府结合本地实际情况提前一年发布禁牧、休牧公告，明确禁牧区域和时限，并设立禁牧、休牧标志。
明列事项的承办核对
-/
def check_d2b66277f2e8_20 : Rule :=
  ⟨"实施禁牧、休牧的草原", .matter, "市、县（市、区）人民政府结合本地实际情况提前一年发布禁牧、休牧公告，明确禁牧区域和时限，并设立禁牧、休牧标志"⟩
theorem rule_d2b66277f2e8_20 (e : Evidence) :
    review check_d2b66277f2e8_20 e = .recorded ↔ e.scope check_d2b66277f2e8_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d2b66277f2e8_20 e = .yes ∧ e.office check_d2b66277f2e8_20.handling = .yes ∧
      e.action check_d2b66277f2e8_20.handling = .yes :=
  recorded_iff check_d2b66277f2e8_20 e
example : tests check_d2b66277f2e8_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
