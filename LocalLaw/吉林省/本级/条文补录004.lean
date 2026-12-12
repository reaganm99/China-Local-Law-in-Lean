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

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十九条　违反本条例第五十六条规定，在河道管理范围内倾倒、堆放、丢弃、遗撒矿渣、石渣、煤灰、泥土、畜禽尸体、粪污、农作物秸秆、生活垃圾、建筑垃圾等废弃物的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下罚款；单位违反第五十六条规定，情节严重的，报经有批准权的人民政府批准，责令停业、关闭。逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_219ff7648ca9_89 := inBand 2000000 20000000
theorem rule_219ff7648ca9_89 (fen : Nat) :
    check_219ff7648ca9_89 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_219ff7648ca9_89 1999999, check_219ff7648ca9_89 2000000, check_219ff7648ca9_89 20000000, check_219ff7648ca9_89 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第九十条　违反本条例第六十一条第二款规定，地表水资源开发利用项目未按照环境影响评价要求执行最小生态下泄流量的规定，或者新建、扩建、改建地表水资源开发利用项目未安装下泄流量设施的，由县级以上人民政府生态环境主管部门责令限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_219ff7648ca9_90 := inBand 1000000 10000000
theorem rule_219ff7648ca9_90 (fen : Nat) :
    check_219ff7648ca9_90 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_219ff7648ca9_90 999999, check_219ff7648ca9_90 1000000, check_219ff7648ca9_90 10000000, check_219ff7648ca9_90 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第九十一条　违反本条例第六十五条第二款规定，新建、改建、扩建项目的节水设施没有建成或者没有达到国家规定的要求，擅自投产、使用的，由县级以上人民政府有关部门或者流域管理机构依据职权，责令停止使用，限期改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_219ff7648ca9_91 := inBand 5000000 10000000
theorem rule_219ff7648ca9_91 (fen : Nat) :
    check_219ff7648ca9_91 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_219ff7648ca9_91 4999999, check_219ff7648ca9_91 5000000, check_219ff7648ca9_91 10000000, check_219ff7648ca9_91 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第二十一条　建设单位应当按照国家强制性标准和规范，组织对新建住宅区、住宅建筑、商务楼宇等建设项目内配套建设的通信设施进行验收，并于验收合格后十五日内，将验收文件报所在地通信主管部门备案。
未经验收或者验收不合格的，电信业务经营者不得将其接入公用通信网。
日数余量 · 「十五日内」
-/
def check_f9868d94c22d_21 := remaining .day 15
theorem rule_f9868d94c22d_21 (used : Nat) :
    (∃ r : Int, check_f9868d94c22d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f9868d94c22d_21 .day 14, check_f9868d94c22d_21 .day 15, check_f9868d94c22d_21 .day 16, check_f9868d94c22d_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第四十条　有下列行为之一的，由省通信主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款：
（一）违反本条例第二十条第一款规定，不能满足多家电信业务经营者平等接入要求的；
（二）违反本条例第二十九条规定，未采取必要的安全防护措施，造成通信设施损坏或者阻断通信的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f9868d94c22d_40 := inBand 2000000 10000000
theorem rule_f9868d94c22d_40 (fen : Nat) :
    check_f9868d94c22d_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f9868d94c22d_40 1999999, check_f9868d94c22d_40 2000000, check_f9868d94c22d_40 10000000, check_f9868d94c22d_40 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第四十一条　有下列行为之一，非法阻挠或者妨碍电信业务经营者向用户提供公共电信服务的，由省通信主管部门责令改正，处一万元以上十万元以下的罚款：
（一）违反本条例第二十条第一款规定，向电信业务经营者收取费用或者设置不合理条件的；
（二）违反本条例第二十条第二款规定，以签订排他性协议等方式限制其他电信业务经营者平等接入的；
（三）违反本条例第三十一条第二款，非法阻碍通信设施维护管理的。
任一情形 · 「有下列行为之一，非法阻挠或者妨碍电信业务经营者向用户提供公共电信服务的，由省通信主管部门责令改正，处一万元以上十万元以下的罚款：」
-/
def check_f9868d94c22d_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9868d94c22d_41 (x1 x2 x3 : Bool) :
    check_f9868d94c22d_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9868d94c22d_41, and_assoc]
example : (check_f9868d94c22d_41 false false false, check_f9868d94c22d_41 false false true, check_f9868d94c22d_41 true false false) =
    (false, true, true) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第四十二条　违反本条例第二十一条第一款规定，建设单位未将建设项目配套通信设施验收文件报送备案的，由省通信主管部门依照《建设工程质量管理条例》给予处罚。
违反本条例第二十一条第二款规定，电信业务经营者将未经验收或者验收不合格的配套通信设施接入公用电信网的，由省通信主管部门责令改正；拒不改正或者已经造成危害后果的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f9868d94c22d_42 := inBand 2000000 5000000
theorem rule_f9868d94c22d_42 (fen : Nat) :
    check_f9868d94c22d_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f9868d94c22d_42 1999999, check_f9868d94c22d_42 2000000, check_f9868d94c22d_42 5000000, check_f9868d94c22d_42 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第四十三条　违反本条例第三十二条规定，实施危害通信设施安全的行为的，由省通信主管部门责令改正，对个人可以处一千元以上五千元以下罚款，对单位可以处二万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f9868d94c22d_43 := inBand 100000 500000
theorem rule_f9868d94c22d_43 (fen : Nat) :
    check_f9868d94c22d_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f9868d94c22d_43 99999, check_f9868d94c22d_43 100000, check_f9868d94c22d_43 500000, check_f9868d94c22d_43 500001) =
    (false, true, true, false) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第四十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_f9868d94c22d_46 := reached 20230901
theorem rule_f9868d94c22d_46 (d : Nat) (h : check_f9868d94c22d_46 d) (later : Nat) (le : d ≤ later) :
    check_f9868d94c22d_46 later := reached_later h le
