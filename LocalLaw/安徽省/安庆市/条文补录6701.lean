import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十六条（节选）　有关部门实施行政强制，应当遵循合法、适当、教育与强制相结合的原则，
同一记录办理事项核对
-/
def check_7cdc6358b6c6_36 : Rule :=
  ⟨"有关部门实施行政强制，应当", false, .actFollow, "合法、适当、教育与强制相结合的原则"⟩
theorem rule_7cdc6358b6c6_36 (e : Evidence) :
    review check_7cdc6358b6c6_36 e = .matched ↔ backed check_7cdc6358b6c6_36 e :=
  matched_iff check_7cdc6358b6c6_36 e
example : tests check_7cdc6358b6c6_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三条（节选）　城市管理应当遵循以人为本、依法治理、公众参与、权责一致、协调创新的原则。
同一记录办理事项核对
-/
def check_574d7433afa3_3 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、依法治理、公众参与、权责一致、协调创新的原则"⟩
theorem rule_574d7433afa3_3 (e : Evidence) :
    review check_574d7433afa3_3 e = .matched ↔ backed check_574d7433afa3_3 e :=
  matched_iff check_574d7433afa3_3 e
example : tests check_574d7433afa3_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第八条（节选）　经依法批准，风景区管理机构可以设立综合执法机构，
同一记录可选事项核对
-/
def check_d08131d3167d_8 : Rule :=
  ⟨"经依法批准，风景区管理机构可以", true, .actCreate, "综合执法机构"⟩
theorem rule_d08131d3167d_8 (e : Evidence) :
    review check_d08131d3167d_8 e = .matched ↔ backed check_d08131d3167d_8 e :=
  matched_iff check_d08131d3167d_8 e
example : tests check_d08131d3167d_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第九条（节选）　在风景区内建设施工的单位或者个人，应当采取有效措施保护自然景观、人文景观和植被、地貌、水体的原有风貌。
同一记录办理事项核对
-/
def check_fd76dc0af5b4_9 : Rule :=
  ⟨"在风景区内建设施工的单位或者个人，应当", false, .actTake, "有效措施保护自然景观、人文景观和植被、地貌、水体的原有风貌"⟩
theorem rule_fd76dc0af5b4_9 (e : Evidence) :
    review check_fd76dc0af5b4_9 e = .matched ↔ backed check_fd76dc0af5b4_9 e :=
  matched_iff check_fd76dc0af5b4_9 e
example : tests check_fd76dc0af5b4_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第八条（节选）　县级以上人民政府文化主管部门或者其委托的相关专业机构应当组织黄梅戏资源的普查和相关史料的搜集、整理研究，
同一记录办理事项核对
-/
def check_73100aae5da5_8 : Rule :=
  ⟨"县级以上人民政府文化主管部门或者其委托的相关专业机构应当", false, .actOrganize, "黄梅戏资源的普查和相关史料的搜集、整理研究"⟩
theorem rule_73100aae5da5_8 (e : Evidence) :
    review check_73100aae5da5_8 e = .matched ↔ backed check_73100aae5da5_8 e :=
  matched_iff check_73100aae5da5_8 e
example : tests check_73100aae5da5_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
