import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十六条（节选）　屋顶、外走廊不得堆放杂物。
直接禁止行为
-/
def check_758078a36296_16 : Rule := ⟨.direct, "屋顶、外走廊", "", "堆放杂物"⟩
theorem rule_758078a36296_16 (e : Evidence) :
    review check_758078a36296_16 e = .conflict ↔ conflictFacts check_758078a36296_16 e :=
  conflict_iff check_758078a36296_16 e
example : tests check_758078a36296_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十四条（节选）　禁止在建筑物、设施以及树木上涂写、刻画。
直接禁止行为
-/
def check_758078a36296_24 : Rule := ⟨.direct, "", "", "在建筑物、设施以及树木上涂写、刻画"⟩
theorem rule_758078a36296_24 (e : Evidence) :
    review check_758078a36296_24 e = .conflict ↔ conflictFacts check_758078a36296_24 e :=
  conflict_iff check_758078a36296_24 e
example : tests check_758078a36296_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十五条（节选）　禁止破坏那曲冬虫夏草生长环境。
直接禁止行为
-/
def check_5972f075a288_15 : Rule := ⟨.direct, "", "", "破坏那曲冬虫夏草生长环境"⟩
theorem rule_5972f075a288_15 (e : Evidence) :
    review check_5972f075a288_15 e = .conflict ↔ conflictFacts check_5972f075a288_15 e :=
  conflict_iff check_5972f075a288_15 e
example : tests check_5972f075a288_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十七条（节选）　禁止无证采集那曲冬虫夏草。
直接禁止行为
-/
def check_5972f075a288_17 : Rule := ⟨.direct, "", "", "无证采集那曲冬虫夏草"⟩
theorem rule_5972f075a288_17 (e : Evidence) :
    review check_5972f075a288_17 e = .conflict ↔ conflictFacts check_5972f075a288_17 e :=
  conflict_iff check_5972f075a288_17 e
example : tests check_5972f075a288_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十五条（节选）　禁止在非那曲冬虫夏草及其产品的包装、宣传上使用与那曲冬虫夏草易产生误解和混淆的名称、地名或者标识以及可能误导消费者的文字或者图案标志。
直接禁止行为
-/
def check_5972f075a288_25 : Rule := ⟨.direct, "", "", "在非那曲冬虫夏草及其产品的包装、宣传上使用与那曲冬虫夏草易产生误解和混淆的名称、地名或者标识以及可能误导消费者的文字或者图案标志"⟩
theorem rule_5972f075a288_25 (e : Evidence) :
    review check_5972f075a288_25 e = .conflict ↔ conflictFacts check_5972f075a288_25 e :=
  conflict_iff check_5972f075a288_25 e
example : tests check_5972f075a288_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十五条（节选）　禁止擅自引进、释放或者丢弃外来物种。
擅自行为限制
-/
def check_fad54f77c27e_25 : Rule := ⟨.unilateral, "", "擅自", "引进、释放或者丢弃外来物种"⟩
theorem rule_fad54f77c27e_25 (e : Evidence) :
    review check_fad54f77c27e_25 e = .conflict ↔ conflictFacts check_fad54f77c27e_25 e :=
  conflict_iff check_fad54f77c27e_25 e
example : tests check_fad54f77c27e_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
