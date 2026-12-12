import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第二条（节选）　县级以上人民政府负责组织推进本行政区域内乡村振兴战略实施，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
层级职责核对
-/
def check_6454d1955f5a_2 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "组织推进本行政区域内乡村振兴战略实施，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度"⟩
theorem rule_6454d1955f5a_2 (e : Evidence) :
    review check_6454d1955f5a_2 e = .differentLevel ↔
    (e check_6454d1955f5a_2).area = .yes ∧ ∃ k, (e check_6454d1955f5a_2).category = some k ∧
      k ∉ check_6454d1955f5a_2.named := other_level_iff check_6454d1955f5a_2 e
example : tests check_6454d1955f5a_2 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障部门负责本行政区域内人力资源市场的监督管理工作，发展和改革、教育、财政、市场监督管理等部门按照各自的职责做好人力资源市场的有关工作。
层级职责核对
-/
def check_06004adb6b71_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人力资源社会保障部门"), false, .assignment, "本行政区域内人力资源市场的监督管理工作，发展和改革、教育、财政、市场监督管理等部门按照各自的职责做好人力资源市场的有关工作"⟩
theorem rule_06004adb6b71_5 (e : Evidence) :
    review check_06004adb6b71_5 e = .differentLevel ↔
    (e check_06004adb6b71_5).area = .yes ∧ ∃ k, (e check_06004adb6b71_5).category = some k ∧
      k ∉ check_06004adb6b71_5.named := other_level_iff check_06004adb6b71_5 e
example : tests check_06004adb6b71_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十八条（节选）　省人民政府社会信用工作主管部门负责建立健全违约失信投诉制度，将政府违约失信情况纳入营商环境评价。
层级职责核对
-/
def check_383ee5cc2574_58 : Rule :=
  ⟨"省人民政府", [.province], (some "社会信用工作主管部门"), false, .assignment, "建立健全违约失信投诉制度，将政府违约失信情况纳入营商环境评价"⟩
theorem rule_383ee5cc2574_58 (e : Evidence) :
    review check_383ee5cc2574_58 e = .differentLevel ↔
    (e check_383ee5cc2574_58).area = .yes ∧ ∃ k, (e check_383ee5cc2574_58).category = some k ∧
      k ∉ check_383ee5cc2574_58.named := other_level_iff check_383ee5cc2574_58 e
example : tests check_383ee5cc2574_58 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第八条（节选）　县级以上人民政府及其有关部门可以通过依法出资设立政府投资基金以及运用贷款贴息、债券贴息、担保费补贴、保险费补贴、风险补偿等方式，引导各类金融机构和社会资本，根据科技型中小企业不同需求提供多元化、差异化融资支持和全生命周期金融服务，具体支持办法由同级人民政府或者有关部门制定。
层级权限核对
-/
def check_1e4949aef3e2_8 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .power, "通过依法出资设立政府投资基金以及运用贷款贴息、债券贴息、担保费补贴、保险费补贴、风险补偿等方式，引导各类金融机构和社会资本，根据科技型中小企业不同需求提供多元化、差异化融资支持和全生命周期金融服务，具体支持办法由同级人民政府或者有关部门制定"⟩
theorem rule_1e4949aef3e2_8 (e : Evidence) :
    review check_1e4949aef3e2_8 e = .differentLevel ↔
    (e check_1e4949aef3e2_8).area = .yes ∧ ∃ k, (e check_1e4949aef3e2_8).category = some k ∧
      k ∉ check_1e4949aef3e2_8.named := other_level_iff check_1e4949aef3e2_8 e
example : tests check_1e4949aef3e2_8 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第三十二条（节选）　县级以上人民政府水行政主管部门应当依法划定地下水禁止开采区、限制开采区、可采区。
层级履行核对
-/
def check_d18d4c4b1a83_32 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "依法划定地下水禁止开采区、限制开采区、可采区"⟩
theorem rule_d18d4c4b1a83_32 (e : Evidence) :
    review check_d18d4c4b1a83_32 e = .differentLevel ↔
    (e check_d18d4c4b1a83_32).area = .yes ∧ ∃ k, (e check_d18d4c4b1a83_32).category = some k ∧
      k ∉ check_d18d4c4b1a83_32.named := other_level_iff check_d18d4c4b1a83_32 e
