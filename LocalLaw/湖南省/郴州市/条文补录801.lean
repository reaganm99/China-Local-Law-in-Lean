import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第五条（节选）　农业农村主管部门负责村民住房建设的宅基地监督、管理和服务工作。
直接负责事项
-/
def check_52d8074c8eb8_5 : Rule := ⟨.direct, "农业农村主管部门", "村民住房建设的宅基地监督、管理和服务工作"⟩
theorem rule_52d8074c8eb8_5 (x : Record) :
    assess check_52d8074c8eb8_5 x = .missing ↔
      x.inScope check_52d8074c8eb8_5.office check_52d8074c8eb8_5.matter = .yes ∧
      allocation check_52d8074c8eb8_5 x = .yes ∧ x.performed check_52d8074c8eb8_5.office check_52d8074c8eb8_5.matter = .no :=
  missing_iff _ _
example : tests check_52d8074c8eb8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内历史文化名城、名镇、名村的保护和监督管理工作。
直接负责事项
-/
def check_4b5aa0d8d87f_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内历史文化名城、名镇、名村的保护和监督管理工作"⟩
theorem rule_4b5aa0d8d87f_4 (x : Record) :
    assess check_4b5aa0d8d87f_4 x = .missing ↔
      x.inScope check_4b5aa0d8d87f_4.office check_4b5aa0d8d87f_4.matter = .yes ∧
      allocation check_4b5aa0d8d87f_4 x = .yes ∧ x.performed check_4b5aa0d8d87f_4.office check_4b5aa0d8d87f_4.matter = .no :=
  missing_iff _ _
example : tests check_4b5aa0d8d87f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第六条（节选）　市、县（市、区）人民政府住房和城乡建设行政主管部门负责本行政区域内历史文化名城、名镇、名村保护与监督管理的具体工作。
直接负责事项
-/
def check_4b5aa0d8d87f_6 : Rule := ⟨.direct, "市、县（市、区）人民政府住房和城乡建设行政主管部门", "本行政区域内历史文化名城、名镇、名村保护与监督管理的具体工作"⟩
theorem rule_4b5aa0d8d87f_6 (x : Record) :
    assess check_4b5aa0d8d87f_6 x = .missing ↔
      x.inScope check_4b5aa0d8d87f_6.office check_4b5aa0d8d87f_6.matter = .yes ∧
      allocation check_4b5aa0d8d87f_6 x = .yes ∧ x.performed check_4b5aa0d8d87f_6.office check_4b5aa0d8d87f_6.matter = .no :=
  missing_iff _ _
example : tests check_4b5aa0d8d87f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第四条（节选）　市、县（市、区）人民政府市场监督管理部门负责本行政区域内农贸市场的综合监督管理工作。
直接负责事项
-/
def check_c4557adc36ee_4 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "本行政区域内农贸市场的综合监督管理工作"⟩
theorem rule_c4557adc36ee_4 (x : Record) :
    assess check_c4557adc36ee_4 x = .missing ↔
      x.inScope check_c4557adc36ee_4.office check_c4557adc36ee_4.matter = .yes ∧
      allocation check_c4557adc36ee_4 x = .yes ∧ x.performed check_c4557adc36ee_4.office check_c4557adc36ee_4.matter = .no :=
  missing_iff _ _
example : tests check_c4557adc36ee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第四条（节选）　环境卫生主管部门负责本行政区域的市容环境卫生管理工作。
直接负责事项
-/
def check_0b8f22303edb_4 : Rule := ⟨.direct, "环境卫生主管部门", "本行政区域的市容环境卫生管理工作"⟩
theorem rule_0b8f22303edb_4 (x : Record) :
    assess check_0b8f22303edb_4 x = .missing ↔
      x.inScope check_0b8f22303edb_4.office check_0b8f22303edb_4.matter = .yes ∧
      allocation check_0b8f22303edb_4 x = .yes ∧ x.performed check_0b8f22303edb_4.office check_0b8f22303edb_4.matter = .no :=
  missing_iff _ _
example : tests check_0b8f22303edb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第三条（节选）　街道办事处、乡镇人民政府负责实施本辖区内的居家养老服务工作；
直接负责事项
-/
def check_422c45febc0c_3 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "实施本辖区内的居家养老服务工作"⟩
theorem rule_422c45febc0c_3 (x : Record) :
    assess check_422c45febc0c_3 x = .missing ↔
      x.inScope check_422c45febc0c_3.office check_422c45febc0c_3.matter = .yes ∧
      allocation check_422c45febc0c_3 x = .yes ∧ x.performed check_422c45febc0c_3.office check_422c45febc0c_3.matter = .no :=
  missing_iff _ _
example : tests check_422c45febc0c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第五条（节选）　市房产主管部门负责全市房屋安全的监督管理工作。
直接负责事项
-/
def check_f75dcba1fc6f_5 : Rule := ⟨.direct, "市房产主管部门", "全市房屋安全的监督管理工作"⟩
theorem rule_f75dcba1fc6f_5 (x : Record) :
    assess check_f75dcba1fc6f_5 x = .missing ↔
      x.inScope check_f75dcba1fc6f_5.office check_f75dcba1fc6f_5.matter = .yes ∧
      allocation check_f75dcba1fc6f_5 x = .yes ∧ x.performed check_f75dcba1fc6f_5.office check_f75dcba1fc6f_5.matter = .no :=
  missing_iff _ _
example : tests check_f75dcba1fc6f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文节选
第二条（节选）　林业主管部门负责森林防火区的野外用火监督管理工作；
直接负责事项
-/
def check_195b8d762a95_2 : Rule := ⟨.direct, "林业主管部门", "森林防火区的野外用火监督管理工作"⟩
theorem rule_195b8d762a95_2 (x : Record) :
    assess check_195b8d762a95_2 x = .missing ↔
      x.inScope check_195b8d762a95_2.office check_195b8d762a95_2.matter = .yes ∧
      allocation check_195b8d762a95_2 x = .yes ∧ x.performed check_195b8d762a95_2.office check_195b8d762a95_2.matter = .no :=
  missing_iff _ _
example : tests check_195b8d762a95_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
