import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第五条（节选）　浏阳河流域内县级人民政府水行政部门负责该行政区域河段的管理工作。
直接负责事项
-/
def check_9723e4b8a9b8_5 : Rule := ⟨.direct, "浏阳河流域内县级人民政府水行政部门", "该行政区域河段的管理工作"⟩
theorem rule_9723e4b8a9b8_5 (x : Record) :
    assess check_9723e4b8a9b8_5 x = .missing ↔
      x.inScope check_9723e4b8a9b8_5.office check_9723e4b8a9b8_5.matter = .yes ∧
      allocation check_9723e4b8a9b8_5 x = .yes ∧ x.performed check_9723e4b8a9b8_5.office check_9723e4b8a9b8_5.matter = .no :=
  missing_iff _ _
example : tests check_9723e4b8a9b8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第五条（节选）　发展和改革、公安、财政、住房和城乡建设、交通运输、商务、卫生健康、应急管理、市场监督管理、城市管理、物流与口岸、消防救援等相关部门按照各自职责，做好会展业促进的相关工作。
职责分工事项
-/
def check_3f2aa6336533_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、住房和城乡建设、交通运输、商务、卫生健康、应急管理、市场监督管理、城市管理、物流与口岸、消防救援等相关部门", "做好会展业促进的相关工作"⟩
theorem rule_3f2aa6336533_5 (x : Record) :
    assess check_3f2aa6336533_5 x = .missing ↔
      x.inScope check_3f2aa6336533_5.office check_3f2aa6336533_5.matter = .yes ∧
      allocation check_3f2aa6336533_5 x = .yes ∧ x.performed check_3f2aa6336533_5.office check_3f2aa6336533_5.matter = .no :=
  missing_iff _ _
example : tests check_3f2aa6336533_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第三条（节选）　工业和信息化管理部门负责本行政区域促进工程机械产业发展工作。
直接负责事项
-/
def check_7b42d3e9c05b_3 : Rule := ⟨.direct, "工业和信息化管理部门", "本行政区域促进工程机械产业发展工作"⟩
theorem rule_7b42d3e9c05b_3 (x : Record) :
    assess check_7b42d3e9c05b_3 x = .missing ↔
      x.inScope check_7b42d3e9c05b_3.office check_7b42d3e9c05b_3.matter = .yes ∧
      allocation check_7b42d3e9c05b_3 x = .yes ∧ x.performed check_7b42d3e9c05b_3.office check_7b42d3e9c05b_3.matter = .no :=
  missing_iff _ _
example : tests check_7b42d3e9c05b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第五条（节选）　自然资源和规划主管部门负责村民住宅建设的规划、农用地转用报批、住宅权属登记等管理服务工作。
直接负责事项
-/
def check_3b7e8ad42dc8_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "村民住宅建设的规划、农用地转用报批、住宅权属登记等管理服务工作"⟩
theorem rule_3b7e8ad42dc8_5 (x : Record) :
    assess check_3b7e8ad42dc8_5 x = .missing ↔
      x.inScope check_3b7e8ad42dc8_5.office check_3b7e8ad42dc8_5.matter = .yes ∧
      allocation check_3b7e8ad42dc8_5 x = .yes ∧ x.performed check_3b7e8ad42dc8_5.office check_3b7e8ad42dc8_5.matter = .no :=
  missing_iff _ _
example : tests check_3b7e8ad42dc8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第六条（节选）　市国土、房产、旅游、环保、园林、宗教、商贸、民政、工商、新闻出版、广播电视、教育、城市管理等行政管理部门应当按照各自的职责做好历史文化名城的保护和宣传工作。
职责分工事项
-/
def check_8cd18d6a2722_6 : Rule := ⟨.allocated, "市国土、房产、旅游、环保、园林、宗教、商贸、民政、工商、新闻出版、广播电视、教育、城市管理等行政管理部门", "做好历史文化名城的保护和宣传工作"⟩
theorem rule_8cd18d6a2722_6 (x : Record) :
    assess check_8cd18d6a2722_6 x = .missing ↔
      x.inScope check_8cd18d6a2722_6.office check_8cd18d6a2722_6.matter = .yes ∧
      allocation check_8cd18d6a2722_6 x = .yes ∧ x.performed check_8cd18d6a2722_6.office check_8cd18d6a2722_6.matter = .no :=
  missing_iff _ _
