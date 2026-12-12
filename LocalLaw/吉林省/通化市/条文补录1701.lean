import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第七条（节选）　市、县两级人民政府应当加强人参产业高质量发展的宣传。
加强工作
-/
def check_85df2b7f3237_7 : Rule := ⟨"市、县两级人民政府", .strengthen, "人参产业高质量发展的宣传"⟩
theorem rule_85df2b7f3237_7 (e : Evidence) :
    review check_85df2b7f3237_7 e = .missing ↔ gap check_85df2b7f3237_7 e :=
  gap_iff check_85df2b7f3237_7 e
example : tests check_85df2b7f3237_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十九条（节选）　人参生产企业应当加强职工生产技艺培训，
加强工作
-/
def check_85df2b7f3237_29 : Rule := ⟨"人参生产企业", .strengthen, "职工生产技艺培训"⟩
theorem rule_85df2b7f3237_29 (e : Evidence) :
    review check_85df2b7f3237_29 e = .missing ↔ gap check_85df2b7f3237_29 e :=
  gap_iff check_85df2b7f3237_29 e
example : tests check_85df2b7f3237_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十条（节选）　市、县两级人民政府及其有关部门应当加强物业管理相关政策和法律法规的宣传，
加强工作
-/
def check_60b93c32470a_10 : Rule := ⟨"市、县两级人民政府及其有关部门", .strengthen, "物业管理相关政策和法律法规的宣传"⟩
theorem rule_60b93c32470a_10 (e : Evidence) :
    review check_60b93c32470a_10 e = .missing ↔ gap check_60b93c32470a_10 e :=
  gap_iff check_60b93c32470a_10 e
example : tests check_60b93c32470a_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十二条（节选）　市、区人民政府应当组织自然资源、住房和城乡建设等部门，
组织活动
-/
def check_bd5c2bb2fe08_12 : Rule := ⟨"市、区人民政府", .organize, "自然资源、住房和城乡建设等部门"⟩
theorem rule_bd5c2bb2fe08_12 (e : Evidence) :
    review check_bd5c2bb2fe08_12 e = .missing ↔ gap check_bd5c2bb2fe08_12 e :=
  gap_iff check_bd5c2bb2fe08_12 e
example : tests check_bd5c2bb2fe08_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第八条（节选）　市、县两级人民政府应当加强城市市容和环境卫生知识和相关法律法规宣传，
加强工作
-/
def check_9af5cc345bba_8 : Rule := ⟨"市、县两级人民政府", .strengthen, "城市市容和环境卫生知识和相关法律法规宣传"⟩
theorem rule_9af5cc345bba_8 (e : Evidence) :
    review check_9af5cc345bba_8 e = .missing ↔ gap check_9af5cc345bba_8 e :=
  gap_iff check_9af5cc345bba_8 e
example : tests check_9af5cc345bba_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
