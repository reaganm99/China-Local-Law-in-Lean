import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
-/
/- 原文节选　第十三条　常务委员会应当编制本届自治州人民代表大会及其常务委员会五年立法规划，并在任期第一年的上半年完成。 -/
def norm_33bf3bc0a0e0_13 : Norm := ⟨"常务委员会", "编制本届自治州人民代表大会及其常务委员会五年立法规划，并在任期第一年的上半年完成", .require⟩
theorem cases_33bf3bc0a0e0_13 : Cases norm_33bf3bc0a0e0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　法规起草单位应当加强与有关专门委员会和常务委员会工作机构的衔接沟通，保证起草工作按时完成。 -/
def norm_33bf3bc0a0e0_19 : Norm := ⟨"法规起草单位", "加强与有关专门委员会和常务委员会工作机构的衔接沟通，保证起草工作按时完成", .require⟩
theorem cases_33bf3bc0a0e0_19 : Cases norm_33bf3bc0a0e0_19 .aligned .opposed := obligation _ _

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
-/
/- 原文节选　第十六条　业主委员会应当接受业主、物业使用人的咨询、投诉，并做好记录，必要时及时向物业服务人、建设单位等反馈。 -/
def norm_964f80f2700f_16 : Norm := ⟨"业主委员会", "接受业主、物业使用人的咨询、投诉，并做好记录，必要时及时向物业服务人、建设单位等反馈", .require⟩
theorem cases_964f80f2700f_16 : Cases norm_964f80f2700f_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　业主委员会应当依据法律法规与业主大会选聘的物业服务人签订物业服务合同。 -/
def norm_964f80f2700f_33 : Norm := ⟨"业主委员会", "依据法律法规与业主大会选聘的物业服务人签订物业服务合同", .require⟩
theorem cases_964f80f2700f_33 : Cases norm_964f80f2700f_33 .aligned .opposed := obligation _ _

end LocalLaw.Duty
