import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第五十四条（节选）　依照本条例规定，对个人作出三千元以上罚款、对单位作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01dfc3440344_54 : Rule :=
  ⟨"依照本条例规定，对个人作出三千元以上罚款、对单位作出十万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_01dfc3440344_54 (e : Evidence) :
    review check_01dfc3440344_54 e = outcome check_01dfc3440344_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dfc3440344_54.context = .yes ∧ e.party check_01dfc3440344_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dfc3440344_54.action = .yes ∧ qualification check_01dfc3440344_54 e = .yes :=
  review_iff check_01dfc3440344_54 e
example : tests check_01dfc3440344_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第三十四条（节选）　乘客要求驶往偏远地区的，出租汽车驾驶员认为必要时，可以要求乘客随同到就近的出租汽车治安管理机关办理验证登记手续；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64a2967834fa_34 : Rule :=
  ⟨"乘客要求驶往偏远地区的，出租汽车驾驶员认为必要时，", "本分句依上下文确定的适用主体", "", "要求乘客随同到就近的出租汽车治安管理机关办理验证登记手续", .choice⟩
theorem rule_64a2967834fa_34 (e : Evidence) :
    review check_64a2967834fa_34 e = outcome check_64a2967834fa_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_64a2967834fa_34.context = .yes ∧ e.party check_64a2967834fa_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64a2967834fa_34.action = .yes ∧ qualification check_64a2967834fa_34 e = .yes :=
  review_iff check_64a2967834fa_34 e
example : tests check_64a2967834fa_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十五条（节选）　城市公共消防栓专门用于消防取水，禁止其他任何单位或者个人擅自开启、使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae05c865e4a8_45 : Rule :=
  ⟨"城市公共消防栓专门用于消防取水，", "本分句依上下文确定的适用主体", "", "其他任何单位或者个人擅自开启、使用", .ban⟩
theorem rule_ae05c865e4a8_45 (e : Evidence) :
    review check_ae05c865e4a8_45 e = outcome check_ae05c865e4a8_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae05c865e4a8_45.context = .yes ∧ e.party check_ae05c865e4a8_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae05c865e4a8_45.action = .yes ∧ qualification check_ae05c865e4a8_45 e = .yes :=
  review_iff check_ae05c865e4a8_45 e
example : tests check_ae05c865e4a8_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第六十条（节选）　依照本条例规定，对个人作出2000元以上罚款、对单位作出20000元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ea097c8c981_60 : Rule :=
  ⟨"依照本条例规定，对个人作出2000元以上罚款、对单位作出20000元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_1ea097c8c981_60 (e : Evidence) :
    review check_1ea097c8c981_60 e = outcome check_1ea097c8c981_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea097c8c981_60.context = .yes ∧ e.party check_1ea097c8c981_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea097c8c981_60.action = .yes ∧ qualification check_1ea097c8c981_60 e = .yes :=
  review_iff check_1ea097c8c981_60 e
example : tests check_1ea097c8c981_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第七十九条（节选）　依照本条例规定，对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，实施行政处罚的机关应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb6296618fdc_79 : Rule :=
  ⟨"依照本条例规定，对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前", "实施行政处罚的机关", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_cb6296618fdc_79 (e : Evidence) :
    review check_cb6296618fdc_79 e = outcome check_cb6296618fdc_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6296618fdc_79.context = .yes ∧ e.party check_cb6296618fdc_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6296618fdc_79.action = .yes ∧ qualification check_cb6296618fdc_79 e = .yes :=
  review_iff check_cb6296618fdc_79 e
example : tests check_cb6296618fdc_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第六十四条（节选）　依照本条例规定，对单位作出三万元以上罚款、对个人作出五千元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_138cc67b1861_64 : Rule :=
  ⟨"依照本条例规定，对单位作出三万元以上罚款、对个人作出五千元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_138cc67b1861_64 (e : Evidence) :
    review check_138cc67b1861_64 e = outcome check_138cc67b1861_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_138cc67b1861_64.context = .yes ∧ e.party check_138cc67b1861_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_138cc67b1861_64.action = .yes ∧ qualification check_138cc67b1861_64 e = .yes :=
  review_iff check_138cc67b1861_64 e
example : tests check_138cc67b1861_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十九条（节选）　未经主体结构验收合格的新建建筑物和存在结构安全隐患的既有建筑物，不得进行建筑装饰装修。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f4013dba9c85_19 : Rule :=
  ⟨"未经主体结构验收合格的新建建筑物和存在结构安全隐患的既有建筑物，", "本分句依上下文确定的适用主体", "", "进行建筑装饰装修", .ban⟩
