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

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十二条（节选）　居（村）民委员会应当配合好街道办事处、乡镇人民政府及相关职能部门作好保护工作。
村居委员会职责
-/
def check_4b5aa0d8d87f_22 : Rule := ⟨.committees, "居（村）民委员会", "配合好街道办事处、乡镇人民政府及相关职能部门作好保护工作", false⟩
theorem rule_4b5aa0d8d87f_22 (xs : List Entry) :
    review check_4b5aa0d8d87f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b5aa0d8d87f_22 x :=
  witness _ _
example : tests check_4b5aa0d8d87f_22 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十一条（节选）　任何单位和个人不得占用、堵塞、封闭消防通道、疏散通道和损毁消防设施。
普遍禁止
-/
def check_4b5aa0d8d87f_31 : Rule := ⟨.publicActors, "任何单位和个人", "占用、堵塞、封闭消防通道、疏散通道和损毁消防设施", true⟩
theorem rule_4b5aa0d8d87f_31 (xs : List Entry) :
    review check_4b5aa0d8d87f_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b5aa0d8d87f_31 x :=
  witness _ _
example : tests check_4b5aa0d8d87f_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十八条（节选）　任何单位和个人不得买卖、加工、随意弃置病死犬只。
普遍禁止
-/
def check_72061826798d_18 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死犬只", true⟩
theorem rule_72061826798d_18 (xs : List Entry) :
    review check_72061826798d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72061826798d_18 x :=
  witness _ _
example : tests check_72061826798d_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第二十七条（节选）　乡、镇人民政府、街道办事处应当根据需要组织人员撤离、转移、安置等。
乡镇和街道职责
-/
def check_f75dcba1fc6f_27 : Rule := ⟨.townAndStreet, "乡、镇人民政府、街道办事处", "根据需要组织人员撤离、转移、安置等", false⟩
theorem rule_f75dcba1fc6f_27 (xs : List Entry) :
    review check_f75dcba1fc6f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f75dcba1fc6f_27 x :=
  witness _ _
example : tests check_f75dcba1fc6f_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照县（市、区）精神文明建设工作机构的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_d2315485ce1c_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（市、区）精神文明建设工作机构的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_d2315485ce1c_5 (xs : List Entry) :
    review check_d2315485ce1c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2315485ce1c_5 x :=
  witness _ _
example : tests check_d2315485ce1c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内做好本辖区翠江保护有关具体工作。
乡镇和街道职责
-/
def check_9e0419f1ab68_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内做好本辖区翠江保护有关具体工作", false⟩
theorem rule_9e0419f1ab68_3 (xs : List Entry) :
    review check_9e0419f1ab68_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e0419f1ab68_3 x :=
  witness _ _
example : tests check_9e0419f1ab68_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
