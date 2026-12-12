import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十一条（节选）　市规划、文物、园林、住房保障和房产管理等主管部门按照各自职责，负责收集相关保护对象的完整信息。
职责分工事项
-/
def check_234192e19514_21 : Rule := ⟨.allocated, "市规划、文物、园林、住房保障和房产管理等主管部门", "负责收集相关保护对象的完整信息"⟩
theorem rule_234192e19514_21 (x : Record) :
    assess check_234192e19514_21 x = .missing ↔
      x.inScope check_234192e19514_21.office check_234192e19514_21.matter = .yes ∧
      allocation check_234192e19514_21 x = .yes ∧ x.performed check_234192e19514_21.office check_234192e19514_21.matter = .no :=
  missing_iff _ _
example : tests check_234192e19514_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第五条（节选）　市、县（市、区）人民政府科学技术行政主管部门负责本行政区域内产业科创工作的统筹协调、服务保障和管理监督等工作；
直接负责事项
-/
def check_a3dfeb309317_5 : Rule := ⟨.direct, "市、县（市、区）人民政府科学技术行政主管部门", "本行政区域内产业科创工作的统筹协调、服务保障和管理监督等工作"⟩
theorem rule_a3dfeb309317_5 (x : Record) :
    assess check_a3dfeb309317_5 x = .missing ↔
      x.inScope check_a3dfeb309317_5.office check_a3dfeb309317_5.matter = .yes ∧
      allocation check_a3dfeb309317_5 x = .yes ∧ x.performed check_a3dfeb309317_5.office check_a3dfeb309317_5.matter = .no :=
  missing_iff _ _
example : tests check_a3dfeb309317_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第五条（节选）　教育、人力资源和社会保障部门在各自职责范围内，负责产教融合相关统筹管理工作。
职责分工事项
-/
def check_ff80da77009e_5 : Rule := ⟨.allocated, "教育、人力资源和社会保障部门", "负责产教融合相关统筹管理工作"⟩
theorem rule_ff80da77009e_5 (x : Record) :
    assess check_ff80da77009e_5 x = .missing ↔
      x.inScope check_ff80da77009e_5.office check_ff80da77009e_5.matter = .yes ∧
      allocation check_ff80da77009e_5 x = .yes ∧ x.performed check_ff80da77009e_5.office check_ff80da77009e_5.matter = .no :=
  missing_iff _ _
example : tests check_ff80da77009e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十九条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会按照各自职责权限，做好本区域产教融合促进工作。
职责分工事项
-/
def check_ff80da77009e_29 : Rule := ⟨.allocated, "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会", "做好本区域产教融合促进工作"⟩
theorem rule_ff80da77009e_29 (x : Record) :
    assess check_ff80da77009e_29 x = .missing ↔
      x.inScope check_ff80da77009e_29.office check_ff80da77009e_29.matter = .yes ∧
      allocation check_ff80da77009e_29 x = .yes ∧ x.performed check_ff80da77009e_29.office check_ff80da77009e_29.matter = .no :=
  missing_iff _ _
example : tests check_ff80da77009e_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第六十三条（节选）　扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈-瘦西湖风景名胜区等功能区管理机构在各自职责范围内做好优化营商环境工作。
职责分工事项
-/
def check_e58a39aaac9d_63 : Rule := ⟨.allocated, "扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈-瘦西湖风景名胜区等功能区管理机构", "做好优化营商环境工作"⟩
theorem rule_e58a39aaac9d_63 (x : Record) :
    assess check_e58a39aaac9d_63 x = .missing ↔
      x.inScope check_e58a39aaac9d_63.office check_e58a39aaac9d_63.matter = .yes ∧
      allocation check_e58a39aaac9d_63 x = .yes ∧ x.performed check_e58a39aaac9d_63.office check_e58a39aaac9d_63.matter = .no :=
  missing_iff _ _
example : tests check_e58a39aaac9d_63 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三条（节选）　其他相关部门和机构按照各自职责做好物业管理的相关工作。
职责分工事项
-/
def check_e2d6534afc19_3 : Rule := ⟨.allocated, "其他相关部门和机构", "做好物业管理的相关工作"⟩
theorem rule_e2d6534afc19_3 (x : Record) :
    assess check_e2d6534afc19_3 x = .missing ↔
      x.inScope check_e2d6534afc19_3.office check_e2d6534afc19_3.matter = .yes ∧
      allocation check_e2d6534afc19_3 x = .yes ∧ x.performed check_e2d6534afc19_3.office check_e2d6534afc19_3.matter = .no :=
  missing_iff _ _
