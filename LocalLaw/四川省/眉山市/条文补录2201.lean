import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十四条（节选）　多个部门对同一市场主体实施的多项检查，由本级人民政府协调，
组织实施主体
-/
def check_3d593e3ad18e_44 : Rule := ⟨"多个部门对同一市场主体实施的多项检查，", "本级人民政府", .organize, "协调", false, false⟩
theorem rule_3d593e3ad18e_44 (e : Evidence) :
    review check_3d593e3ad18e_44 e = .missing ↔ gap check_3d593e3ad18e_44 e :=
  gap_iff check_3d593e3ad18e_44 e
example : tests check_3d593e3ad18e_44 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第三十七条（节选）　拒不改正的，及时向所在地乡镇人民政府、街道办事处报告，由乡镇人民政府、街道办事处报区县人民政府环境卫生主管部门责令改正。
责令改正主体
-/
def check_e94d9ca5beb4_37 : Rule := ⟨"拒不改正的，及时向所在地乡镇人民政府、街道办事处报告，", "乡镇人民政府、街道办事处报区县人民政府环境卫生主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_e94d9ca5beb4_37 (e : Evidence) :
    review check_e94d9ca5beb4_37 e = .missing ↔ gap check_e94d9ca5beb4_37 e :=
  gap_iff check_e94d9ca5beb4_37 e
example : tests check_e94d9ca5beb4_37 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十二条（节选）　报经省人民代表大会常务委员会批准的地方性法规由市人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_6fd0924362eb_52 : Rule := ⟨"报经省人民代表大会常务委员会批准的地方性法规", "市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_6fd0924362eb_52 (e : Evidence) :
    review check_6fd0924362eb_52 e = .missing ↔ gap check_6fd0924362eb_52 e :=
  gap_iff check_6fd0924362eb_52 e
example : tests check_6fd0924362eb_52 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第七条（节选）　本市实行大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责制度，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_5ab7482024a3_7 : Rule := ⟨"本市实行大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责制度，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_5ab7482024a3_7 (e : Evidence) :
    review check_5ab7482024a3_7 e = .missing ↔ gap check_5ab7482024a3_7 e :=
  gap_iff check_5ab7482024a3_7 e
example : tests check_5ab7482024a3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十一条（节选）　尚未开工的建设工程用地，以及已完成施工、尚未办理工程接收手续的建设项目由业主单位负责；
办理管理主体
-/
def check_97d3876da6a5_11 : Rule := ⟨"尚未开工的建设工程用地，以及已完成施工、尚未办理工程接收手续的建设项目", "业主单位", .administer, "负责", false, false⟩
theorem rule_97d3876da6a5_11 (e : Evidence) :
    review check_97d3876da6a5_11 e = .missing ↔ gap check_97d3876da6a5_11 e :=
  gap_iff check_97d3876da6a5_11 e
example : tests check_97d3876da6a5_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十五条（节选）　城市景观照明设置和管理办法由市、区县人民政府制定。
制定编制主体
-/
def check_97d3876da6a5_25 : Rule := ⟨"城市景观照明设置和管理办法", "市、区县人民政府", .prepare, "制定", false, false⟩
theorem rule_97d3876da6a5_25 (e : Evidence) :
    review check_97d3876da6a5_25 e = .missing ↔ gap check_97d3876da6a5_25 e :=
  gap_iff check_97d3876da6a5_25 e
example : tests check_97d3876da6a5_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十四条（节选）　群众健身、娱乐活动管理办法由市、区县人民政府制定。
制定编制主体
-/
def check_97d3876da6a5_34 : Rule := ⟨"群众健身、娱乐活动管理办法", "市、区县人民政府", .prepare, "制定", false, false⟩
theorem rule_97d3876da6a5_34 (e : Evidence) :
    review check_97d3876da6a5_34 e = .missing ↔ gap check_97d3876da6a5_34 e :=
  gap_iff check_97d3876da6a5_34 e
example : tests check_97d3876da6a5_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第七条（节选）　专项补偿具体办法由市、区县人民政府另行制定。
制定编制主体
-/
def check_004236776583_7 : Rule := ⟨"专项补偿具体办法", "市、区县人民政府", .prepare, "制定", false, true⟩
theorem rule_004236776583_7 (e : Evidence) :
    review check_004236776583_7 e = .missing ↔ gap check_004236776583_7 e :=
  gap_iff check_004236776583_7 e
example : tests check_004236776583_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
