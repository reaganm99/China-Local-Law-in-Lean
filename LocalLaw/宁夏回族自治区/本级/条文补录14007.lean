import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十三条（节选）　设区的市、县（市、区）人民政府应当加强互联网宗教信息服务属地管理，
加强工作
-/
def check_cb084507879e_53 : Rule := ⟨"设区的市、县（市、区）人民政府", .strengthen, "互联网宗教信息服务属地管理"⟩
theorem rule_cb084507879e_53 (e : Evidence) :
    review check_cb084507879e_53 e = .missing ↔ gap check_cb084507879e_53 e :=
  gap_iff check_cb084507879e_53 e
example : tests check_cb084507879e_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十九条（节选）　文物行政主管部门应当加强对文物市场的监督检查，
加强工作
-/
def check_c16c85cf3155_29 : Rule := ⟨"文物行政主管部门", .strengthen, "对文物市场的监督检查"⟩
theorem rule_c16c85cf3155_29 (e : Evidence) :
    review check_c16c85cf3155_29 e = .missing ↔ gap check_c16c85cf3155_29 e :=
  gap_iff check_c16c85cf3155_29 e
example : tests check_c16c85cf3155_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十五条（节选）　县级以上人民政府应当加强对山水林田湖草沙的整体保护、系统修复和综合治理，
加强工作
-/
def check_9caedf8acae3_25 : Rule := ⟨"县级以上人民政府", .strengthen, "对山水林田湖草沙的整体保护、系统修复和综合治理"⟩
theorem rule_9caedf8acae3_25 (e : Evidence) :
    review check_9caedf8acae3_25 e = .missing ↔ gap check_9caedf8acae3_25 e :=
  gap_iff check_9caedf8acae3_25 e
example : tests check_9caedf8acae3_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
