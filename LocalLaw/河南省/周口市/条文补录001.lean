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

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第三十条　公园内禁止下列行为：
（一）散发商业性广告宣传品、流动兜售物品；
（二）翻越围墙、栏杆、绿篱，攀爬建筑、雕塑等；
（三）在非指定区域游泳、垂钓、宿营、洗涤污物等；
（四）非法捕捉、伤害动物，擅自放生动物等；
（五）违反规定携带犬只入园；
（六）酗酒、赌博或者进行算命、占卜等封建迷信活动；
（七）其他违反法律、法规和公序良俗的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_e469d20e0ef2_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e469d20e0ef2_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e469d20e0ef2_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e469d20e0ef2_30, and_assoc]
example : (check_e469d20e0ef2_30 false false false false false false false, check_e469d20e0ef2_30 false false false false false false true, check_e469d20e0ef2_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第三十三条　违反本条例第三十条第一项、第六项规定，劝阻无效的，由园林绿化主管部门给予警告，责令改正；拒不改正的，处二十元以上五十元以下罚款。
违反本条例第三十条第二项、第三项规定，劝阻无效的，由园林绿化主管部门给予警告，并处二十元以上五十元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第四项规定，由园林绿化主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e469d20e0ef2_33 := inBand 5000 20000
theorem rule_e469d20e0ef2_33 (fen : Nat) :
    check_e469d20e0ef2_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e469d20e0ef2_33 4999, check_e469d20e0ef2_33 5000, check_e469d20e0ef2_33 20000, check_e469d20e0ef2_33 20001) =
    (false, true, true, false) := by decide

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_e469d20e0ef2_36 := reached 20250101
theorem rule_e469d20e0ef2_36 (d : Nat) (h : check_e469d20e0ef2_36 d) (later : Nat) (le : d ≤ later) :
    check_e469d20e0ef2_36 later := reached_later h le
example : ¬ check_e469d20e0ef2_36 20241231 ∧ check_e469d20e0ef2_36 20250101 := by
  unfold check_e469d20e0ef2_36 reached
  decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第三十条　任何单位和个人应当维护公共环境卫生，禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶、盒）、口香糖、塑料袋等废弃物；