example : ¬ check_f9868d94c22d_46 20230831 ∧ check_f9868d94c22d_46 20230901 := by
  unfold check_f9868d94c22d_46 reached
  decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文
第三十二条　客运站与客运经营者签订或者变更服务合同，应当在10日内报交通运输主管部门备案。交通运输主管部门发现合同违法或者显失公平的，应当建议双方当事人修改。
日数余量 · 「10日内」
-/
def check_116a26f32e0c_32 := remaining .day 10
theorem rule_116a26f32e0c_32 (used : Nat) :
    (∃ r : Int, check_116a26f32e0c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_116a26f32e0c_32 .day 9, check_116a26f32e0c_32 .day 10, check_116a26f32e0c_32 .day 11, check_116a26f32e0c_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文
第五十三条　违反本条例，有下列行为之一的，由交通运输主管部门责令限期改正，处一千元以上二千元以下的罚款；情节严重的，由原许可机关吊销其经营许可：
（一）道路运输经营者和道路运输相关业务经营者拒绝下达的抢险、救灾、处置突发事件等紧急道路运输任务和指令性计划运输任务的；
（二）专业运输瓶装液化气等压缩气体，未采用厢式专用车辆，或者未按规定在车体上喷涂标志的；
（三）客运经营者未按照批准的线路、班次、停靠站点营运，站外揽客、途中甩客或者擅自暂停、终止客运经营的；
（四）客运经营者不服从交通运输主管部门在节假日等客流高峰期运力不足时统一调度的。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_116a26f32e0c_53 := inBand 100000 200000
theorem rule_116a26f32e0c_53 (fen : Nat) :
    check_116a26f32e0c_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_116a26f32e0c_53 99999, check_116a26f32e0c_53 100000, check_116a26f32e0c_53 200000, check_116a26f32e0c_53 200001) =
    (false, true, true, false) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文
第五十四条　违反本条例，客运经营者擅自出租、转让客运班线经营权的，由交通运输主管部门责令停止违法行为，处二千元以上一万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_116a26f32e0c_54 := inBand 200000 1000000
theorem rule_116a26f32e0c_54 (fen : Nat) :
    check_116a26f32e0c_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_116a26f32e0c_54 199999, check_116a26f32e0c_54 200000, check_116a26f32e0c_54 1000000, check_116a26f32e0c_54 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文
第五十五条　违反本条例，有下列行为之一的，由交通运输主管部门责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）客运站经营者未经许可设立分站的；
（二）机动车维修经营者不具备汽车整车维修条件承接特约维修服务的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_116a26f32e0c_55 := inBand 2000000 5000000
theorem rule_116a26f32e0c_55 (fen : Nat) :
    check_116a26f32e0c_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_116a26f32e0c_55 1999999, check_116a26f32e0c_55 2000000, check_116a26f32e0c_55 5000000, check_116a26f32e0c_55 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第五十四条　违反本条例规定，经营快递业务的企业有下列行为之一的，由邮政管理部门责令改正，给予警告或者通报批评，可以并处一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款：
（一）未经用户同意代为确认收到快件的；
（二）未经用户同意将快件投递到智能快件箱、快递服务站等快递末端服务设施的；
（三）抛扔快件、踩踏快件的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_efd5e265efff_54 := inBand 1000000 3000000
theorem rule_efd5e265efff_54 (fen : Nat) :
    check_efd5e265efff_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_efd5e265efff_54 999999, check_efd5e265efff_54 1000000, check_efd5e265efff_54 3000000, check_efd5e265efff_54 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第五十五条　违反本条例规定，邮政企业未按照规定向邮政管理部门报送邮政普遍服务质量自查结果的，由邮政管理部门责令限期改正，可以给予警告；逾期不改正的，处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_efd5e265efff_55 := inBand 300000 1000000
theorem rule_efd5e265efff_55 (fen : Nat) :
    check_efd5e265efff_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_efd5e265efff_55 299999, check_efd5e265efff_55 300000, check_efd5e265efff_55 1000000, check_efd5e265efff_55 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第五十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_efd5e265efff_57 := reached 20250301
theorem rule_efd5e265efff_57 (d : Nat) (h : check_efd5e265efff_57 d) (later : Nat) (le : d ≤ later) :
    check_efd5e265efff_57 later := reached_later h le
example : ¬ check_efd5e265efff_57 20250228 ∧ check_efd5e265efff_57 20250301 := by
  unfold check_efd5e265efff_57 reached
  decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文
第五十二条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_72b5d14dd88c_52 := reached 20210901
theorem rule_72b5d14dd88c_52 (d : Nat) (h : check_72b5d14dd88c_52 d) (later : Nat) (le : d ≤ later) :
    check_72b5d14dd88c_52 later := reached_later h le
example : ¬ check_72b5d14dd88c_52 20210831 ∧ check_72b5d14dd88c_52 20210901 := by
  unfold check_72b5d14dd88c_52 reached
  decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文
第五十四条　违反本条例规定，有下列行为之一的，由县级以上地震工作主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任:
（一）侵占、毁损、拆除或者擅自移动地震、火山监测设施的；
（二）危害地震、火山观测环境，干扰和妨碍地震、火山监测设施正常运行的；
（三）破坏典型地震、火山遗址、遗迹的。
单位有前款所列违法行为，情节严重的，处二万元以上二十万元以下的罚款；个人有前款所列违法行为，情节严重的，处二千元以下的罚款。违反治安管理规定的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2d817a16367d_54 := inBand 2000000 20000000
theorem rule_2d817a16367d_54 (fen : Nat) :
    check_2d817a16367d_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2d817a16367d_54 1999999, check_2d817a16367d_54 2000000, check_2d817a16367d_54 20000000, check_2d817a16367d_54 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文
第五十五条　违反本条例规定，未按照要求增建抗干扰设施或者新建地震、火山监测设施的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2d817a16367d_55 := inBand 2000000 20000000
theorem rule_2d817a16367d_55 (fen : Nat) :
    check_2d817a16367d_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2d817a16367d_55 1999999, check_2d817a16367d_55 2000000, check_2d817a16367d_55 20000000, check_2d817a16367d_55 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文
