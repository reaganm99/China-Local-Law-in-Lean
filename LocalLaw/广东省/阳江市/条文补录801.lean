import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第五条（节选）　其他有关部门应当按照各自职责，共同做好优化营商环境相关工作。
职责分工事项
-/
def check_04431e27f7f3_5 : Rule := ⟨.allocated, "其他有关部门", "共同做好优化营商环境相关工作"⟩
theorem rule_04431e27f7f3_5 (x : Record) :
    assess check_04431e27f7f3_5 x = .missing ↔
      x.inScope check_04431e27f7f3_5.office check_04431e27f7f3_5.matter = .yes ∧
      allocation check_04431e27f7f3_5 x = .yes ∧ x.performed check_04431e27f7f3_5.office check_04431e27f7f3_5.matter = .no :=
  missing_iff _ _
example : tests check_04431e27f7f3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第四条（节选）　县级以上人民政府城市绿化主管部门负责辖区公园绿地的规划、建设、保护和监督管理。
直接负责事项
-/
def check_556298360920_4 : Rule := ⟨.direct, "县级以上人民政府城市绿化主管部门", "辖区公园绿地的规划、建设、保护和监督管理"⟩
theorem rule_556298360920_4 (x : Record) :
    assess check_556298360920_4 x = .missing ↔
      x.inScope check_556298360920_4.office check_556298360920_4.matter = .yes ∧
      allocation check_556298360920_4 x = .yes ∧ x.performed check_556298360920_4.office check_556298360920_4.matter = .no :=
  missing_iff _ _
example : tests check_556298360920_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第五条（节选）　市人民政府住房城乡建设主管部门负责指导全市农村生活垃圾管理工作。
直接负责事项
-/
def check_aa080c3b1eb4_5 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "指导全市农村生活垃圾管理工作"⟩
theorem rule_aa080c3b1eb4_5 (x : Record) :
    assess check_aa080c3b1eb4_5 x = .missing ↔
      x.inScope check_aa080c3b1eb4_5.office check_aa080c3b1eb4_5.matter = .yes ∧
      allocation check_aa080c3b1eb4_5 x = .yes ∧ x.performed check_aa080c3b1eb4_5.office check_aa080c3b1eb4_5.matter = .no :=
  missing_iff _ _
example : tests check_aa080c3b1eb4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第十五条（节选）　村民委员会负责将已分类的生活垃圾收集到垃圾集中收集点。
直接负责事项
-/
def check_aa080c3b1eb4_15 : Rule := ⟨.direct, "村民委员会", "将已分类的生活垃圾收集到垃圾集中收集点"⟩
theorem rule_aa080c3b1eb4_15 (x : Record) :
    assess check_aa080c3b1eb4_15 x = .missing ↔
      x.inScope check_aa080c3b1eb4_15.office check_aa080c3b1eb4_15.matter = .yes ∧
      allocation check_aa080c3b1eb4_15 x = .yes ∧ x.performed check_aa080c3b1eb4_15.office check_aa080c3b1eb4_15.matter = .no :=
  missing_iff _ _
example : tests check_aa080c3b1eb4_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_39c4f781ddd1_17 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "组织实施"⟩
theorem rule_39c4f781ddd1_17 (x : Record) :
    assess check_39c4f781ddd1_17 x = .missing ↔
      x.inScope check_39c4f781ddd1_17.office check_39c4f781ddd1_17.matter = .yes ∧
      allocation check_39c4f781ddd1_17 x = .yes ∧ x.performed check_39c4f781ddd1_17.office check_39c4f781ddd1_17.matter = .no :=
  missing_iff _ _
example : tests check_39c4f781ddd1_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第五条（节选）　县级人民政府城市环境卫生主管部门负责本行政区域内城市生活垃圾分类管理工作。
直接负责事项
-/
def check_adb7afb56c52_5 : Rule := ⟨.direct, "县级人民政府城市环境卫生主管部门", "本行政区域内城市生活垃圾分类管理工作"⟩
theorem rule_adb7afb56c52_5 (x : Record) :
    assess check_adb7afb56c52_5 x = .missing ↔
      x.inScope check_adb7afb56c52_5.office check_adb7afb56c52_5.matter = .yes ∧
      allocation check_adb7afb56c52_5 x = .yes ∧ x.performed check_adb7afb56c52_5.office check_adb7afb56c52_5.matter = .no :=
  missing_iff _ _