（三）将室内及其门前垃圾扫入道路；
（四）乱丢废电池、荧光灯管、显示屏等有毒有害物品；
（五）乱倒垃圾、污水、粪便，乱弃动物尸体，占用城市道路、公共场所冲洗车辆，或者在室内清洗车辆向公共区域排放污水；
（六）在露天场地或者公共垃圾收集容器内焚烧树枝（叶）、垃圾等废弃物；
（七）在道路或者公共场所抛撒、焚烧物品；
（八）向花坛、绿化带、窨井、河渠、湖泊内扫入或者倾倒废弃物，餐饮门店、摊点乱倒泔水；
（九）在当地人民政府禁止的时段和区域内进行露天烧烤食品或者为露天烧烤食品提供场地；
（十）法律、法规规定的影响环境卫生的其他行为。
禁止行为 · 「任何单位和个人应当维护公共环境卫生，禁止下列影响环境卫生的行为：」
-/
def check_36b59f62c8a6_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_36b59f62c8a6_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_36b59f62c8a6_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_36b59f62c8a6_30, and_assoc]
example : (check_36b59f62c8a6_30 false false false false false false false false false false, check_36b59f62c8a6_30 false false false false false false false false false true, check_36b59f62c8a6_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十四条　违反本条例第十五条第一款规定，主要街道和重点区域临街建筑物、构筑物外立面结构损坏、墙面剥离或者污染的，责令限期改正；逾期未改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。建筑物、构筑物外立面装修改变原结构的，责令限期改正；逾期未改正的，依法强制拆除，并处二千元以上一万元以下的罚款。
违反本条例第十五条第二款规定，违反城市容貌标准，存在安全隐患的，责令限期改正；逾期未改正的，依法强制拆除，并处二百元以上二千元以下的罚款。
违反本条例第十五条第三款规定，外部装修施工工地未按规定设置围挡的，责令限期改正；逾期未改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_36b59f62c8a6_44 := inBand 100000 500000
theorem rule_36b59f62c8a6_44 (fen : Nat) :
    check_36b59f62c8a6_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_36b59f62c8a6_44 99999, check_36b59f62c8a6_44 100000, check_36b59f62c8a6_44 500000, check_36b59f62c8a6_44 500001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十五条　违反本条例第十六条规定，堆放、吊挂物品有碍市容或者危及安全的，责令立即改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_36b59f62c8a6_45 := inBand 5000 20000
theorem rule_36b59f62c8a6_45 (fen : Nat) :
    check_36b59f62c8a6_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_36b59f62c8a6_45 4999, check_36b59f62c8a6_45 5000, check_36b59f62c8a6_45 20000, check_36b59f62c8a6_45 20001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十六条　违反本条例第十八条第三款规定，随意挖掘道路，进行地下管线建设的，责令停止违法行为、恢复原状，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_36b59f62c8a6_46 := inBand 5000000 10000000
theorem rule_36b59f62c8a6_46 (fen : Nat) :
    check_36b59f62c8a6_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_36b59f62c8a6_46 4999999, check_36b59f62c8a6_46 5000000, check_36b59f62c8a6_46 10000000, check_36b59f62c8a6_46 10000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十七条　违反本条例第十九条第一款规定，在城市道路和公共场所上空新建架空管线的，责令停止违法行为、恢复原状，并处二千元以上一万元以下的罚款。
违反本条例第十九条第二款规定，现有架空管线未在三年内入地或者未采取套管、捆扎等措施的，责令限期入地、规范或者采取其他隐蔽措施，并处一千元以上五千元以下的罚款。
违反本条例第十九条第三款规定，管线经营者、所有权人未及时清除废弃的管、线、箱、杆架的，责令及时清除；拒不清除的，处一千元以上五千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_36b59f62c8a6_47 := inBand 200000 1000000
theorem rule_36b59f62c8a6_47 (fen : Nat) :
    check_36b59f62c8a6_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_36b59f62c8a6_47 199999, check_36b59f62c8a6_47 200000, check_36b59f62c8a6_47 1000000, check_36b59f62c8a6_47 1000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十八条　违反本条例第二十条规定，擅自堆放物料影响市容的，责令限期改正；逾期未改正的，处二百元以上一千元以下的罚款；搭建临时建筑物、构筑物等影响市容的，责令限期改正；逾期未改正的，依法强制拆除，并处一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_36b59f62c8a6_48 := inBand 20000 100000
theorem rule_36b59f62c8a6_48 (fen : Nat) :
    check_36b59f62c8a6_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_36b59f62c8a6_48 19999, check_36b59f62c8a6_48 20000, check_36b59f62c8a6_48 100000, check_36b59f62c8a6_48 100001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十条　违反本条例第二十二条第一款规定，擅自设摊、经营、揽工、修理、加工，不按规定时间、地点经营或者在活动结束后未及时清除废弃物和临时设施的，责令立即改正；拒不改正的，处五百元以上一千元以下的罚款。
违反本条例第二十二条第二款规定的，责令立即改正；拒不改正的，处五百元以上一千元以下的罚款。
违反本条例第二十二条第三款规定，超出划定的范围和规定的时间从事经营活动的，处一百元以上五百元以下的罚款。
违反本条例第二十二条第四款规定的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并处一万元以上五万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_36b59f62c8a6_50 := inBand 10000 50000
theorem rule_36b59f62c8a6_50 (fen : Nat) :
    check_36b59f62c8a6_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_36b59f62c8a6_50 9999, check_36b59f62c8a6_50 10000, check_36b59f62c8a6_50 50000, check_36b59f62c8a6_50 50001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十一条　违反本条例第二十三条第一款规定，违法占用广场、人行道等公共区域停放机动车辆的，可以口头警告，令其立即驶离，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处二百元罚款，并可以将该机动车拖移至不妨碍交通的地点。
违反本条例第二十三条第二款规定，不在室内或者院内作业，未硬化进出口路面，未设置沉淀排污设施的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_36b59f62c8a6_51 := inBand 50000 200000
theorem rule_36b59f62c8a6_51 (fen : Nat) :
    check_36b59f62c8a6_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_36b59f62c8a6_51 49999, check_36b59f62c8a6_51 50000, check_36b59f62c8a6_51 200000, check_36b59f62c8a6_51 200001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十三条　违反本条例第二十六条第一款规定，未经批准，私自设立户外广告设施的，责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未改正的，依法强制拆除，并处一万元以上十万元以下的罚款。
违反本条例第二十六条第二款规定，出现污损、破损、残缺，未及时刷新、维修、更换或者拆除的，责令限期改正；逾期未改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_36b59f62c8a6_53 := inBand 1000000 10000000
theorem rule_36b59f62c8a6_53 (fen : Nat) :
    check_36b59f62c8a6_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_36b59f62c8a6_53 999999, check_36b59f62c8a6_53 1000000, check_36b59f62c8a6_53 10000000, check_36b59f62c8a6_53 10000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十四条　违反本条例第二十七条第二款规定，刻画、涂写或者擅自张贴、悬挂宣传品的，责令立即改正，并处五十元以上二百元以下的罚款；拒不改正的，处每处二百元罚款，最高不超过五千元。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_36b59f62c8a6_54 := inBand 5000 20000
theorem rule_36b59f62c8a6_54 (fen : Nat) :
    check_36b59f62c8a6_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_36b59f62c8a6_54 4999, check_36b59f62c8a6_54 5000, check_36b59f62c8a6_54 20000, check_36b59f62c8a6_54 20001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十五条　违反本条例第二十八条第二款规定，损坏或者擅自移动、拆除灯光设施的，责令限期改正、恢复原状，对单位并处一千元以上一万元以下的罚款，对个人并处二百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_36b59f62c8a6_55 := inBand 100000 1000000
theorem rule_36b59f62c8a6_55 (fen : Nat) :
    check_36b59f62c8a6_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_36b59f62c8a6_55 99999, check_36b59f62c8a6_55 100000, check_36b59f62c8a6_55 1000000, check_36b59f62c8a6_55 1000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十六条　违反本条例第三十条规定的，按照下列规定处罚：
（一）违反第一项规定，责令立即清理或者清除，处五十元以上二百元以下的罚款。
（二）违反第二项、第三项规定，责令立即清理或者清除，处一百元以上一千元以下的罚款。
（三）违反第六项规定，责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
（四）违反第九项规定，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_36b59f62c8a6_56 := inBand 5000 20000
theorem rule_36b59f62c8a6_56 (fen : Nat) :
    check_36b59f62c8a6_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_36b59f62c8a6_56 4999, check_36b59f62c8a6_56 5000, check_36b59f62c8a6_56 20000, check_36b59f62c8a6_56 20001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十七条　违反本条例第三十二条规定，擅自关闭、闲置或者拆除生活垃圾处理设施的，责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款。对生活垃圾处理设施以外的其他环境卫生设施，处以三千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_36b59f62c8a6_57 := inBand 10000000 100000000
theorem rule_36b59f62c8a6_57 (fen : Nat) :
    check_36b59f62c8a6_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_36b59f62c8a6_57 9999999, check_36b59f62c8a6_57 10000000, check_36b59f62c8a6_57 100000000, check_36b59f62c8a6_57 100000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十八条　违反本条例第三十五条第一款规定，擅自饲养家禽、家畜影响城市市容和环境卫生的，责令消除影响、限期处理或者予以没收；拒不处理的，可以处禽类每只二十元以上五十元以下的罚款，处畜类每头五十元以上一百元以下的罚款。
违反本条例第三十五条第二款规定，未束犬链牵引的，责令立即改正；拒不改正的，处五百元罚款。携带犬类进入公园、广场等场所的，责令立即改正；拒不改正的，处五百元以上一千元以下的罚款。
违反本条例第三十五条第三款规定，饲养人或者管理人对宠物在公共场所遗留的粪便不及时清除的，处五十元以上一百元以下的罚款。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_36b59f62c8a6_58 := inBand 2000 5000
theorem rule_36b59f62c8a6_58 (fen : Nat) :
    check_36b59f62c8a6_58 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_36b59f62c8a6_58 1999, check_36b59f62c8a6_58 2000, check_36b59f62c8a6_58 5000, check_36b59f62c8a6_58 5001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第五十九条　违反本条例第三十六条第三款规定，将有害废弃物混入城市生活垃圾的，处每吨二千元以上三千元以下的罚款。
罚款区间 · 「二千元以上三千元以下的罚款」
-/
def check_36b59f62c8a6_59 := inBand 200000 300000
theorem rule_36b59f62c8a6_59 (fen : Nat) :
    check_36b59f62c8a6_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 100000 :=
  offset_iff 200000 300000 fen (by decide)
example : (check_36b59f62c8a6_59 199999, check_36b59f62c8a6_59 200000, check_36b59f62c8a6_59 300000, check_36b59f62c8a6_59 300001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第六十条　违反本条例第三十八条第一款规定，未取得生活垃圾经营性清扫、收集、运输、处置服务许可证的，责令停止违法行为，并处三万元罚款。
违反本条例第三十八条第二款规定，未采取密封、全覆盖等措施，泄漏、散落、带泥运行的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_36b59f62c8a6_60 := inBand 200000 2000000
theorem rule_36b59f62c8a6_60 (fen : Nat) :
    check_36b59f62c8a6_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_36b59f62c8a6_60 199999, check_36b59f62c8a6_60 200000, check_36b59f62c8a6_60 2000000, check_36b59f62c8a6_60 2000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第六十一条　违反本条例第四十条第一款规定的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。违反第二款规定的，对施工单位处一万元以上十万元以下的罚款，对建设单位、从事建筑垃圾运输的企业处五千元以上三万元以下的罚款。违反第三款规定的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_36b59f62c8a6_61 := inBand 10000000 100000000
theorem rule_36b59f62c8a6_61 (fen : Nat) :
    check_36b59f62c8a6_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_36b59f62c8a6_61 9999999, check_36b59f62c8a6_61 10000000, check_36b59f62c8a6_61 100000000, check_36b59f62c8a6_61 100000001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第六十二条　违反本条例第四十一条规定，垃圾消纳场所、中转场所未按照规定设置遮挡围墙、车辆清洗设施，未硬化进出口路面，未按要求遮盖建筑垃圾的，责令限期改正；逾期未改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_36b59f62c8a6_62 := inBand 50000 500000
theorem rule_36b59f62c8a6_62 (fen : Nat) :
    check_36b59f62c8a6_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_36b59f62c8a6_62 49999, check_36b59f62c8a6_62 50000, check_36b59f62c8a6_62 500000, check_36b59f62c8a6_62 500001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第六十三条　违反本条例第四十二条规定，作业单位未对产生的废弃物清理干净、恢复原状的，责令限期改正；逾期未改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_36b59f62c8a6_63 := inBand 10000 50000
theorem rule_36b59f62c8a6_63 (fen : Nat) :
    check_36b59f62c8a6_63 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_36b59f62c8a6_63 9999, check_36b59f62c8a6_63 10000, check_36b59f62c8a6_63 50000, check_36b59f62c8a6_63 50001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第三十七条　禁止下列损害城市绿化及其设施的行为：
（一）擅自采摘花果、攀折花木、采收种条，穿越绿篱、攀爬绿化设施的；
（二）在树木及绿化设施上钉钉、拴绳、刻划、张贴、涂写、包裹，悬挂杂物的；
（三）在公园绿地水域内游泳、垂钓的；
（四）盗窃或者损坏护栏、支架、座椅、灯具、垃圾箱、园林建筑小品等绿化设施及绿化苗木的；
（五）在绿地内停放车辆、放牧、抛撒、堆放、晾晒物品的；
（六）在绿地和道路两侧绿化带内种植蔬菜及其他农作物，硬化或者圈占居住区附属绿地的；
（七）在绿地内挖土取石、填封树穴、倾倒垃圾、污水的；
（八）向树穴、绿地内倾倒热水、酸液、机油等妨害树木正常生长的有害物质的；
（九）其他损害城市绿化及其设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_c638dae2c9b7_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c638dae2c9b7_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c638dae2c9b7_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c638dae2c9b7_37, and_assoc]
example : (check_c638dae2c9b7_37 false false false false false false false false false, check_c638dae2c9b7_37 false false false false false false false false true, check_c638dae2c9b7_37 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第三十九条　禁止下列损害古树名木及古树名木后备资源的行为：
（一）砍伐、损伤或者擅自迁移的；
（二）损坏标识及保护设施的；
（三）距树冠垂直投影五米范围内新建、改建、扩建建筑物、构筑物，建设道路，铺设管线，挖坑、取土、倾倒污染物的；
（四）距树干三米范围内硬化地面的；
（五）其他损害古树名木及古树名木后备资源的行为。
禁止行为 · 「禁止下列损害古树名木及古树名木后备资源的行为：」
-/
def check_c638dae2c9b7_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c638dae2c9b7_39 (x1 x2 x3 x4 x5 : Bool) :
    check_c638dae2c9b7_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c638dae2c9b7_39, and_assoc]
example : (check_c638dae2c9b7_39 false false false false false, check_c638dae2c9b7_39 false false false false true, check_c638dae2c9b7_39 true false false false false) =
    (false, true, true) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十二条　违反本条例第三十四条第一款规定的，责令限期退还、恢复原状；逾期不恢复的，处每平方米一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c638dae2c9b7_42 := inBand 100000 500000
theorem rule_c638dae2c9b7_42 (fen : Nat) :
    check_c638dae2c9b7_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c638dae2c9b7_42 99999, check_c638dae2c9b7_42 100000, check_c638dae2c9b7_42 500000, check_c638dae2c9b7_42 500001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十三条　违反本条例第三十五条第一款规定的，责令停止侵害，并处每株二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c638dae2c9b7_43 := inBand 200000 2000000
theorem rule_c638dae2c9b7_43 (fen : Nat) :
    check_c638dae2c9b7_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c638dae2c9b7_43 199999, check_c638dae2c9b7_43 200000, check_c638dae2c9b7_43 2000000, check_c638dae2c9b7_43 2000001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十四条　违反本条例第三十六条第一款规定的，责令停止侵害，并处每株五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c638dae2c9b7_44 := inBand 50000 100000
theorem rule_c638dae2c9b7_44 (fen : Nat) :
    check_c638dae2c9b7_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c638dae2c9b7_44 49999, check_c638dae2c9b7_44 50000, check_c638dae2c9b7_44 100000, check_c638dae2c9b7_44 100001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十五条　违反本条例第三十七条规定的，责令停止侵害，恢复原状，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项至第五项规定的，处五十元以上二百元以下罚款；
（二）违反第六项、第七项规定的，处一百元以上一千元以下罚款；
（三）违反第八项规定的，处每株一百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c638dae2c9b7_45 := inBand 5000 20000
theorem rule_c638dae2c9b7_45 (fen : Nat) :
    check_c638dae2c9b7_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c638dae2c9b7_45 4999, check_c638dae2c9b7_45 5000, check_c638dae2c9b7_45 20000, check_c638dae2c9b7_45 20001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十六条　违反本条例第三十九条规定的，按照下列规定予以处罚：
（一）违反第一项规定，砍伐、损伤或者擅自迁移古树名木的，处每株十万元以上五十万元以下罚款；砍伐、擅自迁移古树名木后备资源的，责令停止侵害，并处每株一万元以上十万元以下罚款；
（二）违反第二项规定，损坏古树名木标识的，处五十元以上二百元以下罚款；损坏古树名木保护设施的，处一千元以上五千元以下罚款；
（三）违反第三项、第四项规定的，责令限期改正或者拆除；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c638dae2c9b7_46 := inBand 10000000 50000000
theorem rule_c638dae2c9b7_46 (fen : Nat) :
    check_c638dae2c9b7_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c638dae2c9b7_46 9999999, check_c638dae2c9b7_46 10000000, check_c638dae2c9b7_46 50000000, check_c638dae2c9b7_46 50000001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第四十八条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_c638dae2c9b7_48 := reached 20200101
theorem rule_c638dae2c9b7_48 (d : Nat) (h : check_c638dae2c9b7_48 d) (later : Nat) (le : d ≤ later) :
    check_c638dae2c9b7_48 later := reached_later h le
example : ¬ check_c638dae2c9b7_48 20191231 ∧ check_c638dae2c9b7_48 20200101 := by
  unfold check_c638dae2c9b7_48 reached
  decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文
第四十条　违反本条例第十六条第二款规定，在禁燃区内新建、扩建燃用高污染燃料设施，或者未按照规定停止燃用高污染燃料的，由生态环境主管部门没收燃用高污染燃料的设施并组织拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_d287388a737c_40 := inBand 2000000 20000000
theorem rule_d287388a737c_40 (fen : Nat) :
    check_d287388a737c_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d287388a737c_40 1999999, check_d287388a737c_40 2000000, check_d287388a737c_40 20000000, check_d287388a737c_40 20000001) =
    (false, true, true, false) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文
