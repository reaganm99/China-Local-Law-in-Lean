import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十条（节选）　市人民政府负责统筹、规划、组织、协调、服务示范区的建设与发展。
直接负责事项
-/
def check_735b9808b856_10 : Rule := ⟨.direct, "市人民政府", "统筹、规划、组织、协调、服务示范区的建设与发展"⟩
theorem rule_735b9808b856_10 (x : Record) :
    assess check_735b9808b856_10 x = .missing ↔
      x.inScope check_735b9808b856_10.office check_735b9808b856_10.matter = .yes ∧
      allocation check_735b9808b856_10 x = .yes ∧ x.performed check_735b9808b856_10.office check_735b9808b856_10.matter = .no :=
  missing_iff _ _
example : tests check_735b9808b856_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十四条（节选）　市和区、县人民政府及有关部门在各自职责范围内负责组织实施相关规划。
职责分工事项
-/
def check_735b9808b856_54 : Rule := ⟨.allocated, "市和区、县人民政府及有关部门", "负责组织实施相关规划"⟩
theorem rule_735b9808b856_54 (x : Record) :
    assess check_735b9808b856_54 x = .missing ↔
      x.inScope check_735b9808b856_54.office check_735b9808b856_54.matter = .yes ∧
      allocation check_735b9808b856_54 x = .yes ∧ x.performed check_735b9808b856_54.office check_735b9808b856_54.matter = .no :=
  missing_iff _ _
example : tests check_735b9808b856_54 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第六条（节选）　规划和自然资源、住房城乡建设、财政、文化和旅游、园林绿化、交通、水务、教育、城市管理等有关部门应当按照各自职责，做好北京中轴线保护相关工作。
职责分工事项
-/
def check_b7cac74d8305_6 : Rule := ⟨.allocated, "规划和自然资源、住房城乡建设、财政、文化和旅游、园林绿化、交通、水务、教育、城市管理等有关部门", "做好北京中轴线保护相关工作"⟩
theorem rule_b7cac74d8305_6 (x : Record) :
    assess check_b7cac74d8305_6 x = .missing ↔
      x.inScope check_b7cac74d8305_6.office check_b7cac74d8305_6.matter = .yes ∧
      allocation check_b7cac74d8305_6 x = .yes ∧ x.performed check_b7cac74d8305_6.office check_b7cac74d8305_6.matter = .no :=
  missing_iff _ _
example : tests check_b7cac74d8305_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第七条（节选）　农业农村主管部门负责指导历史文化名村和传统村落的保护发展。
直接负责事项
-/
def check_dfbd274d6aa0_7 : Rule := ⟨.direct, "农业农村主管部门", "指导历史文化名村和传统村落的保护发展"⟩
theorem rule_dfbd274d6aa0_7 (x : Record) :
    assess check_dfbd274d6aa0_7 x = .missing ↔
      x.inScope check_dfbd274d6aa0_7.office check_dfbd274d6aa0_7.matter = .yes ∧
      allocation check_dfbd274d6aa0_7 x = .yes ∧ x.performed check_dfbd274d6aa0_7.office check_dfbd274d6aa0_7.matter = .no :=
  missing_iff _ _
example : tests check_dfbd274d6aa0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第三条（节选）　市司法行政部门负责协调推进国际商事仲裁中心建设工作。
直接负责事项
-/
def check_fa5052356a3c_3 : Rule := ⟨.direct, "市司法行政部门", "协调推进国际商事仲裁中心建设工作"⟩
theorem rule_fa5052356a3c_3 (x : Record) :
    assess check_fa5052356a3c_3 x = .missing ↔
      x.inScope check_fa5052356a3c_3.office check_fa5052356a3c_3.matter = .yes ∧
      allocation check_fa5052356a3c_3 x = .yes ∧ x.performed check_fa5052356a3c_3.office check_fa5052356a3c_3.matter = .no :=
  missing_iff _ _
example : tests check_fa5052356a3c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第五条（节选）　市专利管理部门负责本行政区域内的专利工作。
直接负责事项
-/
def check_a8bf81800eda_5 : Rule := ⟨.direct, "市专利管理部门", "本行政区域内的专利工作"⟩
theorem rule_a8bf81800eda_5 (x : Record) :
    assess check_a8bf81800eda_5 x = .missing ↔
      x.inScope check_a8bf81800eda_5.office check_a8bf81800eda_5.matter = .yes ∧
      allocation check_a8bf81800eda_5 x = .yes ∧ x.performed check_a8bf81800eda_5.office check_a8bf81800eda_5.matter = .no :=
  missing_iff _ _
example : tests check_a8bf81800eda_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五条（节选）　市、区农业农村部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_9233738b5baf_5 : Rule := ⟨.direct, "市、区农业农村部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_9233738b5baf_5 (x : Record) :
    assess check_9233738b5baf_5 x = .missing ↔
      x.inScope check_9233738b5baf_5.office check_9233738b5baf_5.matter = .yes ∧
      allocation check_9233738b5baf_5 x = .yes ∧ x.performed check_9233738b5baf_5.office check_9233738b5baf_5.matter = .no :=
  missing_iff _ _
example : tests check_9233738b5baf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三条（节选）　市、区卫生健康部门负责本行政区域内的计划生育和与计划生育有关的人口工作。
直接负责事项
-/
def check_5640cfd8d364_3 : Rule := ⟨.direct, "市、区卫生健康部门", "本行政区域内的计划生育和与计划生育有关的人口工作"⟩
theorem rule_5640cfd8d364_3 (x : Record) :
    assess check_5640cfd8d364_3 x = .missing ↔
      x.inScope check_5640cfd8d364_3.office check_5640cfd8d364_3.matter = .yes ∧
      allocation check_5640cfd8d364_3 x = .yes ∧ x.performed check_5640cfd8d364_3.office check_5640cfd8d364_3.matter = .no :=
  missing_iff _ _
example : tests check_5640cfd8d364_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第八条（节选）　市、区卫生健康部门负责本行政区域人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_5640cfd8d364_8 : Rule := ⟨.direct, "市、区卫生健康部门", "本行政区域人口与计划生育实施方案的日常工作"⟩
theorem rule_5640cfd8d364_8 (x : Record) :
    assess check_5640cfd8d364_8 x = .missing ↔
      x.inScope check_5640cfd8d364_8.office check_5640cfd8d364_8.matter = .yes ∧
      allocation check_5640cfd8d364_8 x = .yes ∧ x.performed check_5640cfd8d364_8.office check_5640cfd8d364_8.matter = .no :=
  missing_iff _ _
example : tests check_5640cfd8d364_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十一条（节选）　民政、规划自然资源、住房和城乡建设、市场监督管理、应急管理、公安等部门和消防救援机构按照各自职责履行监管责任。
职责分工事项
-/
def check_5640cfd8d364_21 : Rule := ⟨.allocated, "民政、规划自然资源、住房和城乡建设、市场监督管理、应急管理、公安等部门和消防救援机构", "履行监管责任"⟩
theorem rule_5640cfd8d364_21 (x : Record) :
    assess check_5640cfd8d364_21 x = .missing ↔
      x.inScope check_5640cfd8d364_21.office check_5640cfd8d364_21.matter = .yes ∧
      allocation check_5640cfd8d364_21 x = .yes ∧ x.performed check_5640cfd8d364_21.office check_5640cfd8d364_21.matter = .no :=
  missing_iff _ _
example : tests check_5640cfd8d364_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十一条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构负责重点督促办理的具体工作。
直接负责事项
-/
def check_c744bcdb48a6_31 : Rule := ⟨.direct, "市人民代表大会有关专门委员会、常务委员会有关工作机构", "重点督促办理的具体工作"⟩
theorem rule_c744bcdb48a6_31 (x : Record) :
    assess check_c744bcdb48a6_31 x = .missing ↔
      x.inScope check_c744bcdb48a6_31.office check_c744bcdb48a6_31.matter = .yes ∧
      allocation check_c744bcdb48a6_31 x = .yes ∧ x.performed check_c744bcdb48a6_31.office check_c744bcdb48a6_31.matter = .no :=
  missing_iff _ _
example : tests check_c744bcdb48a6_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第六条（节选）　发展计划、规划、建设、市政管理、公安、民政、交通、国土房管、卫生、教育、工商行政、税务、通信管理、广播电视等部门按照各自的职责依法做好人民防空工作。
职责分工事项
-/
def check_233cc09763ac_6 : Rule := ⟨.allocated, "发展计划、规划、建设、市政管理、公安、民政、交通、国土房管、卫生、教育、工商行政、税务、通信管理、广播电视等部门", "依法做好人民防空工作"⟩
theorem rule_233cc09763ac_6 (x : Record) :
    assess check_233cc09763ac_6 x = .missing ↔
      x.inScope check_233cc09763ac_6.office check_233cc09763ac_6.matter = .yes ∧
      allocation check_233cc09763ac_6 x = .yes ∧ x.performed check_233cc09763ac_6.office check_233cc09763ac_6.matter = .no :=
  missing_iff _ _