example : tests check_8cd18d6a2722_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第四条（节选）　市、县(市)建设行政主管部门负责本辖区内城乡建设档案工作的管理。
直接负责事项
-/
def check_f9d79e449f34_4 : Rule := ⟨.direct, "市、县(市)建设行政主管部门", "本辖区内城乡建设档案工作的管理"⟩
theorem rule_f9d79e449f34_4 (x : Record) :
    assess check_f9d79e449f34_4 x = .missing ↔
      x.inScope check_f9d79e449f34_4.office check_f9d79e449f34_4.matter = .yes ∧
      allocation check_f9d79e449f34_4 x = .yes ∧ x.performed check_f9d79e449f34_4.office check_f9d79e449f34_4.matter = .no :=
  missing_iff _ _
example : tests check_f9d79e449f34_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五条（节选）　市人民政府城市供水行政主管部门负责本市行政区域内的城市供水、节约用水管理工作。
直接负责事项
-/
def check_d905177eea96_5 : Rule := ⟨.direct, "市人民政府城市供水行政主管部门", "本市行政区域内的城市供水、节约用水管理工作"⟩
theorem rule_d905177eea96_5 (x : Record) :
    assess check_d905177eea96_5 x = .missing ↔
      x.inScope check_d905177eea96_5.office check_d905177eea96_5.matter = .yes ∧
      allocation check_d905177eea96_5 x = .yes ∧ x.performed check_d905177eea96_5.office check_d905177eea96_5.matter = .no :=
  missing_iff _ _
example : tests check_d905177eea96_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十二条（节选）　城市供水行政主管部门负责二次供水的监督管理工作；
直接负责事项
-/
def check_d905177eea96_22 : Rule := ⟨.direct, "城市供水行政主管部门", "二次供水的监督管理工作"⟩
theorem rule_d905177eea96_22 (x : Record) :
    assess check_d905177eea96_22 x = .missing ↔
      x.inScope check_d905177eea96_22.office check_d905177eea96_22.matter = .yes ∧
      allocation check_d905177eea96_22 x = .yes ∧ x.performed check_d905177eea96_22.office check_d905177eea96_22.matter = .no :=
  missing_iff _ _
example : tests check_d905177eea96_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四条（节选）　自然资源和规划、发改、工业和信息化、公安、财政、文旅广电、城管、应急管理、市场监督管理、人防、水行政等部门按照各自职责负责地下管线的相关具体工作。
职责分工事项
-/
def check_526bc4b7236d_4 : Rule := ⟨.allocated, "自然资源和规划、发改、工业和信息化、公安、财政、文旅广电、城管、应急管理、市场监督管理、人防、水行政等部门", "负责地下管线的相关具体工作"⟩
theorem rule_526bc4b7236d_4 (x : Record) :
    assess check_526bc4b7236d_4 x = .missing ↔
      x.inScope check_526bc4b7236d_4.office check_526bc4b7236d_4.matter = .yes ∧
      allocation check_526bc4b7236d_4 x = .yes ∧ x.performed check_526bc4b7236d_4.office check_526bc4b7236d_4.matter = .no :=
  missing_iff _ _
example : tests check_526bc4b7236d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第五条（节选）　市人民政府市容环境卫生行政管理部门负责本市城市市容和环境卫生管理工作。
直接负责事项
-/
def check_010ccf4d1ae8_5 : Rule := ⟨.direct, "市人民政府市容环境卫生行政管理部门", "本市城市市容和环境卫生管理工作"⟩
theorem rule_010ccf4d1ae8_5 (x : Record) :
    assess check_010ccf4d1ae8_5 x = .missing ↔
      x.inScope check_010ccf4d1ae8_5.office check_010ccf4d1ae8_5.matter = .yes ∧
      allocation check_010ccf4d1ae8_5 x = .yes ∧ x.performed check_010ccf4d1ae8_5.office check_010ccf4d1ae8_5.matter = .no :=
  missing_iff _ _
