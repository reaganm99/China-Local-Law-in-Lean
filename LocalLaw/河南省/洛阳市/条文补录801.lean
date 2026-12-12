import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十七条（节选）　文物行政管理部门负责检查、监督和指导。
直接负责事项
-/
def check_12c9344db151_17 : Rule := ⟨.direct, "文物行政管理部门", "检查、监督和指导"⟩
theorem rule_12c9344db151_17 (x : Record) :
    assess check_12c9344db151_17 x = .missing ↔
      x.inScope check_12c9344db151_17.office check_12c9344db151_17.matter = .yes ∧
      allocation check_12c9344db151_17 x = .yes ∧ x.performed check_12c9344db151_17.office check_12c9344db151_17.matter = .no :=
  missing_iff _ _
example : tests check_12c9344db151_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第五条（节选）　其他相关行政管理部门在各自职责范围内，共同做好专利促进和保护工作。
职责分工事项
-/
def check_a1bbd7e17e95_5 : Rule := ⟨.allocated, "其他相关行政管理部门", "共同做好专利促进和保护工作"⟩
theorem rule_a1bbd7e17e95_5 (x : Record) :
    assess check_a1bbd7e17e95_5 x = .missing ↔
      x.inScope check_a1bbd7e17e95_5.office check_a1bbd7e17e95_5.matter = .yes ∧
      allocation check_a1bbd7e17e95_5 x = .yes ∧ x.performed check_a1bbd7e17e95_5.office check_a1bbd7e17e95_5.matter = .no :=
  missing_iff _ _
example : tests check_a1bbd7e17e95_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第四条（节选）　市、县（市、区）教育行政部门负责协调、指导、监督和检查学校伤害事故的预防和处理工作。
直接负责事项
-/
def check_86f0be16c33f_4 : Rule := ⟨.direct, "市、县（市、区）教育行政部门", "协调、指导、监督和检查学校伤害事故的预防和处理工作"⟩
theorem rule_86f0be16c33f_4 (x : Record) :
    assess check_86f0be16c33f_4 x = .missing ↔
      x.inScope check_86f0be16c33f_4.office check_86f0be16c33f_4.matter = .yes ∧
      allocation check_86f0be16c33f_4 x = .yes ∧ x.performed check_86f0be16c33f_4.office check_86f0be16c33f_4.matter = .no :=
  missing_iff _ _
example : tests check_86f0be16c33f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第五条（节选）　市、偃师区人民政府发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、水利、农业农村、文广旅等部门在各自职责范围内，做好二里头遗址保护工作。
职责分工事项
-/
def check_025ef944d995_5 : Rule := ⟨.allocated, "市、偃师区人民政府发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、水利、农业农村、文广旅等部门", "做好二里头遗址保护工作"⟩
theorem rule_025ef944d995_5 (x : Record) :
    assess check_025ef944d995_5 x = .missing ↔
      x.inScope check_025ef944d995_5.office check_025ef944d995_5.matter = .yes ∧
      allocation check_025ef944d995_5 x = .yes ∧ x.performed check_025ef944d995_5.office check_025ef944d995_5.matter = .no :=
  missing_iff _ _
example : tests check_025ef944d995_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第五条（节选）　生态环境主管部门负责伊洛河流域水污染防治等生态环境保护的监督管理工作。
直接负责事项
-/
def check_935c4c01bb83_5 : Rule := ⟨.direct, "生态环境主管部门", "伊洛河流域水污染防治等生态环境保护的监督管理工作"⟩
theorem rule_935c4c01bb83_5 (x : Record) :
    assess check_935c4c01bb83_5 x = .missing ↔
      x.inScope check_935c4c01bb83_5.office check_935c4c01bb83_5.matter = .yes ∧
      allocation check_935c4c01bb83_5 x = .yes ∧ x.performed check_935c4c01bb83_5.office check_935c4c01bb83_5.matter = .no :=
  missing_iff _ _