example : tests check_d18d4c4b1a83_32 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十八条（节选）　省人民政府可以依法将县级人民政府有关部门的安全生产相关行政处罚权，交由能够有效承接的乡镇人民政府、街道办事处行使，并进行定期评估，向社会公布。
层级权限核对
-/
def check_a33ab50857a3_38 : Rule :=
  ⟨"省人民政府", [.province], none, false, .power, "依法将县级人民政府有关部门的安全生产相关行政处罚权，交由能够有效承接的乡镇人民政府、街道办事处行使，并进行定期评估，向社会公布"⟩
theorem rule_a33ab50857a3_38 (e : Evidence) :
    review check_a33ab50857a3_38 e = .differentLevel ↔
    (e check_a33ab50857a3_38).area = .yes ∧ ∃ k, (e check_a33ab50857a3_38).category = some k ∧
      k ∉ check_a33ab50857a3_38.named := other_level_iff check_a33ab50857a3_38 e
example : tests check_a33ab50857a3_38 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第三条（节选）　县级以上人民政府科学技术主管部门负责管理、指导、协调和服务本行政区域内科技成果转化的具体工作，其他有关部门按照各自职责做好科技成果转化的相关工作。
层级职责核对
-/
def check_47414119b925_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术主管部门"), false, .assignment, "管理、指导、协调和服务本行政区域内科技成果转化的具体工作，其他有关部门按照各自职责做好科技成果转化的相关工作"⟩
theorem rule_47414119b925_3 (e : Evidence) :
    review check_47414119b925_3 e = .differentLevel ↔
    (e check_47414119b925_3).area = .yes ∧ ∃ k, (e check_47414119b925_3).category = some k ∧
      k ∉ check_47414119b925_3.named := other_level_iff check_47414119b925_3 e
example : tests check_47414119b925_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十六条（节选）　县级以上人民政府应当制定政府公共文化服务考核指标，作为对政府相关负责人考核评价的重要内容；
层级履行核对
-/
def check_09ac27ab7732_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "制定政府公共文化服务考核指标，作为对政府相关负责人考核评价的重要内容"⟩
theorem rule_09ac27ab7732_26 (e : Evidence) :
    review check_09ac27ab7732_26 e = .differentLevel ↔
    (e check_09ac27ab7732_26).area = .yes ∧ ∃ k, (e check_09ac27ab7732_26).category = some k ∧
      k ∉ check_09ac27ab7732_26.named := other_level_iff check_09ac27ab7732_26 e
example : tests check_09ac27ab7732_26 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第五条（节选）　县级以上人民政府负责管理地震工作的部门或者机构和其他有关部门在本级人民政府的领导下，按照职责分工，各负其责，密切配合，共同做好本行政区域内的防震减灾工作。
层级职责核对
-/
def check_119536dbe657_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "管理地震工作的部门或者机构和其他有关部门在本级人民政府的领导下，按照职责分工，各负其责，密切配合，共同做好本行政区域内的防震减灾工作"⟩
theorem rule_119536dbe657_5 (e : Evidence) :
    review check_119536dbe657_5 e = .differentLevel ↔
    (e check_119536dbe657_5).area = .yes ∧ ∃ k, (e check_119536dbe657_5).category = some k ∧
      k ∉ check_119536dbe657_5.named := other_level_iff check_119536dbe657_5 e
example : tests check_119536dbe657_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第四条（节选）　省人民政府教育行政部门负责全省高等教育工作，其他有关部门按照各自职责做好有关的高等教育工作。
层级职责核对
-/
def check_d743c0f69e36_4 : Rule :=
  ⟨"省人民政府", [.province], (some "教育行政部门"), false, .assignment, "全省高等教育工作，其他有关部门按照各自职责做好有关的高等教育工作"⟩
theorem rule_d743c0f69e36_4 (e : Evidence) :
    review check_d743c0f69e36_4 e = .differentLevel ↔
    (e check_d743c0f69e36_4).area = .yes ∧ ∃ k, (e check_d743c0f69e36_4).category = some k ∧
      k ∉ check_d743c0f69e36_4.named := other_level_iff check_d743c0f69e36_4 e
