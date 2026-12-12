import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十五条（节选）　常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_3ff67212623f_15 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_3ff67212623f_15 (x : Record) :
    assess check_3ff67212623f_15 x = .missing ↔
      x.inScope check_3ff67212623f_15.office check_3ff67212623f_15.matter = .yes ∧
      allocation check_3ff67212623f_15 x = .yes ∧ x.performed check_3ff67212623f_15.office check_3ff67212623f_15.matter = .no :=
  missing_iff _ _
example : tests check_3ff67212623f_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第七条（节选）　市、县级人民政府文化（文物）主管部门负责对传统村落规划范围内的文物、非物质文化遗产保护工作实施监督管理。
直接负责事项
-/
def check_d2db3588535e_7 : Rule := ⟨.direct, "市、县级人民政府文化（文物）主管部门", "对传统村落规划范围内的文物、非物质文化遗产保护工作实施监督管理"⟩
theorem rule_d2db3588535e_7 (x : Record) :
    assess check_d2db3588535e_7 x = .missing ↔
      x.inScope check_d2db3588535e_7.office check_d2db3588535e_7.matter = .yes ∧
      allocation check_d2db3588535e_7 x = .yes ∧ x.performed check_d2db3588535e_7.office check_d2db3588535e_7.matter = .no :=
  missing_iff _ _
example : tests check_d2db3588535e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第六条（节选）　公安机关交通管理部门负责道路临时停车泊位的设置、管理和违法停车治理工作。
直接负责事项
-/
def check_845971afebf1_6 : Rule := ⟨.direct, "公安机关交通管理部门", "道路临时停车泊位的设置、管理和违法停车治理工作"⟩
theorem rule_845971afebf1_6 (x : Record) :
    assess check_845971afebf1_6 x = .missing ↔
      x.inScope check_845971afebf1_6.office check_845971afebf1_6.matter = .yes ∧
      allocation check_845971afebf1_6 x = .yes ∧ x.performed check_845971afebf1_6.office check_845971afebf1_6.matter = .no :=
  missing_iff _ _
example : tests check_845971afebf1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二十二条（节选）　发展改革、自然资源规划、公安机关交通管理等部门应当根据各自职责将停车场相关信息与智慧停车公共服务系统共享。
职责分工事项
-/
def check_845971afebf1_22 : Rule := ⟨.allocated, "发展改革、自然资源规划、公安机关交通管理等部门", "将停车场相关信息与智慧停车公共服务系统共享"⟩
theorem rule_845971afebf1_22 (x : Record) :
    assess check_845971afebf1_22 x = .missing ↔
      x.inScope check_845971afebf1_22.office check_845971afebf1_22.matter = .yes ∧
      allocation check_845971afebf1_22 x = .yes ∧ x.performed check_845971afebf1_22.office check_845971afebf1_22.matter = .no :=
  missing_iff _ _
example : tests check_845971afebf1_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第五条（节选）　县级人民政府交通运输主管部门负责本行政区域内城市公共汽车客运管理工作。
直接负责事项
-/
def check_a1349aab887a_5 : Rule := ⟨.direct, "县级人民政府交通运输主管部门", "本行政区域内城市公共汽车客运管理工作"⟩
theorem rule_a1349aab887a_5 (x : Record) :
    assess check_a1349aab887a_5 x = .missing ↔
      x.inScope check_a1349aab887a_5.office check_a1349aab887a_5.matter = .yes ∧
      allocation check_a1349aab887a_5 x = .yes ∧ x.performed check_a1349aab887a_5.office check_a1349aab887a_5.matter = .no :=
  missing_iff _ _
example : tests check_a1349aab887a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第五条（节选）　市、县级人民政府市容环境卫生主管部门负责本行政区域的市容和环境卫生管理工作。
直接负责事项
-/
def check_efa1d446a626_5 : Rule := ⟨.direct, "市、县级人民政府市容环境卫生主管部门", "本行政区域的市容和环境卫生管理工作"⟩
theorem rule_efa1d446a626_5 (x : Record) :
    assess check_efa1d446a626_5 x = .missing ↔
      x.inScope check_efa1d446a626_5.office check_efa1d446a626_5.matter = .yes ∧
      allocation check_efa1d446a626_5 x = .yes ∧ x.performed check_efa1d446a626_5.office check_efa1d446a626_5.matter = .no :=
  missing_iff _ _
