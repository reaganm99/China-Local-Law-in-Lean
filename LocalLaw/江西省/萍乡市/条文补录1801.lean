import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第八条（节选）　市、县（区）人民政府应当按照国家和省有关标准，组织开展卫生城市、卫生县、卫生乡（镇）、卫生村（社区）和卫生单位等创建活动。
依明示要求办理
-/
def check_76e8e76704ba_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省有关标准", "组织开展卫生城市、卫生县、卫生乡（镇）、卫生村（社区）和卫生单位等创建活动"⟩
theorem rule_76e8e76704ba_8 (e : Evidence) :
    review check_76e8e76704ba_8 e = .missing ↔ gap check_76e8e76704ba_8 e :=
  gap_iff check_76e8e76704ba_8 e
example : tests check_76e8e76704ba_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第十八条（节选）　车站、广场、公园、体育场馆、农贸市场、商场、医院、学校等公共场所应当按照有关规定和标准，配套规划建设电动车停放场所和充电设施。
依明示要求办理
-/
def check_4128eb28702e_18 : Rule := ⟨"车站、广场、公园、体育场馆、农贸市场、商场、医院、学校等公共场所", .instruction, "按照有关规定和标准", "配套规划建设电动车停放场所和充电设施"⟩
theorem rule_4128eb28702e_18 (e : Evidence) :
    review check_4128eb28702e_18 e = .missing ↔ gap check_4128eb28702e_18 e :=
  gap_iff check_4128eb28702e_18 e
example : tests check_4128eb28702e_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
