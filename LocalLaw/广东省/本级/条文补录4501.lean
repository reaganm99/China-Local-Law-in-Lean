import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第四条（节选）　设市城市的控制性详细规划由市人民政府城市规划行政主管部门（以下简称城市规划行政主管部门）组织编制，经城市规划委员会审议通过，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_dca7ece526e2_4 : Rule := ⟨"设市城市的控制性详细规划由市人民政府城市规划行政主管部门（以下简称城市规划行政主管部门）组织编制，经城市规划委员会审议通过，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_dca7ece526e2_4 (e : Evidence) : review check_dca7ece526e2_4 e = .met ↔ inOrder check_dca7ece526e2_4 e :=
  ordered_iff check_dca7ece526e2_4 e
example : tests check_dca7ece526e2_4 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十九条（节选）　当市场价格总水平出现剧烈波动等异常状态，需要在全省范围内或者部分区域内采取临时集中定价权限、部分或者全面冻结价格的紧急措施的，由省人民政府报国务院批准后实施。
报批后单项程序核对
-/
def check_a286ee24b324_29 : Rule := ⟨"当市场价格总水平出现剧烈波动等异常状态，需要在全省范围内或者部分区域内采取临时集中定价权限、部分或者全面冻结价格的紧急措施的，由省人民政府", "报", "国务院", .approval, .implement, none⟩
theorem rule_a286ee24b324_29 (e : Evidence) : review check_a286ee24b324_29 e = .met ↔ inOrder check_a286ee24b324_29 e :=
  ordered_iff check_a286ee24b324_29 e
example : tests check_a286ee24b324_29 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十条（节选）　县级以上林业行政主管部门根据本级人民政府封山育林规划，编制封山育林年度计划，报经同级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_5507fd7bc510_10 : Rule := ⟨"县级以上林业行政主管部门根据本级人民政府封山育林规划，编制封山育林年度计划，", "报经", "同级人民政府", .approval, .organize, none⟩
theorem rule_5507fd7bc510_10 (e : Evidence) : review check_5507fd7bc510_10 e = .met ↔ inOrder check_5507fd7bc510_10 e :=
  ordered_iff check_5507fd7bc510_10 e
example : tests check_5507fd7bc510_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第二十五条（节选）　省气象主管机构会同省有关部门编制目录，报省人民政府同意后公布。
报批后单项程序核对
-/
def check_c97c41010556_25 : Rule := ⟨"省气象主管机构会同省有关部门编制目录，", "报", "省人民政府", .consent, .publish, none⟩
theorem rule_c97c41010556_25 (e : Evidence) : review check_c97c41010556_25 e = .met ↔ inOrder check_c97c41010556_25 e :=
  ordered_iff check_c97c41010556_25 e
example : tests check_c97c41010556_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十条（节选）　影响行洪纳潮又无法达到治理要求的，必须有计划地平围行洪，退地还河，具体方案由有管辖权的水行政主管部门提出，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_1097b28602ee_20 : Rule := ⟨"影响行洪纳潮又无法达到治理要求的，必须有计划地平围行洪，退地还河，具体方案由有管辖权的水行政主管部门提出，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_1097b28602ee_20 (e : Evidence) : review check_1097b28602ee_20 e = .met ↔ inOrder check_1097b28602ee_20 e :=
  ordered_iff check_1097b28602ee_20 e
example : tests check_1097b28602ee_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第九条（节选）　省主要河道名录的确定和调整，由省人民政府水行政主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_0a4d2fb00dff_9 : Rule := ⟨"省主要河道名录的确定和调整，由省人民政府水行政主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_0a4d2fb00dff_9 (e : Evidence) : review check_0a4d2fb00dff_9 e = .met ↔ inOrder check_0a4d2fb00dff_9 e :=
  ordered_iff check_0a4d2fb00dff_9 e
example : tests check_0a4d2fb00dff_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十六条（节选）　乡、镇行政区域界线标准画法图，由省人民政府民政部门和省人民政府测绘行政主管部门共同拟订，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_ba3a17fc959b_16 : Rule := ⟨"乡、镇行政区域界线标准画法图，由省人民政府民政部门和省人民政府测绘行政主管部门共同拟订，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_ba3a17fc959b_16 (e : Evidence) : review check_ba3a17fc959b_16 e = .met ↔ inOrder check_ba3a17fc959b_16 e :=
  ordered_iff check_ba3a17fc959b_16 e
example : tests check_ba3a17fc959b_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十三条（节选）　合作区管委会协同深圳市人民政府自然资源主管部门组织编制合作区国土空间总体规划和相关专项规划，报深圳市人民政府批准后实施，
报批后单项程序核对
-/
def check_4b047e1ff6a9_13 : Rule := ⟨"合作区管委会协同深圳市人民政府自然资源主管部门组织编制合作区国土空间总体规划和相关专项规划，", "报", "深圳市人民政府", .approval, .implement, none⟩
theorem rule_4b047e1ff6a9_13 (e : Evidence) : review check_4b047e1ff6a9_13 e = .met ↔ inOrder check_4b047e1ff6a9_13 e :=
  ordered_iff check_4b047e1ff6a9_13 e
example : tests check_4b047e1ff6a9_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
