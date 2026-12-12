import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第四条（节选）　市、县（市、区）市场监督管理部门负责企业商业秘密保护的组织协调、监督管理和服务指导工作。
直接负责事项
-/
def check_6d815f93018e_4 : Rule := ⟨.direct, "市、县（市、区）市场监督管理部门", "企业商业秘密保护的组织协调、监督管理和服务指导工作"⟩
theorem rule_6d815f93018e_4 (x : Record) :
    assess check_6d815f93018e_4 x = .missing ↔
      x.inScope check_6d815f93018e_4.office check_6d815f93018e_4.matter = .yes ∧
      allocation check_6d815f93018e_4 x = .yes ∧ x.performed check_6d815f93018e_4.office check_6d815f93018e_4.matter = .no :=
  missing_iff _ _
example : tests check_6d815f93018e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第四条（节选）　发展改革、经济和信息化、教育、民政、自然资源和规划、住房城乡建设、文化广电旅游、卫生健康、市场监督管理、体育等有关部门按照各自职责，做好儿童友好城市建设相关工作。
职责分工事项
-/
def check_004aaa24975e_4 : Rule := ⟨.allocated, "发展改革、经济和信息化、教育、民政、自然资源和规划、住房城乡建设、文化广电旅游、卫生健康、市场监督管理、体育等有关部门", "做好儿童友好城市建设相关工作"⟩
theorem rule_004aaa24975e_4 (x : Record) :
    assess check_004aaa24975e_4 x = .missing ↔
      x.inScope check_004aaa24975e_4.office check_004aaa24975e_4.matter = .yes ∧
      allocation check_004aaa24975e_4 x = .yes ∧ x.performed check_004aaa24975e_4.office check_004aaa24975e_4.matter = .no :=
  missing_iff _ _
example : tests check_004aaa24975e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第五条（节选）　市、县（市、区）体育行政部门负责本行政区域内全民健身工作。
直接负责事项
-/
def check_3a8e44e9d056_5 : Rule := ⟨.direct, "市、县（市、区）体育行政部门", "本行政区域内全民健身工作"⟩
theorem rule_3a8e44e9d056_5 (x : Record) :
    assess check_3a8e44e9d056_5 x = .missing ↔
      x.inScope check_3a8e44e9d056_5.office check_3a8e44e9d056_5.matter = .yes ∧
      allocation check_3a8e44e9d056_5 x = .yes ∧ x.performed check_3a8e44e9d056_5.office check_3a8e44e9d056_5.matter = .no :=
  missing_iff _ _
example : tests check_3a8e44e9d056_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第六条（节选）　市、县(市、区)新闻出版主管部门负责本行政区域内全民阅读促进工作。
直接负责事项
-/
def check_880459fb8959_6 : Rule := ⟨.direct, "市、县(市、区)新闻出版主管部门", "本行政区域内全民阅读促进工作"⟩
theorem rule_880459fb8959_6 (x : Record) :
    assess check_880459fb8959_6 x = .missing ↔
      x.inScope check_880459fb8959_6.office check_880459fb8959_6.matter = .yes ∧
      allocation check_880459fb8959_6 x = .yes ∧ x.performed check_880459fb8959_6.office check_880459fb8959_6.matter = .no :=
  missing_iff _ _
example : tests check_880459fb8959_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第九条（节选）　卫生行政主管部门、市场监督行政主管部门等其他部门按照各自职责做好养犬管理相关工作。
职责分工事项
-/
def check_997e8192ec38_9 : Rule := ⟨.allocated, "卫生行政主管部门、市场监督行政主管部门等其他部门", "做好养犬管理相关工作"⟩
theorem rule_997e8192ec38_9 (x : Record) :
    assess check_997e8192ec38_9 x = .missing ↔
      x.inScope check_997e8192ec38_9.office check_997e8192ec38_9.matter = .yes ∧
      allocation check_997e8192ec38_9 x = .yes ∧ x.performed check_997e8192ec38_9.office check_997e8192ec38_9.matter = .no :=
  missing_iff _ _
