import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十条（节选）　文化和新闻出版广电部门应当加强少数民族语言文字报刊、教材、图书、文化古籍、文艺作品等编译出版工作；
加强工作
-/
def check_31e098dac39d_10 : Rule := ⟨"文化和新闻出版广电部门", .strengthen, "少数民族语言文字报刊、教材、图书、文化古籍、文艺作品等编译出版工作"⟩
theorem rule_31e098dac39d_10 (e : Evidence) :
    review check_31e098dac39d_10 e = .missing ↔ gap check_31e098dac39d_10 e :=
  gap_iff check_31e098dac39d_10 e
example : tests check_31e098dac39d_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