example : tests check_e2d6534afc19_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第四条（节选）　市场监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_a3a0b2eb69ac_4 : Rule := ⟨.direct, "市场监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_a3a0b2eb69ac_4 (x : Record) :
    assess check_a3a0b2eb69ac_4 x = .missing ↔
      x.inScope check_a3a0b2eb69ac_4.office check_a3a0b2eb69ac_4.matter = .yes ∧
      allocation check_a3a0b2eb69ac_4 x = .yes ∧ x.performed check_a3a0b2eb69ac_4.office check_a3a0b2eb69ac_4.matter = .no :=
  missing_iff _ _
example : tests check_a3a0b2eb69ac_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第四十三条（节选）　住房和城乡建设、市场监督管理部门应当按照各自职责加强对物业服务企业依法履行电梯使用管理职责的监督。
职责分工事项
-/
def check_a3a0b2eb69ac_43 : Rule := ⟨.allocated, "住房和城乡建设、市场监督管理部门", "加强对物业服务企业依法履行电梯使用管理职责的监督"⟩
theorem rule_a3a0b2eb69ac_43 (x : Record) :
    assess check_a3a0b2eb69ac_43 x = .missing ↔
      x.inScope check_a3a0b2eb69ac_43.office check_a3a0b2eb69ac_43.matter = .yes ∧
      allocation check_a3a0b2eb69ac_43 x = .yes ∧ x.performed check_a3a0b2eb69ac_43.office check_a3a0b2eb69ac_43.matter = .no :=
  missing_iff _ _
example : tests check_a3a0b2eb69ac_43 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十九条（节选）　市人民政府有关部门按照各自职责做好公园行政管理相关工作。
职责分工事项
-/
def check_8f2a63b7cb35_19 : Rule := ⟨.allocated, "市人民政府有关部门", "做好公园行政管理相关工作"⟩
theorem rule_8f2a63b7cb35_19 (x : Record) :
    assess check_8f2a63b7cb35_19 x = .missing ↔
      x.inScope check_8f2a63b7cb35_19.office check_8f2a63b7cb35_19.matter = .yes ∧
      allocation check_8f2a63b7cb35_19 x = .yes ∧ x.performed check_8f2a63b7cb35_19.office check_8f2a63b7cb35_19.matter = .no :=
  missing_iff _ _
example : tests check_8f2a63b7cb35_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第四条（节选）　农贸市场管理协调机构负责农贸市场监督管理的指导、协调等工作。
直接负责事项
-/
def check_033bdbfc7ceb_4 : Rule := ⟨.direct, "农贸市场管理协调机构", "农贸市场监督管理的指导、协调等工作"⟩
theorem rule_033bdbfc7ceb_4 (x : Record) :
    assess check_033bdbfc7ceb_4 x = .missing ↔
      x.inScope check_033bdbfc7ceb_4.office check_033bdbfc7ceb_4.matter = .yes ∧
      allocation check_033bdbfc7ceb_4 x = .yes ∧ x.performed check_033bdbfc7ceb_4.office check_033bdbfc7ceb_4.matter = .no :=
  missing_iff _ _
example : tests check_033bdbfc7ceb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第六条（节选）　医疗保障部门负责管理老年人医保费用结算和推进建立长期护理保险制度等相关工作。
直接负责事项
-/
def check_4c8ef561e37f_6 : Rule := ⟨.direct, "医疗保障部门", "管理老年人医保费用结算和推进建立长期护理保险制度等相关工作"⟩
theorem rule_4c8ef561e37f_6 (x : Record) :
    assess check_4c8ef561e37f_6 x = .missing ↔
      x.inScope check_4c8ef561e37f_6.office check_4c8ef561e37f_6.matter = .yes ∧
      allocation check_4c8ef561e37f_6 x = .yes ∧ x.performed check_4c8ef561e37f_6.office check_4c8ef561e37f_6.matter = .no :=
  missing_iff _ _
example : tests check_4c8ef561e37f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第六条（节选）　区人民政府负责本管理区域内停车场的建设和管理工作。
直接负责事项
-/
def check_0512061ac914_6 : Rule := ⟨.direct, "区人民政府", "本管理区域内停车场的建设和管理工作"⟩
theorem rule_0512061ac914_6 (x : Record) :
    assess check_0512061ac914_6 x = .missing ↔
      x.inScope check_0512061ac914_6.office check_0512061ac914_6.matter = .yes ∧
      allocation check_0512061ac914_6 x = .yes ∧ x.performed check_0512061ac914_6.office check_0512061ac914_6.matter = .no :=
  missing_iff _ _
