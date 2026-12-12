import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十四条（节选）　鼓励因地制宜利用地下空间建设公共停车场，但不得影响地上设施的使用功能和安全。
直接禁止行为
-/
def check_be880f346a46_14 : Rule := ⟨.direct, "鼓励因地制宜利用地下空间建设公共停车场，但", "", "影响地上设施的使用功能和安全"⟩
theorem rule_be880f346a46_14 (e : Evidence) :
    review check_be880f346a46_14 e = .conflict ↔ conflictFacts check_be880f346a46_14 e :=
  conflict_iff check_be880f346a46_14 e
example : tests check_be880f346a46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第九条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_c4b1c1c3b9c8_9 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_c4b1c1c3b9c8_9 (e : Evidence) :
    review check_c4b1c1c3b9c8_9 e = .conflict ↔ conflictFacts check_c4b1c1c3b9c8_9 e :=
  conflict_iff check_c4b1c1c3b9c8_9 e
example : tests check_c4b1c1c3b9c8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第十三条（节选）　禁止在饮用水水源保护区周边及上游水区域批准建设垃圾填埋场、医疗废弃物处理厂以及有排污水设施的化工项目等。
直接禁止行为
-/
def check_c4b1c1c3b9c8_13 : Rule := ⟨.direct, "", "", "在饮用水水源保护区周边及上游水区域批准建设垃圾填埋场、医疗废弃物处理厂以及有排污水设施的化工项目等"⟩
theorem rule_c4b1c1c3b9c8_13 (e : Evidence) :
    review check_c4b1c1c3b9c8_13 e = .conflict ↔ conflictFacts check_c4b1c1c3b9c8_13 e :=
  conflict_iff check_c4b1c1c3b9c8_13 e
example : tests check_c4b1c1c3b9c8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十二条（节选）　禁止生产或者使用有毒有害物质的单位将生产设施与城乡公共供水管道连接。
直接禁止行为
-/
def check_c4b1c1c3b9c8_22 : Rule := ⟨.direct, "", "", "生产或者使用有毒有害物质的单位将生产设施与城乡公共供水管道连接"⟩
theorem rule_c4b1c1c3b9c8_22 (e : Evidence) :
    review check_c4b1c1c3b9c8_22 e = .conflict ↔ conflictFacts check_c4b1c1c3b9c8_22 e :=
  conflict_iff check_c4b1c1c3b9c8_22 e
example : tests check_c4b1c1c3b9c8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十四条（节选）　禁止未依法取得排污许可证或者违反排污许可证规定排放水污染物。
直接禁止行为
-/
def check_0c516cd0c8c6_14 : Rule := ⟨.direct, "", "", "未依法取得排污许可证或者违反排污许可证规定排放水污染物"⟩
theorem rule_0c516cd0c8c6_14 (e : Evidence) :
    review check_0c516cd0c8c6_14 e = .conflict ↔ conflictFacts check_0c516cd0c8c6_14 e :=
  conflict_iff check_0c516cd0c8c6_14 e
example : tests check_0c516cd0c8c6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
