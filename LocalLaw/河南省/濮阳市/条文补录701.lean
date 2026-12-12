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

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助、配合有关部门做好不可降解一次性塑料制品监督管理工作。
乡镇和街道职责
-/
def check_d798d109d404_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助、配合有关部门做好不可降解一次性塑料制品监督管理工作", false⟩
theorem rule_d798d109d404_4 (xs : List Entry) :
    review check_d798d109d404_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d798d109d404_4 x :=
  witness _ _
example : tests check_d798d109d404_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十六条（节选）　任何单位和个人不得擅自向农村转移堆弃垃圾。
普遍禁止
-/
def check_409e03e541f8_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向农村转移堆弃垃圾", true⟩
theorem rule_409e03e541f8_16 (xs : List Entry) :
    review check_409e03e541f8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_409e03e541f8_16 x :=
  witness _ _
example : tests check_409e03e541f8_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责，协助有关部门依法做好危险化学品运输车辆安全管理工作。
乡镇和街道职责
-/
def check_0af0aa08bbe7_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，协助有关部门依法做好危险化学品运输车辆安全管理工作", false⟩
theorem rule_0af0aa08bbe7_3 (xs : List Entry) :
    review check_0af0aa08bbe7_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0af0aa08bbe7_3 x :=
  witness _ _
example : tests check_0af0aa08bbe7_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_453af2a7422d_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_453af2a7422d_14 (xs : List Entry) :
    review check_453af2a7422d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_453af2a7422d_14 x :=
  witness _ _
example : tests check_453af2a7422d_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第四条（节选）　乡、镇人民政府、街道办事处应当做好本辖区内的供水管理工作。
乡镇和街道职责
-/
def check_076c07539ec0_4 : Rule := ⟨.townAndStreet, "乡、镇人民政府、街道办事处", "做好本辖区内的供水管理工作", false⟩
theorem rule_076c07539ec0_4 (xs : List Entry) :
    review check_076c07539ec0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_076c07539ec0_4 x :=
  witness _ _
example : tests check_076c07539ec0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第四条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处开展基层网格化服务管理工作，引导和组织村民、居民参与基层网格化服务管理工作，鼓励和支持村（居）民委员会将基层网格化服务管理相关内容纳入村规民约、居民公约。
村居委员会职责
-/
def check_049aef27d1f1_4 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处开展基层网格化服务管理工作，引导和组织村民、居民参与基层网格化服务管理工作，鼓励和支持村（居）民委员会将基层网格化服务管理相关内容纳入村规民约、居民公约", false⟩
theorem rule_049aef27d1f1_4 (xs : List Entry) :
    review check_049aef27d1f1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_049aef27d1f1_4 x :=
  witness _ _
example : tests check_049aef27d1f1_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当在村（居）民主要活动场所或者显著位置公示网格名称、区域范围和网格化服务管理人员的姓名、职责、联系方式、监督电话等基本信息，并及时更新。
乡镇和街道职责
-/
def check_049aef27d1f1_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在村（居）民主要活动场所或者显著位置公示网格名称、区域范围和网格化服务管理人员的姓名、职责、联系方式、监督电话等基本信息，并及时更新", false⟩
theorem rule_049aef27d1f1_13 (xs : List Entry) :
    review check_049aef27d1f1_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_049aef27d1f1_13 x :=
  witness _ _
example : tests check_049aef27d1f1_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十六条（节选）　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理，建立网格化监管制度。
各级职责
-/
def check_2a5cc839d0b2_36 : Rule := ⟨.localLevels, "各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理，建立网格化监管制度", false⟩
theorem rule_2a5cc839d0b2_36 (xs : List Entry) :
    review check_2a5cc839d0b2_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a5cc839d0b2_36 x :=
  witness _ _
example : tests check_2a5cc839d0b2_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第六条（节选）　各级人民政府应当支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、邻里互助点等居家社区养老服务设施。
各级职责
-/
def check_5d1db6630303_6 : Rule := ⟨.localLevels, "各级人民政府", "支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、邻里互助点等居家社区养老服务设施", false⟩
theorem rule_5d1db6630303_6 (xs : List Entry) :
    review check_5d1db6630303_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d1db6630303_6 x :=
  witness _ _
example : tests check_5d1db6630303_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第六条（节选）　村（居）民委员会应当协助相关单位做好文明行为促进工作。
村居委员会职责
-/
def check_1c24497c05ff_6 : Rule := ⟨.committees, "村（居）民委员会", "协助相关单位做好文明行为促进工作", false⟩
theorem rule_1c24497c05ff_6 (xs : List Entry) :
    review check_1c24497c05ff_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c24497c05ff_6 x :=
  witness _ _
example : tests check_1c24497c05ff_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