example : tests check_997e8192ec38_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第五条（节选）　规划、住房城乡建设、发展改革、财政、国土资源、林业、公安、交通运输、水利、环境保护等部门按照各自职责，共同做好城市绿化相关工作。
职责分工事项
-/
def check_ef31bf28e3d3_5 : Rule := ⟨.allocated, "规划、住房城乡建设、发展改革、财政、国土资源、林业、公安、交通运输、水利、环境保护等部门", "共同做好城市绿化相关工作"⟩
theorem rule_ef31bf28e3d3_5 (x : Record) :
    assess check_ef31bf28e3d3_5 x = .missing ↔
      x.inScope check_ef31bf28e3d3_5.office check_ef31bf28e3d3_5.matter = .yes ∧
      allocation check_ef31bf28e3d3_5 x = .yes ∧ x.performed check_ef31bf28e3d3_5.office check_ef31bf28e3d3_5.matter = .no :=
  missing_iff _ _
example : tests check_ef31bf28e3d3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第四条（节选）　市、县（市、区）人力资源和社会保障部门负责本行政区域内家政服务业管理和促进工作。
直接负责事项
-/
def check_a77f55251856_4 : Rule := ⟨.direct, "市、县（市、区）人力资源和社会保障部门", "本行政区域内家政服务业管理和促进工作"⟩
theorem rule_a77f55251856_4 (x : Record) :
    assess check_a77f55251856_4 x = .missing ↔
      x.inScope check_a77f55251856_4.office check_a77f55251856_4.matter = .yes ∧
      allocation check_a77f55251856_4 x = .yes ∧ x.performed check_a77f55251856_4.office check_a77f55251856_4.matter = .no :=
  missing_iff _ _
example : tests check_a77f55251856_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第五条（节选）　市、县（市、区）市容环境卫生主管部门负责本行政区域内市容环境卫生管理工作。
直接负责事项
-/
def check_82ed56df4de1_5 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生主管部门", "本行政区域内市容环境卫生管理工作"⟩
theorem rule_82ed56df4de1_5 (x : Record) :
    assess check_82ed56df4de1_5 x = .missing ↔
      x.inScope check_82ed56df4de1_5.office check_82ed56df4de1_5.matter = .yes ∧
      allocation check_82ed56df4de1_5 x = .yes ∧ x.performed check_82ed56df4de1_5.office check_82ed56df4de1_5.matter = .no :=
  missing_iff _ _
example : tests check_82ed56df4de1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第四条（节选）　市、县（市、区）城市管理部门负责本行政区域内市政设施使用、养护、维修的监督管理工作。
直接负责事项
-/
def check_dc034aa30139_4 : Rule := ⟨.direct, "市、县（市、区）城市管理部门", "本行政区域内市政设施使用、养护、维修的监督管理工作"⟩
theorem rule_dc034aa30139_4 (x : Record) :
    assess check_dc034aa30139_4 x = .missing ↔
      x.inScope check_dc034aa30139_4.office check_dc034aa30139_4.matter = .yes ∧
      allocation check_dc034aa30139_4 x = .yes ∧ x.performed check_dc034aa30139_4.office check_dc034aa30139_4.matter = .no :=
  missing_iff _ _
example : tests check_dc034aa30139_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第四条（节选）　市、县（市、区）教育主管部门负责本行政区域教育设施规划建设的统筹协调、组织实施和督促指导工作。
直接负责事项
-/
def check_3a601538e98a_4 : Rule := ⟨.direct, "市、县（市、区）教育主管部门", "本行政区域教育设施规划建设的统筹协调、组织实施和督促指导工作"⟩
theorem rule_3a601538e98a_4 (x : Record) :
    assess check_3a601538e98a_4 x = .missing ↔
      x.inScope check_3a601538e98a_4.office check_3a601538e98a_4.matter = .yes ∧
      allocation check_3a601538e98a_4 x = .yes ∧ x.performed check_3a601538e98a_4.office check_3a601538e98a_4.matter = .no :=
  missing_iff _ _
example : tests check_3a601538e98a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第五条（节选）　市、县（市、区）科学技术主管部门负责本行政区域的民营企业科技创新促进工作的宏观管理、统筹协调、服务保障和监督实施；
直接负责事项
-/
def check_d245458ab8c0_5 : Rule := ⟨.direct, "市、县（市、区）科学技术主管部门", "本行政区域的民营企业科技创新促进工作的宏观管理、统筹协调、服务保障和监督实施"⟩
theorem rule_d245458ab8c0_5 (x : Record) :
    assess check_d245458ab8c0_5 x = .missing ↔
      x.inScope check_d245458ab8c0_5.office check_d245458ab8c0_5.matter = .yes ∧
      allocation check_d245458ab8c0_5 x = .yes ∧ x.performed check_d245458ab8c0_5.office check_d245458ab8c0_5.matter = .no :=
  missing_iff _ _
