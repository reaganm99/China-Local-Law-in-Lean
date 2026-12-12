import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第四条（节选）　发展改革、自然资源、生态环境、住房和城乡建设、水利、应急管理、市场监督管理、林业等有关部门在各自职责范围内负责供电设施管理、供电服务和供用电安全的监督管理工作。
职责分工事项
-/
def check_8f5ab9f310b9_4 : Rule := ⟨.allocated, "发展改革、自然资源、生态环境、住房和城乡建设、水利、应急管理、市场监督管理、林业等有关部门", "负责供电设施管理、供电服务和供用电安全的监督管理工作"⟩
theorem rule_8f5ab9f310b9_4 (x : Record) :
    assess check_8f5ab9f310b9_4 x = .missing ↔
      x.inScope check_8f5ab9f310b9_4.office check_8f5ab9f310b9_4.matter = .yes ∧
      allocation check_8f5ab9f310b9_4 x = .yes ∧ x.performed check_8f5ab9f310b9_4.office check_8f5ab9f310b9_4.matter = .no :=
  missing_iff _ _
example : tests check_8f5ab9f310b9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_635bac02ae35_4 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域内历史文化名城的保护和监督管理工作"⟩
theorem rule_635bac02ae35_4 (x : Record) :
    assess check_635bac02ae35_4 x = .missing ↔
      x.inScope check_635bac02ae35_4.office check_635bac02ae35_4.matter = .yes ∧
      allocation check_635bac02ae35_4 x = .yes ∧ x.performed check_635bac02ae35_4.office check_635bac02ae35_4.matter = .no :=
  missing_iff _ _
example : tests check_635bac02ae35_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第五条（节选）　发展改革、教育、民族宗教、公安、消防、民政、财政、国土资源、林业、旅游、公用事业、园林、房产、环卫等有关主管部门在各自职责范围内做好历史文化名城保护的具体监督管理工作。
职责分工事项
-/
def check_635bac02ae35_5 : Rule := ⟨.allocated, "发展改革、教育、民族宗教、公安、消防、民政、财政、国土资源、林业、旅游、公用事业、园林、房产、环卫等有关主管部门", "做好历史文化名城保护的具体监督管理工作"⟩
theorem rule_635bac02ae35_5 (x : Record) :
    assess check_635bac02ae35_5 x = .missing ↔
      x.inScope check_635bac02ae35_5.office check_635bac02ae35_5.matter = .yes ∧
      allocation check_635bac02ae35_5 x = .yes ∧ x.performed check_635bac02ae35_5.office check_635bac02ae35_5.matter = .no :=
  missing_iff _ _
example : tests check_635bac02ae35_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第四条（节选）　工业和信息化、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、文化旅游、卫生健康、市场监管等其他有关部门按照各自职责共同做好市容和环境卫生监督管理工作。
职责分工事项
-/
def check_7ad360d7d3af_4 : Rule := ⟨.allocated, "工业和信息化、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、文化旅游、卫生健康、市场监管等其他有关部门", "共同做好市容和环境卫生监督管理工作"⟩
theorem rule_7ad360d7d3af_4 (x : Record) :
    assess check_7ad360d7d3af_4 x = .missing ↔
      x.inScope check_7ad360d7d3af_4.office check_7ad360d7d3af_4.matter = .yes ∧
      allocation check_7ad360d7d3af_4 x = .yes ∧ x.performed check_7ad360d7d3af_4.office check_7ad360d7d3af_4.matter = .no :=
  missing_iff _ _
example : tests check_7ad360d7d3af_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第四条（节选）　住房和城乡建设主管部门负责房屋建筑和市政基础设施（不含城市道路）建设工程以及建（构）筑物拆除、预拌混凝土和预拌砂浆生产等扬尘污染防治的监督管理。
直接负责事项
-/
def check_48f6f62d7d98_4 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑和市政基础设施（不含城市道路）建设工程以及建（构）筑物拆除、预拌混凝土和预拌砂浆生产等扬尘污染防治的监督管理"⟩
theorem rule_48f6f62d7d98_4 (x : Record) :
    assess check_48f6f62d7d98_4 x = .missing ↔
      x.inScope check_48f6f62d7d98_4.office check_48f6f62d7d98_4.matter = .yes ∧
      allocation check_48f6f62d7d98_4 x = .yes ∧ x.performed check_48f6f62d7d98_4.office check_48f6f62d7d98_4.matter = .no :=
  missing_iff _ _
example : tests check_48f6f62d7d98_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第四条（节选）　应急管理部门负责组织、指导、协调暴雨灾害应急救援工作。
直接负责事项
-/
def check_827649f3ef20_4 : Rule := ⟨.direct, "应急管理部门", "组织、指导、协调暴雨灾害应急救援工作"⟩
theorem rule_827649f3ef20_4 (x : Record) :
    assess check_827649f3ef20_4 x = .missing ↔
      x.inScope check_827649f3ef20_4.office check_827649f3ef20_4.matter = .yes ∧
      allocation check_827649f3ef20_4 x = .yes ∧ x.performed check_827649f3ef20_4.office check_827649f3ef20_4.matter = .no :=
  missing_iff _ _
example : tests check_827649f3ef20_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第四条（节选）　城乡管理和综合执法部门负责城市建成区的野外用火监督管理。
直接负责事项
-/
def check_7d65edd5e64d_4 : Rule := ⟨.direct, "城乡管理和综合执法部门", "城市建成区的野外用火监督管理"⟩
theorem rule_7d65edd5e64d_4 (x : Record) :
    assess check_7d65edd5e64d_4 x = .missing ↔
      x.inScope check_7d65edd5e64d_4.office check_7d65edd5e64d_4.matter = .yes ∧
      allocation check_7d65edd5e64d_4 x = .yes ∧ x.performed check_7d65edd5e64d_4.office check_7d65edd5e64d_4.matter = .no :=
  missing_iff _ _
example : tests check_7d65edd5e64d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
