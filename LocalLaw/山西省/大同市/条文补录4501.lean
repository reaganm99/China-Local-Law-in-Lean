import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第六条（节选）　市、县（区）排水与污水处理主管部门应当按照国民经济和社会发展规划、国土空间规划等，结合人口规模、地理特征、降雨规律、内涝等因素，会同相关部门编制本行政区域排水与污水处理规划，并与海绵城市等专项规划相衔接，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_81893798a640_6 : Rule := ⟨"市、县（区）排水与污水处理主管部门应当按照国民经济和社会发展规划、国土空间规划等，结合人口规模、地理特征、降雨规律、内涝等因素，会同相关部门编制本行政区域排水与污水处理规划，并与海绵城市等专项规划相衔接，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_81893798a640_6 (e : Evidence) : review check_81893798a640_6 e = .met ↔ inOrder check_81893798a640_6 e :=
  ordered_iff check_81893798a640_6 e
example : tests check_81893798a640_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第七条（节选）　市、县（区）住房城乡建设主管部门应当编制建筑节能专项规划报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_f8c9cf8043e2_7 : Rule := ⟨"市、县（区）住房城乡建设主管部门应当编制建筑节能专项规划", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_f8c9cf8043e2_7 (e : Evidence) : review check_f8c9cf8043e2_7 e = .met ↔ inOrder check_f8c9cf8043e2_7 e :=
  ordered_iff check_f8c9cf8043e2_7 e
example : tests check_f8c9cf8043e2_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第七条（节选）　市、县（区）人民政府林业草原主管部门应当会同水行政、生态环境等有关部门，依据本级国土空间规划和上一级湿地保护规划，编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_cf50ac249548_7 : Rule := ⟨"市、县（区）人民政府林业草原主管部门应当会同水行政、生态环境等有关部门，依据本级国土空间规划和上一级湿地保护规划，编制本行政区域内的湿地保护规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_cf50ac249548_7 (e : Evidence) : review check_cf50ac249548_7 e = .met ↔ inOrder check_cf50ac249548_7 e :=
  ordered_iff check_cf50ac249548_7 e
example : tests check_cf50ac249548_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第七条（节选）　饮用水水源保护区由市、县（区）人民政府组织生态环境、水务、规划和自然资源、卫生健康、住房城乡建设等有关部门，根据国家《饮用水水源保护区划分技术规范》划定，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_c27d2bfe9133_7 : Rule := ⟨"饮用水水源保护区由市、县（区）人民政府组织生态环境、水务、规划和自然资源、卫生健康、住房城乡建设等有关部门，根据国家《饮用水水源保护区划分技术规范》划定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_c27d2bfe9133_7 (e : Evidence) : review check_c27d2bfe9133_7 e = .met ↔ inOrder check_c27d2bfe9133_7 e :=
  ordered_iff check_c27d2bfe9133_7 e
example : tests check_c27d2bfe9133_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
