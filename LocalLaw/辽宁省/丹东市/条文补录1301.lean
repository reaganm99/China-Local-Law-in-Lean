import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第五条（节选）　本市地方性法规不得与宪法、法律、行政法规、本省的地方性法规相抵触。
直接禁止行为
-/
def check_ceb1fe453721_5 : Rule := ⟨.direct, "本市地方性法规", "", "与宪法、法律、行政法规、本省的地方性法规相抵触"⟩
theorem rule_ceb1fe453721_5 (e : Evidence) :
    review check_ceb1fe453721_5 e = .conflict ↔ conflictFacts check_ceb1fe453721_5 e :=
  conflict_iff check_ceb1fe453721_5 e
example : tests check_ceb1fe453721_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二十条（节选）　禁止将已分类的垃圾混合投放、混合收集、混合运输和混合处置。
直接禁止行为
-/
def check_78f27b9850b9_20 : Rule := ⟨.direct, "", "", "将已分类的垃圾混合投放、混合收集、混合运输和混合处置"⟩
theorem rule_78f27b9850b9_20 (e : Evidence) :
    review check_78f27b9850b9_20 e = .conflict ↔ conflictFacts check_78f27b9850b9_20 e :=
  conflict_iff check_78f27b9850b9_20 e
example : tests check_78f27b9850b9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十条（节选）　城市绿地实行严格控制管理，不得擅自改变用途。
擅自行为限制
-/
def check_afed4ad3c930_40 : Rule := ⟨.unilateral, "城市绿地实行严格控制管理，", "擅自", "改变用途"⟩
theorem rule_afed4ad3c930_40 (e : Evidence) :
    review check_afed4ad3c930_40 e = .conflict ↔ conflictFacts check_afed4ad3c930_40 e :=
  conflict_iff check_afed4ad3c930_40 e
example : tests check_afed4ad3c930_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三十六条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_428261599381_36 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_428261599381_36 (e : Evidence) :
    review check_428261599381_36 e = .conflict ↔ conflictFacts check_428261599381_36 e :=
  conflict_iff check_428261599381_36 e
example : tests check_428261599381_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十八条（节选）　污水管网覆盖的区域，不得新设置入河排污口。
直接禁止行为
-/
def check_094012389146_28 : Rule := ⟨.direct, "污水管网覆盖的区域，", "", "新设置入河排污口"⟩
theorem rule_094012389146_28 (e : Evidence) :
    review check_094012389146_28 e = .conflict ↔ conflictFacts check_094012389146_28 e :=
  conflict_iff check_094012389146_28 e
example : tests check_094012389146_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十一条（节选）　城市建设不得擅自填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤。
擅自行为限制
-/
def check_094012389146_31 : Rule := ⟨.unilateral, "城市建设", "擅自", "填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤"⟩
theorem rule_094012389146_31 (e : Evidence) :
    review check_094012389146_31 e = .conflict ↔ conflictFacts check_094012389146_31 e :=
  conflict_iff check_094012389146_31 e
example : tests check_094012389146_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十九条（节选）　河道采砂许可期限不得超出河道采砂权出让期限。
直接禁止行为
-/
def check_094012389146_39 : Rule := ⟨.direct, "河道采砂许可期限", "", "超出河道采砂权出让期限"⟩
theorem rule_094012389146_39 (e : Evidence) :
    review check_094012389146_39 e = .conflict ↔ conflictFacts check_094012389146_39 e :=
  conflict_iff check_094012389146_39 e
example : tests check_094012389146_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十六条（节选）　自然保护区的核心区和缓冲区内的海域，禁止任何改变海域自然属性的开发利用。
直接禁止行为
-/
def check_402e035083e1_16 : Rule := ⟨.direct, "自然保护区的核心区和缓冲区内的海域，", "", "任何改变海域自然属性的开发利用"⟩
theorem rule_402e035083e1_16 (e : Evidence) :
    review check_402e035083e1_16 e = .conflict ↔ conflictFacts check_402e035083e1_16 e :=
  conflict_iff check_402e035083e1_16 e
example : tests check_402e035083e1_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
