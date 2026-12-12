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

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第二十四条（节选）　任何单位和个人不得瞒报、谎报、阻碍他人报告水污染情况。
普遍禁止
-/
def check_eebe28fada6e_24 : Rule := ⟨.publicActors, "任何单位和个人", "瞒报、谎报、阻碍他人报告水污染情况", true⟩
theorem rule_eebe28fada6e_24 (xs : List Entry) :
    review check_eebe28fada6e_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eebe28fada6e_24 x :=
  witness _ _
example : tests check_eebe28fada6e_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合上级人民政府及有关部门做好本辖区历史文化名城保护、利用和管理工作。
乡镇和街道职责
-/
def check_2028b2c6187d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合上级人民政府及有关部门做好本辖区历史文化名城保护、利用和管理工作", false⟩
theorem rule_2028b2c6187d_4 (xs : List Entry) :
    review check_2028b2c6187d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2028b2c6187d_4 x :=
  witness _ _
example : tests check_2028b2c6187d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四十八条（节选）　任何单位和个人不得擅自设置、移动或者遮挡、涂改、损毁保护标志。
普遍禁止
-/
def check_2028b2c6187d_48 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动或者遮挡、涂改、损毁保护标志", true⟩
theorem rule_2028b2c6187d_48 (xs : List Entry) :
    review check_2028b2c6187d_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2028b2c6187d_48 x :=
  witness _ _
example : tests check_2028b2c6187d_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十二条（节选）　任何单位和个人不得缩小居住区公共配套设施的建设规模、降低建设标准、改变使用性质。
普遍禁止
-/
def check_a10de80f26eb_62 : Rule := ⟨.publicActors, "任何单位和个人", "缩小居住区公共配套设施的建设规模、降低建设标准、改变使用性质", true⟩
theorem rule_a10de80f26eb_62 (xs : List Entry) :
    review check_a10de80f26eb_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a10de80f26eb_62 x :=
  witness _ _
example : tests check_a10de80f26eb_62 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十一条（节选）　任何单位或者个人不得违反规划建设瓶组站、气化站等非管道燃气供气设施。
普遍禁止
-/
def check_5f04f24adbbb_11 : Rule := ⟨.publicActors, "任何单位或者个人", "违反规划建设瓶组站、气化站等非管道燃气供气设施", true⟩
theorem rule_5f04f24adbbb_11 (xs : List Entry) :
    review check_5f04f24adbbb_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f04f24adbbb_11 x :=
  witness _ _
example : tests check_5f04f24adbbb_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当创新组织化管理和联络动员工作机制，引导快递员、外卖送餐员、网约车司机等新就业形态劳动者积极参与城乡社区服务。
乡镇和街道职责
-/
def check_39094a5725f9_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "创新组织化管理和联络动员工作机制，引导快递员、外卖送餐员、网约车司机等新就业形态劳动者积极参与城乡社区服务", false⟩
theorem rule_39094a5725f9_32 (xs : List Entry) :
    review check_39094a5725f9_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39094a5725f9_32 x :=
  witness _ _
example : tests check_39094a5725f9_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当组织开展气象灾害防御应急知识的宣传普及活动和必要的应急演练工作。
乡镇和街道职责
-/
def check_d349e684a890_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展气象灾害防御应急知识的宣传普及活动和必要的应急演练工作", false⟩
theorem rule_d349e684a890_7 (xs : List Entry) :
    review check_d349e684a890_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d349e684a890_7 x :=
  witness _ _
example : tests check_d349e684a890_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当确定人员协助有关部门做好灾情调查和报告等工作。
乡镇和街道职责
-/
def check_d349e684a890_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定人员协助有关部门做好灾情调查和报告等工作", false⟩
theorem rule_d349e684a890_37 (xs : List Entry) :
    review check_d349e684a890_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d349e684a890_37 x :=
  witness _ _
example : tests check_d349e684a890_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十六条（节选）　任何单位和个人不得随意占用、损坏水土保持设施。
普遍禁止
-/
def check_fe93f5db987d_26 : Rule := ⟨.publicActors, "任何单位和个人", "随意占用、损坏水土保持设施", true⟩
theorem rule_fe93f5db987d_26 (xs : List Entry) :
    review check_fe93f5db987d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe93f5db987d_26 x :=
  witness _ _
example : tests check_fe93f5db987d_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和水行政主管部门的要求，协助做好水资源开发、利用、节约和保护工作。
乡镇和街道职责
-/
def check_0e48293ea89e_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和水行政主管部门的要求，协助做好水资源开发、利用、节约和保护工作", false⟩
theorem rule_0e48293ea89e_7 (xs : List Entry) :
    review check_0e48293ea89e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e48293ea89e_7 x :=
  witness _ _
