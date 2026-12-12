import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十四条（节选）　市、区人民政府应当按照保护规划的要求，改善道路、供水、排水、排污、电力、通信、环卫、消防等基础设施条件，
依明示要求办理
-/
def check_c2d1111a3d47_24 : Rule := ⟨"市、区人民政府", .instruction, "按照保护规划的要求", "改善道路、供水、排水、排污、电力、通信、环卫、消防等基础设施条件"⟩
theorem rule_c2d1111a3d47_24 (e : Evidence) :
    review check_c2d1111a3d47_24 e = .missing ↔ gap check_c2d1111a3d47_24 e :=
  gap_iff check_c2d1111a3d47_24 e
example : tests check_c2d1111a3d47_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十二条（节选）　市、县（区）人民政府应当根据本地区城市市容和环境卫生规划以及环境卫生设施设置标准，编制生活垃圾、建筑垃圾消纳场地、垃圾转运站、餐厨垃圾处理厂、垃圾粪便处理厂（场）、公共厕所等环境卫生设施的建设专项规划和实施计划，
依明示要求办理
-/
def check_b837ab368e97_22 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据本地区城市市容和环境卫生规划以及环境卫生设施设置标准", "编制生活垃圾、建筑垃圾消纳场地、垃圾转运站、餐厨垃圾处理厂、垃圾粪便处理厂（场）、公共厕所等环境卫生设施的建设专项规划和实施计划"⟩
theorem rule_b837ab368e97_22 (e : Evidence) :
    review check_b837ab368e97_22 e = .missing ↔ gap check_b837ab368e97_22 e :=
  gap_iff check_b837ab368e97_22 e
example : tests check_b837ab368e97_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十三条（节选）　建设单位在实施新区开发、旧区改造和建设大型公用建筑时，应当依照有关规定和标准，配套建设环境卫生公共设施，
依明示要求办理
-/
def check_b837ab368e97_23 : Rule := ⟨"建设单位在实施新区开发、旧区改造和建设大型公用建筑时，", .instruction, "依照有关规定和标准", "配套建设环境卫生公共设施"⟩
theorem rule_b837ab368e97_23 (e : Evidence) :
    review check_b837ab368e97_23 e = .missing ↔ gap check_b837ab368e97_23 e :=
  gap_iff check_b837ab368e97_23 e
example : tests check_b837ab368e97_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十四条（节选）　市、县（区）人民政府应当依照法律、法规的规定，划定饮用水水源调水工程、农村饮水工程管理范围，
依明示要求办理
-/
def check_6f5d7de4f754_14 : Rule := ⟨"市、县（区）人民政府", .instruction, "依照法律、法规的规定", "划定饮用水水源调水工程、农村饮水工程管理范围"⟩
theorem rule_6f5d7de4f754_14 (e : Evidence) :
    review check_6f5d7de4f754_14 e = .missing ↔ gap check_6f5d7de4f754_14 e :=
  gap_iff check_6f5d7de4f754_14 e
example : tests check_6f5d7de4f754_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