第四十二条　违反本条例第三十一条规定，运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施使物料散落或者飞扬的，由交通运输、城市管理部门按照各自职责，责令改正，并处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_d287388a737c_42 := inBand 200000 2000000
theorem rule_d287388a737c_42 (fen : Nat) :
    check_d287388a737c_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d287388a737c_42 199999, check_d287388a737c_42 200000, check_d287388a737c_42 2000000, check_d287388a737c_42 2000001) =
    (false, true, true, false) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文
第四十四条　违反本条例第三十五条第二款规定的，由生态环境主管部门、城市管理部门按照各自职责，责令限期改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d287388a737c_44 := inBand 500000 5000000
theorem rule_d287388a737c_44 (fen : Nat) :
    check_d287388a737c_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d287388a737c_44 499999, check_d287388a737c_44 500000, check_d287388a737c_44 5000000, check_d287388a737c_44 5000001) =
    (false, true, true, false) := by decide

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文
第三十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_c46b76b7736f_35 := reached 20250301
theorem rule_c46b76b7736f_35 (d : Nat) (h : check_c46b76b7736f_35 d) (later : Nat) (le : d ≤ later) :
    check_c46b76b7736f_35 later := reached_later h le
example : ¬ check_c46b76b7736f_35 20250228 ∧ check_c46b76b7736f_35 20250301 := by
  unfold check_c46b76b7736f_35 reached
  decide

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文
第三十六条　违反本条例第十二条第四项规定，从高空建筑物中抛掷物品的，由公安机关给予警告或者处一千元以上三千元以下罚款；造成他人损害的，依法承担民事责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_eb4b1286092b_36 := inBand 100000 300000
theorem rule_eb4b1286092b_36 (fen : Nat) :
    check_eb4b1286092b_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_eb4b1286092b_36 99999, check_eb4b1286092b_36 100000, check_eb4b1286092b_36 300000, check_eb4b1286092b_36 300001) =
    (false, true, true, false) := by decide

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文
第三十七条　违反本条例第十五条第一款第一项规定，在城市建成区内饲养烈性犬和大型犬的，由公安机关没收犬只，并处五千元以上一万元以下罚款。
违反本条例第十五条第一款第三项规定，携带犬只出户未用束犬链牵领的，由具有城市管理行政执法权的部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的民事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_eb4b1286092b_37 := inBand 500000 1000000
theorem rule_eb4b1286092b_37 (fen : Nat) :
    check_eb4b1286092b_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eb4b1286092b_37 499999, check_eb4b1286092b_37 500000, check_eb4b1286092b_37 1000000, check_eb4b1286092b_37 1000001) =
    (false, true, true, false) := by decide

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文
第二十六条　违反本条例第十八条规定，未安装取水计量设施的，责令限期安装，并按照日最大取水能力计算的取水量和水资源费（税）征收标准计征水资源费（税），处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
安装的取水计量设施运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费（税）征收标准计征水资源费（税），可以处一千元以上一万元以下罚款；情节严重的，吊销取水许可证。
擅自拆除取水计量设施的，按照本条第一款的规定予以处罚。
擅自更换取水计量设施的，按照本条第二款的规定予以处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_15da487a9699_26 := inBand 500000 2000000
theorem rule_15da487a9699_26 (fen : Nat) :
    check_15da487a9699_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_15da487a9699_26 499999, check_15da487a9699_26 500000, check_15da487a9699_26 2000000, check_15da487a9699_26 2000001) =
    (false, true, true, false) := by decide

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_15da487a9699_29 := reached 20230101
theorem rule_15da487a9699_29 (d : Nat) (h : check_15da487a9699_29 d) (later : Nat) (le : d ≤ later) :
    check_15da487a9699_29 later := reached_later h le
