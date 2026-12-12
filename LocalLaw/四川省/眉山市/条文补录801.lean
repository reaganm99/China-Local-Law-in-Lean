import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五条（节选）　市、区县人民政府农业农村主管部门负责本行政区域内农村人居环境治理工作的综合协调、组织推动和监督管理。
直接负责事项
-/
def check_e94d9ca5beb4_5 : Rule := ⟨.direct, "市、区县人民政府农业农村主管部门", "本行政区域内农村人居环境治理工作的综合协调、组织推动和监督管理"⟩
theorem rule_e94d9ca5beb4_5 (x : Record) :
    assess check_e94d9ca5beb4_5 x = .missing ↔
      x.inScope check_e94d9ca5beb4_5.office check_e94d9ca5beb4_5.matter = .yes ∧
      allocation check_e94d9ca5beb4_5 x = .yes ∧ x.performed check_e94d9ca5beb4_5.office check_e94d9ca5beb4_5.matter = .no :=
  missing_iff _ _
example : tests check_e94d9ca5beb4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十一条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_6fd0924362eb_11 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_6fd0924362eb_11 (x : Record) :
    assess check_6fd0924362eb_11 x = .missing ↔
      x.inScope check_6fd0924362eb_11.office check_6fd0924362eb_11.matter = .yes ∧
      allocation check_6fd0924362eb_11 x = .yes ∧ x.performed check_6fd0924362eb_11.office check_6fd0924362eb_11.matter = .no :=
  missing_iff _ _
example : tests check_6fd0924362eb_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五条（节选）　市、县人民政府城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_adfa622165bf_5 : Rule := ⟨.direct, "市、县人民政府城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_adfa622165bf_5 (x : Record) :
    assess check_adfa622165bf_5 x = .missing ↔
      x.inScope check_adfa622165bf_5.office check_adfa622165bf_5.matter = .yes ∧
      allocation check_adfa622165bf_5 x = .yes ∧ x.performed check_adfa622165bf_5.office check_adfa622165bf_5.matter = .no :=
  missing_iff _ _
example : tests check_adfa622165bf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六条（节选）　城乡规划委员会负责审议城乡规划政策、城乡规划和重要建设项目规划设计方案等城乡规划制定、实施和修改中的重大事项。
直接负责事项
-/
def check_adfa622165bf_6 : Rule := ⟨.direct, "城乡规划委员会", "审议城乡规划政策、城乡规划和重要建设项目规划设计方案等城乡规划制定、实施和修改中的重大事项"⟩
theorem rule_adfa622165bf_6 (x : Record) :
    assess check_adfa622165bf_6 x = .missing ↔
      x.inScope check_adfa622165bf_6.office check_adfa622165bf_6.matter = .yes ∧
      allocation check_adfa622165bf_6 x = .yes ∧ x.performed check_adfa622165bf_6.office check_adfa622165bf_6.matter = .no :=
  missing_iff _ _
example : tests check_adfa622165bf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十五条（节选）　市、县人民政府城乡规划主管部门负责指导、监督本行政区域内的违法建设查处工作。
直接负责事项
-/
def check_adfa622165bf_55 : Rule := ⟨.direct, "市、县人民政府城乡规划主管部门", "指导、监督本行政区域内的违法建设查处工作"⟩
theorem rule_adfa622165bf_55 (x : Record) :
    assess check_adfa622165bf_55 x = .missing ↔
      x.inScope check_adfa622165bf_55.office check_adfa622165bf_55.matter = .yes ∧
      allocation check_adfa622165bf_55 x = .yes ∧ x.performed check_adfa622165bf_55.office check_adfa622165bf_55.matter = .no :=
  missing_iff _ _
example : tests check_adfa622165bf_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十四条（节选）　城市管理主管部门负责城市建成区内生活垃圾恶臭气体排放的监督管理。
直接负责事项
-/
def check_5ab7482024a3_14 : Rule := ⟨.direct, "城市管理主管部门", "城市建成区内生活垃圾恶臭气体排放的监督管理"⟩
theorem rule_5ab7482024a3_14 (x : Record) :
    assess check_5ab7482024a3_14 x = .missing ↔
      x.inScope check_5ab7482024a3_14.office check_5ab7482024a3_14.matter = .yes ∧
      allocation check_5ab7482024a3_14 x = .yes ∧ x.performed check_5ab7482024a3_14.office check_5ab7482024a3_14.matter = .no :=
  missing_iff _ _
