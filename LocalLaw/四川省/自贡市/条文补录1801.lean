import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第七条（节选）　市、县级人民政府应当根据本级社会经济发展水平，同步安排历史文化名城保护资金，
根据实际情况办理
-/
def check_336cf44b95eb_7 : Rule := ⟨"市、县级人民政府", .circumstance, "根据本级社会经济发展水平", "同步安排历史文化名城保护资金"⟩
theorem rule_336cf44b95eb_7 (e : Evidence) :
    review check_336cf44b95eb_7 e = .missing ↔ gap check_336cf44b95eb_7 e :=
  gap_iff check_336cf44b95eb_7 e
example : tests check_336cf44b95eb_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第五条（节选）　市、县级承担发改、教育、公安、民政、财政、自然资源、住建、交通、水务、生态环境、市场监管、宗教等职能的相关政府部门，应当按照井盐历史文化保护的要求，履行相应职责。
依明示要求办理
-/
def check_15d61d2c412f_5 : Rule := ⟨"市、县级承担发改、教育、公安、民政、财政、自然资源、住建、交通、水务、生态环境、市场监管、宗教等职能的相关政府部门，", .instruction, "按照井盐历史文化保护的要求", "履行相应职责"⟩
theorem rule_15d61d2c412f_5 (e : Evidence) :
    review check_15d61d2c412f_5 e = .missing ↔ gap check_15d61d2c412f_5 e :=
  gap_iff check_15d61d2c412f_5 e
example : tests check_15d61d2c412f_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十六条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_ae10cae5e257_26 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_ae10cae5e257_26 (e : Evidence) :
    review check_ae10cae5e257_26 e = .missing ↔ gap check_ae10cae5e257_26 e :=
  gap_iff check_ae10cae5e257_26 e
example : tests check_ae10cae5e257_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第四条（节选）　市、县（区）人民政府及其有关部门应当按照全国统一大市场建设要求，落实成渝地区双城经济圈建设战略，
依明示要求办理
-/
def check_998a481e4706_4 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "按照全国统一大市场建设要求", "落实成渝地区双城经济圈建设战略"⟩
theorem rule_998a481e4706_4 (e : Evidence) :
    review check_998a481e4706_4 e = .missing ↔ gap check_998a481e4706_4 e :=
  gap_iff check_998a481e4706_4 e
example : tests check_998a481e4706_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第六条（节选）　乡镇人民政府（街道办事处）应当按照上级人民政府和精神文明建设指导机构要求，做好本辖区文明行为促进工作。
依明示要求办理
-/
def check_268e43b731d9_6 : Rule := ⟨"乡镇人民政府（街道办事处）", .instruction, "按照上级人民政府和精神文明建设指导机构要求", "做好本辖区文明行为促进工作"⟩
theorem rule_268e43b731d9_6 (e : Evidence) :
    review check_268e43b731d9_6 e = .missing ↔ gap check_268e43b731d9_6 e :=
  gap_iff check_268e43b731d9_6 e
example : tests check_268e43b731d9_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
