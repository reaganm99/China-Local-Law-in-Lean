import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十七条（节选）　县（市、区）人民政府应当加强农村公路执法和日常监督管理，
加强工作
-/
def check_2cee74f49287_27 : Rule := ⟨"县（市、区）人民政府", .strengthen, "农村公路执法和日常监督管理"⟩
theorem rule_2cee74f49287_27 (e : Evidence) :
    review check_2cee74f49287_27 e = .missing ↔ gap check_2cee74f49287_27 e :=
  gap_iff check_2cee74f49287_27 e
example : tests check_2cee74f49287_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十九条（节选）　县级以上人民政府应当加强自主创新能力建设，
加强工作
-/
def check_3eae60db6476_19 : Rule := ⟨"县级以上人民政府", .strengthen, "自主创新能力建设"⟩
theorem rule_3eae60db6476_19 (e : Evidence) :
    review check_3eae60db6476_19 e = .missing ↔ gap check_3eae60db6476_19 e :=
  gap_iff check_3eae60db6476_19 e
example : tests check_3eae60db6476_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十四条（节选）　县级以上人民政府应当加强对农业和农村节能工作的资金投入，
加强工作
-/
def check_9c5d8ecfc70d_34 : Rule := ⟨"县级以上人民政府", .strengthen, "对农业和农村节能工作的资金投入"⟩
theorem rule_9c5d8ecfc70d_34 (e : Evidence) :
    review check_9c5d8ecfc70d_34 e = .missing ↔ gap check_9c5d8ecfc70d_34 e :=
  gap_iff check_9c5d8ecfc70d_34 e
example : tests check_9c5d8ecfc70d_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十八条（节选）　县级以上人民政府林业草原主管部门应当加强对一般湿地的动态监测，
加强工作
-/
def check_a8a0ffc29d56_18 : Rule := ⟨"县级以上人民政府林业草原主管部门", .strengthen, "对一般湿地的动态监测"⟩
theorem rule_a8a0ffc29d56_18 (e : Evidence) :
    review check_a8a0ffc29d56_18 e = .missing ↔ gap check_a8a0ffc29d56_18 e :=
  gap_iff check_a8a0ffc29d56_18 e
example : tests check_a8a0ffc29d56_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
