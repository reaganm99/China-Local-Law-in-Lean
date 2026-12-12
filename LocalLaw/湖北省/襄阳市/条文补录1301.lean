import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十八条（节选）　禁止在农村随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_3b262f58a21a_18 : Rule := ⟨.direct, "", "", "在农村随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_3b262f58a21a_18 (e : Evidence) :
    review check_3b262f58a21a_18 e = .conflict ↔ conflictFacts check_3b262f58a21a_18 e :=
  conflict_iff check_3b262f58a21a_18 e
example : tests check_3b262f58a21a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第二十八条（节选）　施工单位不得将建筑垃圾交给个人或者未纳入运输企业管理名录的单位运输。
直接禁止行为
-/
def check_98cb4917326c_28 : Rule := ⟨.direct, "施工单位", "", "将建筑垃圾交给个人或者未纳入运输企业管理名录的单位运输"⟩
theorem rule_98cb4917326c_28 (e : Evidence) :
    review check_98cb4917326c_28 e = .conflict ↔ conflictFacts check_98cb4917326c_28 e :=
  conflict_iff check_98cb4917326c_28 e
example : tests check_98cb4917326c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十九条（节选）　禁止利用不符合农田灌溉水质标准的废水进行农业灌溉。
直接禁止行为
-/
def check_2abe3c5e78cf_19 : Rule := ⟨.direct, "", "", "利用不符合农田灌溉水质标准的废水进行农业灌溉"⟩
theorem rule_2abe3c5e78cf_19 (e : Evidence) :
    review check_2abe3c5e78cf_19 e = .conflict ↔ conflictFacts check_2abe3c5e78cf_19 e :=
  conflict_iff check_2abe3c5e78cf_19 e
example : tests check_2abe3c5e78cf_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十条（节选）　在限养区内，不得擅自新建、扩建养殖项目。
擅自行为限制
-/
def check_2abe3c5e78cf_20 : Rule := ⟨.unilateral, "在限养区内，", "擅自", "新建、扩建养殖项目"⟩
theorem rule_2abe3c5e78cf_20 (e : Evidence) :
    review check_2abe3c5e78cf_20 e = .conflict ↔ conflictFacts check_2abe3c5e78cf_20 e :=
  conflict_iff check_2abe3c5e78cf_20 e
example : tests check_2abe3c5e78cf_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十二条（节选）　船舶、港口、码头、装卸站和船舶修造厂不得直接向汉江流域水体排放污染物、废弃物。
直接禁止行为
-/
def check_2abe3c5e78cf_22 : Rule := ⟨.direct, "船舶、港口、码头、装卸站和船舶修造厂", "", "直接向汉江流域水体排放污染物、废弃物"⟩
theorem rule_2abe3c5e78cf_22 (e : Evidence) :
    review check_2abe3c5e78cf_22 e = .conflict ↔ conflictFacts check_2abe3c5e78cf_22 e :=
  conflict_iff check_2abe3c5e78cf_22 e
example : tests check_2abe3c5e78cf_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十三条（节选）　禁止在汉江干流、支流水上从事餐饮等污染水体的经营活动。
直接禁止行为
-/
def check_2abe3c5e78cf_23 : Rule := ⟨.direct, "", "", "在汉江干流、支流水上从事餐饮等污染水体的经营活动"⟩
theorem rule_2abe3c5e78cf_23 (e : Evidence) :
    review check_2abe3c5e78cf_23 e = .conflict ↔ conflictFacts check_2abe3c5e78cf_23 e :=
  conflict_iff check_2abe3c5e78cf_23 e
example : tests check_2abe3c5e78cf_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三十条（节选）　禁止在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品。
直接禁止行为
-/
def check_44290cc1c61a_30 : Rule := ⟨.direct, "", "", "在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品"⟩
theorem rule_44290cc1c61a_30 (e : Evidence) :
    review check_44290cc1c61a_30 e = .conflict ↔ conflictFacts check_44290cc1c61a_30 e :=
  conflict_iff check_44290cc1c61a_30 e
example : tests check_44290cc1c61a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
