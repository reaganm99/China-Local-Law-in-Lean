import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第七十三条　市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会有权予以撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省地方性法规、市地方性法规规定或者省人民政府规章规定的；
（三）规章的规定被认为不适当，应当予以撤销的；
（四）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会有权予以撤销：」
-/
def check_ddab9aed31ca_73 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ddab9aed31ca_73 (x1 x2 x3 x4 : Bool) :
    check_ddab9aed31ca_73 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ddab9aed31ca_73, and_assoc]
example : (check_ddab9aed31ca_73 false false false false, check_ddab9aed31ca_73 false false false true, check_ddab9aed31ca_73 true false false false) =
    (false, true, true) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第七十四条　市人民代表大会常务委员会应当在市地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「五日内」
-/
def check_ddab9aed31ca_74 := remaining .day 5
theorem rule_ddab9aed31ca_74 (used : Nat) :
    (∃ r : Int, check_ddab9aed31ca_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ddab9aed31ca_74 .day 4, check_ddab9aed31ca_74 .day 5, check_ddab9aed31ca_74 .day 6, check_ddab9aed31ca_74 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第七十五条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_ddab9aed31ca_75 := remaining .day 30
theorem rule_ddab9aed31ca_75 (used : Nat) :
    (∃ r : Int, check_ddab9aed31ca_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ddab9aed31ca_75 .day 29, check_ddab9aed31ca_75 .day 30, check_ddab9aed31ca_75 .day 31, check_ddab9aed31ca_75 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文
第十五条　建设生活垃圾处理设施、场所，应当符合国家规定的生态环境保护和环境卫生标准。
禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所；确有必要关闭、闲置或者拆除的，应当经环境卫生主管部门商生态环境主管部门同意后核准，并采取防止污染环境的措施。违反规定的，责令改正，没收违法所得，并处以罚款。单位违反规定的，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_58291c31fa99_15 := inBand 10000000 100000000
theorem rule_58291c31fa99_15 (fen : Nat) :
    check_58291c31fa99_15 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_58291c31fa99_15 9999999, check_58291c31fa99_15 10000000, check_58291c31fa99_15 100000000, check_58291c31fa99_15 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文
第十七条　任何单位和个人不得占用、损毁或者擅自拆迁、改建、封闭环境卫生设施。因建设需要必须拆除、改建、封闭环境卫生设施的，建设单位应当报环境卫生主管部门批准。违反规定的，责令限期改正，恢复原状，可以并处五千元以上二万元以下的罚款；造成环境卫生设施损毁或者丧失使用功能的，应当依法承担相应的法律责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_58291c31fa99_17 := inBand 500000 2000000
theorem rule_58291c31fa99_17 (fen : Nat) :
    check_58291c31fa99_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_58291c31fa99_17 499999, check_58291c31fa99_17 500000, check_58291c31fa99_17 2000000, check_58291c31fa99_17 2000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文
第二十六条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜皮、果核、纸屑、烟头、口香糖、饮料瓶、包装袋等废弃物；
（三）乱倒垃圾、污水、粪便，乱弃动物尸体；
（四）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（五）抛撒、焚烧纸钱冥币；
（六）在实施生活垃圾分类投放的区域，乱丢废电池、荧光灯管、电子显示屏等有毒有害废弃物；
（七）在禁止的时段和区域露天烧烤食品；
（八）其他影响城镇环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_58291c31fa99_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_58291c31fa99_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_58291c31fa99_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_58291c31fa99_26, and_assoc]
example : (check_58291c31fa99_26 false false false false false false false false, check_58291c31fa99_26 false false false false false false false true, check_58291c31fa99_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文
第三十一条　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。违反规定的，责令改正，没收违法所得，并对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_58291c31fa99_31 := inBand 10000000 100000000
theorem rule_58291c31fa99_31 (fen : Nat) :
    check_58291c31fa99_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_58291c31fa99_31 9999999, check_58291c31fa99_31 10000000, check_58291c31fa99_31 100000000, check_58291c31fa99_31 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十二条　违反本条例第十四条第二款规定，擅自将自建的二次供水设施与城镇公共供水管网相连接的，由供水行政主管部门责令限期改正，处一万元以上三万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_294fc514050a_22 := inBand 1000000 3000000
theorem rule_294fc514050a_22 (fen : Nat) :
    check_294fc514050a_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_294fc514050a_22 999999, check_294fc514050a_22 1000000, check_294fc514050a_22 3000000, check_294fc514050a_22 3000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十三条　违反本条例第十六条第三项规定，二次供水设施管理单位未按规定对供水设施清洗消毒，由供水行政主管部门责令改正，处五千元以上二万元以下罚款。
二次供水设施管理单位未按规定进行水质检测或者委托检测的，由供水行政主管部门给予警告，并处三万元的罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_294fc514050a_23 := inBand 500000 2000000
theorem rule_294fc514050a_23 (fen : Nat) :
    check_294fc514050a_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_294fc514050a_23 499999, check_294fc514050a_23 500000, check_294fc514050a_23 2000000, check_294fc514050a_23 2000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十四条　违反本条例第十七条第二款规定，二次供水设施管理单位安排未取得健康证明的人员直接从事供、管水工作的，卫生健康行政主管部门应当责令限期改进，并可处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_294fc514050a_24 := inBand 50000 100000
theorem rule_294fc514050a_24 (fen : Nat) :
    check_294fc514050a_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_294fc514050a_24 49999, check_294fc514050a_24 50000, check_294fc514050a_24 100000, check_294fc514050a_24 100001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十七条　违反本条例第二十一条规定，危害二次供水设施安全，由供水行政主管部门责令改正，处五千元以上一万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
擅自改装、迁移或者拆除二次供水设施的，由供水行政主管部门责令改正，处五千元以上二万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_294fc514050a_27 := inBand 500000 1000000
theorem rule_294fc514050a_27 (fen : Nat) :
    check_294fc514050a_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_294fc514050a_27 499999, check_294fc514050a_27 500000, check_294fc514050a_27 1000000, check_294fc514050a_27 1000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第三十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_294fc514050a_30 := reached 20240101
theorem rule_294fc514050a_30 (d : Nat) (h : check_294fc514050a_30 d) (later : Nat) (le : d ≤ later) :
    check_294fc514050a_30 later := reached_later h le
example : ¬ check_294fc514050a_30 20231231 ∧ check_294fc514050a_30 20240101 := by
  unfold check_294fc514050a_30 reached
  decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十四条　违反本条例第八条规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由市、县（市、区）人民政府确定的监督管理部门处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_c17c298c4dee_24 := inBand 2000000 10000000
theorem rule_c17c298c4dee_24 (fen : Nat) :
    check_c17c298c4dee_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c17c298c4dee_24 1999999, check_c17c298c4dee_24 2000000, check_c17c298c4dee_24 10000000, check_c17c298c4dee_24 10000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十五条　违反本条例第十条规定，以拒绝进入现场等方式拒不接受生态环境主管部门及其环境执法机构或者其他负有扬尘污染防治监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处三万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「三万元以上二十万元以下的罚款」
-/
def check_c17c298c4dee_25 := inBand 3000000 20000000
theorem rule_c17c298c4dee_25 (fen : Nat) :
    check_c17c298c4dee_25 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_c17c298c4dee_25 2999999, check_c17c298c4dee_25 3000000, check_c17c298c4dee_25 20000000, check_c17c298c4dee_25 20000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十六条　违反本条例第十二条第二款规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设等主管部门按照职责责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_c17c298c4dee_26 := inBand 2000000 10000000
theorem rule_c17c298c4dee_26 (fen : Nat) :
    check_c17c298c4dee_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c17c298c4dee_26 1999999, check_c17c298c4dee_26 2000000, check_c17c298c4dee_26 10000000, check_c17c298c4dee_26 10000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十七条　违反本条例第十三条第一项至第八项、第十四条、第十五条规定，施工单位有下列行为之一的，由住房和城乡建设等主管部门按照职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的。
违反本条例第十三条第九项规定，由生态环境主管部门责令改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c17c298c4dee_27 := inBand 2000000 10000000
theorem rule_c17c298c4dee_27 (fen : Nat) :
    check_c17c298c4dee_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c17c298c4dee_27 1999999, check_c17c298c4dee_27 2000000, check_c17c298c4dee_27 10000000, check_c17c298c4dee_27 10000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十八条　违反本条例第十八条第一款规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上路行驶。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_c17c298c4dee_28 := inBand 500000 2000000
theorem rule_c17c298c4dee_28 (fen : Nat) :
    check_c17c298c4dee_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c17c298c4dee_28 499999, check_c17c298c4dee_28 500000, check_c17c298c4dee_28 2000000, check_c17c298c4dee_28 2000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二十九条　违反本条例第十八条第二款、第十九条第一款第二项至第三项和第二款规定，有下列行为之一的，由生态环境等主管部门按照职责责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）装卸物料未采取密闭或者喷淋等方式控制扬尘排放的；
（四）存放煤炭、煤矸石、煤渣、煤灰等物料，未采取防燃措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_c17c298c4dee_29 := inBand 2000000 10000000
theorem rule_c17c298c4dee_29 (fen : Nat) :
    check_c17c298c4dee_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c17c298c4dee_29 1999999, check_c17c298c4dee_29 2000000, check_c17c298c4dee_29 10000000, check_c17c298c4dee_29 10000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第三十三条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_c17c298c4dee_33 := reached 20211201
theorem rule_c17c298c4dee_33 (d : Nat) (h : check_c17c298c4dee_33 d) (later : Nat) (le : d ≤ later) :
    check_c17c298c4dee_33 later := reached_later h le
example : ¬ check_c17c298c4dee_33 20211130 ∧ check_c17c298c4dee_33 20211201 := by
  unfold check_c17c298c4dee_33 reached
  decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第三十七条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_e047652abb26_37 := reached 20220601
theorem rule_e047652abb26_37 (d : Nat) (h : check_e047652abb26_37 d) (later : Nat) (le : d ≤ later) :
    check_e047652abb26_37 later := reached_later h le
example : ¬ check_e047652abb26_37 20220531 ∧ check_e047652abb26_37 20220601 := by
  unfold check_e047652abb26_37 reached
  decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第五十七条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治：
（一）未按照规定对所排放的水污染物、养殖尾水、土壤污染状况自行监测，未制定自行监测方案，未建立管理台账，未保存原始监测记录和管理台账，以及未如实报告；
（二）未按照规定安装、使用、维护、正常运行水污染物排放自动监测、监控设备，未与生态环境主管部门的监控设备联网，未保存原始监测记录，以及未如实报告；
（三）未按照规定对有毒有害水污染物的排污口和周边环境进行监测，或者未公开有毒有害水污染物信息的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4454751c6179_57 := inBand 2000000 20000000
theorem rule_4454751c6179_57 (fen : Nat) :
    check_4454751c6179_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4454751c6179_57 1999999, check_4454751c6179_57 2000000, check_4454751c6179_57 20000000, check_4454751c6179_57 20000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第五十八条　违反本条例规定，未依法取得排污许可证排放水污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留；情节较轻的，处五日以上十日以下拘留。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4454751c6179_58 := inBand 20000000 100000000
theorem rule_4454751c6179_58 (fen : Nat) :
    check_4454751c6179_58 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4454751c6179_58 19999999, check_4454751c6179_58 20000000, check_4454751c6179_58 100000000, check_4454751c6179_58 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第五十九条　违反本条例规定，未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4454751c6179_59 := inBand 10000000 100000000
theorem rule_4454751c6179_59 (fen : Nat) :
    check_4454751c6179_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4454751c6179_59 9999999, check_4454751c6179_59 10000000, check_4454751c6179_59 100000000, check_4454751c6179_59 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十条　违反本条例规定，通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处五日以上十日以下拘留；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4454751c6179_60 := inBand 10000000 100000000
theorem rule_4454751c6179_60 (fen : Nat) :
    check_4454751c6179_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4454751c6179_60 9999999, check_4454751c6179_60 10000000, check_4454751c6179_60 100000000, check_4454751c6179_60 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十一条　有下列行为之一的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向无定河流域水体排放油类、酸液、碱液的；
（二）向无定河流域水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
（三）在无定河流域水体清洗装贮过油类、有毒污染物的车辆或者容器的；
（四）向无定河流域水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向河流、湖泊、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废弃物或者其他污染物的；
（五）向无定河流域水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水的；
（六）违反国家有关规定或者标准，向无定河流域水体排放含热废水或者含病原体的污水的；
（七）未采取防渗漏等措施，或者未建设地下水水质监测井进行监测的；
（八）加油站等的地下油罐未使用双层罐或者采取建造防渗池等其他有效措施，或者未进行防渗漏监测的；
（九）未按照规定采取防护性措施，或者利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物的。
有前款第三项、第六项、第七项、第八项行为之一的，处二万元以上二十万元以下的罚款。有前款第二项、第五项行为之一的，处二十万元以上二百万元以下的罚款。有前款第一项、第四项、第九项行为之一的，处十万元以上一百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4454751c6179_61 := inBand 2000000 20000000
theorem rule_4454751c6179_61 (fen : Nat) :
    check_4454751c6179_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4454751c6179_61 1999999, check_4454751c6179_61 2000000, check_4454751c6179_61 20000000, check_4454751c6179_61 20000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十二条　违反本条例第三十二条第一款规定，在无定河流域干流岸线管控范围内新建、扩建化工园区或者化工项目以及在无定河流域干流岸线管控范围内新建、改建、扩建尾矿库的，由生态环境、自然资源等主管部门按照职责分工，责令停止违法行为，限期拆除或者恢复原状，处五十万元以上五百万元以下罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「五十万元以上五百万元以下罚款」
-/
def check_4454751c6179_62 := inBand 50000000 500000000
theorem rule_4454751c6179_62 (fen : Nat) :
    check_4454751c6179_62 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_4454751c6179_62 49999999, check_4454751c6179_62 50000000, check_4454751c6179_62 500000000, check_4454751c6179_62 500000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十四条　违反本条例第三十八条第一款规定，城镇污水集中处理设施维护运营单位或者污泥处理处置单位对产生的污泥以及处理处置后的污泥的去向、用途、用量等未进行跟踪、记录的，或者处理处置后的污泥不符合国家有关标准的，由城镇排水主管部门责令改正，给予警告；造成严重后果的，处十万元以上二十万元以下的罚款；拒不改正的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第三十八条第二款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧污泥的，由城镇排水主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款；拒不采取治理措施的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_4454751c6179_64 := inBand 10000000 20000000
theorem rule_4454751c6179_64 (fen : Nat) :
    check_4454751c6179_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4454751c6179_64 9999999, check_4454751c6179_64 10000000, check_4454751c6179_64 20000000, check_4454751c6179_64 20000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十五条　违反本条例第三十九条规定，城镇污水处理设施维护运营单位擅自停运城镇污水处理设施或者未按照规定事先报告的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4454751c6179_65 := inBand 10000000 50000000
theorem rule_4454751c6179_65 (fen : Nat) :
    check_4454751c6179_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4454751c6179_65 9999999, check_4454751c6179_65 10000000, check_4454751c6179_65 50000000, check_4454751c6179_65 50000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十六条　违反本条例第四十九条规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4454751c6179_66 := inBand 10000000 50000000
theorem rule_4454751c6179_66 (fen : Nat) :
    check_4454751c6179_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4454751c6179_66 9999999, check_4454751c6179_66 10000000, check_4454751c6179_66 50000000, check_4454751c6179_66 50000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十七条　有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓、烧烤或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓、烧烤或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4454751c6179_67 := inBand 10000000 50000000
theorem rule_4454751c6179_67 (fen : Nat) :
    check_4454751c6179_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4454751c6179_67 9999999, check_4454751c6179_67 10000000, check_4454751c6179_67 50000000, check_4454751c6179_67 50000001) =
    (false, true, true, false) := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第二十一条　市、县（市、区）公安机关交通管理部门应当每年根据道路交通状况、周边车辆停放需求等情况，对所设置的道路停车泊位进行评估，并根据评估结果对道路停车泊位进行调整。
有下列情形之一的，应当调整或者撤除道路停车泊位，并向社会公告：
（一）道路交通状况发生变化，停车泊位已经影响行人、车辆正常通行；
（二）道路周边停车场已经能够满足车辆停放需求；
（三）城市基础设施或者其他公共设施建设需要；
（四）道路停车泊位所在区域被法律、法规列入禁止施划停车泊位区域；
（五）其他需要调整或者撤除的情形。
任一情形 · 「有下列情形之一的，应当调整或者撤除道路停车泊位，并向社会公告：」
-/
def check_1e93dbdc540a_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e93dbdc540a_21 (x1 x2 x3 x4 x5 : Bool) :
    check_1e93dbdc540a_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e93dbdc540a_21, and_assoc]
