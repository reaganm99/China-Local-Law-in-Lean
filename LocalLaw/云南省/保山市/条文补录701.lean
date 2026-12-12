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

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当引导村（居）民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等开展互助养老服务。
乡镇和街道职责
-/
def check_a71f237d9f2d_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "引导村（居）民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等开展互助养老服务", false⟩
theorem rule_a71f237d9f2d_15 (xs : List Entry) :
    review check_a71f237d9f2d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a71f237d9f2d_15 x :=
  witness _ _
example : tests check_a71f237d9f2d_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十条（节选）　任何单位和个人不得擅自调整、改变或者拒不执行经批准的昌宁田园城市保护规划。
普遍禁止
-/
def check_d7ca7bd1ef78_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自调整、改变或者拒不执行经批准的昌宁田园城市保护规划", true⟩
theorem rule_d7ca7bd1ef78_10 (xs : List Entry) :
    review check_d7ca7bd1ef78_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7ca7bd1ef78_10 x :=
  witness _ _
example : tests check_d7ca7bd1ef78_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本行政区域内的集中式饮用水水源地保护工作。
乡镇和街道职责
-/
def check_98ccfe2faed2_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好本行政区域内的集中式饮用水水源地保护工作", false⟩
theorem rule_98ccfe2faed2_4 (xs : List Entry) :
    review check_98ccfe2faed2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ccfe2faed2_4 x :=
  witness _ _
example : tests check_98ccfe2faed2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十六条（节选）　任何单位和个人不得涂改、损毁或者擅自移动集中式饮用水水源保护区的地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_98ccfe2faed2_16 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、损毁或者擅自移动集中式饮用水水源保护区的地理界标、警示标志和隔离防护设施", true⟩
theorem rule_98ccfe2faed2_16 (xs : List Entry) :
    review check_98ccfe2faed2_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ccfe2faed2_16 x :=
  witness _ _
example : tests check_98ccfe2faed2_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
