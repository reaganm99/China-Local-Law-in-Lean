import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强大气污染协同防治工作，
加强工作
-/
def check_df2181ab4a52_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "大气污染协同防治工作"⟩
theorem rule_df2181ab4a52_3 (e : Evidence) :
    review check_df2181ab4a52_3 e = .missing ↔ gap check_df2181ab4a52_3 e :=
  gap_iff check_df2181ab4a52_3 e
example : tests check_df2181ab4a52_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第七条（节选）　市人民政府应当组织相关部门对本市行政区域内的山体水体建立分级分类保护制度；
组织活动
-/
def check_7d8ce92a3769_7 : Rule := ⟨"市人民政府", .organize, "相关部门对本市行政区域内的山体水体建立分级分类保护制度"⟩
theorem rule_7d8ce92a3769_7 (e : Evidence) :
    review check_7d8ce92a3769_7 e = .missing ↔ gap check_7d8ce92a3769_7 e :=
  gap_iff check_7d8ce92a3769_7 e
example : tests check_7d8ce92a3769_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
