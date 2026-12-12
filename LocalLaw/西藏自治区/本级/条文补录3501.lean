import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十五条（节选）　从事互联网宗教信息服务，应当经自治区宗教事务部门许可，
必经手续要求
-/
def check_72b689561d53_45 : Rule := ⟨"从事互联网宗教信息服务，", .duty, "自治区宗教事务部门许可", .license, ""⟩
theorem rule_72b689561d53_45 (e : Evidence) :
    review check_72b689561d53_45 e = .satisfied ↔ completed check_72b689561d53_45 e :=
  completed_iff check_72b689561d53_45 e
example : tests check_72b689561d53_45 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十五条（节选）　因特殊原因确需增加取水规模的，应当向有管辖权的水行政主管部门提出申请，经批准后方可超出年度用水计划取水。
事前手续条件分支
-/
def check_2a384ddce6c1_25 : Rule := ⟨"因特殊原因确需增加取水规模的，应当向有管辖权的水行政主管部门提出申请，", .prerequisite, "批准", .approval, "超出年度用水计划取水"⟩
theorem rule_2a384ddce6c1_25 (e : Evidence) :
    review check_2a384ddce6c1_25 e = .satisfied ↔ completed check_2a384ddce6c1_25 e :=
  completed_iff check_2a384ddce6c1_25 e
example : tests check_2a384ddce6c1_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十六条（节选）　供教学、研究用的图书、报刊应当严格管理，未经批准不得进行经营性的复制、批发、刻录和零售。
未办手续禁止分支
-/
def check_b62d991f8e76_46 : Rule := ⟨"供教学、研究用的图书、报刊应当严格管理，", .prohibition, "批准", .approval, "进行经营性的复制、批发、刻录和零售"⟩
theorem rule_b62d991f8e76_46 (e : Evidence) :
    review check_b62d991f8e76_46 e = .satisfied ↔ completed check_b62d991f8e76_46 e :=
  completed_iff check_b62d991f8e76_46 e
example : tests check_b62d991f8e76_46 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十五条（节选）　设区的市的地方性法规的解释，应当经市人民代表大会常务委员会审议通过，
必经手续要求
-/
def check_53969ad9ee78_65 : Rule := ⟨"设区的市的地方性法规的解释，", .duty, "市人民代表大会常务委员会审议通过", .deliberation, ""⟩
theorem rule_53969ad9ee78_65 (e : Evidence) :
    review check_53969ad9ee78_65 e = .satisfied ↔ completed check_53969ad9ee78_65 e :=
  completed_iff check_53969ad9ee78_65 e
example : tests check_53969ad9ee78_65 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
