import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十八条（节选）　市和铁西、大东等区、县（市）人民政府应当依法加强对工业历史文化遗产的普查、认定、记录和研究，
行动合法性核对
-/
def check_cdd50cb917f6_28 : Rule := ⟨"市和铁西、大东等区、县（市）人民政府", .lawful, "依法", "加强对工业历史文化遗产的普查、认定、记录和研究"⟩
theorem rule_cdd50cb917f6_28 (e : Evidence) :
    review check_cdd50cb917f6_28 e = .met ↔ fulfilled check_cdd50cb917f6_28 e :=
  met_iff check_cdd50cb917f6_28 e
example : tests check_cdd50cb917f6_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十九条（节选）　学校应当合理安排学生的作业量，
办理程度核对
-/
def check_2f77d31f0e78_19 : Rule := ⟨"学校", .quality, "合理", "安排学生的作业量"⟩
theorem rule_2f77d31f0e78_19 (e : Evidence) :
    review check_2f77d31f0e78_19 e = .met ↔ fulfilled check_2f77d31f0e78_19 e :=
  met_iff check_2f77d31f0e78_19 e
example : tests check_2f77d31f0e78_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十一条（节选）　管理中心应当依法接受审计部门的审计监督。
行动合法性核对
-/
def check_6ea5e7686920_31 : Rule := ⟨"管理中心", .lawful, "依法", "接受审计部门的审计监督"⟩
theorem rule_6ea5e7686920_31 (e : Evidence) :
    review check_6ea5e7686920_31 e = .met ↔ fulfilled check_6ea5e7686920_31 e :=
  met_iff check_6ea5e7686920_31 e
example : tests check_6ea5e7686920_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十五条（节选）　常务委员会法制工作机构编制立法规划和年度立法计划时，应当认真研究代表的议案和建议，
办理程度核对
-/
def check_cbc36c1f145c_15 : Rule := ⟨"常务委员会法制工作机构编制立法规划和年度立法计划时，", .quality, "认真", "研究代表的议案和建议"⟩
theorem rule_cbc36c1f145c_15 (e : Evidence) :
    review check_cbc36c1f145c_15 e = .met ↔ fulfilled check_cbc36c1f145c_15 e :=
  met_iff check_cbc36c1f145c_15 e
example : tests check_cbc36c1f145c_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十八条（节选）　有关的专门委员会、常务委员会法制工作机构应当提前参与地方性法规草案起草工作；
行动时效性核对
-/
def check_cbc36c1f145c_18 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与地方性法规草案起草工作"⟩
theorem rule_cbc36c1f145c_18 (e : Evidence) :
    review check_cbc36c1f145c_18 e = .met ↔ fulfilled check_cbc36c1f145c_18 e :=
  met_iff check_cbc36c1f145c_18 e
example : tests check_cbc36c1f145c_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十二条（节选）　乡镇、街道[劳动就业社会保障服务中心(所)]{.mark}应当依法设立劳动争议调解中心。
行动合法性核对
-/
def check_e4657d5ccd5d_12 : Rule := ⟨"乡镇、街道[劳动就业社会保障服务中心(所)]{.mark}", .lawful, "依法", "设立劳动争议调解中心"⟩
theorem rule_e4657d5ccd5d_12 (e : Evidence) :
    review check_e4657d5ccd5d_12 e = .met ↔ fulfilled check_e4657d5ccd5d_12 e :=
  met_iff check_e4657d5ccd5d_12 e
example : tests check_e4657d5ccd5d_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十五条（节选）　地铁工程建设项目的勘察、设计、施工、监理等，应当依法执行相关技术标准和规范，
行动合法性核对
-/
def check_7cf88e5d32b3_15 : Rule := ⟨"地铁工程建设项目的勘察、设计、施工、监理等，", .lawful, "依法", "执行相关技术标准和规范"⟩
theorem rule_7cf88e5d32b3_15 (e : Evidence) :
    review check_7cf88e5d32b3_15 e = .met ↔ fulfilled check_7cf88e5d32b3_15 e :=
  met_iff check_7cf88e5d32b3_15 e
