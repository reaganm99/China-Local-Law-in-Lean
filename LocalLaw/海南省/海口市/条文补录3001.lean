import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十二条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_7088bbed4a44_42 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_7088bbed4a44_42 (e : Evidence) :
    review check_7088bbed4a44_42 e = .unmet ↔ deficient check_7088bbed4a44_42 e :=
  gap_iff check_7088bbed4a44_42 e
example : tests check_7088bbed4a44_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_7088bbed4a44_49 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_7088bbed4a44_49 (e : Evidence) :
    review check_7088bbed4a44_49 e = .unmet ↔ deficient check_7088bbed4a44_49 e :=
  gap_iff check_7088bbed4a44_49 e
example : tests check_7088bbed4a44_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第十六条（节选）　站牌上应当标明线路编码、首末班车时间、开往方向、运价标准、所在站点、沿途停靠站点名称等信息。
明示记载内容核对
-/
def check_11d0d8697cc2_16 : Rule := ⟨"站牌上", .record, none, "标明", "线路编码、首末班车时间、开往方向、运价标准、所在站点、沿途停靠站点名称等信息", []⟩
theorem rule_11d0d8697cc2_16 (e : Evidence) :
    review check_11d0d8697cc2_16 e = .unmet ↔ deficient check_11d0d8697cc2_16 e :=
  gap_iff check_11d0d8697cc2_16 e
example : tests check_11d0d8697cc2_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十条（节选）　建设单位依法提交的环境影响评价文件中，应当包括扬尘污染防治措施。
明确事项核对
-/
def check_11e05a88ce23_10 : Rule := ⟨"建设单位依法提交的环境影响评价文件中，", .specify, none, "包括", "扬尘污染防治措施", []⟩
theorem rule_11e05a88ce23_10 (e : Evidence) :
    review check_11e05a88ce23_10 e = .unmet ↔ deficient check_11e05a88ce23_10 e :=
  gap_iff check_11e05a88ce23_10 e
example : tests check_11e05a88ce23_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第四条（节选）　本市湾长制实施应当明确海湾管理保护责任范围，
明确事项核对
-/
def check_cf4085c03796_4 : Rule := ⟨"本市湾长制实施", .specify, none, "明确", "海湾管理保护责任范围", []⟩
theorem rule_cf4085c03796_4 (e : Evidence) :
    review check_cf4085c03796_4 e = .unmet ↔ deficient check_cf4085c03796_4 e :=
  gap_iff check_cf4085c03796_4 e
example : tests check_cf4085c03796_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
