import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三条（节选）　编制三苏遗址遗迹保护名录应当征求有关专家和社会公众的意见。
征求职责核对
-/
def check_75ab04cb9e41_3 : Rule := ⟨"编制三苏遗址遗迹保护名录", .procedure, "征求", "有关专家和社会公众的意见"⟩
theorem rule_75ab04cb9e41_3 (e : Evidence) :
    review check_75ab04cb9e41_3 e = .met ↔ fulfilled check_75ab04cb9e41_3 e :=
  met_iff check_75ab04cb9e41_3 e
example : tests check_75ab04cb9e41_3 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十四条（节选）　市、区县人民政府应当组织制定和实施重大文物安全事故的防范和应急预案，
组织职责核对
-/
def check_75ab04cb9e41_24 : Rule := ⟨"市、区县人民政府", .coordination, "组织", "制定和实施重大文物安全事故的防范和应急预案"⟩
theorem rule_75ab04cb9e41_24 (e : Evidence) :
    review check_75ab04cb9e41_24 e = .met ↔ fulfilled check_75ab04cb9e41_24 e :=
  met_iff check_75ab04cb9e41_24 e
example : tests check_75ab04cb9e41_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十七条（节选）　市人民政府应当统筹三苏祠保护区域内的经营业态，
统筹职责核对
-/
def check_75ab04cb9e41_27 : Rule := ⟨"市人民政府", .coordination, "统筹", "三苏祠保护区域内的经营业态"⟩
theorem rule_75ab04cb9e41_27 (e : Evidence) :
    review check_75ab04cb9e41_27 e = .met ↔ fulfilled check_75ab04cb9e41_27 e :=
  met_iff check_75ab04cb9e41_27 e
example : tests check_75ab04cb9e41_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十八条（节选）　市、区县人民政府应当鼓励合理利用三苏遗址遗迹资源发展旅游业。
鼓励职责核对
-/
def check_75ab04cb9e41_28 : Rule := ⟨"市、区县人民政府", .promotion, "鼓励", "合理利用三苏遗址遗迹资源发展旅游业"⟩
theorem rule_75ab04cb9e41_28 (e : Evidence) :
    review check_75ab04cb9e41_28 e = .met ↔ fulfilled check_75ab04cb9e41_28 e :=
  met_iff check_75ab04cb9e41_28 e
example : tests check_75ab04cb9e41_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当推动优化营商环境工作数字化、智慧化转型，
推动职责核对
-/
def check_3d593e3ad18e_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推动", "优化营商环境工作数字化、智慧化转型"⟩
theorem rule_3d593e3ad18e_8 (e : Evidence) :
    review check_3d593e3ad18e_8 e = .met ↔ fulfilled check_3d593e3ad18e_8 e :=
  met_iff check_3d593e3ad18e_8 e
example : tests check_3d593e3ad18e_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十三条（节选）　对政府投资项目应当强化前期储备、优化审批流程、加强过程监督，
加强工作力度核对
-/
def check_3d593e3ad18e_33 : Rule := ⟨"对政府投资项目", .strengthen, "强化", "前期储备、优化审批流程、加强过程监督"⟩
theorem rule_3d593e3ad18e_33 (e : Evidence) :
    review check_3d593e3ad18e_33 e = .met ↔ fulfilled check_3d593e3ad18e_33 e :=
  met_iff check_3d593e3ad18e_33 e
example : tests check_3d593e3ad18e_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十九条（节选）　乡镇人民政府、街道办事处应当推进农村公益性节地生态安葬设施建设；
推进职责核对
-/
def check_e94d9ca5beb4_59 : Rule := ⟨"乡镇人民政府、街道办事处", .promotion, "推进", "农村公益性节地生态安葬设施建设"⟩
theorem rule_e94d9ca5beb4_59 (e : Evidence) :
    review check_e94d9ca5beb4_59 e = .met ↔ fulfilled check_e94d9ca5beb4_59 e :=
  met_iff check_e94d9ca5beb4_59 e
example : tests check_e94d9ca5beb4_59 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六十条（节选）　乡镇人民政府、街道办事处应当引导村（居）民简办宴席，
引导职责核对
-/
def check_e94d9ca5beb4_60 : Rule := ⟨"乡镇人民政府、街道办事处", .promotion, "引导", "村（居）民简办宴席"⟩
theorem rule_e94d9ca5beb4_60 (e : Evidence) :
    review check_e94d9ca5beb4_60 e = .met ↔ fulfilled check_e94d9ca5beb4_60 e :=
  met_iff check_e94d9ca5beb4_60 e
example : tests check_e94d9ca5beb4_60 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六十一条（节选）　区县妇女联合会、精神文明建设工作机构，乡镇人民政府、街道办事处应当鼓励村（居）民积极参与文明村镇、文明单位、文明家庭等群众性精神文明创建评选活动。
鼓励职责核对
-/
def check_e94d9ca5beb4_61 : Rule := ⟨"区县妇女联合会、精神文明建设工作机构，乡镇人民政府、街道办事处", .promotion, "鼓励", "村（居）民积极参与文明村镇、文明单位、文明家庭等群众性精神文明创建评选活动"⟩
theorem rule_e94d9ca5beb4_61 (e : Evidence) :
    review check_e94d9ca5beb4_61 e = .met ↔ fulfilled check_e94d9ca5beb4_61 e :=
  met_iff check_e94d9ca5beb4_61 e
example : tests check_e94d9ca5beb4_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十二条（节选）　市人民代表大会常务委员会法制工作机构研究讨论立法规划草案和年度立法计划草案，应当邀请有关的市人民代表大会专门委员会、市人民政府法制工作机构、有关部门和专家参加，
邀请职责核对
-/
def check_6fd0924362eb_12 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究讨论立法规划草案和年度立法计划草案，", .procedure, "邀请", "有关的市人民代表大会专门委员会、市人民政府法制工作机构、有关部门和专家参加"⟩
theorem rule_6fd0924362eb_12 (e : Evidence) :
    review check_6fd0924362eb_12 e = .met ↔ fulfilled check_6fd0924362eb_12 e :=
  met_iff check_6fd0924362eb_12 e
example : tests check_6fd0924362eb_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十七条（节选）　常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6fd0924362eb_37 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6fd0924362eb_37 (e : Evidence) :
    review check_6fd0924362eb_37 e = .met ↔ fulfilled check_6fd0924362eb_37 e :=
  met_iff check_6fd0924362eb_37 e
example : tests check_6fd0924362eb_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十二条（节选）　有关乡（镇）人民政府、街道办事处应当加强黑龙滩水库农村住房建设施工现场监督管理，
加强工作力度核对
-/
def check_1b8df62c3d2f_12 : Rule := ⟨"有关乡（镇）人民政府、街道办事处", .strengthen, "加强", "黑龙滩水库农村住房建设施工现场监督管理"⟩
theorem rule_1b8df62c3d2f_12 (e : Evidence) :
    review check_1b8df62c3d2f_12 e = .met ↔ fulfilled check_1b8df62c3d2f_12 e :=
  met_iff check_1b8df62c3d2f_12 e
example : tests check_1b8df62c3d2f_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
