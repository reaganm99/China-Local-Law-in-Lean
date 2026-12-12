import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第七条（节选）　职工和单位住房公积金的缴存比例按照国家有关规定合理确定，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_e181b4e11718_7 : Rule := ⟨"职工和单位住房公积金的缴存比例按照国家有关规定合理确定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_e181b4e11718_7 (e : Evidence) : review check_e181b4e11718_7 e = .met ↔ inOrder check_e181b4e11718_7 e :=
  ordered_iff check_e181b4e11718_7 e
example : tests check_e181b4e11718_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第七条（节选）　本市公园发展规划由市园林主管部门根据国土空间规划编制，经市规划主管部门综合协调，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_2312fd1bb6b7_7 : Rule := ⟨"本市公园发展规划由市园林主管部门根据国土空间规划编制，经市规划主管部门综合协调，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_2312fd1bb6b7_7 (e : Evidence) : review check_2312fd1bb6b7_7 e = .met ↔ inOrder check_2312fd1bb6b7_7 e :=
  ordered_iff check_2312fd1bb6b7_7 e
example : tests check_2312fd1bb6b7_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十条（节选）　市、区气象主管机构或者气象灾害综合防御机构应当会同相关部门，根据上一级人民政府的气象灾害防御规划，结合本辖区气象灾害的特点、风险评估结果以及经济社会发展趋势，编制本级气象灾害防御规划，报经同级人民政府批准后实施。
报批后单项程序核对
-/
def check_319b0441d5e1_10 : Rule := ⟨"市、区气象主管机构或者气象灾害综合防御机构应当会同相关部门，根据上一级人民政府的气象灾害防御规划，结合本辖区气象灾害的特点、风险评估结果以及经济社会发展趋势，编制本级气象灾害防御规划，", "报经", "同级人民政府", .approval, .implement, none⟩
theorem rule_319b0441d5e1_10 (e : Evidence) : review check_319b0441d5e1_10 e = .met ↔ inOrder check_319b0441d5e1_10 e :=
  ordered_iff check_319b0441d5e1_10 e
example : tests check_319b0441d5e1_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第六条（节选）　本市水资源保护规划由市水行政主管部门会同有关部门，根据本市国土空间规划和长江、汉江等流域规划编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_41e768e84e07_6 : Rule := ⟨"本市水资源保护规划由市水行政主管部门会同有关部门，根据本市国土空间规划和长江、汉江等流域规划编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_41e768e84e07_6 (e : Evidence) : review check_41e768e84e07_6 e = .met ↔ inOrder check_41e768e84e07_6 e :=
  ordered_iff check_41e768e84e07_6 e
example : tests check_41e768e84e07_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十七条（节选）　基础测绘成果更新周期应当根据本市国民经济和社会发展的需要、测绘科学技术水平和测绘生产能力、基础地理信息变化情况等因素，由市测绘主管部门提出，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_b34aa2023799_17 : Rule := ⟨"基础测绘成果更新周期应当根据本市国民经济和社会发展的需要、测绘科学技术水平和测绘生产能力、基础地理信息变化情况等因素，由市测绘主管部门提出，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_b34aa2023799_17 (e : Evidence) : review check_b34aa2023799_17 e = .met ↔ inOrder check_b34aa2023799_17 e :=
  ordered_iff check_b34aa2023799_17 e
example : tests check_b34aa2023799_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第六条（节选）　市卫生行政部门应当根据国家有关规定和本市国民经济和社会发展规划，会同有关部门编制市精神卫生工作规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_61745e5b11f8_6 : Rule := ⟨"市卫生行政部门应当根据国家有关规定和本市国民经济和社会发展规划，会同有关部门编制市精神卫生工作规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_61745e5b11f8_6 (e : Evidence) : review check_61745e5b11f8_6 e = .met ↔ inOrder check_61745e5b11f8_6 e :=
  ordered_iff check_61745e5b11f8_6 e
example : tests check_61745e5b11f8_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