example : tests check_233cc09763ac_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十四条（节选）　市和区、县人民政府负责组织为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等单独修建的地下防护建筑的建设。
直接负责事项
-/
def check_233cc09763ac_14 : Rule := ⟨.direct, "市和区、县人民政府", "组织为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等单独修建的地下防护建筑的建设"⟩
theorem rule_233cc09763ac_14 (x : Record) :
    assess check_233cc09763ac_14 x = .missing ↔
      x.inScope check_233cc09763ac_14.office check_233cc09763ac_14.matter = .yes ∧
      allocation check_233cc09763ac_14 x = .yes ∧ x.performed check_233cc09763ac_14.office check_233cc09763ac_14.matter = .no :=
  missing_iff _ _
example : tests check_233cc09763ac_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四条（节选）　有关政府部门依照各自职责，做好优化营商环境的相关工作。
职责分工事项
-/
def check_00d0640f5c72_4 : Rule := ⟨.allocated, "有关政府部门", "做好优化营商环境的相关工作"⟩
theorem rule_00d0640f5c72_4 (x : Record) :
    assess check_00d0640f5c72_4 x = .missing ↔
      x.inScope check_00d0640f5c72_4.office check_00d0640f5c72_4.matter = .yes ∧
      allocation check_00d0640f5c72_4 x = .yes ∧ x.performed check_00d0640f5c72_4.office check_00d0640f5c72_4.matter = .no :=
  missing_iff _ _
example : tests check_00d0640f5c72_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第七条（节选）　住房和城乡建设或者房屋主管部门负责住房租赁综合监督管理以及住房租赁经营、房地产经纪行业管理。
直接负责事项
-/
def check_22d355d9b812_7 : Rule := ⟨.direct, "住房和城乡建设或者房屋主管部门", "住房租赁综合监督管理以及住房租赁经营、房地产经纪行业管理"⟩
theorem rule_22d355d9b812_7 (x : Record) :
    assess check_22d355d9b812_7 x = .missing ↔
      x.inScope check_22d355d9b812_7.office check_22d355d9b812_7.matter = .yes ∧
      allocation check_22d355d9b812_7 x = .yes ∧ x.performed check_22d355d9b812_7.office check_22d355d9b812_7.matter = .no :=
  missing_iff _ _
example : tests check_22d355d9b812_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第七条（节选）　教育、体育、科技、发展改革、财政、规划自然资源等有关部门在各自职责范围内做好公共文化服务相关工作。
职责分工事项
-/
def check_70b7445c1a91_7 : Rule := ⟨.allocated, "教育、体育、科技、发展改革、财政、规划自然资源等有关部门", "做好公共文化服务相关工作"⟩
theorem rule_70b7445c1a91_7 (x : Record) :
    assess check_70b7445c1a91_7 x = .missing ↔
      x.inScope check_70b7445c1a91_7.office check_70b7445c1a91_7.matter = .yes ∧
      allocation check_70b7445c1a91_7 x = .yes ∧ x.performed check_70b7445c1a91_7.office check_70b7445c1a91_7.matter = .no :=
  missing_iff _ _
example : tests check_70b7445c1a91_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四条（节选）　市公路管理机构负责国道、市道、县道的管理工作。
直接负责事项
-/
def check_45c91a7b44e6_4 : Rule := ⟨.direct, "市公路管理机构", "国道、市道、县道的管理工作"⟩
theorem rule_45c91a7b44e6_4 (x : Record) :
    assess check_45c91a7b44e6_4 x = .missing ↔
      x.inScope check_45c91a7b44e6_4.office check_45c91a7b44e6_4.matter = .yes ∧
      allocation check_45c91a7b44e6_4 x = .yes ∧ x.performed check_45c91a7b44e6_4.office check_45c91a7b44e6_4.matter = .no :=
  missing_iff _ _
example : tests check_45c91a7b44e6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十四条（节选）　市公路管理机构及其派出机构负责公路突发事件应急处理的组织工作；
直接负责事项
-/
def check_45c91a7b44e6_54 : Rule := ⟨.direct, "市公路管理机构及其派出机构", "公路突发事件应急处理的组织工作"⟩
theorem rule_45c91a7b44e6_54 (x : Record) :
    assess check_45c91a7b44e6_54 x = .missing ↔
      x.inScope check_45c91a7b44e6_54.office check_45c91a7b44e6_54.matter = .yes ∧
      allocation check_45c91a7b44e6_54 x = .yes ∧ x.performed check_45c91a7b44e6_54.office check_45c91a7b44e6_54.matter = .no :=
  missing_iff _ _
example : tests check_45c91a7b44e6_54 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四条（节选）　市和区人民政府有关部门应当按照各自的职责分工，共同做好农业机械化促进和农业机械安全监督管理工作。
职责分工事项
-/
def check_7a1870422274_4 : Rule := ⟨.allocated, "市和区人民政府有关部门", "共同做好农业机械化促进和农业机械安全监督管理工作"⟩
theorem rule_7a1870422274_4 (x : Record) :
    assess check_7a1870422274_4 x = .missing ↔
      x.inScope check_7a1870422274_4.office check_7a1870422274_4.matter = .yes ∧
      allocation check_7a1870422274_4 x = .yes ∧ x.performed check_7a1870422274_4.office check_7a1870422274_4.matter = .no :=
  missing_iff _ _
example : tests check_7a1870422274_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三条（节选）　市交通行政主管部门所属的市区管理处和郊区县交通行政主管部门负责本行政区域内出租汽车的日常管理工作。
直接负责事项
-/
def check_c78ade3f8e20_3 : Rule := ⟨.direct, "市交通行政主管部门所属的市区管理处和郊区县交通行政主管部门", "本行政区域内出租汽车的日常管理工作"⟩
theorem rule_c78ade3f8e20_3 (x : Record) :
    assess check_c78ade3f8e20_3 x = .missing ↔
      x.inScope check_c78ade3f8e20_3.office check_c78ade3f8e20_3.matter = .yes ∧
      allocation check_c78ade3f8e20_3 x = .yes ∧ x.performed check_c78ade3f8e20_3.office check_c78ade3f8e20_3.matter = .no :=
  missing_iff _ _
example : tests check_c78ade3f8e20_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十六条（节选）　常务委员会有关工作机构负责督促立法规划和立法计划的落实。
直接负责事项
-/
def check_8d2ac0144783_16 : Rule := ⟨.direct, "常务委员会有关工作机构", "督促立法规划和立法计划的落实"⟩
theorem rule_8d2ac0144783_16 (x : Record) :
    assess check_8d2ac0144783_16 x = .missing ↔
      x.inScope check_8d2ac0144783_16.office check_8d2ac0144783_16.matter = .yes ∧
      allocation check_8d2ac0144783_16 x = .yes ∧ x.performed check_8d2ac0144783_16.office check_8d2ac0144783_16.matter = .no :=
  missing_iff _ _
example : tests check_8d2ac0144783_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第六条（节选）　公安、地方金融监管等部门按照各自职责，做好预付卡监督管理相关工作。
职责分工事项
-/
def check_490acade2619_6 : Rule := ⟨.allocated, "公安、地方金融监管等部门", "做好预付卡监督管理相关工作"⟩
theorem rule_490acade2619_6 (x : Record) :
    assess check_490acade2619_6 x = .missing ↔
      x.inScope check_490acade2619_6.office check_490acade2619_6.matter = .yes ∧
      allocation check_490acade2619_6 x = .yes ∧ x.performed check_490acade2619_6.office check_490acade2619_6.matter = .no :=
  missing_iff _ _
example : tests check_490acade2619_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第六条（节选）　市、区经济和信息化、规划和自然资源、教育、科学技术等主管部门在各自职责范围内负责危险废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_e7a45bffd17e_6 : Rule := ⟨.allocated, "市、区经济和信息化、规划和自然资源、教育、科学技术等主管部门", "负责危险废物污染环境防治的监督管理工作"⟩
theorem rule_e7a45bffd17e_6 (x : Record) :
    assess check_e7a45bffd17e_6 x = .missing ↔
      x.inScope check_e7a45bffd17e_6.office check_e7a45bffd17e_6.matter = .yes ∧
      allocation check_e7a45bffd17e_6 x = .yes ∧ x.performed check_e7a45bffd17e_6.office check_e7a45bffd17e_6.matter = .no :=
  missing_iff _ _
example : tests check_e7a45bffd17e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第三条（节选）　市和区园林绿化部门负责本行政区域内古树名木的保护管理工作。
直接负责事项
-/
def check_f821c3e47422_3 : Rule := ⟨.direct, "市和区园林绿化部门", "本行政区域内古树名木的保护管理工作"⟩
theorem rule_f821c3e47422_3 (x : Record) :
    assess check_f821c3e47422_3 x = .missing ↔
      x.inScope check_f821c3e47422_3.office check_f821c3e47422_3.matter = .yes ∧
      allocation check_f821c3e47422_3 x = .yes ∧ x.performed check_f821c3e47422_3.office check_f821c3e47422_3.matter = .no :=
  missing_iff _ _
