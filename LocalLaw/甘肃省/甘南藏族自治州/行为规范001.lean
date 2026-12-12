import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
-/
/- 原文节选　第十九条　起草单位应当成立由主要负责人参加的法规草案起草小组，落实领导责任和工作人员。 -/
def norm_e170ceb835b4_19 : Norm := ⟨"起草单位", "成立由主要负责人参加的法规草案起草小组，落实领导责任和工作人员", .require⟩
theorem cases_e170ceb835b4_19 : Cases norm_e170ceb835b4_19 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　自治州人民代表大会常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_e170ceb835b4_57 : Norm := ⟨"自治州人民代表大会常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_e170ceb835b4_57 : Cases norm_e170ceb835b4_57 .aligned .opposed := obligation _ _

end LocalLaw.Duty