example : tests check_d743c0f69e36_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责组织、指导、协调本行政区域内小型农田水利工作，发展和改革、财政、国土资源、农业等有关部门按照各自职责负责小型农田水利的有关工作。
层级职责核对
-/
def check_1dfa1eef3b32_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "组织、指导、协调本行政区域内小型农田水利工作，发展和改革、财政、国土资源、农业等有关部门按照各自职责负责小型农田水利的有关工作"⟩
theorem rule_1dfa1eef3b32_4 (e : Evidence) :
    review check_1dfa1eef3b32_4 e = .differentLevel ↔
    (e check_1dfa1eef3b32_4).area = .yes ∧ ∃ k, (e check_1dfa1eef3b32_4).category = some k ∧
      k ∉ check_1dfa1eef3b32_4.named := other_level_iff check_1dfa1eef3b32_4 e
example : tests check_1dfa1eef3b32_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第四条（节选）　县级以上人民政府散装水泥行政主管部门负责本行政区域内散装水泥推广应用的监督管理工作，其他有关部门按照各自职责做好有关工作。
层级职责核对
-/
def check_b23c350477b5_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "散装水泥行政主管部门"), false, .assignment, "本行政区域内散装水泥推广应用的监督管理工作，其他有关部门按照各自职责做好有关工作"⟩
theorem rule_b23c350477b5_4 (e : Evidence) :
    review check_b23c350477b5_4 e = .differentLevel ↔
    (e check_b23c350477b5_4).area = .yes ∧ ∃ k, (e check_b23c350477b5_4).category = some k ∧
      k ∉ check_b23c350477b5_4.named := other_level_iff check_b23c350477b5_4 e
example : tests check_b23c350477b5_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第三条（节选）　县级以上人民政府价格主管部门负责本行政区域内的服务价格工作，其他有关部门在各自职责范围内协助做好有关的服务价格工作。
层级职责核对
-/
def check_5b96e9738f0e_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "价格主管部门"), false, .assignment, "本行政区域内的服务价格工作，其他有关部门在各自职责范围内协助做好有关的服务价格工作"⟩
theorem rule_5b96e9738f0e_3 (e : Evidence) :
    review check_5b96e9738f0e_3 e = .differentLevel ↔
    (e check_5b96e9738f0e_3).area = .yes ∧ ∃ k, (e check_5b96e9738f0e_3).category = some k ∧
      k ∉ check_5b96e9738f0e_3.named := other_level_iff check_5b96e9738f0e_3 e
example : tests check_5b96e9738f0e_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第六条（节选）　县级以上人民政府林业行政主管部门负责林产品生产、初级加工质量安全监督管理工作，林产品质量安全管理机构具体负责林产品生产、初级加工质量安全监督管理工作。
层级职责核对
-/
def check_476285bee129_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业行政主管部门"), false, .assignment, "林产品生产、初级加工质量安全监督管理工作，林产品质量安全管理机构具体负责林产品生产、初级加工质量安全监督管理工作"⟩
theorem rule_476285bee129_6 (e : Evidence) :
    review check_476285bee129_6 e = .differentLevel ↔
    (e check_476285bee129_6).area = .yes ∧ ∃ k, (e check_476285bee129_6).category = some k ∧
      k ∉ check_476285bee129_6.named := other_level_iff check_476285bee129_6 e
example : tests check_476285bee129_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四条（节选）　省人民政府负责对洞庭湖保护实行统一领导和统筹协调，开展洞庭湖与湘资沅澧四水协同治理，建立洞庭湖保护目标责任制和考核评价制度，督促有关部门和下级人民政府依法履行洞庭湖保护职责。
层级职责核对
-/
def check_d5d34d1941fb_4 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "对洞庭湖保护实行统一领导和统筹协调，开展洞庭湖与湘资沅澧四水协同治理，建立洞庭湖保护目标责任制和考核评价制度，督促有关部门和下级人民政府依法履行洞庭湖保护职责"⟩
theorem rule_d5d34d1941fb_4 (e : Evidence) :
    review check_d5d34d1941fb_4 e = .differentLevel ↔
    (e check_d5d34d1941fb_4).area = .yes ∧ ∃ k, (e check_d5d34d1941fb_4).category = some k ∧
      k ∉ check_d5d34d1941fb_4.named := other_level_iff check_d5d34d1941fb_4 e
