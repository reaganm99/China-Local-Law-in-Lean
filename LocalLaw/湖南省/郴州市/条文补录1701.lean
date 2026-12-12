import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织开展历史文化遗产保护宣传教育活动，
组织开展活动
-/
def check_4b5aa0d8d87f_9 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "历史文化遗产保护宣传教育活动"⟩
theorem rule_4b5aa0d8d87f_9 (e : Evidence) :
    review check_4b5aa0d8d87f_9 e = .missing ↔ gap check_4b5aa0d8d87f_9 e :=
  gap_iff check_4b5aa0d8d87f_9 e
example : tests check_4b5aa0d8d87f_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第二十二条（节选）　县（市、区）人民政府应当组织对非工地出入口路面进行硬化并及时维护，
组织活动
-/
def check_0b8f22303edb_22 : Rule := ⟨"县（市、区）人民政府", .organize, "对非工地出入口路面进行硬化并及时维护"⟩
theorem rule_0b8f22303edb_22 (e : Evidence) :
    review check_0b8f22303edb_22 e = .missing ↔ gap check_0b8f22303edb_22 e :=
  gap_iff check_0b8f22303edb_22 e
example : tests check_0b8f22303edb_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