example : tests check_7cf88e5d32b3_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十二条（节选）　实施城乡规划应当优先安排城乡基础设施，
行动优先性核对
-/
def check_3b41a35a9a30_12 : Rule := ⟨"实施城乡规划", .priority, "优先", "安排城乡基础设施"⟩
theorem rule_3b41a35a9a30_12 (e : Evidence) :
    review check_3b41a35a9a30_12 e = .met ↔ fulfilled check_3b41a35a9a30_12 e :=
  met_iff check_3b41a35a9a30_12 e
example : tests check_3b41a35a9a30_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十三条（节选）　城市新区的建设应当合理安排各类规划建设用地，
办理程度核对
-/
def check_3b41a35a9a30_13 : Rule := ⟨"城市新区的建设", .quality, "合理", "安排各类规划建设用地"⟩
theorem rule_3b41a35a9a30_13 (e : Evidence) :
    review check_3b41a35a9a30_13 e = .met ↔ fulfilled check_3b41a35a9a30_13 e :=
  met_iff check_3b41a35a9a30_13 e
example : tests check_3b41a35a9a30_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十一条（节选）　城乡规划主管部门应当认真听取社会和公众提出的合理意见和要求，
办理程度核对
-/
def check_3b41a35a9a30_21 : Rule := ⟨"城乡规划主管部门", .quality, "认真", "听取社会和公众提出的合理意见和要求"⟩
theorem rule_3b41a35a9a30_21 (e : Evidence) :
    review check_3b41a35a9a30_21 e = .met ↔ fulfilled check_3b41a35a9a30_21 e :=
  met_iff check_3b41a35a9a30_21 e
example : tests check_3b41a35a9a30_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十一条（节选）　市和区、县（市）人民政府及其城乡规划主管部门应当依法对城乡规划的编制、审批、实施、修改和相关建设活动进行监督检查。
行动合法性核对
-/
def check_3b41a35a9a30_31 : Rule := ⟨"市和区、县（市）人民政府及其城乡规划主管部门", .lawful, "依法", "对城乡规划的编制、审批、实施、修改和相关建设活动进行监督检查"⟩
theorem rule_3b41a35a9a30_31 (e : Evidence) :
    review check_3b41a35a9a30_31 e = .met ↔ fulfilled check_3b41a35a9a30_31 e :=
  met_iff check_3b41a35a9a30_31 e
example : tests check_3b41a35a9a30_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十一条（节选）　新建居民住宅及商业用房的城市公共供水设施应当按照一户一表、计量出户的要求进行设计和建设，
行动与明示依据核对
-/
def check_f2d8f4d6441a_11 : Rule := ⟨"新建居民住宅及商业用房的城市公共供水设施", .reference, "按照一户一表、计量出户的要求", "进行设计和建设"⟩
theorem rule_f2d8f4d6441a_11 (e : Evidence) :
    review check_f2d8f4d6441a_11 e = .met ↔ fulfilled check_f2d8f4d6441a_11 e :=
  met_iff check_f2d8f4d6441a_11 e
example : tests check_f2d8f4d6441a_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六条（节选）　市和区、县（市）人民政府应当积极推进市容和环境卫生事业的改革，
办理程度核对
-/
def check_2f130a0cf90e_6 : Rule := ⟨"市和区、县（市）人民政府", .quality, "积极", "推进市容和环境卫生事业的改革"⟩
theorem rule_2f130a0cf90e_6 (e : Evidence) :
    review check_2f130a0cf90e_6 e = .met ↔ fulfilled check_2f130a0cf90e_6 e :=
  met_iff check_2f130a0cf90e_6 e