example : tests check_d5d34d1941fb_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十四条（节选）　省人民政府生态环境主管部门应当每月监测、评价洞庭湖湖体断面及湘资沅澧等主要入湖河流断面的水质状况并及时向社会公开。
层级履行核对
-/
def check_d5d34d1941fb_34 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .duty, "每月监测、评价洞庭湖湖体断面及湘资沅澧等主要入湖河流断面的水质状况并及时向社会公开"⟩
theorem rule_d5d34d1941fb_34 (e : Evidence) :
    review check_d5d34d1941fb_34 e = .differentLevel ↔
    (e check_d5d34d1941fb_34).area = .yes ∧ ∃ k, (e check_d5d34d1941fb_34).category = some k ∧
      k ∉ check_d5d34d1941fb_34.named := other_level_iff check_d5d34d1941fb_34 e
example : tests check_d5d34d1941fb_34 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第三条（节选）　县级以上人民政府林业主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划的制定、湿地开发利用的监督管理、湿地生态保护修复等工作，会同有关部门建立湿地保护专家咨询机制、湿地保护协作和信息通报机制。
层级职责核对
-/
def check_9e7caa90ef8e_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业主管部门"), false, .assignment, "本行政区域内湿地资源的监督管理，负责湿地保护规划的制定、湿地开发利用的监督管理、湿地生态保护修复等工作，会同有关部门建立湿地保护专家咨询机制、湿地保护协作和信息通报机制"⟩
theorem rule_9e7caa90ef8e_3 (e : Evidence) :
    review check_9e7caa90ef8e_3 e = .differentLevel ↔
    (e check_9e7caa90ef8e_3).area = .yes ∧ ∃ k, (e check_9e7caa90ef8e_3).category = some k ∧
      k ∉ check_9e7caa90ef8e_3.named := other_level_iff check_9e7caa90ef8e_3 e
example : tests check_9e7caa90ef8e_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第六条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内的科普工作，编制、实施科普工作规划和计划，部署工作，督促检查，对科普工作实行政策引导。
层级职责核对
-/
def check_b78ca03ad620_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术行政部门"), false, .assignment, "本行政区域内的科普工作，编制、实施科普工作规划和计划，部署工作，督促检查，对科普工作实行政策引导"⟩
theorem rule_b78ca03ad620_6 (e : Evidence) :
    review check_b78ca03ad620_6 e = .differentLevel ↔
    (e check_b78ca03ad620_6).area = .yes ∧ ∃ k, (e check_b78ca03ad620_6).category = some k ∧
      k ∉ check_b78ca03ad620_6.named := other_level_iff check_b78ca03ad620_6 e
example : tests check_b78ca03ad620_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第二十三条（节选）　省人民政府住房和城乡建设主管部门应当根据国家规定，结合本省实际，公布并及时更新本省绿色建筑技术、工艺、材料、设备的推广、限制、禁止使用目录。
层级履行核对
-/
def check_373c4c22b665_23 : Rule :=
  ⟨"省人民政府", [.province], (some "住房和城乡建设主管部门"), false, .duty, "根据国家规定，结合本省实际，公布并及时更新本省绿色建筑技术、工艺、材料、设备的推广、限制、禁止使用目录"⟩
theorem rule_373c4c22b665_23 (e : Evidence) :
    review check_373c4c22b665_23 e = .differentLevel ↔
    (e check_373c4c22b665_23).area = .yes ∧ ∃ k, (e check_373c4c22b665_23).category = some k ∧
      k ∉ check_373c4c22b665_23.named := other_level_iff check_373c4c22b665_23 e
example : tests check_373c4c22b665_23 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内铁路地界外铁路安全有关管理工作，落实有关护路联防责任和双段长责任。
层级职责核对
-/
def check_ae299a7a036a_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内铁路地界外铁路安全有关管理工作，落实有关护路联防责任和双段长责任"⟩
theorem rule_ae299a7a036a_6 (e : Evidence) :
    review check_ae299a7a036a_6 e = .differentLevel ↔
    (e check_ae299a7a036a_6).area = .yes ∧ ∃ k, (e check_ae299a7a036a_6).category = some k ∧
      k ∉ check_ae299a7a036a_6.named := other_level_iff check_ae299a7a036a_6 e