example : tests check_010ccf4d1ae8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第三条（节选）　市安全生产监督管理、城乡规划、城市管理和行政执法、公安、交通运输等行政主管部门和地方海事管理机构应当按照各自职责，依法做好城市桥梁、隧道安全管理的相关工作。
职责分工事项
-/
def check_96d06283357f_3 : Rule := ⟨.allocated, "市安全生产监督管理、城乡规划、城市管理和行政执法、公安、交通运输等行政主管部门和地方海事管理机构", "依法做好城市桥梁、隧道安全管理的相关工作"⟩
theorem rule_96d06283357f_3 (x : Record) :
    assess check_96d06283357f_3 x = .missing ↔
      x.inScope check_96d06283357f_3.office check_96d06283357f_3.matter = .yes ∧
      allocation check_96d06283357f_3 x = .yes ∧ x.performed check_96d06283357f_3.office check_96d06283357f_3.matter = .no :=
  missing_iff _ _
example : tests check_96d06283357f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第六条（节选）　自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、林业、卫生健康、教育、文化旅游广电、市场监督管理、水行政等管理部门应当按照各自职责，共同做好城市管理工作。
职责分工事项
-/
def check_936d43f730bf_6 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、林业、卫生健康、教育、文化旅游广电、市场监督管理、水行政等管理部门", "共同做好城市管理工作"⟩
theorem rule_936d43f730bf_6 (x : Record) :
    assess check_936d43f730bf_6 x = .missing ↔
      x.inScope check_936d43f730bf_6.office check_936d43f730bf_6.matter = .yes ∧
      allocation check_936d43f730bf_6 x = .yes ∧ x.performed check_936d43f730bf_6.office check_936d43f730bf_6.matter = .no :=
  missing_iff _ _
example : tests check_936d43f730bf_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十九条（节选）　各相关管理部门应当按照各自职责做好临时设摊经营区域的具体管理工作。
职责分工事项
-/
def check_936d43f730bf_19 : Rule := ⟨.allocated, "各相关管理部门", "做好临时设摊经营区域的具体管理工作"⟩
theorem rule_936d43f730bf_19 (x : Record) :
    assess check_936d43f730bf_19 x = .missing ↔
      x.inScope check_936d43f730bf_19.office check_936d43f730bf_19.matter = .yes ∧
      allocation check_936d43f730bf_19 x = .yes ∧ x.performed check_936d43f730bf_19.office check_936d43f730bf_19.matter = .no :=
  missing_iff _ _
example : tests check_936d43f730bf_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第五条（节选）　城市绿化行政主管部门负责城市绿化工作。
直接负责事项
-/
def check_d1bb891ad64f_5 : Rule := ⟨.direct, "城市绿化行政主管部门", "城市绿化工作"⟩
theorem rule_d1bb891ad64f_5 (x : Record) :
    assess check_d1bb891ad64f_5 x = .missing ↔
      x.inScope check_d1bb891ad64f_5.office check_d1bb891ad64f_5.matter = .yes ∧
      allocation check_d1bb891ad64f_5 x = .yes ∧ x.performed check_d1bb891ad64f_5.office check_d1bb891ad64f_5.matter = .no :=
  missing_iff _ _
example : tests check_d1bb891ad64f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第六条（节选）　民政行政主管部门负责居家养老服务工作的统筹组织、督促指导和监督管理。
直接负责事项
-/
def check_74641ee329ee_6 : Rule := ⟨.direct, "民政行政主管部门", "居家养老服务工作的统筹组织、督促指导和监督管理"⟩
theorem rule_74641ee329ee_6 (x : Record) :
    assess check_74641ee329ee_6 x = .missing ↔
      x.inScope check_74641ee329ee_6.office check_74641ee329ee_6.matter = .yes ∧
      allocation check_74641ee329ee_6 x = .yes ∧ x.performed check_74641ee329ee_6.office check_74641ee329ee_6.matter = .no :=
  missing_iff _ _
