import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第七条（节选）　县（市、区）人民政府市容和环境卫生主管部门应当根据全覆盖的原则，确定市容和环境卫生辖区责任人，
依明示要求办理
-/
def check_b059d200837b_7 : Rule := ⟨"县（市、区）人民政府市容和环境卫生主管部门", .instruction, "根据全覆盖的原则", "确定市容和环境卫生辖区责任人"⟩
theorem rule_b059d200837b_7 (e : Evidence) :
    review check_b059d200837b_7 e = .missing ↔ gap check_b059d200837b_7 e :=
  gap_iff check_b059d200837b_7 e
example : tests check_b059d200837b_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第二十七条（节选）　发改、文物、规划、建设、城管、国土资源等管理部门应当按照御窑厂遗址保护规划以及保护方案，加强对与御窑厂遗址保护有关建设项目的审查、监督和对违法建设的查处。
依明示要求办理
-/
def check_8e12f0863989_27 : Rule := ⟨"发改、文物、规划、建设、城管、国土资源等管理部门", .instruction, "按照御窑厂遗址保护规划以及保护方案", "加强对与御窑厂遗址保护有关建设项目的审查、监督和对违法建设的查处"⟩
theorem rule_8e12f0863989_27 (e : Evidence) :
    review check_8e12f0863989_27 e = .missing ↔ gap check_8e12f0863989_27 e :=
  gap_iff check_8e12f0863989_27 e
example : tests check_8e12f0863989_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照景德镇市瓷业文化遗产保护管理规划的要求，改善保护区划内交通、供水、供气、排水、排污、电力、消防、通信、绿化等基础设施和人居环境，
依明示要求办理
-/
def check_aead137d30ba_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照景德镇市瓷业文化遗产保护管理规划的要求", "改善保护区划内交通、供水、供气、排水、排污、电力、消防、通信、绿化等基础设施和人居环境"⟩
theorem rule_aead137d30ba_13 (e : Evidence) :
    review check_aead137d30ba_13 e = .missing ↔ gap check_aead137d30ba_13 e :=
  gap_iff check_aead137d30ba_13 e
example : tests check_aead137d30ba_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
