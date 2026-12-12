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

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三十六条（节选）　任何单位和个人不得擅自销售、使用、处置未经无害化处理的粪便。
普遍禁止
-/
def check_9c84fe52b9f0_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自销售、使用、处置未经无害化处理的粪便", true⟩
theorem rule_9c84fe52b9f0_36 (xs : List Entry) :
    review check_9c84fe52b9f0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c84fe52b9f0_36 x :=
  witness _ _
example : tests check_9c84fe52b9f0_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十七条（节选）　任何单位和个人不得擅自向社会发布重污染天气预报预警信息。
普遍禁止
-/
def check_69e1f0ff1adc_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布重污染天气预报预警信息", true⟩
theorem rule_69e1f0ff1adc_37 (xs : List Entry) :
    review check_69e1f0ff1adc_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69e1f0ff1adc_37 x :=
  witness _ _
example : tests check_69e1f0ff1adc_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第四条（节选）　村（居）民委员会应当协助做好居家社区养老服务工作。
村居委员会职责
-/
def check_0f3e22b9d0dd_4 : Rule := ⟨.committees, "村（居）民委员会", "协助做好居家社区养老服务工作", false⟩
theorem rule_0f3e22b9d0dd_4 (xs : List Entry) :
    review check_0f3e22b9d0dd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f3e22b9d0dd_4 x :=
  witness _ _
example : tests check_0f3e22b9d0dd_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第九条（节选）　各级人民政府应当支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、邻里互助点等居家社区养老服务设施。
各级职责
-/
def check_0f3e22b9d0dd_9 : Rule := ⟨.localLevels, "各级人民政府", "支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、邻里互助点等居家社区养老服务设施", false⟩
theorem rule_0f3e22b9d0dd_9 (xs : List Entry) :
    review check_0f3e22b9d0dd_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f3e22b9d0dd_9 x :=
  witness _ _
example : tests check_0f3e22b9d0dd_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十条（节选）　村（居）民委员会应当将居家社区养老服务设施与文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活。
村居委员会职责
-/
def check_0f3e22b9d0dd_20 : Rule := ⟨.committees, "村（居）民委员会", "将居家社区养老服务设施与文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活", false⟩
theorem rule_0f3e22b9d0dd_20 (xs : List Entry) :
    review check_0f3e22b9d0dd_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f3e22b9d0dd_20 x :=
  witness _ _
example : tests check_0f3e22b9d0dd_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十一条（节选）　任何单位和个人不得擅自调整或者修改。
普遍禁止
-/
def check_b7491f1d1ecf_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自调整或者修改", true⟩
theorem rule_b7491f1d1ecf_11 (xs : List Entry) :
    review check_b7491f1d1ecf_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7491f1d1ecf_11 x :=
  witness _ _
example : tests check_b7491f1d1ecf_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责协助相关部门做好辖区内燃气管理工作，指导村（社区）将燃气安全纳入网格化管理。
乡镇和街道职责
-/
def check_d80167cab51c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责协助相关部门做好辖区内燃气管理工作，指导村（社区）将燃气安全纳入网格化管理", false⟩
theorem rule_d80167cab51c_4 (xs : List Entry) :
    review check_d80167cab51c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d80167cab51c_4 x :=
  witness _ _
example : tests check_d80167cab51c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当科学划分综合网格和专属网格，以网格为基本单元，开展社会保障、综合治理、民生服务、矛盾纠纷化解等工作。
乡镇和街道职责
-/
def check_04113739a785_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "科学划分综合网格和专属网格，以网格为基本单元，开展社会保障、综合治理、民生服务、矛盾纠纷化解等工作", false⟩
theorem rule_04113739a785_11 (xs : List Entry) :
    review check_04113739a785_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04113739a785_11 x :=
  witness _ _
example : tests check_04113739a785_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会依法制定村规民约、居民公约，引导村（居）民积极参与基层社会治理，推进法治乡村（社区）建设。
乡镇和街道职责
-/
def check_04113739a785_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会依法制定村规民约、居民公约，引导村（居）民积极参与基层社会治理，推进法治乡村（社区）建设", false⟩
theorem rule_04113739a785_14 (xs : List Entry) :
    review check_04113739a785_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04113739a785_14 x :=
  witness _ _
example : tests check_04113739a785_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责履行属地管理责任，负责餐厨垃圾日常管理相关工作。
乡镇和街道职责
-/
def check_e2ec6d5a174b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责履行属地管理责任，负责餐厨垃圾日常管理相关工作", false⟩
theorem rule_e2ec6d5a174b_5 (xs : List Entry) :
    review check_e2ec6d5a174b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2ec6d5a174b_5 x :=
  witness _ _
example : tests check_e2ec6d5a174b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