example : ¬ check_15da487a9699_29 20221231 ∧ check_15da487a9699_29 20230101 := by
  unfold check_15da487a9699_29 reached
  decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第二十六条　景观控制区禁止下列行为：
（一）未经批准砍伐、移植树木，故意损毁树木、植被；
（二）野炊，超过指定范围和标准用火、燃香点烛或者焚烧祭祀用品；
（三）养殖畜禽；
（四）擅自损坏、拆除、移动垃圾桶、果皮箱等环境卫生设施及其附属设施；
（五）排放有毒有害物质，倾倒、抛洒固体废弃物、建筑垃圾或者排放不达标生产生活污水、生产废水、其他废水；
（六）设置垃圾填埋场和无害化处理场；
（七）开发房地产；
（八）其他损害淮阳龙湖保护的行为。
禁止行为 · 「景观控制区禁止下列行为：」
-/
def check_9205a9b4e796_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9205a9b4e796_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9205a9b4e796_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9205a9b4e796_26, and_assoc]
example : (check_9205a9b4e796_26 false false false false false false false false, check_9205a9b4e796_26 false false false false false false false true, check_9205a9b4e796_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第二十八条　一级保护区除第二十六条、第二十七条禁止的行为外，禁止下列行为：
（一）游客、游船进入；
（二）闪烁射灯和使用强光照射；
（三）燃放烟花爆竹、鸣笛、制造高分贝噪声污染；
（四）其他损害淮阳龙湖保护的行为。
禁止行为 · 「一级保护区除第二十六条、第二十七条禁止的行为外，禁止下列行为：」
-/
def check_9205a9b4e796_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9205a9b4e796_28 (x1 x2 x3 x4 : Bool) :
    check_9205a9b4e796_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9205a9b4e796_28, and_assoc]
