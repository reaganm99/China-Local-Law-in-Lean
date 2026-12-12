import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第四条（节选）　发展与改革、自然资源、公安、住房和城乡建设、退役军人事务、财政、市场监管、生态环境、林草、水利等有关部门，应当按照各自职责，共同做好历史文化遗产保护工作。
依明示要求办理
-/
def check_982e49a788dd_4 : Rule := ⟨"发展与改革、自然资源、公安、住房和城乡建设、退役军人事务、财政、市场监管、生态环境、林草、水利等有关部门，", .instruction, "按照各自职责", "共同做好历史文化遗产保护工作"⟩
theorem rule_982e49a788dd_4 (e : Evidence) :
    review check_982e49a788dd_4 e = .missing ↔ gap check_982e49a788dd_4 e :=
  gap_iff check_982e49a788dd_4 e
example : tests check_982e49a788dd_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十一条（节选）　市、区（县）人民政府应当按照国家水质监测技术规范和标准，建立水资源监测大数据电子平台，
依明示要求办理
-/
def check_e74a124d20f1_21 : Rule := ⟨"市、区（县）人民政府", .instruction, "按照国家水质监测技术规范和标准", "建立水资源监测大数据电子平台"⟩
theorem rule_e74a124d20f1_21 (e : Evidence) :
    review check_e74a124d20f1_21 e = .missing ↔ gap check_e74a124d20f1_21 e :=
  gap_iff check_e74a124d20f1_21 e
example : tests check_e74a124d20f1_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十四条（节选）　市、区（县）人民政府相关部门应当根据区域水资源条件，合理确定农业种植结构，
根据实际情况办理
-/
def check_e74a124d20f1_34 : Rule := ⟨"市、区（县）人民政府相关部门", .circumstance, "根据区域水资源条件", "合理确定农业种植结构"⟩
theorem rule_e74a124d20f1_34 (e : Evidence) :
    review check_e74a124d20f1_34 e = .missing ↔ gap check_e74a124d20f1_34 e :=
  gap_iff check_e74a124d20f1_34 e
example : tests check_e74a124d20f1_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第十九条（节选）　市、区（县）市场监督管理部门应当按照国家和自治区的有关规定，优化经营主体登记办理流程，
依明示要求办理
-/
def check_b0f68332bc60_19 : Rule := ⟨"市、区（县）市场监督管理部门", .instruction, "按照国家和自治区的有关规定", "优化经营主体登记办理流程"⟩
theorem rule_b0f68332bc60_19 (e : Evidence) :
    review check_b0f68332bc60_19 e = .missing ↔ gap check_b0f68332bc60_19 e :=
  gap_iff check_b0f68332bc60_19 e
example : tests check_b0f68332bc60_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
