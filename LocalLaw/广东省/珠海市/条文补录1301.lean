import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第四十六条（节选）　地下管线建设单位和产权、管理单位查阅本单位移交的地下管线工程档案，市城市建设档案管理机构不得收取查询费用。
直接禁止行为
-/
def check_e5f1db6603dc_46 : Rule := ⟨.direct, "地下管线建设单位和产权、管理单位查阅本单位移交的地下管线工程档案，市城市建设档案管理机构", "", "收取查询费用"⟩
theorem rule_e5f1db6603dc_46 (e : Evidence) :
    review check_e5f1db6603dc_46 e = .conflict ↔ conflictFacts check_e5f1db6603dc_46 e :=
  conflict_iff check_e5f1db6603dc_46 e
example : tests check_e5f1db6603dc_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第三条（节选）　律师依法执业受法律保护，任何单位和个人不得干涉、阻挠。
直接禁止行为
-/
def check_13467acd212a_3 : Rule := ⟨.direct, "律师依法执业受法律保护，任何单位和个人", "", "干涉、阻挠"⟩
theorem rule_13467acd212a_3 (e : Evidence) :
    review check_13467acd212a_3 e = .conflict ↔ conflictFacts check_13467acd212a_3 e :=
  conflict_iff check_13467acd212a_3 e
example : tests check_13467acd212a_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第十六条（节选）　本市禁燃区内的服务项目不得使用煤、重油或者柴禾做燃料。
直接禁止行为
-/
def check_6fe909cd165b_16 : Rule := ⟨.direct, "本市禁燃区内的服务项目", "", "使用煤、重油或者柴禾做燃料"⟩
theorem rule_6fe909cd165b_16 (e : Evidence) :
    review check_6fe909cd165b_16 e = .conflict ↔ conflictFacts check_6fe909cd165b_16 e :=
  conflict_iff check_6fe909cd165b_16 e
example : tests check_6fe909cd165b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第五条（节选）　任何船舶不得超载、跨航区运输货物或者旅客。
直接禁止行为
-/
def check_3c4dcfe661fa_5 : Rule := ⟨.direct, "任何船舶", "", "超载、跨航区运输货物或者旅客"⟩
theorem rule_3c4dcfe661fa_5 (e : Evidence) :
    review check_3c4dcfe661fa_5 e = .conflict ↔ conflictFacts check_3c4dcfe661fa_5 e :=
  conflict_iff check_3c4dcfe661fa_5 e
example : tests check_3c4dcfe661fa_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二十四条（节选）　禁止在航道、港池、调头区、警戒区、禁航区、锚地、推荐航线内从事放网、养殖、种植、垂钓和渔货交易等有碍航行安全的活动。
直接禁止行为
-/
def check_3c4dcfe661fa_24 : Rule := ⟨.direct, "", "", "在航道、港池、调头区、警戒区、禁航区、锚地、推荐航线内从事放网、养殖、种植、垂钓和渔货交易等有碍航行安全的活动"⟩
theorem rule_3c4dcfe661fa_24 (e : Evidence) :
    review check_3c4dcfe661fa_24 e = .conflict ↔ conflictFacts check_3c4dcfe661fa_24 e :=
  conflict_iff check_3c4dcfe661fa_24 e
example : tests check_3c4dcfe661fa_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第三十四条（节选）　任何单位和个人有保护港口环境和设施的义务，禁止破坏港口环境和设施。
直接禁止行为
-/
def check_4ad8bd349c7e_34 : Rule := ⟨.direct, "任何单位和个人有保护港口环境和设施的义务，", "", "破坏港口环境和设施"⟩
theorem rule_4ad8bd349c7e_34 (e : Evidence) :
    review check_4ad8bd349c7e_34 e = .conflict ↔ conflictFacts check_4ad8bd349c7e_34 e :=
  conflict_iff check_4ad8bd349c7e_34 e
