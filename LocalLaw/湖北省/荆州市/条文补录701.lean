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

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十一条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_be6abbd573cf_21 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_be6abbd573cf_21 (xs : List Entry) :
    review check_be6abbd573cf_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be6abbd573cf_21 x :=
  witness _ _
example : tests check_be6abbd573cf_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十三条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_be6abbd573cf_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_be6abbd573cf_23 (xs : List Entry) :
    review check_be6abbd573cf_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be6abbd573cf_23 x :=
  witness _ _
example : tests check_be6abbd573cf_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当组织开展辖区内犬只疫病防控工作，协助有关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_7050ce6b1e91_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织开展辖区内犬只疫病防控工作，协助有关部门做好养犬管理工作", false⟩
theorem rule_7050ce6b1e91_5 (xs : List Entry) :
    review check_7050ce6b1e91_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7050ce6b1e91_5 x :=
  witness _ _
example : tests check_7050ce6b1e91_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内开展沮漳河流域保护相关工作，进行日常巡查，发现问题及时报告并协调督促处理。
乡镇和街道职责
-/
def check_eec162da5149_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内开展沮漳河流域保护相关工作，进行日常巡查，发现问题及时报告并协调督促处理", false⟩
theorem rule_eec162da5149_4 (xs : List Entry) :
    review check_eec162da5149_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eec162da5149_4 x :=
  witness _ _
example : tests check_eec162da5149_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十九条（节选）　任何单位和个人不得伪造、变造、冒用或者使用伪造、变造的电动自行车号牌、行驶证。
普遍禁止
-/
def check_158a42322335_19 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、冒用或者使用伪造、变造的电动自行车号牌、行驶证", true⟩
theorem rule_158a42322335_19 (xs : List Entry) :
    review check_158a42322335_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_158a42322335_19 x :=
  witness _ _
example : tests check_158a42322335_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当组织开展辖区内餐饮服务业油烟污染防治工作。
乡镇和街道职责
-/
def check_de020c3de45f_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织开展辖区内餐饮服务业油烟污染防治工作", false⟩
theorem rule_de020c3de45f_3 (xs : List Entry) :
    review check_de020c3de45f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de020c3de45f_3 x :=
  witness _ _
example : tests check_de020c3de45f_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
