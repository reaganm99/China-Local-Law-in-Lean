import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二十六条（节选）　禁止在公园绿地的纪念性区域或者在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动。
直接禁止行为
-/
def check_556298360920_26 : Rule := ⟨.direct, "", "", "在公园绿地的纪念性区域或者在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动"⟩
theorem rule_556298360920_26 (e : Evidence) :
    review check_556298360920_26 e = .conflict ↔ conflictFacts check_556298360920_26 e :=
  conflict_iff check_556298360920_26 e
example : tests check_556298360920_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十二条（节选）　禁止将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾投放。
直接禁止行为
-/
def check_adb7afb56c52_12 : Rule := ⟨.direct, "", "", "将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾投放"⟩
theorem rule_adb7afb56c52_12 (e : Evidence) :
    review check_adb7afb56c52_12 e = .conflict ↔ conflictFacts check_adb7afb56c52_12 e :=
  conflict_iff check_adb7afb56c52_12 e
example : tests check_adb7afb56c52_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第三十条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_d72094e7abe1_30 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_d72094e7abe1_30 (e : Evidence) :
    review check_d72094e7abe1_30 e = .conflict ↔ conflictFacts check_d72094e7abe1_30 e :=
  conflict_iff check_d72094e7abe1_30 e
example : tests check_d72094e7abe1_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第六条（节选）　禁养区内禁止从事水产养殖活动。
直接禁止行为
-/
def check_9c88f3b46281_6 : Rule := ⟨.direct, "禁养区内", "", "从事水产养殖活动"⟩
theorem rule_9c88f3b46281_6 (e : Evidence) :
    review check_9c88f3b46281_6 e = .conflict ↔ conflictFacts check_9c88f3b46281_6 e :=
  conflict_iff check_9c88f3b46281_6 e
example : tests check_9c88f3b46281_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十六条（节选）　禁止将含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下。
直接禁止行为
-/
def check_324fa73f4996_16 : Rule := ⟨.direct, "", "", "将含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下"⟩
theorem rule_324fa73f4996_16 (e : Evidence) :
    review check_324fa73f4996_16 e = .conflict ↔ conflictFacts check_324fa73f4996_16 e :=
  conflict_iff check_324fa73f4996_16 e
example : tests check_324fa73f4996_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第八条（节选）　禁养区内禁止从事畜禽养殖业。
直接禁止行为
-/
def check_7819ce498627_8 : Rule := ⟨.direct, "禁养区内", "", "从事畜禽养殖业"⟩
theorem rule_7819ce498627_8 (e : Evidence) :
    review check_7819ce498627_8 e = .conflict ↔ conflictFacts check_7819ce498627_8 e :=
  conflict_iff check_7819ce498627_8 e
example : tests check_7819ce498627_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
