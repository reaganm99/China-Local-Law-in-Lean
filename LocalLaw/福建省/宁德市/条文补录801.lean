import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第四条（节选）　城市管理主管部门负责对主管的园林绿化、市政道路、桥梁等市政工程提升改造产生的建筑施工噪声污染防治工作实施监督管理。
直接负责事项
-/
def check_b1ed619d3fc4_4 : Rule := ⟨.direct, "城市管理主管部门", "对主管的园林绿化、市政道路、桥梁等市政工程提升改造产生的建筑施工噪声污染防治工作实施监督管理"⟩
theorem rule_b1ed619d3fc4_4 (x : Record) :
    assess check_b1ed619d3fc4_4 x = .missing ↔
      x.inScope check_b1ed619d3fc4_4.office check_b1ed619d3fc4_4.matter = .yes ∧
      allocation check_b1ed619d3fc4_4 x = .yes ∧ x.performed check_b1ed619d3fc4_4.office check_b1ed619d3fc4_4.matter = .no :=
  missing_iff _ _
example : tests check_b1ed619d3fc4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第五条（节选）　发展和改革、财政、国土资源、城市管理行政执法、人民防空、物价、市场监督管理、消防等职能部门在各自的职责范围内依法做好停车场的相关管理工作。
职责分工事项
-/
def check_9fa9361329b2_5 : Rule := ⟨.allocated, "发展和改革、财政、国土资源、城市管理行政执法、人民防空、物价、市场监督管理、消防等职能部门", "依法做好停车场的相关管理工作"⟩
theorem rule_9fa9361329b2_5 (x : Record) :
    assess check_9fa9361329b2_5 x = .missing ↔
      x.inScope check_9fa9361329b2_5.office check_9fa9361329b2_5.matter = .yes ∧
      allocation check_9fa9361329b2_5 x = .yes ∧ x.performed check_9fa9361329b2_5.office check_9fa9361329b2_5.matter = .no :=
  missing_iff _ _
example : tests check_9fa9361329b2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第五条（节选）　市、县（市、区）人民政府城市管理主管部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_1afae8ff2aa6_5 : Rule := ⟨.direct, "市、县（市、区）人民政府城市管理主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_1afae8ff2aa6_5 (x : Record) :
    assess check_1afae8ff2aa6_5 x = .missing ↔
      x.inScope check_1afae8ff2aa6_5.office check_1afae8ff2aa6_5.matter = .yes ∧
      allocation check_1afae8ff2aa6_5 x = .yes ∧ x.performed check_1afae8ff2aa6_5.office check_1afae8ff2aa6_5.matter = .no :=
  missing_iff _ _
example : tests check_1afae8ff2aa6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第四十条（节选）　市、县（市、区）人民政府城市管理主管部门以及相关执法部门按照各自职责依法对市容环境管理情况进行监督检查。
职责分工事项
-/
def check_1afae8ff2aa6_40 : Rule := ⟨.allocated, "市、县（市、区）人民政府城市管理主管部门以及相关执法部门", "依法对市容环境管理情况进行监督检查"⟩
theorem rule_1afae8ff2aa6_40 (x : Record) :
    assess check_1afae8ff2aa6_40 x = .missing ↔
      x.inScope check_1afae8ff2aa6_40.office check_1afae8ff2aa6_40.matter = .yes ∧
      allocation check_1afae8ff2aa6_40 x = .yes ∧ x.performed check_1afae8ff2aa6_40.office check_1afae8ff2aa6_40.matter = .no :=
  missing_iff _ _
example : tests check_1afae8ff2aa6_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第五条（节选）　财政、生态环境、城市管理、应急管理、民政、公安等有关部门按照各自职责，配合做好幼儿园的规划建设管理工作。
职责分工事项
-/
def check_aa29410bbfca_5 : Rule := ⟨.allocated, "财政、生态环境、城市管理、应急管理、民政、公安等有关部门", "配合做好幼儿园的规划建设管理工作"⟩
theorem rule_aa29410bbfca_5 (x : Record) :
    assess check_aa29410bbfca_5 x = .missing ↔
      x.inScope check_aa29410bbfca_5.office check_aa29410bbfca_5.matter = .yes ∧
      allocation check_aa29410bbfca_5 x = .yes ∧ x.performed check_aa29410bbfca_5.office check_aa29410bbfca_5.matter = .no :=
  missing_iff _ _
example : tests check_aa29410bbfca_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第五条（节选）　城市管理主管部门负责户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_8469af3207e6_5 : Rule := ⟨.direct, "城市管理主管部门", "户外广告和招牌设置的监督管理工作"⟩
theorem rule_8469af3207e6_5 (x : Record) :
    assess check_8469af3207e6_5 x = .missing ↔
      x.inScope check_8469af3207e6_5.office check_8469af3207e6_5.matter = .yes ∧
      allocation check_8469af3207e6_5 x = .yes ∧ x.performed check_8469af3207e6_5.office check_8469af3207e6_5.matter = .no :=
  missing_iff _ _