example : (check_9205a9b4e796_28 false false false false, check_9205a9b4e796_28 false false false true, check_9205a9b4e796_28 true false false false) =
    (false, true, true) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第四十一条　违反本条例第二十六条规定的，按以下规定处罚：
（一）违反第一项、第四项规定的，责令停止侵害，恢复原状，并处五百元以上三千元以下的罚款；造成损失的，依法承担赔偿责任。
（二）违反第二项规定野炊的，处五百元以上五千元以下的罚款；超过规定范围和标准用火、燃香点烛或者焚烧祭祀用品的，责令停止违法行为，并处一百元以上一千元以下的罚款。
（三）违反第三项规定的，责令限期处理或者予以没收；拒不处理的，禽类每只处二十元以上五十元以下的罚款，畜类每头处五十元以上一百元以下的罚款。
（四）违反第六项规定的，责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
（五）违反第七项规定的，责令停止违法行为，限期恢复原状，并处十万元以上五十万元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_9205a9b4e796_41 := inBand 50000 300000
theorem rule_9205a9b4e796_41 (fen : Nat) :
    check_9205a9b4e796_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_9205a9b4e796_41 49999, check_9205a9b4e796_41 50000, check_9205a9b4e796_41 300000, check_9205a9b4e796_41 300001) =
    (false, true, true, false) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第四十二条　违反本条例第二十七条规定，责令停止违法行为，没收违法所得，并按下列规定处罚：