example : tests check_2f130a0cf90e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十三条（节选）　市城建档案馆和区、县（市）城建档案馆（室）应当积极推进电子城建档案管理信息系统建设，
办理程度核对
-/
def check_0567c9cbefc0_33 : Rule := ⟨"市城建档案馆和区、县（市）城建档案馆（室）", .quality, "积极", "推进电子城建档案管理信息系统建设"⟩
theorem rule_0567c9cbefc0_33 (e : Evidence) :
    review check_0567c9cbefc0_33 e = .met ↔ fulfilled check_0567c9cbefc0_33 e :=
  met_iff check_0567c9cbefc0_33 e
example : tests check_0567c9cbefc0_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十六条（节选）　城市社区治理应当充分发挥基层党组织的领导作用、基层政府的主导作用、居民委员会的基础作用、社会力量的协同作用，
办理程度核对
-/
def check_d4a0d6f40023_16 : Rule := ⟨"城市社区治理", .quality, "充分", "发挥基层党组织的领导作用、基层政府的主导作用、居民委员会的基础作用、社会力量的协同作用"⟩
theorem rule_d4a0d6f40023_16 (e : Evidence) :
    review check_d4a0d6f40023_16 e = .met ↔ fulfilled check_d4a0d6f40023_16 e :=
  met_iff check_d4a0d6f40023_16 e
example : tests check_d4a0d6f40023_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十条（节选）　承担城市道路养护、维修的单位，应当严格执行城市道路养护、维修技术规范，
办理程度核对
-/
def check_986a460e49dd_20 : Rule := ⟨"承担城市道路养护、维修的单位，", .quality, "严格", "执行城市道路养护、维修技术规范"⟩
theorem rule_986a460e49dd_20 (e : Evidence) :
    review check_986a460e49dd_20 e = .met ↔ fulfilled check_986a460e49dd_20 e :=
  met_iff check_986a460e49dd_20 e
example : tests check_986a460e49dd_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当合理确定幼儿园教职工与在园儿童的比例，
办理程度核对
-/
def check_7cc8d1f1f843_22 : Rule := ⟨"市和区、县（市）人民政府", .quality, "合理", "确定幼儿园教职工与在园儿童的比例"⟩
theorem rule_7cc8d1f1f843_22 (e : Evidence) :
    review check_7cc8d1f1f843_22 e = .met ↔ fulfilled check_7cc8d1f1f843_22 e :=
  met_iff check_7cc8d1f1f843_22 e
example : tests check_7cc8d1f1f843_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十五条（节选）　学前教育经费的使用，应当依法接受审计部门的审计。
行动合法性核对
-/
def check_7cc8d1f1f843_25 : Rule := ⟨"学前教育经费的使用，", .lawful, "依法", "接受审计部门的审计"⟩
theorem rule_7cc8d1f1f843_25 (e : Evidence) :
    review check_7cc8d1f1f843_25 e = .met ↔ fulfilled check_7cc8d1f1f843_25 e :=
  met_iff check_7cc8d1f1f843_25 e
example : tests check_7cc8d1f1f843_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第六条（节选）　发展和改革、财政、人力资源和社会保障、城乡建设、自然资源、房产、文化旅游广电、卫生健康、市场监督、医疗保障等主管部门，应当按照各自职责做好居家养老服务工作。
行动与明示依据核对
-/
def check_cc39fc899056_6 : Rule := ⟨"发展和改革、财政、人力资源和社会保障、城乡建设、自然资源、房产、文化旅游广电、卫生健康、市场监督、医疗保障等主管部门，", .reference, "按照各自职责", "做好居家养老服务工作"⟩
theorem rule_cc39fc899056_6 (e : Evidence) :
    review check_cc39fc899056_6 e = .met ↔ fulfilled check_cc39fc899056_6 e :=
  met_iff check_cc39fc899056_6 e
example : tests check_cc39fc899056_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十条（节选）　市和区、县（市）人力资源和社会保障主管部门应当逐步完善居家养老服务专业人才的评价和激励机制。
办理程度核对
-/
def check_cc39fc899056_20 : Rule := ⟨"市和区、县（市）人力资源和社会保障主管部门", .quality, "逐步", "完善居家养老服务专业人才的评价和激励机制"⟩
theorem rule_cc39fc899056_20 (e : Evidence) :
    review check_cc39fc899056_20 e = .met ↔ fulfilled check_cc39fc899056_20 e :=
  met_iff check_cc39fc899056_20 e
