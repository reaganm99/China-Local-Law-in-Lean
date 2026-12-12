import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十条（节选）　禁止未依法取得排污许可证或者违反排污许可证规定排放水污染物。
直接禁止行为
-/
def check_eec162da5149_20 : Rule := ⟨.direct, "", "", "未依法取得排污许可证或者违反排污许可证规定排放水污染物"⟩
theorem rule_eec162da5149_20 (e : Evidence) :
    review check_eec162da5149_20 e = .conflict ↔ conflictFacts check_eec162da5149_20 e :=
  conflict_iff check_eec162da5149_20 e
example : tests check_eec162da5149_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十八条（节选）　禁止排放不符合国家和省规定标准的水产养殖尾水。
直接禁止行为
-/
def check_eec162da5149_28 : Rule := ⟨.direct, "", "", "排放不符合国家和省规定标准的水产养殖尾水"⟩
theorem rule_eec162da5149_28 (e : Evidence) :
    review check_eec162da5149_28 e = .conflict ↔ conflictFacts check_eec162da5149_28 e :=
  conflict_iff check_eec162da5149_28 e
example : tests check_eec162da5149_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十条（节选）　禁止在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品。
直接禁止行为
-/
def check_eec162da5149_30 : Rule := ⟨.direct, "", "", "在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品"⟩
theorem rule_eec162da5149_30 (e : Evidence) :
    review check_eec162da5149_30 e = .conflict ↔ conflictFacts check_eec162da5149_30 e :=
  conflict_iff check_eec162da5149_30 e
example : tests check_eec162da5149_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十三条（节选）　电动自行车废旧蓄电池不得随意丢弃。
直接禁止行为
-/
def check_158a42322335_13 : Rule := ⟨.direct, "电动自行车废旧蓄电池", "", "随意丢弃"⟩
theorem rule_158a42322335_13 (e : Evidence) :
    review check_158a42322335_13 e = .conflict ↔ conflictFacts check_158a42322335_13 e :=
  conflict_iff check_158a42322335_13 e
example : tests check_158a42322335_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第十五条（节选）　在长湖保护区内，禁止从事餐饮、住宿、摆摊、设点等经营活动。
直接禁止行为
-/
def check_da85bf6c716e_15 : Rule := ⟨.direct, "在长湖保护区内，", "", "从事餐饮、住宿、摆摊、设点等经营活动"⟩
theorem rule_da85bf6c716e_15 (e : Evidence) :
    review check_da85bf6c716e_15 e = .conflict ↔ conflictFacts check_da85bf6c716e_15 e :=
  conflict_iff check_da85bf6c716e_15 e
example : tests check_da85bf6c716e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第十六条（节选）　在长湖保护区和长湖主要入湖河道管理范围内，禁止填湖建房、填湖建造公园、填湖造地、围湖造田、筑坝拦汊和其他侵占或者分割河湖水面的行为。
直接禁止行为
-/
def check_da85bf6c716e_16 : Rule := ⟨.direct, "在长湖保护区和长湖主要入湖河道管理范围内，", "", "填湖建房、填湖建造公园、填湖造地、围湖造田、筑坝拦汊和其他侵占或者分割河湖水面的行为"⟩
theorem rule_da85bf6c716e_16 (e : Evidence) :
    review check_da85bf6c716e_16 e = .conflict ↔ conflictFacts check_da85bf6c716e_16 e :=
  conflict_iff check_da85bf6c716e_16 e
example : tests check_da85bf6c716e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第十七条（节选）　在长湖控制区和长湖主要入湖河道管理范围内，禁止建设可能对湖泊产生污染的项目和从事其他危害湖泊生态环境的活动。
直接禁止行为
-/
def check_da85bf6c716e_17 : Rule := ⟨.direct, "在长湖控制区和长湖主要入湖河道管理范围内，", "", "建设可能对湖泊产生污染的项目和从事其他危害湖泊生态环境的活动"⟩
theorem rule_da85bf6c716e_17 (e : Evidence) :
    review check_da85bf6c716e_17 e = .conflict ↔ conflictFacts check_da85bf6c716e_17 e :=
  conflict_iff check_da85bf6c716e_17 e
example : tests check_da85bf6c716e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十二条（节选）　在长湖保护区内，禁止新建排污口；
直接禁止行为
-/
def check_da85bf6c716e_22 : Rule := ⟨.direct, "在长湖保护区内，", "", "新建排污口"⟩
theorem rule_da85bf6c716e_22 (e : Evidence) :
    review check_da85bf6c716e_22 e = .conflict ↔ conflictFacts check_da85bf6c716e_22 e :=
  conflict_iff check_da85bf6c716e_22 e
example : tests check_da85bf6c716e_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