（一）违反第一项规定的，处二百元以上二千元以下的罚款。
（二）违反第二项规定的，处二百元以上一千元以下的罚款。
（三）违反第六项规定的，处二万元以上十万元以下的罚款。
（四）违反第七项规定的，处二百元以上二千元以下的罚款。
（五）违反第八项规定，向淮阳龙湖水域倾倒餐厨垃圾的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经淮阳区人民政府批准，责令停业、关闭。
（六）违反第九项规定的，处二千元以上二万元以下的罚款。
（七）违反第十项规定的，限期恢复原状，处五万元以上十万元以下的罚款。
（八）违反第十一项规定的，处五百元以上二千元以下的罚款；造成严重后果的，处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_9205a9b4e796_42 := inBand 20000 100000
theorem rule_9205a9b4e796_42 (fen : Nat) :
    check_9205a9b4e796_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9205a9b4e796_42 19999, check_9205a9b4e796_42 20000, check_9205a9b4e796_42 100000, check_9205a9b4e796_42 100001) =
    (false, true, true, false) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第四十三条　违反本条例第二十八条规定的，按以下规定处罚：
（一）违反第一项规定的，处二千元以上二万元以下的罚款。
（二）违反第二项、第三项规定的，处五十元以上五百元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_9205a9b4e796_43 := inBand 200000 2000000
theorem rule_9205a9b4e796_43 (fen : Nat) :
    check_9205a9b4e796_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9205a9b4e796_43 199999, check_9205a9b4e796_43 200000, check_9205a9b4e796_43 2000000, check_9205a9b4e796_43 2000001) =
    (false, true, true, false) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第三十五条　禁止下列危害航道和通航安全的行为：