example : tests check_935c4c01bb83_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十七条（节选）　街道办事处、乡镇人民政府负责组织、协调小区内卫生、绿化、治安、消防安全、维修维护等基本物业服务管理。
直接负责事项
-/
def check_f5f9713e0230_47 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "组织、协调小区内卫生、绿化、治安、消防安全、维修维护等基本物业服务管理"⟩
theorem rule_f5f9713e0230_47 (x : Record) :
    assess check_f5f9713e0230_47 x = .missing ↔
      x.inScope check_f5f9713e0230_47.office check_f5f9713e0230_47.matter = .yes ∧
      allocation check_f5f9713e0230_47 x = .yes ∧ x.performed check_f5f9713e0230_47.office check_f5f9713e0230_47.matter = .no :=
  missing_iff _ _
example : tests check_f5f9713e0230_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第六条（节选）　城市管理部门负责停车管理的统筹、协调、监督、指导等工作。
直接负责事项
-/
def check_baf0b35fe86c_6 : Rule := ⟨.direct, "城市管理部门", "停车管理的统筹、协调、监督、指导等工作"⟩
theorem rule_baf0b35fe86c_6 (x : Record) :
    assess check_baf0b35fe86c_6 x = .missing ↔
      x.inScope check_baf0b35fe86c_6.office check_baf0b35fe86c_6.matter = .yes ∧
      allocation check_baf0b35fe86c_6 x = .yes ∧ x.performed check_baf0b35fe86c_6.office check_baf0b35fe86c_6.matter = .no :=
  missing_iff _ _
example : tests check_baf0b35fe86c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第二十七条（节选）　公安机关交通管理部门负责主干道违法停放行为的查处。
直接负责事项
-/
def check_baf0b35fe86c_27 : Rule := ⟨.direct, "公安机关交通管理部门", "主干道违法停放行为的查处"⟩
theorem rule_baf0b35fe86c_27 (x : Record) :
    assess check_baf0b35fe86c_27 x = .missing ↔
      x.inScope check_baf0b35fe86c_27.office check_baf0b35fe86c_27.matter = .yes ∧
      allocation check_baf0b35fe86c_27 x = .yes ∧ x.performed check_baf0b35fe86c_27.office check_baf0b35fe86c_27.matter = .no :=
  missing_iff _ _
example : tests check_baf0b35fe86c_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第六条（节选）　市、县（区）人民政府公园和广场主管部门负责城市公园和广场的保护管理工作。
直接负责事项
-/
def check_9884e0b93c7b_6 : Rule := ⟨.direct, "市、县（区）人民政府公园和广场主管部门", "城市公园和广场的保护管理工作"⟩
theorem rule_9884e0b93c7b_6 (x : Record) :
    assess check_9884e0b93c7b_6 x = .missing ↔
      x.inScope check_9884e0b93c7b_6.office check_9884e0b93c7b_6.matter = .yes ∧
      allocation check_9884e0b93c7b_6 x = .yes ∧ x.performed check_9884e0b93c7b_6.office check_9884e0b93c7b_6.matter = .no :=
  missing_iff _ _
example : tests check_9884e0b93c7b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十二条（节选）　乡镇人民政府负责其自建公园的管理工作。
直接负责事项
-/
def check_9884e0b93c7b_12 : Rule := ⟨.direct, "乡镇人民政府", "其自建公园的管理工作"⟩
theorem rule_9884e0b93c7b_12 (x : Record) :
    assess check_9884e0b93c7b_12 x = .missing ↔
      x.inScope check_9884e0b93c7b_12.office check_9884e0b93c7b_12.matter = .yes ∧
      allocation check_9884e0b93c7b_12 x = .yes ∧ x.performed check_9884e0b93c7b_12.office check_9884e0b93c7b_12.matter = .no :=
  missing_iff _ _