example : tests check_cc39fc899056_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十八条（节选）　市和区、县（市）人民政府应当逐步建立健全志愿服务组织孵化培育机制，
办理程度核对
-/
def check_f4a13763b3db_18 : Rule := ⟨"市和区、县（市）人民政府", .quality, "逐步", "建立健全志愿服务组织孵化培育机制"⟩
theorem rule_f4a13763b3db_18 (e : Evidence) :
    review check_f4a13763b3db_18 e = .met ↔ fulfilled check_f4a13763b3db_18 e :=
  met_iff check_f4a13763b3db_18 e
example : tests check_f4a13763b3db_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第九条（节选）　政务数据资源共享开放工作应当依法接受监督。
行动合法性核对
-/
def check_b0fc2a046ba2_9 : Rule := ⟨"政务数据资源共享开放工作", .lawful, "依法", "接受监督"⟩
theorem rule_b0fc2a046ba2_9 (e : Evidence) :
    review check_b0fc2a046ba2_9 e = .met ↔ fulfilled check_b0fc2a046ba2_9 e :=
  met_iff check_b0fc2a046ba2_9 e
example : tests check_b0fc2a046ba2_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十二条（节选）　政务部门应当按照法定职责对本部门的政务数据资源进行梳理，
行动与明示依据核对
-/
def check_b0fc2a046ba2_12 : Rule := ⟨"政务部门", .reference, "按照法定职责", "对本部门的政务数据资源进行梳理"⟩
theorem rule_b0fc2a046ba2_12 (e : Evidence) :
    review check_b0fc2a046ba2_12 e = .met ↔ fulfilled check_b0fc2a046ba2_12 e :=
  met_iff check_b0fc2a046ba2_12 e
example : tests check_b0fc2a046ba2_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十一条（节选）　市和区、县（市）工业和信息化等有关主管部门应当积极推进人工智能、云计算、区块链等新技术基础设施建设，
办理程度核对
-/
def check_290cf068bc0e_11 : Rule := ⟨"市和区、县（市）工业和信息化等有关主管部门", .quality, "积极", "推进人工智能、云计算、区块链等新技术基础设施建设"⟩
theorem rule_290cf068bc0e_11 (e : Evidence) :
    review check_290cf068bc0e_11 e = .met ↔ fulfilled check_290cf068bc0e_11 e :=
  met_iff check_290cf068bc0e_11 e
example : tests check_290cf068bc0e_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十三条（节选）　市和区、县（市）、乡（镇）人民政府应当科学开展造林绿化工作，
办理程度核对
-/
def check_ea5a2d1917e1_13 : Rule := ⟨"市和区、县（市）、乡（镇）人民政府", .quality, "科学", "开展造林绿化工作"⟩
theorem rule_ea5a2d1917e1_13 (e : Evidence) :
    review check_ea5a2d1917e1_13 e = .met ↔ fulfilled check_ea5a2d1917e1_13 e :=
  met_iff check_ea5a2d1917e1_13 e
example : tests check_ea5a2d1917e1_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十七条（节选）　供热单位与用热户应当依法签订供热用热合同。
行动合法性核对
-/
def check_8bc4ec1029c8_27 : Rule := ⟨"供热单位与用热户", .lawful, "依法", "签订供热用热合同"⟩
theorem rule_8bc4ec1029c8_27 (e : Evidence) :
    review check_8bc4ec1029c8_27 e = .met ↔ fulfilled check_8bc4ec1029c8_27 e :=
  met_iff check_8bc4ec1029c8_27 e
