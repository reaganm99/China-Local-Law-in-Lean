import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十九条（节选）　市级及遗址所在地的县发展和改革、自然资源和规划、住房和城乡建设、行政审批等有关部门应当按照周原遗址保护总体规划，履行对周原遗址保护有关建设项目的审查、监督和违法行为的查处责任。
依明示要求办理
-/
def check_9abb529e6cd5_19 : Rule := ⟨"市级及遗址所在地的县发展和改革、自然资源和规划、住房和城乡建设、行政审批等有关部门", .instruction, "按照周原遗址保护总体规划", "履行对周原遗址保护有关建设项目的审查、监督和违法行为的查处责任"⟩
theorem rule_9abb529e6cd5_19 (e : Evidence) :
    review check_9abb529e6cd5_19 e = .missing ↔ gap check_9abb529e6cd5_19 e :=
  gap_iff check_9abb529e6cd5_19 e
example : tests check_9abb529e6cd5_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第十五条（节选）　城市公共交通基础设施应当按照国家有关技术规范的要求，进行维护和保养，
依明示要求办理
-/
def check_9eb9a0c108b6_15 : Rule := ⟨"城市公共交通基础设施", .instruction, "按照国家有关技术规范的要求", "进行维护和保养"⟩
theorem rule_9eb9a0c108b6_15 (e : Evidence) :
    review check_9eb9a0c108b6_15 e = .missing ↔ gap check_9eb9a0c108b6_15 e :=
  gap_iff check_9eb9a0c108b6_15 e
example : tests check_9eb9a0c108b6_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二十九条（节选）　因大型群众性活动等情形出现客流集中、正常运营服务安排难以满足需求的，城市公共交通企业应当按照市交通运输主管部门的要求，及时采取增开临时班次、缩短发车间隔、延长运营时间等措施，
依明示要求办理
-/
def check_9eb9a0c108b6_29 : Rule := ⟨"因大型群众性活动等情形出现客流集中、正常运营服务安排难以满足需求的，城市公共交通企业", .instruction, "按照市交通运输主管部门的要求", "及时采取增开临时班次、缩短发车间隔、延长运营时间等措施"⟩
theorem rule_9eb9a0c108b6_29 (e : Evidence) :
    review check_9eb9a0c108b6_29 e = .missing ↔ gap check_9eb9a0c108b6_29 e :=
  gap_iff check_9eb9a0c108b6_29 e
example : tests check_9eb9a0c108b6_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十二条（节选）　市、县（区）人民政府住房和城乡建设、城管执法、公安、自然资源和规划、交通运输、水利等行政主管部门应当根据市、县（区）人民政府确定的职责，做好扬尘污染防治工作。
依明示要求办理
-/
def check_0af3265117b0_32 : Rule := ⟨"市、县（区）人民政府住房和城乡建设、城管执法、公安、自然资源和规划、交通运输、水利等行政主管部门", .instruction, "根据市、县（区）人民政府确定的职责", "做好扬尘污染防治工作"⟩
theorem rule_0af3265117b0_32 (e : Evidence) :
    review check_0af3265117b0_32 e = .missing ↔ gap check_0af3265117b0_32 e :=
  gap_iff check_0af3265117b0_32 e
example : tests check_0af3265117b0_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