example : tests check_d245458ab8c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第五条（节选）　市、县（市、区）气象主管机构负责本行政区域内气候资源保护和利用管理工作。
直接负责事项
-/
def check_a4f1dc7cdb2e_5 : Rule := ⟨.direct, "市、县（市、区）气象主管机构", "本行政区域内气候资源保护和利用管理工作"⟩
theorem rule_a4f1dc7cdb2e_5 (x : Record) :
    assess check_a4f1dc7cdb2e_5 x = .missing ↔
      x.inScope check_a4f1dc7cdb2e_5.office check_a4f1dc7cdb2e_5.matter = .yes ∧
      allocation check_a4f1dc7cdb2e_5 x = .yes ∧ x.performed check_a4f1dc7cdb2e_5.office check_a4f1dc7cdb2e_5.matter = .no :=
  missing_iff _ _
example : tests check_a4f1dc7cdb2e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第六条（节选）　市、县（市、区）文化主管部门负责本行政区域内永嘉昆曲保护工作。
直接负责事项
-/
def check_322ca1b35b72_6 : Rule := ⟨.direct, "市、县（市、区）文化主管部门", "本行政区域内永嘉昆曲保护工作"⟩
theorem rule_322ca1b35b72_6 (x : Record) :
    assess check_322ca1b35b72_6 x = .missing ↔
      x.inScope check_322ca1b35b72_6.office check_322ca1b35b72_6.matter = .yes ∧
      allocation check_322ca1b35b72_6 x = .yes ∧ x.performed check_322ca1b35b72_6.office check_322ca1b35b72_6.matter = .no :=
  missing_iff _ _
example : tests check_322ca1b35b72_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第五条（节选）　泰顺县发展改革、财政、自然资源和规划、住房城乡建设、公安、生态环境、交通运输、水行政、应急管理、城市管理、气象等主管部门应当按照各自职责，做好泰顺廊桥保护相关工作。
职责分工事项
-/
def check_b8aa228f2dde_5 : Rule := ⟨.allocated, "泰顺县发展改革、财政、自然资源和规划、住房城乡建设、公安、生态环境、交通运输、水行政、应急管理、城市管理、气象等主管部门", "做好泰顺廊桥保护相关工作"⟩
theorem rule_b8aa228f2dde_5 (x : Record) :
    assess check_b8aa228f2dde_5 x = .missing ↔
      x.inScope check_b8aa228f2dde_5.office check_b8aa228f2dde_5.matter = .yes ∧
      allocation check_b8aa228f2dde_5 x = .yes ∧ x.performed check_b8aa228f2dde_5.office check_b8aa228f2dde_5.matter = .no :=
  missing_iff _ _
example : tests check_b8aa228f2dde_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五条（节选）　其他相关行政管理部门按照各自职责，依法做好物业管理相关的监督管理工作。
职责分工事项
-/
def check_a02c5e47175c_5 : Rule := ⟨.allocated, "其他相关行政管理部门", "依法做好物业管理相关的监督管理工作"⟩
theorem rule_a02c5e47175c_5 (x : Record) :
    assess check_a02c5e47175c_5 x = .missing ↔
      x.inScope check_a02c5e47175c_5.office check_a02c5e47175c_5.matter = .yes ∧
      allocation check_a02c5e47175c_5 x = .yes ∧ x.performed check_a02c5e47175c_5.office check_a02c5e47175c_5.matter = .no :=
  missing_iff _ _
