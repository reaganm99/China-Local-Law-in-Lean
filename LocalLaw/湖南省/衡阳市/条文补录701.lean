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

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当配合有关行政主管部门做好辖区内养犬管理工作，收集养犬信息，开展依法养犬、文明养犬宣传教育活动，引导、督促养犬人遵守养犬行为规范。
乡镇和街道职责
-/
def check_92fda7f46466_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关行政主管部门做好辖区内养犬管理工作，收集养犬信息，开展依法养犬、文明养犬宣传教育活动，引导、督促养犬人遵守养犬行为规范", false⟩
theorem rule_92fda7f46466_3 (xs : List Entry) :
    review check_92fda7f46466_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92fda7f46466_3 x :=
  witness _ _
example : tests check_92fda7f46466_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_691de0cbc7a1_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_691de0cbc7a1_15 (xs : List Entry) :
    review check_691de0cbc7a1_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_691de0cbc7a1_15 x :=
  witness _ _
example : tests check_691de0cbc7a1_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当合理设置信息发布栏，方便公众发布信息。
乡镇和街道职责
-/
def check_756c57fa6d76_17 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "合理设置信息发布栏，方便公众发布信息", false⟩
theorem rule_756c57fa6d76_17 (xs : List Entry) :
    review check_756c57fa6d76_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_756c57fa6d76_17 x :=
  witness _ _
example : tests check_756c57fa6d76_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当整合资源，推行矛盾纠纷化解的一站式服务，分类受理和及时化解社会矛盾纠纷，报告重大复杂疑难的社会矛盾纠纷。
乡镇和街道职责
-/
def check_59f11169e48f_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "整合资源，推行矛盾纠纷化解的一站式服务，分类受理和及时化解社会矛盾纠纷，报告重大复杂疑难的社会矛盾纠纷", false⟩
theorem rule_59f11169e48f_4 (xs : List Entry) :
    review check_59f11169e48f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59f11169e48f_4 x :=
  witness _ _
example : tests check_59f11169e48f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第七条（节选）　村民委员会、居民委员会应当将办理民生实事，平安村、社区建设事项纳入村务公开、居务公开范围。
村居委员会职责
-/
def check_59f11169e48f_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "将办理民生实事，平安村、社区建设事项纳入村务公开、居务公开范围", false⟩
theorem rule_59f11169e48f_7 (xs : List Entry) :
    review check_59f11169e48f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59f11169e48f_7 x :=
  witness _ _
example : tests check_59f11169e48f_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文节选
第一条（节选）　乡镇人民政府、街道办事处应当引导和推动本辖区内慈善事业发展。
乡镇和街道职责
-/
def check_972c0a77ac30_1 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "引导和推动本辖区内慈善事业发展", false⟩
theorem rule_972c0a77ac30_1 (xs : List Entry) :
    review check_972c0a77ac30_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_972c0a77ac30_1 x :=
  witness _ _
example : tests check_972c0a77ac30_1 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当按照工作职责和上级人民政府的工作安排，组织开展扬尘污染防治工作。
乡镇和街道职责
-/
def check_0fa6217eeb6c_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照工作职责和上级人民政府的工作安排，组织开展扬尘污染防治工作", false⟩
theorem rule_0fa6217eeb6c_3 (xs : List Entry) :
    review check_0fa6217eeb6c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fa6217eeb6c_3 x :=
  witness _ _
example : tests check_0fa6217eeb6c_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传引导，制定文明行为村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_5c08062ae83b_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传引导，制定文明行为村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_5c08062ae83b_5 (xs : List Entry) :
    review check_5c08062ae83b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c08062ae83b_5 x :=
  witness _ _
example : tests check_5c08062ae83b_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第十二条（节选）　各级人民政府和市、县（市、区）森林防火主管部门及其他有关部门应当组织开展经常性的森林防火宣传工作，普及森林防火知识，提高全民森林防火意识。
各级职责
-/
def check_87b13c36a89b_12 : Rule := ⟨.localLevels, "各级人民政府和市、县（市、区）森林防火主管部门及其他有关部门", "组织开展经常性的森林防火宣传工作，普及森林防火知识，提高全民森林防火意识", false⟩
theorem rule_87b13c36a89b_12 (xs : List Entry) :
    review check_87b13c36a89b_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87b13c36a89b_12 x :=
  witness _ _
example : tests check_87b13c36a89b_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