第二十六条　违反本条例第十一条规定，干扰和破坏陆生野生动物生息繁衍的，由县级以上陆生野生动物保护主管部门责令停止违法行为，并予以警告；在陆生野生动物重要栖息地干扰和破坏陆生野生动物生息繁衍且拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_47e0ed5558c2_26 := inBand 200000 1000000
theorem rule_47e0ed5558c2_26 (fen : Nat) :
    check_47e0ed5558c2_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_47e0ed5558c2_26 199999, check_47e0ed5558c2_26 200000, check_47e0ed5558c2_26 1000000, check_47e0ed5558c2_26 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文
第二十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_47e0ed5558c2_28 := reached 20240301
theorem rule_47e0ed5558c2_28 (d : Nat) (h : check_47e0ed5558c2_28 d) (later : Nat) (le : d ≤ later) :
    check_47e0ed5558c2_28 later := reached_later h le
example : ¬ check_47e0ed5558c2_28 20240229 ∧ check_47e0ed5558c2_28 20240301 := by
  unfold check_47e0ed5558c2_28 reached
  decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第十条　代表性项目应当符合下列条件：
（一）具有历史、文学、艺术、科学价值；
（二）具有优秀传统文化的典型性、代表性；
（三）具有在一定群体或者地域范围内世代传承、传播的特点；
（四）具有地域或者民族特色，在本行政区域内有较大影响。
全部条件 · 「代表性项目应当符合下列条件：」
-/
def check_fbe185460fad_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_fbe185460fad_10 (x1 x2 x3 x4 : Bool) :
    check_fbe185460fad_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_fbe185460fad_10, and_assoc]
example : (check_fbe185460fad_10 true true true true, check_fbe185460fad_10 true true true false, check_fbe185460fad_10 false true true true) =
    (true, false, false) := by decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第十九条　传承人应当符合下列条件：
（一）熟练掌握项目的技艺；
（二）在一定的区域或者领域内被公认具有代表性、权威性、影响力；
（三）积极开展传承活动，培养传承人。
全部条件 · 「传承人应当符合下列条件：」
-/
def check_fbe185460fad_19 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_fbe185460fad_19 (x1 x2 x3 : Bool) :
    check_fbe185460fad_19 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_fbe185460fad_19, and_assoc]
example : (check_fbe185460fad_19 true true true, check_fbe185460fad_19 true true false, check_fbe185460fad_19 false true true) =
    (true, false, false) := by decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第三十二条　本条例自2017年6月1日起施行。
施行日 · 「本条例自2017年6月1日起施行。」
-/
def check_fbe185460fad_32 := reached 20170601
theorem rule_fbe185460fad_32 (d : Nat) (h : check_fbe185460fad_32 d) (later : Nat) (le : d ≤ later) :
    check_fbe185460fad_32 later := reached_later h le
example : ¬ check_fbe185460fad_32 20170531 ∧ check_fbe185460fad_32 20170601 := by
  unfold check_fbe185460fad_32 reached
  decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第十六条　县级以上人民政府预算经本级人民代表大会批准后，本级人民政府财政部门在二十日内向本级各部门批复预算。各部门在接到本级人民政府财政部门的批复后十五日内向所属各单位批复预算。
