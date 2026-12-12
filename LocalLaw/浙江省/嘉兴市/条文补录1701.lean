import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十五条（节选）　教育、卫生健康、体育等部门应当加强儿童生长发育监测与评价；
加强工作
-/
def check_7c267787f2b9_15 : Rule := ⟨"教育、卫生健康、体育等部门", .strengthen, "儿童生长发育监测与评价"⟩
theorem rule_7c267787f2b9_15 (e : Evidence) :
    review check_7c267787f2b9_15 e = .missing ↔ gap check_7c267787f2b9_15 e :=
  gap_iff check_7c267787f2b9_15 e
example : tests check_7c267787f2b9_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十六条（节选）　网信、公安等部门应当加强网络环境保护，
加强工作
-/
def check_7c267787f2b9_26 : Rule := ⟨"网信、公安等部门", .strengthen, "网络环境保护"⟩
theorem rule_7c267787f2b9_26 (e : Evidence) :
    review check_7c267787f2b9_26 e = .missing ↔ gap check_7c267787f2b9_26 e :=
  gap_iff check_7c267787f2b9_26 e
example : tests check_7c267787f2b9_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十七条（节选）　教育、应急管理等部门应当加强儿童防灾减灾安全教育，
加强工作
-/
def check_7c267787f2b9_27 : Rule := ⟨"教育、应急管理等部门", .strengthen, "儿童防灾减灾安全教育"⟩
theorem rule_7c267787f2b9_27 (e : Evidence) :
    review check_7c267787f2b9_27 e = .missing ↔ gap check_7c267787f2b9_27 e :=
  gap_iff check_7c267787f2b9_27 e
example : tests check_7c267787f2b9_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第六条（节选）　市、县（市）文化主管部门应当组织编制公共文化设施专项规划，
组织活动
-/
def check_261dd8764af0_6 : Rule := ⟨"市、县（市）文化主管部门", .organize, "编制公共文化设施专项规划"⟩
theorem rule_261dd8764af0_6 (e : Evidence) :
    review check_261dd8764af0_6 e = .missing ↔ gap check_261dd8764af0_6 e :=
  gap_iff check_261dd8764af0_6 e
example : tests check_261dd8764af0_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强对公共设施资源的整合，
加强工作
-/
def check_261dd8764af0_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对公共设施资源的整合"⟩
theorem rule_261dd8764af0_9 (e : Evidence) :
    review check_261dd8764af0_9 e = .missing ↔ gap check_261dd8764af0_9 e :=
  gap_iff check_261dd8764af0_9 e
example : tests check_261dd8764af0_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强科创金融促进工作，
加强工作
-/
def check_5af9795e48ed_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "科创金融促进工作"⟩
theorem rule_5af9795e48ed_4 (e : Evidence) :
    review check_5af9795e48ed_4 e = .missing ↔ gap check_5af9795e48ed_4 e :=
  gap_iff check_5af9795e48ed_4 e
example : tests check_5af9795e48ed_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强政府、国有企业投资科创类引导基金的统筹管理，
加强工作
-/
def check_5af9795e48ed_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "政府、国有企业投资科创类引导基金的统筹管理"⟩
theorem rule_5af9795e48ed_5 (e : Evidence) :
    review check_5af9795e48ed_5 e = .missing ↔ gap check_5af9795e48ed_5 e :=
  gap_iff check_5af9795e48ed_5 e
example : tests check_5af9795e48ed_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织编制秸秆综合利用规划，
组织活动
-/
def check_29dd184984ab_11 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制秸秆综合利用规划"⟩
theorem rule_29dd184984ab_11 (e : Evidence) :
    review check_29dd184984ab_11 e = .missing ↔ gap check_29dd184984ab_11 e :=
  gap_iff check_29dd184984ab_11 e
example : tests check_29dd184984ab_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织编制综合查一次场景清单。
组织活动
-/
def check_67aa02b4bbb1_7 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制综合查一次场景清单"⟩
theorem rule_67aa02b4bbb1_7 (e : Evidence) :
    review check_67aa02b4bbb1_7 e = .missing ↔ gap check_67aa02b4bbb1_7 e :=
  gap_iff check_67aa02b4bbb1_7 e
example : tests check_67aa02b4bbb1_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十三条（节选）　嘉善县人民政府应当加强长三角生态绿色一体化发展示范区生态环境综合治理区域协作，
加强工作
-/
def check_91d68ef1e1d6_13 : Rule := ⟨"嘉善县人民政府", .strengthen, "长三角生态绿色一体化发展示范区生态环境综合治理区域协作"⟩
theorem rule_91d68ef1e1d6_13 (e : Evidence) :
    review check_91d68ef1e1d6_13 e = .missing ↔ gap check_91d68ef1e1d6_13 e :=
  gap_iff check_91d68ef1e1d6_13 e
example : tests check_91d68ef1e1d6_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