example : tests check_9884e0b93c7b_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第五条（节选）　市文物主管部门负责关林保护、传承、利用的监督管理。
直接负责事项
-/
def check_d1fe0527a545_5 : Rule := ⟨.direct, "市文物主管部门", "关林保护、传承、利用的监督管理"⟩
theorem rule_d1fe0527a545_5 (x : Record) :
    assess check_d1fe0527a545_5 x = .missing ↔
      x.inScope check_d1fe0527a545_5.office check_d1fe0527a545_5.matter = .yes ∧
      allocation check_d1fe0527a545_5 x = .yes ∧ x.performed check_d1fe0527a545_5.office check_d1fe0527a545_5.matter = .no :=
  missing_iff _ _
example : tests check_d1fe0527a545_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第六条（节选）　文物主管部门负责历史文化名城保护涉及的文物保护与管理工作。
直接负责事项
-/
def check_1729a8f7a203_6 : Rule := ⟨.direct, "文物主管部门", "历史文化名城保护涉及的文物保护与管理工作"⟩
theorem rule_1729a8f7a203_6 (x : Record) :
    assess check_1729a8f7a203_6 x = .missing ↔
      x.inScope check_1729a8f7a203_6.office check_1729a8f7a203_6.matter = .yes ∧
      allocation check_1729a8f7a203_6 x = .yes ∧ x.performed check_1729a8f7a203_6.office check_1729a8f7a203_6.matter = .no :=
  missing_iff _ _
example : tests check_1729a8f7a203_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十七条（节选）　市人民政府负责组织编制历史文化名城保护规划。
直接负责事项
-/
def check_1729a8f7a203_17 : Rule := ⟨.direct, "市人民政府", "组织编制历史文化名城保护规划"⟩
theorem rule_1729a8f7a203_17 (x : Record) :
    assess check_1729a8f7a203_17 x = .missing ↔
      x.inScope check_1729a8f7a203_17.office check_1729a8f7a203_17.matter = .yes ∧
      allocation check_1729a8f7a203_17 x = .yes ∧ x.performed check_1729a8f7a203_17.office check_1729a8f7a203_17.matter = .no :=
  missing_iff _ _
example : tests check_1729a8f7a203_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第六条（节选）　林业行政管理部门负责城市规划区以外的古树名木保护管理工作；
直接负责事项
-/
def check_e841f9f58b3b_6 : Rule := ⟨.direct, "林业行政管理部门", "城市规划区以外的古树名木保护管理工作"⟩
theorem rule_e841f9f58b3b_6 (x : Record) :
    assess check_e841f9f58b3b_6 x = .missing ↔
      x.inScope check_e841f9f58b3b_6.office check_e841f9f58b3b_6.matter = .yes ∧
      allocation check_e841f9f58b3b_6 x = .yes ∧ x.performed check_e841f9f58b3b_6.office check_e841f9f58b3b_6.matter = .no :=
  missing_iff _ _
example : tests check_e841f9f58b3b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五条（节选）　市城乡规划主管部门负责本市的城乡规划管理工作。
直接负责事项
-/
def check_a3a759068a4b_5 : Rule := ⟨.direct, "市城乡规划主管部门", "本市的城乡规划管理工作"⟩
theorem rule_a3a759068a4b_5 (x : Record) :
    assess check_a3a759068a4b_5 x = .missing ↔
      x.inScope check_a3a759068a4b_5.office check_a3a759068a4b_5.matter = .yes ∧
      allocation check_a3a759068a4b_5 x = .yes ∧ x.performed check_a3a759068a4b_5.office check_a3a759068a4b_5.matter = .no :=
  missing_iff _ _
