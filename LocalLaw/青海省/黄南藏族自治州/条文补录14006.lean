import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十八条（节选）　文体旅游广电、新闻出版主管部门应当加强文化市场监督管理，
加强工作
-/
def check_f6c8d4063a37_18 : Rule := ⟨"文体旅游广电、新闻出版主管部门", .strengthen, "文化市场监督管理"⟩
theorem rule_f6c8d4063a37_18 (e : Evidence) :
    review check_f6c8d4063a37_18 e = .missing ↔ gap check_f6c8d4063a37_18 e :=
  gap_iff check_f6c8d4063a37_18 e
example : tests check_f6c8d4063a37_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十七条（节选）　自治州、县人民政府应当加强草原防火宣传教育，
加强工作
-/
def check_d4116681597b_17 : Rule := ⟨"自治州、县人民政府", .strengthen, "草原防火宣传教育"⟩
theorem rule_d4116681597b_17 (e : Evidence) :
    review check_d4116681597b_17 e = .missing ↔ gap check_d4116681597b_17 e :=
  gap_iff check_d4116681597b_17 e
example : tests check_d4116681597b_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十九条（节选）　自治州、县（市）人民政府应当加强黄河支流珍稀濒危及特有鱼类资源产卵场、索饵场、越冬场、洄游通道等重要栖息地的生态保护与修复，
加强工作
-/
def check_9b4c7cf3796f_19 : Rule := ⟨"自治州、县（市）人民政府", .strengthen, "黄河支流珍稀濒危及特有鱼类资源产卵场、索饵场、越冬场、洄游通道等重要栖息地的生态保护与修复"⟩
theorem rule_9b4c7cf3796f_19 (e : Evidence) :
    review check_9b4c7cf3796f_19 e = .missing ↔ gap check_9b4c7cf3796f_19 e :=
  gap_iff check_9b4c7cf3796f_19 e
example : tests check_9b4c7cf3796f_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
