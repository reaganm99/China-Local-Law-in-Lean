import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十四条（节选）　州、县人民政府应当加强生态监测网络建设。
加强工作
-/
def check_5f7d6001e15f_14 : Rule := ⟨"州、县人民政府", .strengthen, "生态监测网络建设"⟩
theorem rule_5f7d6001e15f_14 (e : Evidence) :
    review check_5f7d6001e15f_14 e = .missing ↔ gap check_5f7d6001e15f_14 e :=
  gap_iff check_5f7d6001e15f_14 e
example : tests check_5f7d6001e15f_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十七条（节选）　州、县人民政府应当加强对刚察县沙柳河、祁连县黑河源等国家湿地公园的保护与修复工作，
加强工作
-/
def check_5f7d6001e15f_17 : Rule := ⟨"州、县人民政府", .strengthen, "对刚察县沙柳河、祁连县黑河源等国家湿地公园的保护与修复工作"⟩
theorem rule_5f7d6001e15f_17 (e : Evidence) :
    review check_5f7d6001e15f_17 e = .missing ↔ gap check_5f7d6001e15f_17 e :=
  gap_iff check_5f7d6001e15f_17 e
example : tests check_5f7d6001e15f_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十九条（节选）　州、县人民政府应当加强对水土保持工作的统一领导，
加强工作
-/
def check_5f7d6001e15f_19 : Rule := ⟨"州、县人民政府", .strengthen, "对水土保持工作的统一领导"⟩
theorem rule_5f7d6001e15f_19 (e : Evidence) :
    review check_5f7d6001e15f_19 e = .missing ↔ gap check_5f7d6001e15f_19 e :=
  gap_iff check_5f7d6001e15f_19 e
example : tests check_5f7d6001e15f_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十八条（节选）　州、县人民政府应当加强自然保护地建设与监管，
加强工作
-/
def check_5f7d6001e15f_28 : Rule := ⟨"州、县人民政府", .strengthen, "自然保护地建设与监管"⟩
theorem rule_5f7d6001e15f_28 (e : Evidence) :
    review check_5f7d6001e15f_28 e = .missing ↔ gap check_5f7d6001e15f_28 e :=
  gap_iff check_5f7d6001e15f_28 e
example : tests check_5f7d6001e15f_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十五条（节选）　州、县人民政府应当加强适应气候变化领域技术创新的政策引导和资金支持。
加强工作
-/
def check_5f7d6001e15f_35 : Rule := ⟨"州、县人民政府", .strengthen, "适应气候变化领域技术创新的政策引导和资金支持"⟩
theorem rule_5f7d6001e15f_35 (e : Evidence) :
    review check_5f7d6001e15f_35 e = .missing ↔ gap check_5f7d6001e15f_35 e :=
  gap_iff check_5f7d6001e15f_35 e
example : tests check_5f7d6001e15f_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十四条（节选）　自治州、县人民政府应当加强网络空间治理，
加强工作
-/
def check_70dc30a3bc9b_14 : Rule := ⟨"自治州、县人民政府", .strengthen, "网络空间治理"⟩
theorem rule_70dc30a3bc9b_14 (e : Evidence) :
    review check_70dc30a3bc9b_14 e = .missing ↔ gap check_70dc30a3bc9b_14 e :=
  gap_iff check_70dc30a3bc9b_14 e
example : tests check_70dc30a3bc9b_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十条（节选）　自治州、县人民政府应当加强社会治理智能化建设，
加强工作
-/
def check_70dc30a3bc9b_20 : Rule := ⟨"自治州、县人民政府", .strengthen, "社会治理智能化建设"⟩
theorem rule_70dc30a3bc9b_20 (e : Evidence) :
    review check_70dc30a3bc9b_20 e = .missing ↔ gap check_70dc30a3bc9b_20 e :=
  gap_iff check_70dc30a3bc9b_20 e
example : tests check_70dc30a3bc9b_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十七条（节选）　县、乡（镇）人民政府应当组织开展矛盾纠纷排查，
组织开展活动
-/
def check_70dc30a3bc9b_27 : Rule := ⟨"县、乡（镇）人民政府", .organizeConduct, "矛盾纠纷排查"⟩
theorem rule_70dc30a3bc9b_27 (e : Evidence) :
    review check_70dc30a3bc9b_27 e = .missing ↔ gap check_70dc30a3bc9b_27 e :=
  gap_iff check_70dc30a3bc9b_27 e
example : tests check_70dc30a3bc9b_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十七条（节选）　自治州、县、乡（镇）人民政府应当加强新时代爱国主义教育，
加强工作
-/
def check_70dc30a3bc9b_37 : Rule := ⟨"自治州、县、乡（镇）人民政府", .strengthen, "新时代爱国主义教育"⟩
theorem rule_70dc30a3bc9b_37 (e : Evidence) :
    review check_70dc30a3bc9b_37 e = .missing ↔ gap check_70dc30a3bc9b_37 e :=
  gap_iff check_70dc30a3bc9b_37 e
example : tests check_70dc30a3bc9b_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