theorem rule_f4013dba9c85_19 (e : Evidence) :
    review check_f4013dba9c85_19 e = outcome check_f4013dba9c85_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4013dba9c85_19.context = .yes ∧ e.party check_f4013dba9c85_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4013dba9c85_19.action = .yes ∧ qualification check_f4013dba9c85_19 e = .yes :=
  review_iff check_f4013dba9c85_19 e
example : tests check_f4013dba9c85_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第五十九条（节选）　依照本条例规定，对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f4013dba9c85_59 : Rule :=
  ⟨"依照本条例规定，对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_f4013dba9c85_59 (e : Evidence) :
    review check_f4013dba9c85_59 e = outcome check_f4013dba9c85_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4013dba9c85_59.context = .yes ∧ e.party check_f4013dba9c85_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4013dba9c85_59.action = .yes ∧ qualification check_f4013dba9c85_59 e = .yes :=
  review_iff check_f4013dba9c85_59 e
example : tests check_f4013dba9c85_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四十一条（节选）　依据本条例对单位作出三十万元以上罚款、对个人作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_09679902a487_41 : Rule :=
  ⟨"依据本条例对单位作出三十万元以上罚款、对个人作出五万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_09679902a487_41 (e : Evidence) :
    review check_09679902a487_41 e = outcome check_09679902a487_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_09679902a487_41.context = .yes ∧ e.party check_09679902a487_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09679902a487_41.action = .yes ∧ qualification check_09679902a487_41 e = .yes :=
  review_iff check_09679902a487_41 e
example : tests check_09679902a487_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十二条（节选）　居民住宅区现有停车场不能满足停车需要的，在不影响消防安全、道路通行的前提下，经业主依法共同决定，可以在共有部分的场地、道路划定业主共有的停车位。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e298ba20766e_22 : Rule :=
  ⟨"居民住宅区现有停车场不能满足停车需要的，在不影响消防安全、道路通行的前提下，经业主依法共同决定，", "本分句依上下文确定的适用主体", "", "在共有部分的场地、道路划定业主共有的停车位", .choice⟩
theorem rule_e298ba20766e_22 (e : Evidence) :
    review check_e298ba20766e_22 e = outcome check_e298ba20766e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e298ba20766e_22.context = .yes ∧ e.party check_e298ba20766e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e298ba20766e_22.action = .yes ∧ qualification check_e298ba20766e_22 e = .yes :=
  review_iff check_e298ba20766e_22 e
example : tests check_e298ba20766e_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十三条（节选）　因法定节假日、大型活动等原因，公共停车场不能满足社会停车服务需求时，公共建筑的专用停车场管理单位应当按照公安机关交通管理部门的要求，在满足自身停车需求的情况下，向社会提供临时停车服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e298ba20766e_43 : Rule :=
  ⟨"因法定节假日、大型活动等原因，公共停车场不能满足社会停车服务需求时", "公共建筑的专用停车场管理单位", "", "按照公安机关交通管理部门的要求，在满足自身停车需求的情况下，向社会提供临时停车服务", .duty⟩
theorem rule_e298ba20766e_43 (e : Evidence) :
    review check_e298ba20766e_43 e = outcome check_e298ba20766e_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e298ba20766e_43.context = .yes ∧ e.party check_e298ba20766e_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e298ba20766e_43.action = .yes ∧ qualification check_e298ba20766e_43 e = .yes :=
  review_iff check_e298ba20766e_43 e
example : tests check_e298ba20766e_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十七条（节选）　依照本条例规定，对个人作出二万元以上罚款、单位作出二十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae33cec9d551_57 : Rule :=
  ⟨"依照本条例规定，对个人作出二万元以上罚款、单位作出二十万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_ae33cec9d551_57 (e : Evidence) :
    review check_ae33cec9d551_57 e = outcome check_ae33cec9d551_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae33cec9d551_57.context = .yes ∧ e.party check_ae33cec9d551_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae33cec9d551_57.action = .yes ∧ qualification check_ae33cec9d551_57 e = .yes :=
  review_iff check_ae33cec9d551_57 e
example : tests check_ae33cec9d551_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第六十一条（节选）　依照本条例规定对当事人作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_954c46650cc6_61 : Rule :=
  ⟨"依照本条例规定对当事人作出十万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_954c46650cc6_61 (e : Evidence) :
    review check_954c46650cc6_61 e = outcome check_954c46650cc6_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_954c46650cc6_61.context = .yes ∧ e.party check_954c46650cc6_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_954c46650cc6_61.action = .yes ∧ qualification check_954c46650cc6_61 e = .yes :=
  review_iff check_954c46650cc6_61 e