example : tests check_8bc4ec1029c8_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十九条（节选）　水务、城乡建设、城市管理行政执法主管部门应当按照各自职责加强市政排水防涝设施的建设与改造，
行动与明示依据核对
-/
def check_2fdd046dfc54_19 : Rule := ⟨"水务、城乡建设、城市管理行政执法主管部门", .reference, "按照各自职责", "加强市政排水防涝设施的建设与改造"⟩
theorem rule_2fdd046dfc54_19 (e : Evidence) :
    review check_2fdd046dfc54_19 e = .met ↔ fulfilled check_2fdd046dfc54_19 e :=
  met_iff check_2fdd046dfc54_19 e
example : tests check_2fdd046dfc54_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十一条（节选）　农业农村、自然资源主管部门应当按照各自职责加强对种植业、林业、畜牧业、渔业、农机安全生产的指导，
行动与明示依据核对
-/
def check_2fdd046dfc54_21 : Rule := ⟨"农业农村、自然资源主管部门", .reference, "按照各自职责", "加强对种植业、林业、畜牧业、渔业、农机安全生产的指导"⟩
theorem rule_2fdd046dfc54_21 (e : Evidence) :
    review check_2fdd046dfc54_21 e = .met ↔ fulfilled check_2fdd046dfc54_21 e :=
  met_iff check_2fdd046dfc54_21 e
example : tests check_2fdd046dfc54_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十八条（节选）　市和区、县（市）人民政府应当按照管理权限对一般湿地采取建立湿地公园、湿地保护小区等方式进行保护。
行动与明示依据核对
-/
def check_72b2a6ac4a80_18 : Rule := ⟨"市和区、县（市）人民政府", .reference, "按照管理权限", "对一般湿地采取建立湿地公园、湿地保护小区等方式进行保护"⟩
theorem rule_72b2a6ac4a80_18 (e : Evidence) :
    review check_72b2a6ac4a80_18 e = .met ↔ fulfilled check_72b2a6ac4a80_18 e :=
  met_iff check_72b2a6ac4a80_18 e
example : tests check_72b2a6ac4a80_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十三条（节选）　物业管理区域内的业主，应当依法交纳住宅专项维修资金。
行动合法性核对
-/
def check_81d0ef21968e_43 : Rule := ⟨"物业管理区域内的业主，", .lawful, "依法", "交纳住宅专项维修资金"⟩
theorem rule_81d0ef21968e_43 (e : Evidence) :
    review check_81d0ef21968e_43 e = .met ↔ fulfilled check_81d0ef21968e_43 e :=
  met_iff check_81d0ef21968e_43 e
example : tests check_81d0ef21968e_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十三条（节选）　市和区、县（市）城乡建设主管部门应当依法对电梯安装的依附设施和土建工程质量进行监督管理。
行动合法性核对
-/
def check_14b30ad9922a_33 : Rule := ⟨"市和区、县（市）城乡建设主管部门", .lawful, "依法", "对电梯安装的依附设施和土建工程质量进行监督管理"⟩
theorem rule_14b30ad9922a_33 (e : Evidence) :
    review check_14b30ad9922a_33 e = .met ↔ fulfilled check_14b30ad9922a_33 e :=
  met_iff check_14b30ad9922a_33 e
example : tests check_14b30ad9922a_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第九条（节选）　耕地使用者应当合理使用耕地，
办理程度核对
-/
def check_cc8bf1ee6755_9 : Rule := ⟨"耕地使用者", .quality, "合理", "使用耕地"⟩
theorem rule_cc8bf1ee6755_9 (e : Evidence) :
    review check_cc8bf1ee6755_9 e = .met ↔ fulfilled check_cc8bf1ee6755_9 e :=
  met_iff check_cc8bf1ee6755_9 e
example : tests check_cc8bf1ee6755_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第九条（节选）　院前医疗急救网络应当按照国家标准配置救护车。
行动与明示依据核对
-/
def check_12142d42b192_9 : Rule := ⟨"院前医疗急救网络", .reference, "按照国家标准", "配置救护车"⟩
theorem rule_12142d42b192_9 (e : Evidence) :
    review check_12142d42b192_9 e = .met ↔ fulfilled check_12142d42b192_9 e :=
  met_iff check_12142d42b192_9 e
example : tests check_12142d42b192_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
