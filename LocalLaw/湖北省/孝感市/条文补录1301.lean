import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十九条（节选）　在镇（乡）、村庄规划区内进行农村村民住宅、企业、公共设施和公益事业建设，不得占用农用地；
直接禁止行为
-/
def check_1e8de67a4b4a_49 : Rule := ⟨.direct, "在镇（乡）、村庄规划区内进行农村村民住宅、企业、公共设施和公益事业建设，", "", "占用农用地"⟩
theorem rule_1e8de67a4b4a_49 (e : Evidence) :
    review check_1e8de67a4b4a_49 e = .conflict ↔ conflictFacts check_1e8de67a4b4a_49 e :=
  conflict_iff check_1e8de67a4b4a_49 e
example : tests check_1e8de67a4b4a_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十四条（节选）　禁止在建（构）筑物外墙、楼道、电梯和其他设施以及路面、线杆、树木等处涂写、刻画、喷涂或者张贴小广告。
直接禁止行为
-/
def check_43dd72750018_24 : Rule := ⟨.direct, "", "", "在建（构）筑物外墙、楼道、电梯和其他设施以及路面、线杆、树木等处涂写、刻画、喷涂或者张贴小广告"⟩
theorem rule_43dd72750018_24 (e : Evidence) :
    review check_43dd72750018_24 e = .conflict ↔ conflictFacts check_43dd72750018_24 e :=
  conflict_iff check_43dd72750018_24 e
example : tests check_43dd72750018_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第三十五条（节选）　禁止在城区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。
直接禁止行为
-/
def check_43dd72750018_35 : Rule := ⟨.direct, "", "", "在城区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜"⟩
theorem rule_43dd72750018_35 (e : Evidence) :
    review check_43dd72750018_35 e = .conflict ↔ conflictFacts check_43dd72750018_35 e :=
  conflict_iff check_43dd72750018_35 e
example : tests check_43dd72750018_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十三条（节选）　禁止机动车在人行道、绿地、消防通道和设有禁停标志的道路上停放。
直接禁止行为
-/
def check_43dd72750018_43 : Rule := ⟨.direct, "", "", "机动车在人行道、绿地、消防通道和设有禁停标志的道路上停放"⟩
theorem rule_43dd72750018_43 (e : Evidence) :
    review check_43dd72750018_43 e = .conflict ↔ conflictFacts check_43dd72750018_43 e :=
  conflict_iff check_43dd72750018_43 e
example : tests check_43dd72750018_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十七条（节选）　在禁燃区内，禁止销售、燃用高污染燃料。
直接禁止行为
-/
def check_43dd72750018_47 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_43dd72750018_47 (e : Evidence) :
    review check_43dd72750018_47 e = .conflict ↔ conflictFacts check_43dd72750018_47 e :=
  conflict_iff check_43dd72750018_47 e
example : tests check_43dd72750018_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十二条（节选）　禁止在行洪河道内种植阻碍行洪的林木和高秆作物；
直接禁止行为
-/
def check_8876d6ab3c17_12 : Rule := ⟨.direct, "", "", "在行洪河道内种植阻碍行洪的林木和高秆作物"⟩
theorem rule_8876d6ab3c17_12 (e : Evidence) :
    review check_8876d6ab3c17_12 e = .conflict ↔ conflictFacts check_8876d6ab3c17_12 e :=
  conflict_iff check_8876d6ab3c17_12 e
example : tests check_8876d6ab3c17_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十三条（节选）　禁止违法利用、占用府澴河流域水域岸线。
直接禁止行为
-/
def check_8876d6ab3c17_13 : Rule := ⟨.direct, "", "", "违法利用、占用府澴河流域水域岸线"⟩
theorem rule_8876d6ab3c17_13 (e : Evidence) :
    review check_8876d6ab3c17_13 e = .conflict ↔ conflictFacts check_8876d6ab3c17_13 e :=
  conflict_iff check_8876d6ab3c17_13 e
example : tests check_8876d6ab3c17_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十七条（节选）　禁止在禁渔区、禁渔期进行捕捞；
直接禁止行为
-/
def check_8876d6ab3c17_37 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_8876d6ab3c17_37 (e : Evidence) :
    review check_8876d6ab3c17_37 e = .conflict ↔ conflictFacts check_8876d6ab3c17_37 e :=
  conflict_iff check_8876d6ab3c17_37 e
example : tests check_8876d6ab3c17_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十一条（节选）　电动自行车废旧蓄电池按照固体废物依法管理，不得随意丢弃。
直接禁止行为
-/
def check_7637e0731276_11 : Rule := ⟨.direct, "电动自行车废旧蓄电池按照固体废物依法管理，", "", "随意丢弃"⟩
theorem rule_7637e0731276_11 (e : Evidence) :
    review check_7637e0731276_11 e = .conflict ↔ conflictFacts check_7637e0731276_11 e :=
  conflict_iff check_7637e0731276_11 e
example : tests check_7637e0731276_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十三条（节选）　禁止违反安全用电要求私拉电线和插座给电动自行车充电。
直接禁止行为
-/
def check_7637e0731276_23 : Rule := ⟨.direct, "", "", "违反安全用电要求私拉电线和插座给电动自行车充电"⟩
theorem rule_7637e0731276_23 (e : Evidence) :
    review check_7637e0731276_23 e = .conflict ↔ conflictFacts check_7637e0731276_23 e :=
  conflict_iff check_7637e0731276_23 e
example : tests check_7637e0731276_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