（一）在航道内设置渔具，种植水生植物，围河养殖；
（二）非法设置影响通航的电缆、缆绳或者其他设施；
（三）在航道内倾倒、堆放砂石、泥土、垃圾或者其他废弃物，排放污染物；
（四）危害或者损坏航标、标志标牌和通航建筑物等航道设施；
（五）在航标周围二十米范围内设置非交通、水利标志标牌；
（六）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油（气）、船舶维修、捕鱼等影响通航建筑物正常运行的活动；
（七）在引航道内设置码头、装卸设施、加油（气）站和履行公共管理事务以外的趸船；
（八）其他危害航道和通航安全的行为。
禁止行为 · 「禁止下列危害航道和通航安全的行为：」
-/
def check_d8893af754f2_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d8893af754f2_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d8893af754f2_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d8893af754f2_35, and_assoc]
example : (check_d8893af754f2_35 false false false false false false false false, check_d8893af754f2_35 false false false false false false false true, check_d8893af754f2_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第三十七条　船舶过闸应当如实申报船名、船舶类型、船舶实际吃水深度和货种等信息，办理船舶过闸登记手续，服从调度指挥，遵守有关船舶过闸管理规定。
船舶过闸时，禁止下列行为：
（一）未经登记、调度强行进闸，或者冒名登记过闸；
（二）进出船闸时抢档、超越其他船舶；
（三）进出闸室时抛锚、拖锚；
（四）擅自在闸室、闸口或者引航道内滞留；
（五）不在指定的靠船墩或者闸室档位停靠；
（六）装运危险品的船舶不按照指定水域停靠；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「船舶过闸时，禁止下列行为：」
-/
def check_d8893af754f2_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d8893af754f2_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d8893af754f2_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d8893af754f2_37, and_assoc]
example : (check_d8893af754f2_37 false false false false false false false, check_d8893af754f2_37 false false false false false false true, check_d8893af754f2_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第五十二条　违反本条例第十七条第二款规定，建设单位未按照国家标准和技术要求设置航标的，由港航管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d8893af754f2_52 := inBand 200000 1000000
theorem rule_d8893af754f2_52 (fen : Nat) :
    check_d8893af754f2_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d8893af754f2_52 199999, check_d8893af754f2_52 200000, check_d8893af754f2_52 1000000, check_d8893af754f2_52 1000001) =
    (false, true, true, false) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第五十三条　违反本条例第二十三条第一款规定，未经许可从事港口经营，责令停止经营，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；不足十万元的，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d8893af754f2_53 := inBand 10000000 20000000
theorem rule_d8893af754f2_53 (fen : Nat) :
    check_d8893af754f2_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d8893af754f2_53 9999999, check_d8893af754f2_53 10000000, check_d8893af754f2_53 20000000, check_d8893af754f2_53 20000001) =
    (false, true, true, false) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第五十四条　违反本条例第三十五条规定，危害航道和通航安全的，责令限期改正；逾期不改正的，对单位处五千元以上五万元以下罚款；对个人处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d8893af754f2_54 := inBand 500000 5000000
theorem rule_d8893af754f2_54 (fen : Nat) :
    check_d8893af754f2_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d8893af754f2_54 499999, check_d8893af754f2_54 500000, check_d8893af754f2_54 5000000, check_d8893af754f2_54 5000001) =
    (false, true, true, false) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第五十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_d8893af754f2_58 := reached 20220301
theorem rule_d8893af754f2_58 (d : Nat) (h : check_d8893af754f2_58 d) (later : Nat) (le : d ≤ later) :
    check_d8893af754f2_58 later := reached_later h le
example : ¬ check_d8893af754f2_58 20220228 ∧ check_d8893af754f2_58 20220301 := by
  unfold check_d8893af754f2_58 reached
  decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第二十八条　违反本条例第十二条第一款规定，新安装电梯和公众聚集场所在用电梯未在轿厢内设置符合有关规定和标准的视频监控设施的，未配置备用电源或者电梯自动救援操作装置的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_088736a29cc9_28 := inBand 1000000 3000000
theorem rule_088736a29cc9_28 (fen : Nat) :
    check_088736a29cc9_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_088736a29cc9_28 999999, check_088736a29cc9_28 1000000, check_088736a29cc9_28 3000000, check_088736a29cc9_28 3000001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第二十九条　违反本条例第十四条规定，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_088736a29cc9_29 := inBand 1000000 3000000
theorem rule_088736a29cc9_29 (fen : Nat) :
    check_088736a29cc9_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_088736a29cc9_29 999999, check_088736a29cc9_29 1000000, check_088736a29cc9_29 3000000, check_088736a29cc9_29 3000001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第三十条　违反本条例第十六条第一款第五项、第六项规定，责令限期改正;逾期未改正的，未确保紧急报警、视频监控装置有效使用或者视频图像信息保存期限少于三十日的，处二千元以上五千元以下罚款；在电梯轿厢内安装电子广告显示屏等设施，影响电梯使用安全的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_088736a29cc9_30 := inBand 200000 500000
theorem rule_088736a29cc9_30 (fen : Nat) :
    check_088736a29cc9_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_088736a29cc9_30 199999, check_088736a29cc9_30 200000, check_088736a29cc9_30 500000, check_088736a29cc9_30 500001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第三十一条　违反本条例第十七条第二款规定的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_088736a29cc9_31 := inBand 1000000 5000000
