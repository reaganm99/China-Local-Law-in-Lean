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

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十七条（节选）　任何单位和个人不得擅自占用人行道、桥梁、人行天桥、地下通道、公共广场等公共场所从事摆摊设点、加工制作等经营性活动。
普遍禁止
-/
def check_28ac0bec9152_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用人行道、桥梁、人行天桥、地下通道、公共广场等公共场所从事摆摊设点、加工制作等经营性活动", true⟩
theorem rule_28ac0bec9152_37 (xs : List Entry) :
    review check_28ac0bec9152_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28ac0bec9152_37 x :=
  witness _ _
example : tests check_28ac0bec9152_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十五条（节选）　任何单位、个人不得擅自迁移、拆除不可移动物质工业遗产。
普遍禁止
-/
def check_3914d4ff0e53_25 : Rule := ⟨.publicActors, "任何单位、个人", "擅自迁移、拆除不可移动物质工业遗产", true⟩
theorem rule_3914d4ff0e53_25 (xs : List Entry) :
    review check_3914d4ff0e53_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3914d4ff0e53_25 x :=
  witness _ _
example : tests check_3914d4ff0e53_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_f4e8343e0238_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，负责本辖区内的文明行为促进工作", false⟩
theorem rule_f4e8343e0238_4 (xs : List Entry) :
    review check_f4e8343e0238_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4e8343e0238_4 x :=
  witness _ _
example : tests check_f4e8343e0238_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第五条（节选）　村（居）民委员会应当发挥基层群众性自治组织作用，将文明行为规范纳入村规民约、居民公约，健全村（居）民议事会、红白理事会、道德评议会等机制，推进移风易俗，抵制不文明行为。
村居委员会职责
-/
def check_f4e8343e0238_5 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织作用，将文明行为规范纳入村规民约、居民公约，健全村（居）民议事会、红白理事会、道德评议会等机制，推进移风易俗，抵制不文明行为", false⟩
theorem rule_f4e8343e0238_5 (xs : List Entry) :
    review check_f4e8343e0238_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4e8343e0238_5 x :=
  witness _ _
example : tests check_f4e8343e0238_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及其相关部门依法履行职责。
乡镇和街道职责
-/
def check_41bd9f400a26_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及其相关部门依法履行职责", false⟩
theorem rule_41bd9f400a26_4 (xs : List Entry) :
    review check_41bd9f400a26_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41bd9f400a26_4 x :=
  witness _ _
example : tests check_41bd9f400a26_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助县级以上人民政府有关部门做好电力设施保护工作。
乡镇和街道职责
-/
def check_c4140f9d5dbf_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助县级以上人民政府有关部门做好电力设施保护工作", false⟩
theorem rule_c4140f9d5dbf_3 (xs : List Entry) :
    review check_c4140f9d5dbf_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4140f9d5dbf_3 x :=
  witness _ _
example : tests check_c4140f9d5dbf_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区萍水河—渌水流域协同保护相关工作。
乡镇和街道职责
-/
def check_2f6d0f1aee5e_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区萍水河—渌水流域协同保护相关工作", false⟩
theorem rule_2f6d0f1aee5e_3 (xs : List Entry) :
    review check_2f6d0f1aee5e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f6d0f1aee5e_3 x :=
  witness _ _
example : tests check_2f6d0f1aee5e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
