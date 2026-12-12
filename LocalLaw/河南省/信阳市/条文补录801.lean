import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第五条（节选）　市、县城乡规划主管部门负责对传统村落的保护发展规划工作实施监督、管理、指导。
直接负责事项
-/
def check_ef7065c37e97_5 : Rule := ⟨.direct, "市、县城乡规划主管部门", "对传统村落的保护发展规划工作实施监督、管理、指导"⟩
theorem rule_ef7065c37e97_5 (x : Record) :
    assess check_ef7065c37e97_5 x = .missing ↔
      x.inScope check_ef7065c37e97_5.office check_ef7065c37e97_5.matter = .yes ∧
      allocation check_ef7065c37e97_5 x = .yes ∧ x.performed check_ef7065c37e97_5.office check_ef7065c37e97_5.matter = .no :=
  missing_iff _ _
example : tests check_ef7065c37e97_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第六条（节选）　市、县、区人民政府物业管理主管部门负责本行政区域内住宅小区物业管理活动的监督管理工作。
直接负责事项
-/
def check_f56bef3f9b7c_6 : Rule := ⟨.direct, "市、县、区人民政府物业管理主管部门", "本行政区域内住宅小区物业管理活动的监督管理工作"⟩
theorem rule_f56bef3f9b7c_6 (x : Record) :
    assess check_f56bef3f9b7c_6 x = .missing ↔
      x.inScope check_f56bef3f9b7c_6.office check_f56bef3f9b7c_6.matter = .yes ∧
      allocation check_f56bef3f9b7c_6 x = .yes ∧ x.performed check_f56bef3f9b7c_6.office check_f56bef3f9b7c_6.matter = .no :=
  missing_iff _ _
example : tests check_f56bef3f9b7c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十六条（节选）　市、县、区文化广电旅游部门负责信阳毛尖茶相关非物质文化遗产本级代表性项目、代表性传承人的记录、建档、推荐、认定等工作。
直接负责事项
-/
def check_c7aa218003b2_26 : Rule := ⟨.direct, "市、县、区文化广电旅游部门", "信阳毛尖茶相关非物质文化遗产本级代表性项目、代表性传承人的记录、建档、推荐、认定等工作"⟩
theorem rule_c7aa218003b2_26 (x : Record) :
    assess check_c7aa218003b2_26 x = .missing ↔
      x.inScope check_c7aa218003b2_26.office check_c7aa218003b2_26.matter = .yes ∧
      allocation check_c7aa218003b2_26 x = .yes ∧ x.performed check_c7aa218003b2_26.office check_c7aa218003b2_26.matter = .no :=
  missing_iff _ _
example : tests check_c7aa218003b2_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第六条（节选）　城市管理主管部门负责停车场管理的统筹、协调、监督、指导工作。
直接负责事项
-/
def check_878f8b2750ab_6 : Rule := ⟨.direct, "城市管理主管部门", "停车场管理的统筹、协调、监督、指导工作"⟩
theorem rule_878f8b2750ab_6 (x : Record) :
    assess check_878f8b2750ab_6 x = .missing ↔
      x.inScope check_878f8b2750ab_6.office check_878f8b2750ab_6.matter = .yes ∧
      allocation check_878f8b2750ab_6 x = .yes ∧ x.performed check_878f8b2750ab_6.office check_878f8b2750ab_6.matter = .no :=
  missing_iff _ _
example : tests check_878f8b2750ab_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第六条（节选）　市人民政府负责全市城乡人居环境综合治理规划的编制工作。
直接负责事项
-/
def check_37343e54f7f2_6 : Rule := ⟨.direct, "市人民政府", "全市城乡人居环境综合治理规划的编制工作"⟩
theorem rule_37343e54f7f2_6 (x : Record) :
    assess check_37343e54f7f2_6 x = .missing ↔
      x.inScope check_37343e54f7f2_6.office check_37343e54f7f2_6.matter = .yes ∧
      allocation check_37343e54f7f2_6 x = .yes ∧ x.performed check_37343e54f7f2_6.office check_37343e54f7f2_6.matter = .no :=
  missing_iff _ _
example : tests check_37343e54f7f2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第六条（节选）　市、县、区城乡社区治理主管部门负责本行政区域内城乡社区治理的统筹协调、综合指导和监督检查等工作。
直接负责事项
-/
def check_dc728825f41d_6 : Rule := ⟨.direct, "市、县、区城乡社区治理主管部门", "本行政区域内城乡社区治理的统筹协调、综合指导和监督检查等工作"⟩
theorem rule_dc728825f41d_6 (x : Record) :
    assess check_dc728825f41d_6 x = .missing ↔
      x.inScope check_dc728825f41d_6.office check_dc728825f41d_6.matter = .yes ∧
      allocation check_dc728825f41d_6 x = .yes ∧ x.performed check_dc728825f41d_6.office check_dc728825f41d_6.matter = .no :=
  missing_iff _ _
example : tests check_dc728825f41d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第五条（节选）　市、县（区）人民政府市容环境卫生行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_e96b4b3ef705_5 : Rule := ⟨.direct, "市、县（区）人民政府市容环境卫生行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_e96b4b3ef705_5 (x : Record) :
    assess check_e96b4b3ef705_5 x = .missing ↔
      x.inScope check_e96b4b3ef705_5.office check_e96b4b3ef705_5.matter = .yes ∧
      allocation check_e96b4b3ef705_5 x = .yes ∧ x.performed check_e96b4b3ef705_5.office check_e96b4b3ef705_5.matter = .no :=
  missing_iff _ _