example : tests check_ae299a7a036a_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第八条（节选）　省人民政府交通运输部门负责出具地方铁路建设工程可行性研究的行业审查意见，负责地方铁路建设工程设计文件审查和招标投标、质量安全及造价监管、竣工验收等工程建设监管工作。
层级职责核对
-/
def check_ae299a7a036a_8 : Rule :=
  ⟨"省人民政府", [.province], (some "交通运输部门"), false, .assignment, "出具地方铁路建设工程可行性研究的行业审查意见，负责地方铁路建设工程设计文件审查和招标投标、质量安全及造价监管、竣工验收等工程建设监管工作"⟩
theorem rule_ae299a7a036a_8 (e : Evidence) :
    review check_ae299a7a036a_8 e = .differentLevel ↔
    (e check_ae299a7a036a_8).area = .yes ∧ ∃ k, (e check_ae299a7a036a_8).category = some k ∧
      k ∉ check_ae299a7a036a_8.named := other_level_iff check_ae299a7a036a_8 e
example : tests check_ae299a7a036a_8 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第六条（节选）　县级以上人民政府财政部门负责本行政区域的非税收入管理工作，按照管理权限审批设立非税收入项目，制定非税收入管理制度和政策，编制非税收入年度预算，组织非税收入收支、开展绩效评价和监督管理等工作。
层级职责核对
-/
def check_a3755dbfc8d0_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "本行政区域的非税收入管理工作，按照管理权限审批设立非税收入项目，制定非税收入管理制度和政策，编制非税收入年度预算，组织非税收入收支、开展绩效评价和监督管理等工作"⟩
theorem rule_a3755dbfc8d0_6 (e : Evidence) :
    review check_a3755dbfc8d0_6 e = .differentLevel ↔
    (e check_a3755dbfc8d0_6).area = .yes ∧ ∃ k, (e check_a3755dbfc8d0_6).category = some k ∧
      k ∉ check_a3755dbfc8d0_6.named := other_level_iff check_a3755dbfc8d0_6 e
example : tests check_a3755dbfc8d0_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第七条（节选）　县级以上人民政府应当建设全方位、全过程、全覆盖的预算绩效管理体系，强化事前绩效评估，严格绩效目标管理，完善预算绩效指标体系，加强绩效评价结果运用，促进绩效评价结果与完善政策、安排预算和改进管理相结合，将重要绩效目标与预算草案同步报送本级人民代表大会审查，将绩效评价结果与决算草案同步报送本级人民代表大会常务委员会审查。
层级履行核对
-/
def check_7f6c61f49d03_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "建设全方位、全过程、全覆盖的预算绩效管理体系，强化事前绩效评估，严格绩效目标管理，完善预算绩效指标体系，加强绩效评价结果运用，促进绩效评价结果与完善政策、安排预算和改进管理相结合，将重要绩效目标与预算草案同步报送本级人民代表大会审查，将绩效评价结果与决算草案同步报送本级人民代表大会常务委员会审查"⟩
theorem rule_7f6c61f49d03_7 (e : Evidence) :
    review check_7f6c61f49d03_7 e = .differentLevel ↔
    (e check_7f6c61f49d03_7).area = .yes ∧ ∃ k, (e check_7f6c61f49d03_7).category = some k ∧
      k ∉ check_7f6c61f49d03_7.named := other_level_iff check_7f6c61f49d03_7 e
example : tests check_7f6c61f49d03_7 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十七条（节选）　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议听取和审议本年度上一阶段预算执行情况报告前，向本级人民代表大会财政经济委员会、常务委员会预算工作委员会提交本年度上一阶段预算执行情况的报告。
层级履行核对
-/
def check_7f6c61f49d03_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "在本级人民代表大会常务委员会举行会议听取和审议本年度上一阶段预算执行情况报告前，向本级人民代表大会财政经济委员会、常务委员会预算工作委员会提交本年度上一阶段预算执行情况的报告"⟩
theorem rule_7f6c61f49d03_17 (e : Evidence) :
    review check_7f6c61f49d03_17 e = .differentLevel ↔
    (e check_7f6c61f49d03_17).area = .yes ∧ ∃ k, (e check_7f6c61f49d03_17).category = some k ∧
      k ∉ check_7f6c61f49d03_17.named := other_level_iff check_7f6c61f49d03_17 e
example : tests check_7f6c61f49d03_17 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
