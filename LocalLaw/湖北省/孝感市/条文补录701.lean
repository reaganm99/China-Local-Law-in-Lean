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

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当倡导居民弘扬中华民族与邻为善、敬老助残等传统美德，引导居民依法配合既有住宅加装电梯工作，加大老年人、残疾人居住的住宅单元加装电梯协调力度。
乡镇和街道职责
-/
def check_20238084f8b0_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "倡导居民弘扬中华民族与邻为善、敬老助残等传统美德，引导居民依法配合既有住宅加装电梯工作，加大老年人、残疾人居住的住宅单元加装电梯协调力度", false⟩
theorem rule_20238084f8b0_23 (xs : List Entry) :
    review check_20238084f8b0_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20238084f8b0_23 x :=
  witness _ _
example : tests check_20238084f8b0_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十二条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_f565945dc484_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_f565945dc484_22 (xs : List Entry) :
    review check_f565945dc484_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f565945dc484_22 x :=
  witness _ _
example : tests check_f565945dc484_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_7637e0731276_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任", false⟩
theorem rule_7637e0731276_3 (xs : List Entry) :
    review check_7637e0731276_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7637e0731276_3 x :=
  witness _ _
example : tests check_7637e0731276_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内饮用水水源保护工作，配合有关部门做好饮用水水源保护的有关监督管理工作。
乡镇和街道职责
-/
def check_0e4efea901d2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内饮用水水源保护工作，配合有关部门做好饮用水水源保护的有关监督管理工作", false⟩
theorem rule_0e4efea901d2_4 (xs : List Entry) :
    review check_0e4efea901d2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e4efea901d2_4 x :=
  witness _ _
example : tests check_0e4efea901d2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十四条（节选）　任何单位和个人不得损坏、擅自改变饮用水水源保护区和准保护区的地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_0e4efea901d2_14 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、擅自改变饮用水水源保护区和准保护区的地理界标、警示标志和隔离防护设施", true⟩
theorem rule_0e4efea901d2_14 (xs : List Entry) :
    review check_0e4efea901d2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e4efea901d2_14 x :=
  witness _ _
example : tests check_0e4efea901d2_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
