import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第二十七条（节选）　市电力主管部门应当加强统筹协调，
加强工作
-/
def check_1b25e04c884f_27 : Rule := ⟨"市电力主管部门", .strengthen, "统筹协调"⟩
theorem rule_1b25e04c884f_27 (e : Evidence) :
    review check_1b25e04c884f_27 e = .missing ↔ gap check_1b25e04c884f_27 e :=
  gap_iff check_1b25e04c884f_27 e
example : tests check_1b25e04c884f_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会、镇人民代表大会应当加强对本行政区域优化营商环境工作的监督。
加强工作
-/
def check_1b25e04c884f_59 : Rule := ⟨"市人民代表大会及其常务委员会、镇人民代表大会", .strengthen, "对本行政区域优化营商环境工作的监督"⟩
theorem rule_1b25e04c884f_59 (e : Evidence) :
    review check_1b25e04c884f_59 e = .missing ↔ gap check_1b25e04c884f_59 e :=
  gap_iff check_1b25e04c884f_59 e
example : tests check_1b25e04c884f_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第三十三条（节选）　城市管理综合执法部门和交通运输部门应当加强户外广告设施和招牌的巡查，
加强工作
-/
def check_4e484efeb2e1_33 : Rule := ⟨"城市管理综合执法部门和交通运输部门", .strengthen, "户外广告设施和招牌的巡查"⟩
theorem rule_4e484efeb2e1_33 (e : Evidence) :
    review check_4e484efeb2e1_33 e = .missing ↔ gap check_4e484efeb2e1_33 e :=
  gap_iff check_4e484efeb2e1_33 e
example : tests check_4e484efeb2e1_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十三条（节选）　市生态环境部门应当加强排放挥发性有机物的共性工厂建设的统筹规划和监督管理。
加强工作
-/
def check_f323c20a92b8_23 : Rule := ⟨"市生态环境部门", .strengthen, "排放挥发性有机物的共性工厂建设的统筹规划和监督管理"⟩
theorem rule_f323c20a92b8_23 (e : Evidence) :
    review check_f323c20a92b8_23 e = .missing ↔ gap check_f323c20a92b8_23 e :=
  gap_iff check_f323c20a92b8_23 e
example : tests check_f323c20a92b8_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第四条（节选）　市人民政府应当加强对物业管理活动及其监督管理工作的组织和领导；
加强工作
-/
def check_0c0536d35958_4 : Rule := ⟨"市人民政府", .strengthen, "对物业管理活动及其监督管理工作的组织和领导"⟩
theorem rule_0c0536d35958_4 (e : Evidence) :
    review check_0c0536d35958_4 e = .missing ↔ gap check_0c0536d35958_4 e :=
  gap_iff check_0c0536d35958_4 e
example : tests check_0c0536d35958_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第三十六条（节选）　镇人民政府（街道办事处）及市住房城乡建设部门应当加强对物业管理委员会的指导和监督。
加强工作
-/
def check_0c0536d35958_36 : Rule := ⟨"镇人民政府（街道办事处）及市住房城乡建设部门", .strengthen, "对物业管理委员会的指导和监督"⟩
theorem rule_0c0536d35958_36 (e : Evidence) :
    review check_0c0536d35958_36 e = .missing ↔ gap check_0c0536d35958_36 e :=
  gap_iff check_0c0536d35958_36 e
example : tests check_0c0536d35958_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第八条（节选）　各类学校应当加强对饮用水源水质保护相关常识教育，
加强工作
-/
def check_9e981f3d65a4_8 : Rule := ⟨"各类学校", .strengthen, "对饮用水源水质保护相关常识教育"⟩
theorem rule_9e981f3d65a4_8 (e : Evidence) :
    review check_9e981f3d65a4_8 e = .missing ↔ gap check_9e981f3d65a4_8 e :=
  gap_iff check_9e981f3d65a4_8 e
example : tests check_9e981f3d65a4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
