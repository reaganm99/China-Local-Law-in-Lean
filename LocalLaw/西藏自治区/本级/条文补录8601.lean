import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第七条（节选）　以国家机关、社会团体、企事业组织的名义组织或者参加集会、游行、示威的，必须经本单位负责人批准。依照《中华人民共和国集会游行示威法》有关规定不需要申请的除外。
义务事项明示除外核对
-/
def check_c081b77cdcfa_7 : Rule :=
  ⟨"以国家机关、社会团体、企事业组织的名义组织或者参加集会、游行、示威的，", .duty, "经本单位负责人批准", "依照《中华人民共和国集会游行示威法》有关规定不需要申请的"⟩
theorem rule_c081b77cdcfa_7 (e : Evidence) :
    (review check_c081b77cdcfa_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c081b77cdcfa_7.exception = .yes) ∧
    (review check_c081b77cdcfa_7 e = ordinary check_c081b77cdcfa_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c081b77cdcfa_7.exception = .no ∧ e.happened check_c081b77cdcfa_7.action = .yes) :=
  ⟨exception_iff check_c081b77cdcfa_7 e, main_iff check_c081b77cdcfa_7 e⟩
example : tests check_c081b77cdcfa_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第二十一条（节选）　除保障居民用电和巩固边防需要外，禁止新建小水电项目。
禁止事项明示除外核对
-/
def check_ded72bf6e466_21 : Rule :=
  ⟨"", .ban, "新建小水电项目", "保障居民用电和巩固边防需要"⟩
theorem rule_ded72bf6e466_21 (e : Evidence) :
    (review check_ded72bf6e466_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ded72bf6e466_21.exception = .yes) ∧
    (review check_ded72bf6e466_21 e = ordinary check_ded72bf6e466_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ded72bf6e466_21.exception = .no ∧ e.happened check_ded72bf6e466_21.action = .yes) :=
  ⟨exception_iff check_ded72bf6e466_21 e, main_iff check_ded72bf6e466_21 e⟩
example : tests check_ded72bf6e466_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十五条（节选）　除实行市场化竞争的中介服务收费项目外，中介服务机构应当严格执行国家和自治区有关部门核准的收费标准。
义务事项明示除外核对
-/
def check_06ac4c5cfcec_35 : Rule :=
  ⟨"中介服务机构", .duty, "严格执行国家和自治区有关部门核准的收费标准", "实行市场化竞争的中介服务收费项目"⟩
theorem rule_06ac4c5cfcec_35 (e : Evidence) :
    (review check_06ac4c5cfcec_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_06ac4c5cfcec_35.exception = .yes) ∧
    (review check_06ac4c5cfcec_35 e = ordinary check_06ac4c5cfcec_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_06ac4c5cfcec_35.exception = .no ∧ e.happened check_06ac4c5cfcec_35.action = .yes) :=
  ⟨exception_iff check_06ac4c5cfcec_35 e, main_iff check_06ac4c5cfcec_35 e⟩
example : tests check_06ac4c5cfcec_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，应当将法规草案向社会公布征求意见，但是经主任会议决定不公布的除外。
义务事项明示除外核对
-/
def check_53969ad9ee78_41 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，", .duty, "将法规草案向社会公布征求意见", "经主任会议决定不公布的"⟩
theorem rule_53969ad9ee78_41 (e : Evidence) :
    (review check_53969ad9ee78_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_53969ad9ee78_41.exception = .yes) ∧
    (review check_53969ad9ee78_41 e = ordinary check_53969ad9ee78_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_53969ad9ee78_41.exception = .no ∧ e.happened check_53969ad9ee78_41.action = .yes) :=
  ⟨exception_iff check_53969ad9ee78_41 e, main_iff check_53969ad9ee78_41 e⟩
example : tests check_53969ad9ee78_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
