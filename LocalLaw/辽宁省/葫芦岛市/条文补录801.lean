import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第五条（节选）　市、县（市）区人民政府环境卫生主管部门负责本辖区内的市容和环境卫生管理工作。
直接负责事项
-/
def check_91534527b6ac_5 : Rule := ⟨.direct, "市、县（市）区人民政府环境卫生主管部门", "本辖区内的市容和环境卫生管理工作"⟩
theorem rule_91534527b6ac_5 (x : Record) :
    assess check_91534527b6ac_5 x = .missing ↔
      x.inScope check_91534527b6ac_5.office check_91534527b6ac_5.matter = .yes ∧
      allocation check_91534527b6ac_5 x = .yes ∧ x.performed check_91534527b6ac_5.office check_91534527b6ac_5.matter = .no :=
  missing_iff _ _
example : tests check_91534527b6ac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第五条（节选）　市、县（市）区人民政府相关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_23b6aaa64ac6_5 : Rule := ⟨.allocated, "市、县（市）区人民政府相关部门", "做好文明行为促进工作"⟩
theorem rule_23b6aaa64ac6_5 (x : Record) :
    assess check_23b6aaa64ac6_5 x = .missing ↔
      x.inScope check_23b6aaa64ac6_5.office check_23b6aaa64ac6_5.matter = .yes ∧
      allocation check_23b6aaa64ac6_5 x = .yes ∧ x.performed check_23b6aaa64ac6_5.office check_23b6aaa64ac6_5.matter = .no :=
  missing_iff _ _
example : tests check_23b6aaa64ac6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第六条（节选）　城市管理部门负责建筑物配建停车场、公共停车场、临时公共停车场、人行道停车泊位和公共停车泊位等停车设施的监督管理工作。
直接负责事项
-/
def check_5ddcb8b48d9d_6 : Rule := ⟨.direct, "城市管理部门", "建筑物配建停车场、公共停车场、临时公共停车场、人行道停车泊位和公共停车泊位等停车设施的监督管理工作"⟩
theorem rule_5ddcb8b48d9d_6 (x : Record) :
    assess check_5ddcb8b48d9d_6 x = .missing ↔
      x.inScope check_5ddcb8b48d9d_6.office check_5ddcb8b48d9d_6.matter = .yes ∧
      allocation check_5ddcb8b48d9d_6 x = .yes ∧ x.performed check_5ddcb8b48d9d_6.office check_5ddcb8b48d9d_6.matter = .no :=
  missing_iff _ _
example : tests check_5ddcb8b48d9d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第四条（节选）　市、县（市）区人民政府民政部门是殡葬管理工作的行政主管部门,其所属的殡葬管理机构负责殡葬管理日常工作。
直接负责事项
-/
def check_2973d5493536_4 : Rule := ⟨.direct, "市、县（市）区人民政府民政部门是殡葬管理工作的行政主管部门,其所属的殡葬管理机构", "殡葬管理日常工作"⟩
theorem rule_2973d5493536_4 (x : Record) :
    assess check_2973d5493536_4 x = .missing ↔
      x.inScope check_2973d5493536_4.office check_2973d5493536_4.matter = .yes ∧
      allocation check_2973d5493536_4 x = .yes ∧ x.performed check_2973d5493536_4.office check_2973d5493536_4.matter = .no :=
  missing_iff _ _
example : tests check_2973d5493536_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第四条（节选）　公安机关交通管理部门负责本行政区域内电动自行车的登记和道路通行管理。
直接负责事项
-/
def check_0e10219e9434_4 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内电动自行车的登记和道路通行管理"⟩
theorem rule_0e10219e9434_4 (x : Record) :
    assess check_0e10219e9434_4 x = .missing ↔
      x.inScope check_0e10219e9434_4.office check_0e10219e9434_4.matter = .yes ∧
      allocation check_0e10219e9434_4 x = .yes ∧ x.performed check_0e10219e9434_4.office check_0e10219e9434_4.matter = .no :=
  missing_iff _ _
example : tests check_0e10219e9434_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第五条（节选）　发展和改革、工业和信息化、自然资源、住房和城乡建设、财政、公安、水利、科技、市场监督管理等有关部门在各自职责范围内，做好畜禽养殖污染防治相关工作。
职责分工事项
-/
def check_52fbd9d273eb_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、自然资源、住房和城乡建设、财政、公安、水利、科技、市场监督管理等有关部门", "做好畜禽养殖污染防治相关工作"⟩
theorem rule_52fbd9d273eb_5 (x : Record) :
    assess check_52fbd9d273eb_5 x = .missing ↔
      x.inScope check_52fbd9d273eb_5.office check_52fbd9d273eb_5.matter = .yes ∧
      allocation check_52fbd9d273eb_5 x = .yes ∧ x.performed check_52fbd9d273eb_5.office check_52fbd9d273eb_5.matter = .no :=
  missing_iff _ _
example : tests check_52fbd9d273eb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第四条（节选）　生态环境主管部门负责对本行政区域内饮用水水源保护及污染防治工作实施统一监督管理。
直接负责事项
-/
def check_b237cb2ebe48_4 : Rule := ⟨.direct, "生态环境主管部门", "对本行政区域内饮用水水源保护及污染防治工作实施统一监督管理"⟩
theorem rule_b237cb2ebe48_4 (x : Record) :
    assess check_b237cb2ebe48_4 x = .missing ↔
      x.inScope check_b237cb2ebe48_4.office check_b237cb2ebe48_4.matter = .yes ∧
      allocation check_b237cb2ebe48_4 x = .yes ∧ x.performed check_b237cb2ebe48_4.office check_b237cb2ebe48_4.matter = .no :=
  missing_iff _ _
example : tests check_b237cb2ebe48_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
