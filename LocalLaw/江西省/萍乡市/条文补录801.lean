import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第三条（节选）　市、县（区）人民政府科学技术主管部门负责本行政区域内企业科技创新的统筹协调、服务保障和监督实施等工作。
直接负责事项
-/
def check_4d6c492a59f3_3 : Rule := ⟨.direct, "市、县（区）人民政府科学技术主管部门", "本行政区域内企业科技创新的统筹协调、服务保障和监督实施等工作"⟩
theorem rule_4d6c492a59f3_3 (x : Record) :
    assess check_4d6c492a59f3_3 x = .missing ↔
      x.inScope check_4d6c492a59f3_3.office check_4d6c492a59f3_3.matter = .yes ∧
      allocation check_4d6c492a59f3_3 x = .yes ∧ x.performed check_4d6c492a59f3_3.office check_4d6c492a59f3_3.matter = .no :=
  missing_iff _ _
example : tests check_4d6c492a59f3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第五条（节选）　县级以上人民政府市容环境卫生主管部门负责本辖区市容和环境卫生的监督管理工作。
直接负责事项
-/
def check_8af785fc3947_5 : Rule := ⟨.direct, "县级以上人民政府市容环境卫生主管部门", "本辖区市容和环境卫生的监督管理工作"⟩
theorem rule_8af785fc3947_5 (x : Record) :
    assess check_8af785fc3947_5 x = .missing ↔
      x.inScope check_8af785fc3947_5.office check_8af785fc3947_5.matter = .yes ∧
      allocation check_8af785fc3947_5 x = .yes ∧ x.performed check_8af785fc3947_5.office check_8af785fc3947_5.matter = .no :=
  missing_iff _ _
example : tests check_8af785fc3947_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第五条（节选）　水行政主管部门负责对饮用水水源保护范围内水资源、河道采砂、水域岸线、水土流失、涉水工程设施建设实施监督管理。
直接负责事项
-/
def check_14375d131758_5 : Rule := ⟨.direct, "水行政主管部门", "对饮用水水源保护范围内水资源、河道采砂、水域岸线、水土流失、涉水工程设施建设实施监督管理"⟩
theorem rule_14375d131758_5 (x : Record) :
    assess check_14375d131758_5 x = .missing ↔
      x.inScope check_14375d131758_5.office check_14375d131758_5.matter = .yes ∧
      allocation check_14375d131758_5 x = .yes ∧ x.performed check_14375d131758_5.office check_14375d131758_5.matter = .no :=
  missing_iff _ _
example : tests check_14375d131758_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第四条（节选）　市生态环境主管部门负责联席会议日常工作。
直接负责事项
-/
def check_b17670554fed_4 : Rule := ⟨.direct, "市生态环境主管部门", "联席会议日常工作"⟩
theorem rule_b17670554fed_4 (x : Record) :
    assess check_b17670554fed_4 x = .missing ↔
      x.inScope check_b17670554fed_4.office check_b17670554fed_4.matter = .yes ∧
      allocation check_b17670554fed_4 x = .yes ∧ x.performed check_b17670554fed_4.office check_b17670554fed_4.matter = .no :=
  missing_iff _ _
example : tests check_b17670554fed_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第五条（节选）　气象主管机构负责组织管理和指导本行政区域内的雷电灾害防御工作。
直接负责事项
-/
def check_b44bc086ec0b_5 : Rule := ⟨.direct, "气象主管机构", "组织管理和指导本行政区域内的雷电灾害防御工作"⟩
theorem rule_b44bc086ec0b_5 (x : Record) :
    assess check_b44bc086ec0b_5 x = .missing ↔
      x.inScope check_b44bc086ec0b_5.office check_b44bc086ec0b_5.matter = .yes ∧
      allocation check_b44bc086ec0b_5 x = .yes ∧ x.performed check_b44bc086ec0b_5.office check_b44bc086ec0b_5.matter = .no :=
  missing_iff _ _
example : tests check_b44bc086ec0b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
