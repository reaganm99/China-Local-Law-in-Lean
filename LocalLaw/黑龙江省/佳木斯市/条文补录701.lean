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

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十条（节选）　任何单位和个人不得设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位。
普遍禁止
-/
def check_a084b2183d8e_20 : Rule := ⟨.publicActors, "任何单位和个人", "设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位", true⟩
theorem rule_a084b2183d8e_20 (xs : List Entry) :
    review check_a084b2183d8e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a084b2183d8e_20 x :=
  witness _ _
example : tests check_a084b2183d8e_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本区域内的机动车停车管理服务有关工作。
乡镇和街道职责
-/
def check_8f469c6285a3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本区域内的机动车停车管理服务有关工作", false⟩
theorem rule_8f469c6285a3_5 (xs : List Entry) :
    review check_8f469c6285a3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f469c6285a3_5 x :=
  witness _ _
example : tests check_8f469c6285a3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第五条（节选）　村（居）民委员会应当发挥基层群众性自治组织作用，依法协助开展文明行为促进工作。
村居委员会职责
-/
def check_13543cb89a2a_5 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织作用，依法协助开展文明行为促进工作", false⟩
theorem rule_13543cb89a2a_5 (xs : List Entry) :
    review check_13543cb89a2a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13543cb89a2a_5 x :=
  witness _ _
example : tests check_13543cb89a2a_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四条（节选）　居（村）民委员会应当协助街道办事处、乡（镇）人民政府做好与物业管理有关的工作。
村居委员会职责
-/
def check_1e496df3e292_4 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡（镇）人民政府做好与物业管理有关的工作", false⟩
theorem rule_1e496df3e292_4 (xs : List Entry) :
    review check_1e496df3e292_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e496df3e292_4 x :=
  witness _ _
example : tests check_1e496df3e292_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好本辖区红色文化资源的保护利用工作。
乡镇和街道职责
-/
def check_1215724c5a0a_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好本辖区红色文化资源的保护利用工作", false⟩
theorem rule_1215724c5a0a_6 (xs : List Entry) :
    review check_1215724c5a0a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1215724c5a0a_6 x :=
  witness _ _
example : tests check_1215724c5a0a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁保护标志。
普遍禁止
-/
def check_1215724c5a0a_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、损毁保护标志", true⟩
theorem rule_1215724c5a0a_14 (xs : List Entry) :
    review check_1215724c5a0a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1215724c5a0a_14 x :=
  witness _ _
example : tests check_1215724c5a0a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
