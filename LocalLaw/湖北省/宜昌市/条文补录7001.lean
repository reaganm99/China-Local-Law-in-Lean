import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十一条（节选）　对城市天际轮廓线有重大影响的，其高度和体量应当专题论证。
条件与规范方向核对
-/
def check_6fdaed2cfb66_21 : Rule :=
  ⟨"对城市天际轮廓线有重大影响", .condition, "其高度和体量", .duty, "专题论证"⟩
theorem rule_6fdaed2cfb66_21 (e : Evidence) :
    (review check_6fdaed2cfb66_21 e = .missing ∨ review check_6fdaed2cfb66_21 e = .prohibited) ↔
    conflict check_6fdaed2cfb66_21 e := conflict_iff check_6fdaed2cfb66_21 e
example : tests check_6fdaed2cfb66_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十七条（节选）　本条例实施前的既有建（构）筑物以及其他设施，不符合城区滨江风貌规划管控要求的，市、市辖区人民政府应当结合城市更新，依法有序组织改造。
条件与规范方向核对
-/
def check_6fdaed2cfb66_27 : Rule :=
  ⟨"本条例实施前的既有建（构）筑物以及其他设施，不符合城区滨江风貌规划管控要求", .condition, "市、市辖区人民政府", .duty, "结合城市更新，依法有序组织改造"⟩
theorem rule_6fdaed2cfb66_27 (e : Evidence) :
    (review check_6fdaed2cfb66_27 e = .missing ∨ review check_6fdaed2cfb66_27 e = .prohibited) ↔
    conflict check_6fdaed2cfb66_27 e := conflict_iff check_6fdaed2cfb66_27 e
example : tests check_6fdaed2cfb66_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