example : tests check_a02c5e47175c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第五条（节选）　市、县（市、区）自然资源和规划主管部门负责瓯柑种植区域农用地用途管制等工作。
直接负责事项
-/
def check_0c1985eb45d7_5 : Rule := ⟨.direct, "市、县（市、区）自然资源和规划主管部门", "瓯柑种植区域农用地用途管制等工作"⟩
theorem rule_0c1985eb45d7_5 (x : Record) :
    assess check_0c1985eb45d7_5 x = .missing ↔
      x.inScope check_0c1985eb45d7_5.office check_0c1985eb45d7_5.matter = .yes ∧
      allocation check_0c1985eb45d7_5 x = .yes ∧ x.performed check_0c1985eb45d7_5.office check_0c1985eb45d7_5.matter = .no :=
  missing_iff _ _
example : tests check_0c1985eb45d7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第三条（节选）　生态环境主管部门负责本行政区域内生态环境服务活动的监督管理。
直接负责事项
-/
def check_ab14418ded0d_3 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内生态环境服务活动的监督管理"⟩
theorem rule_ab14418ded0d_3 (x : Record) :
    assess check_ab14418ded0d_3 x = .missing ↔
      x.inScope check_ab14418ded0d_3.office check_ab14418ded0d_3.matter = .yes ∧
      allocation check_ab14418ded0d_3 x = .yes ∧ x.performed check_ab14418ded0d_3.office check_ab14418ded0d_3.matter = .no :=
  missing_iff _ _
example : tests check_ab14418ded0d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责对本行政区域内电梯安全实施监督管理。
直接负责事项
-/
def check_66a98cf0ce13_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "对本行政区域内电梯安全实施监督管理"⟩
theorem rule_66a98cf0ce13_4 (x : Record) :
    assess check_66a98cf0ce13_4 x = .missing ↔
      x.inScope check_66a98cf0ce13_4.office check_66a98cf0ce13_4.matter = .yes ∧
      allocation check_66a98cf0ce13_4 x = .yes ∧ x.performed check_66a98cf0ce13_4.office check_66a98cf0ce13_4.matter = .no :=
  missing_iff _ _
example : tests check_66a98cf0ce13_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第十一条（节选）　市有关部门按照各自职责，对荣誉市民事迹进行宣传报道。
职责分工事项
-/
def check_3539a86ca16b_11 : Rule := ⟨.allocated, "市有关部门", "对荣誉市民事迹进行宣传报道"⟩
theorem rule_3539a86ca16b_11 (x : Record) :
    assess check_3539a86ca16b_11 x = .missing ↔
      x.inScope check_3539a86ca16b_11.office check_3539a86ca16b_11.matter = .yes ∧
      allocation check_3539a86ca16b_11 x = .yes ∧ x.performed check_3539a86ca16b_11.office check_3539a86ca16b_11.matter = .no :=
  missing_iff _ _
example : tests check_3539a86ca16b_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第五条（节选）　交通运输主管部门负责轨道交通建设、运营和安全保护区的监督管理等工作。
直接负责事项
-/
def check_c206b574bfef_5 : Rule := ⟨.direct, "交通运输主管部门", "轨道交通建设、运营和安全保护区的监督管理等工作"⟩
theorem rule_c206b574bfef_5 (x : Record) :
    assess check_c206b574bfef_5 x = .missing ↔
      x.inScope check_c206b574bfef_5.office check_c206b574bfef_5.matter = .yes ∧
      allocation check_c206b574bfef_5 x = .yes ∧ x.performed check_c206b574bfef_5.office check_c206b574bfef_5.matter = .no :=
  missing_iff _ _
example : tests check_c206b574bfef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第五条（节选）　发展改革、教育、科学技术、民政、财政、人力资源社会保障、住房城乡建设、交通运输、农业农村、文化广电旅游、卫生健康、体育等有关部门按照各自职责，做好青年发展促进相关工作。
职责分工事项
-/
def check_6ea74613f973_5 : Rule := ⟨.allocated, "发展改革、教育、科学技术、民政、财政、人力资源社会保障、住房城乡建设、交通运输、农业农村、文化广电旅游、卫生健康、体育等有关部门", "做好青年发展促进相关工作"⟩
theorem rule_6ea74613f973_5 (x : Record) :
    assess check_6ea74613f973_5 x = .missing ↔
      x.inScope check_6ea74613f973_5.office check_6ea74613f973_5.matter = .yes ∧
      allocation check_6ea74613f973_5 x = .yes ∧ x.performed check_6ea74613f973_5.office check_6ea74613f973_5.matter = .no :=
  missing_iff _ _
example : tests check_6ea74613f973_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