example : tests check_f821c3e47422_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第五条（节选）　市、区发展改革部门负责本行政区域内可再生能源开发利用的管理工作。
直接负责事项
-/
def check_b70f2588d1a3_5 : Rule := ⟨.direct, "市、区发展改革部门", "本行政区域内可再生能源开发利用的管理工作"⟩
theorem rule_b70f2588d1a3_5 (x : Record) :
    assess check_b70f2588d1a3_5 x = .missing ↔
      x.inScope check_b70f2588d1a3_5.office check_b70f2588d1a3_5.matter = .yes ∧
      allocation check_b70f2588d1a3_5 x = .yes ∧ x.performed check_b70f2588d1a3_5.office check_b70f2588d1a3_5.matter = .no :=
  missing_iff _ _
example : tests check_b70f2588d1a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第四条（节选）　生态环境、卫生健康、民政、财政、市场监督管理、科技、人力资源和社会保障、教育等行政管理部门按照各自职责，做好司法鉴定管理的相关工作。
职责分工事项
-/
def check_366595abd7c7_4 : Rule := ⟨.allocated, "生态环境、卫生健康、民政、财政、市场监督管理、科技、人力资源和社会保障、教育等行政管理部门", "做好司法鉴定管理的相关工作"⟩
theorem rule_366595abd7c7_4 (x : Record) :
    assess check_366595abd7c7_4 x = .missing ↔
      x.inScope check_366595abd7c7_4.office check_366595abd7c7_4.matter = .yes ∧
      allocation check_366595abd7c7_4 x = .yes ∧ x.performed check_366595abd7c7_4.office check_366595abd7c7_4.matter = .no :=
  missing_iff _ _
example : tests check_366595abd7c7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十九条（节选）　常务委员会办事机构负责备案审查工作的档案管理、信息化建设。
直接负责事项
-/
def check_40a96db71e92_49 : Rule := ⟨.direct, "常务委员会办事机构", "备案审查工作的档案管理、信息化建设"⟩
theorem rule_40a96db71e92_49 (x : Record) :
    assess check_40a96db71e92_49 x = .missing ↔
      x.inScope check_40a96db71e92_49.office check_40a96db71e92_49.matter = .yes ∧
      allocation check_40a96db71e92_49 x = .yes ∧ x.performed check_40a96db71e92_49.office check_40a96db71e92_49.matter = .no :=
  missing_iff _ _
example : tests check_40a96db71e92_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第五条（节选）　市政府外事部门负责国际交往语言环境建设的组织、协调、推进、监督管理等工作。
直接负责事项
-/
def check_e7e0c051a5c6_5 : Rule := ⟨.direct, "市政府外事部门", "国际交往语言环境建设的组织、协调、推进、监督管理等工作"⟩
theorem rule_e7e0c051a5c6_5 (x : Record) :
    assess check_e7e0c051a5c6_5 x = .missing ↔
      x.inScope check_e7e0c051a5c6_5.office check_e7e0c051a5c6_5.matter = .yes ∧
      allocation check_e7e0c051a5c6_5 x = .yes ∧ x.performed check_e7e0c051a5c6_5.office check_e7e0c051a5c6_5.matter = .no :=
  missing_iff _ _
example : tests check_e7e0c051a5c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第四条（节选）　本市教育、科技等行政主管部门在各自职责范围内对学校图书馆、科学研究机构图书馆以及其他各类图书馆工作进行管理。
职责分工事项
-/
def check_f4d13b260f20_4 : Rule := ⟨.allocated, "本市教育、科技等行政主管部门", "对学校图书馆、科学研究机构图书馆以及其他各类图书馆工作进行管理"⟩
theorem rule_f4d13b260f20_4 (x : Record) :
    assess check_f4d13b260f20_4 x = .missing ↔
      x.inScope check_f4d13b260f20_4.office check_f4d13b260f20_4.matter = .yes ∧
      allocation check_f4d13b260f20_4 x = .yes ∧ x.performed check_f4d13b260f20_4.office check_f4d13b260f20_4.matter = .no :=
  missing_iff _ _
example : tests check_f4d13b260f20_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第五条（节选）　住房城乡建设、水务、应急管理、经济和信息化等部门在各自职责范围内对土壤污染防治工作实施监督管理。
职责分工事项
-/
def check_d51425112e1d_5 : Rule := ⟨.allocated, "住房城乡建设、水务、应急管理、经济和信息化等部门", "对土壤污染防治工作实施监督管理"⟩
theorem rule_d51425112e1d_5 (x : Record) :
    assess check_d51425112e1d_5 x = .missing ↔
      x.inScope check_d51425112e1d_5.office check_d51425112e1d_5.matter = .yes ∧
      allocation check_d51425112e1d_5 x = .yes ∧ x.performed check_d51425112e1d_5.office check_d51425112e1d_5.matter = .no :=
  missing_iff _ _
example : tests check_d51425112e1d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十条（节选）　市生态环境部门负责完善本市建设用地土壤污染风险管控和修复等技术规范。
直接负责事项
-/
def check_d51425112e1d_10 : Rule := ⟨.direct, "市生态环境部门", "完善本市建设用地土壤污染风险管控和修复等技术规范"⟩
theorem rule_d51425112e1d_10 (x : Record) :
    assess check_d51425112e1d_10 x = .missing ↔
      x.inScope check_d51425112e1d_10.office check_d51425112e1d_10.matter = .yes ∧
      allocation check_d51425112e1d_10 x = .yes ∧ x.performed check_d51425112e1d_10.office check_d51425112e1d_10.matter = .no :=
  missing_iff _ _
example : tests check_d51425112e1d_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第七条（节选）　公安、市场监督管理、通信管理、网信及行业主管等部门按照各自职责做好地方金融监督管理相关工作。
职责分工事项
-/
def check_29dd9e4fd8af_7 : Rule := ⟨.allocated, "公安、市场监督管理、通信管理、网信及行业主管等部门", "做好地方金融监督管理相关工作"⟩
theorem rule_29dd9e4fd8af_7 (x : Record) :
    assess check_29dd9e4fd8af_7 x = .missing ↔
      x.inScope check_29dd9e4fd8af_7.office check_29dd9e4fd8af_7.matter = .yes ∧
      allocation check_29dd9e4fd8af_7 x = .yes ∧ x.performed check_29dd9e4fd8af_7.office check_29dd9e4fd8af_7.matter = .no :=
  missing_iff _ _
example : tests check_29dd9e4fd8af_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八条（节选）　市规划自然资源主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_6265f046b122_8 : Rule := ⟨.direct, "市规划自然资源主管部门", "本市城乡规划管理工作"⟩
theorem rule_6265f046b122_8 (x : Record) :
    assess check_6265f046b122_8 x = .missing ↔
      x.inScope check_6265f046b122_8.office check_6265f046b122_8.matter = .yes ∧
      allocation check_6265f046b122_8 x = .yes ∧ x.performed check_6265f046b122_8.office check_6265f046b122_8.matter = .no :=
  missing_iff _ _
example : tests check_6265f046b122_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十一条（节选）　区人民政府和乡镇人民政府负责本行政区域内控制违法建设工作。
直接负责事项
-/
def check_6265f046b122_61 : Rule := ⟨.direct, "区人民政府和乡镇人民政府", "本行政区域内控制违法建设工作"⟩
theorem rule_6265f046b122_61 (x : Record) :
    assess check_6265f046b122_61 x = .missing ↔
      x.inScope check_6265f046b122_61.office check_6265f046b122_61.matter = .yes ∧
      allocation check_6265f046b122_61 x = .yes ∧ x.performed check_6265f046b122_61.office check_6265f046b122_61.matter = .no :=
  missing_iff _ _
example : tests check_6265f046b122_61 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第六条（节选）　市发展改革部门负责本市城市基础设施特许经营的总体规划、综合平衡、协调和监督。
直接负责事项
-/
def check_fa34ceb6e8d4_6 : Rule := ⟨.direct, "市发展改革部门", "本市城市基础设施特许经营的总体规划、综合平衡、协调和监督"⟩
theorem rule_fa34ceb6e8d4_6 (x : Record) :
    assess check_fa34ceb6e8d4_6 x = .missing ↔
      x.inScope check_fa34ceb6e8d4_6.office check_fa34ceb6e8d4_6.matter = .yes ∧
      allocation check_fa34ceb6e8d4_6 x = .yes ∧ x.performed check_fa34ceb6e8d4_6.office check_fa34ceb6e8d4_6.matter = .no :=
  missing_iff _ _
example : tests check_fa34ceb6e8d4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十一条（节选）　土地、农业行政主管部门应当按照各自的职责，对基本农田每年进行一次普查。
职责分工事项
-/
def check_afff081e271e_11 : Rule := ⟨.allocated, "土地、农业行政主管部门", "对基本农田每年进行一次普查"⟩
theorem rule_afff081e271e_11 (x : Record) :
    assess check_afff081e271e_11 x = .missing ↔
      x.inScope check_afff081e271e_11.office check_afff081e271e_11.matter = .yes ∧
      allocation check_afff081e271e_11 x = .yes ∧ x.performed check_afff081e271e_11.office check_afff081e271e_11.matter = .no :=
  missing_iff _ _