example : tests check_0512061ac914_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第六条（节选）　住房和城乡建设主管部门负责房屋建筑及其附属设施的建设和装饰装修、市政基础设施建设、建（构）筑物征收拆除、绿化施工和养护等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_6a78c034ec17_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑及其附属设施的建设和装饰装修、市政基础设施建设、建（构）筑物征收拆除、绿化施工和养护等扬尘污染防治的监督管理工作"⟩
theorem rule_6a78c034ec17_6 (x : Record) :
    assess check_6a78c034ec17_6 x = .missing ↔
      x.inScope check_6a78c034ec17_6.office check_6a78c034ec17_6.matter = .yes ∧
      allocation check_6a78c034ec17_6 x = .yes ∧ x.performed check_6a78c034ec17_6.office check_6a78c034ec17_6.matter = .no :=
  missing_iff _ _
example : tests check_6a78c034ec17_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第六条（节选）　市、县（市、区）人民政府旅游主管部门负责本行政区域旅游促进的指导协调、公共服务和监督管理等工作。
直接负责事项
-/
def check_b96a6069c042_6 : Rule := ⟨.direct, "市、县（市、区）人民政府旅游主管部门", "本行政区域旅游促进的指导协调、公共服务和监督管理等工作"⟩
theorem rule_b96a6069c042_6 (x : Record) :
    assess check_b96a6069c042_6 x = .missing ↔
      x.inScope check_b96a6069c042_6.office check_b96a6069c042_6.matter = .yes ∧
      allocation check_b96a6069c042_6 x = .yes ∧ x.performed check_b96a6069c042_6.office check_b96a6069c042_6.matter = .no :=
  missing_iff _ _
example : tests check_b96a6069c042_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十四条（节选）　相关部门应当按照各自职责，加强对民宿经营活动的服务指导和监督管理。
职责分工事项
-/
def check_b96a6069c042_24 : Rule := ⟨.allocated, "相关部门", "加强对民宿经营活动的服务指导和监督管理"⟩
theorem rule_b96a6069c042_24 (x : Record) :
    assess check_b96a6069c042_24 x = .missing ↔
      x.inScope check_b96a6069c042_24.office check_b96a6069c042_24.matter = .yes ∧
      allocation check_b96a6069c042_24 x = .yes ∧ x.performed check_b96a6069c042_24.office check_b96a6069c042_24.matter = .no :=
  missing_iff _ _
example : tests check_b96a6069c042_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第六条（节选）　发展和改革、公安、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、农业农村、生态环境、文化广电和旅游等主管部门按照各自职责，做好河道管理相关工作。
职责分工事项
-/
def check_dbd6dfd775c8_6 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、农业农村、生态环境、文化广电和旅游等主管部门", "做好河道管理相关工作"⟩
theorem rule_dbd6dfd775c8_6 (x : Record) :
    assess check_dbd6dfd775c8_6 x = .missing ↔
      x.inScope check_dbd6dfd775c8_6.office check_dbd6dfd775c8_6.matter = .yes ∧
      allocation check_dbd6dfd775c8_6 x = .yes ∧ x.performed check_dbd6dfd775c8_6.office check_dbd6dfd775c8_6.matter = .no :=
  missing_iff _ _
example : tests check_dbd6dfd775c8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第五条（节选）　发展和改革、科技、工信、财政、自然资源和规划、生态环境、城市管理、交通运输、水利、应急管理、审计、数据、市场监督管理、气象等部门按照各自职责，负责海绵城市建设管理相关工作。
职责分工事项
-/
def check_1085ac98ba93_5 : Rule := ⟨.allocated, "发展和改革、科技、工信、财政、自然资源和规划、生态环境、城市管理、交通运输、水利、应急管理、审计、数据、市场监督管理、气象等部门", "负责海绵城市建设管理相关工作"⟩
theorem rule_1085ac98ba93_5 (x : Record) :
    assess check_1085ac98ba93_5 x = .missing ↔
      x.inScope check_1085ac98ba93_5.office check_1085ac98ba93_5.matter = .yes ∧
      allocation check_1085ac98ba93_5 x = .yes ∧ x.performed check_1085ac98ba93_5.office check_1085ac98ba93_5.matter = .no :=
  missing_iff _ _
example : tests check_1085ac98ba93_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第二十五条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会按照各自职责权限，做好本区域海绵城市建设管理工作。
职责分工事项
-/
def check_1085ac98ba93_25 : Rule := ⟨.allocated, "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会", "做好本区域海绵城市建设管理工作"⟩
theorem rule_1085ac98ba93_25 (x : Record) :
    assess check_1085ac98ba93_25 x = .missing ↔
      x.inScope check_1085ac98ba93_25.office check_1085ac98ba93_25.matter = .yes ∧
      allocation check_1085ac98ba93_25 x = .yes ∧ x.performed check_1085ac98ba93_25.office check_1085ac98ba93_25.matter = .no :=
  missing_iff _ _