theorem rule_088736a29cc9_31 (fen : Nat) :
    check_088736a29cc9_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_088736a29cc9_31 999999, check_088736a29cc9_31 1000000, check_088736a29cc9_31 5000000, check_088736a29cc9_31 5000001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第三十二条　违反本条例第二十一条第七项规定的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_088736a29cc9_32 := inBand 1000000 3000000
theorem rule_088736a29cc9_32 (fen : Nat) :
    check_088736a29cc9_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_088736a29cc9_32 999999, check_088736a29cc9_32 1000000, check_088736a29cc9_32 3000000, check_088736a29cc9_32 3000001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第三十五条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_088736a29cc9_35 := reached 20221101
theorem rule_088736a29cc9_35 (d : Nat) (h : check_088736a29cc9_35 d) (later : Nat) (le : d ≤ later) :
    check_088736a29cc9_35 later := reached_later h le
example : ¬ check_088736a29cc9_35 20221031 ∧ check_088736a29cc9_35 20221101 := by
  unfold check_088736a29cc9_35 reached
  decide

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文
第三十四条　贾鲁河流域禁止下列行为：
（一）在河道管理范围内设置拦河渔具；堆放、倾倒、掩埋、弃置、处理固体废物、畜禽粪污、病死畜禽或者其他污染物；
（二）向水体排放油类、酸液、碱液、剧毒废液或者排放、倾倒工业废渣、垃圾等废弃物；
（三）在河道内清洗装贮过油类或者有毒污染物的车辆、容器、包装物；
（四）使用禁用的农药，向河道内丢弃农药、农药包装物；
（五）在养殖业中使用禁用的药品和其他化合物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「贾鲁河流域禁止下列行为：」
-/
def check_d6b620e80e3c_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d6b620e80e3c_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d6b620e80e3c_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d6b620e80e3c_34, and_assoc]
example : (check_d6b620e80e3c_34 false false false false false false, check_d6b620e80e3c_34 false false false false false true, check_d6b620e80e3c_34 true false false false false false) =
    (false, true, true) := by decide

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文
第三十九条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植阻碍行洪的林木和高杆植物；
（三）非法采石、采砂、取土、爆破；
（四）损毁堤防、护岸、闸坝等水工程建筑物以及防汛设施、水文监测和测量设施；
（五）其他危害河岸堤防安全和妨碍河道行洪的行为。
禁止行为 · 「在河道管理范围内，禁止下列行为：」
-/
def check_d6b620e80e3c_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d6b620e80e3c_39 (x1 x2 x3 x4 x5 : Bool) :
    check_d6b620e80e3c_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d6b620e80e3c_39, and_assoc]
example : (check_d6b620e80e3c_39 false false false false false, check_d6b620e80e3c_39 false false false false true, check_d6b620e80e3c_39 true false false false false) =
    (false, true, true) := by decide

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文
第五十二条　违反本条例第三十九条规定的，由水行政主管部门责令停止违法行为，采取补救措施，按照下列规定予以处理：
（一）违反第一项规定的，限期恢复原状；逾期不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，处一万元以上十万元以下罚款；
（二）违反第二项规定的，限期清除；逾期不清除的，每亩处二百元以上二千元以下罚款，但罚款总额最高不超过五万元；
（三）违反第三项规定的，没收违法所得，并处一万元以上五万元以下罚款；
（四）违反第四项规定的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d6b620e80e3c_52 := inBand 1000000 10000000
theorem rule_d6b620e80e3c_52 (fen : Nat) :
    check_d6b620e80e3c_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d6b620e80e3c_52 999999, check_d6b620e80e3c_52 1000000, check_d6b620e80e3c_52 10000000, check_d6b620e80e3c_52 10000001) =
    (false, true, true, false) := by decide

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文
第三十条　禁止在高标准农田区域内从事下列行为：
（一）闲置、荒芜；
（二）建窑、建房、建坟、挖沙、取土、堆放固体废弃物等；
（三）发展林果业、挖塘养鱼等；
（四）侵占、损毁高标准农田设施；
（五）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的废渣等；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止在高标准农田区域内从事下列行为：」
-/
def check_04415d1bb956_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04415d1bb956_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04415d1bb956_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04415d1bb956_30, and_assoc]
example : (check_04415d1bb956_30 false false false false false false, check_04415d1bb956_30 false false false false false true, check_04415d1bb956_30 true false false false false false) =
    (false, true, true) := by decide

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文
第五十条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_35dabc10bc83_50 := reached 20240301
theorem rule_35dabc10bc83_50 (d : Nat) (h : check_35dabc10bc83_50 d) (later : Nat) (le : d ≤ later) :
    check_35dabc10bc83_50 later := reached_later h le
example : ¬ check_35dabc10bc83_50 20240229 ∧ check_35dabc10bc83_50 20240301 := by
  unfold check_35dabc10bc83_50 reached
  decide

end LocalLaw.Supplement
