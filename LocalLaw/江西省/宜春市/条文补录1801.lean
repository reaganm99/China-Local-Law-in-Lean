import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第十七条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设工作机构应当按照有关规定，建立健全文明行为权益保障和激励机制，
依明示要求办理
-/
def check_380079c54302_17 : Rule := ⟨"市、县（市、区）人民政府及有关部门、精神文明建设工作机构", .instruction, "按照有关规定", "建立健全文明行为权益保障和激励机制"⟩
theorem rule_380079c54302_17 (e : Evidence) :
    review check_380079c54302_17 e = .missing ↔ gap check_380079c54302_17 e :=
  gap_iff check_380079c54302_17 e
example : tests check_380079c54302_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第八条（节选）　市、县（市、区）人民政府应当按照国家有关规定及标准，组织开展卫生创建等爱国卫生工作。
依明示要求办理
-/
def check_1657d9fc1d42_8 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家有关规定及标准", "组织开展卫生创建等爱国卫生工作"⟩
theorem rule_1657d9fc1d42_8 (e : Evidence) :
    review check_1657d9fc1d42_8 e = .missing ↔ gap check_1657d9fc1d42_8 e :=
  gap_iff check_1657d9fc1d42_8 e
example : tests check_1657d9fc1d42_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十四条（节选）　发展改革、行政审批、商务、市场监督管理、文化广电新闻旅游、农业农村等部门以及邮政管理部门，应当根据各自职责，制定配套措施，
依明示要求办理
-/
def check_7f6cc3eec192_14 : Rule := ⟨"发展改革、行政审批、商务、市场监督管理、文化广电新闻旅游、农业农村等部门以及邮政管理部门，", .instruction, "根据各自职责", "制定配套措施"⟩
theorem rule_7f6cc3eec192_14 (e : Evidence) :
    review check_7f6cc3eec192_14 e = .missing ↔ gap check_7f6cc3eec192_14 e :=
  gap_iff check_7f6cc3eec192_14 e
example : tests check_7f6cc3eec192_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
