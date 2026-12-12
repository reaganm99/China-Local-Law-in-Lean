import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第四条（节选）　市发展改革、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、水利、文化广电旅游、市场监管、消防救援等有关部门应当按照各自职责，做好商丘古城的保护工作。
职责分工事项
-/
def check_a385226236e7_4 : Rule := ⟨.allocated, "市发展改革、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、水利、文化广电旅游、市场监管、消防救援等有关部门", "做好商丘古城的保护工作"⟩
theorem rule_a385226236e7_4 (x : Record) :
    assess check_a385226236e7_4 x = .missing ↔
      x.inScope check_a385226236e7_4.office check_a385226236e7_4.matter = .yes ∧
      allocation check_a385226236e7_4 x = .yes ∧ x.performed check_a385226236e7_4.office check_a385226236e7_4.matter = .no :=
  missing_iff _ _
example : tests check_a385226236e7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第五条（节选）　市、县（市）、区教育、自然资源和规划、住房城乡建设部门按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_66a9bb86ca12_5 : Rule := ⟨.allocated, "市、县（市）、区教育、自然资源和规划、住房城乡建设部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_66a9bb86ca12_5 (x : Record) :
    assess check_66a9bb86ca12_5 x = .missing ↔
      x.inScope check_66a9bb86ca12_5.office check_66a9bb86ca12_5.matter = .yes ∧
      allocation check_66a9bb86ca12_5 x = .yes ∧ x.performed check_66a9bb86ca12_5.office check_66a9bb86ca12_5.matter = .no :=
  missing_iff _ _
example : tests check_66a9bb86ca12_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第四条（节选）　发展改革、财政、自然资源和规划、生态环境、城市管理、农业农村、应急管理等部门应当按照各自职责，做好城区河道保护管理的相关工作。
职责分工事项
-/
def check_dc52aa856450_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、生态环境、城市管理、农业农村、应急管理等部门", "做好城区河道保护管理的相关工作"⟩
theorem rule_dc52aa856450_4 (x : Record) :
    assess check_dc52aa856450_4 x = .missing ↔
      x.inScope check_dc52aa856450_4.office check_dc52aa856450_4.matter = .yes ∧
      allocation check_dc52aa856450_4 x = .yes ∧ x.performed check_dc52aa856450_4.office check_dc52aa856450_4.matter = .no :=
  missing_iff _ _
example : tests check_dc52aa856450_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第三条（节选）　市、县（市）、区人大常委会代表工作机构负责本行政区域内人大代表联络站的指导和监督工作。
直接负责事项
-/
def check_b7bcab7ca50f_3 : Rule := ⟨.direct, "市、县（市）、区人大常委会代表工作机构", "本行政区域内人大代表联络站的指导和监督工作"⟩
theorem rule_b7bcab7ca50f_3 (x : Record) :
    assess check_b7bcab7ca50f_3 x = .missing ↔
      x.inScope check_b7bcab7ca50f_3.office check_b7bcab7ca50f_3.matter = .yes ∧
      allocation check_b7bcab7ca50f_3 x = .yes ∧ x.performed check_b7bcab7ca50f_3.office check_b7bcab7ca50f_3.matter = .no :=
  missing_iff _ _
example : tests check_b7bcab7ca50f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第四条（节选）　市、县（市）、区人民政府农业农村主管部门负责监督和指导本行政区域内农田机井沟渠管护工作。
直接负责事项
-/
def check_436f31576348_4 : Rule := ⟨.direct, "市、县（市）、区人民政府农业农村主管部门", "监督和指导本行政区域内农田机井沟渠管护工作"⟩
theorem rule_436f31576348_4 (x : Record) :
    assess check_436f31576348_4 x = .missing ↔
      x.inScope check_436f31576348_4.office check_436f31576348_4.matter = .yes ∧
      allocation check_436f31576348_4 x = .yes ∧ x.performed check_436f31576348_4.office check_436f31576348_4.matter = .no :=
  missing_iff _ _
example : tests check_436f31576348_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第八条（节选）　村民委员会负责确定农田机井的井长、管护员。
直接负责事项
-/
def check_436f31576348_8 : Rule := ⟨.direct, "村民委员会", "确定农田机井的井长、管护员"⟩
theorem rule_436f31576348_8 (x : Record) :
    assess check_436f31576348_8 x = .missing ↔
      x.inScope check_436f31576348_8.office check_436f31576348_8.matter = .yes ∧
      allocation check_436f31576348_8 x = .yes ∧ x.performed check_436f31576348_8.office check_436f31576348_8.matter = .no :=
  missing_iff _ _
example : tests check_436f31576348_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第五条（节选）　市人民政府城市供水行政主管部门负责全市城市供水的管理工作。
直接负责事项
-/
def check_ec39fe8976c3_5 : Rule := ⟨.direct, "市人民政府城市供水行政主管部门", "全市城市供水的管理工作"⟩
theorem rule_ec39fe8976c3_5 (x : Record) :
    assess check_ec39fe8976c3_5 x = .missing ↔
      x.inScope check_ec39fe8976c3_5.office check_ec39fe8976c3_5.matter = .yes ∧
      allocation check_ec39fe8976c3_5 x = .yes ∧ x.performed check_ec39fe8976c3_5.office check_ec39fe8976c3_5.matter = .no :=
  missing_iff _ _
