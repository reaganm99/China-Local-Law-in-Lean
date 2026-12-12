import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第六条（节选）　市、县（区）人民政府农业农村主管部门负责乡村清洁工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_5a0cacbf064b_6 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "乡村清洁工作的统筹协调、指导和监督检查"⟩
theorem rule_5a0cacbf064b_6 (x : Record) :
    assess check_5a0cacbf064b_6 x = .missing ↔
      x.inScope check_5a0cacbf064b_6.office check_5a0cacbf064b_6.matter = .yes ∧
      allocation check_5a0cacbf064b_6 x = .yes ∧ x.performed check_5a0cacbf064b_6.office check_5a0cacbf064b_6.matter = .no :=
  missing_iff _ _
example : tests check_5a0cacbf064b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十一条（节选）　乡（镇）人民政府负责本辖区内废旧农膜回收利用的组织、宣传和监督管理工作。
直接负责事项
-/
def check_5a0cacbf064b_21 : Rule := ⟨.direct, "乡（镇）人民政府", "本辖区内废旧农膜回收利用的组织、宣传和监督管理工作"⟩
theorem rule_5a0cacbf064b_21 (x : Record) :
    assess check_5a0cacbf064b_21 x = .missing ↔
      x.inScope check_5a0cacbf064b_21.office check_5a0cacbf064b_21.matter = .yes ∧
      allocation check_5a0cacbf064b_21 x = .yes ∧ x.performed check_5a0cacbf064b_21.office check_5a0cacbf064b_21.matter = .no :=
  missing_iff _ _
example : tests check_5a0cacbf064b_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十二条（节选）　市人民政府司法行政部门负责由政府各部门承担的立法规划、立法计划的组织、协调、督促和落实工作。
直接负责事项
-/
def check_a7ab5fc4ae73_12 : Rule := ⟨.direct, "市人民政府司法行政部门", "由政府各部门承担的立法规划、立法计划的组织、协调、督促和落实工作"⟩
theorem rule_a7ab5fc4ae73_12 (x : Record) :
    assess check_a7ab5fc4ae73_12 x = .missing ↔
      x.inScope check_a7ab5fc4ae73_12.office check_a7ab5fc4ae73_12.matter = .yes ∧
      allocation check_a7ab5fc4ae73_12 x = .yes ∧ x.performed check_a7ab5fc4ae73_12.office check_a7ab5fc4ae73_12.matter = .no :=
  missing_iff _ _
example : tests check_a7ab5fc4ae73_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十六条（节选）　常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_a7ab5fc4ae73_56 : Rule := ⟨.direct, "常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_a7ab5fc4ae73_56 (x : Record) :
    assess check_a7ab5fc4ae73_56 x = .missing ↔
      x.inScope check_a7ab5fc4ae73_56.office check_a7ab5fc4ae73_56.matter = .yes ∧
      allocation check_a7ab5fc4ae73_56 x = .yes ∧ x.performed check_a7ab5fc4ae73_56.office check_a7ab5fc4ae73_56.matter = .no :=
  missing_iff _ _
example : tests check_a7ab5fc4ae73_56 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第五条（节选）　市人民政府城市建设行政主管部门负责指导、监督城市市容和环境卫生管理工作。
直接负责事项
-/
def check_70b5883bd33c_5 : Rule := ⟨.direct, "市人民政府城市建设行政主管部门", "指导、监督城市市容和环境卫生管理工作"⟩
theorem rule_70b5883bd33c_5 (x : Record) :
    assess check_70b5883bd33c_5 x = .missing ↔
      x.inScope check_70b5883bd33c_5.office check_70b5883bd33c_5.matter = .yes ∧
      allocation check_70b5883bd33c_5 x = .yes ∧ x.performed check_70b5883bd33c_5.office check_70b5883bd33c_5.matter = .no :=
  missing_iff _ _
example : tests check_70b5883bd33c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第六条（节选）　商务部门负责再生资源回收企业和再生资源个体回收站点的监督管理。
直接负责事项
-/
def check_640436e9e365_6 : Rule := ⟨.direct, "商务部门", "再生资源回收企业和再生资源个体回收站点的监督管理"⟩
theorem rule_640436e9e365_6 (x : Record) :
    assess check_640436e9e365_6 x = .missing ↔
      x.inScope check_640436e9e365_6.office check_640436e9e365_6.matter = .yes ∧
      allocation check_640436e9e365_6 x = .yes ∧ x.performed check_640436e9e365_6.office check_640436e9e365_6.matter = .no :=
  missing_iff _ _
example : tests check_640436e9e365_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第五条（节选）　市、县（区）承担精神文明建设工作的部门负责本行政区域内文明行为促进工作的指导、协调、监督、检查和宣传等事宜。
直接负责事项
-/
def check_50a9c0b106b1_5 : Rule := ⟨.direct, "市、县（区）承担精神文明建设工作的部门", "本行政区域内文明行为促进工作的指导、协调、监督、检查和宣传等事宜"⟩
theorem rule_50a9c0b106b1_5 (x : Record) :
    assess check_50a9c0b106b1_5 x = .missing ↔
      x.inScope check_50a9c0b106b1_5.office check_50a9c0b106b1_5.matter = .yes ∧
      allocation check_50a9c0b106b1_5 x = .yes ∧ x.performed check_50a9c0b106b1_5.office check_50a9c0b106b1_5.matter = .no :=
  missing_iff _ _
example : tests check_50a9c0b106b1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