example : tests check_74641ee329ee_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十二条（节选）　公安、教育、住房和城乡建设、自然资源和规划、城市人居环境、生态环境、人力资源和社会保障、卫生健康、金融监管等部门应当按照各自职责加强对征地拆迁、工程建设、环境保护、教育培训、公共卫生、劳动关系、社会保障、金融借贷、信息网络等领域的风险防范。
职责分工事项
-/
def check_0031ec4127a1_22 : Rule := ⟨.allocated, "公安、教育、住房和城乡建设、自然资源和规划、城市人居环境、生态环境、人力资源和社会保障、卫生健康、金融监管等部门", "加强对征地拆迁、工程建设、环境保护、教育培训、公共卫生、劳动关系、社会保障、金融借贷、信息网络等领域的风险防范"⟩
theorem rule_0031ec4127a1_22 (x : Record) :
    assess check_0031ec4127a1_22 x = .missing ↔
      x.inScope check_0031ec4127a1_22.office check_0031ec4127a1_22.matter = .yes ∧
      allocation check_0031ec4127a1_22 x = .yes ∧ x.performed check_0031ec4127a1_22.office check_0031ec4127a1_22.matter = .no :=
  missing_iff _ _
example : tests check_0031ec4127a1_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十五条（节选）　有关国家机关应当按照各自职责，依法做好反有组织犯罪工作。
职责分工事项
-/
def check_0031ec4127a1_25 : Rule := ⟨.allocated, "有关国家机关", "依法做好反有组织犯罪工作"⟩
theorem rule_0031ec4127a1_25 (x : Record) :
    assess check_0031ec4127a1_25 x = .missing ↔
      x.inScope check_0031ec4127a1_25.office check_0031ec4127a1_25.matter = .yes ∧
      allocation check_0031ec4127a1_25 x = .yes ∧ x.performed check_0031ec4127a1_25.office check_0031ec4127a1_25.matter = .no :=
  missing_iff _ _
example : tests check_0031ec4127a1_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十六条（节选）　住房和城乡建设、市场监督管理、城市管理和综合执法等部门应当按照各自职责，负责经营性房屋建筑质量安全管理、监督和服务工作。
职责分工事项
-/
def check_0031ec4127a1_26 : Rule := ⟨.allocated, "住房和城乡建设、市场监督管理、城市管理和综合执法等部门", "负责经营性房屋建筑质量安全管理、监督和服务工作"⟩
theorem rule_0031ec4127a1_26 (x : Record) :
    assess check_0031ec4127a1_26 x = .missing ↔
      x.inScope check_0031ec4127a1_26.office check_0031ec4127a1_26.matter = .yes ∧
      allocation check_0031ec4127a1_26 x = .yes ∧ x.performed check_0031ec4127a1_26.office check_0031ec4127a1_26.matter = .no :=
  missing_iff _ _
example : tests check_0031ec4127a1_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十条（节选）　其他有关部门按照各自职责，负责大型群众性活动的安全工作。
职责分工事项
-/
def check_0031ec4127a1_30 : Rule := ⟨.allocated, "其他有关部门", "负责大型群众性活动的安全工作"⟩
theorem rule_0031ec4127a1_30 (x : Record) :
    assess check_0031ec4127a1_30 x = .missing ↔
      x.inScope check_0031ec4127a1_30.office check_0031ec4127a1_30.matter = .yes ∧
      allocation check_0031ec4127a1_30 x = .yes ∧ x.performed check_0031ec4127a1_30.office check_0031ec4127a1_30.matter = .no :=
  missing_iff _ _
example : tests check_0031ec4127a1_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十四条（节选）　市场监督管理部门负责对影响机动车和非道路移动机械排放大气污染物的燃料等有关产品的质量进行监督管理。
直接负责事项
-/
def check_007f4facfc71_24 : Rule := ⟨.direct, "市场监督管理部门", "对影响机动车和非道路移动机械排放大气污染物的燃料等有关产品的质量进行监督管理"⟩
theorem rule_007f4facfc71_24 (x : Record) :
    assess check_007f4facfc71_24 x = .missing ↔
      x.inScope check_007f4facfc71_24.office check_007f4facfc71_24.matter = .yes ∧
      allocation check_007f4facfc71_24 x = .yes ∧ x.performed check_007f4facfc71_24.office check_007f4facfc71_24.matter = .no :=
  missing_iff _ _
