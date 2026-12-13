import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十三条（节选）　新建、改建、扩建下列建设工程在编制项目设计方案时，应当按照规划技术设置公共汽车枢纽站、首末站、港湾式停靠站、候车亭等公共汽车客运服务设施或者预留用地：（一）铁路客运站、公路客运站、客运码头、运输机场；（二）大型工业园区、政务服务中心、商业中心、游客较集中的旅游景区（点）、综合性公共文化休闲场所、大型体育场馆、学校和医院；（三）居住人口三千人以上的居住区；（四）城市道路、需要设置公共汽车客运服务设施的公路。
连续编号分项核对·列举事项的分项归属
-/
def check_3ef4a50c3a1c_13 : Rule :=
  ⟨"新建、改建、扩建下列建设工程在编制项目设计方案时，应当按照规划技术设置公共汽车枢纽站、首末站、港湾式停靠站、候车亭等公共汽车客运服务设施或者预留用地：", .candidate, ["铁路客运站、公路客运站、客运码头、运输机场", "大型工业园区、政务服务中心、商业中心、游客较集中的旅游景区（点）、综合性公共文化休闲场所、大型体育场馆、学校和医院", "居住人口三千人以上的居住区", "城市道路、需要设置公共汽车客运服务设施的公路"]⟩
theorem rule_3ef4a50c3a1c_13 (e : Evidence) :
    confirmed check_3ef4a50c3a1c_13 e = true ↔ e.sameCase = true ∧ e.common check_3ef4a50c3a1c_13.head = .yes ∧
      (∃ s ∈ check_3ef4a50c3a1c_13.items, matched check_3ef4a50c3a1c_13 e s = true) ∧
      (requiresAll check_3ef4a50c3a1c_13.mode = true → ∀ s ∈ check_3ef4a50c3a1c_13.items, accounted check_3ef4a50c3a1c_13 e s = true) :=
  confirmed_iff check_3ef4a50c3a1c_13 e
set_option maxRecDepth 4096 in
example : tests check_3ef4a50c3a1c_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十三条（节选）　运营企业应当免收下列乘客的乘车费用：（一）残疾军人、伤残人民警察；（二）盲人、二级以上肢体残疾人；（三）七十周岁以上老年人；（四）身高1.2米以下的儿童；（五）法律法规以及市、县（市）人民政府规定免费乘车的其他人群。
连续编号分项核对·列举事项的分项归属
-/
def check_3ef4a50c3a1c_33 : Rule :=
  ⟨"运营企业应当免收下列乘客的乘车费用：", .candidate, ["残疾军人、伤残人民警察", "盲人、二级以上肢体残疾人", "七十周岁以上老年人", "身高1.2米以下的儿童", "法律法规以及市、县（市）人民政府规定免费乘车的其他人群"]⟩
theorem rule_3ef4a50c3a1c_33 (e : Evidence) :
    confirmed check_3ef4a50c3a1c_33 e = true ↔ e.sameCase = true ∧ e.common check_3ef4a50c3a1c_33.head = .yes ∧
      (∃ s ∈ check_3ef4a50c3a1c_33.items, matched check_3ef4a50c3a1c_33 e s = true) ∧
      (requiresAll check_3ef4a50c3a1c_33.mode = true → ∀ s ∈ check_3ef4a50c3a1c_33.items, accounted check_3ef4a50c3a1c_33 e s = true) :=
  confirmed_iff check_3ef4a50c3a1c_33 e
set_option maxRecDepth 4096 in
example : tests check_3ef4a50c3a1c_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