example : tests check_4ad8bd349c7e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第四条（节选）　社会保险经办机构、社会保险费征收机构、财政部门不得违反国家有关规定从社会保险基金中提取任何费用。
直接禁止行为
-/
def check_dca747e4086d_4 : Rule := ⟨.direct, "社会保险经办机构、社会保险费征收机构、财政部门", "", "违反国家有关规定从社会保险基金中提取任何费用"⟩
theorem rule_dca747e4086d_4 (e : Evidence) :
    review check_dca747e4086d_4 e = .conflict ↔ conflictFacts check_dca747e4086d_4 e :=
  conflict_iff check_dca747e4086d_4 e
example : tests check_dca747e4086d_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十九条（节选）　禁止以清舱为目的的船舶进入水域进行清洗油泥、油渣活动。
直接禁止行为
-/
def check_0624062ffdf0_19 : Rule := ⟨.direct, "", "", "以清舱为目的的船舶进入水域进行清洗油泥、油渣活动"⟩
theorem rule_0624062ffdf0_19 (e : Evidence) :
    review check_0624062ffdf0_19 e = .conflict ↔ conflictFacts check_0624062ffdf0_19 e :=
  conflict_iff check_0624062ffdf0_19 e
example : tests check_0624062ffdf0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十二条（节选）　禁止在内河水域使用消油剂。
直接禁止行为
-/
def check_0624062ffdf0_22 : Rule := ⟨.direct, "", "", "在内河水域使用消油剂"⟩
theorem rule_0624062ffdf0_22 (e : Evidence) :
    review check_0624062ffdf0_22 e = .conflict ↔ conflictFacts check_0624062ffdf0_22 e :=
  conflict_iff check_0624062ffdf0_22 e
example : tests check_0624062ffdf0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十三条（节选）　禁止油船、散装化学品船以及装载有毒有害货物或者散装粉状货物的船舶在港区内冲洗甲板。
直接禁止行为
-/
def check_0624062ffdf0_23 : Rule := ⟨.direct, "", "", "油船、散装化学品船以及装载有毒有害货物或者散装粉状货物的船舶在港区内冲洗甲板"⟩
theorem rule_0624062ffdf0_23 (e : Evidence) :
    review check_0624062ffdf0_23 e = .conflict ↔ conflictFacts check_0624062ffdf0_23 e :=
  conflict_iff check_0624062ffdf0_23 e
example : tests check_0624062ffdf0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十四条（节选）　在港区水域内，禁止船舶使用焚烧炉；
直接禁止行为
-/
def check_0624062ffdf0_24 : Rule := ⟨.direct, "在港区水域内，", "", "船舶使用焚烧炉"⟩
theorem rule_0624062ffdf0_24 (e : Evidence) :
    review check_0624062ffdf0_24 e = .conflict ↔ conflictFacts check_0624062ffdf0_24 e :=
  conflict_iff check_0624062ffdf0_24 e
example : tests check_0624062ffdf0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十五条（节选）　禁止任何船舶在饮用水源一级保护区范围内停泊。
直接禁止行为
-/
def check_0624062ffdf0_25 : Rule := ⟨.direct, "", "", "任何船舶在饮用水源一级保护区范围内停泊"⟩
theorem rule_0624062ffdf0_25 (e : Evidence) :
    review check_0624062ffdf0_25 e = .conflict ↔ conflictFacts check_0624062ffdf0_25 e :=
  conflict_iff check_0624062ffdf0_25 e
example : tests check_0624062ffdf0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十七条（节选）　禁止废船拆解作业。
直接禁止行为
-/
def check_0624062ffdf0_27 : Rule := ⟨.direct, "", "", "废船拆解作业"⟩
theorem rule_0624062ffdf0_27 (e : Evidence) :
    review check_0624062ffdf0_27 e = .conflict ↔ conflictFacts check_0624062ffdf0_27 e :=
  conflict_iff check_0624062ffdf0_27 e
example : tests check_0624062ffdf0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