example : tests check_007f4facfc71_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第五条（节选）　发展与改革、规划、国土资源、财政、林业、卫生、农业、建设、工商、公安等各有关行政主管部门按照各自的职责，共同做好株树桥水库饮用水水源保护工作。
职责分工事项
-/
def check_d35091af297d_5 : Rule := ⟨.allocated, "发展与改革、规划、国土资源、财政、林业、卫生、农业、建设、工商、公安等各有关行政主管部门", "共同做好株树桥水库饮用水水源保护工作"⟩
theorem rule_d35091af297d_5 (x : Record) :
    assess check_d35091af297d_5 x = .missing ↔
      x.inScope check_d35091af297d_5.office check_d35091af297d_5.matter = .yes ∧
      allocation check_d35091af297d_5 x = .yes ∧ x.performed check_d35091af297d_5.office check_d35091af297d_5.matter = .no :=
  missing_iff _ _
example : tests check_d35091af297d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第六条（节选）　发展和改革、自然资源和规划、公安、财政、农业农村、林业、水行政、城市管理、文化旅游广电、住房和城乡建设、卫生健康等部门应当按照各自职责，做好长沙市湘江流域的水污染防治工作。
职责分工事项
-/
def check_4f541893adba_6 : Rule := ⟨.allocated, "发展和改革、自然资源和规划、公安、财政、农业农村、林业、水行政、城市管理、文化旅游广电、住房和城乡建设、卫生健康等部门", "做好长沙市湘江流域的水污染防治工作"⟩
theorem rule_4f541893adba_6 (x : Record) :
    assess check_4f541893adba_6 x = .missing ↔
      x.inScope check_4f541893adba_6.office check_4f541893adba_6.matter = .yes ∧
      allocation check_4f541893adba_6 x = .yes ∧ x.performed check_4f541893adba_6.office check_4f541893adba_6.matter = .no :=
  missing_iff _ _
example : tests check_4f541893adba_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第五条（节选）　水行政、生态环境、公安、旅游、林业、市场监督管理等部门和灰汤镇人民政府按照各自职责，协同做好灰汤地热资源的保护管理工作。
职责分工事项
-/
def check_6e79316bbad8_5 : Rule := ⟨.allocated, "水行政、生态环境、公安、旅游、林业、市场监督管理等部门和灰汤镇人民政府", "协同做好灰汤地热资源的保护管理工作"⟩
theorem rule_6e79316bbad8_5 (x : Record) :
    assess check_6e79316bbad8_5 x = .missing ↔
      x.inScope check_6e79316bbad8_5.office check_6e79316bbad8_5.matter = .yes ∧
      allocation check_6e79316bbad8_5 x = .yes ∧ x.performed check_6e79316bbad8_5.office check_6e79316bbad8_5.matter = .no :=
  missing_iff _ _
example : tests check_6e79316bbad8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第四条（节选）　长沙市及浏阳市、宁乡市人民政府应急管理行政主管部门负责辖区内烟花爆竹安全生产综合监督管理工作。
直接负责事项
-/
def check_414fb8b19e32_4 : Rule := ⟨.direct, "长沙市及浏阳市、宁乡市人民政府应急管理行政主管部门", "辖区内烟花爆竹安全生产综合监督管理工作"⟩
theorem rule_414fb8b19e32_4 (x : Record) :
    assess check_414fb8b19e32_4 x = .missing ↔
      x.inScope check_414fb8b19e32_4.office check_414fb8b19e32_4.matter = .yes ∧
      allocation check_414fb8b19e32_4 x = .yes ∧ x.performed check_414fb8b19e32_4.office check_414fb8b19e32_4.matter = .no :=
  missing_iff _ _
example : tests check_414fb8b19e32_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、商务、市场监督管理等部门按照各自职责，负责生活垃圾管理相关工作。
职责分工事项
-/
def check_9a13eacbc090_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、商务、市场监督管理等部门", "负责生活垃圾管理相关工作"⟩
theorem rule_9a13eacbc090_5 (x : Record) :
    assess check_9a13eacbc090_5 x = .missing ↔
      x.inScope check_9a13eacbc090_5.office check_9a13eacbc090_5.matter = .yes ∧
      allocation check_9a13eacbc090_5 x = .yes ∧ x.performed check_9a13eacbc090_5.office check_9a13eacbc090_5.matter = .no :=
  missing_iff _ _