example : tests check_e96b4b3ef705_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第五条（节选）　各县、区排水主管部门负责本辖区内排水管理工作。
直接负责事项
-/
def check_667813961dc9_5 : Rule := ⟨.direct, "各县、区排水主管部门", "本辖区内排水管理工作"⟩
theorem rule_667813961dc9_5 (x : Record) :
    assess check_667813961dc9_5 x = .missing ↔
      x.inScope check_667813961dc9_5.office check_667813961dc9_5.matter = .yes ∧
      allocation check_667813961dc9_5 x = .yes ∧ x.performed check_667813961dc9_5.office check_667813961dc9_5.matter = .no :=
  missing_iff _ _
example : tests check_667813961dc9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第五条（节选）　市、县、区城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_413eaeab29a8_5 : Rule := ⟨.direct, "市、县、区城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_413eaeab29a8_5 (x : Record) :
    assess check_413eaeab29a8_5 x = .missing ↔
      x.inScope check_413eaeab29a8_5.office check_413eaeab29a8_5.matter = .yes ∧
      allocation check_413eaeab29a8_5 x = .yes ∧ x.performed check_413eaeab29a8_5.office check_413eaeab29a8_5.matter = .no :=
  missing_iff _ _
example : tests check_413eaeab29a8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第五条（节选）　公安机关交通管理部门负责城市道路交通安全设施的管理工作。
直接负责事项
-/
def check_946462194ae8_5 : Rule := ⟨.direct, "公安机关交通管理部门", "城市道路交通安全设施的管理工作"⟩
theorem rule_946462194ae8_5 (x : Record) :
    assess check_946462194ae8_5 x = .missing ↔
      x.inScope check_946462194ae8_5.office check_946462194ae8_5.matter = .yes ∧
      allocation check_946462194ae8_5 x = .yes ∧ x.performed check_946462194ae8_5.office check_946462194ae8_5.matter = .no :=
  missing_iff _ _
example : tests check_946462194ae8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第五条（节选）　市、县、区人民政府政务服务管理部门负责统筹、协调、指导和监督本行政区域的政务服务工作。
直接负责事项
-/
def check_1b4553b9c3f5_5 : Rule := ⟨.direct, "市、县、区人民政府政务服务管理部门", "统筹、协调、指导和监督本行政区域的政务服务工作"⟩
theorem rule_1b4553b9c3f5_5 (x : Record) :
    assess check_1b4553b9c3f5_5 x = .missing ↔
      x.inScope check_1b4553b9c3f5_5.office check_1b4553b9c3f5_5.matter = .yes ∧
      allocation check_1b4553b9c3f5_5 x = .yes ∧ x.performed check_1b4553b9c3f5_5.office check_1b4553b9c3f5_5.matter = .no :=
  missing_iff _ _
example : tests check_1b4553b9c3f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第六条（节选）　卫生健康部门负责民宿公共卫生监督管理工作。
直接负责事项
-/
def check_ab519164291f_6 : Rule := ⟨.direct, "卫生健康部门", "民宿公共卫生监督管理工作"⟩
theorem rule_ab519164291f_6 (x : Record) :
    assess check_ab519164291f_6 x = .missing ↔
      x.inScope check_ab519164291f_6.office check_ab519164291f_6.matter = .yes ∧
      allocation check_ab519164291f_6 x = .yes ∧ x.performed check_ab519164291f_6.office check_ab519164291f_6.matter = .no :=
  missing_iff _ _
example : tests check_ab519164291f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第六条（节选）　市、县（区）人民政府公安、生态环境、交通运输、自然资源、市场监管、农业农村、应急管理等部门在各自职责范围内做好河道采砂管理相关工作。
职责分工事项
-/
def check_2438e3e147ed_6 : Rule := ⟨.allocated, "市、县（区）人民政府公安、生态环境、交通运输、自然资源、市场监管、农业农村、应急管理等部门", "做好河道采砂管理相关工作"⟩
theorem rule_2438e3e147ed_6 (x : Record) :
    assess check_2438e3e147ed_6 x = .missing ↔
      x.inScope check_2438e3e147ed_6.office check_2438e3e147ed_6.matter = .yes ∧
      allocation check_2438e3e147ed_6 x = .yes ∧ x.performed check_2438e3e147ed_6.office check_2438e3e147ed_6.matter = .no :=
  missing_iff _ _
example : tests check_2438e3e147ed_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第六条（节选）　市、县（区）人民政府文化文物旅游主管部门负责指导、协调、监督和组织实施本行政区域内红色资源的保护管理工作。
直接负责事项
-/
def check_9d14e8868137_6 : Rule := ⟨.direct, "市、县（区）人民政府文化文物旅游主管部门", "指导、协调、监督和组织实施本行政区域内红色资源的保护管理工作"⟩
theorem rule_9d14e8868137_6 (x : Record) :
    assess check_9d14e8868137_6 x = .missing ↔
      x.inScope check_9d14e8868137_6.office check_9d14e8868137_6.matter = .yes ∧
      allocation check_9d14e8868137_6 x = .yes ∧ x.performed check_9d14e8868137_6.office check_9d14e8868137_6.matter = .no :=
  missing_iff _ _
example : tests check_9d14e8868137_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