example : tests check_954c46650cc6_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十条（节选）　禁止新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13c7196527c7_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目", .ban⟩
theorem rule_13c7196527c7_30 (e : Evidence) :
    review check_13c7196527c7_30 e = outcome check_13c7196527c7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c7196527c7_30.context = .yes ∧ e.party check_13c7196527c7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c7196527c7_30.action = .yes ∧ qualification check_13c7196527c7_30 e = .yes :=
  review_iff check_13c7196527c7_30 e
example : tests check_13c7196527c7_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十一条（节选）　并应对涉案物品或其样品妥善管理，不得挪用、损坏和调换，价格鉴证结束后应及时退还委托人。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c82fa09f88f7_11 : Rule :=
  ⟨"并应对涉案物品或其样品妥善管理，", "本分句依上下文确定的适用主体", "", "挪用、损坏和调换，价格鉴证结束后应及时退还委托人", .ban⟩
theorem rule_c82fa09f88f7_11 (e : Evidence) :
    review check_c82fa09f88f7_11 e = outcome check_c82fa09f88f7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c82fa09f88f7_11.context = .yes ∧ e.party check_c82fa09f88f7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c82fa09f88f7_11.action = .yes ∧ qualification check_c82fa09f88f7_11 e = .yes :=
  review_iff check_c82fa09f88f7_11 e
example : tests check_c82fa09f88f7_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十一条（节选）　秦岭范围内具有重要科学研究、观赏和其他特殊价值的地质遗迹，地质遗迹保护区（点）管理机构应当采取保护措施，规范科学研究和游览活动，保证地质遗迹不受破坏。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3c2dd0ec7f5_51 : Rule :=
  ⟨"秦岭范围内具有重要科学研究、观赏和其他特殊价值的地质遗迹", "地质遗迹保护区（点）管理机构", "", "采取保护措施，规范科学研究和游览活动，保证地质遗迹不受破坏", .duty⟩
theorem rule_d3c2dd0ec7f5_51 (e : Evidence) :
    review check_d3c2dd0ec7f5_51 e = outcome check_d3c2dd0ec7f5_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3c2dd0ec7f5_51.context = .yes ∧ e.party check_d3c2dd0ec7f5_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3c2dd0ec7f5_51.action = .yes ∧ qualification check_d3c2dd0ec7f5_51 e = .yes :=
  review_iff check_d3c2dd0ec7f5_51 e
example : tests check_d3c2dd0ec7f5_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十三条（节选）　依照本条例第八十九条第一款、第九十条规定，作出罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3c2dd0ec7f5_93 : Rule :=
  ⟨"依照本条例第八十九条第一款、第九十条规定，作出罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_d3c2dd0ec7f5_93 (e : Evidence) :
    review check_d3c2dd0ec7f5_93 e = outcome check_d3c2dd0ec7f5_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3c2dd0ec7f5_93.context = .yes ∧ e.party check_d3c2dd0ec7f5_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3c2dd0ec7f5_93.action = .yes ∧ qualification check_d3c2dd0ec7f5_93 e = .yes :=
  review_iff check_d3c2dd0ec7f5_93 e
example : tests check_d3c2dd0ec7f5_93 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十条（节选）　禁止利用统计调查窃取国家秘密，损害社会公共利益或进行欺诈活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96b0e35bfeda_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用统计调查窃取国家秘密，损害社会公共利益或进行欺诈活动", .ban⟩
theorem rule_96b0e35bfeda_20 (e : Evidence) :
    review check_96b0e35bfeda_20 e = outcome check_96b0e35bfeda_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_96b0e35bfeda_20.context = .yes ∧ e.party check_96b0e35bfeda_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96b0e35bfeda_20.action = .yes ∧ qualification check_96b0e35bfeda_20 e = .yes :=
  review_iff check_96b0e35bfeda_20 e
example : tests check_96b0e35bfeda_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十一条（节选）　市、区、县人民政府统计机构以及建立统计机构或指定统计负责人的单位，必须依法建立健全原始记录、统计台账以及统计资料的审核、交接、档案和保密等管理制度。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96b0e35bfeda_21 : Rule :=
  ⟨"市、区、县人民政府统计机构以及建立统计机构或指定统计负责人的单位，", "本分句依上下文确定的适用主体", "", "依法建立健全原始记录、统计台账以及统计资料的审核、交接、档案和保密等管理制度", .duty⟩
theorem rule_96b0e35bfeda_21 (e : Evidence) :
    review check_96b0e35bfeda_21 e = outcome check_96b0e35bfeda_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_96b0e35bfeda_21.context = .yes ∧ e.party check_96b0e35bfeda_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96b0e35bfeda_21.action = .yes ∧ qualification check_96b0e35bfeda_21 e = .yes :=
  review_iff check_96b0e35bfeda_21 e
