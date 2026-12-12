import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十七条（节选）　单位提出立法项目建议，应当包括法规名称、立法依据、立法宗旨和目的、需要解决的主要问题和采取的对策等内容；
明确事项核对
-/
def check_d1e809aaf680_17 : Rule := ⟨"单位提出立法项目建议，", .specify, none, "包括", "法规名称、立法依据、立法宗旨和目的、需要解决的主要问题和采取的对策等内容", []⟩
theorem rule_d1e809aaf680_17 (e : Evidence) :
    review check_d1e809aaf680_17 e = .unmet ↔ deficient check_d1e809aaf680_17 e :=
  gap_iff check_d1e809aaf680_17 e
example : tests check_d1e809aaf680_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十二条（节选）　法规案提出后，主任会议先交有关专门委员会审议的，有关专门委员会应当提出审议意见，
文书及材料核对
-/
def check_d1e809aaf680_42 : Rule := ⟨"法规案提出后，主任会议先交有关专门委员会审议的，有关专门委员会", .submit, none, "提出", "审议意见", []⟩
theorem rule_d1e809aaf680_42 (e : Evidence) :
    review check_d1e809aaf680_42 e = .unmet ↔ deficient check_d1e809aaf680_42 e :=
  gap_iff check_d1e809aaf680_42 e
example : tests check_d1e809aaf680_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十九条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关专门委员会、常务委员会有关工作机构、办事机构应当提供相关资料。
文书及材料核对
-/
def check_b1cd00625b3f_19 : Rule := ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关专门委员会、常务委员会有关工作机构、办事机构", .submit, none, "提供", "相关资料", []⟩
theorem rule_b1cd00625b3f_19 (e : Evidence) :
    review check_b1cd00625b3f_19 e = .unmet ↔ deficient check_b1cd00625b3f_19 e :=
  gap_iff check_b1cd00625b3f_19 e
example : tests check_b1cd00625b3f_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_b1cd00625b3f_43 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_b1cd00625b3f_43 (e : Evidence) :
    review check_b1cd00625b3f_43 e = .unmet ↔ deficient check_b1cd00625b3f_43 e :=
  gap_iff check_b1cd00625b3f_43 e
example : tests check_b1cd00625b3f_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十六条（节选）　受质询机关在本次常务委员会会议期间不能作出答复的，应当说明理由，
说明与告知内容核对
-/
def check_b1cd00625b3f_46 : Rule := ⟨"受质询机关在本次常务委员会会议期间不能作出答复的，", .explain, none, "说明", "理由", []⟩
theorem rule_b1cd00625b3f_46 (e : Evidence) :
    review check_b1cd00625b3f_46 e = .unmet ↔ deficient check_b1cd00625b3f_46 e :=
  gap_iff check_b1cd00625b3f_46 e
example : tests check_b1cd00625b3f_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第九条（节选）　饮用水水源保护区管理实行责任制度，应当明确管理的责任单位和责任人。
明确事项核对
-/
def check_a86f8e2c5bfa_9 : Rule := ⟨"饮用水水源保护区管理实行责任制度，", .specify, none, "明确", "管理的责任单位和责任人", []⟩
theorem rule_a86f8e2c5bfa_9 (e : Evidence) :
    review check_a86f8e2c5bfa_9 e = .unmet ↔ deficient check_a86f8e2c5bfa_9 e :=
  gap_iff check_a86f8e2c5bfa_9 e
example : tests check_a86f8e2c5bfa_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
