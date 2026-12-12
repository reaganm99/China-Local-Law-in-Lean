import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第五条（节选）　市、县（市）区精神文明建设工作机构负责本行政区域内文明行为促进工作的组织协调、督促检查。
直接负责事项
-/
def check_dddb7f1c173c_5 : Rule := ⟨.direct, "市、县（市）区精神文明建设工作机构", "本行政区域内文明行为促进工作的组织协调、督促检查"⟩
theorem rule_dddb7f1c173c_5 (x : Record) :
    assess check_dddb7f1c173c_5 x = .missing ↔
      x.inScope check_dddb7f1c173c_5.office check_dddb7f1c173c_5.matter = .yes ∧
      allocation check_dddb7f1c173c_5 x = .yes ∧ x.performed check_dddb7f1c173c_5.office check_dddb7f1c173c_5.matter = .no :=
  missing_iff _ _
example : tests check_dddb7f1c173c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第六条（节选）　市人民政府环境卫生主管部门负责餐厨废弃物投放、收运、处置的监督管理工作。
直接负责事项
-/
def check_124fd57301a6_6 : Rule := ⟨.direct, "市人民政府环境卫生主管部门", "餐厨废弃物投放、收运、处置的监督管理工作"⟩
theorem rule_124fd57301a6_6 (x : Record) :
    assess check_124fd57301a6_6 x = .missing ↔
      x.inScope check_124fd57301a6_6.office check_124fd57301a6_6.matter = .yes ∧
      allocation check_124fd57301a6_6 x = .yes ∧ x.performed check_124fd57301a6_6.office check_124fd57301a6_6.matter = .no :=
  missing_iff _ _
example : tests check_124fd57301a6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第五条（节选）　牡丹江市人民政府生态环境、交通运输、农业农村、体育、公安、应急管理等部门应当按照各自职责，做好镜泊湖水域船舶管理相关工作。
职责分工事项
-/
def check_e1e2cd7aaa95_5 : Rule := ⟨.allocated, "牡丹江市人民政府生态环境、交通运输、农业农村、体育、公安、应急管理等部门", "做好镜泊湖水域船舶管理相关工作"⟩
theorem rule_e1e2cd7aaa95_5 (x : Record) :
    assess check_e1e2cd7aaa95_5 x = .missing ↔
      x.inScope check_e1e2cd7aaa95_5.office check_e1e2cd7aaa95_5.matter = .yes ∧
      allocation check_e1e2cd7aaa95_5 x = .yes ∧ x.performed check_e1e2cd7aaa95_5.office check_e1e2cd7aaa95_5.matter = .no :=
  missing_iff _ _
example : tests check_e1e2cd7aaa95_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