example : tests check_afff081e271e_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第五条（节选）　其他有关部门在各自职责范围内，负责外商投资促进、保护、服务和管理的相关工作。
职责分工事项
-/
def check_2139762f0f55_5 : Rule := ⟨.allocated, "其他有关部门", "负责外商投资促进、保护、服务和管理的相关工作"⟩
theorem rule_2139762f0f55_5 (x : Record) :
    assess check_2139762f0f55_5 x = .missing ↔
      x.inScope check_2139762f0f55_5.office check_2139762f0f55_5.matter = .yes ∧
      allocation check_2139762f0f55_5 x = .yes ∧ x.performed check_2139762f0f55_5.office check_2139762f0f55_5.matter = .no :=
  missing_iff _ _
example : tests check_2139762f0f55_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第九条（节选）　市、区人民政府其他有关部门应当在各自的职责范围内，负责有关学前教育的工作。
职责分工事项
-/
def check_6d5ae69b36cc_9 : Rule := ⟨.allocated, "市、区人民政府其他有关部门", "负责有关学前教育的工作"⟩
theorem rule_6d5ae69b36cc_9 (x : Record) :
    assess check_6d5ae69b36cc_9 x = .missing ↔
      x.inScope check_6d5ae69b36cc_9.office check_6d5ae69b36cc_9.matter = .yes ∧
      allocation check_6d5ae69b36cc_9 x = .yes ∧ x.performed check_6d5ae69b36cc_9.office check_6d5ae69b36cc_9.matter = .no :=
  missing_iff _ _
example : tests check_6d5ae69b36cc_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第九条（节选）　公安、民政、教育、规划和自然资源、住房和城乡建设、文化和旅游、网信等有关部门在各自职责范围内做好宗教事务管理的相关工作。
职责分工事项
-/
def check_30bb351ee42a_9 : Rule := ⟨.allocated, "公安、民政、教育、规划和自然资源、住房和城乡建设、文化和旅游、网信等有关部门", "做好宗教事务管理的相关工作"⟩
theorem rule_30bb351ee42a_9 (x : Record) :
    assess check_30bb351ee42a_9 x = .missing ↔
      x.inScope check_30bb351ee42a_9.office check_30bb351ee42a_9.matter = .yes ∧
      allocation check_30bb351ee42a_9 x = .yes ∧ x.performed check_30bb351ee42a_9.office check_30bb351ee42a_9.matter = .no :=
  missing_iff _ _
example : tests check_30bb351ee42a_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第三条（节选）　市和区人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_d7fd767c9e16_3 : Rule := ⟨.direct, "市和区人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_d7fd767c9e16_3 (x : Record) :
    assess check_d7fd767c9e16_3 x = .missing ↔
      x.inScope check_d7fd767c9e16_3.office check_d7fd767c9e16_3.matter = .yes ∧
      allocation check_d7fd767c9e16_3 x = .yes ∧ x.performed check_d7fd767c9e16_3.office check_d7fd767c9e16_3.matter = .no :=
  missing_iff _ _
example : tests check_d7fd767c9e16_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第五条（节选）　市和区文物部门负责组织文物和博物馆专业人才的培训工作。
直接负责事项
-/
def check_d7fd767c9e16_5 : Rule := ⟨.direct, "市和区文物部门", "组织文物和博物馆专业人才的培训工作"⟩
theorem rule_d7fd767c9e16_5 (x : Record) :
    assess check_d7fd767c9e16_5 x = .missing ↔
      x.inScope check_d7fd767c9e16_5.office check_d7fd767c9e16_5.matter = .yes ∧
      allocation check_d7fd767c9e16_5 x = .yes ∧ x.performed check_d7fd767c9e16_5.office check_d7fd767c9e16_5.matter = .no :=
  missing_iff _ _
example : tests check_d7fd767c9e16_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第四条（节选）　园林绿化部门负责本行政区域的森林资源保护、培育、利用等林业工作。
直接负责事项
-/
def check_663cc1b16af1_4 : Rule := ⟨.direct, "园林绿化部门", "本行政区域的森林资源保护、培育、利用等林业工作"⟩
theorem rule_663cc1b16af1_4 (x : Record) :
    assess check_663cc1b16af1_4 x = .missing ↔
      x.inScope check_663cc1b16af1_4.office check_663cc1b16af1_4.matter = .yes ∧
      allocation check_663cc1b16af1_4 x = .yes ∧ x.performed check_663cc1b16af1_4.office check_663cc1b16af1_4.matter = .no :=
  missing_iff _ _
example : tests check_663cc1b16af1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第四条（节选）　市、区人民政府其他有关部门按照各自职责配合卫生健康部门做好母婴保健工作。
职责分工事项
-/
def check_2d953da17fac_4 : Rule := ⟨.allocated, "市、区人民政府其他有关部门", "配合卫生健康部门做好母婴保健工作"⟩
theorem rule_2d953da17fac_4 (x : Record) :
    assess check_2d953da17fac_4 x = .missing ↔
      x.inScope check_2d953da17fac_4.office check_2d953da17fac_4.matter = .yes ∧
      allocation check_2d953da17fac_4 x = .yes ∧ x.performed check_2d953da17fac_4.office check_2d953da17fac_4.matter = .no :=
  missing_iff _ _
example : tests check_2d953da17fac_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十九条（节选）　有产科的医疗保健机构负责新生儿疾病筛查的取样和送检工作；
直接负责事项
-/
def check_2d953da17fac_19 : Rule := ⟨.direct, "有产科的医疗保健机构", "新生儿疾病筛查的取样和送检工作"⟩
theorem rule_2d953da17fac_19 (x : Record) :
    assess check_2d953da17fac_19 x = .missing ↔
      x.inScope check_2d953da17fac_19.office check_2d953da17fac_19.matter = .yes ∧
      allocation check_2d953da17fac_19 x = .yes ∧ x.performed check_2d953da17fac_19.office check_2d953da17fac_19.matter = .no :=
  missing_iff _ _
example : tests check_2d953da17fac_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十条（节选）　市、区妇幼保健机构负责本行政区域内的母婴保健的质量监测和技术指导。
直接负责事项
-/
def check_2d953da17fac_30 : Rule := ⟨.direct, "市、区妇幼保健机构", "本行政区域内的母婴保健的质量监测和技术指导"⟩
theorem rule_2d953da17fac_30 (x : Record) :
    assess check_2d953da17fac_30 x = .missing ↔
      x.inScope check_2d953da17fac_30.office check_2d953da17fac_30.matter = .yes ∧
      allocation check_2d953da17fac_30 x = .yes ∧ x.performed check_2d953da17fac_30.office check_2d953da17fac_30.matter = .no :=
  missing_iff _ _
example : tests check_2d953da17fac_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十一条（节选）　市教育行政部门负责全市民办教育工作的统筹规划、综合协调和宏观管理；
直接负责事项
-/
def check_637859406bb9_11 : Rule := ⟨.direct, "市教育行政部门", "全市民办教育工作的统筹规划、综合协调和宏观管理"⟩
theorem rule_637859406bb9_11 (x : Record) :
    assess check_637859406bb9_11 x = .missing ↔
      x.inScope check_637859406bb9_11.office check_637859406bb9_11.matter = .yes ∧
      allocation check_637859406bb9_11 x = .yes ∧ x.performed check_637859406bb9_11.office check_637859406bb9_11.matter = .no :=
  missing_iff _ _
example : tests check_637859406bb9_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第六条（节选）　市水务部门负责本市行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_2799126a165f_6 : Rule := ⟨.direct, "市水务部门", "本市行政区域内水资源的统一管理和监督工作"⟩
theorem rule_2799126a165f_6 (x : Record) :
    assess check_2799126a165f_6 x = .missing ↔
      x.inScope check_2799126a165f_6.office check_2799126a165f_6.matter = .yes ∧
      allocation check_2799126a165f_6 x = .yes ∧ x.performed check_2799126a165f_6.office check_2799126a165f_6.matter = .no :=
  missing_iff _ _
example : tests check_2799126a165f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十六条（节选）　市发展改革部门和市水务部门负责全市水资源的宏观调配。
直接负责事项
-/
def check_2799126a165f_36 : Rule := ⟨.direct, "市发展改革部门和市水务部门", "全市水资源的宏观调配"⟩
theorem rule_2799126a165f_36 (x : Record) :
    assess check_2799126a165f_36 x = .missing ↔
      x.inScope check_2799126a165f_36.office check_2799126a165f_36.matter = .yes ∧
      allocation check_2799126a165f_36 x = .yes ∧ x.performed check_2799126a165f_36.office check_2799126a165f_36.matter = .no :=
  missing_iff _ _
example : tests check_2799126a165f_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五条（节选）　办事机构负责值守应急、信息汇总、综合协调等工作。
直接负责事项
-/
def check_c747a087ce4a_5 : Rule := ⟨.direct, "办事机构", "值守应急、信息汇总、综合协调等工作"⟩
theorem rule_c747a087ce4a_5 (x : Record) :
    assess check_c747a087ce4a_5 x = .missing ↔
      x.inScope check_c747a087ce4a_5.office check_c747a087ce4a_5.matter = .yes ∧
      allocation check_c747a087ce4a_5 x = .yes ∧ x.performed check_c747a087ce4a_5.office check_c747a087ce4a_5.matter = .no :=
  missing_iff _ _
