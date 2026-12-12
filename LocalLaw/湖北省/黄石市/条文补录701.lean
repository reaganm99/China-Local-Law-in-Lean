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

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内停车场建设管理工作。
乡镇和街道职责
-/
def check_526414e6e088_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内停车场建设管理工作", false⟩
theorem rule_526414e6e088_5 (xs : List Entry) :
    review check_526414e6e088_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_526414e6e088_5 x :=
  witness _ _
example : tests check_526414e6e088_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好辖区内犬只免疫、登记以及流浪犬的控制和处置等养犬管理工作。
乡镇和街道职责
-/
def check_10b47653f684_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好辖区内犬只免疫、登记以及流浪犬的控制和处置等养犬管理工作", false⟩
theorem rule_10b47653f684_4 (xs : List Entry) :
    review check_10b47653f684_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10b47653f684_4 x :=
  witness _ _
example : tests check_10b47653f684_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十一条（节选）　任何单位和个人不得虚报、迟报、瞒报、拒报、伪造、篡改普查资料。
普遍禁止
-/
def check_50efdab57984_11 : Rule := ⟨.publicActors, "任何单位和个人", "虚报、迟报、瞒报、拒报、伪造、篡改普查资料", true⟩
theorem rule_50efdab57984_11 (xs : List Entry) :
    review check_50efdab57984_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50efdab57984_11 x :=
  witness _ _
example : tests check_50efdab57984_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十八条（节选）　任何单位和个人都应当将生活垃圾分类投放到指定的收集容器或者场所。
普遍义务
-/
def check_87aa5a181f3a_28 : Rule := ⟨.publicActors, "任何单位和个人都", "将生活垃圾分类投放到指定的收集容器或者场所", false⟩
theorem rule_87aa5a181f3a_28 (xs : List Entry) :
    review check_87aa5a181f3a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87aa5a181f3a_28 x :=
  witness _ _
example : tests check_87aa5a181f3a_28 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十一条（节选）　任何单位和个人不得非法收集、运输餐厨垃圾。
普遍禁止
-/
def check_87aa5a181f3a_31 : Rule := ⟨.publicActors, "任何单位和个人", "非法收集、运输餐厨垃圾", true⟩
theorem rule_87aa5a181f3a_31 (xs : List Entry) :
    review check_87aa5a181f3a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87aa5a181f3a_31 x :=
  witness _ _
example : tests check_87aa5a181f3a_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当将文明行为促进工作纳入工作日程，落实和推进本行政区域内的文明行为促进工作。
乡镇和街道职责
-/
def check_c5c7a528b6c9_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将文明行为促进工作纳入工作日程，落实和推进本行政区域内的文明行为促进工作", false⟩
theorem rule_c5c7a528b6c9_6 (xs : List Entry) :
    review check_c5c7a528b6c9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5c7a528b6c9_6 x :=
  witness _ _
example : tests check_c5c7a528b6c9_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当倡导居民弘扬中华民族与邻为善、敬老助残等传统美德，引导居民依法配合既有住宅加装电梯工作，加大老年人、残疾人居住的住宅单元加装电梯协调力度。
乡镇和街道职责
-/
def check_5f2d3d3fe0f5_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "倡导居民弘扬中华民族与邻为善、敬老助残等传统美德，引导居民依法配合既有住宅加装电梯工作，加大老年人、残疾人居住的住宅单元加装电梯协调力度", false⟩
theorem rule_5f2d3d3fe0f5_25 (xs : List Entry) :
    review check_5f2d3d3fe0f5_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f2d3d3fe0f5_25 x :=
  witness _ _
example : tests check_5f2d3d3fe0f5_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内海绵城市建设管理相关工作。
乡镇和街道职责
-/
def check_1dc2b558c1ff_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内海绵城市建设管理相关工作", false⟩
theorem rule_1dc2b558c1ff_4 (xs : List Entry) :
    review check_1dc2b558c1ff_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dc2b558c1ff_4 x :=
  witness _ _
example : tests check_1dc2b558c1ff_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织落实本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作，协调村、社区参与电动自行车管理工作。
乡镇和街道职责
-/
def check_0f57e5f208ac_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作，协调村、社区参与电动自行车管理工作", false⟩
theorem rule_0f57e5f208ac_4 (xs : List Entry) :
    review check_0f57e5f208ac_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f57e5f208ac_4 x :=
  witness _ _
example : tests check_0f57e5f208ac_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十六条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区地理界标、护栏围网、警示标志、视频监控和宣传牌。
普遍禁止
-/
def check_915e26d67ffc_16 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区地理界标、护栏围网、警示标志、视频监控和宣传牌", true⟩
theorem rule_915e26d67ffc_16 (xs : List Entry) :
    review check_915e26d67ffc_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_915e26d67ffc_16 x :=
  witness _ _
example : tests check_915e26d67ffc_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
