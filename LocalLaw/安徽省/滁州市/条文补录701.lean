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

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责，配合有关部门做好本辖区内乡村旅游的资源保护、产业发展、秩序管理等工作。
乡镇和街道职责
-/
def check_6aea984817b4_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责，配合有关部门做好本辖区内乡村旅游的资源保护、产业发展、秩序管理等工作", false⟩
theorem rule_6aea984817b4_4 (xs : List Entry) :
    review check_6aea984817b4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6aea984817b4_4 x :=
  witness _ _
example : tests check_6aea984817b4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内，做好优化营商环境工作。
乡镇和街道职责
-/
def check_3a4a2cfe2c46_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内，做好优化营商环境工作", false⟩
theorem rule_3a4a2cfe2c46_4 (xs : List Entry) :
    review check_3a4a2cfe2c46_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a4a2cfe2c46_4 x :=
  witness _ _
example : tests check_3a4a2cfe2c46_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第七条（节选）　居（村）民委员会应当协助和配合街道办事处、乡镇人民政府以及有关部门做好物业管理相关工作，推进社区治理。
村居委员会职责
-/
def check_a25b383dc692_7 : Rule := ⟨.committees, "居（村）民委员会", "协助和配合街道办事处、乡镇人民政府以及有关部门做好物业管理相关工作，推进社区治理", false⟩
theorem rule_a25b383dc692_7 (xs : List Entry) :
    review check_a25b383dc692_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a25b383dc692_7 x :=
  witness _ _
example : tests check_a25b383dc692_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当引导村民委员会、居民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务。
乡镇和街道职责
-/
def check_0b0baaf00115_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "引导村民委员会、居民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务", false⟩
theorem rule_0b0baaf00115_19 (xs : List Entry) :
    review check_0b0baaf00115_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b0baaf00115_19 x :=
  witness _ _
example : tests check_0b0baaf00115_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十七条（节选）　任何单位和个人不得擅自设置、移动、涂改、遮挡或者损毁保护标识。
普遍禁止
-/
def check_1ee4ce11d046_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改、遮挡或者损毁保护标识", true⟩
theorem rule_1ee4ce11d046_17 (xs : List Entry) :
    review check_1ee4ce11d046_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ee4ce11d046_17 x :=
  witness _ _
example : tests check_1ee4ce11d046_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第四条（节选）　村（居）民委员会应当结合当地实际，在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，落实保护措施。
村居委员会职责
-/
def check_ce9b5e1b2b82_4 : Rule := ⟨.committees, "村（居）民委员会", "结合当地实际，在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，落实保护措施", false⟩
theorem rule_ce9b5e1b2b82_4 (xs : List Entry) :
    review check_ce9b5e1b2b82_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce9b5e1b2b82_4 x :=
  witness _ _
example : tests check_ce9b5e1b2b82_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当落实属地管理责任，做好本辖区内燃放烟花爆竹管理工作。
乡镇和街道职责
-/
def check_6d8230d008d2_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实属地管理责任，做好本辖区内燃放烟花爆竹管理工作", false⟩
theorem rule_6d8230d008d2_11 (xs : List Entry) :
    review check_6d8230d008d2_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8230d008d2_11 x :=
  witness _ _
example : tests check_6d8230d008d2_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当明确负责非物质文化遗产保护工作的单位和人员。
乡镇和街道职责
-/
def check_a13211c19c37_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确负责非物质文化遗产保护工作的单位和人员", false⟩
theorem rule_a13211c19c37_8 (xs : List Entry) :
    review check_a13211c19c37_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a13211c19c37_8 x :=
  witness _ _
example : tests check_a13211c19c37_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当组织建设项目所在地村集体经济组织、农户代表等共同开展项目建设监管。
乡镇和街道职责
-/
def check_3e5cfa2a25a7_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织建设项目所在地村集体经济组织、农户代表等共同开展项目建设监管", false⟩
theorem rule_3e5cfa2a25a7_10 (xs : List Entry) :
    review check_3e5cfa2a25a7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e5cfa2a25a7_10 x :=
  witness _ _
example : tests check_3e5cfa2a25a7_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
