import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十二条（节选）　乡、镇人民政府、街道办事处应当协助城乡规划主管部门对本辖区范围内的建设活动是否符合城乡规划进行监督检查。
乡镇和街道职责
-/
def check_4c38efe96492_42 : Rule := ⟨.townAndStreet, "乡、镇人民政府、街道办事处", "协助城乡规划主管部门对本辖区范围内的建设活动是否符合城乡规划进行监督检查", false⟩
theorem rule_4c38efe96492_42 (xs : List Entry) :
    review check_4c38efe96492_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c38efe96492_42 x :=
  witness _ _
example : tests check_4c38efe96492_42 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当建立健全消防安全制度，确定消防安全管理人，建立消防安全档案，将消防工作纳入综合治理管理体系，指导、支持和帮助村（居）民委员会做好消防相关工作。
乡镇和街道职责
-/
def check_1750f1c76530_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全消防安全制度，确定消防安全管理人，建立消防安全档案，将消防工作纳入综合治理管理体系，指导、支持和帮助村（居）民委员会做好消防相关工作", false⟩
theorem rule_1750f1c76530_4 (xs : List Entry) :
    review check_1750f1c76530_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1750f1c76530_4 x :=
  witness _ _
example : tests check_1750f1c76530_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十二条（节选）　任何单位和个人不得占用、堵塞、封闭消防车通道，妨碍消防车通行。
普遍禁止
-/
def check_1750f1c76530_22 : Rule := ⟨.publicActors, "任何单位和个人", "占用、堵塞、封闭消防车通道，妨碍消防车通行", true⟩
theorem rule_1750f1c76530_22 (xs : List Entry) :
    review check_1750f1c76530_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1750f1c76530_22 x :=
  witness _ _
example : tests check_1750f1c76530_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十四条（节选）　任何单位、个人不得在安全出口、楼梯间、疏散通道堆放物品，妨碍人员安全疏散。
普遍禁止
-/
def check_1750f1c76530_24 : Rule := ⟨.publicActors, "任何单位、个人", "在安全出口、楼梯间、疏散通道堆放物品，妨碍人员安全疏散", true⟩
theorem rule_1750f1c76530_24 (xs : List Entry) :
    review check_1750f1c76530_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1750f1c76530_24 x :=
  witness _ _
example : tests check_1750f1c76530_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