example : tests check_5ab7482024a3_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五条（节选）　市、区县人民政府负责对市容和环境卫生管理工作的组织领导。
直接负责事项
-/
def check_97d3876da6a5_5 : Rule := ⟨.direct, "市、区县人民政府", "对市容和环境卫生管理工作的组织领导"⟩
theorem rule_97d3876da6a5_5 (x : Record) :
    assess check_97d3876da6a5_5 x = .missing ↔
      x.inScope check_97d3876da6a5_5.office check_97d3876da6a5_5.matter = .yes ∧
      allocation check_97d3876da6a5_5 x = .yes ∧ x.performed check_97d3876da6a5_5.office check_97d3876da6a5_5.matter = .no :=
  missing_iff _ _
example : tests check_97d3876da6a5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五条（节选）　市、区县人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_f8d46ccd85fa_5 : Rule := ⟨.direct, "市、区县人民政府住房和城乡建设主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_f8d46ccd85fa_5 (x : Record) :
    assess check_f8d46ccd85fa_5 x = .missing ↔
      x.inScope check_f8d46ccd85fa_5.office check_f8d46ccd85fa_5.matter = .yes ∧
      allocation check_f8d46ccd85fa_5 x = .yes ∧ x.performed check_f8d46ccd85fa_5.office check_f8d46ccd85fa_5.matter = .no :=
  missing_iff _ _
example : tests check_f8d46ccd85fa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第三十八条（节选）　发展改革、经济和信息化、科技、财政等相关部门按照各自职责实施相应监督管理。
职责分工事项
-/
def check_004236776583_38 : Rule := ⟨.allocated, "发展改革、经济和信息化、科技、财政等相关部门", "实施相应监督管理"⟩
theorem rule_004236776583_38 (x : Record) :
    assess check_004236776583_38 x = .missing ↔
      x.inScope check_004236776583_38.office check_004236776583_38.matter = .yes ∧
      allocation check_004236776583_38 x = .yes ∧ x.performed check_004236776583_38.office check_004236776583_38.matter = .no :=
  missing_iff _ _
example : tests check_004236776583_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第五条（节选）　市人民政府生态环境主管部门负责对黑龙滩水库生态环境保护工作实施统一监督管理。
直接负责事项
-/
def check_1b8df62c3d2f_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "对黑龙滩水库生态环境保护工作实施统一监督管理"⟩
theorem rule_1b8df62c3d2f_5 (x : Record) :
    assess check_1b8df62c3d2f_5 x = .missing ↔
      x.inScope check_1b8df62c3d2f_5.office check_1b8df62c3d2f_5.matter = .yes ∧
      allocation check_1b8df62c3d2f_5 x = .yes ∧ x.performed check_1b8df62c3d2f_5.office check_1b8df62c3d2f_5.matter = .no :=
  missing_iff _ _
example : tests check_1b8df62c3d2f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二十五条（节选）　仁寿县人民政府林业、水行政主管部门应当按照各自职责加强黑龙滩水库公益林管护。
职责分工事项
-/
def check_1b8df62c3d2f_25 : Rule := ⟨.allocated, "仁寿县人民政府林业、水行政主管部门", "加强黑龙滩水库公益林管护"⟩
theorem rule_1b8df62c3d2f_25 (x : Record) :
    assess check_1b8df62c3d2f_25 x = .missing ↔
      x.inScope check_1b8df62c3d2f_25.office check_1b8df62c3d2f_25.matter = .yes ∧
      allocation check_1b8df62c3d2f_25 x = .yes ∧ x.performed check_1b8df62c3d2f_25.office check_1b8df62c3d2f_25.matter = .no :=
  missing_iff _ _
example : tests check_1b8df62c3d2f_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
