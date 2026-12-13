import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十二条（节选）　县级以上人民政府应当按照国家和自治区有关规定，逐步健全全民覆盖、均衡发展、普惠共享、城乡一体的基本公共服务体系，
依明示要求办理
-/
def check_0abd633ae6c7_62 : Rule := ⟨"县级以上人民政府", .instruction, "按照国家和自治区有关规定", "逐步健全全民覆盖、均衡发展、普惠共享、城乡一体的基本公共服务体系"⟩
theorem rule_0abd633ae6c7_62 (e : Evidence) :
    review check_0abd633ae6c7_62 e = .missing ↔ gap check_0abd633ae6c7_62 e :=
  gap_iff check_0abd633ae6c7_62 e
example : tests check_0abd633ae6c7_62 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十条（节选）　自治区气象主管机构应当按照国家有关规定，编制全区人工影响天气工作规划和计划；
依明示要求办理
-/
def check_9444dac13ef7_20 : Rule := ⟨"自治区气象主管机构", .instruction, "按照国家有关规定", "编制全区人工影响天气工作规划和计划"⟩
theorem rule_9444dac13ef7_20 (e : Evidence) :
    review check_9444dac13ef7_20 e = .missing ↔ gap check_9444dac13ef7_20 e :=
  gap_iff check_9444dac13ef7_20 e
example : tests check_9444dac13ef7_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十七条（节选）　有关部门应当按照各自的职责，依法加强对燃气设施建设工程建设、经营、使用、设施保护、燃气燃烧器具安装维修等活动的监督检查，
依明示要求办理
-/
def check_b298f7706940_47 : Rule := ⟨"有关部门", .instruction, "按照各自的职责", "依法加强对燃气设施建设工程建设、经营、使用、设施保护、燃气燃烧器具安装维修等活动的监督检查"⟩
theorem rule_b298f7706940_47 (e : Evidence) :
    review check_b298f7706940_47 e = .missing ↔ gap check_b298f7706940_47 e :=
  gap_iff check_b298f7706940_47 e
example : tests check_b298f7706940_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十四条（节选）　铁路沿线县级以上人民政府电力主管部门应当按照国家和自治区有关电力设施保护的规定，设立铁路电力设施保护区，
依明示要求办理
-/
def check_2defe9659d0d_34 : Rule := ⟨"铁路沿线县级以上人民政府电力主管部门", .instruction, "按照国家和自治区有关电力设施保护的规定", "设立铁路电力设施保护区"⟩
theorem rule_2defe9659d0d_34 (e : Evidence) :
    review check_2defe9659d0d_34 e = .missing ↔ gap check_2defe9659d0d_34 e :=
  gap_iff check_2defe9659d0d_34 e
example : tests check_2defe9659d0d_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