example : tests check_adb7afb56c52_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋和市政工程施工、预拌混凝土和砂浆生产、已确定建设单位的建设用地裸露地面等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_d72094e7abe1_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋和市政工程施工、预拌混凝土和砂浆生产、已确定建设单位的建设用地裸露地面等扬尘污染防治的监督管理工作"⟩
theorem rule_d72094e7abe1_5 (x : Record) :
    assess check_d72094e7abe1_5 x = .missing ↔
      x.inScope check_d72094e7abe1_5.office check_d72094e7abe1_5.matter = .yes ∧
      allocation check_d72094e7abe1_5 x = .yes ∧ x.performed check_d72094e7abe1_5.office check_d72094e7abe1_5.matter = .no :=
  missing_iff _ _
example : tests check_d72094e7abe1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第四条（节选）　林业主管部门负责种植在林地的阳春砂种植生态安全、林木采伐管控、涉林项目审核等工作。
直接负责事项
-/
def check_d2e7cee29fa4_4 : Rule := ⟨.direct, "林业主管部门", "种植在林地的阳春砂种植生态安全、林木采伐管控、涉林项目审核等工作"⟩
theorem rule_d2e7cee29fa4_4 (x : Record) :
    assess check_d2e7cee29fa4_4 x = .missing ↔
      x.inScope check_d2e7cee29fa4_4.office check_d2e7cee29fa4_4.matter = .yes ∧
      allocation check_d2e7cee29fa4_4 x = .yes ∧ x.performed check_d2e7cee29fa4_4.office check_d2e7cee29fa4_4.matter = .no :=
  missing_iff _ _
example : tests check_d2e7cee29fa4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第五条（节选）　发展改革、自然资源、水行政等有关部门在各自职责范围内做好水产养殖尾水污染防治监督管理工作。
职责分工事项
-/
def check_9c88f3b46281_5 : Rule := ⟨.allocated, "发展改革、自然资源、水行政等有关部门", "做好水产养殖尾水污染防治监督管理工作"⟩
theorem rule_9c88f3b46281_5 (x : Record) :
    assess check_9c88f3b46281_5 x = .missing ↔
      x.inScope check_9c88f3b46281_5.office check_9c88f3b46281_5.matter = .yes ∧
      allocation check_9c88f3b46281_5 x = .yes ∧ x.performed check_9c88f3b46281_5.office check_9c88f3b46281_5.matter = .no :=
  missing_iff _ _
example : tests check_9c88f3b46281_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内畜禽养殖污染防治工作的统一监督管理。
直接负责事项
-/
def check_7819ce498627_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内畜禽养殖污染防治工作的统一监督管理"⟩
theorem rule_7819ce498627_5 (x : Record) :
    assess check_7819ce498627_5 x = .missing ↔
      x.inScope check_7819ce498627_5.office check_7819ce498627_5.matter = .yes ∧
      allocation check_7819ce498627_5 x = .yes ∧ x.performed check_7819ce498627_5.office check_7819ce498627_5.matter = .no :=
  missing_iff _ _
example : tests check_7819ce498627_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第五条（节选）　发展改革、教育、公安、民政、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、农业农村、市场监督管理、林业等有关部门按照各自职责，协同做好石望铸钱遗址保护工作。
职责分工事项
-/
def check_e518e128b07e_5 : Rule := ⟨.allocated, "发展改革、教育、公安、民政、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、农业农村、市场监督管理、林业等有关部门", "协同做好石望铸钱遗址保护工作"⟩
theorem rule_e518e128b07e_5 (x : Record) :
    assess check_e518e128b07e_5 x = .missing ↔
      x.inScope check_e518e128b07e_5.office check_e518e128b07e_5.matter = .yes ∧
      allocation check_e518e128b07e_5 x = .yes ∧ x.performed check_e518e128b07e_5.office check_e518e128b07e_5.matter = .no :=
  missing_iff _ _
example : tests check_e518e128b07e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十条（节选）　阳春市人民政府文物主管部门负责组织开展石望铸钱遗址的考古调查、勘探、发掘和研究工作。
直接负责事项
-/
def check_e518e128b07e_10 : Rule := ⟨.direct, "阳春市人民政府文物主管部门", "组织开展石望铸钱遗址的考古调查、勘探、发掘和研究工作"⟩
theorem rule_e518e128b07e_10 (x : Record) :
    assess check_e518e128b07e_10 x = .missing ↔
      x.inScope check_e518e128b07e_10.office check_e518e128b07e_10.matter = .yes ∧
      allocation check_e518e128b07e_10 x = .yes ∧ x.performed check_e518e128b07e_10.office check_e518e128b07e_10.matter = .no :=
  missing_iff _ _
example : tests check_e518e128b07e_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