example : tests check_c747a087ce4a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第六条（节选）　市教育行政部门负责本市行政区域内职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_27499f068498_6 : Rule := ⟨.direct, "市教育行政部门", "本市行政区域内职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_27499f068498_6 (x : Record) :
    assess check_27499f068498_6 x = .missing ↔
      x.inScope check_27499f068498_6.office check_27499f068498_6.matter = .yes ∧
      allocation check_27499f068498_6 x = .yes ∧ x.performed check_27499f068498_6.office check_27499f068498_6.matter = .no :=
  missing_iff _ _
example : tests check_27499f068498_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六条（节选）　本市公安机关交通管理部门负责本市行政区域内道路交通安全管理工作。
直接负责事项
-/
def check_b63be49b9f98_6 : Rule := ⟨.direct, "本市公安机关交通管理部门", "本市行政区域内道路交通安全管理工作"⟩
theorem rule_b63be49b9f98_6 (x : Record) :
    assess check_b63be49b9f98_6 x = .missing ↔
      x.inScope check_b63be49b9f98_6.office check_b63be49b9f98_6.matter = .yes ∧
      allocation check_b63be49b9f98_6 x = .yes ∧ x.performed check_b63be49b9f98_6.office check_b63be49b9f98_6.matter = .no :=
  missing_iff _ _
example : tests check_b63be49b9f98_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第五条（节选）　住房城乡建设、规划自然资源、城市管理等部门和其他有关部门按照各自的职责分工，负责有关的防洪工作。
职责分工事项
-/
def check_48a8b1488034_5 : Rule := ⟨.allocated, "住房城乡建设、规划自然资源、城市管理等部门和其他有关部门", "负责有关的防洪工作"⟩
theorem rule_48a8b1488034_5 (x : Record) :
    assess check_48a8b1488034_5 x = .missing ↔
      x.inScope check_48a8b1488034_5.office check_48a8b1488034_5.matter = .yes ∧
      allocation check_48a8b1488034_5 x = .yes ∧ x.performed check_48a8b1488034_5.office check_48a8b1488034_5.matter = .no :=
  missing_iff _ _
example : tests check_48a8b1488034_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第六条（节选）　市民族事务行政部门负责本市行政区域内的民族事务工作；
直接负责事项
-/
def check_3a418b23f3a3_6 : Rule := ⟨.direct, "市民族事务行政部门", "本市行政区域内的民族事务工作"⟩
theorem rule_3a418b23f3a3_6 (x : Record) :
    assess check_3a418b23f3a3_6 x = .missing ↔
      x.inScope check_3a418b23f3a3_6.office check_3a418b23f3a3_6.matter = .yes ∧
      allocation check_3a418b23f3a3_6 x = .yes ∧ x.performed check_3a418b23f3a3_6.office check_3a418b23f3a3_6.matter = .no :=
  missing_iff _ _
example : tests check_3a418b23f3a3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第四条（节选）　区城市管理部门负责本行政区域内的市容环境卫生管理工作。
直接负责事项
-/
def check_eece1816ecf7_4 : Rule := ⟨.direct, "区城市管理部门", "本行政区域内的市容环境卫生管理工作"⟩
theorem rule_eece1816ecf7_4 (x : Record) :
    assess check_eece1816ecf7_4 x = .missing ↔
      x.inScope check_eece1816ecf7_4.office check_eece1816ecf7_4.matter = .yes ∧
      allocation check_eece1816ecf7_4 x = .yes ∧ x.performed check_eece1816ecf7_4.office check_eece1816ecf7_4.matter = .no :=
  missing_iff _ _
example : tests check_eece1816ecf7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第六条（节选）　规划和自然资源部门负责在土地供应、规划条件确定、设计文件监管环节中落实相关要求。
直接负责事项
-/
def check_869b4067cc8c_6 : Rule := ⟨.direct, "规划和自然资源部门", "在土地供应、规划条件确定、设计文件监管环节中落实相关要求"⟩
theorem rule_869b4067cc8c_6 (x : Record) :
    assess check_869b4067cc8c_6 x = .missing ↔
      x.inScope check_869b4067cc8c_6.office check_869b4067cc8c_6.matter = .yes ∧
      allocation check_869b4067cc8c_6 x = .yes ∧ x.performed check_869b4067cc8c_6.office check_869b4067cc8c_6.matter = .no :=
  missing_iff _ _
example : tests check_869b4067cc8c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十九条（节选）　区人民政府负责本行政区域内既有建筑节能绿色化改造的组织实施工作。
直接负责事项
-/
def check_869b4067cc8c_29 : Rule := ⟨.direct, "区人民政府", "本行政区域内既有建筑节能绿色化改造的组织实施工作"⟩
theorem rule_869b4067cc8c_29 (x : Record) :
    assess check_869b4067cc8c_29 x = .missing ↔
      x.inScope check_869b4067cc8c_29.office check_869b4067cc8c_29.matter = .yes ∧
      allocation check_869b4067cc8c_29 x = .yes ∧ x.performed check_869b4067cc8c_29.office check_869b4067cc8c_29.matter = .no :=
  missing_iff _ _
example : tests check_869b4067cc8c_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四条（节选）　住房城乡建设行政主管部门负责建设工程质量监督管理工作；
直接负责事项
-/
def check_635dcb8af2d1_4 : Rule := ⟨.direct, "住房城乡建设行政主管部门", "建设工程质量监督管理工作"⟩
theorem rule_635dcb8af2d1_4 (x : Record) :
    assess check_635dcb8af2d1_4 x = .missing ↔
      x.inScope check_635dcb8af2d1_4.office check_635dcb8af2d1_4.matter = .yes ∧
      allocation check_635dcb8af2d1_4 x = .yes ∧ x.performed check_635dcb8af2d1_4.office check_635dcb8af2d1_4.matter = .no :=
  missing_iff _ _
example : tests check_635dcb8af2d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第七条（节选）　其他有关部门按照各自职责，负责与志愿服务有关的工作。
职责分工事项
-/
def check_1c2eccfbe339_7 : Rule := ⟨.allocated, "其他有关部门", "负责与志愿服务有关的工作"⟩
theorem rule_1c2eccfbe339_7 (x : Record) :
    assess check_1c2eccfbe339_7 x = .missing ↔
      x.inScope check_1c2eccfbe339_7.office check_1c2eccfbe339_7.matter = .yes ∧
      allocation check_1c2eccfbe339_7 x = .yes ∧ x.performed check_1c2eccfbe339_7.office check_1c2eccfbe339_7.matter = .no :=
  missing_iff _ _
example : tests check_1c2eccfbe339_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四条（节选）　区人民政府负责协调本行政区域内户外广告设施、牌匾标识和标语宣传品设置的管理工作。
直接负责事项
-/
def check_a7be32fafc73_4 : Rule := ⟨.direct, "区人民政府", "协调本行政区域内户外广告设施、牌匾标识和标语宣传品设置的管理工作"⟩
theorem rule_a7be32fafc73_4 (x : Record) :
    assess check_a7be32fafc73_4 x = .missing ↔
      x.inScope check_a7be32fafc73_4.office check_a7be32fafc73_4.matter = .yes ∧
      allocation check_a7be32fafc73_4 x = .yes ∧ x.performed check_a7be32fafc73_4.office check_a7be32fafc73_4.matter = .no :=
  missing_iff _ _
example : tests check_a7be32fafc73_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第五条（节选）　城市管理综合执法机构负责指导和综合协调户外广告设施、牌匾标识和标语宣传品设置的行政执法工作。
直接负责事项
-/
def check_a7be32fafc73_5 : Rule := ⟨.direct, "城市管理综合执法机构", "指导和综合协调户外广告设施、牌匾标识和标语宣传品设置的行政执法工作"⟩
theorem rule_a7be32fafc73_5 (x : Record) :
    assess check_a7be32fafc73_5 x = .missing ↔
      x.inScope check_a7be32fafc73_5.office check_a7be32fafc73_5.matter = .yes ∧
      allocation check_a7be32fafc73_5 x = .yes ∧ x.performed check_a7be32fafc73_5.office check_a7be32fafc73_5.matter = .no :=
  missing_iff _ _
example : tests check_a7be32fafc73_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第七条（节选）　市和区人民政府有关主管部门按照各自职责对招标投标活动实施监督。
职责分工事项
-/
def check_2acedd4bc502_7 : Rule := ⟨.allocated, "市和区人民政府有关主管部门", "对招标投标活动实施监督"⟩
theorem rule_2acedd4bc502_7 (x : Record) :
    assess check_2acedd4bc502_7 x = .missing ↔
      x.inScope check_2acedd4bc502_7.office check_2acedd4bc502_7.matter = .yes ∧
      allocation check_2acedd4bc502_7 x = .yes ∧ x.performed check_2acedd4bc502_7.office check_2acedd4bc502_7.matter = .no :=
  missing_iff _ _
