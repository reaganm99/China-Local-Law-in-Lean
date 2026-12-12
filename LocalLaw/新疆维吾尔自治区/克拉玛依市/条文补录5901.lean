import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第四条（节选）　农贸市场的建设和管理遵循统一规划、合理布局、分类管理、市场运作、政府扶持的原则，
多项原则分项复核
-/
def check_a2056ca709d1_4 : Rule :=
  ⟨"农贸市场的建设和管理", "遵循", "统一规划", "合理布局", ["分类管理", "市场运作", "政府扶持"]⟩
theorem rule_a2056ca709d1_4 (e : Evidence) :
    review check_a2056ca709d1_4 e = .met ↔ confirmed check_a2056ca709d1_4 e :=
  met_iff check_a2056ca709d1_4 e
example : tests check_a2056ca709d1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第七条（节选）　市商务部门会同自然资源、市场监督管理等部门编制农贸市场专项规划，应当统筹考虑人口密度、服务半径、消费需求、疫病防治等因素，按照统一规划、方便群众、利于交易的原则，
多项原则分项复核
-/
def check_a2056ca709d1_7 : Rule :=
  ⟨"市商务部门会同自然资源、市场监督管理等部门编制农贸市场专项规划，应当统筹考虑人口密度、服务半径、消费需求、疫病防治等因素，", "按照", "统一规划", "方便群众", ["利于交易"]⟩
theorem rule_a2056ca709d1_7 (e : Evidence) :
    review check_a2056ca709d1_7 e = .met ↔ confirmed check_a2056ca709d1_7 e :=
  met_iff check_a2056ca709d1_7 e
example : tests check_a2056ca709d1_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十四条（节选）　人大街道工委按照就近就地、方便履职原则，
并列原则分项复核
-/
def check_896356ca6346_14 : Rule :=
  ⟨"人大街道工委", "按照", "就近就地", "方便履职", []⟩
theorem rule_896356ca6346_14 (e : Evidence) :
    review check_896356ca6346_14 e = .met ↔ confirmed check_896356ca6346_14 e :=
  met_iff check_896356ca6346_14 e
example : tests check_896356ca6346_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第三条（节选）　城市道路交通秩序管理遵循以人为本、科学规划、依法治理的原则，
多项原则分项复核
-/
def check_d722b24661b9_3 : Rule :=
  ⟨"城市道路交通秩序管理", "遵循", "以人为本", "科学规划", ["依法治理"]⟩
theorem rule_d722b24661b9_3 (e : Evidence) :
    review check_d722b24661b9_3 e = .met ↔ confirmed check_d722b24661b9_3 e :=
  met_iff check_d722b24661b9_3 e
example : tests check_d722b24661b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持源头治理、规划先行、防治结合、损害担责的原则，
多项原则分项复核
-/
def check_d3d6930a6fa9_3 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "源头治理", "规划先行", ["防治结合", "损害担责"]⟩
theorem rule_d3d6930a6fa9_3 (e : Evidence) :
    review check_d3d6930a6fa9_3 e = .met ↔ confirmed check_d3d6930a6fa9_3 e :=
  met_iff check_d3d6930a6fa9_3 e
example : tests check_d3d6930a6fa9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
