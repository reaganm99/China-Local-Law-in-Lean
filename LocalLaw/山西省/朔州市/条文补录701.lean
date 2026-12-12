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

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡（镇）人民政府建立健全物业管理机制，参与监督管理辖区内物业管理活动。
村居委员会职责
-/
def check_038f39fadb8d_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡（镇）人民政府建立健全物业管理机制，参与监督管理辖区内物业管理活动", false⟩
theorem rule_038f39fadb8d_5 (xs : List Entry) :
    review check_038f39fadb8d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_038f39fadb8d_5 x :=
  witness _ _
example : tests check_038f39fadb8d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第四条（节选）　乡(镇)人民政府、街道办事处应当配合做好固体废物污染环境防治工作。
乡镇和街道职责
-/
def check_ed87aab0dcb2_4 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "配合做好固体废物污染环境防治工作", false⟩
theorem rule_ed87aab0dcb2_4 (xs : List Entry) :
    review check_ed87aab0dcb2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed87aab0dcb2_4 x :=
  witness _ _
example : tests check_ed87aab0dcb2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十九条（节选）　任何单位和个人不得在禁燃禁放区域销售、储存、燃点旺火和销售、储存、燃放烟花爆竹。
普遍禁止
-/
def check_65fbfef5b1cd_29 : Rule := ⟨.publicActors, "任何单位和个人", "在禁燃禁放区域销售、储存、燃点旺火和销售、储存、燃放烟花爆竹", true⟩
theorem rule_65fbfef5b1cd_29 (xs : List Entry) :
    review check_65fbfef5b1cd_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65fbfef5b1cd_29 x :=
  witness _ _
example : tests check_65fbfef5b1cd_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第五条（节选）　村（居）民委员会应当协助当地人民政府和有关部门开展扬尘污染防治工作，发现本区域内扬尘污染违法行为线索，及时向有关单位报告。
村居委员会职责
-/
def check_3aa44e4adc25_5 : Rule := ⟨.committees, "村（居）民委员会", "协助当地人民政府和有关部门开展扬尘污染防治工作，发现本区域内扬尘污染违法行为线索，及时向有关单位报告", false⟩
theorem rule_3aa44e4adc25_5 (xs : List Entry) :
    review check_3aa44e4adc25_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3aa44e4adc25_5 x :=
  witness _ _
example : tests check_3aa44e4adc25_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照县（市、区）精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_6584c37034c1_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（市、区）精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_6584c37034c1_6 (xs : List Entry) :
    review check_6584c37034c1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6584c37034c1_6 x :=
  witness _ _
example : tests check_6584c37034c1_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当加强对本行政区域内的森林资源保护，设置专职、兼职人员负责政策法规宣传、资源管护、森林防火、林业有害生物防治等林业相关工作。
乡镇和街道职责
-/
def check_dc6d3b0dbf17_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对本行政区域内的森林资源保护，设置专职、兼职人员负责政策法规宣传、资源管护、森林防火、林业有害生物防治等林业相关工作", false⟩
theorem rule_dc6d3b0dbf17_3 (xs : List Entry) :
    review check_dc6d3b0dbf17_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc6d3b0dbf17_3 x :=
  witness _ _
example : tests check_dc6d3b0dbf17_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十九条（节选）　任何单位和个人不得私自挖掘、破坏、盗窃和非法买卖。
普遍禁止
-/
def check_e0fcf0415bfe_19 : Rule := ⟨.publicActors, "任何单位和个人", "私自挖掘、破坏、盗窃和非法买卖", true⟩
theorem rule_e0fcf0415bfe_19 (xs : List Entry) :
    review check_e0fcf0415bfe_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0fcf0415bfe_19 x :=
  witness _ _
example : tests check_e0fcf0415bfe_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十三条（节选）　任何单位和个人不得侵占、毁坏水资源监测设施。
普遍禁止
-/
def check_06ea2ab4fc2d_23 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁坏水资源监测设施", true⟩
theorem rule_06ea2ab4fc2d_23 (xs : List Entry) :
    review check_06ea2ab4fc2d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06ea2ab4fc2d_23 x :=
  witness _ _
example : tests check_06ea2ab4fc2d_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十九条（节选）　任何单位和个人不得擅自将勘探孔变更为水源井。
普遍禁止
-/
def check_06ea2ab4fc2d_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自将勘探孔变更为水源井", true⟩
theorem rule_06ea2ab4fc2d_29 (xs : List Entry) :
    review check_06ea2ab4fc2d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06ea2ab4fc2d_29 x :=
  witness _ _
example : tests check_06ea2ab4fc2d_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第六条（节选）　村（居）民委员会应当协助各级人民政府做好本区域内的饮用水水源地保护工作，配合政府有关部门保护饮用水水资源、水环境。
村居委员会职责
-/
def check_98f323d8612d_6 : Rule := ⟨.committees, "村（居）民委员会", "协助各级人民政府做好本区域内的饮用水水源地保护工作，配合政府有关部门保护饮用水水资源、水环境", false⟩
theorem rule_98f323d8612d_6 (xs : List Entry) :
    review check_98f323d8612d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98f323d8612d_6 x :=
  witness _ _
example : tests check_98f323d8612d_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第十三条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区的地理界标、警示标志、隔离设施、监控设备等。
普遍禁止
-/
def check_98f323d8612d_13 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区的地理界标、警示标志、隔离设施、监控设备等", true⟩
theorem rule_98f323d8612d_13 (xs : List Entry) :
    review check_98f323d8612d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98f323d8612d_13 x :=
  witness _ _
example : tests check_98f323d8612d_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