example : tests check_2acedd4bc502_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第六条（节选）　人力资源和社会保障部门负责京津冀一卡通服务管理工作。
直接负责事项
-/
def check_45d8995b8dcc_6 : Rule := ⟨.direct, "人力资源和社会保障部门", "京津冀一卡通服务管理工作"⟩
theorem rule_45d8995b8dcc_6 (x : Record) :
    assess check_45d8995b8dcc_6 x = .missing ↔
      x.inScope check_45d8995b8dcc_6.office check_45d8995b8dcc_6.matter = .yes ∧
      allocation check_45d8995b8dcc_6 x = .yes ∧ x.performed check_45d8995b8dcc_6.office check_45d8995b8dcc_6.matter = .no :=
  missing_iff _ _
example : tests check_45d8995b8dcc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五条（节选）　区经济和信息化部门负责本行政区域数字经济促进工作。
直接负责事项
-/
def check_38d40b066a52_5 : Rule := ⟨.direct, "区经济和信息化部门", "本行政区域数字经济促进工作"⟩
theorem rule_38d40b066a52_5 (x : Record) :
    assess check_38d40b066a52_5 x = .missing ↔
      x.inScope check_38d40b066a52_5.office check_38d40b066a52_5.matter = .yes ∧
      allocation check_38d40b066a52_5 x = .yes ∧ x.performed check_38d40b066a52_5.office check_38d40b066a52_5.matter = .no :=
  missing_iff _ _
example : tests check_38d40b066a52_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第六条（节选）　首都精神文明建设委员会和各区精神文明建设委员会负责统筹推进本行政区域内的文明行为促进工作。
直接负责事项
-/
def check_f169fc7964b5_6 : Rule := ⟨.direct, "首都精神文明建设委员会和各区精神文明建设委员会", "统筹推进本行政区域内的文明行为促进工作"⟩
theorem rule_f169fc7964b5_6 (x : Record) :
    assess check_f169fc7964b5_6 x = .missing ↔
      x.inScope check_f169fc7964b5_6.office check_f169fc7964b5_6.matter = .yes ∧
      allocation check_f169fc7964b5_6 x = .yes ∧ x.performed check_f169fc7964b5_6.office check_f169fc7964b5_6.matter = .no :=
  missing_iff _ _
example : tests check_f169fc7964b5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第七条（节选）　市、区人民政府工作部门应当在各自职责范围内做好文明行为促进工作。
职责分工事项
-/
def check_f169fc7964b5_7 : Rule := ⟨.allocated, "市、区人民政府工作部门", "做好文明行为促进工作"⟩
theorem rule_f169fc7964b5_7 (x : Record) :
    assess check_f169fc7964b5_7 x = .missing ↔
      x.inScope check_f169fc7964b5_7.office check_f169fc7964b5_7.matter = .yes ∧
      allocation check_f169fc7964b5_7 x = .yes ∧ x.performed check_f169fc7964b5_7.office check_f169fc7964b5_7.matter = .no :=
  missing_iff _ _
example : tests check_f169fc7964b5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十条（节选）　旅游行政部门负责统筹旅游市场综合监管的指导、协调、监督等工作。
直接负责事项
-/
def check_4c578a87a59e_60 : Rule := ⟨.direct, "旅游行政部门", "统筹旅游市场综合监管的指导、协调、监督等工作"⟩
theorem rule_4c578a87a59e_60 (x : Record) :
    assess check_4c578a87a59e_60 x = .missing ↔
      x.inScope check_4c578a87a59e_60.office check_4c578a87a59e_60.matter = .yes ∧
      allocation check_4c578a87a59e_60 x = .yes ∧ x.performed check_4c578a87a59e_60.office check_4c578a87a59e_60.matter = .no :=
  missing_iff _ _
example : tests check_4c578a87a59e_60 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第二条（节选）　市市场监管、交通、应急、教育、科学技术、经济和信息化、农业农村、园林绿化、体育以及邮政、铁路、民航、通信等部门应当按照各自职责加强无人驾驶航空器管理。
职责分工事项
-/
def check_af87a787019d_2 : Rule := ⟨.allocated, "市市场监管、交通、应急、教育、科学技术、经济和信息化、农业农村、园林绿化、体育以及邮政、铁路、民航、通信等部门", "加强无人驾驶航空器管理"⟩
theorem rule_af87a787019d_2 (x : Record) :
    assess check_af87a787019d_2 x = .missing ↔
      x.inScope check_af87a787019d_2.office check_af87a787019d_2.matter = .yes ∧
      allocation check_af87a787019d_2 x = .yes ∧ x.performed check_af87a787019d_2.office check_af87a787019d_2.matter = .no :=
  missing_iff _ _
example : tests check_af87a787019d_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十四条（节选）　网信部门负责统筹协调未成年人网络保护工作。
直接负责事项
-/
def check_1885527c062b_34 : Rule := ⟨.direct, "网信部门", "统筹协调未成年人网络保护工作"⟩
theorem rule_1885527c062b_34 (x : Record) :
    assess check_1885527c062b_34 x = .missing ↔
      x.inScope check_1885527c062b_34.office check_1885527c062b_34.matter = .yes ∧
      allocation check_1885527c062b_34 x = .yes ∧ x.performed check_1885527c062b_34.office check_1885527c062b_34.matter = .no :=
  missing_iff _ _
example : tests check_1885527c062b_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第四条（节选）　公安机关交通管理、城市管理综合执法、住房城乡建设、规划自然资源、发展改革、财政、市场监督管理等部门按照各自职责，负责机动车停车管理相关工作。
职责分工事项
-/
def check_68a446d89fc1_4 : Rule := ⟨.allocated, "公安机关交通管理、城市管理综合执法、住房城乡建设、规划自然资源、发展改革、财政、市场监督管理等部门", "负责机动车停车管理相关工作"⟩
theorem rule_68a446d89fc1_4 (x : Record) :
    assess check_68a446d89fc1_4 x = .missing ↔
      x.inScope check_68a446d89fc1_4.office check_68a446d89fc1_4.matter = .yes ∧
      allocation check_68a446d89fc1_4 x = .yes ∧ x.performed check_68a446d89fc1_4.office check_68a446d89fc1_4.matter = .no :=
  missing_iff _ _
example : tests check_68a446d89fc1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第五条（节选）　区停车管理部门负责本行政区域内机动车停车管理的具体工作。
直接负责事项
-/
def check_68a446d89fc1_5 : Rule := ⟨.direct, "区停车管理部门", "本行政区域内机动车停车管理的具体工作"⟩
theorem rule_68a446d89fc1_5 (x : Record) :
    assess check_68a446d89fc1_5 x = .missing ↔
      x.inScope check_68a446d89fc1_5.office check_68a446d89fc1_5.matter = .yes ∧
      allocation check_68a446d89fc1_5 x = .yes ∧ x.performed check_68a446d89fc1_5.office check_68a446d89fc1_5.matter = .no :=
  missing_iff _ _
example : tests check_68a446d89fc1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十四条（节选）　市场监督管理部门负责对影响机动车和非道路移动机械排放大气污染物的燃料、氮氧化物还原剂和车用油品清净剂等有关产品的质量进行监督检查。
直接负责事项
-/
def check_bb673a918136_14 : Rule := ⟨.direct, "市场监督管理部门", "对影响机动车和非道路移动机械排放大气污染物的燃料、氮氧化物还原剂和车用油品清净剂等有关产品的质量进行监督检查"⟩
theorem rule_bb673a918136_14 (x : Record) :
    assess check_bb673a918136_14 x = .missing ↔
      x.inScope check_bb673a918136_14.office check_bb673a918136_14.matter = .yes ∧
      allocation check_bb673a918136_14 x = .yes ∧ x.performed check_bb673a918136_14.office check_bb673a918136_14.matter = .no :=
  missing_iff _ _
example : tests check_bb673a918136_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三条（节选）　公安、工商行政、规划国土、卫生计生、环境保护等部门应当按照各自的职责，做好有关殡葬管理工作。
职责分工事项
-/
def check_fcc798a40ffb_3 : Rule := ⟨.allocated, "公安、工商行政、规划国土、卫生计生、环境保护等部门", "做好有关殡葬管理工作"⟩
theorem rule_fcc798a40ffb_3 (x : Record) :
    assess check_fcc798a40ffb_3 x = .missing ↔
      x.inScope check_fcc798a40ffb_3.office check_fcc798a40ffb_3.matter = .yes ∧
      allocation check_fcc798a40ffb_3 x = .yes ∧ x.performed check_fcc798a40ffb_3.office check_fcc798a40ffb_3.matter = .no :=
  missing_iff _ _
example : tests check_fcc798a40ffb_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第五条（节选）　市水行政部门负责全市水土保持工作。
直接负责事项
-/
def check_59c897e1fced_5 : Rule := ⟨.direct, "市水行政部门", "全市水土保持工作"⟩
theorem rule_59c897e1fced_5 (x : Record) :
    assess check_59c897e1fced_5 x = .missing ↔
      x.inScope check_59c897e1fced_5.office check_59c897e1fced_5.matter = .yes ∧
      allocation check_59c897e1fced_5 x = .yes ∧ x.performed check_59c897e1fced_5.office check_59c897e1fced_5.matter = .no :=
  missing_iff _ _