example : (check_1e93dbdc540a_21 false false false false false, check_1e93dbdc540a_21 false false false false true, check_1e93dbdc540a_21 true false false false false) =
    (false, true, true) := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第四十条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_1e93dbdc540a_40 := reached 20230601
theorem rule_1e93dbdc540a_40 (d : Nat) (h : check_1e93dbdc540a_40 d) (later : Nat) (le : d ≤ later) :
    check_1e93dbdc540a_40 later := reached_later h le
example : ¬ check_1e93dbdc540a_40 20230531 ∧ check_1e93dbdc540a_40 20230601 := by
  unfold check_1e93dbdc540a_40 reached
  decide

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文
第二十二条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_bfac67d6177d_22 := reached 20251001
theorem rule_bfac67d6177d_22 (d : Nat) (h : check_bfac67d6177d_22 d) (later : Nat) (le : d ≤ later) :
    check_bfac67d6177d_22 later := reached_later h le
example : ¬ check_bfac67d6177d_22 20250930 ∧ check_bfac67d6177d_22 20251001 := by
  unfold check_bfac67d6177d_22 reached
  decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文
第二十七条　违反本办法第十六条规定，生活垃圾分类投放管理责任主体有下列行为之一的，由环境卫生主管部门责令改正；拒不改正的，处五百元以上三千元以下罚款；情节严重的，处三千元以上三万元以下罚款：
（一）未合理确定不同类别生活垃圾的投放时间、地点，建立管理台账的；
（二）未依据相关规定，合理设置生活垃圾分类收集点，配备分类收集容器，并保持收集容器完好和整洁的；
（三）现有生活垃圾分类投放收集设施不符合生活垃圾分类标准，未予以改造的；
（四）收集容器出现破旧、污损、溢出或者数量不足，未及时维修、更换、清洗或者补充的；
（五）未引导、监督单位和个人分类投放生活垃圾的；
（六）未纠正不按照分类标准投放、混合已分类生活垃圾的。
违反本办法第十六条第一款第六项规定，生活垃圾分类投放管理责任主体未将生活垃圾交由符合规定的单位进行收集运输的，由环境卫生主管部门责令立即改正，处一万元以上十万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_470d261d03ac_27 := inBand 50000 300000
theorem rule_470d261d03ac_27 (fen : Nat) :
    check_470d261d03ac_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_470d261d03ac_27 49999, check_470d261d03ac_27 50000, check_470d261d03ac_27 300000, check_470d261d03ac_27 300001) =
    (false, true, true, false) := by decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文