example : tests check_a3a759068a4b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第六条（节选）　发展和改革、规划、住房和城乡建设、国土资源、财政、公安、园林、工商、税务、价格等行政主管部门应当在各自职责范围内，共同做好城市公共交通管理工作。
职责分工事项
-/
def check_f26ccb379476_6 : Rule := ⟨.allocated, "发展和改革、规划、住房和城乡建设、国土资源、财政、公安、园林、工商、税务、价格等行政主管部门", "共同做好城市公共交通管理工作"⟩
theorem rule_f26ccb379476_6 (x : Record) :
    assess check_f26ccb379476_6 x = .missing ↔
      x.inScope check_f26ccb379476_6.office check_f26ccb379476_6.matter = .yes ∧
      allocation check_f26ccb379476_6 x = .yes ∧ x.performed check_f26ccb379476_6.office check_f26ccb379476_6.matter = .no :=
  missing_iff _ _
example : tests check_f26ccb379476_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十条（节选）　区、县市容环境卫生行政主管部门负责城市道路、桥梁、地下通道等城市公共区域的市容和环境卫生；
直接负责事项
-/
def check_093afb1bf54f_10 : Rule := ⟨.direct, "区、县市容环境卫生行政主管部门", "城市道路、桥梁、地下通道等城市公共区域的市容和环境卫生"⟩
theorem rule_093afb1bf54f_10 (x : Record) :
    assess check_093afb1bf54f_10 x = .missing ↔
      x.inScope check_093afb1bf54f_10.office check_093afb1bf54f_10.matter = .yes ∧
      allocation check_093afb1bf54f_10 x = .yes ∧ x.performed check_093afb1bf54f_10.office check_093afb1bf54f_10.matter = .no :=
  missing_iff _ _
example : tests check_093afb1bf54f_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三条（节选）　市城市绿化行政主管部门负责本市城市规划区的绿化工作。
直接负责事项
-/
def check_c00ed16539d1_3 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市城市规划区的绿化工作"⟩
theorem rule_c00ed16539d1_3 (x : Record) :
    assess check_c00ed16539d1_3 x = .missing ↔
      x.inScope check_c00ed16539d1_3.office check_c00ed16539d1_3.matter = .yes ∧
      allocation check_c00ed16539d1_3 x = .yes ∧ x.performed check_c00ed16539d1_3.office check_c00ed16539d1_3.matter = .no :=
  missing_iff _ _
example : tests check_c00ed16539d1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第四条（节选）　市发展改革行政主管部门负责政府投资项目规划和年度投资计划的编制、项目审批等综合管理。
直接负责事项
-/
def check_7af87f512e5e_4 : Rule := ⟨.direct, "市发展改革行政主管部门", "政府投资项目规划和年度投资计划的编制、项目审批等综合管理"⟩
theorem rule_7af87f512e5e_4 (x : Record) :
    assess check_7af87f512e5e_4 x = .missing ↔
      x.inScope check_7af87f512e5e_4.office check_7af87f512e5e_4.matter = .yes ∧
      allocation check_7af87f512e5e_4 x = .yes ∧ x.performed check_7af87f512e5e_4.office check_7af87f512e5e_4.matter = .no :=
  missing_iff _ _
example : tests check_7af87f512e5e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十八条（节选）　市财政部门负责对政府投资项目的预算执行情况和政府采购政策执行情况实施监督。
直接负责事项
-/
def check_7af87f512e5e_28 : Rule := ⟨.direct, "市财政部门", "对政府投资项目的预算执行情况和政府采购政策执行情况实施监督"⟩
theorem rule_7af87f512e5e_28 (x : Record) :
    assess check_7af87f512e5e_28 x = .missing ↔
      x.inScope check_7af87f512e5e_28.office check_7af87f512e5e_28.matter = .yes ∧
      allocation check_7af87f512e5e_28 x = .yes ∧ x.performed check_7af87f512e5e_28.office check_7af87f512e5e_28.matter = .no :=
  missing_iff _ _