example : tests check_efa1d446a626_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第四条（节选）　精神文明建设工作机构负责文明行为促进工作的规划实施、指导协调、督促检查和评估通报等工作。
直接负责事项
-/
def check_18b744163704_4 : Rule := ⟨.direct, "精神文明建设工作机构", "文明行为促进工作的规划实施、指导协调、督促检查和评估通报等工作"⟩
theorem rule_18b744163704_4 (x : Record) :
    assess check_18b744163704_4 x = .missing ↔
      x.inScope check_18b744163704_4.office check_18b744163704_4.matter = .yes ∧
      allocation check_18b744163704_4 x = .yes ∧ x.performed check_18b744163704_4.office check_18b744163704_4.matter = .no :=
  missing_iff _ _
example : tests check_18b744163704_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第六条（节选）　达州市人民政府林业主管部门负责莲花湖湿地保护的组织、协调、指导、监督、处置工作。
直接负责事项
-/
def check_720f7a871de1_6 : Rule := ⟨.direct, "达州市人民政府林业主管部门", "莲花湖湿地保护的组织、协调、指导、监督、处置工作"⟩
theorem rule_720f7a871de1_6 (x : Record) :
    assess check_720f7a871de1_6 x = .missing ↔
      x.inScope check_720f7a871de1_6.office check_720f7a871de1_6.matter = .yes ∧
      allocation check_720f7a871de1_6 x = .yes ∧ x.performed check_720f7a871de1_6.office check_720f7a871de1_6.matter = .no :=
  missing_iff _ _
example : tests check_720f7a871de1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第五条（节选）　乡镇人民政府负责本辖区内违法建设的防控以及乡、村规划区内违法建设查处工作。
直接负责事项
-/
def check_6ac9d1651f08_5 : Rule := ⟨.direct, "乡镇人民政府", "本辖区内违法建设的防控以及乡、村规划区内违法建设查处工作"⟩
theorem rule_6ac9d1651f08_5 (x : Record) :
    assess check_6ac9d1651f08_5 x = .missing ↔
      x.inScope check_6ac9d1651f08_5.office check_6ac9d1651f08_5.matter = .yes ∧
      allocation check_6ac9d1651f08_5 x = .yes ∧ x.performed check_6ac9d1651f08_5.office check_6ac9d1651f08_5.matter = .no :=
  missing_iff _ _
example : tests check_6ac9d1651f08_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第六条（节选）　市、县（市、区）人民政府林业主管部门负责林区内野生药用植物、林区外珍贵野生树木中的药用植物的保护与利用工作；
直接负责事项
-/
def check_545de03d9714_6 : Rule := ⟨.direct, "市、县（市、区）人民政府林业主管部门", "林区内野生药用植物、林区外珍贵野生树木中的药用植物的保护与利用工作"⟩
theorem rule_545de03d9714_6 (x : Record) :
    assess check_545de03d9714_6 x = .missing ↔
      x.inScope check_545de03d9714_6.office check_545de03d9714_6.matter = .yes ∧
      allocation check_545de03d9714_6 x = .yes ∧ x.performed check_545de03d9714_6.office check_545de03d9714_6.matter = .no :=
  missing_iff _ _
example : tests check_545de03d9714_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第五条（节选）　市、县级人民政府负责本行政区域内的集中式饮用水水源的保护和管理工作。
直接负责事项
-/
def check_2e4ec1da35e5_5 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内的集中式饮用水水源的保护和管理工作"⟩
theorem rule_2e4ec1da35e5_5 (x : Record) :
    assess check_2e4ec1da35e5_5 x = .missing ↔
      x.inScope check_2e4ec1da35e5_5.office check_2e4ec1da35e5_5.matter = .yes ∧
      allocation check_2e4ec1da35e5_5 x = .yes ∧ x.performed check_2e4ec1da35e5_5.office check_2e4ec1da35e5_5.matter = .no :=
  missing_iff _ _
example : tests check_2e4ec1da35e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