日数余量 · 「十五日内」
-/
def check_18f635aab24a_16 := remaining .day 15
theorem rule_18f635aab24a_16 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_18f635aab24a_16 .day 14, check_18f635aab24a_16 .day 15, check_18f635aab24a_16 .day 16, check_18f635aab24a_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第十七条　各级人民政府预算经本级人民代表大会批准后的二十日内，县级以上人民政府财政部门及乡（镇）人民政府将预算报告及报表向社会公开；本级人民代表大会常务委员会、乡（镇）人民代表大会主席团将批准预算的决议以及审查结果报告向社会公开。
一般公共预算支出按其功能分类公开到项，基本支出按其经济性质分类公开到款，对下一般性转移支付公开到地区、专项转移支付公开到地区和项目；政府性基金预算、国有资本经营预算、社会保险基金预算支出按其功能分类公开到项。
日数余量 · 「二十日内」
-/
def check_18f635aab24a_17 := remaining .day 20
theorem rule_18f635aab24a_17 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18f635aab24a_17 .day 19, check_18f635aab24a_17 .day 20, check_18f635aab24a_17 .day 21, check_18f635aab24a_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第二十五条　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构在本级人民代表大会常务委员会会议结束后五日内，整理常务委员会组成人员的审议意见，转交本级人民政府研究处理。县级以上人民政府在规定的期限内向本级人民代表大会常务委员会报告研究处理情况。
日数余量 · 「五日内」
-/
def check_18f635aab24a_25 := remaining .day 5
theorem rule_18f635aab24a_25 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_18f635aab24a_25 .day 4, check_18f635aab24a_25 .day 5, check_18f635aab24a_25 .day 6, check_18f635aab24a_25 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第二十六条　县级以上人民政府财政部门在本级人民代表大会常务委员会会议结束后的二十日内，将经审议的预算执行情况报告及报表、有关决议的执行情况以及审议意见的研究处理情况向社会公开。
日数余量 · 「二十日内」
-/
def check_18f635aab24a_26 := remaining .day 20
theorem rule_18f635aab24a_26 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18f635aab24a_26 .day 19, check_18f635aab24a_26 .day 20, check_18f635aab24a_26 .day 21, check_18f635aab24a_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第三十二条　县级以上人民代表大会常务委员会、乡（镇）人民代表大会批准预算调整方案后的二十日内，县级以上人民政府财政部门和乡（镇）人民政府将预算调整方案向社会公开；县级以上人民代表大会常务委员会、乡（镇）人大主席团将批准调整预算的决议向社会公开。
日数余量 · 「二十日内」
-/
def check_18f635aab24a_32 := remaining .day 20
theorem rule_18f635aab24a_32 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18f635aab24a_32 .day 19, check_18f635aab24a_32 .day 20, check_18f635aab24a_32 .day 21, check_18f635aab24a_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第三十八条　县级以上人民政府决算经批准后，本级人民政府财政部门在二十日内向本级各部门批复决算。各部门在接到本级人民政府财政部门的批复后十五日内向所属单位批复决算。
日数余量 · 「十五日内」
-/
def check_18f635aab24a_38 := remaining .day 15
theorem rule_18f635aab24a_38 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_18f635aab24a_38 .day 14, check_18f635aab24a_38 .day 15, check_18f635aab24a_38 .day 16, check_18f635aab24a_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第三十九条　县级以上人民代表大会常务委员会、乡（镇）人民代表大会会议结束后的二十日内，县级以上人民政府财政部门和乡（镇）人民政府将决算报告及报表向社会公开。县级以上人民代表大会常务委员会、乡（镇）人民代表大会主席团将批准决算的决议以及审查结果报告向社会公开。
日数余量 · 「二十日内」
-/
def check_18f635aab24a_39 := remaining .day 20
theorem rule_18f635aab24a_39 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18f635aab24a_39 .day 19, check_18f635aab24a_39 .day 20, check_18f635aab24a_39 .day 21, check_18f635aab24a_39 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第四十条　经县级以上人民代表大会常务委员会和乡（镇）人民代表大会批准的决算，自批准之日起三十日内报上一级人民代表大会常务委员会备案。
县级以上人民代表大会及其常务委员会和乡（镇）人民代表大会作出的有关决算的决议，自公布之日起三十日内报上一级人民代表大会常务委员会备案。
县级以上人民政府作出的关于决算的决定、命令，自公布之日起三十日内报本级人民代表大会常务委员会备案。
日数余量 · 「自批准之日起三十日内」
-/
def check_18f635aab24a_40 := remaining .day 30
theorem rule_18f635aab24a_40 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_18f635aab24a_40 .day 29, check_18f635aab24a_40 .day 30, check_18f635aab24a_40 .day 31, check_18f635aab24a_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第五十条　县级以上人民政府财政部门批复的部门预算、决算，由各部门在批复后的二十日内向社会公开。重点说明机关运行经费、重点支出的安排使用和绩效情况，政府采购情况，决算数与年初预算数、上一年决算数相比增减变化情况等。
日数余量 · 「二十日内」
-/
def check_18f635aab24a_50 := remaining .day 20
theorem rule_18f635aab24a_50 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18f635aab24a_50 .day 19, check_18f635aab24a_50 .day 20, check_18f635aab24a_50 .day 21, check_18f635aab24a_50 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第五十五条　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构在本级人民代表大会常务委员会会议结束后五日内，整理常务委员会组成人员对审计工作报告、专项审计结果报告的审议意见，经主任会议审定后，转交本级人民政府研究处理。本级人民政府在规定的期限内向本级人民代表大会常务委员会报告研究处理情况。
日数余量 · 「五日内」
-/
def check_18f635aab24a_55 := remaining .day 5
theorem rule_18f635aab24a_55 (used : Nat) :
    (∃ r : Int, check_18f635aab24a_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_18f635aab24a_55 .day 4, check_18f635aab24a_55 .day 5, check_18f635aab24a_55 .day 6, check_18f635aab24a_55 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第十四条　食品小作坊、小餐饮店、小食杂店和食品摊贩的登记、备案事项在登记、备案有效期内发生变更的，应当在变更后的十个工作日内向原登记、备案部门申请变更。
工作日数余量 · 「十个工作日内」
-/
def check_3ca79ad0afe8_14 := remaining .workday 10
theorem rule_3ca79ad0afe8_14 (used : Nat) :
    (∃ r : Int, check_3ca79ad0afe8_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3ca79ad0afe8_14 .workday 9, check_3ca79ad0afe8_14 .workday 10, check_3ca79ad0afe8_14 .workday 11, check_3ca79ad0afe8_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二十三条　食品小作坊从事食品生产经营，应当符合下列条件：
（一）具有与食品原料处理和食品加工、包装、贮存的食品品种、数量相适应的生产加工等场所，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）具有与生产经营的食品品种、数量相适应的消毒、更衣、盥洗、采光、照明、通风、防尘、防蝇、防鼠、防虫、洗涤设备或者设施，以及存放垃圾和废弃物的设施；
（三）有食品安全管理人员和保证食品安全的管理制度；
（四）生产加工区应当满足设备布局和工艺流程的基本要求，加工场所面积与生产能力相适应，并与生活场所相分隔；
（五）法律、法规规定的其他条件。
全部条件 · 「食品小作坊从事食品生产经营，应当符合下列条件：」
-/
def check_3ca79ad0afe8_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_3ca79ad0afe8_23 (x1 x2 x3 x4 x5 : Bool) :
    check_3ca79ad0afe8_23 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_3ca79ad0afe8_23, and_assoc]
example : (check_3ca79ad0afe8_23 true true true true true, check_3ca79ad0afe8_23 true true true true false, check_3ca79ad0afe8_23 false true true true true) =
    (true, false, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二十四条　从事小餐饮店经营，应当符合下列条件：
（一）具有与有毒、有害场所以及其他污染源保持规定距离的固定经营场所；
（二）食品经营场所设在室内，卫生间不得设在食品处理区内；
（三）食品处理区的各功能区布局合理，粗加工、烹饪、餐具清洗消毒、食品原辅材料贮存等场所分区明确，可以有效防止食品在存放、操作中产生交叉污染；
（四）具有与加工经营食品相适应的冷冻冷藏、排烟、防尘、防鼠、防蝇、防虫害以及收集废水和废弃物的容器或者设施；
（五）加工操作场所设置专用清洗设施，其数量或者容量与加工食品的品种、数量相适应；
（六）有保证食品安全的管理制度；
（七）法律、法规规定的其他条件。
全部条件 · 「从事小餐饮店经营，应当符合下列条件：」
-/
def check_3ca79ad0afe8_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_3ca79ad0afe8_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3ca79ad0afe8_24 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_3ca79ad0afe8_24, and_assoc]
example : (check_3ca79ad0afe8_24 true true true true true true true, check_3ca79ad0afe8_24 true true true true true true false, check_3ca79ad0afe8_24 false true true true true true true) =
    (true, false, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二十五条　从事小食杂店经营，应当符合下列条件：
（一）具有与所销售的食品品种、数量相适应的场所和卫生防护设施；
（二）贮存食品的场所应当符合保证食品安全所需的温度、湿度等特殊要求；
（三）熟食和生食应当分区经营；
（四）法律、法规规定的其他条件。
全部条件 · 「从事小食杂店经营，应当符合下列条件：」
-/
def check_3ca79ad0afe8_25 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3ca79ad0afe8_25 (x1 x2 x3 x4 : Bool) :
    check_3ca79ad0afe8_25 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3ca79ad0afe8_25, and_assoc]
example : (check_3ca79ad0afe8_25 true true true true, check_3ca79ad0afe8_25 true true true false, check_3ca79ad0afe8_25 false true true true) =
    (true, false, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十一条　食品小作坊、小餐饮店、小食杂店违反本条例第十条、第十一条规定，未按照生产经营目录或者未经登记擅自从事生产经营活动的，由市场监督管理部门责令改正，可以处五百元以上二千元以下罚款；拒不改正的，没收违法所得和违法生产经营的食品，以及用于违法生产经营的工具、设备、原料等物品，可以处二千元以上一万元以下罚款。
食品摊贩违反本条例第十条、第十一条规定，未按照生产经营目录或者未经备案擅自从事食品经营活动的，由市场监督管理部门责令改正；拒不改正的，没收违法所得和违法经营的食品，可以处二百元以上一千元以下罚款；情节严重的，没收用于违法经营的工具、设备、原料等物品。
食品小作坊、小餐饮店、小食杂店未经登记和食品摊贩未经备案在户外公共场所从事食品经营的，由城市管理部门依照第一款、第二款规定处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3ca79ad0afe8_41 := inBand 50000 200000
theorem rule_3ca79ad0afe8_41 (fen : Nat) :
    check_3ca79ad0afe8_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3ca79ad0afe8_41 49999, check_3ca79ad0afe8_41 50000, check_3ca79ad0afe8_41 200000, check_3ca79ad0afe8_41 200001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十二条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第十六条规定，由市场监督管理部门对食品小作坊、小餐饮店、小食杂店处二千元以上二万元以下罚款，对食品摊贩处五百元以上二千元以下罚款，并由原登记、备案部门撤销登记证、备案卡，当事人三年内不得再次申请登记、备案。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3ca79ad0afe8_42 := inBand 200000 2000000
theorem rule_3ca79ad0afe8_42 (fen : Nat) :
    check_3ca79ad0afe8_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3ca79ad0afe8_42 199999, check_3ca79ad0afe8_42 200000, check_3ca79ad0afe8_42 2000000, check_3ca79ad0afe8_42 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十三条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第十七条规定，由市场监督管理部门责令改正，给予警告；拒不改正的，处二百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款，责令停产停业，直至由原登记、备案机关吊销登记证、备案卡。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3ca79ad0afe8_43 := inBand 20000 200000
theorem rule_3ca79ad0afe8_43 (fen : Nat) :
    check_3ca79ad0afe8_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3ca79ad0afe8_43 19999, check_3ca79ad0afe8_43 20000, check_3ca79ad0afe8_43 200000, check_3ca79ad0afe8_43 200001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十四条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第十九条第一项至第五项规定，由市场监督管理部门没收违法所得和违法生产经营的食品，处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款，责令停产停业，直至由原登记、备案机关吊销登记证、备案卡；违反第六项至第九项规定，由市场监督管理部门处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款，责令停产停业，直至由原登记、备案机关吊销登记证、备案卡。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3ca79ad0afe8_44 := inBand 200000 2000000
theorem rule_3ca79ad0afe8_44 (fen : Nat) :
    check_3ca79ad0afe8_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3ca79ad0afe8_44 199999, check_3ca79ad0afe8_44 200000, check_3ca79ad0afe8_44 2000000, check_3ca79ad0afe8_44 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十五条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第二十条规定，由市场监督管理部门责令改正，给予警告；拒不改正的，处二百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款，责令停产停业，直至由原登记、备案机关吊销登记证、备案卡。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3ca79ad0afe8_45 := inBand 20000 100000
theorem rule_3ca79ad0afe8_45 (fen : Nat) :
    check_3ca79ad0afe8_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3ca79ad0afe8_45 19999, check_3ca79ad0afe8_45 20000, check_3ca79ad0afe8_45 100000, check_3ca79ad0afe8_45 100001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十六条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第二十一条规定，由市场监督管理部门责令改正，给予警告；拒不改正的，对食品小作坊、小餐饮店、小食杂店处以五百元以上二千元以下罚款，对食品摊贩处以五十元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3ca79ad0afe8_46 := inBand 50000 200000
theorem rule_3ca79ad0afe8_46 (fen : Nat) :
    check_3ca79ad0afe8_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3ca79ad0afe8_46 49999, check_3ca79ad0afe8_46 50000, check_3ca79ad0afe8_46 200000, check_3ca79ad0afe8_46 200001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十七条　集中交易市场开办者、柜台出租者和展销会举办者违反本条例第二十二条规定，由市场监督管理部门责令改正，没收违法所得，并处一万元以上五万元以下罚款;造成严重后果的，责令停业，直至由原发证部门吊销许可证；使消费者的合法权益受到损害的，应当依法与食品经营者承担连带责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3ca79ad0afe8_47 := inBand 1000000 5000000
theorem rule_3ca79ad0afe8_47 (fen : Nat) :
    check_3ca79ad0afe8_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3ca79ad0afe8_47 999999, check_3ca79ad0afe8_47 1000000, check_3ca79ad0afe8_47 5000000, check_3ca79ad0afe8_47 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第四十九条　食品小作坊违反本条例第二十九条第一款规定，由市场监督管理部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款，责令停产停业，直至由原登记机关吊销登记证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3ca79ad0afe8_49 := inBand 20000 100000
theorem rule_3ca79ad0afe8_49 (fen : Nat) :
    check_3ca79ad0afe8_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3ca79ad0afe8_49 19999, check_3ca79ad0afe8_49 20000, check_3ca79ad0afe8_49 100000, check_3ca79ad0afe8_49 100001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第五十一条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第三十七条第二款、第三款规定，由有关主管部门按照各自职责分工责令改正，给予警告；违反第四款规定的，责令停产停业，没收违法所得，并处二千元以上一万元以下罚款；造成严重后果的，由原登记、备案机关吊销登记证、备案卡。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3ca79ad0afe8_51 := inBand 200000 1000000
theorem rule_3ca79ad0afe8_51 (fen : Nat) :
    check_3ca79ad0afe8_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3ca79ad0afe8_51 199999, check_3ca79ad0afe8_51 200000, check_3ca79ad0afe8_51 1000000, check_3ca79ad0afe8_51 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第五十三条　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查的，由有关主管部门依法责令停产停业，并处二千元以上二万元以下罚款；情节严重的，由原登记、备案机关吊销登记证、备案卡；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3ca79ad0afe8_53 := inBand 200000 2000000
theorem rule_3ca79ad0afe8_53 (fen : Nat) :
    check_3ca79ad0afe8_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3ca79ad0afe8_53 199999, check_3ca79ad0afe8_53 200000, check_3ca79ad0afe8_53 2000000, check_3ca79ad0afe8_53 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第二十九条　违反本本条例四条规定，采用破坏性开采方法开采矿泉水资源的，由县级以上人民政府地质矿产行政主管部门责令其改正；逾期未改正的，没收违法所得，并处以5万元以上8万元以下罚款；造成矿泉水资源严重破坏的，由原发证机关吊销采矿许可证，并处以相当于矿泉水资源损失价值10％以上50％以下罚款。
罚款区间 · 「5万元以上8万元以下罚款」
-/
def check_c29aecaf7aab_29 := inBand 5000000 8000000
theorem rule_c29aecaf7aab_29 (fen : Nat) :
    check_c29aecaf7aab_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (check_c29aecaf7aab_29 4999999, check_c29aecaf7aab_29 5000000, check_c29aecaf7aab_29 8000000, check_c29aecaf7aab_29 8000001) =
    (false, true, true, false) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第三十条　违反本条例第九条规定，未取得勘查许可证擅自从事矿泉水勘查的，由县级以上人民政府地质矿产行政主管部门责令其停止违法行为，予以警告，可以并处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_c29aecaf7aab_30 := inBand 5000000 10000000
theorem rule_c29aecaf7aab_30 (fen : Nat) :
    check_c29aecaf7aab_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c29aecaf7aab_30 4999999, check_c29aecaf7aab_30 5000000, check_c29aecaf7aab_30 10000000, check_c29aecaf7aab_30 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第三十一条　违反本条例第十六条规定，未取得采矿许可证进行矿泉水开发的，由县级以上人民政府地质矿产行政主管部门责令其停止违法行为，没收违法所得，并处以5万元以上8万元以下罚款；给国家、集体和他人造成损失的应当依法赔偿。
罚款区间 · 「5万元以上8万元以下罚款」
-/
def check_c29aecaf7aab_31 := inBand 5000000 8000000
theorem rule_c29aecaf7aab_31 (fen : Nat) :
    check_c29aecaf7aab_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (check_c29aecaf7aab_31 4999999, check_c29aecaf7aab_31 5000000, check_c29aecaf7aab_31 8000000, check_c29aecaf7aab_31 8000001) =
    (false, true, true, false) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第三十三条　违反本条例第十九条规定，超量开采或者超范围开采的，由县级以上人民政府地质矿产行政主管部门责令其停止违法行为，没收违法所得，并处以3万元以上5万元以下罚款；情节严重的，由原发证机关吊销采矿许可证。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_c29aecaf7aab_33 := inBand 3000000 5000000
theorem rule_c29aecaf7aab_33 (fen : Nat) :
    check_c29aecaf7aab_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_c29aecaf7aab_33 2999999, check_c29aecaf7aab_33 3000000, check_c29aecaf7aab_33 5000000, check_c29aecaf7aab_33 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第三十四条　违反本条例第二十二条规定，开发矿泉水资源的采矿权人不按规定提交年度报告、拒绝接受监督检查、弄虚作假的，由县级以上地质矿产行政主管部门责令其停止违法行为，予以警告，并处以3万元以上5万元以下罚款；情节严重的，由原发证机关吊销采矿许可证。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_c29aecaf7aab_34 := inBand 3000000 5000000
theorem rule_c29aecaf7aab_34 (fen : Nat) :
    check_c29aecaf7aab_34 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_c29aecaf7aab_34 2999999, check_c29aecaf7aab_34 3000000, check_c29aecaf7aab_34 5000000, check_c29aecaf7aab_34 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第十四条　在丸都山城、王陵及贵族墓葬保护范围内禁止下列行为：
（一）在设有禁止拍摄标志的区域擅自拍摄；
（二）擅自复制、拓印珍贵文物；
（三）在文物和保护设施、展示设施、标志、界碑上张贴、涂写、污损、刻划、攀登，或者将其移动；
（四）排放污水，倾倒垃圾；
（五）吸烟、野炊，燃放烟花、爆竹，焚烧冥纸、树叶、杂草；
（六）设置户外广告；
（七）存放易燃、易爆等危险物品；
（八）挖砂取土，修建人造景点和丧葬活动；
（九）法律、法规禁止的其他行为。
禁止行为 · 「在丸都山城、王陵及贵族墓葬保护范围内禁止下列行为：」
-/
def check_37f9f0266aea_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_37f9f0266aea_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_37f9f0266aea_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_37f9f0266aea_14, and_assoc]
example : (check_37f9f0266aea_14 false false false false false false false false false, check_37f9f0266aea_14 false false false false false false false false true, check_37f9f0266aea_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第三十二条　转让、抵押高句丽王城、王陵及贵族墓葬或者将其作为企业资产经营的，由省人民政府文物行政主管部门责令改正，没收违法所得，违法所得一万元以上的，并处违法所得二倍以上五倍以下罚款；违法所得不足一万元的，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_37f9f0266aea_32 := inBand 500000 2000000
theorem rule_37f9f0266aea_32 (fen : Nat) :
    check_37f9f0266aea_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_37f9f0266aea_32 499999, check_37f9f0266aea_32 500000, check_37f9f0266aea_32 2000000, check_37f9f0266aea_32 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第三十四条　违反本条例第十四条规定的，由集安市人民政府文物行政主管部门责令改正，予以警告，并按照下列规定给予处罚：
有第（一）项行为的，处二十元以上一百元以下罚款；有第（二）项行为的，处二千元以上二万元以下罚款；有第（三）项行为，处二百元以下罚款，造成损失的,依法承担赔偿责任；有第（四）项行为的，处一百元以上五百元以下罚款；有第（五）项行为的，处二百元以上五百元以下罚款；有第（六）项行为的，处一千元以上五千元以下罚款；有第（八）项行为的，处一百元以上五百元以下罚款，情节严重的，处五百元以上二千元以下罚款。
违反第十四条第（七）项行为的，由集安市人民政府公安机关按有关法律、法规的规定给予处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_37f9f0266aea_34 := inBand 2000 10000
theorem rule_37f9f0266aea_34 (fen : Nat) :
    check_37f9f0266aea_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_37f9f0266aea_34 1999, check_37f9f0266aea_34 2000, check_37f9f0266aea_34 10000, check_37f9f0266aea_34 10001) =
    (false, true, true, false) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第三十六条　违反本条例第十六条第一款规定，情节轻微，尚未构成犯罪的，由省人民政府文物行政主管部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_37f9f0266aea_36 := inBand 5000000 50000000
theorem rule_37f9f0266aea_36 (fen : Nat) :
    check_37f9f0266aea_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_37f9f0266aea_36 4999999, check_37f9f0266aea_36 5000000, check_37f9f0266aea_36 50000000, check_37f9f0266aea_36 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文
第十五条　高速公路上禁止下列行为：
（一）擅自安装、拆除、改动高速公路附属设施；
（二）丢弃、抛撒、擅自堆放物品，摆摊设点、打场晒粮、倾倒垃圾；
（三）作为检验机动车制动性能的试车场地；
（四）非机动车、行人进入，赶放家畜；
（五）在紧急停车道以外停车、上下人员、装卸货物；
（六）驾驶易损害路面的车辆；
（七）不按有关规定拖拽事故车辆、故障车辆；
（八）其他影响高速公路正常使用的行为。
禁止行为 · 「高速公路上禁止下列行为：」
-/
def check_b7611b55c640_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b7611b55c640_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b7611b55c640_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b7611b55c640_15, and_assoc]
example : (check_b7611b55c640_15 false false false false false false false false, check_b7611b55c640_15 false false false false false false false true, check_b7611b55c640_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文
第三十八条　违反本条例第六条第一款、第七条、第十一条规定，高速公路经营管理单位未按国家规定的技术规范和操作规程养护高速公路，或者不执行向省人民政府交通运输主管部门报备的高速公路养护工程计划，或者发生影响高速公路安全运行情况，不及时组织抢修或者采取措施排除险情的，由省人民政府交通运输主管部门责令改正；拒不改正的，责令停止收费；责令停止收费后三十日内仍未履行高速公路养护义务的，由省人民政府交通运输主管部门指定其他单位进行养护，养护费用由原经营管理单位承担。
高速公路经营管理单位因未依法履行养护义务，造成他人人身、财产损害的，应当予以赔偿。因受害人自身过错造成损害的，受害人分担相应的责任。
日数余量 · 「三十日内」
-/
def check_b7611b55c640_38 := remaining .day 30
theorem rule_b7611b55c640_38 (used : Nat) :
    (∃ r : Int, check_b7611b55c640_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b7611b55c640_38 .day 29, check_b7611b55c640_38 .day 30, check_b7611b55c640_38 .day 31, check_b7611b55c640_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文
第四十一条　违反本条例第十五条规定，影响高速公路正常使用的，由省人民政府交通运输主管部门责令停止违法行为；对情节较轻的，可以处五十元以上五百元以下的罚款；对情节严重的，可以处五百元以上二千元以下的罚款；对情节特别严重的，可以处二千元以上五千元以下的罚款；造成他人人身、财产损害的，依法承担民事责任。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_b7611b55c640_41 := inBand 5000 50000
theorem rule_b7611b55c640_41 (fen : Nat) :
    check_b7611b55c640_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b7611b55c640_41 4999, check_b7611b55c640_41 5000, check_b7611b55c640_41 50000, check_b7611b55c640_41 50001) =
    (false, true, true, false) := by decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文
第五十七条　违反本条例第三十四条第二款规定，盗挖、滥挖黑土的，由县级以上人民政府自然资源主管部门、农业农村主管部门按照职责责令限期改正或者治理，可以并处耕地开垦费的五倍以上十倍以下罚款，并从重处罚。
非法出售黑土的，由县级以上人民政府市场监督管理、农业农村、自然资源等部门按照职责分工没收非法出售的黑土和违法所得，并处每立方米五百元以上五千元以下罚款；明知是非法出售的黑土而购买的，没收非法购买的黑土，并处货值金额一倍以上三倍以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_39b7b0810824_57 := inBand 50000 500000
theorem rule_39b7b0810824_57 (fen : Nat) :
    check_39b7b0810824_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_39b7b0810824_57 49999, check_39b7b0810824_57 50000, check_39b7b0810824_57 500000, check_39b7b0810824_57 500001) =
    (false, true, true, false) := by decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文