example : tests check_7af87f512e5e_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第四条（节选）　市、县（市、区）人民政府旅游主管部门负责本行政区域内旅游业的综合协调、公共服务、监督管理和指导工作。
直接负责事项
-/
def check_e01f23aefe45_4 : Rule := ⟨.direct, "市、县（市、区）人民政府旅游主管部门", "本行政区域内旅游业的综合协调、公共服务、监督管理和指导工作"⟩
theorem rule_e01f23aefe45_4 (x : Record) :
    assess check_e01f23aefe45_4 x = .missing ↔
      x.inScope check_e01f23aefe45_4.office check_e01f23aefe45_4.matter = .yes ∧
      allocation check_e01f23aefe45_4 x = .yes ∧ x.performed check_e01f23aefe45_4.office check_e01f23aefe45_4.matter = .no :=
  missing_iff _ _
example : tests check_e01f23aefe45_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第六条（节选）　市、县（市、区）林业行政主管部门负责本行政区域内森林公园的管理工作。
直接负责事项
-/
def check_1e94a356f417_6 : Rule := ⟨.direct, "市、县（市、区）林业行政主管部门", "本行政区域内森林公园的管理工作"⟩
theorem rule_1e94a356f417_6 (x : Record) :
    assess check_1e94a356f417_6 x = .missing ↔
      x.inScope check_1e94a356f417_6.office check_1e94a356f417_6.matter = .yes ∧
      allocation check_1e94a356f417_6 x = .yes ∧ x.performed check_1e94a356f417_6.office check_1e94a356f417_6.matter = .no :=
  missing_iff _ _
example : tests check_1e94a356f417_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第七条（节选）　人力资源社会保障、自然资源和规划、住房城乡建设、交通运输、农业农村、商务、应急管理等相关部门按照各自职责，共同做好民宿业发展工作。
职责分工事项
-/
def check_b15aa76890a7_7 : Rule := ⟨.allocated, "人力资源社会保障、自然资源和规划、住房城乡建设、交通运输、农业农村、商务、应急管理等相关部门", "共同做好民宿业发展工作"⟩
theorem rule_b15aa76890a7_7 (x : Record) :
    assess check_b15aa76890a7_7 x = .missing ↔
      x.inScope check_b15aa76890a7_7.office check_b15aa76890a7_7.matter = .yes ∧
      allocation check_b15aa76890a7_7 x = .yes ∧ x.performed check_b15aa76890a7_7.office check_b15aa76890a7_7.matter = .no :=
  missing_iff _ _
example : tests check_b15aa76890a7_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第五条（节选）　相关行政管理部门和公园沿线各区人民政府在各自的职责范围内，共同做好公园的规划、建设、保护和管理工作。
职责分工事项
-/
def check_2c8faa8e105d_5 : Rule := ⟨.allocated, "相关行政管理部门和公园沿线各区人民政府", "共同做好公园的规划、建设、保护和管理工作"⟩
theorem rule_2c8faa8e105d_5 (x : Record) :
    assess check_2c8faa8e105d_5 x = .missing ↔
      x.inScope check_2c8faa8e105d_5.office check_2c8faa8e105d_5.matter = .yes ∧
      allocation check_2c8faa8e105d_5 x = .yes ∧ x.performed check_2c8faa8e105d_5.office check_2c8faa8e105d_5.matter = .no :=
  missing_iff _ _
example : tests check_2c8faa8e105d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第六条（节选）　文化广电和旅游部门负责洛阳三彩文化保护传承和文旅融合发展的管理、指导等工作。
直接负责事项
-/
def check_5bb76533898f_6 : Rule := ⟨.direct, "文化广电和旅游部门", "洛阳三彩文化保护传承和文旅融合发展的管理、指导等工作"⟩
theorem rule_5bb76533898f_6 (x : Record) :
    assess check_5bb76533898f_6 x = .missing ↔
      x.inScope check_5bb76533898f_6.office check_5bb76533898f_6.matter = .yes ∧
      allocation check_5bb76533898f_6 x = .yes ∧ x.performed check_5bb76533898f_6.office check_5bb76533898f_6.matter = .no :=
  missing_iff _ _
