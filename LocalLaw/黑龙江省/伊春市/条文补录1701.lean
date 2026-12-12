import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第六条（节选）　市、县（市）、区人民政府应当组织开展群众性绿化活动，
组织开展活动
-/
def check_e84057daca7b_6 : Rule := ⟨"市、县（市）、区人民政府", .organizeConduct, "群众性绿化活动"⟩
theorem rule_e84057daca7b_6 (e : Evidence) :
    review check_e84057daca7b_6 e = .missing ↔ gap check_e84057daca7b_6 e :=
  gap_iff check_e84057daca7b_6 e
example : tests check_e84057daca7b_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第七条（节选）　市、县（市）区人民政府应当加强对红松保护的宣传和教育，
加强工作
-/
def check_5c992a948841_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对红松保护的宣传和教育"⟩
theorem rule_5c992a948841_7 (e : Evidence) :
    review check_5c992a948841_7 e = .missing ↔ gap check_5c992a948841_7 e :=
  gap_iff check_5c992a948841_7 e
example : tests check_5c992a948841_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第十二条（节选）　红松保护行政主管部门应当加强红松种子采集的监督检查。
加强工作
-/
def check_5c992a948841_12 : Rule := ⟨"红松保护行政主管部门", .strengthen, "红松种子采集的监督检查"⟩
theorem rule_5c992a948841_12 (e : Evidence) :
    review check_5c992a948841_12 e = .missing ↔ gap check_5c992a948841_12 e :=
  gap_iff check_5c992a948841_12 e
example : tests check_5c992a948841_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