第三十条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_470d261d03ac_30 := reached 20260101
theorem rule_470d261d03ac_30 (d : Nat) (h : check_470d261d03ac_30 d) (later : Nat) (le : d ≤ later) :
    check_470d261d03ac_30 later := reached_later h le
example : ¬ check_470d261d03ac_30 20251231 ∧ check_470d261d03ac_30 20260101 := by
  unfold check_470d261d03ac_30 reached
  decide

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文
第二十八条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_78dccac06942_28 := reached 20250701
theorem rule_78dccac06942_28 (d : Nat) (h : check_78dccac06942_28 d) (later : Nat) (le : d ≤ later) :
    check_78dccac06942_28 later := reached_later h le
example : ¬ check_78dccac06942_28 20250630 ∧ check_78dccac06942_28 20250701 := by
  unfold check_78dccac06942_28 reached
  decide

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文
第三十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_e57a31b82af3_35 := reached 20251001
theorem rule_e57a31b82af3_35 (d : Nat) (h : check_e57a31b82af3_35 d) (later : Nat) (le : d ≤ later) :
    check_e57a31b82af3_35 later := reached_later h le
example : ¬ check_e57a31b82af3_35 20250930 ∧ check_e57a31b82af3_35 20251001 := by
  unfold check_e57a31b82af3_35 reached
  decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第十五条　纳入取水许可管理的单位和其他用水大户（以下统称计划用水单位）实行计划用水管理。
计划用水单位应当于每年十二月三十一日前提出下一年度用水计划建议;新增计划用水单位应当于用水前三十日内提出本年度用水计划建议。
计划用水单位的用水计划由年计划用水总量、月计划用水量、水源类型和用水用途构成。具有管理权限的水行政主管部门应当自收到建议之日起二十日内书面下达用水计划；新增用水单位的用水计划，应当自收到建议之日起十日内下达。计划用水单位应当遵照执行，不得擅自变更。
日数余量 · 「自收到建议之日起二十日内」
-/
def check_749cf656eb43_15 := remaining .day 20
theorem rule_749cf656eb43_15 (used : Nat) :
    (∃ r : Int, check_749cf656eb43_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_749cf656eb43_15 .day 19, check_749cf656eb43_15 .day 20, check_749cf656eb43_15 .day 21, check_749cf656eb43_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第四十条　违反本条例第十九条规定，新建、扩建、改建的建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由有关行政主管部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_749cf656eb43_40 := inBand 5000000 10000000
theorem rule_749cf656eb43_40 (fen : Nat) :
    check_749cf656eb43_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_749cf656eb43_40 4999999, check_749cf656eb43_40 5000000, check_749cf656eb43_40 10000000, check_749cf656eb43_40 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
