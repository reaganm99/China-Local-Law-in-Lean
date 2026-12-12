import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十条（节选）　库区周边的排污单位应当按照规定建设水污染防治设施，
行动与明示依据核对
-/
def check_02bd70752234_20 : Rule := ⟨"库区周边的排污单位", .reference, "按照规定", "建设水污染防治设施"⟩
theorem rule_02bd70752234_20 (e : Evidence) :
    review check_02bd70752234_20 e = .met ↔ fulfilled check_02bd70752234_20 e :=
  met_iff check_02bd70752234_20 e
example : tests check_02bd70752234_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门应当依法保护企业家合法权益，
行动合法性核对
-/
def check_5ba6611f49a4_25 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .lawful, "依法", "保护企业家合法权益"⟩
theorem rule_5ba6611f49a4_25 (e : Evidence) :
    review check_5ba6611f49a4_25 e = .met ↔ fulfilled check_5ba6611f49a4_25 e :=
  met_iff check_5ba6611f49a4_25 e
example : tests check_5ba6611f49a4_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当充分保障科技成果转化与产业化的土地、水电气热、通讯、数据等生产要素的需求。
办理程度核对
-/
def check_736701d5a470_33 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "充分", "保障科技成果转化与产业化的土地、水电气热、通讯、数据等生产要素的需求"⟩
theorem rule_736701d5a470_33 (e : Evidence) :
    review check_736701d5a470_33 e = .met ↔ fulfilled check_736701d5a470_33 e :=
  met_iff check_736701d5a470_33 e
example : tests check_736701d5a470_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五十一条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_6cb0dcf265d9_51 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_6cb0dcf265d9_51 (e : Evidence) :
    review check_6cb0dcf265d9_51 e = .met ↔ fulfilled check_6cb0dcf265d9_51 e :=
  met_iff check_6cb0dcf265d9_51 e
example : tests check_6cb0dcf265d9_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十七条（节选）　市、县（市、区）人民政府有关部门应当逐步推进净菜上市、洁净农副产品进城，
办理程度核对
-/
def check_ae5fe15a34b6_27 : Rule := ⟨"市、县（市、区）人民政府有关部门", .quality, "逐步", "推进净菜上市、洁净农副产品进城"⟩
theorem rule_ae5fe15a34b6_27 (e : Evidence) :
    review check_ae5fe15a34b6_27 e = .met ↔ fulfilled check_ae5fe15a34b6_27 e :=
  met_iff check_ae5fe15a34b6_27 e
example : tests check_ae5fe15a34b6_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
