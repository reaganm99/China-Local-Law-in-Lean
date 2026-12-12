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

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当指导村民委员会、居民委员会将城乡容貌和环境卫生治理纳入村规民约或者管理公约，组织开展城乡容貌和环境卫生治理活动。
乡镇和街道职责
-/
def check_0ed34c737008_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会、居民委员会将城乡容貌和环境卫生治理纳入村规民约或者管理公约，组织开展城乡容貌和环境卫生治理活动", false⟩
theorem rule_0ed34c737008_6 (xs : List Entry) :
    review check_0ed34c737008_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed34c737008_6 x :=
  witness _ _
example : tests check_0ed34c737008_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十四条（节选）　任何单位和个人不得损坏或者擅自拆除环境卫生设施。
普遍禁止
-/
def check_0ed34c737008_14 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自拆除环境卫生设施", true⟩
theorem rule_0ed34c737008_14 (xs : List Entry) :
    review check_0ed34c737008_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed34c737008_14 x :=
  witness _ _
example : tests check_0ed34c737008_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十五条（节选）　任何单位和个人不得擅自封闭、占用、毁损或者拆除公共厕所。
普遍禁止
-/
def check_0ed34c737008_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自封闭、占用、毁损或者拆除公共厕所", true⟩
theorem rule_0ed34c737008_15 (xs : List Entry) :
    review check_0ed34c737008_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed34c737008_15 x :=
  witness _ _
example : tests check_0ed34c737008_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当指导村民委员会、居民委员会开展生活垃圾分类宣传，支持村民委员会、居民委员会通过奖励、积分兑换等方式，开展生活垃圾减量和分类。
乡镇和街道职责
-/
def check_0ed34c737008_39 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会、居民委员会开展生活垃圾分类宣传，支持村民委员会、居民委员会通过奖励、积分兑换等方式，开展生活垃圾减量和分类", false⟩
theorem rule_0ed34c737008_39 (xs : List Entry) :
    review check_0ed34c737008_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed34c737008_39 x :=
  witness _ _
example : tests check_0ed34c737008_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十一条（节选）　任何单位和个人不得擅自处置厨余垃圾或者将厨余垃圾排入（放）下水管道、排水管道、道路、公共厕所及沟、渠、河、湖等场所。
普遍禁止
-/
def check_0ed34c737008_41 : Rule := ⟨.publicActors, "任何单位和个人", "擅自处置厨余垃圾或者将厨余垃圾排入（放）下水管道、排水管道、道路、公共厕所及沟、渠、河、湖等场所", true⟩
theorem rule_0ed34c737008_41 (xs : List Entry) :
    review check_0ed34c737008_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed34c737008_41 x :=
  witness _ _
example : tests check_0ed34c737008_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处应当支持基层群众性自治组织发挥作用，教育引导村（居）民遵守文明行为规范，培育文明乡风、良好家风、淳朴民风。
乡镇和街道职责
-/
def check_04fb399c6b68_35 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "支持基层群众性自治组织发挥作用，教育引导村（居）民遵守文明行为规范，培育文明乡风、良好家风、淳朴民风", false⟩
theorem rule_04fb399c6b68_35 (xs : List Entry) :
    review check_04fb399c6b68_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04fb399c6b68_35 x :=
  witness _ _
example : tests check_04fb399c6b68_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确承担极端天气应对职责的机构和人员，将应对工作纳入网格化管理，及时传递信息，落实应对措施，开展灾情调查等工作。
乡镇和街道职责
-/
def check_bc29fc91a236_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确承担极端天气应对职责的机构和人员，将应对工作纳入网格化管理，及时传递信息，落实应对措施，开展灾情调查等工作", false⟩
theorem rule_bc29fc91a236_4 (xs : List Entry) :
    review check_bc29fc91a236_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc29fc91a236_4 x :=
  witness _ _
example : tests check_bc29fc91a236_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
