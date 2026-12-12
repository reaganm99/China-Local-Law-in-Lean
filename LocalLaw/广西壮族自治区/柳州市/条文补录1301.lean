import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十五条（节选）　核心保护范围内的土地使用权不得实施整体转让用于商业地产开发。
直接禁止行为
-/
def check_9134ee6f3886_25 : Rule := ⟨.direct, "核心保护范围内的土地使用权", "", "实施整体转让用于商业地产开发"⟩
theorem rule_9134ee6f3886_25 (e : Evidence) :
    review check_9134ee6f3886_25 e = .conflict ↔ conflictFacts check_9134ee6f3886_25 e :=
  conflict_iff check_9134ee6f3886_25 e
example : tests check_9134ee6f3886_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十条（节选）　在柳江流域内航行、停泊和作业的船舶，不得违反法律、行政法规、规范、标准和交通运输部的规定向水体排放污染物。
直接禁止行为
-/
def check_ced97e37df00_30 : Rule := ⟨.direct, "在柳江流域内航行、停泊和作业的船舶，", "", "违反法律、行政法规、规范、标准和交通运输部的规定向水体排放污染物"⟩
theorem rule_ced97e37df00_30 (e : Evidence) :
    review check_ced97e37df00_30 e = .conflict ↔ conflictFacts check_ced97e37df00_30 e :=
  conflict_iff check_ced97e37df00_30 e
example : tests check_ced97e37df00_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十四条（节选）　在柳江流域生态环境保护范围内的饮用水水源保护区，禁止新种植轮伐期不足十年用材林。
直接禁止行为
-/
def check_ced97e37df00_34 : Rule := ⟨.direct, "在柳江流域生态环境保护范围内的饮用水水源保护区，", "", "新种植轮伐期不足十年用材林"⟩
theorem rule_ced97e37df00_34 (e : Evidence) :
    review check_ced97e37df00_34 e = .conflict ↔ conflictFacts check_ced97e37df00_34 e :=
  conflict_iff check_ced97e37df00_34 e
example : tests check_ced97e37df00_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十一条（节选）　禁止使用地笼、炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞。
直接禁止行为
-/
def check_ced97e37df00_41 : Rule := ⟨.direct, "", "", "使用地笼、炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_ced97e37df00_41 (e : Evidence) :
    review check_ced97e37df00_41 e = .conflict ↔ conflictFacts check_ced97e37df00_41 e :=
  conflict_iff check_ced97e37df00_41 e
example : tests check_ced97e37df00_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十六条（节选）　禁止在柳江干流以及汇入柳江干流大埔电站至红花电站河段支流的水体从事网箱养殖。
直接禁止行为
-/
def check_ced97e37df00_46 : Rule := ⟨.direct, "", "", "在柳江干流以及汇入柳江干流大埔电站至红花电站河段支流的水体从事网箱养殖"⟩
theorem rule_ced97e37df00_46 (e : Evidence) :
    review check_ced97e37df00_46 e = .conflict ↔ conflictFacts check_ced97e37df00_46 e :=
  conflict_iff check_ced97e37df00_46 e
example : tests check_ced97e37df00_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三条（节选）　本市地方性法规不得同宪法、法律、行政法规和自治区的地方性法规相抵触。
直接禁止行为
-/
def check_625dff11d637_3 : Rule := ⟨.direct, "本市地方性法规", "", "同宪法、法律、行政法规和自治区的地方性法规相抵触"⟩
theorem rule_625dff11d637_3 (e : Evidence) :
    review check_625dff11d637_3 e = .conflict ↔ conflictFacts check_625dff11d637_3 e :=
  conflict_iff check_625dff11d637_3 e
example : tests check_625dff11d637_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十八条（节选）　莲花山核心保护区内禁止新种速生桉树等人工速生丰产林。
直接禁止行为
-/
def check_eea38aadb2d2_18 : Rule := ⟨.direct, "莲花山核心保护区内", "", "新种速生桉树等人工速生丰产林"⟩
theorem rule_eea38aadb2d2_18 (e : Evidence) :
    review check_eea38aadb2d2_18 e = .conflict ↔ conflictFacts check_eea38aadb2d2_18 e :=
  conflict_iff check_eea38aadb2d2_18 e
example : tests check_eea38aadb2d2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