example : tests check_0e48293ea89e_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当加强消防安全网格化管理，落实消防安全措施，指导和帮助居民委员会、村民委员会开展群众性的消防安全工作。
乡镇和街道职责
-/
def check_f8dcfaf8042b_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强消防安全网格化管理，落实消防安全措施，指导和帮助居民委员会、村民委员会开展群众性的消防安全工作", false⟩
theorem rule_f8dcfaf8042b_6 (xs : List Entry) :
    review check_f8dcfaf8042b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8dcfaf8042b_6 x :=
  witness _ _
example : tests check_f8dcfaf8042b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十一条（节选）　任何单位和个人不得擅自动用公共消火栓。
普遍禁止
-/
def check_f8dcfaf8042b_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自动用公共消火栓", true⟩
theorem rule_f8dcfaf8042b_11 (xs : List Entry) :
    review check_f8dcfaf8042b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8dcfaf8042b_11 x :=
  witness _ _
example : tests check_f8dcfaf8042b_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十七条（节选）　任何单位和个人不得擅自拆除、损坏建筑消防设施。
普遍禁止
-/
def check_f8dcfaf8042b_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、损坏建筑消防设施", true⟩
theorem rule_f8dcfaf8042b_27 (xs : List Entry) :
    review check_f8dcfaf8042b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8dcfaf8042b_27 x :=
  witness _ _
example : tests check_f8dcfaf8042b_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第十三条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_417873be954a_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_417873be954a_13 (xs : List Entry) :
    review check_417873be954a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_417873be954a_13 x :=
  witness _ _
example : tests check_417873be954a_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府做好与物业服务有关的工作。
村居委员会职责
-/
def check_588eaf6617b7_6 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府做好与物业服务有关的工作", false⟩
theorem rule_588eaf6617b7_6 (xs : List Entry) :
    review check_588eaf6617b7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_588eaf6617b7_6 x :=
  witness _ _
example : tests check_588eaf6617b7_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十八条（节选）　任何单位和个人均不得擅自向增养殖海域排放和倾倒垃圾、污物及其他有害物质。
普遍禁止
-/
def check_dd30426d3c99_18 : Rule := ⟨.publicActors, "任何单位和个人均", "擅自向增养殖海域排放和倾倒垃圾、污物及其他有害物质", true⟩
theorem rule_dd30426d3c99_18 (xs : List Entry) :
    review check_dd30426d3c99_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd30426d3c99_18 x :=
  witness _ _
example : tests check_dd30426d3c99_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十七条（节选）　任何单位和个人不得隐瞒、篡改、伪造监测数据。
普遍禁止
-/
def check_320925f3caed_17 : Rule := ⟨.publicActors, "任何单位和个人", "隐瞒、篡改、伪造监测数据", true⟩
theorem rule_320925f3caed_17 (xs : List Entry) :
    review check_320925f3caed_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_320925f3caed_17 x :=
  witness _ _
example : tests check_320925f3caed_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第八条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处做好宣传、动员，指导、督促村民、居民开展生活垃圾源头减量和分类投放工作。
村居委员会职责
-/
def check_4f9a76a581cd_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处做好宣传、动员，指导、督促村民、居民开展生活垃圾源头减量和分类投放工作", false⟩
theorem rule_4f9a76a581cd_8 (xs : List Entry) :
    review check_4f9a76a581cd_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f9a76a581cd_8 x :=
  witness _ _
example : tests check_4f9a76a581cd_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四条（节选）　任何组织和个人不得非法收集、存储、使用、加工、传输、提供、公开、买卖社会信用信息。
普遍禁止
-/
def check_d15e3820234d_4 : Rule := ⟨.publicActors, "任何组织和个人", "非法收集、存储、使用、加工、传输、提供、公开、买卖社会信用信息", true⟩
theorem rule_d15e3820234d_4 (xs : List Entry) :
    review check_d15e3820234d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d15e3820234d_4 x :=
  witness _ _
example : tests check_d15e3820234d_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当指定人员，在地震工作主管部门的指导下做好防震减灾相关工作。
乡镇和街道职责
-/
def check_ed5be2a05b62_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员，在地震工作主管部门的指导下做好防震减灾相关工作", false⟩
theorem rule_ed5be2a05b62_4 (xs : List Entry) :
    review check_ed5be2a05b62_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5be2a05b62_4 x :=
  witness _ _
example : tests check_ed5be2a05b62_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
