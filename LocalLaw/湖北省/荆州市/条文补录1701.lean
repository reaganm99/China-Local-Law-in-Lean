import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十九条（节选）　市住房和城乡建设、林业、文物等部门应当加强古城园林绿化管理，
加强工作
-/
def check_be6abbd573cf_19 : Rule := ⟨"市住房和城乡建设、林业、文物等部门", .strengthen, "古城园林绿化管理"⟩
theorem rule_be6abbd573cf_19 (e : Evidence) :
    review check_be6abbd573cf_19 e = .missing ↔ gap check_be6abbd573cf_19 e :=
  gap_iff check_be6abbd573cf_19 e
example : tests check_be6abbd573cf_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第二十五条（节选）　新闻出版、文化广电等部门应当组织宣传文明行为规范和文明行为先进典型，
组织活动
-/
def check_de46115e1705_25 : Rule := ⟨"新闻出版、文化广电等部门", .organize, "宣传文明行为规范和文明行为先进典型"⟩
theorem rule_de46115e1705_25 (e : Evidence) :
    review check_de46115e1705_25 e = .missing ↔ gap check_de46115e1705_25 e :=
  gap_iff check_de46115e1705_25 e
example : tests check_de46115e1705_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十七条（节选）　市、区人民政府应当加强畜禽养殖监管，
加强工作
-/
def check_eec162da5149_27 : Rule := ⟨"市、区人民政府", .strengthen, "畜禽养殖监管"⟩
theorem rule_eec162da5149_27 (e : Evidence) :
    review check_eec162da5149_27 e = .missing ↔ gap check_eec162da5149_27 e :=
  gap_iff check_eec162da5149_27 e
example : tests check_eec162da5149_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十一条（节选）　市、区人民政府及其有关部门应当加强地下水监测和开采管理，
加强工作
-/
def check_eec162da5149_31 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "地下水监测和开采管理"⟩
theorem rule_eec162da5149_31 (e : Evidence) :
    review check_eec162da5149_31 e = .missing ↔ gap check_eec162da5149_31 e :=
  gap_iff check_eec162da5149_31 e
example : tests check_eec162da5149_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十四条（节选）　市、区人民政府自然资源和城乡建设主管部门应当加强沮漳河流域湿地保护与修复，
加强工作
-/
def check_eec162da5149_34 : Rule := ⟨"市、区人民政府自然资源和城乡建设主管部门", .strengthen, "沮漳河流域湿地保护与修复"⟩
theorem rule_eec162da5149_34 (e : Evidence) :
    review check_eec162da5149_34 e = .missing ↔ gap check_eec162da5149_34 e :=
  gap_iff check_eec162da5149_34 e
example : tests check_eec162da5149_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十条（节选）　市人民政府应当实施长湖重点水污染物排放总量削减和控制计划，
实施事项
-/
def check_da85bf6c716e_20 : Rule := ⟨"市人民政府", .implement, "长湖重点水污染物排放总量削减和控制计划"⟩
theorem rule_da85bf6c716e_20 (e : Evidence) :
    review check_da85bf6c716e_20 e = .missing ↔ gap check_da85bf6c716e_20 e :=
  gap_iff check_da85bf6c716e_20 e
example : tests check_da85bf6c716e_20 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