example : tests check_1085ac98ba93_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第四十七条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会按照各自职责权限，做好本区域消防安全管理工作。
职责分工事项
-/
def check_7479e7864e22_47 : Rule := ⟨.allocated, "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会", "做好本区域消防安全管理工作"⟩
theorem rule_7479e7864e22_47 (x : Record) :
    assess check_7479e7864e22_47 x = .missing ↔
      x.inScope check_7479e7864e22_47.office check_7479e7864e22_47.matter = .yes ∧
      allocation check_7479e7864e22_47 x = .yes ∧ x.performed check_7479e7864e22_47.office check_7479e7864e22_47.matter = .no :=
  missing_iff _ _
example : tests check_7479e7864e22_47 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十九条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会按照各自职责权限，做好本区域内生活垃圾分类管理工作。
职责分工事项
-/
def check_de53272b50a8_49 : Rule := ⟨.allocated, "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会", "做好本区域内生活垃圾分类管理工作"⟩
theorem rule_de53272b50a8_49 (x : Record) :
    assess check_de53272b50a8_49 x = .missing ↔
      x.inScope check_de53272b50a8_49.office check_de53272b50a8_49.matter = .yes ∧
      allocation check_de53272b50a8_49 x = .yes ∧ x.performed check_de53272b50a8_49.office check_de53272b50a8_49.matter = .no :=
  missing_iff _ _
example : tests check_de53272b50a8_49 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第五条（节选）　市生态环境主管部门及其派出机构负责本行政区域内畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_71acaa7a4db3_5 : Rule := ⟨.direct, "市生态环境主管部门及其派出机构", "本行政区域内畜禽养殖污染防治的统一监督管理"⟩
theorem rule_71acaa7a4db3_5 (x : Record) :
    assess check_71acaa7a4db3_5 x = .missing ↔
      x.inScope check_71acaa7a4db3_5.office check_71acaa7a4db3_5.matter = .yes ∧
      allocation check_71acaa7a4db3_5 x = .yes ∧ x.performed check_71acaa7a4db3_5.office check_71acaa7a4db3_5.matter = .no :=
  missing_iff _ _
example : tests check_71acaa7a4db3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十五条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会按照各自职责权限，做好本区域老年人优待工作。
职责分工事项
-/
def check_cf29c02bb1a5_45 : Rule := ⟨.allocated, "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会", "做好本区域老年人优待工作"⟩
theorem rule_cf29c02bb1a5_45 (x : Record) :
    assess check_cf29c02bb1a5_45 x = .missing ↔
      x.inScope check_cf29c02bb1a5_45.office check_cf29c02bb1a5_45.matter = .yes ∧
      allocation check_cf29c02bb1a5_45 x = .yes ∧ x.performed check_cf29c02bb1a5_45.office check_cf29c02bb1a5_45.matter = .no :=
  missing_iff _ _
example : tests check_cf29c02bb1a5_45 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第五条（节选）　人力资源和社会保障主管部门负责高技能人才发展工作。
直接负责事项
-/
def check_e68fea1272ce_5 : Rule := ⟨.direct, "人力资源和社会保障主管部门", "高技能人才发展工作"⟩
theorem rule_e68fea1272ce_5 (x : Record) :
    assess check_e68fea1272ce_5 x = .missing ↔
      x.inScope check_e68fea1272ce_5.office check_e68fea1272ce_5.matter = .yes ∧
      allocation check_e68fea1272ce_5 x = .yes ∧ x.performed check_e68fea1272ce_5.office check_e68fea1272ce_5.matter = .no :=
  missing_iff _ _
example : tests check_e68fea1272ce_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第二十三条（节选）　扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈—瘦西湖风景名胜区等功能区管理机构在各自职责范围内，做好高技能人才发展工作。
职责分工事项
-/
def check_e68fea1272ce_23 : Rule := ⟨.allocated, "扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈—瘦西湖风景名胜区等功能区管理机构", "做好高技能人才发展工作"⟩
theorem rule_e68fea1272ce_23 (x : Record) :
    assess check_e68fea1272ce_23 x = .missing ↔
      x.inScope check_e68fea1272ce_23.office check_e68fea1272ce_23.matter = .yes ∧
      allocation check_e68fea1272ce_23 x = .yes ∧ x.performed check_e68fea1272ce_23.office check_e68fea1272ce_23.matter = .no :=
  missing_iff _ _
example : tests check_e68fea1272ce_23 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
