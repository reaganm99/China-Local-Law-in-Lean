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

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第七条（节选）　县级以上人民政府发展改革、公安、生态环境、应急管理、市场监督管理等部门应当按照各自职责，共同做好道路运输管理的相关工作。
县级以上职责
-/
def check_0ee86020247a_7 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、公安、生态环境、应急管理、市场监督管理等部门", "按照各自职责，共同做好道路运输管理的相关工作", false⟩
theorem rule_0ee86020247a_7 (xs : List Entry) :
    review check_0ee86020247a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ee86020247a_7 x :=
  witness _ _
example : tests check_0ee86020247a_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十条（节选）　任何单位和个人不得向巡游出租汽车驾驶员收取候客停车费或者变相收取其他费用。
普遍禁止
-/
def check_0ee86020247a_30 : Rule := ⟨.publicActors, "任何单位和个人", "向巡游出租汽车驾驶员收取候客停车费或者变相收取其他费用", true⟩
theorem rule_0ee86020247a_30 (xs : List Entry) :
    review check_0ee86020247a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ee86020247a_30 x :=
  witness _ _
example : tests check_0ee86020247a_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十五条（节选）　县级以上人民政府交通运输主管部门应当通过巡查、技术监控等方式，加强对重点货物运输源头单位的监督检查。
县级以上职责
-/
def check_0ee86020247a_35 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "通过巡查、技术监控等方式，加强对重点货物运输源头单位的监督检查", false⟩
theorem rule_0ee86020247a_35 (xs : List Entry) :
    review check_0ee86020247a_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ee86020247a_35 x :=
  witness _ _
example : tests check_0ee86020247a_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十六条（节选）　县级以上人民政府交通运输、公安、应急管理、市场监督管理等部门应当建立健全跨部门综合监管机制，加强信息共享、联合执法、应急联动，维护道路运输市场秩序。
县级以上职责
-/
def check_0ee86020247a_56 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、公安、应急管理、市场监督管理等部门", "建立健全跨部门综合监管机制，加强信息共享、联合执法、应急联动，维护道路运输市场秩序", false⟩
theorem rule_0ee86020247a_56 (xs : List Entry) :
    review check_0ee86020247a_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ee86020247a_56 x :=
  witness _ _
example : tests check_0ee86020247a_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第五条（节选）　各级人民政府相关部门应当在各自职责范围内依法做好防雷减灾工作。
各级职责
-/
def check_67c3ed3cee5e_5 : Rule := ⟨.localLevels, "各级人民政府相关部门", "在各自职责范围内依法做好防雷减灾工作", false⟩
theorem rule_67c3ed3cee5e_5 (xs : List Entry) :
    review check_67c3ed3cee5e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c3ed3cee5e_5 x :=
  witness _ _
example : tests check_67c3ed3cee5e_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十四条（节选）　县级以上人民政府、气象主管机构及有关部门应当采取综合措施加大对农牧区群众在生产活动中的防雷知识和避雷措施的宣传教育，提高农牧民群众防雷减灾意识。
县级以上职责
-/
def check_67c3ed3cee5e_14 : Rule := ⟨.countyUp, "县级以上人民政府、气象主管机构及有关部门", "采取综合措施加大对农牧区群众在生产活动中的防雷知识和避雷措施的宣传教育，提高农牧民群众防雷减灾意识", false⟩
theorem rule_67c3ed3cee5e_14 (xs : List Entry) :
    review check_67c3ed3cee5e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67c3ed3cee5e_14 x :=
  witness _ _
example : tests check_67c3ed3cee5e_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第十二条（节选）　县级以上人民政府财政部门应当及时向本级人民代表大会财政经济委员会通报有关预算编制的情况。
县级以上职责
-/
def check_fff913ea8e78_12 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "及时向本级人民代表大会财政经济委员会通报有关预算编制的情况", false⟩
theorem rule_fff913ea8e78_12 (xs : List Entry) :
    review check_fff913ea8e78_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fff913ea8e78_12 x :=
  witness _ _
example : tests check_fff913ea8e78_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