example : tests check_96b0e35bfeda_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十七条（节选）　实施本条例规定的行政处罚，必须依照法律、法规的规定进行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96b0e35bfeda_37 : Rule :=
  ⟨"实施本条例规定的行政处罚，", "本分句依上下文确定的适用主体", "", "依照法律、法规的规定进行", .duty⟩
theorem rule_96b0e35bfeda_37 (e : Evidence) :
    review check_96b0e35bfeda_37 e = outcome check_96b0e35bfeda_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_96b0e35bfeda_37.context = .yes ∧ e.party check_96b0e35bfeda_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96b0e35bfeda_37.action = .yes ∧ qualification check_96b0e35bfeda_37 e = .yes :=
  review_iff check_96b0e35bfeda_37 e
example : tests check_96b0e35bfeda_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十五条（节选）　股份合作制企业中集体股和职工个人股之和不得低于企业总股本的51%。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_76c98eb6d021_15 : Rule :=
  ⟨"股份合作制企业中集体股和职工个人股之和", "本分句依上下文确定的适用主体", "", "低于企业总股本的51%", .ban⟩
theorem rule_76c98eb6d021_15 (e : Evidence) :
    review check_76c98eb6d021_15 e = outcome check_76c98eb6d021_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c98eb6d021_15.context = .yes ∧ e.party check_76c98eb6d021_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c98eb6d021_15.action = .yes ∧ qualification check_76c98eb6d021_15 e = .yes :=
  review_iff check_76c98eb6d021_15 e
example : tests check_76c98eb6d021_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十六条（节选）　依照本条例规定，对单位作出五万元以上罚款或者吊销取水许可证处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cd559c5f47e_46 : Rule :=
  ⟨"依照本条例规定，对单位作出五万元以上罚款或者吊销取水许可证处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_4cd559c5f47e_46 (e : Evidence) :
    review check_4cd559c5f47e_46 e = outcome check_4cd559c5f47e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd559c5f47e_46.context = .yes ∧ e.party check_4cd559c5f47e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd559c5f47e_46.action = .yes ∧ qualification check_4cd559c5f47e_46 e = .yes :=
  review_iff check_4cd559c5f47e_46 e
example : tests check_4cd559c5f47e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十条（节选）　一般限养区内每户养犬不得超过两只。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_763c0c26e42b_10 : Rule :=
  ⟨"一般限养区内每户养犬", "本分句依上下文确定的适用主体", "", "超过两只", .ban⟩
theorem rule_763c0c26e42b_10 (e : Evidence) :
    review check_763c0c26e42b_10 e = outcome check_763c0c26e42b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_10.context = .yes ∧ e.party check_763c0c26e42b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_10.action = .yes ∧ qualification check_763c0c26e42b_10 e = .yes :=
  review_iff check_763c0c26e42b_10 e
example : tests check_763c0c26e42b_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十四条（节选）　本市二环路以内，禁止开展犬类展览、竞赛、表演等活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_763c0c26e42b_44 : Rule :=
  ⟨"本市二环路以内，", "本分句依上下文确定的适用主体", "", "开展犬类展览、竞赛、表演等活动", .ban⟩
theorem rule_763c0c26e42b_44 (e : Evidence) :
    review check_763c0c26e42b_44 e = outcome check_763c0c26e42b_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_44.context = .yes ∧ e.party check_763c0c26e42b_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_44.action = .yes ∧ qualification check_763c0c26e42b_44 e = .yes :=
  review_iff check_763c0c26e42b_44 e
example : tests check_763c0c26e42b_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七十六条（节选）　依照本条例规定，对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e4c0864c3966_76 : Rule :=
  ⟨"依照本条例规定，对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_e4c0864c3966_76 (e : Evidence) :
    review check_e4c0864c3966_76 e = outcome check_e4c0864c3966_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c0864c3966_76.context = .yes ∧ e.party check_e4c0864c3966_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c0864c3966_76.action = .yes ∧ qualification check_e4c0864c3966_76 e = .yes :=
  review_iff check_e4c0864c3966_76 e
example : tests check_e4c0864c3966_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三十四条（节选）　依据本条例对当事人作出二万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1c3fa3435d7_34 : Rule :=
  ⟨"依据本条例对当事人作出二万元以上罚款处罚决定前，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_f1c3fa3435d7_34 (e : Evidence) :
    review check_f1c3fa3435d7_34 e = outcome check_f1c3fa3435d7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1c3fa3435d7_34.context = .yes ∧ e.party check_f1c3fa3435d7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1c3fa3435d7_34.action = .yes ∧ qualification check_f1c3fa3435d7_34 e = .yes :=
  review_iff check_f1c3fa3435d7_34 e
example : tests check_f1c3fa3435d7_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
