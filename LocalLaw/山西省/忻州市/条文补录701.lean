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

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处应当设置建筑装修垃圾、有毒有害垃圾集中回收点，实行集中管理和无害化处理。
乡镇和街道职责
-/
def check_e42f7b6b9aee_20 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "设置建筑装修垃圾、有毒有害垃圾集中回收点，实行集中管理和无害化处理", false⟩
theorem rule_e42f7b6b9aee_20 (xs : List Entry) :
    review check_e42f7b6b9aee_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e42f7b6b9aee_20 x :=
  witness _ _
example : tests check_e42f7b6b9aee_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处应当建立村庄清扫保洁制度，加强村庄环境监督管理。
乡镇和街道职责
-/
def check_e42f7b6b9aee_21 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立村庄清扫保洁制度，加强村庄环境监督管理", false⟩
theorem rule_e42f7b6b9aee_21 (xs : List Entry) :
    review check_e42f7b6b9aee_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e42f7b6b9aee_21 x :=
  witness _ _
example : tests check_e42f7b6b9aee_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当督促辖区单位落实电动车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_b9a31a5a3abc_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促辖区单位落实电动车的交通安全和消防安全责任", false⟩
theorem rule_b9a31a5a3abc_4 (xs : List Entry) :
    review check_b9a31a5a3abc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9a31a5a3abc_4 x :=
  witness _ _
example : tests check_b9a31a5a3abc_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好节约用水的相关工作。
乡镇和街道职责
-/
def check_7661bf7ace8c_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好节约用水的相关工作", false⟩
theorem rule_7661bf7ace8c_5 (xs : List Entry) :
    review check_7661bf7ace8c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7661bf7ace8c_5 x :=
  witness _ _
example : tests check_7661bf7ace8c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十三条（节选）　任何单位和个人不得擅自移动、拆除、损毁长城保护标志和警示标志。
普遍禁止
-/
def check_b2f38f12b7e2_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁长城保护标志和警示标志", true⟩
theorem rule_b2f38f12b7e2_13 (xs : List Entry) :
    review check_b2f38f12b7e2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2f38f12b7e2_13 x :=
  witness _ _
example : tests check_b2f38f12b7e2_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十八条（节选）　任何单位和个人不得买卖或者据为己有。
普遍禁止
-/
def check_b2f38f12b7e2_18 : Rule := ⟨.publicActors, "任何单位和个人", "买卖或者据为己有", true⟩
theorem rule_b2f38f12b7e2_18 (xs : List Entry) :
    review check_b2f38f12b7e2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2f38f12b7e2_18 x :=
  witness _ _
example : tests check_b2f38f12b7e2_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
