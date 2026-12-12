import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第五条（节选）　州、市（县）人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_0c97cf09bbbb_5 : Rule := ⟨.direct, "州、市（县）人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_0c97cf09bbbb_5 (x : Record) :
    assess check_0c97cf09bbbb_5 x = .missing ↔
      x.inScope check_0c97cf09bbbb_5.office check_0c97cf09bbbb_5.matter = .yes ∧
      allocation check_0c97cf09bbbb_5 x = .yes ∧ x.performed check_0c97cf09bbbb_5.office check_0c97cf09bbbb_5.matter = .no :=
  missing_iff _ _
example : tests check_0c97cf09bbbb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第七条（节选）　州、县（市）人民政府、大柴旦行委文化和旅游主管部门负责本行政区域内生态旅游高质量发展促进工作。
直接负责事项
-/
def check_4c63a627c2ee_7 : Rule := ⟨.direct, "州、县（市）人民政府、大柴旦行委文化和旅游主管部门", "本行政区域内生态旅游高质量发展促进工作"⟩
theorem rule_4c63a627c2ee_7 (x : Record) :
    assess check_4c63a627c2ee_7 x = .missing ↔
      x.inScope check_4c63a627c2ee_7.office check_4c63a627c2ee_7.matter = .yes ∧
      allocation check_4c63a627c2ee_7 x = .yes ∧ x.performed check_4c63a627c2ee_7.office check_4c63a627c2ee_7.matter = .no :=
  missing_iff _ _
example : tests check_4c63a627c2ee_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
