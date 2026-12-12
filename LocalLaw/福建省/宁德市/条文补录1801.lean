import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十五条（节选）　市、县（市）人民政府应当按照停车场专项规划和年度建设计划，安排公共停车场建设的配套用地，
依明示要求办理
-/
def check_9fa9361329b2_15 : Rule := ⟨"市、县（市）人民政府", .instruction, "按照停车场专项规划和年度建设计划", "安排公共停车场建设的配套用地"⟩
theorem rule_9fa9361329b2_15 (e : Evidence) :
    review check_9fa9361329b2_15 e = .missing ↔ gap check_9fa9361329b2_15 e :=
  gap_iff check_9fa9361329b2_15 e
example : tests check_9fa9361329b2_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十六条（节选）　新区开发、旧城区改建、住宅区建设、道路拓建以及其他公用建筑建设时，应当按照国家、省有关规定、环境卫生专项规划和控制性详细规划，配套建设公共厕所、垃圾中转站、垃圾收集房等环境卫生设施，
依明示要求办理
-/
def check_1afae8ff2aa6_26 : Rule := ⟨"新区开发、旧城区改建、住宅区建设、道路拓建以及其他公用建筑建设时，", .instruction, "按照国家、省有关规定、环境卫生专项规划和控制性详细规划", "配套建设公共厕所、垃圾中转站、垃圾收集房等环境卫生设施"⟩
theorem rule_1afae8ff2aa6_26 (e : Evidence) :
    review check_1afae8ff2aa6_26 e = .missing ↔ gap check_1afae8ff2aa6_26 e :=
  gap_iff check_1afae8ff2aa6_26 e
example : tests check_1afae8ff2aa6_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据饮用水水源地保护的需要，制定和实施饮用水水源保护区内原住居民搬迁计划并依法给予安置补偿，
根据实际情况办理
-/
def check_d7fa16089cf9_19 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据饮用水水源地保护的需要", "制定和实施饮用水水源保护区内原住居民搬迁计划并依法给予安置补偿"⟩
theorem rule_d7fa16089cf9_19 (e : Evidence) :
    review check_d7fa16089cf9_19 e = .missing ↔ gap check_d7fa16089cf9_19 e :=
  gap_iff check_d7fa16089cf9_19 e
example : tests check_d7fa16089cf9_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