example : tests check_5bb76533898f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第五条（节选）　林业部门负责洛阳牡丹种植产业的管理、监督、指导等工作。
直接负责事项
-/
def check_7028c42ba2d4_5 : Rule := ⟨.direct, "林业部门", "洛阳牡丹种植产业的管理、监督、指导等工作"⟩
theorem rule_7028c42ba2d4_5 (x : Record) :
    assess check_7028c42ba2d4_5 x = .missing ↔
      x.inScope check_7028c42ba2d4_5.office check_7028c42ba2d4_5.matter = .yes ∧
      allocation check_7028c42ba2d4_5 x = .yes ∧ x.performed check_7028c42ba2d4_5.office check_7028c42ba2d4_5.matter = .no :=
  missing_iff _ _
example : tests check_7028c42ba2d4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第六条（节选）　发展改革、教育、公安、财政、自然资源和规划、生态环境、交通运输、文化广电和旅游、卫生健康、河务等部门按照各自职责，做好湿地保护的相关工作。
职责分工事项
-/
def check_feaebb307d06_6 : Rule := ⟨.allocated, "发展改革、教育、公安、财政、自然资源和规划、生态环境、交通运输、文化广电和旅游、卫生健康、河务等部门", "做好湿地保护的相关工作"⟩
theorem rule_feaebb307d06_6 (x : Record) :
    assess check_feaebb307d06_6 x = .missing ↔
      x.inScope check_feaebb307d06_6.office check_feaebb307d06_6.matter = .yes ∧
      allocation check_feaebb307d06_6 x = .yes ∧ x.performed check_feaebb307d06_6.office check_feaebb307d06_6.matter = .no :=
  missing_iff _ _
example : tests check_feaebb307d06_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第四条（节选）　县（市）住房和城乡建设（城市管理、市政公用）管理部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_615ac503356b_4 : Rule := ⟨.direct, "县（市）住房和城乡建设（城市管理、市政公用）管理部门", "本行政区域内的燃气管理工作"⟩
theorem rule_615ac503356b_4 (x : Record) :
    assess check_615ac503356b_4 x = .missing ↔
      x.inScope check_615ac503356b_4.office check_615ac503356b_4.matter = .yes ∧
      allocation check_615ac503356b_4 x = .yes ∧ x.performed check_615ac503356b_4.office check_615ac503356b_4.matter = .no :=
  missing_iff _ _
example : tests check_615ac503356b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第八条（节选）　生态环境主管部门负责本行政区域内的环境保护教育工作。
直接负责事项
-/
def check_bc61a6a7e48a_8 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内的环境保护教育工作"⟩
theorem rule_bc61a6a7e48a_8 (x : Record) :
    assess check_bc61a6a7e48a_8 x = .missing ↔
      x.inScope check_bc61a6a7e48a_8.office check_bc61a6a7e48a_8.matter = .yes ∧
      allocation check_bc61a6a7e48a_8 x = .yes ∧ x.performed check_bc61a6a7e48a_8.office check_bc61a6a7e48a_8.matter = .no :=
  missing_iff _ _
example : tests check_bc61a6a7e48a_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第五条（节选）　市、县（市、区）科学技术行政部门负责本行政区域内科学技术进步活动的组织管理和统筹协调。
直接负责事项
-/
def check_9bd25fc7e989_5 : Rule := ⟨.direct, "市、县（市、区）科学技术行政部门", "本行政区域内科学技术进步活动的组织管理和统筹协调"⟩
theorem rule_9bd25fc7e989_5 (x : Record) :
    assess check_9bd25fc7e989_5 x = .missing ↔
      x.inScope check_9bd25fc7e989_5.office check_9bd25fc7e989_5.matter = .yes ∧
      allocation check_9bd25fc7e989_5 x = .yes ∧ x.performed check_9bd25fc7e989_5.office check_9bd25fc7e989_5.matter = .no :=
  missing_iff _ _