example : tests check_9a13eacbc090_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六条（节选）　街道办事处、乡（镇）人民政府负责辖区内生活垃圾减量和分类投放、分类收集等工作的组织落实和指导、监督。
直接负责事项
-/
def check_9a13eacbc090_6 : Rule := ⟨.direct, "街道办事处、乡（镇）人民政府", "辖区内生活垃圾减量和分类投放、分类收集等工作的组织落实和指导、监督"⟩
theorem rule_9a13eacbc090_6 (x : Record) :
    assess check_9a13eacbc090_6 x = .missing ↔
      x.inScope check_9a13eacbc090_6.office check_9a13eacbc090_6.matter = .yes ∧
      allocation check_9a13eacbc090_6 x = .yes ∧ x.performed check_9a13eacbc090_6.office check_9a13eacbc090_6.matter = .no :=
  missing_iff _ _
example : tests check_9a13eacbc090_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十四条（节选）　住房和城乡建设部门负责物业服务企业履行生活垃圾分类投放管理责任人义务和住宅小区生活垃圾收集设施建设的监督管理。
直接负责事项
-/
def check_9a13eacbc090_44 : Rule := ⟨.direct, "住房和城乡建设部门", "物业服务企业履行生活垃圾分类投放管理责任人义务和住宅小区生活垃圾收集设施建设的监督管理"⟩
theorem rule_9a13eacbc090_44 (x : Record) :
    assess check_9a13eacbc090_44 x = .missing ↔
      x.inScope check_9a13eacbc090_44.office check_9a13eacbc090_44.matter = .yes ∧
      allocation check_9a13eacbc090_44 x = .yes ∧ x.performed check_9a13eacbc090_44.office check_9a13eacbc090_44.matter = .no :=
  missing_iff _ _
example : tests check_9a13eacbc090_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第三条（节选）　著作权主管部门负责著作权保护工作；
直接负责事项
-/
def check_ca2a12bef409_3 : Rule := ⟨.direct, "著作权主管部门", "著作权保护工作"⟩
theorem rule_ca2a12bef409_3 (x : Record) :
    assess check_ca2a12bef409_3 x = .missing ↔
      x.inScope check_ca2a12bef409_3.office check_ca2a12bef409_3.matter = .yes ∧
      allocation check_ca2a12bef409_3 x = .yes ∧ x.performed check_ca2a12bef409_3.office check_ca2a12bef409_3.matter = .no :=
  missing_iff _ _
example : tests check_ca2a12bef409_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第五条（节选）　工业和信息化部门负责自动驾驶汽车发展工作的组织实施和指导督促。
直接负责事项
-/
def check_4f34282a3343_5 : Rule := ⟨.direct, "工业和信息化部门", "自动驾驶汽车发展工作的组织实施和指导督促"⟩
theorem rule_4f34282a3343_5 (x : Record) :
    assess check_4f34282a3343_5 x = .missing ↔
      x.inScope check_4f34282a3343_5.office check_4f34282a3343_5.matter = .yes ∧
      allocation check_4f34282a3343_5 x = .yes ∧ x.performed check_4f34282a3343_5.office check_4f34282a3343_5.matter = .no :=
  missing_iff _ _
example : tests check_4f34282a3343_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第三条（节选）　自然资源和规划、市场监督管理、住房和城乡建设、城市管理等部门应当在各自职责范围内，做好餐饮业油烟污染防治的有关监督管理工作。
职责分工事项
-/
def check_50fd231f0d79_3 : Rule := ⟨.allocated, "自然资源和规划、市场监督管理、住房和城乡建设、城市管理等部门", "做好餐饮业油烟污染防治的有关监督管理工作"⟩
theorem rule_50fd231f0d79_3 (x : Record) :
    assess check_50fd231f0d79_3 x = .missing ↔
      x.inScope check_50fd231f0d79_3.office check_50fd231f0d79_3.matter = .yes ∧
      allocation check_50fd231f0d79_3 x = .yes ∧ x.performed check_50fd231f0d79_3.office check_50fd231f0d79_3.matter = .no :=
  missing_iff _ _
example : tests check_50fd231f0d79_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