第五十八条　违反本条例第三十四条第三款规定，在黑土地上擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物，由县级以上人民政府生态环境主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
前款规定的固体废物为危险废物的，处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_39b7b0810824_58 := inBand 10000000 100000000
theorem rule_39b7b0810824_58 (fen : Nat) :
    check_39b7b0810824_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_39b7b0810824_58 9999999, check_39b7b0810824_58 10000000, check_39b7b0810824_58 100000000, check_39b7b0810824_58 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文
第五十九条　违反本条例第三十四条第四款规定，违法生产和销售国家明令禁止的农业投入品的，由县级以上人民政府确定的监督管理部门责令停止生产和销售，没收违法生产、销售的产品，没收违法所得，并处违法所得五倍以上十倍以下的罚款；没有违法所得的，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_39b7b0810824_59 := inBand 5000000 10000000
theorem rule_39b7b0810824_59 (fen : Nat) :
    check_39b7b0810824_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_39b7b0810824_59 4999999, check_39b7b0810824_59 5000000, check_39b7b0810824_59 10000000, check_39b7b0810824_59 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文
第六十二条　违反本条例第四十七条第二款规定，因突发事件造成黑土地污染或者破坏的单位或者个人，有下列情形之一的，由县级以上人民政府确定的监督管理部门责令改正，处以罚款：
（一）未及时报告；
（二）未立即采取有效措施或者逃逸；
（三）未采取必要应对措施，造成生态灾害危害扩大。
有前款第一项情形的，处五万元以上五十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款，并可以暂扣或者吊销相关任职资格许可；有前款第二项、第三项情形之一的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_39b7b0810824_62 := inBand 5000000 50000000
theorem rule_39b7b0810824_62 (fen : Nat) :
    check_39b7b0810824_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_39b7b0810824_62 4999999, check_39b7b0810824_62 5000000, check_39b7b0810824_62 50000000, check_39b7b0810824_62 50000001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十一条　违反本条例第十五条第三款规定，擅自移动、损毁、破坏区界标志的，由保护区管理机构责令其改正，并可以根据不同情节处以一百元以上五千元以下的罚款。
