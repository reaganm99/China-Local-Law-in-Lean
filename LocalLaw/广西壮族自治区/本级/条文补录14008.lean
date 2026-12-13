import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当实施全国统一的市场准入和市场监管制度，
实施事项
-/
def check_1d5c2d7c2c8b_35 : Rule := ⟨"县级以上人民政府及其有关部门", .implement, "全国统一的市场准入和市场监管制度"⟩
theorem rule_1d5c2d7c2c8b_35 (e : Evidence) :
    review check_1d5c2d7c2c8b_35 e = .missing ↔ gap check_1d5c2d7c2c8b_35 e :=
  gap_iff check_1d5c2d7c2c8b_35 e
example : tests check_1d5c2d7c2c8b_35 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十二条（节选）　各级人民政府应当加强农业和农村节能工作，
加强工作
-/
def check_42a2ead5104d_22 : Rule := ⟨"各级人民政府", .strengthen, "农业和农村节能工作"⟩
theorem rule_42a2ead5104d_22 (e : Evidence) :
    review check_42a2ead5104d_22 e = .missing ↔ gap check_42a2ead5104d_22 e :=
  gap_iff check_42a2ead5104d_22 e
example : tests check_42a2ead5104d_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十八条（节选）　县级以上人民政府及其有关主管部门应当加强饮用水水源保护区以及备用水源地的管理，
加强工作
-/
def check_bb557d6e4999_18 : Rule := ⟨"县级以上人民政府及其有关主管部门", .strengthen, "饮用水水源保护区以及备用水源地的管理"⟩
theorem rule_bb557d6e4999_18 (e : Evidence) :
    review check_bb557d6e4999_18 e = .missing ↔ gap check_bb557d6e4999_18 e :=
  gap_iff check_bb557d6e4999_18 e
example : tests check_bb557d6e4999_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第五条（节选）　供电企业应当加强供电管理和用电检查，
加强工作
-/
def check_e38e2c5daf31_5 : Rule := ⟨"供电企业", .strengthen, "供电管理和用电检查"⟩
theorem rule_e38e2c5daf31_5 (e : Evidence) :
    review check_e38e2c5daf31_5 e = .missing ↔ gap check_e38e2c5daf31_5 e :=
  gap_iff check_e38e2c5daf31_5 e
example : tests check_e38e2c5daf31_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