example : tests check_8469af3207e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第六条（节选）　市、县（市、区）文化和旅游主管部门负责指导、协调和监督本行政区域内木拱廊桥的保护管理工作。
直接负责事项
-/
def check_1f7454a102f4_6 : Rule := ⟨.direct, "市、县（市、区）文化和旅游主管部门", "指导、协调和监督本行政区域内木拱廊桥的保护管理工作"⟩
theorem rule_1f7454a102f4_6 (x : Record) :
    assess check_1f7454a102f4_6 x = .missing ↔
      x.inScope check_1f7454a102f4_6.office check_1f7454a102f4_6.matter = .yes ∧
      allocation check_1f7454a102f4_6 x = .yes ∧ x.performed check_1f7454a102f4_6.office check_1f7454a102f4_6.matter = .no :=
  missing_iff _ _
example : tests check_1f7454a102f4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第四条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动自行车的交通安全管理工作。
直接负责事项
-/
def check_1663955cf742_4 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动自行车的交通安全管理工作"⟩
theorem rule_1663955cf742_4 (x : Record) :
    assess check_1663955cf742_4 x = .missing ↔
      x.inScope check_1663955cf742_4.office check_1663955cf742_4.matter = .yes ∧
      allocation check_1663955cf742_4 x = .yes ∧ x.performed check_1663955cf742_4.office check_1663955cf742_4.matter = .no :=
  missing_iff _ _
example : tests check_1663955cf742_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第六条（节选）　市、县（市、区）人民政府文化行政主管部门负责本辖区畲族文化保护工作；
直接负责事项
-/
def check_d8a11a7b0d59_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化行政主管部门", "本辖区畲族文化保护工作"⟩
theorem rule_d8a11a7b0d59_6 (x : Record) :
    assess check_d8a11a7b0d59_6 x = .missing ↔
      x.inScope check_d8a11a7b0d59_6.office check_d8a11a7b0d59_6.matter = .yes ∧
      allocation check_d8a11a7b0d59_6 x = .yes ∧ x.performed check_d8a11a7b0d59_6.office check_d8a11a7b0d59_6.matter = .no :=
  missing_iff _ _
example : tests check_d8a11a7b0d59_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第五条（节选）　市、相关县（区）人民政府水行政主管部门负责流域水资源保护和开发利用工作。
直接负责事项
-/
def check_7d4f54d272e5_5 : Rule := ⟨.direct, "市、相关县（区）人民政府水行政主管部门", "流域水资源保护和开发利用工作"⟩
theorem rule_7d4f54d272e5_5 (x : Record) :
    assess check_7d4f54d272e5_5 x = .missing ↔
      x.inScope check_7d4f54d272e5_5.office check_7d4f54d272e5_5.matter = .yes ∧
      allocation check_7d4f54d272e5_5 x = .yes ∧ x.performed check_7d4f54d272e5_5.office check_7d4f54d272e5_5.matter = .no :=
  missing_iff _ _
example : tests check_7d4f54d272e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十七条（节选）　市、相关县（区）人民政府发展和改革、工业和信息化、水利、生态环境等主管部门应当按照各自职责，落实生态电价政策。
职责分工事项
-/
def check_7d4f54d272e5_17 : Rule := ⟨.allocated, "市、相关县（区）人民政府发展和改革、工业和信息化、水利、生态环境等主管部门", "落实生态电价政策"⟩
theorem rule_7d4f54d272e5_17 (x : Record) :
    assess check_7d4f54d272e5_17 x = .missing ↔
      x.inScope check_7d4f54d272e5_17.office check_7d4f54d272e5_17.matter = .yes ∧
      allocation check_7d4f54d272e5_17 x = .yes ∧ x.performed check_7d4f54d272e5_17.office check_7d4f54d272e5_17.matter = .no :=
  missing_iff _ _
example : tests check_7d4f54d272e5_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第六条（节选）　市人民政府生态环境主管部门及其派出机构负责饮用水水源地保护和污染防治的统一监督管理工作。
直接负责事项
-/
def check_d7fa16089cf9_6 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "饮用水水源地保护和污染防治的统一监督管理工作"⟩
theorem rule_d7fa16089cf9_6 (x : Record) :
    assess check_d7fa16089cf9_6 x = .missing ↔
      x.inScope check_d7fa16089cf9_6.office check_d7fa16089cf9_6.matter = .yes ∧
      allocation check_d7fa16089cf9_6 x = .yes ∧ x.performed check_d7fa16089cf9_6.office check_d7fa16089cf9_6.matter = .no :=
  missing_iff _ _
example : tests check_d7fa16089cf9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