example : tests check_59c897e1fced_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六条（节选）　发展改革、农业农村、城市管理、规划和自然资源、卫生健康、住房和城乡建设、园林绿化、市场监督管理、文化和旅游等部门按照各自的职责，依法做好有关水污染防治工作。
职责分工事项
-/
def check_c07088b7d566_6 : Rule := ⟨.allocated, "发展改革、农业农村、城市管理、规划和自然资源、卫生健康、住房和城乡建设、园林绿化、市场监督管理、文化和旅游等部门", "依法做好有关水污染防治工作"⟩
theorem rule_c07088b7d566_6 (x : Record) :
    assess check_c07088b7d566_6 x = .missing ↔
      x.inScope check_c07088b7d566_6.office check_c07088b7d566_6.matter = .yes ∧
      allocation check_c07088b7d566_6 x = .yes ∧ x.performed check_c07088b7d566_6.office check_c07088b7d566_6.matter = .no :=
  missing_iff _ _
example : tests check_c07088b7d566_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十二条（节选）　本市各级人民政府负责组织突发水污染事故的应急准备、应急处置和事后恢复等工作。
直接负责事项
-/
def check_c07088b7d566_52 : Rule := ⟨.direct, "本市各级人民政府", "组织突发水污染事故的应急准备、应急处置和事后恢复等工作"⟩
theorem rule_c07088b7d566_52 (x : Record) :
    assess check_c07088b7d566_52 x = .missing ↔
      x.inScope check_c07088b7d566_52.office check_c07088b7d566_52.matter = .yes ∧
      allocation check_c07088b7d566_52 x = .yes ∧ x.performed check_c07088b7d566_52.office check_c07088b7d566_52.matter = .no :=
  missing_iff _ _
example : tests check_c07088b7d566_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六条（节选）　生态环境部门负责流域生态环境保护的统一监督管理工作。
直接负责事项
-/
def check_a1d28a3cc3d7_6 : Rule := ⟨.direct, "生态环境部门", "流域生态环境保护的统一监督管理工作"⟩
theorem rule_a1d28a3cc3d7_6 (x : Record) :
    assess check_a1d28a3cc3d7_6 x = .missing ↔
      x.inScope check_a1d28a3cc3d7_6.office check_a1d28a3cc3d7_6.matter = .yes ∧
      allocation check_a1d28a3cc3d7_6 x = .yes ∧ x.performed check_a1d28a3cc3d7_6.office check_a1d28a3cc3d7_6.matter = .no :=
  missing_iff _ _
example : tests check_a1d28a3cc3d7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第四条（节选）　市和区、县司法行政部门负责本行政区域内法律援助的监督、管理和宣传工作。
直接负责事项
-/
def check_6e07009da71d_4 : Rule := ⟨.direct, "市和区、县司法行政部门", "本行政区域内法律援助的监督、管理和宣传工作"⟩
theorem rule_6e07009da71d_4 (x : Record) :
    assess check_6e07009da71d_4 x = .missing ↔
      x.inScope check_6e07009da71d_4.office check_6e07009da71d_4.matter = .yes ∧
      allocation check_6e07009da71d_4 x = .yes ∧ x.performed check_6e07009da71d_4.office check_6e07009da71d_4.matter = .no :=
  missing_iff _ _
example : tests check_6e07009da71d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十条（节选）　市测绘行政主管部门负责本市基础地理信息数据的采集、处理、发布和提供的管理工作。
直接负责事项
-/
def check_c48ba73bd3a9_10 : Rule := ⟨.direct, "市测绘行政主管部门", "本市基础地理信息数据的采集、处理、发布和提供的管理工作"⟩
theorem rule_c48ba73bd3a9_10 (x : Record) :
    assess check_c48ba73bd3a9_10 x = .missing ↔
      x.inScope check_c48ba73bd3a9_10.office check_c48ba73bd3a9_10.matter = .yes ∧
      allocation check_c48ba73bd3a9_10 x = .yes ∧ x.performed check_c48ba73bd3a9_10.office check_c48ba73bd3a9_10.matter = .no :=
  missing_iff _ _
example : tests check_c48ba73bd3a9_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第六条（节选）　市和区园林绿化部门负责本行政区域内湿地保护的组织、协调、指导和监督。
直接负责事项
-/
def check_89753a224609_6 : Rule := ⟨.direct, "市和区园林绿化部门", "本行政区域内湿地保护的组织、协调、指导和监督"⟩
theorem rule_89753a224609_6 (x : Record) :
    assess check_89753a224609_6 x = .missing ↔
      x.inScope check_89753a224609_6.office check_89753a224609_6.matter = .yes ∧
      allocation check_89753a224609_6 x = .yes ∧ x.performed check_89753a224609_6.office check_89753a224609_6.matter = .no :=
  missing_iff _ _
example : tests check_89753a224609_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四条（节选）　应急管理部门负责对燃气供应和使用的安全生产工作实施综合监督管理。
直接负责事项
-/
def check_5f15951357a5_4 : Rule := ⟨.direct, "应急管理部门", "对燃气供应和使用的安全生产工作实施综合监督管理"⟩
theorem rule_5f15951357a5_4 (x : Record) :
    assess check_5f15951357a5_4 x = .missing ↔
      x.inScope check_5f15951357a5_4.office check_5f15951357a5_4.matter = .yes ∧
      allocation check_5f15951357a5_4 x = .yes ∧ x.performed check_5f15951357a5_4.office check_5f15951357a5_4.matter = .no :=
  missing_iff _ _
example : tests check_5f15951357a5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十二条（节选）　住房和城乡建设部门负责对燃气工程的施工安全实施监督管理。
直接负责事项
-/
def check_5f15951357a5_12 : Rule := ⟨.direct, "住房和城乡建设部门", "对燃气工程的施工安全实施监督管理"⟩
theorem rule_5f15951357a5_12 (x : Record) :
    assess check_5f15951357a5_12 x = .missing ↔
      x.inScope check_5f15951357a5_12.office check_5f15951357a5_12.matter = .yes ∧
      allocation check_5f15951357a5_12 x = .yes ∧ x.performed check_5f15951357a5_12.office check_5f15951357a5_12.matter = .no :=
  missing_iff _ _
example : tests check_5f15951357a5_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第五十二条（节选）　街道办事处、乡镇人民政府负责组建物业管理委员会。
直接负责事项
-/
def check_f6387d871123_52 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "组建物业管理委员会"⟩
theorem rule_f6387d871123_52 (x : Record) :
    assess check_f6387d871123_52 x = .missing ↔
      x.inScope check_f6387d871123_52.office check_f6387d871123_52.matter = .yes ∧
      allocation check_f6387d871123_52 x = .yes ∧ x.performed check_f6387d871123_52.office check_f6387d871123_52.matter = .no :=
  missing_iff _ _
example : tests check_f6387d871123_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第九条（节选）　市、区卫生健康部门负责对本行政区域的献血、采供血、用血等工作实施监督管理。
直接负责事项
-/
def check_04091771d681_9 : Rule := ⟨.direct, "市、区卫生健康部门", "对本行政区域的献血、采供血、用血等工作实施监督管理"⟩
theorem rule_04091771d681_9 (x : Record) :
    assess check_04091771d681_9 x = .missing ↔
      x.inScope check_04091771d681_9.office check_04091771d681_9.matter = .yes ∧
      allocation check_04091771d681_9 x = .yes ∧ x.performed check_04091771d681_9.office check_04091771d681_9.matter = .no :=
  missing_iff _ _
example : tests check_04091771d681_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第六条（节选）　市、有关区发展改革部门负责协调指导生态涵养区生态保护和绿色发展工作。
直接负责事项
-/
def check_3c0366df0d92_6 : Rule := ⟨.direct, "市、有关区发展改革部门", "协调指导生态涵养区生态保护和绿色发展工作"⟩
theorem rule_3c0366df0d92_6 (x : Record) :
    assess check_3c0366df0d92_6 x = .missing ↔
      x.inScope check_3c0366df0d92_6.office check_3c0366df0d92_6.matter = .yes ∧
      allocation check_3c0366df0d92_6 x = .yes ∧ x.performed check_3c0366df0d92_6.office check_3c0366df0d92_6.matter = .no :=
  missing_iff _ _
example : tests check_3c0366df0d92_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十五条（节选）　市、区卫生计生行政部门负责本行政区的饮用水卫生监督工作。
直接负责事项
-/
def check_9760137ced04_15 : Rule := ⟨.direct, "市、区卫生计生行政部门", "本行政区的饮用水卫生监督工作"⟩
theorem rule_9760137ced04_15 (x : Record) :
    assess check_9760137ced04_15 x = .missing ↔
      x.inScope check_9760137ced04_15.office check_9760137ced04_15.matter = .yes ∧
      allocation check_9760137ced04_15 x = .yes ∧ x.performed check_9760137ced04_15.office check_9760137ced04_15.matter = .no :=
  missing_iff _ _