毁损、破坏保护设施的，由保护区管理机构责令其按保护设施的实际价值予以赔偿，并可以根据不同情节处以一千元以上五千元以下的罚款。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def check_9c86af92abd7_41 := inBand 10000 500000
theorem rule_9c86af92abd7_41 (fen : Nat) :
    check_9c86af92abd7_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (check_9c86af92abd7_41 9999, check_9c86af92abd7_41 10000, check_9c86af92abd7_41 500000, check_9c86af92abd7_41 500001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十三条　违反本条例第十七条规定，经批准在保护区的缓冲区内从事科学研究、教学实习和标本采集，未向保护区管理机构提交活动成果副本的，由保护区管理机构责令其改正，并可以根据不同情节处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9c86af92abd7_43 := inBand 50000 500000
theorem rule_9c86af92abd7_43 (fen : Nat) :
    check_9c86af92abd7_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9c86af92abd7_43 49999, check_9c86af92abd7_43 50000, check_9c86af92abd7_43 500000, check_9c86af92abd7_43 500001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十四条　违反本条例第十九条第一款第一项规定，在保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的，除可以依照有关法律、行政法规规定给予处罚外，由省人民政府林业与草原主管部门或者保护区管理机构没收违法所得，责令其停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可以处以三百元以上一万元以下的罚款。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def check_9c86af92abd7_44 := inBand 30000 1000000
theorem rule_9c86af92abd7_44 (fen : Nat) :
    check_9c86af92abd7_44 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_9c86af92abd7_44 29999, check_9c86af92abd7_44 30000, check_9c86af92abd7_44 1000000, check_9c86af92abd7_44 1000001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十五条　违反本条例第十九条第一款第二项规定，在保护区内非因科研需要从事采脂、掘根、剥树皮、采挖花草树木、采集植物籽实等活动的，由保护区管理机构没收违法所得，责令其停止违法行为，可以处以三百元以上一万元以下的罚款。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def check_9c86af92abd7_45 := inBand 30000 1000000
theorem rule_9c86af92abd7_45 (fen : Nat) :
    check_9c86af92abd7_45 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_9c86af92abd7_45 29999, check_9c86af92abd7_45 30000, check_9c86af92abd7_45 1000000, check_9c86af92abd7_45 1000001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十六条　违反本条例第十九条第一款第四项规定，在保护区内进行探矿、取土、修建坟墓、焚烧物品、倾倒垃圾、弃土等活动的，由保护区管理机构会同有关部门责令停止违法行为并改正，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9c86af92abd7_46 := inBand 50000 500000
theorem rule_9c86af92abd7_46 (fen : Nat) :
    check_9c86af92abd7_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9c86af92abd7_46 49999, check_9c86af92abd7_46 50000, check_9c86af92abd7_46 500000, check_9c86af92abd7_46 500001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十八条　违反本条例第二十条第二款规定，携带、引进外来物种、转基因生物、疫源体进入保护区，或者擅自在保护区内培植、饲养、繁殖各类外来物种和转基因生物的，由保护区管理机构会同有关部门责令停止违法行为，并处以一万元以上三万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_9c86af92abd7_48 := inBand 1000000 3000000
theorem rule_9c86af92abd7_48 (fen : Nat) :
    check_9c86af92abd7_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9c86af92abd7_48 999999, check_9c86af92abd7_48 1000000, check_9c86af92abd7_48 3000000, check_9c86af92abd7_48 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
