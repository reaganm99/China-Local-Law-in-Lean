import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十四条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和有关工作机构应当加强立法宣传工作，
加强工作
-/
def check_2a8025cadf57_74 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和有关工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_2a8025cadf57_74 (e : Evidence) :
    review check_2a8025cadf57_74 e = .missing ↔ gap check_2a8025cadf57_74 e :=
  gap_iff check_2a8025cadf57_74 e
example : tests check_2a8025cadf57_74 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_00aef399f7f7_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_00aef399f7f7_3 (e : Evidence) :
    review check_00aef399f7f7_3 e = .missing ↔ gap check_00aef399f7f7_3 e :=
  gap_iff check_00aef399f7f7_3 e
example : tests check_00aef399f7f7_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强工业园区承接产业有序转移的综合配套能力建设，
加强工作
-/
def check_116f64bd05ae_31 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "工业园区承接产业有序转移的综合配套能力建设"⟩
theorem rule_116f64bd05ae_31 (e : Evidence) :
    review check_116f64bd05ae_31 e = .missing ↔ gap check_116f64bd05ae_31 e :=
  gap_iff check_116f64bd05ae_31 e
example : tests check_116f64bd05ae_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对排水与污水处理工作的领导，
加强工作
-/
def check_a17d194bf51c_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对排水与污水处理工作的领导"⟩
theorem rule_a17d194bf51c_3 (e : Evidence) :
    review check_a17d194bf51c_3 e = .missing ↔ gap check_a17d194bf51c_3 e :=
  gap_iff check_a17d194bf51c_3 e
example : tests check_a17d194bf51c_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织自然资源、农业农村、应急管理、水利、水文、气象等部门和单位，
组织活动
-/
def check_a3bfdf7b4694_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "自然资源、农业农村、应急管理、水利、水文、气象等部门和单位"⟩
theorem rule_a3bfdf7b4694_9 (e : Evidence) :
    review check_a3bfdf7b4694_9 e = .missing ↔ gap check_a3bfdf7b4694_9 e :=
  gap_iff check_a3bfdf7b4694_9 e
example : tests check_a3bfdf7b4694_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十五条（节选）　应急避难场所管理单位应当加强维护和管理，
加强工作
-/
def check_a3bfdf7b4694_35 : Rule := ⟨"应急避难场所管理单位", .strengthen, "维护和管理"⟩
theorem rule_a3bfdf7b4694_35 (e : Evidence) :
    review check_a3bfdf7b4694_35 e = .missing ↔ gap check_a3bfdf7b4694_35 e :=
  gap_iff check_a3bfdf7b4694_35 e
example : tests check_a3bfdf7b4694_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强村庄规划建设管理工作，
加强工作
-/
def check_598401ebae92_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "村庄规划建设管理工作"⟩
theorem rule_598401ebae92_4 (e : Evidence) :
    review check_598401ebae92_4 e = .missing ↔ gap check_598401ebae92_4 e :=
  gap_iff check_598401ebae92_4 e
example : tests check_598401ebae92_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十五条（节选）　村民委员会应当组织村民做好户用无害化卫生厕所改造。
组织活动
-/
def check_598401ebae92_45 : Rule := ⟨"村民委员会", .organize, "村民做好户用无害化卫生厕所改造"⟩
theorem rule_598401ebae92_45 (e : Evidence) :
    review check_598401ebae92_45 e = .missing ↔ gap check_598401ebae92_45 e :=
  gap_iff check_598401ebae92_45 e
example : tests check_598401ebae92_45 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强组织领导，
加强工作
-/
def check_00da94801d25_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "组织领导"⟩
theorem rule_00da94801d25_3 (e : Evidence) :
    review check_00da94801d25_3 e = .missing ↔ gap check_00da94801d25_3 e :=
  gap_iff check_00da94801d25_3 e
example : tests check_00da94801d25_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十条（节选）　各类学校应当组织开展生活垃圾分类教育和实践活动。
组织开展活动
-/
def check_00da94801d25_10 : Rule := ⟨"各类学校", .organizeConduct, "生活垃圾分类教育和实践活动"⟩
theorem rule_00da94801d25_10 (e : Evidence) :
    review check_00da94801d25_10 e = .missing ↔ gap check_00da94801d25_10 e :=
  gap_iff check_00da94801d25_10 e
example : tests check_00da94801d25_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十四条（节选）　生活垃圾分类投放管理责任人应当加强对生活垃圾分类知识的宣传和分类投放引导。
加强工作
-/
def check_00da94801d25_14 : Rule := ⟨"生活垃圾分类投放管理责任人", .strengthen, "对生活垃圾分类知识的宣传和分类投放引导"⟩
theorem rule_00da94801d25_14 (e : Evidence) :
    review check_00da94801d25_14 e = .missing ↔ gap check_00da94801d25_14 e :=
  gap_iff check_00da94801d25_14 e
example : tests check_00da94801d25_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第四条（节选）　市、郁南县人民政府应当加强对磨刀山遗址保护工作的领导，
加强工作
-/
def check_ff5339fdfd24_4 : Rule := ⟨"市、郁南县人民政府", .strengthen, "对磨刀山遗址保护工作的领导"⟩
theorem rule_ff5339fdfd24_4 (e : Evidence) :
    review check_ff5339fdfd24_4 e = .missing ↔ gap check_ff5339fdfd24_4 e :=
  gap_iff check_ff5339fdfd24_4 e
example : tests check_ff5339fdfd24_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十七条（节选）　磨刀山遗址保护管理机构应当加强日常巡查，
加强工作
-/
def check_ff5339fdfd24_17 : Rule := ⟨"磨刀山遗址保护管理机构", .strengthen, "日常巡查"⟩
theorem rule_ff5339fdfd24_17 (e : Evidence) :
    review check_ff5339fdfd24_17 e = .missing ↔ gap check_ff5339fdfd24_17 e :=
  gap_iff check_ff5339fdfd24_17 e
example : tests check_ff5339fdfd24_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