example : tests check_9760137ced04_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第七条（节选）　发展改革、科技、经济和信息化、财政、广播电视、商务、教育、人力资源社会保障、金融监督管理、公安、司法行政等部门按照各自职责做好知识产权保护相关工作。
职责分工事项
-/
def check_37cf4ece56e5_7 : Rule := ⟨.allocated, "发展改革、科技、经济和信息化、财政、广播电视、商务、教育、人力资源社会保障、金融监督管理、公安、司法行政等部门", "做好知识产权保护相关工作"⟩
theorem rule_37cf4ece56e5_7 (x : Record) :
    assess check_37cf4ece56e5_7 x = .missing ↔
      x.inScope check_37cf4ece56e5_7.office check_37cf4ece56e5_7.matter = .yes ∧
      allocation check_37cf4ece56e5_7 x = .yes ∧ x.performed check_37cf4ece56e5_7.office check_37cf4ece56e5_7.matter = .no :=
  missing_iff _ _
example : tests check_37cf4ece56e5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十五条（节选）　市农业农村、园林绿化部门负责确定种质资源库（圃）、种质资源保护区、种质资源保护地等的种质资源保护单位。
直接负责事项
-/
def check_ea7d5f1b9db0_15 : Rule := ⟨.direct, "市农业农村、园林绿化部门", "确定种质资源库（圃）、种质资源保护区、种质资源保护地等的种质资源保护单位"⟩
theorem rule_ea7d5f1b9db0_15 (x : Record) :
    assess check_ea7d5f1b9db0_15 x = .missing ↔
      x.inScope check_ea7d5f1b9db0_15.office check_ea7d5f1b9db0_15.matter = .yes ∧
      allocation check_ea7d5f1b9db0_15 x = .yes ∧ x.performed check_ea7d5f1b9db0_15.office check_ea7d5f1b9db0_15.matter = .no :=
  missing_iff _ _
example : tests check_ea7d5f1b9db0_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十四条（节选）　本市各级各类医疗卫生机构负责职责范围内的突发公共卫生事件日常监测和信息报告工作。
直接负责事项
-/
def check_d0d3c410d074_24 : Rule := ⟨.direct, "本市各级各类医疗卫生机构", "职责范围内的突发公共卫生事件日常监测和信息报告工作"⟩
theorem rule_d0d3c410d074_24 (x : Record) :
    assess check_d0d3c410d074_24 x = .missing ↔
      x.inScope check_d0d3c410d074_24.office check_d0d3c410d074_24.matter = .yes ∧
      allocation check_d0d3c410d074_24 x = .yes ∧ x.performed check_d0d3c410d074_24.office check_d0d3c410d074_24.matter = .no :=
  missing_iff _ _
example : tests check_d0d3c410d074_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第八条（节选）　市和区、县人民政府统计机构负责本行政区域内统计工作的组织、协调、指导和监督。
直接负责事项
-/
def check_a87a2afb3323_8 : Rule := ⟨.direct, "市和区、县人民政府统计机构", "本行政区域内统计工作的组织、协调、指导和监督"⟩
theorem rule_a87a2afb3323_8 (x : Record) :
    assess check_a87a2afb3323_8 x = .missing ↔
      x.inScope check_a87a2afb3323_8.office check_a87a2afb3323_8.matter = .yes ∧
      allocation check_a87a2afb3323_8 x = .yes ∧ x.performed check_a87a2afb3323_8.office check_a87a2afb3323_8.matter = .no :=
  missing_iff _ _
example : tests check_a87a2afb3323_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五条（节选）　市人民政府园林绿化部门负责全市行政区域内的绿化工作。
直接负责事项
-/
def check_0073d439641f_5 : Rule := ⟨.direct, "市人民政府园林绿化部门", "全市行政区域内的绿化工作"⟩
theorem rule_0073d439641f_5 (x : Record) :
    assess check_0073d439641f_5 x = .missing ↔
      x.inScope check_0073d439641f_5.office check_0073d439641f_5.matter = .yes ∧
      allocation check_0073d439641f_5 x = .yes ∧ x.performed check_0073d439641f_5.office check_0073d439641f_5.matter = .no :=
  missing_iff _ _
example : tests check_0073d439641f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第五条（节选）　市交通部门负责统筹推进自动驾驶汽车应用场景实施、道路应用试点和运营活动管理等工作。
直接负责事项
-/
def check_ef82b6b0f7fb_5 : Rule := ⟨.direct, "市交通部门", "统筹推进自动驾驶汽车应用场景实施、道路应用试点和运营活动管理等工作"⟩
theorem rule_ef82b6b0f7fb_5 (x : Record) :
    assess check_ef82b6b0f7fb_5 x = .missing ↔
      x.inScope check_ef82b6b0f7fb_5.office check_ef82b6b0f7fb_5.matter = .yes ∧
      allocation check_ef82b6b0f7fb_5 x = .yes ∧ x.performed check_ef82b6b0f7fb_5.office check_ef82b6b0f7fb_5.matter = .no :=
  missing_iff _ _
example : tests check_ef82b6b0f7fb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五条（节选）　市、区水务部门负责本行政区域内节水工作的组织、协调、指导、监督。
直接负责事项
-/
def check_a06122e15e49_5 : Rule := ⟨.direct, "市、区水务部门", "本行政区域内节水工作的组织、协调、指导、监督"⟩
theorem rule_a06122e15e49_5 (x : Record) :
    assess check_a06122e15e49_5 x = .missing ↔
      x.inScope check_a06122e15e49_5.office check_a06122e15e49_5.matter = .yes ∧
      allocation check_a06122e15e49_5 x = .yes ∧ x.performed check_a06122e15e49_5.office check_a06122e15e49_5.matter = .no :=
  missing_iff _ _
example : tests check_a06122e15e49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第八条（节选）　市和区交通主管部门负责组织领导本行政区域的道路运输管理工作。
直接负责事项
-/
def check_80728dd05c7f_8 : Rule := ⟨.direct, "市和区交通主管部门", "组织领导本行政区域的道路运输管理工作"⟩
theorem rule_80728dd05c7f_8 (x : Record) :
    assess check_80728dd05c7f_8 x = .missing ↔
      x.inScope check_80728dd05c7f_8.office check_80728dd05c7f_8.matter = .yes ∧
      allocation check_80728dd05c7f_8 x = .yes ∧ x.performed check_80728dd05c7f_8.office check_80728dd05c7f_8.matter = .no :=
  missing_iff _ _
example : tests check_80728dd05c7f_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第五条（节选）　市场监督管理、卫生健康、公安、交通、邮政管理等有关政府部门按照各自职责，做好野生动物保护管理的相关工作。
职责分工事项
-/
def check_57c160480a31_5 : Rule := ⟨.allocated, "市场监督管理、卫生健康、公安、交通、邮政管理等有关政府部门", "做好野生动物保护管理的相关工作"⟩
theorem rule_57c160480a31_5 (x : Record) :
    assess check_57c160480a31_5 x = .missing ↔
      x.inScope check_57c160480a31_5.office check_57c160480a31_5.matter = .yes ∧
      allocation check_57c160480a31_5 x = .yes ∧ x.performed check_57c160480a31_5.office check_57c160480a31_5.matter = .no :=
  missing_iff _ _
example : tests check_57c160480a31_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第五条（节选）　市文物部门负责长城保护工作的统筹协调和管理、指导、监督。
直接负责事项
-/
def check_d89de885c8e2_5 : Rule := ⟨.direct, "市文物部门", "长城保护工作的统筹协调和管理、指导、监督"⟩
theorem rule_d89de885c8e2_5 (x : Record) :
    assess check_d89de885c8e2_5 x = .missing ↔
      x.inScope check_d89de885c8e2_5.office check_d89de885c8e2_5.matter = .yes ∧
      allocation check_d89de885c8e2_5 x = .yes ∧ x.performed check_d89de885c8e2_5.office check_d89de885c8e2_5.matter = .no :=
  missing_iff _ _
example : tests check_d89de885c8e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六条（节选）　发展改革、财政、规划自然资源、人力资源社会保障、医保、民政、公安、交通、教育、经济和信息化等部门按照各自职责，做好院前医疗急救服务相关工作。
职责分工事项
-/
def check_07bdbb0617bb_6 : Rule := ⟨.allocated, "发展改革、财政、规划自然资源、人力资源社会保障、医保、民政、公安、交通、教育、经济和信息化等部门", "做好院前医疗急救服务相关工作"⟩
theorem rule_07bdbb0617bb_6 (x : Record) :
    assess check_07bdbb0617bb_6 x = .missing ↔
      x.inScope check_07bdbb0617bb_6.office check_07bdbb0617bb_6.matter = .yes ∧
      allocation check_07bdbb0617bb_6 x = .yes ∧ x.performed check_07bdbb0617bb_6.office check_07bdbb0617bb_6.matter = .no :=
  missing_iff _ _
example : tests check_07bdbb0617bb_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