example : tests check_9bd25fc7e989_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五条（节选）　公安机关交通管理部门负责道路交通安全管理工作。
直接负责事项
-/
def check_1a070ede4f66_5 : Rule := ⟨.direct, "公安机关交通管理部门", "道路交通安全管理工作"⟩
theorem rule_1a070ede4f66_5 (x : Record) :
    assess check_1a070ede4f66_5 x = .missing ↔
      x.inScope check_1a070ede4f66_5.office check_1a070ede4f66_5.matter = .yes ∧
      allocation check_1a070ede4f66_5 x = .yes ∧ x.performed check_1a070ede4f66_5.office check_1a070ede4f66_5.matter = .no :=
  missing_iff _ _
example : tests check_1a070ede4f66_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第五条（节选）　发展改革、公安、卫生健康、住房城乡建设、交通运输、文化和旅游、城市管理等有关部门按照各自职责，共同做好水库饮用水水源的保护管理工作。
职责分工事项
-/
def check_3cf0aa85e823_5 : Rule := ⟨.allocated, "发展改革、公安、卫生健康、住房城乡建设、交通运输、文化和旅游、城市管理等有关部门", "共同做好水库饮用水水源的保护管理工作"⟩
theorem rule_3cf0aa85e823_5 (x : Record) :
    assess check_3cf0aa85e823_5 x = .missing ↔
      x.inScope check_3cf0aa85e823_5.office check_3cf0aa85e823_5.matter = .yes ∧
      allocation check_3cf0aa85e823_5 x = .yes ∧ x.performed check_3cf0aa85e823_5.office check_3cf0aa85e823_5.matter = .no :=
  missing_iff _ _
example : tests check_3cf0aa85e823_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第四条（节选）　市人民政府负责隋唐洛阳城遗址的保护工作。
直接负责事项
-/
def check_8c0e0afa0314_4 : Rule := ⟨.direct, "市人民政府", "隋唐洛阳城遗址的保护工作"⟩
theorem rule_8c0e0afa0314_4 (x : Record) :
    assess check_8c0e0afa0314_4 x = .missing ↔
      x.inScope check_8c0e0afa0314_4.office check_8c0e0afa0314_4.matter = .yes ∧
      allocation check_8c0e0afa0314_4 x = .yes ∧ x.performed check_8c0e0afa0314_4.office check_8c0e0afa0314_4.matter = .no :=
  missing_iff _ _
example : tests check_8c0e0afa0314_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第四条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产保护、保存的组织、协调、监督和管理工作。
直接负责事项
-/
def check_aef6dd94e169_4 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产保护、保存的组织、协调、监督和管理工作"⟩
theorem rule_aef6dd94e169_4 (x : Record) :
    assess check_aef6dd94e169_4 x = .missing ↔
      x.inScope check_aef6dd94e169_4.office check_aef6dd94e169_4.matter = .yes ∧
      allocation check_aef6dd94e169_4 x = .yes ∧ x.performed check_aef6dd94e169_4.office check_aef6dd94e169_4.matter = .no :=
  missing_iff _ _
example : tests check_aef6dd94e169_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第四条（节选）　公安、工商、城乡建设、规划及其他相关行政部门应当按照各自职责，做好龙门石窟和龙门景区的保护和管理工作。
职责分工事项
-/
def check_6b80aebe99ad_4 : Rule := ⟨.allocated, "公安、工商、城乡建设、规划及其他相关行政部门", "做好龙门石窟和龙门景区的保护和管理工作"⟩
theorem rule_6b80aebe99ad_4 (x : Record) :
    assess check_6b80aebe99ad_4 x = .missing ↔
      x.inScope check_6b80aebe99ad_4.office check_6b80aebe99ad_4.matter = .yes ∧
      allocation check_6b80aebe99ad_4 x = .yes ∧ x.performed check_6b80aebe99ad_4.office check_6b80aebe99ad_4.matter = .no :=
  missing_iff _ _
example : tests check_6b80aebe99ad_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