example : tests check_ec39fe8976c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第五条（节选）　市、县（市）、区市容环境卫生行政主管部门负责本辖区内城市市容和环境卫生管理和执法工作。
直接负责事项
-/
def check_a6c9aa1e22f1_5 : Rule := ⟨.direct, "市、县（市）、区市容环境卫生行政主管部门", "本辖区内城市市容和环境卫生管理和执法工作"⟩
theorem rule_a6c9aa1e22f1_5 (x : Record) :
    assess check_a6c9aa1e22f1_5 x = .missing ↔
      x.inScope check_a6c9aa1e22f1_5.office check_a6c9aa1e22f1_5.matter = .yes ∧
      allocation check_a6c9aa1e22f1_5 x = .yes ∧ x.performed check_a6c9aa1e22f1_5.office check_a6c9aa1e22f1_5.matter = .no :=
  missing_iff _ _
example : tests check_a6c9aa1e22f1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第四条（节选）　市人民政府负责组织领导全市扬尘污染防治工作。
直接负责事项
-/
def check_331a29eef70e_4 : Rule := ⟨.direct, "市人民政府", "组织领导全市扬尘污染防治工作"⟩
theorem rule_331a29eef70e_4 (x : Record) :
    assess check_331a29eef70e_4 x = .missing ↔
      x.inScope check_331a29eef70e_4.office check_331a29eef70e_4.matter = .yes ∧
      allocation check_331a29eef70e_4 x = .yes ∧ x.performed check_331a29eef70e_4.office check_331a29eef70e_4.matter = .no :=
  missing_iff _ _
example : tests check_331a29eef70e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第三条（节选）　市生态环境主管部门负责市区饮用水水源保护工作的统一监督管理。
直接负责事项
-/
def check_da10778a139f_3 : Rule := ⟨.direct, "市生态环境主管部门", "市区饮用水水源保护工作的统一监督管理"⟩
theorem rule_da10778a139f_3 (x : Record) :
    assess check_da10778a139f_3 x = .missing ↔
      x.inScope check_da10778a139f_3.office check_da10778a139f_3.matter = .yes ∧
      allocation check_da10778a139f_3 x = .yes ∧ x.performed check_da10778a139f_3.office check_da10778a139f_3.matter = .no :=
  missing_iff _ _
example : tests check_da10778a139f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第六条（节选）　退役军人事务部门负责淮海战役英雄烈士纪念设施保护管理和英雄烈士褒扬等相关工作。
直接负责事项
-/
def check_797cf8e6ff6f_6 : Rule := ⟨.direct, "退役军人事务部门", "淮海战役英雄烈士纪念设施保护管理和英雄烈士褒扬等相关工作"⟩
theorem rule_797cf8e6ff6f_6 (x : Record) :
    assess check_797cf8e6ff6f_6 x = .missing ↔
      x.inScope check_797cf8e6ff6f_6.office check_797cf8e6ff6f_6.matter = .yes ∧
      allocation check_797cf8e6ff6f_6 x = .yes ∧ x.performed check_797cf8e6ff6f_6.office check_797cf8e6ff6f_6.matter = .no :=
  missing_iff _ _
example : tests check_797cf8e6ff6f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第五条（节选）　市、县（区）人民政府自然资源主管部门负责黄河故道湿地保护的组织、协调、指导和监督工作。
直接负责事项
-/
def check_7594c013bc0d_5 : Rule := ⟨.direct, "市、县（区）人民政府自然资源主管部门", "黄河故道湿地保护的组织、协调、指导和监督工作"⟩
theorem rule_7594c013bc0d_5 (x : Record) :
    assess check_7594c013bc0d_5 x = .missing ↔
      x.inScope check_7594c013bc0d_5.office check_7594c013bc0d_5.matter = .yes ∧
      allocation check_7594c013bc0d_5 x = .yes ∧ x.performed check_7594c013bc0d_5.office check_7594c013bc0d_5.matter = .no :=
  missing_iff _ _
example : tests check_7594c013bc0d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第四条（节选）　市、县、区人民政府林业主管部门负责本行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用工作。
直接负责事项
-/
def check_aba14773c211_4 : Rule := ⟨.direct, "市、县、区人民政府林业主管部门", "本行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用工作"⟩
theorem rule_aba14773c211_4 (x : Record) :
    assess check_aba14773c211_4 x = .missing ↔
      x.inScope check_aba14773c211_4.office check_aba14773c211_4.matter = .yes ∧
      allocation check_aba14773c211_4 x = .yes ∧ x.performed check_aba14773c211_4.office check_aba14773c211_4.matter = .no :=
  missing_iff _ _
example : tests check_aba14773c211_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
