import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第五条（节选）　重点管理区内不得饲养禁养犬只。
直接禁止行为
-/
def check_f16a70cecd1a_5 : Rule := ⟨.direct, "重点管理区内", "", "饲养禁养犬只"⟩
theorem rule_f16a70cecd1a_5 (e : Evidence) :
    review check_f16a70cecd1a_5 e = .conflict ↔ conflictFacts check_f16a70cecd1a_5 e :=
  conflict_iff check_f16a70cecd1a_5 e
example : tests check_f16a70cecd1a_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十条（节选）　禁止随意弃置犬只尸体。
直接禁止行为
-/
def check_f16a70cecd1a_30 : Rule := ⟨.direct, "", "", "随意弃置犬只尸体"⟩
theorem rule_f16a70cecd1a_30 (e : Evidence) :
    review check_f16a70cecd1a_30 e = .conflict ↔ conflictFacts check_f16a70cecd1a_30 e :=
  conflict_iff check_f16a70cecd1a_30 e
example : tests check_f16a70cecd1a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十四条（节选）　禁止在住宅用房设立犬只诊疗与经营场所。
直接禁止行为
-/
def check_f16a70cecd1a_34 : Rule := ⟨.direct, "", "", "在住宅用房设立犬只诊疗与经营场所"⟩
theorem rule_f16a70cecd1a_34 (e : Evidence) :
    review check_f16a70cecd1a_34 e = .conflict ↔ conflictFacts check_f16a70cecd1a_34 e :=
  conflict_iff check_f16a70cecd1a_34 e
example : tests check_f16a70cecd1a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十条（节选）　二类历史建筑，不得改变历史建筑的外部造型、饰面材料、色彩和反映时代特点的标语。
直接禁止行为
-/
def check_08d775fd3901_20 : Rule := ⟨.direct, "二类历史建筑，", "", "改变历史建筑的外部造型、饰面材料、色彩和反映时代特点的标语"⟩
theorem rule_08d775fd3901_20 (e : Evidence) :
    review check_08d775fd3901_20 e = .conflict ↔ conflictFacts check_08d775fd3901_20 e :=
  conflict_iff check_08d775fd3901_20 e
example : tests check_08d775fd3901_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十条（节选）　历史建筑保护范围内，不得擅自进行新建、扩建、改建活动。
擅自行为限制
-/
def check_08d775fd3901_30 : Rule := ⟨.unilateral, "历史建筑保护范围内，", "擅自", "进行新建、扩建、改建活动"⟩
theorem rule_08d775fd3901_30 (e : Evidence) :
    review check_08d775fd3901_30 e = .conflict ↔ conflictFacts check_08d775fd3901_30 e :=
  conflict_iff check_08d775fd3901_30 e
example : tests check_08d775fd3901_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十七条（节选）　在历史文化遗址保护范围内进行的各类活动，不得危害历史文化遗址的安全和破坏风貌的完整性。
直接禁止行为
-/
def check_c2bddb678f07_17 : Rule := ⟨.direct, "在历史文化遗址保护范围内进行的各类活动，", "", "危害历史文化遗址的安全和破坏风貌的完整性"⟩
theorem rule_c2bddb678f07_17 (e : Evidence) :
    review check_c2bddb678f07_17 e = .conflict ↔ conflictFacts check_c2bddb678f07_17 e :=
  conflict_iff check_c2bddb678f07_17 e
example : tests check_c2bddb678f07_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十八条（节选）　禁止向水体排放、倾倒工业废渣、城乡垃圾和其他废弃物。
直接禁止行为
-/
def check_958467b713fd_28 : Rule := ⟨.direct, "", "", "向水体排放、倾倒工业废渣、城乡垃圾和其他废弃物"⟩
theorem rule_958467b713fd_28 (e : Evidence) :
    review check_958467b713fd_28 e = .conflict ↔ conflictFacts check_958467b713fd_28 e :=
  conflict_iff check_958467b713fd_28 e
example : tests check_958467b713fd_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十九条（节选）　禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。
直接禁止行为
-/
def check_958467b713fd_29 : Rule := ⟨.direct, "", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、或者不正常运行水污染防治设施等逃避监管的方式排放水污染物"⟩
theorem rule_958467b713fd_29 (e : Evidence) :
    review check_958467b713fd_29 e = .conflict ↔ conflictFacts check_958467b713fd_29 e :=
  conflict_iff check_958467b713fd_29 e
example : tests check_958467b713fd_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十七条（节选）　禁止向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_958467b713fd_37 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_958467b713fd_37 (e : Evidence) :
    review check_958467b713fd_37 e = .conflict ↔ conflictFacts check_958467b713fd_37 e :=
  conflict_iff check_958467b713fd_37 e
example : tests check_958467b713fd_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
