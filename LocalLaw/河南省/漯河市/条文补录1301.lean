import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第十二条（节选）　运营企业不得转让、出租或者以承包、抵押、出借等方式变相转让、出租城市公共汽电车运营线路。
直接禁止行为
-/
def check_897f0c3823e0_12 : Rule := ⟨.direct, "运营企业", "", "转让、出租或者以承包、抵押、出借等方式变相转让、出租城市公共汽电车运营线路"⟩
theorem rule_897f0c3823e0_12 (e : Evidence) :
    review check_897f0c3823e0_12 e = .conflict ↔ conflictFacts check_897f0c3823e0_12 e :=
  conflict_iff check_897f0c3823e0_12 e
example : tests check_897f0c3823e0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十三条（节选）　在城市建成区内禁止饲养家禽家畜；
直接禁止行为
-/
def check_b10c271d7b12_33 : Rule := ⟨.direct, "在城市建成区内", "", "饲养家禽家畜"⟩
theorem rule_b10c271d7b12_33 (e : Evidence) :
    review check_b10c271d7b12_33 e = .conflict ↔ conflictFacts check_b10c271d7b12_33 e :=
  conflict_iff check_b10c271d7b12_33 e
example : tests check_b10c271d7b12_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十二条（节选）　禁止垃圾分类投放后混合收集、运输和处理。
直接禁止行为
-/
def check_7c1199979800_22 : Rule := ⟨.direct, "", "", "垃圾分类投放后混合收集、运输和处理"⟩
theorem rule_7c1199979800_22 (e : Evidence) :
    review check_7c1199979800_22 e = .conflict ↔ conflictFacts check_7c1199979800_22 e :=
  conflict_iff check_7c1199979800_22 e
example : tests check_7c1199979800_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第八条（节选）　禁止销售、燃用不符合质量标准的散煤。
直接禁止行为
-/
def check_d1ab598c05ba_8 : Rule := ⟨.direct, "", "", "销售、燃用不符合质量标准的散煤"⟩
theorem rule_d1ab598c05ba_8 (e : Evidence) :
    review check_d1ab598c05ba_8 e = .conflict ↔ conflictFacts check_d1ab598c05ba_8 e :=
  conflict_iff check_d1ab598c05ba_8 e
example : tests check_d1ab598c05ba_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十一条（节选）　禁止破坏、拆除、篡改、屏蔽、伪造在用重型汽车和非道路移动机械排放控制系统。
直接禁止行为
-/
def check_d63706766b0d_11 : Rule := ⟨.direct, "", "", "破坏、拆除、篡改、屏蔽、伪造在用重型汽车和非道路移动机械排放控制系统"⟩
theorem rule_d63706766b0d_11 (e : Evidence) :
    review check_d63706766b0d_11 e = .conflict ↔ conflictFacts check_d63706766b0d_11 e :=
  conflict_iff check_d63706766b0d_11 e
example : tests check_d63706766b0d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第六条（节选）　电动自行车注册登记、安装号牌不得收取费用。
直接禁止行为
-/
def check_ba19949f90c4_6 : Rule := ⟨.direct, "电动自行车注册登记、安装号牌", "", "收取费用"⟩
theorem rule_ba19949f90c4_6 (e : Evidence) :
    review check_ba19949f90c4_6 e = .conflict ↔ conflictFacts check_ba19949f90c4_6 e :=
  conflict_iff check_ba19949f90c4_6 e
example : tests check_ba19949f90c4_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十二条（节选）　禁止驾驶拼装、改装或者加装妨碍交通安全装置的电动自行车上道路行驶。
直接禁止行为
-/
def check_ba19949f90c4_12 : Rule := ⟨.direct, "", "", "驾驶拼装、改装或者加装妨碍交通安全装置的电动自行车上道路行驶"⟩
theorem rule_ba19949f90c4_12 (e : Evidence) :
    review check_ba19949f90c4_12 e = .conflict ↔ conflictFacts check_ba19949f90c4_12 e :=
  conflict_iff check_ba19949f90c4_12 e
example : tests check_ba19949f90c4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十四条（节选）　禁止向各类水体和干涸河道、坑塘、沟渠等倾倒、丢弃、堆放生活垃圾、农作物秸秆等废弃物。
直接禁止行为
-/
def check_eef22d6a95b2_14 : Rule := ⟨.direct, "", "", "向各类水体和干涸河道、坑塘、沟渠等倾倒、丢弃、堆放生活垃圾、农作物秸秆等废弃物"⟩
theorem rule_eef22d6a95b2_14 (e : Evidence) :
    review check_eef22d6a95b2_14 e = .conflict ↔ conflictFacts check_eef22d6a95b2_14 e :=
  conflict_iff check_eef22d6a95b2_14 e
example : tests check_eef22d6a95b2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
