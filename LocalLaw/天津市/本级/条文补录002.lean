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

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第五十五条　供水企业违反本条例，有下列行为之一的，由供水管理部门责令限期改正，并可处以二万元以上十万元以下罚款；情节严重的，由市供水管理部门报经市人民政府批准，责令停业整顿：
（一）不符合规定条件供水的；
（二）供水水质、压力不符合国家和本市规定标准的；
（三）未经批准擅自停止供水或者未履行停水通知义务的；
（四）未按照规定检修城市供水设施或者城市供水设施发生故障后未及时抢修的；
（五）新建、改建、扩建的供水管道，在与城市供水管网系统连接前未清洗消毒的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_bbd99c4fbf77_55 := inBand 2000000 10000000
theorem rule_bbd99c4fbf77_55 (fen : Nat) :
    check_bbd99c4fbf77_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bbd99c4fbf77_55 1999999, check_bbd99c4fbf77_55 2000000, check_bbd99c4fbf77_55 10000000, check_bbd99c4fbf77_55 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第五十六条　二次供水设施管理单位违反本条例，有下列行为之一的，由供水管理部门责令限期改正，予以警告，并可处以三千元以上三万元以下罚款：
（一）二次供水水质不符合国家和本市规定标准的；
（二）未按照规定对二次供水设施进行清洗消毒的；
（三）二次供水设施发生故障不及时维修的；
（四）二次供水设施未采取防污染措施的。
任一情形 · 「二次供水设施管理单位违反本条例，有下列行为之一的，由供水管理部门责令限期改正，予以警告，并可处以三千元以上三万元以下罚款：」
-/
def check_bbd99c4fbf77_56 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bbd99c4fbf77_56 (x1 x2 x3 x4 : Bool) :
    check_bbd99c4fbf77_56 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bbd99c4fbf77_56, and_assoc]
example : (check_bbd99c4fbf77_56 false false false false, check_bbd99c4fbf77_56 false false false true, check_bbd99c4fbf77_56 true false false false) =
    (false, true, true) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第五十七条　单位和个人违反本条例，有下列行为之一的，由供水管理部门责令限期改正，并可处以三千元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）擅自在城市供水干线、支线管道和庭院供水管道及其附属设施的地面、地下安全防护范围内，建造建筑物和构筑物、埋设线杆、挖坑取土、种植树木、堆放物品，危害城市供水安全的；
（二）工程施工造成城市供水管网及其附属设施损坏的；
（三）擅自将自建设施供水管网系统与城市公共供水管网系统连接的；
（四）再生水管道、供热管道或者生产用水管网系统与城市供水管网系统直接连接的；
（五）擅自拆除、迁移、改动或者损坏城市公共供水设施的；
（六）擅自在城市供水管道上安装直接加压设备的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bbd99c4fbf77_57 := inBand 300000 3000000
theorem rule_bbd99c4fbf77_57 (fen : Nat) :
    check_bbd99c4fbf77_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bbd99c4fbf77_57 299999, check_bbd99c4fbf77_57 300000, check_bbd99c4fbf77_57 3000000, check_bbd99c4fbf77_57 3000001) =
    (false, true, true, false) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第五十八条　单位和个人违反本条例，有下列行为之一的，由供水管理部门责令改正，并可处以三千元以上三万元以下罚款；违反治安管理有关规定的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）擅自在城市公共供水管网系统上直接取水的；
（二）非因消防需要，擅自开启消火栓和消防防险装置的；
（三）绕过结算水表接管取水的；
（四）改变结算水表正常计量的；
（五）非法充值结算水表磁卡的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bbd99c4fbf77_58 := inBand 300000 3000000
theorem rule_bbd99c4fbf77_58 (fen : Nat) :
    check_bbd99c4fbf77_58 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bbd99c4fbf77_58 299999, check_bbd99c4fbf77_58 300000, check_bbd99c4fbf77_58 3000000, check_bbd99c4fbf77_58 3000001) =
    (false, true, true, false) := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文
第四十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b8083ba54a43_44 := reached 20260101
theorem rule_b8083ba54a43_44 (d : Nat) (h : check_b8083ba54a43_44 d) (later : Nat) (le : d ≤ later) :
    check_b8083ba54a43_44 later := reached_later h le
example : ¬ check_b8083ba54a43_44 20251231 ∧ check_b8083ba54a43_44 20260101 := by
  unfold check_b8083ba54a43_44 reached
  decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第二十二条　禁止下列损坏道路设施的行为：
（一）在道路上拌合水泥、砂浆、混凝土等；
（二）在道路上打砸硬物，碾压炉灰、铁板，晾晒农作物等；
（三）在道路上洒漏白灰、腐蚀性物质，油浸或者水泡道路；
（四）在道路上焚烧物品、明火或者焊接作业；
（五）两吨以上的机动车擅自在里巷道路和楼间甬道中通过；
（六）机动车和兽力车擅自在人行道上通行和停放；
（七）履带式车辆、铁轮车以及其他对道路有损坏的车辆在铺装路面的道路上行驶；
（八）挪动、拴拽、涂改、遮挡、损坏路名牌、标志牌、吨位牌等道路附属设施；
（九）在非指定的道路上进行机动车试刹车；
（十）在道路、路肩和道路两侧挖掘取土，倾倒垃圾、污水以及其他废弃物；
（十一）其他损坏道路设施的行为。
禁止行为 · 「禁止下列损坏道路设施的行为：」
-/
def check_8bb03f697d33_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_8bb03f697d33_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_8bb03f697d33_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_8bb03f697d33_22, and_assoc]
example : (check_8bb03f697d33_22 false false false false false false false false false false false, check_8bb03f697d33_22 false false false false false false false false false false true, check_8bb03f697d33_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第三十一条　城市道路挖掘施工现场应当设置明显标志，并采取安全防范措施，保证交通安全和环境整洁。竣工后，施工单位应当负责将路面清理干净，并在三日内通知城市道路管理部门检查验收。
日数余量 · 「三日内」
-/
def check_8bb03f697d33_31 := remaining .day 3
theorem rule_8bb03f697d33_31 (used : Nat) :
    (∃ r : Int, check_8bb03f697d33_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8bb03f697d33_31 .day 2, check_8bb03f697d33_31 .day 3, check_8bb03f697d33_31 .day 4, check_8bb03f697d33_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第三十四条　禁止下列损坏桥梁设施的行为：
（一）在桥梁上下游二十米的河道范围内擅自埋设管线，挖沙取土；
（二）在桥梁下停泊船只；
（三）船只通过桥梁时，碰、撞或者用篙杆点触桥桩，或者拴拉桥桩和纵横架；
（四）在桥梁设施上乱贴滥画、堆放物料、摆设摊点、停放各种车辆；
（五）在桥梁上架设有腐蚀性、易燃易爆或者降低桥梁承载能力和改变桥梁设施结构的管线；
（六）擅自侵占桥孔和立体交叉桥垂直投影部分；
（七）擅自在桥梁和桥梁照明设施上设置广告牌以及其他悬挂物；
（八）其他各种损坏桥梁设施的行为。
禁止行为 · 「禁止下列损坏桥梁设施的行为：」
-/
def check_8bb03f697d33_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8bb03f697d33_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8bb03f697d33_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8bb03f697d33_34, and_assoc]
example : (check_8bb03f697d33_34 false false false false false false false false, check_8bb03f697d33_34 false false false false false false false true, check_8bb03f697d33_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第三十八条　违反本条例第二十二条规定的，由城市道路管理部门分别情况责令停止违法行为、恢复原状，并可处以五十元以上二千元以下的罚款；情节严重的，处以二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二千元以下的罚款」
-/
def check_8bb03f697d33_38 := inBand 5000 200000
theorem rule_8bb03f697d33_38 (fen : Nat) :
    check_8bb03f697d33_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (check_8bb03f697d33_38 4999, check_8bb03f697d33_38 5000, check_8bb03f697d33_38 200000, check_8bb03f697d33_38 200001) =
    (false, true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第三十九条　违反本条例第二十三条规定的，由城市道路管理部门分别情况责令限期修复；逾期不修复的，处以二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。因不履行修复义务造成人员、车辆事故的，由产权单位依法承担民事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8bb03f697d33_39 := inBand 200000 2000000
theorem rule_8bb03f697d33_39 (fen : Nat) :
    check_8bb03f697d33_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8bb03f697d33_39 199999, check_8bb03f697d33_39 200000, check_8bb03f697d33_39 2000000, check_8bb03f697d33_39 2000001) =
    (false, true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第四十条　违反本条例第二十四条第一款、第二十六条第一款规定的，由城市道路管理部门责令限期清退或者改正，按照规定的标准追缴占路费，并可处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8bb03f697d33_40 := inBand 200000 2000000
theorem rule_8bb03f697d33_40 (fen : Nat) :
    check_8bb03f697d33_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8bb03f697d33_40 199999, check_8bb03f697d33_40 200000, check_8bb03f697d33_40 2000000, check_8bb03f697d33_40 2000001) =
    (false, true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第四十二条　违反本条例第三十一条、第三十二条、第三十三条规定的，由城市道路管理部门责令交纳道路挖掘修复费，并可处以二千元以上二万元以下的罚款。对回填质量不合格的，由城市道路管理部门责令道路挖掘单位返工。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8bb03f697d33_42 := inBand 200000 2000000
theorem rule_8bb03f697d33_42 (fen : Nat) :
    check_8bb03f697d33_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8bb03f697d33_42 199999, check_8bb03f697d33_42 200000, check_8bb03f697d33_42 2000000, check_8bb03f697d33_42 2000001) =
    (false, true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第四十三条　违反本条例第三十四条、第三十五条、第三十六条、第三十七条规定的，由城市道路管理部门责令停止违法行为、限期拆除违法设施，对个人可处以五十元以上二千元以下的罚款，对单位可处以二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二千元以下的罚款」
-/
def check_8bb03f697d33_43 := inBand 5000 200000
theorem rule_8bb03f697d33_43 (fen : Nat) :
    check_8bb03f697d33_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (check_8bb03f697d33_43 4999, check_8bb03f697d33_43 5000, check_8bb03f697d33_43 200000, check_8bb03f697d33_43 200001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第十七条　城镇排水设施、污水处理设施建设工程竣工验收合格之日起十五日内，建设单位应当将竣工验收报告以及相关资料向城镇排水主管部门备案。
城镇公共排水设施、污水处理设施和再生水利用设施的建设单位应当按照市人民政府的规定办理设施移交，尚未移交的由建设单位负责管理。
日数余量 · 「十五日内」
-/
def check_4973dc53ebc4_17 := remaining .day 15
theorem rule_4973dc53ebc4_17 (used : Nat) :
    (∃ r : Int, check_4973dc53ebc4_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4973dc53ebc4_17 .day 14, check_4973dc53ebc4_17 .day 15, check_4973dc53ebc4_17 .day 16, check_4973dc53ebc4_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第二十五条　在排水许可证的有效期内，排水口数量和位置、排水量、主要污染物项目或者浓度等排水许可内容变更的，排水户应当按照规定，重新申请领取排水许可证。
排水户名称、法定代表人等其他事项变更的，排水户应当在变更之日起三十日内向城镇排水主管部门申请办理变更。
日数余量 · 「三十日内」
-/
def check_4973dc53ebc4_25 := remaining .day 30
theorem rule_4973dc53ebc4_25 (used : Nat) :
    (∃ r : Int, check_4973dc53ebc4_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4973dc53ebc4_25 .day 29, check_4973dc53ebc4_25 .day 30, check_4973dc53ebc4_25 .day 31, check_4973dc53ebc4_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第五十七条　违反本条例规定，在雨水、污水分流区域，建设单位、施工单位将雨水管网、污水管网相互混接的，由城镇排水主管部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4973dc53ebc4_57 := inBand 5000000 10000000
theorem rule_4973dc53ebc4_57 (fen : Nat) :
    check_4973dc53ebc4_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4973dc53ebc4_57 4999999, check_4973dc53ebc4_57 5000000, check_4973dc53ebc4_57 10000000, check_4973dc53ebc4_57 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第五十八条　违反本条例规定，排水户未取得排水许可证向城镇排水设施排放污水的，由城镇排水主管部门责令停止违法行为，限期采取治理措施，补办排水许可证，可以处五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例规定，排水户不按照排水许可证的要求排放污水的，由城镇排水主管部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销排水许可证，并处五万元以上五十万元以下罚款，可以向社会通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_4973dc53ebc4_58 := inBand 5000000 50000000
theorem rule_4973dc53ebc4_58 (fen : Nat) :
    check_4973dc53ebc4_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4973dc53ebc4_58 4999999, check_4973dc53ebc4_58 5000000, check_4973dc53ebc4_58 50000000, check_4973dc53ebc4_58 50000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第五十九条　违反本条例规定，城镇排水设施维护运营单位未按照防汛要求对城镇排水设施进行全面检查、维护、清疏，影响汛期排水畅通的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4973dc53ebc4_59 := inBand 10000000 20000000
theorem rule_4973dc53ebc4_59 (fen : Nat) :
    check_4973dc53ebc4_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4973dc53ebc4_59 9999999, check_4973dc53ebc4_59 10000000, check_4973dc53ebc4_59 20000000, check_4973dc53ebc4_59 20000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十一条　违反本条例规定，城镇污水处理设施维护运营单位擅自停运城镇污水处理设施，未按照规定事先报告或者采取应急处理措施的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_4973dc53ebc4_61 := inBand 10000000 50000000
theorem rule_4973dc53ebc4_61 (fen : Nat) :
    check_4973dc53ebc4_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4973dc53ebc4_61 9999999, check_4973dc53ebc4_61 10000000, check_4973dc53ebc4_61 50000000, check_4973dc53ebc4_61 50000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十二条　违反本条例规定，城镇污水处理设施维护运营单位或者污泥处理处置单位对产生的污泥和处理处置后的污泥流向、用途、用量等未进行跟踪、记录，或者处理处置后的污泥不符合国家有关标准的，由城镇排水主管部门责令改正，给予警告；造成严重后果的，处十万元以上二十万元以下罚款；拒不改正的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧城镇污水处理设施产生的污泥和处理处置后的污泥的，由城镇排水主管部门、生态环境主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处二十万元以上二百万元以下罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下罚款；造成严重后果的，处二百万元以上五百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，依法指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4973dc53ebc4_62 := inBand 10000000 20000000
theorem rule_4973dc53ebc4_62 (fen : Nat) :
    check_4973dc53ebc4_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4973dc53ebc4_62 9999999, check_4973dc53ebc4_62 10000000, check_4973dc53ebc4_62 20000000, check_4973dc53ebc4_62 20000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十五条　违反本条例规定，擅自将再生水管道与自来水管道连接的，由城镇排水主管部门责令改正，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4973dc53ebc4_65 := inBand 1000000 5000000
theorem rule_4973dc53ebc4_65 (fen : Nat) :
    check_4973dc53ebc4_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4973dc53ebc4_65 999999, check_4973dc53ebc4_65 1000000, check_4973dc53ebc4_65 5000000, check_4973dc53ebc4_65 5000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十六条　违反本条例规定，从事危及城镇排水设施、污水处理设施、再生水利用设施安全活动的，由城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_4973dc53ebc4_66 := inBand 10000000 30000000
theorem rule_4973dc53ebc4_66 (fen : Nat) :
    check_4973dc53ebc4_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_4973dc53ebc4_66 9999999, check_4973dc53ebc4_66 10000000, check_4973dc53ebc4_66 30000000, check_4973dc53ebc4_66 30000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十七条　违反本条例规定，有关单位未与施工单位、设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施的，由城镇排水主管部门责令改正，处二万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_4973dc53ebc4_67 := inBand 2000000 5000000
theorem rule_4973dc53ebc4_67 (fen : Nat) :
    check_4973dc53ebc4_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4973dc53ebc4_67 1999999, check_4973dc53ebc4_67 2000000, check_4973dc53ebc4_67 5000000, check_4973dc53ebc4_67 5000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十八条　违反本条例规定，擅自拆除、改动城镇排水设施、污水处理设施的，由城镇排水主管部门责令改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4973dc53ebc4_68 := inBand 5000000 10000000
theorem rule_4973dc53ebc4_68 (fen : Nat) :
    check_4973dc53ebc4_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4973dc53ebc4_68 4999999, check_4973dc53ebc4_68 5000000, check_4973dc53ebc4_68 10000000, check_4973dc53ebc4_68 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十九条　违反本条例规定，城镇排水设施、污水处理设施、再生水利用设施维护运营单位有下列情形之一的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按照国家有关规定履行日常巡查、养护和维修责任，保障设施安全运行的；
（二）未及时采取防护措施、组织事故抢修的；
（三）因巡查、维护不到位，导致窨井盖丢失、损毁，造成人员伤亡和财产损失的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_4973dc53ebc4_69 := inBand 10000000 50000000
theorem rule_4973dc53ebc4_69 (fen : Nat) :
    check_4973dc53ebc4_69 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4973dc53ebc4_69 9999999, check_4973dc53ebc4_69 10000000, check_4973dc53ebc4_69 50000000, check_4973dc53ebc4_69 50000001) =
    (false, true, true, false) := by decide

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文
第六十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_1b004e01d568_63 := reached 20230901
theorem rule_1b004e01d568_63 (d : Nat) (h : check_1b004e01d568_63 d) (later : Nat) (le : d ≤ later) :
    check_1b004e01d568_63 later := reached_later h le
example : ¬ check_1b004e01d568_63 20230831 ∧ check_1b004e01d568_63 20230901 := by
  unfold check_1b004e01d568_63 reached
  decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文
第二十二条　在基本农田保护区内禁止下列行为：
（一）建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物；
（二）挖塘养鱼和发展林果业；
（三）排放有毒有害的废水、废气、废渣；
（四）其他损害基本农田的行为。
禁止行为 · 「在基本农田保护区内禁止下列行为：」
-/
def check_b05ff8383ac8_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b05ff8383ac8_22 (x1 x2 x3 x4 : Bool) :
    check_b05ff8383ac8_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b05ff8383ac8_22, and_assoc]
example : (check_b05ff8383ac8_22 false false false false, check_b05ff8383ac8_22 false false false true, check_b05ff8383ac8_22 true false false false) =
    (false, true, true) := by decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文
第二十九条　有下列行为之一的，依照《中华人民共和国土地管理法》和《天津市土地管理条例》的有关规定予以处理：
（一）未经批准或者采取欺骗手段骗取批准，非法占用基本农田保护区内耕地的；
（二）无权批准征收、征用、使用基本农田保护区内耕地的单位或者个人非法批准占用的；
（三）超越批准权限非法批准占用基本农田保护区内耕地的；
（四）买卖或者以其他形式非法转让基本农田保护区内耕地的。
任一情形 · 「有下列行为之一的，依照《中华人民共和国土地管理法》和《天津市土地管理条例》的有关规定予以处理：」
-/
def check_b05ff8383ac8_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b05ff8383ac8_29 (x1 x2 x3 x4 : Bool) :
    check_b05ff8383ac8_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b05ff8383ac8_29, and_assoc]
example : (check_b05ff8383ac8_29 false false false false, check_b05ff8383ac8_29 false false false true, check_b05ff8383ac8_29 true false false false) =
    (false, true, true) := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第四十九条　参保人员或者其他人员骗取基本医疗保险待遇，有下列情形之一的，由医疗保障行政部门责令退回骗取的医疗保险金，处骗取金额三倍以上五倍以下的罚款：
（一）使用他人医疗保障有效凭证冒名就医购药，或者将本人的医疗保障有效凭证出借、出租的；
（二）伪造、变造报销票据、医疗文书等的；
（三）伪造、变造相关证明骗取门诊特定疾病待遇资格的；
（四）非法使用医疗保障有效凭证套取药品耗材等，倒卖牟利的；
（五）违反法律、法规和国家有关规定骗取基本医疗保险待遇的其他情形。
任一情形 · 「参保人员或者其他人员骗取基本医疗保险待遇，有下列情形之一的，由医疗保障行政部门责令退回骗取的医疗保险金，处骗取金额三倍以上五倍以下的罚款：」
-/
def check_83ad3ddb4c04_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_83ad3ddb4c04_49 (x1 x2 x3 x4 x5 : Bool) :
    check_83ad3ddb4c04_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_83ad3ddb4c04_49, and_assoc]
example : (check_83ad3ddb4c04_49 false false false false false, check_83ad3ddb4c04_49 false false false false true, check_83ad3ddb4c04_49 true false false false false) =
    (false, true, true) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第十九条　大气污染防治设施应当保持正常使用。
拆除或者停用大气污染防治设施的，应当提前十日向所在地的区生态环境主管部门申报，说明拆除或者停用理由。对经采取其他措施污染物排放能够达到规定要求的，区生态环境主管部门应当在接到申报后十日内予以批准。
日数余量 · 「十日内」
-/
def check_9a0d228dba15_19 := remaining .day 10
theorem rule_9a0d228dba15_19 (used : Nat) :
    (∃ r : Int, check_9a0d228dba15_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9a0d228dba15_19 .day 9, check_9a0d228dba15_19 .day 10, check_9a0d228dba15_19 .day 11, check_9a0d228dba15_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第七十七条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，并处二万元以上二十万元以下罚款：
（一）拒绝生态环境主管部门现场检查或者在被检查时弄虚作假的。
（二）未按照规定安装、使用大气污染防治设施，或者未经生态环境主管部门批准，擅自拆除、停用大气污染防治设施的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9a0d228dba15_77 := inBand 2000000 20000000
theorem rule_9a0d228dba15_77 (fen : Nat) :
    check_9a0d228dba15_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9a0d228dba15_77 1999999, check_9a0d228dba15_77 2000000, check_9a0d228dba15_77 20000000, check_9a0d228dba15_77 20000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第七十八条　违反本条例规定，通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启排放旁路、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_9a0d228dba15_78 := inBand 10000000 100000000
theorem rule_9a0d228dba15_78 (fen : Nat) :
    check_9a0d228dba15_78 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9a0d228dba15_78 9999999, check_9a0d228dba15_78 10000000, check_9a0d228dba15_78 100000000, check_9a0d228dba15_78 100000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第七十九条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款，拒不改正的，责令停产整治：
（一）未按照规定对所排放的大气污染物进行监测或者未保存原始监测记录的。
（二）不安装使用与生态环境主管部门联网的大气污染源在线自动监测设施的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9a0d228dba15_79 := inBand 2000000 20000000
theorem rule_9a0d228dba15_79 (fen : Nat) :
    check_9a0d228dba15_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9a0d228dba15_79 1999999, check_9a0d228dba15_79 2000000, check_9a0d228dba15_79 20000000, check_9a0d228dba15_79 20000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十条　违反本条例规定，向大气排放污染物的企业未按照规定公开环境保护相关信息的，由生态环境主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9a0d228dba15_80 := inBand 1000000 10000000
theorem rule_9a0d228dba15_80 (fen : Nat) :
    check_9a0d228dba15_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a0d228dba15_80 999999, check_9a0d228dba15_80 1000000, check_9a0d228dba15_80 10000000, check_9a0d228dba15_80 10000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十一条　违反本条例规定，未依法取得排污许可证排放大气污染物的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_9a0d228dba15_81 := inBand 10000000 100000000
theorem rule_9a0d228dba15_81 (fen : Nat) :
    check_9a0d228dba15_81 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9a0d228dba15_81 9999999, check_9a0d228dba15_81 10000000, check_9a0d228dba15_81 100000000, check_9a0d228dba15_81 100000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十三条　违反本条例机动车污染防治规定的，按照以下规定予以处罚：
（一）拆除、停用或者擅自改装排气污染防治设施的，由生态环境主管部门责令改正，处五千元罚款。
（二）机动车超标排放污染物(含机动车排放黑烟)的，由生态环境主管部门处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9a0d228dba15_83 := inBand 20000 200000
theorem rule_9a0d228dba15_83 (fen : Nat) :
    check_9a0d228dba15_83 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9a0d228dba15_83 19999, check_9a0d228dba15_83 20000, check_9a0d228dba15_83 200000, check_9a0d228dba15_83 200001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十四条　违反本条例挥发性有机物污染防治规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，并处二万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）产生含挥发性有机物废气的生产经营活动，未在密闭空间、设备中进行，或者未按照规定安装、使用污染防治设施的。
（二）加油加气站、储油储气库和使用油、气罐车的单位，未按照有关规定安装、使用油气回收装置的。
（三）工业涂装企业未按照规定建立和保存台账的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9a0d228dba15_84 := inBand 2000000 20000000
theorem rule_9a0d228dba15_84 (fen : Nat) :
    check_9a0d228dba15_84 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9a0d228dba15_84 1999999, check_9a0d228dba15_84 2000000, check_9a0d228dba15_84 20000000, check_9a0d228dba15_84 20000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十五条　违反本条例规定，饮食服务、服装干洗、机动车维修等经营单位有下列行为之一的，由生态环境主管部门责令改正，并按照以下规定处以罚款；拒不改正的，责令停业整治：
（一）饮食服务经营单位未按照有关规定安装、使用油烟净化设施，超标排放油烟的，处五千元以上五万元以下罚款。
（二）服装干洗和机动车维修经营单位未按照有关规定设置异味和废气处理装置等污染防治设施并保持正常使用，影响周边环境的，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9a0d228dba15_85 := inBand 500000 5000000
theorem rule_9a0d228dba15_85 (fen : Nat) :
    check_9a0d228dba15_85 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9a0d228dba15_85 499999, check_9a0d228dba15_85 500000, check_9a0d228dba15_85 5000000, check_9a0d228dba15_85 5000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十六条　违反本条例规定，未采取污染防治措施，向大气排放有毒有害气体、恶臭气体的，由生态环境主管部门或者其他依法行使监督管理权的部门责令改正，并处一万元以上十万元以下罚款，拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9a0d228dba15_86 := inBand 1000000 10000000
theorem rule_9a0d228dba15_86 (fen : Nat) :
    check_9a0d228dba15_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a0d228dba15_86 999999, check_9a0d228dba15_86 1000000, check_9a0d228dba15_86 10000000, check_9a0d228dba15_86 10000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十七条　违反本条例规定，有下列行为之一的，由城市管理部门责令改正，按照以下规定处罚：
（一）在建成区露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害的物质的，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
（二）在建成区露天焚烧落叶、秸秆、枯草等产生烟尘污染的物质的，可以处五百元以上二千元以下罚款。
（三）在区人民政府划定区域外的公共场所露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
（四）在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
违反本条例规定，在建成区以外的其他区域露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害的物质的，由生态环境主管部门按照前款第一项的规定予以处罚；在建成区以外的其他区域露天焚烧落叶、秸秆、枯草等产生烟尘污染的物质的，由生态环境主管部门按照前款第二项的规定予以处罚。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_9a0d228dba15_87 := inBand 50000 2000000
theorem rule_9a0d228dba15_87 (fen : Nat) :
    check_9a0d228dba15_87 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_9a0d228dba15_87 49999, check_9a0d228dba15_87 50000, check_9a0d228dba15_87 2000000, check_9a0d228dba15_87 2000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第八十八条　违反本条例规定，未实施扬尘污染防治措施，造成扬尘污染的，由有关部门责令限期改正，并按照以下规定予以处罚：
（一）施工现场未采取设置围挡、苫盖、道路硬化、喷淋、冲洗等防治扬尘污染措施，或者未使用专用车辆密闭运输散装、流体物料的，由住房城乡建设、交通运输、水务行政主管部门按照各自职责，处一万元以上十万元以下罚款，拒不改正的，责令停工整治。
（二）在施工工地现场搅拌混凝土、砂浆的，由住房城乡建设、交通运输、水务行政主管部门按照各自职责，处一万元以上五万元以下罚款。
（三）存放煤炭、煤矸石、煤渣、煤灰、矿粉、砂石、灰土等易产生扬尘的散体物料堆场，未采取密闭贮存、设置围挡或者防风抑尘网等有效措施防止扬尘的，或者装卸物料未采取密闭或者喷淋等方式的，由生态环境主管部门处一万元以上十万元以下罚款，拒不改正的，责令停工整治或者停业整治。
（四）运输散装、流体物料撒漏造成扬尘污染的，由城市管理部门按照本市市容环境有关规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9a0d228dba15_88 := inBand 1000000 5000000
theorem rule_9a0d228dba15_88 (fen : Nat) :
    check_9a0d228dba15_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9a0d228dba15_88 999999, check_9a0d228dba15_88 1000000, check_9a0d228dba15_88 5000000, check_9a0d228dba15_88 5000001) =
    (false, true, true, false) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第九十条　违反本条例规定，拒不执行停产或者限产、停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由负有相应环境保护监督管理职责的部门处一万元以上十万元以下罚款。拒不执行机动车管控措施的，由公安机关依照有关规定予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9a0d228dba15_90 := inBand 1000000 10000000
theorem rule_9a0d228dba15_90 (fen : Nat) :
    check_9a0d228dba15_90 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a0d228dba15_90 999999, check_9a0d228dba15_90 1000000, check_9a0d228dba15_90 10000000, check_9a0d228dba15_90 10000001) =
    (false, true, true, false) := by decide

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文
第五十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_3456a7933764_52 := reached 20250301
theorem rule_3456a7933764_52 (d : Nat) (h : check_3456a7933764_52 d) (later : Nat) (le : d ≤ later) :
    check_3456a7933764_52 later := reached_later h le
example : ¬ check_3456a7933764_52 20250228 ∧ check_3456a7933764_52 20250301 := by
  unfold check_3456a7933764_52 reached
  decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第六条　企业在办理登记注册时，同步办理社会保险登记。
前款规定以外的用人单位应当自依法成立之日起三十日内，向所在区社会保险经办机构申请办理社会保险相关登记。
用人单位失业保险登记事项发生变更或者依法终止的，应当自变更或者终止之日起三十日内，到原发放失业保险登记证的社会保险经办机构办理变更或者注销社会保险登记。
日数余量 · 「自依法成立之日起三十日内」
-/
def check_e62550966361_6 := remaining .day 30
theorem rule_e62550966361_6 (used : Nat) :
    (∃ r : Int, check_e62550966361_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e62550966361_6 .day 29, check_e62550966361_6 .day 30, check_e62550966361_6 .day 31, check_e62550966361_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第十六条　失业人员应当持原单位为其出具的终止或者解除劳动关系的证明，及时到所在街道或者乡镇的公共就业服务机构办理失业登记，公共就业服务机构应当在三日内向失业人员发放失业登记凭证。
失业人员应当自终止或者解除劳动关系之日起六十日内，持失业登记凭证和个人身份证明，到户籍所在区社会保险经办机构办理失业保险金申领手续；无本市户籍的，到本市居住地的区社会保险经办机构办理失业保险金申领手续。
日数余量 · 「三日内」
-/
def check_e62550966361_16 := remaining .day 3
theorem rule_e62550966361_16 (used : Nat) :
    (∃ r : Int, check_e62550966361_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e62550966361_16 .day 2, check_e62550966361_16 .day 3, check_e62550966361_16 .day 4, check_e62550966361_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第十七条　区社会保险经办机构应当自接到失业人员办理失业保险金申请之日起五个工作日内，确认其是否应当享受失业保险待遇。经社会保险经办机构确认后，失业人员的失业保险金应当自办理失业登记之日起计发。
工作日数余量 · 「自接到失业人员办理失业保险金申请之日起五个工作日内」
-/
def check_e62550966361_17 := remaining .workday 5
theorem rule_e62550966361_17 (used : Nat) :
    (∃ r : Int, check_e62550966361_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e62550966361_17 .workday 4, check_e62550966361_17 .workday 5, check_e62550966361_17 .workday 6, check_e62550966361_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第二十一条　失业人员在领取失业保险金期间有下列情形之一的，自次月开始停止享受失业保险待遇：
(一)重新就业的；
(二)应征服兵役的；
(三)移居境外的；
(四)无正当理由，拒不接受公共就业服务机构介绍就业的；
(五)享受基本养老保险待遇的；
(六)法律、行政法规规定的其他情形。
任一情形 · 「失业人员在领取失业保险金期间有下列情形之一的，自次月开始停止享受失业保险待遇：」
-/
def check_e62550966361_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e62550966361_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e62550966361_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e62550966361_21, and_assoc]
example : (check_e62550966361_21 false false false false false false, check_e62550966361_21 false false false false false true, check_e62550966361_21 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第二十二条　用人单位不办理失业保险登记、变更登记或者注销登记的，由人力资源和社会保障行政部门责令限期改正；逾期不改正的，对用人单位处应缴失业保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_e62550966361_22 := inBand 50000 300000
theorem rule_e62550966361_22 (fen : Nat) :
    check_e62550966361_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e62550966361_22 49999, check_e62550966361_22 50000, check_e62550966361_22 300000, check_e62550966361_22 300001) =
    (false, true, true, false) := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文
第十八条　妇女的人身自由不受侵犯。禁止下列行为：
（一）非法拘禁和以其他非法手段剥夺或者限制妇女的人身自由；
（二）非法搜查妇女的身体；
（三）其他侵犯妇女人身自由的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_a245b9d067f2_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a245b9d067f2_18 (x1 x2 x3 : Bool) :
    check_a245b9d067f2_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a245b9d067f2_18, and_assoc]
example : (check_a245b9d067f2_18 false false false, check_a245b9d067f2_18 false false true, check_a245b9d067f2_18 true false false) =
    (false, true, true) := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文
第六十一条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_a245b9d067f2_61 := reached 20251201
theorem rule_a245b9d067f2_61 (d : Nat) (h : check_a245b9d067f2_61 d) (later : Nat) (le : d ≤ later) :
    check_a245b9d067f2_61 later := reached_later h le
example : ¬ check_a245b9d067f2_61 20251130 ∧ check_a245b9d067f2_61 20251201 := by
  unfold check_a245b9d067f2_61 reached
  decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十条　使用单位及其人员应当保证技防系统安全可靠、正常运行，不得有下列行为：
（一）故意删除、修改技防系统的运行程序和记录；
（二）改变技防系统的用途和范围；
（三）泄露技防系统的秘密；
（四）违反规定使用技防系统的记录资料。
禁止行为 · 「使用单位及其人员应当保证技防系统安全可靠、正常运行，不得有下列行为：」
-/
def check_972744e0dccb_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_972744e0dccb_10 (x1 x2 x3 x4 : Bool) :
    check_972744e0dccb_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_972744e0dccb_10, and_assoc]
example : (check_972744e0dccb_10 false false false false, check_972744e0dccb_10 false false false true, check_972744e0dccb_10 true false false false) =
    (false, true, true) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十二条　从事技防系统设计、安装、维修的单位，应当在取得工商登记后三十日内向公安机关备案。
日数余量 · 「三十日内」
-/
def check_972744e0dccb_12 := remaining .day 30
theorem rule_972744e0dccb_12 (used : Nat) :
    (∃ r : Int, check_972744e0dccb_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_972744e0dccb_12 .day 29, check_972744e0dccb_12 .day 30, check_972744e0dccb_12 .day 31, check_972744e0dccb_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十五条　违反本条例规定，治安保卫重点单位对重要部位未设置必要的技防系统的，或者建设单位对新建成片住宅小区未按照国家和本市有关安全防范强制性技术标准的要求设置技防系统的，由公安机关责令限期改正，并处警告；逾期不改正的，对单位处五千元以上三万元以下罚款，对单位主要负责人和直接责任人员处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_972744e0dccb_15 := inBand 500000 3000000
theorem rule_972744e0dccb_15 (fen : Nat) :
    check_972744e0dccb_15 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_972744e0dccb_15 499999, check_972744e0dccb_15 500000, check_972744e0dccb_15 3000000, check_972744e0dccb_15 3000001) =
    (false, true, true, false) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十六条　违反本条例规定，非治安保卫重点单位的财务室、档案室、配电室、收银台、出入口等重要部位，应当采取安全技术防范措施而未采取的，由公安机关责令限期改正，并处警告；逾期不改正，发生治安事故的，对单位处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_972744e0dccb_16 := inBand 200000 2000000
theorem rule_972744e0dccb_16 (fen : Nat) :
    check_972744e0dccb_16 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_972744e0dccb_16 199999, check_972744e0dccb_16 200000, check_972744e0dccb_16 2000000, check_972744e0dccb_16 2000001) =
    (false, true, true, false) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十七条　违反本条例规定，建设单位未履行建设义务，未组织设计方案可行性论证、设备选型和工程竣工验收，技防系统未经验收或者验收不合格投入使用，技防系统不符合国家标准、行业标准或者地方标准，以及在用技防系统不能正常发挥作用的，由公安机关责令限期改正；逾期不改的，对建设单位处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_972744e0dccb_17 := inBand 500000 3000000
theorem rule_972744e0dccb_17 (fen : Nat) :
    check_972744e0dccb_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_972744e0dccb_17 499999, check_972744e0dccb_17 500000, check_972744e0dccb_17 3000000, check_972744e0dccb_17 3000001) =
    (false, true, true, false) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十八条　违反本条例规定，生产、销售不符合技防产品标准的产品的，由公安机关或者相关行政管理部门责令停止生产、销售，没收违法生产、销售的技防产品和违法所得，并可以处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_972744e0dccb_18 := inBand 500000 3000000
theorem rule_972744e0dccb_18 (fen : Nat) :
    check_972744e0dccb_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_972744e0dccb_18 499999, check_972744e0dccb_18 500000, check_972744e0dccb_18 3000000, check_972744e0dccb_18 3000001) =
    (false, true, true, false) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第十九条　违反本条例规定，使用单位及其人员故意删除、修改技防系统的运行程序和记录，改变技防系统的用途和范围，泄露技防系统的秘密或者违反规定使用技防系统的记录资料的，公安机关可以处警告或者一千元以下罚款；造成严重后果的，处一千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_972744e0dccb_19 := inBand 100000 500000
theorem rule_972744e0dccb_19 (fen : Nat) :
    check_972744e0dccb_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_972744e0dccb_19 99999, check_972744e0dccb_19 100000, check_972744e0dccb_19 500000, check_972744e0dccb_19 500001) =
    (false, true, true, false) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第六十四条　有关部门应当按照人民政府的批复，依照法律、行政法规规定的权限和程序，对事故发生单位和有关人员进行行政处罚，对负有事故责任的国家工作人员进行处分。
事故发生单位应当按照人民政府批复的事故调查报告处理意见，对责任人员依法进行处理，落实整改措施，并在收到批复后三十日内将落实情况报送组织事故调查的人民政府或者应急管理部门。
负责事故调查处理的市和区人民政府应当在批复事故调查报告后一年内，组织有关部门对事故整改和防范措施落实情况进行评估，评估报告应当及时向社会公布；对不履行职责导致事故整改和防范措施没有落实的有关单位和人员，应当按照有关规定追究责任。
日数余量 · 「三十日内」
-/
def check_7628bfb9f148_64 := remaining .day 30
theorem rule_7628bfb9f148_64 (used : Nat) :
    (∃ r : Int, check_7628bfb9f148_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7628bfb9f148_64 .day 29, check_7628bfb9f148_64 .day 30, check_7628bfb9f148_64 .day 31, check_7628bfb9f148_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第六十六条　生产经营单位未按照本条例规定，设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_7628bfb9f148_66 := inBand 10000000 20000000
theorem rule_7628bfb9f148_66 (fen : Nat) :
    check_7628bfb9f148_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_7628bfb9f148_66 9999999, check_7628bfb9f148_66 10000000, check_7628bfb9f148_66 20000000, check_7628bfb9f148_66 20000001) =
    (false, true, true, false) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第六十七条　生产经营单位未按照本条例规定，进行爆破、动火、吊装、临时用电以及国家规定的其他危险作业的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依照刑法有关规定追究刑事责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_7628bfb9f148_67 := inBand 10000000 20000000
theorem rule_7628bfb9f148_67 (fen : Nat) :
    check_7628bfb9f148_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_7628bfb9f148_67 9999999, check_7628bfb9f148_67 10000000, check_7628bfb9f148_67 20000000, check_7628bfb9f148_67 20000001) =
    (false, true, true, false) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第六十九条　危险化学品专用车辆违反本条例规定，未在划设的危险化学品运输专用车道内通行的，由公安交通管理部门对车辆驾驶人处警告或者二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_7628bfb9f148_69 := inBand 2000 20000
theorem rule_7628bfb9f148_69 (fen : Nat) :
    check_7628bfb9f148_69 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7628bfb9f148_69 1999, check_7628bfb9f148_69 2000, check_7628bfb9f148_69 20000, check_7628bfb9f148_69 20001) =
    (false, true, true, false) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第七十二条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_7628bfb9f148_72 := reached 20241101
theorem rule_7628bfb9f148_72 (d : Nat) (h : check_7628bfb9f148_72 d) (later : Nat) (le : d ≤ later) :
    check_7628bfb9f148_72 later := reached_later h le
example : ¬ check_7628bfb9f148_72 20241031 ∧ check_7628bfb9f148_72 20241101 := by
  unfold check_7628bfb9f148_72 reached
  decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第七条　宗教团体的成立、变更和注销，由申请人向其主管的宗教事务部门提出申请。宗教事务部门应当自受理申请之日起二十日内，提出审查意见。经宗教事务部门审查同意的，按照国家社会团体登记管理的有关规定，到同级人民政府民政部门办理登记。
民政部门应当将宗教团体成立、变更和注销登记情况，依法予以公告。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_8b3b780d39d7_7 := remaining .day 20
theorem rule_8b3b780d39d7_7 (used : Nat) :
    (∃ r : Int, check_8b3b780d39d7_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8b3b780d39d7_7 .day 19, check_8b3b780d39d7_7 .day 20, check_8b3b780d39d7_7 .day 21, check_8b3b780d39d7_7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第十三条　筹备设立宗教活动场所，由宗教团体向拟设立的宗教活动场所所在地的区宗教事务部门提出申请。任何组织或者个人不得擅自设立宗教活动场所。
区宗教事务部门收到申请后，应当征求所在地乡镇人民政府、街道办事处的意见，对申请设立寺观教堂的，应当自收到申请之日起三十日内提出审核意见，报市宗教事务部门审批；对申请设立其他固定宗教活动处所的，自收到申请之日起三十日内作出批准或者不予批准的决定。市宗教事务部门应当自收到区宗教事务部门报送材料之日起三十日内，作出批准或者不予批准的决定。
扩建、异地重建宗教活动场所，或者其他固定宗教活动处所需要变更为寺观教堂的，应当按照本条前两款规定办理。
日数余量 · 「自收到区宗教事务部门报送材料之日起三十日内」
-/
def check_8b3b780d39d7_13 := remaining .day 30
theorem rule_8b3b780d39d7_13 (used : Nat) :
    (∃ r : Int, check_8b3b780d39d7_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8b3b780d39d7_13 .day 29, check_8b3b780d39d7_13 .day 30, check_8b3b780d39d7_13 .day 31, check_8b3b780d39d7_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第十六条　宗教活动场所经批准筹备并建设完工后，应当按照国家有关规定，向所在地的区宗教事务部门申请登记。区宗教事务部门应当自收到申请之日起三十日内进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_8b3b780d39d7_16 := remaining .day 30
theorem rule_8b3b780d39d7_16 (used : Nat) :
    (∃ r : Int, check_8b3b780d39d7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8b3b780d39d7_16 .day 29, check_8b3b780d39d7_16 .day 30, check_8b3b780d39d7_16 .day 31, check_8b3b780d39d7_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第二十八条　宗教教职人员有下列情形之一的，原认定该宗教教职人员身份的宗教团体应当到原备案部门办理注销备案手续：
（一）宗教团体依照法律、法规和本宗教教义教规解除宗教教职人员身份的；
（二）宗教教职人员放弃宗教教职人员身份的；
（三）因其他原因丧失宗教教职人员身份的。
任一情形 · 「宗教教职人员有下列情形之一的，原认定该宗教教职人员身份的宗教团体应当到原备案部门办理注销备案手续：」
-/
def check_8b3b780d39d7_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8b3b780d39d7_28 (x1 x2 x3 : Bool) :
    check_8b3b780d39d7_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8b3b780d39d7_28, and_assoc]
example : (check_8b3b780d39d7_28 false false false, check_8b3b780d39d7_28 false false true, check_8b3b780d39d7_28 true false false) =
    (false, true, true) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第三十条　宗教教职人员担任或者离任宗教活动场所主要教职的，应当经所在地宗教团体同意后十日内，由该宗教活动场所报所在地的区宗教事务部门备案。
宗教教职人员跨省、自治区、直辖市到本市担任主要教职的，应当经拟任职的宗教活动场所所在地宗教团体和市宗教团体同意，由市宗教事务部门征求该宗教教职人员原备案地省级宗教事务部门意见后，予以备案。
日数余量 · 「十日内」
-/
def check_8b3b780d39d7_30 := remaining .day 10
theorem rule_8b3b780d39d7_30 (used : Nat) :
    (∃ r : Int, check_8b3b780d39d7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8b3b780d39d7_30 .day 9, check_8b3b780d39d7_30 .day 10, check_8b3b780d39d7_30 .day 11, check_8b3b780d39d7_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第三十三条　跨省、自治区、直辖市举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举行日的三十日前，向大型宗教活动举办地的区宗教事务部门提出申请。区宗教事务部门应当自收到申请之日起五日内，征求同级人民政府公安部门意见，提出审核意见报市宗教事务部门审批。市宗教事务部门应当自收到区宗教事务部门报送材料之日起十日内，作出批准或者不予批准的决定。
主办的宗教团体、寺观教堂应当预测参加活动的人数，评估活动风险，采取相应的安全防范措施。
大型宗教活动所在地的区宗教事务、公安等相关部门和乡镇人民政府、街道办事处，应当依据各自职责对大型宗教活动进行监督管理。
日数余量 · 「自收到申请之日起五日内」
-/
def check_8b3b780d39d7_33 := remaining .day 5
theorem rule_8b3b780d39d7_33 (used : Nat) :
    (∃ r : Int, check_8b3b780d39d7_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8b3b780d39d7_33 .day 4, check_8b3b780d39d7_33 .day 5, check_8b3b780d39d7_33 .day 6, check_8b3b780d39d7_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第五十九条　违反本条例规定，在寺观教堂外利用声、光、电等技术合成大型露天宗教造像的，由宗教事务部门责令改正；拒不改正的，处一千元以上一万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8b3b780d39d7_59 := inBand 100000 1000000
theorem rule_8b3b780d39d7_59 (fen : Nat) :
    check_8b3b780d39d7_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8b3b780d39d7_59 99999, check_8b3b780d39d7_59 100000, check_8b3b780d39d7_59 1000000, check_8b3b780d39d7_59 1000001) =
    (false, true, true, false) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第六十条　违反本条例规定，宗教团体、宗教院校、宗教活动场所擅自开展超出日常规模的宗教活动，擅自举办或者合作开展研讨会、论坛等活动的，由宗教事务部门责令改正；拒不改正的，处二万元以上十万元以下罚款，有违法所得、非法财物的，没收违法所得和非法财物。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8b3b780d39d7_60 := inBand 2000000 10000000
theorem rule_8b3b780d39d7_60 (fen : Nat) :
    check_8b3b780d39d7_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8b3b780d39d7_60 1999999, check_8b3b780d39d7_60 2000000, check_8b3b780d39d7_60 10000000, check_8b3b780d39d7_60 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第十七条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
以低于成本的价格销售商品，有下列情形之一的，不属于不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业、拆迁降价销售商品。
任一情形 · 「以低于成本的价格销售商品，有下列情形之一的，不属于不正当竞争行为：」
-/
def check_c0eb69eaf61a_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c0eb69eaf61a_17 (x1 x2 x3 x4 : Bool) :
    check_c0eb69eaf61a_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c0eb69eaf61a_17, and_assoc]
example : (check_c0eb69eaf61a_17 false false false false, check_c0eb69eaf61a_17 false false false true, check_c0eb69eaf61a_17 true false false false) =
    (false, true, true) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十四条　违反本办法第十一条规定的，由市监督检查部门责令停止违法行为，可处以五万元以上十万元以下的罚款；情节严重的，处以十万元以上二十万元以下的罚款。
被指定的经营者借此销售质次价高商品或者滥收费用的，由监督检查部门没收违法所得，可处以违法所得一倍以上二倍以下的罚款；情节严重的，处以二倍以上三倍以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c0eb69eaf61a_24 := inBand 5000000 10000000
theorem rule_c0eb69eaf61a_24 (fen : Nat) :
    check_c0eb69eaf61a_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c0eb69eaf61a_24 4999999, check_c0eb69eaf61a_24 5000000, check_c0eb69eaf61a_24 10000000, check_c0eb69eaf61a_24 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十六条　违反本办法第十三条规定，构成犯罪的，依法追究刑事责任；不构成犯罪的，监督检查部门可处以一万元以上十万元以下的罚款；情节严重的，处以十万元以上二十万元以下的罚款。有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c0eb69eaf61a_26 := inBand 1000000 10000000
theorem rule_c0eb69eaf61a_26 (fen : Nat) :
    check_c0eb69eaf61a_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c0eb69eaf61a_26 999999, check_c0eb69eaf61a_26 1000000, check_c0eb69eaf61a_26 10000000, check_c0eb69eaf61a_26 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十七条　违反本办法第十四条规定的，由监督检查部门责令停止违法行为，并消除影响。对违反本办法第十四条第（二）项、第（五）项规定的，可处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款。对违反本办法第十四条第（一）项、第（三）项、第（四）项规定的，可处以五万元以上十万元以下的罚款；情节严重的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c0eb69eaf61a_27 := inBand 1000000 5000000
theorem rule_c0eb69eaf61a_27 (fen : Nat) :
    check_c0eb69eaf61a_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c0eb69eaf61a_27 999999, check_c0eb69eaf61a_27 1000000, check_c0eb69eaf61a_27 5000000, check_c0eb69eaf61a_27 5000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第二十九条　违反本办法第十六条规定的，由监督检查部门责令停止违法行为，可处以一万元以上十万元以下的罚款；情节严重的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c0eb69eaf61a_29 := inBand 1000000 10000000
theorem rule_c0eb69eaf61a_29 (fen : Nat) :
    check_c0eb69eaf61a_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c0eb69eaf61a_29 999999, check_c0eb69eaf61a_29 1000000, check_c0eb69eaf61a_29 10000000, check_c0eb69eaf61a_29 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第三十条　违反本办法第十九条规定的，由监督检查部门责令停止违法行为，可处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c0eb69eaf61a_30 := inBand 1000000 5000000
theorem rule_c0eb69eaf61a_30 (fen : Nat) :
    check_c0eb69eaf61a_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c0eb69eaf61a_30 999999, check_c0eb69eaf61a_30 1000000, check_c0eb69eaf61a_30 5000000, check_c0eb69eaf61a_30 5000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文
第四十三条　违反本办法规定，有下列情形之一的，由市和区人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工代表大会（职工大会）和其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商的。
任一情形 · 「违反本办法规定，有下列情形之一的，由市和区人民政府责令改正，依法处理：」
-/
def check_e3ecc4fc9aeb_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e3ecc4fc9aeb_43 (x1 x2 x3 x4 : Bool) :
    check_e3ecc4fc9aeb_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e3ecc4fc9aeb_43, and_assoc]
example : (check_e3ecc4fc9aeb_43 false false false false, check_e3ecc4fc9aeb_43 false false false true, check_e3ecc4fc9aeb_43 true false false false) =
    (false, true, true) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文
第四十六条　本办法自2024年9月1日起施行。
施行日 · 「本办法自2024年9月1日起施行。」
-/
def check_e3ecc4fc9aeb_46 := reached 20240901
theorem rule_e3ecc4fc9aeb_46 (d : Nat) (h : check_e3ecc4fc9aeb_46 d) (later : Nat) (le : d ≤ later) :
    check_e3ecc4fc9aeb_46 later := reached_later h le
example : ¬ check_e3ecc4fc9aeb_46 20240831 ∧ check_e3ecc4fc9aeb_46 20240901 := by
  unfold check_e3ecc4fc9aeb_46 reached
  decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文
第十九条　经产前检查，医师发现或者怀疑胎儿异常的，应当建议孕妇到具有产前筛查与诊断资格的医疗保健机构进行产前筛查与诊断。
经产前筛查与诊断，发现有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）因患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前筛查与诊断，发现有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：」
-/
def check_2f6c88a4c174_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2f6c88a4c174_19 (x1 x2 x3 : Bool) :
    check_2f6c88a4c174_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2f6c88a4c174_19, and_assoc]
example : (check_2f6c88a4c174_19 false false false, check_2f6c88a4c174_19 false false true, check_2f6c88a4c174_19 true false false) =
    (false, true, true) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文
第二十九条　当事人对医疗保健机构出具的婚前医学检查结果、遗传病诊断、产前筛查与诊断持有异议的，可以在接到检查结果或者诊断之日起十五日内，向医疗保健机构所在区鉴定委员会申请医学技术鉴定。
申请医学技术鉴定的，应当向鉴定委员会提交有关材料，填写《母婴保健技术鉴定申请表》，并按照规定交纳鉴定费用。
日数余量 · 「十五日内」
-/
def check_2f6c88a4c174_29 := remaining .day 15
theorem rule_2f6c88a4c174_29 (used : Nat) :
    (∃ r : Int, check_2f6c88a4c174_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2f6c88a4c174_29 .day 14, check_2f6c88a4c174_29 .day 15, check_2f6c88a4c174_29 .day 16, check_2f6c88a4c174_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文
第三十七条　违反本办法规定，人类辅助生殖技术服务机构超出执业范围提供技术服务的、人类精子库技术服务机构未按照国家规定开展技术服务的，由市卫生计生行政部门给予警告、并处一万元以上三万元以下罚款；情节严重的，吊销执业许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2f6c88a4c174_37 := inBand 1000000 3000000
theorem rule_2f6c88a4c174_37 (fen : Nat) :
    check_2f6c88a4c174_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2f6c88a4c174_37 999999, check_2f6c88a4c174_37 1000000, check_2f6c88a4c174_37 3000000, check_2f6c88a4c174_37 3000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文
第二十六条　违反本办法规定，在水土流失重点预防区和水土流失重点治理区采伐林木不采取水土保持措施的，由批准采伐的部门、水行政主管部门责令限期改正，采取补救措施；造成水土流失的，由水行政主管部门按照造成水土流失面积处每平方米二元以上十元以下罚款。
罚款区间 · 「二元以上十元以下罚款」
-/
def check_7f837aac0764_26 := inBand 200 1000
theorem rule_7f837aac0764_26 (fen : Nat) :
    check_7f837aac0764_26 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (check_7f837aac0764_26 199, check_7f837aac0764_26 200, check_7f837aac0764_26 1000, check_7f837aac0764_26 1001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文
第二十七条　违反本办法规定，依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者水土保持方案未经批准而开工建设的，由水行政主管部门责令限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_7f837aac0764_27 := inBand 5000000 50000000
theorem rule_7f837aac0764_27 (fen : Nat) :
    check_7f837aac0764_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7f837aac0764_27 4999999, check_7f837aac0764_27 5000000, check_7f837aac0764_27 50000000, check_7f837aac0764_27 50000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第二十九条　在河道、湖泊、渠道、水库、海挡、输水管线等水工程管理范围内，禁止下列行为：
（一）擅自砍伐防护林木、挖筑池塘；
（二）修建房屋、坟墓或者其他阻碍行洪、危害水工程安全的建（构）筑物；
（三）倾倒、堆放、掩埋工业、建筑废弃物和生活垃圾；
（四）种植阻碍行洪、排涝、输水的林木和高秆作物；
（五）在堤坝垦植、铲草、放牧；
（六）从事其他影响水工程运行和危害水工程安全的活动。
禁止行为 · 「在河道、湖泊、渠道、水库、海挡、输水管线等水工程管理范围内，禁止下列行为：」
-/
def check_47bcc89184c6_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_47bcc89184c6_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_47bcc89184c6_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_47bcc89184c6_29, and_assoc]
example : (check_47bcc89184c6_29 false false false false false false, check_47bcc89184c6_29 false false false false false true, check_47bcc89184c6_29 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第三十二条　水行政主管部门应当按照本市防洪规划、河道（水库）整治规划及河势现状等情况，编制河道采砂取土规划，确定年度采砂、采石、取土控制总量并划定禁采区，规定禁采期。
在本市河道、水库管理范围内采砂、采石、取土的，应当向水行政主管部门申请办理采砂许可证。
申请采砂、采石、取土的，应当符合下列条件：
（一）符合防洪整治规划和水利技术规范等相关规定；
（二）涉及第三人利益的，应当与第三人达成协议；
（三）有相应的设备、专业技术人员。
全部条件 · 「申请采砂、采石、取土的，应当符合下列条件：」
-/
def check_47bcc89184c6_32 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_47bcc89184c6_32 (x1 x2 x3 : Bool) :
    check_47bcc89184c6_32 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_47bcc89184c6_32, and_assoc]
example : (check_47bcc89184c6_32 true true true, check_47bcc89184c6_32 true true false, check_47bcc89184c6_32 false true true) =
    (true, false, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第三十五条　违反本办法规定，在城市供水河道、水库以外新建、改建、扩建排污（水）口未按照审查同意的设计文件和施工方案进行施工的，由水行政主管部门责令改正，并根据情节轻重处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_47bcc89184c6_35 := inBand 1000000 10000000
theorem rule_47bcc89184c6_35 (fen : Nat) :
    check_47bcc89184c6_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_47bcc89184c6_35 999999, check_47bcc89184c6_35 1000000, check_47bcc89184c6_35 10000000, check_47bcc89184c6_35 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第三十八条　违反本办法规定，未办理取水许可擅自取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处五万元以上十万元以下的罚款。
违反本办法规定，未按照批准的取水许可规定条件取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_47bcc89184c6_38 := inBand 5000000 10000000
theorem rule_47bcc89184c6_38 (fen : Nat) :
    check_47bcc89184c6_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_47bcc89184c6_38 4999999, check_47bcc89184c6_38 5000000, check_47bcc89184c6_38 10000000, check_47bcc89184c6_38 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第三十九条　违反本办法规定，未经水行政主管部门批准擅自凿井的，由水行政主管部门责令停止违法行为，限期补办手续；逾期不补办或者补办未被批准的，责令限期封填，并处一万元以上五万元以下罚款。
违反本办法规定，建设凿井工程不符合规定条件的，由水行政主管部门责令限期改正，按照情节轻重，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47bcc89184c6_39 := inBand 1000000 5000000
theorem rule_47bcc89184c6_39 (fen : Nat) :
    check_47bcc89184c6_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47bcc89184c6_39 999999, check_47bcc89184c6_39 1000000, check_47bcc89184c6_39 5000000, check_47bcc89184c6_39 5000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第四十条　违反本办法规定，利用地源热泵技术取用地下水不进行监测的，由水行政主管部门责令改正，并可处一千元以上一万元以下罚款。
违反本办法规定，利用地源热泵技术取用地下水未达到采灌平衡的，由水行政主管部门责令停止使用，采取补救措施，处二万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_47bcc89184c6_40 := inBand 100000 1000000
theorem rule_47bcc89184c6_40 (fen : Nat) :
    check_47bcc89184c6_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_47bcc89184c6_40 99999, check_47bcc89184c6_40 100000, check_47bcc89184c6_40 1000000, check_47bcc89184c6_40 1000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第四十一条　违反本办法规定，对达到设计使用年限或者出水量异常、水质恶化的取水井未作鉴定的，由水行政主管部门委托有关专业技术单位鉴定，鉴定费用由井权人承担。
违反本办法规定，经鉴定失去使用价值的井未封填或者未按照水利工程技术规范进行封填的，由水行政主管部门责令限期封填或者采取补救措施；逾期不封填或者不采取补救措施的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_47bcc89184c6_41 := inBand 1000000 3000000
theorem rule_47bcc89184c6_41 (fen : Nat) :
    check_47bcc89184c6_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_47bcc89184c6_41 999999, check_47bcc89184c6_41 1000000, check_47bcc89184c6_41 3000000, check_47bcc89184c6_41 3000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第四十二条　违反本办法规定，在河道、湖泊、渠道、水库、海挡、输水管线等水工程管理范围内，从事影响水工程运行和危害水工程安全活动的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款。
法律、法规对前款行为有处罚规定的，从其规定。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47bcc89184c6_42 := inBand 1000000 5000000
theorem rule_47bcc89184c6_42 (fen : Nat) :
    check_47bcc89184c6_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47bcc89184c6_42 999999, check_47bcc89184c6_42 1000000, check_47bcc89184c6_42 5000000, check_47bcc89184c6_42 5000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第四十三条　违反本办法规定，在城市供水水库、河道以外的水库、河道、渠道内从事养殖、捕捞等活动影响行洪、排涝的，由水行政主管部门责令停止违法行为，恢复原状，没收非法财物，并处一千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_47bcc89184c6_43 := inBand 100000 2000000
theorem rule_47bcc89184c6_43 (fen : Nat) :
    check_47bcc89184c6_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_47bcc89184c6_43 99999, check_47bcc89184c6_43 100000, check_47bcc89184c6_43 2000000, check_47bcc89184c6_43 2000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第四十四条　违反本办法规定，在河道、水库管理范围内采砂、采石、取土未办理许可证的，由水行政主管部门责令停止违法行为，没收违法所得和非法采砂机具，并处二万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款。
违反本办法规定，未按照许可规定的要求采砂、采石、取土的，由水行政主管部门责令停止违法行为，没收违法所得，处二万元以上五万元以下罚款，并吊销采砂许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_47bcc89184c6_44 := inBand 5000000 10000000
theorem rule_47bcc89184c6_44 (fen : Nat) :
    check_47bcc89184c6_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_47bcc89184c6_44 4999999, check_47bcc89184c6_44 5000000, check_47bcc89184c6_44 10000000, check_47bcc89184c6_44 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文
第四十六条　破坏种质资源保护设施或者标志的，农业、林业主管部门责令恢复原状，并处五百元以上五千元以下罚款；拒不恢复原状的，由农业、林业主管部门代为恢复，所需费用由违法者承担。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_cde4d7109e23_46 := inBand 50000 500000
theorem rule_cde4d7109e23_46 (fen : Nat) :
    check_cde4d7109e23_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_cde4d7109e23_46 49999, check_cde4d7109e23_46 50000, check_cde4d7109e23_46 500000, check_cde4d7109e23_46 500001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文
第十三条　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请后，可以制作《集会游行示威协商通知书》，分别送达集会、游行、示威的负责人和有关机关或者单位协商解决问题，并可以将申请举行的时间推迟五日。有关机关或者单位和集会、游行、示威的负责人应当在接到协商通知书之日起二日内进行协商，并填写《集会游行示威协商结果报告书》，由有关机关或者单位送交主管机关。
集会、游行、示威申请符合法定条件而有关机关或者单位拒绝与集会、游行、示威的负责人协商的，主管机关可予许可；集会、游行、示威的负责人拒绝与有关机关或者单位进行协商的，主管机关可不予许可。
日数余量 · 「二日内」
-/
def check_630fae7820ff_13 := remaining .day 2
theorem rule_630fae7820ff_13 (used : Nat) :
    (∃ r : Int, check_630fae7820ff_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_630fae7820ff_13 .day 1, check_630fae7820ff_13 .day 2, check_630fae7820ff_13 .day 3, check_630fae7820ff_13 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文
第十六条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_630fae7820ff_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_630fae7820ff_16 (x1 x2 x3 x4 : Bool) :
    check_630fae7820ff_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_630fae7820ff_16, and_assoc]
example : (check_630fae7820ff_16 false false false false, check_630fae7820ff_16 false false false true, check_630fae7820ff_16 true false false false) =
    (false, true, true) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文
第十七条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以在接到决定书之日起三日内，向同级人民政府申请复议。申请复议时，应当填写《集会游行示威申请复议书》，连同主管机关作出的不许可决定书一并递交同级人民政府，由同级人民政府作出决定。
日数余量 · 「三日内」
-/
def check_630fae7820ff_17 := remaining .day 3
theorem rule_630fae7820ff_17 (used : Nat) :
    (∃ r : Int, check_630fae7820ff_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_630fae7820ff_17 .day 2, check_630fae7820ff_17 .day 3, check_630fae7820ff_17 .day 4, check_630fae7820ff_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十二条　审计机关出具审计报告前，应当征求被审计单位的意见。出具经济责任审计报告前，应当征求被审计人员和所在单位的意见。
被征求意见的单位和人员对征求意见的审计报告有意见的，可以自收到审计报告之日起十个工作日内提出书面意见。遇有特殊情况需要延长的，经审计机关主要负责人批准可以延长期限，但最多不超过十个工作日。逾期未提出意见也未申请延期的，视为同意。
工作日数余量 · 「自收到审计报告之日起十个工作日内」
-/
def check_6a4c89ac941f_22 := remaining .workday 10
theorem rule_6a4c89ac941f_22 (used : Nat) :
    (∃ r : Int, check_6a4c89ac941f_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6a4c89ac941f_22 .workday 9, check_6a4c89ac941f_22 .workday 10, check_6a4c89ac941f_22 .workday 11, check_6a4c89ac941f_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十四条　被审计单位自收到审计报告之日起六十日内，应当将审计报告提出的财政收支或者财务收支管理的意见和建议的整改落实情况，书面告知审计机关。
日数余量 · 「自收到审计报告之日起六十日内」
-/
def check_6a4c89ac941f_24 := remaining .day 60
theorem rule_6a4c89ac941f_24 (used : Nat) :
    (∃ r : Int, check_6a4c89ac941f_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6a4c89ac941f_24 .day 59, check_6a4c89ac941f_24 .day 60, check_6a4c89ac941f_24 .day 61, check_6a4c89ac941f_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十八条　专项审计调查结束后，审计机关应当出具专项审计调查报告。在出具专项审计调查报告前，审计机关应当就专项审计调查报告有关内容征求被调查单位和有关部门的意见。
被调查单位或者有关部门对征求意见的专项审计调查报告有关内容有意见的，应当自收到专项审计调查报告之日起十个工作日内提出书面意见。
工作日数余量 · 「自收到专项审计调查报告之日起十个工作日内」
-/
def check_6a4c89ac941f_28 := remaining .workday 10
theorem rule_6a4c89ac941f_28 (used : Nat) :
    (∃ r : Int, check_6a4c89ac941f_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6a4c89ac941f_28 .workday 9, check_6a4c89ac941f_28 .workday 10, check_6a4c89ac941f_28 .workday 11, check_6a4c89ac941f_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十九条　专项审计调查报告中涉及被调查单位或者有关部门整改落实的内容，审计机关应当书面告知被调查的相关单位或者有关部门。被告知的单位和部门应当在六十日内将整改落实情况，书面告知审计机关。
日数余量 · 「六十日内」
-/
def check_6a4c89ac941f_29 := remaining .day 60
theorem rule_6a4c89ac941f_29 (used : Nat) :
    (∃ r : Int, check_6a4c89ac941f_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6a4c89ac941f_29 .day 59, check_6a4c89ac941f_29 .day 60, check_6a4c89ac941f_29 .day 61, check_6a4c89ac941f_29 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十一条　申请取得客运公共交通线路经营权，应当具备下列条件：
(一)具有企业法人资格；
(二)具有符合线路运营要求的车辆或者相应的车辆购置资金；
(三)具有健全的运营、服务、安全管理制度；
(四)具有相应的管理人员和合格的驾驶员、调度员等人员。
全部条件 · 「申请取得客运公共交通线路经营权，应当具备下列条件：」
-/
def check_1c2db3962bd1_21 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_1c2db3962bd1_21 (x1 x2 x3 x4 : Bool) :
    check_1c2db3962bd1_21 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_1c2db3962bd1_21, and_assoc]
example : (check_1c2db3962bd1_21 true true true true, check_1c2db3962bd1_21 true true true false, check_1c2db3962bd1_21 false true true true) =
    (true, false, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第三十四条　禁止下列妨碍客运公共交通运营的行为：
(一)在客运公共交通场站及其出入口通道停放车辆、堆放杂物或者摆摊设点；
(二)拦截运营车辆；
(三)损坏运营车辆和设施设备；
(四)占用、损毁、拆除客运公共交通场站及其设施；
(五)其他妨碍客运公共交通运营的行为。
禁止行为 · 「禁止下列妨碍客运公共交通运营的行为：」
-/
def check_1c2db3962bd1_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c2db3962bd1_34 (x1 x2 x3 x4 x5 : Bool) :
    check_1c2db3962bd1_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c2db3962bd1_34, and_assoc]
example : (check_1c2db3962bd1_34 false false false false false, check_1c2db3962bd1_34 false false false false true, check_1c2db3962bd1_34 true false false false false) =
    (false, true, true) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第三十八条　市客运公共交通管理机构和区县交通运输行政管理部门受理乘客投诉后，应当在十五个工作日内答复；情况复杂的，应当在二十个工作日内答复。
客运公共交通经营者收到乘客投诉后，应当在十个工作日内答复。
工作日数余量 · 「十五个工作日内」
-/
def check_1c2db3962bd1_38 := remaining .workday 15
theorem rule_1c2db3962bd1_38 (used : Nat) :
    (∃ r : Int, check_1c2db3962bd1_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_1c2db3962bd1_38 .workday 14, check_1c2db3962bd1_38 .workday 15, check_1c2db3962bd1_38 .workday 16, check_1c2db3962bd1_38 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第三十九条　违反本条例第十九条第一款规定的，由交通运输行政管理部门处以五千元以上五万元以下罚款；在作出行政处罚前，可以扣押非法运营的车辆。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1c2db3962bd1_39 := inBand 500000 5000000
theorem rule_1c2db3962bd1_39 (fen : Nat) :
    check_1c2db3962bd1_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1c2db3962bd1_39 499999, check_1c2db3962bd1_39 500000, check_1c2db3962bd1_39 5000000, check_1c2db3962bd1_39 5000001) =
    (false, true, true, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第四十条　客运公共交通线路经营者违反本条例第二十四条第一款规定的，由交通运输行政管理部门没收转让所得，吊销线路经营权证书。
客运公共交通线路经营者违反本条例第二十五条第一款规定的，由交通运输行政管理部门处以五千元以上五万元以下罚款；情节严重的，吊销线路经营权证书。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1c2db3962bd1_40 := inBand 500000 5000000
theorem rule_1c2db3962bd1_40 (fen : Nat) :
    check_1c2db3962bd1_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1c2db3962bd1_40 499999, check_1c2db3962bd1_40 500000, check_1c2db3962bd1_40 5000000, check_1c2db3962bd1_40 5000001) =
    (false, true, true, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第四十一条　客运公共交通线路经营者违反本条例第二十六条、第二十七条规定的，由市客运公共交通管理机构或者区县交通运输行政管理部门责令改正，并可处以一千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1c2db3962bd1_41 := inBand 100000 1000000
theorem rule_1c2db3962bd1_41 (fen : Nat) :
    check_1c2db3962bd1_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1c2db3962bd1_41 99999, check_1c2db3962bd1_41 100000, check_1c2db3962bd1_41 1000000, check_1c2db3962bd1_41 1000001) =
    (false, true, true, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第四十二条　客运公共交通驾驶员违反本条例第二十八条规定的，由市客运公共交通管理机构或者区县交通运输行政管理部门对其所属的客运公共交通线路经营者处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1c2db3962bd1_42 := inBand 50000 100000
theorem rule_1c2db3962bd1_42 (fen : Nat) :
    check_1c2db3962bd1_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1c2db3962bd1_42 49999, check_1c2db3962bd1_42 50000, check_1c2db3962bd1_42 100000, check_1c2db3962bd1_42 100001) =
    (false, true, true, false) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第四十三条　违反本条例第三十四条规定的，由市客运公共交通管理机构或者区县交通运输行政管理部门责令改正，对个人可处以五百元以上二千元以下罚款，对单位可处以二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1c2db3962bd1_43 := inBand 50000 200000
theorem rule_1c2db3962bd1_43 (fen : Nat) :
    check_1c2db3962bd1_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1c2db3962bd1_43 49999, check_1c2db3962bd1_43 50000, check_1c2db3962bd1_43 200000, check_1c2db3962bd1_43 200001) =
    (false, true, true, false) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第二十五条　乘客对违反本条例规定的行为，可以向客运出租汽车经营企业、客运出租汽车服务管理组织或者交通运输管理部门投诉。
客运出租汽车经营企业、客运出租汽车服务管理组织受理乘客的投诉后，应当在十日内做出答复。
交通运输管理部门在受理乘客投诉后，一个月内处理完毕；情况复杂的，可以在三个月内处理完毕。
日数余量 · 「十日内」
-/
def check_1dfc1a041c05_25 := remaining .day 10
theorem rule_1dfc1a041c05_25 (used : Nat) :
    (∃ r : Int, check_1dfc1a041c05_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1dfc1a041c05_25 .day 9, check_1dfc1a041c05_25 .day 10, check_1dfc1a041c05_25 .day 11, check_1dfc1a041c05_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第三十条　客运出租汽车驾驶员违反本条例第二十条、第二十二条第二款规定的，由交通运输管理部门责令改正，并可处以五十元以上五百元以下罚款；情节严重的，处以五百元以上五千元以下罚款，并可以吊销驾驶员客运资格证，其中违反本条例第二十条第（六）项规定的，还可以吊销客运出租汽车车辆运营证。
客运出租汽车驾驶员违反本条例第二十六条规定经两次通知拒不参加集中培训的，由交通运输管理部门吊销驾驶员客运资格证。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1dfc1a041c05_30 := inBand 5000 50000
theorem rule_1dfc1a041c05_30 (fen : Nat) :
    check_1dfc1a041c05_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1dfc1a041c05_30 4999, check_1dfc1a041c05_30 5000, check_1dfc1a041c05_30 50000, check_1dfc1a041c05_30 50001) =
    (false, true, true, false) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第三十一条　违反本条例第十三条第一款、第三款规定，无客运出租汽车经营资格证、客运出租汽车车辆运营证从事客运出租汽车业务的，由交通运输管理部门责令停止经营，暂扣车辆，没收违法所得，并按每辆车处以三千元以上三万元以下罚款；无驾驶员客运资格证从事客运出租汽车业务的，由交通运输管理部门责令停止经营，没收违法所得，并处以五百元以上二千元以下罚款；非法安装客运出租汽车运营标志和设施的，由交通运输管理部门责令拆除，并处以五百元以上二千元以下罚款。
违反本条例第十三条第二款规定的，由交通运输管理部门没收违法所得和违法证件，并可按每证处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1dfc1a041c05_31 := inBand 300000 3000000
theorem rule_1dfc1a041c05_31 (fen : Nat) :
    check_1dfc1a041c05_31 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1dfc1a041c05_31 299999, check_1dfc1a041c05_31 300000, check_1dfc1a041c05_31 3000000, check_1dfc1a041c05_31 3000001) =
    (false, true, true, false) := by decide

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文
第五十一条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_c3fd5a83cc88_51 := reached 20230901
theorem rule_c3fd5a83cc88_51 (d : Nat) (h : check_c3fd5a83cc88_51 d) (later : Nat) (le : d ≤ later) :
    check_c3fd5a83cc88_51 later := reached_later h le
example : ¬ check_c3fd5a83cc88_51 20230831 ∧ check_c3fd5a83cc88_51 20230901 := by
  unfold check_c3fd5a83cc88_51 reached
  decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第二十二条　从事劳务派遣业务的单位应当在进行工商登记后十日内到所在区人力社保部门备案。
劳务派遣单位应当与用工单位签订劳务派遣协议，与派遣员工签订劳动合同。
日数余量 · 「十日内」
-/
def check_afe5a4bb5fd6_22 := remaining .day 10
theorem rule_afe5a4bb5fd6_22 (used : Nat) :
    (∃ r : Int, check_afe5a4bb5fd6_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_afe5a4bb5fd6_22 .day 9, check_afe5a4bb5fd6_22 .day 10, check_afe5a4bb5fd6_22 .day 11, check_afe5a4bb5fd6_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第二十四条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）超出许可范围经营；
（三）介绍未满十六周岁的未成年人就业；
（四）为无合法证照的用人单位提供职业中介服务；
（五）以暴力、欺诈、胁迫等方式进行职业中介活动；
（六）与用人单位恶意串通损害求职者合法权益；
（七）伪造、涂改、转让职业中介许可证；
（八）扣押劳动者的居民身份证和其他证件或者向劳动者收取押金；
（九）其他违反法律、法规的职业中介活动。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_afe5a4bb5fd6_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_afe5a4bb5fd6_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_afe5a4bb5fd6_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_afe5a4bb5fd6_24, and_assoc]
example : (check_afe5a4bb5fd6_24 false false false false false false false false false, check_afe5a4bb5fd6_24 false false false false false false false false true, check_afe5a4bb5fd6_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第三十六条　职业中介机构违反本条例第二十四条规定，按照下列规定予以处罚；情节严重的，人力社保部门可以并处吊销职业中介许可证：
（一）违反第（二）项规定，超出许可范围经营的，由人力社保部门责令改正，没收违法所得，并处以三千元以上一万元以下罚款。
（二）违反第（五）项规定，以暴力、欺诈、胁迫等方式进行职业中介活动的，由人力社保部门责令改正，没收违法所得，并处以三千元以上三万元以下罚款；违反治安管理的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
（三）违反第（六）项规定，与用人单位恶意串通损害求职者合法权益的，由人力社保部门责令改正，没收违法所得，并分别处以三千元以上一万元以下罚款；并向求职者双倍返还收取的费用。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_afe5a4bb5fd6_36 := inBand 300000 3000000
theorem rule_afe5a4bb5fd6_36 (fen : Nat) :
    check_afe5a4bb5fd6_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_afe5a4bb5fd6_36 299999, check_afe5a4bb5fd6_36 300000, check_afe5a4bb5fd6_36 3000000, check_afe5a4bb5fd6_36 3000001) =
    (false, true, true, false) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第十四条　工会劳动法律监督委员会应当对用人单位实施经常性监督，建立健全投诉举报制度，并公布工作地点和联系方式，接受对用人单位违反劳动法律法规、侵害劳动者合法权益的情况反映。
投诉举报事项不属于工会劳动法律监督范围或者已经进入行政执法、仲裁、诉讼程序的，工会劳动法律监督委员会不予受理，并于接到投诉举报之日起五个工作日内告知实名投诉举报人。
工作日数余量 · 「五个工作日内」
-/
def check_6583d99f1c45_14 := remaining .workday 5
theorem rule_6583d99f1c45_14 (used : Nat) :
    (∃ r : Int, check_6583d99f1c45_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6583d99f1c45_14 .workday 4, check_6583d99f1c45_14 .workday 5, check_6583d99f1c45_14 .workday 6, check_6583d99f1c45_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第十五条　工会劳动法律监督委员会发现用人单位违反本条例第十三条所列事项的，可以发出或者提请本级工会发出《工会劳动法律监督提示函》。用人单位应当在接到《工会劳动法律监督提示函》之日起十日内作出书面说明。
日数余量 · 「十日内」
-/
def check_6583d99f1c45_15 := remaining .day 10
theorem rule_6583d99f1c45_15 (used : Nat) :
    (∃ r : Int, check_6583d99f1c45_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6583d99f1c45_15 .day 9, check_6583d99f1c45_15 .day 10, check_6583d99f1c45_15 .day 11, check_6583d99f1c45_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第二十一条　市和区人社等部门收到《工会劳动法律监督建议书》后，应当听取劳动者和用人单位意见，依法调查处理，并在办结后五日内向同级总工会反馈处理结果。
工会劳动法律监督委员会收到投诉举报的，应当将处理结果向实名投诉举报人反馈。
日数余量 · 「五日内」
-/
def check_6583d99f1c45_21 := remaining .day 5
theorem rule_6583d99f1c45_21 (used : Nat) :
    (∃ r : Int, check_6583d99f1c45_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6583d99f1c45_21 .day 4, check_6583d99f1c45_21 .day 5, check_6583d99f1c45_21 .day 6, check_6583d99f1c45_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第三十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_6583d99f1c45_33 := reached 20210101
theorem rule_6583d99f1c45_33 (d : Nat) (h : check_6583d99f1c45_33 d) (later : Nat) (le : d ≤ later) :
    check_6583d99f1c45_33 later := reached_later h le
example : ¬ check_6583d99f1c45_33 20201231 ∧ check_6583d99f1c45_33 20210101 := by
  unfold check_6583d99f1c45_33 reached
  decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第十三条　单位和个人应当保持建筑物、构筑物和其他设施的整洁、完好、美观，与周围景观相协调。
本市主要道路两侧和景观区域内的建筑物、构筑物及其他设施的所有人、使用人或者管理人应当按照有关规定，对建筑物、构筑物和其他设施的外部进行清洗或者粉刷；外立面破损的，应当及时修复。主要道路和景观区域的范围，由市城市管理部门会同有关部门确定后报市人民政府批准，并向社会公布。
在道路两侧和景观区域内，对建筑物外檐、构筑物和其他设施进行装修、改建、改变的，或者设置各类标志设施的，应当符合国家城市容貌标准和本市城市容貌管理规范；违反规定的，由城市管理部门责令限期改正；逾期不改正的，可以处五千元以上二万元以下罚款。对建筑物外檐、构筑物和其他设施进行装修、改建、改变，涉及改变规划许可内容的，应当依法办理规划许可手续。
保护性建筑的外观管理，按照有关法律、法规规定执行。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d33e5e249ba3_13 := inBand 500000 2000000
theorem rule_d33e5e249ba3_13 (fen : Nat) :
    check_d33e5e249ba3_13 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d33e5e249ba3_13 499999, check_d33e5e249ba3_13 500000, check_d33e5e249ba3_13 2000000, check_d33e5e249ba3_13 2000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第十六条　任何单位和个人不得在建筑物、构筑物和其他设施以及树木上进行有碍城市容貌的涂写、刻画。在建筑物、构筑物和其他设施以及树木上进行有碍城市容貌的涂写、刻画的，由城市管理部门责令改正，可以并处警告、一百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
任何单位和个人不得在建筑物、构筑物和其他设施上擅自张挂、张贴宣传品等。在建筑物、构筑物和其他设施上张挂、张贴宣传品等，应当向城市管理部门申请办理许可手续。城市管理部门应当自受理申请之日起三日内作出书面决定。经许可张挂或者张贴的，应当在许可的时间和范围内张挂或者张贴，并在期满后及时清除。未经许可或者未按许可内容张挂、张贴的，由城市管理部门责令改正，可以并处警告、一百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
乡镇人民政府、街道办事处应当在住宅小区内设置规范的专用告示栏供单位或者个人使用，并定期维护。
日数余量 · 「自受理申请之日起三日内」
-/
def check_d33e5e249ba3_16 := remaining .day 3
theorem rule_d33e5e249ba3_16 (used : Nat) :
    (∃ r : Int, check_d33e5e249ba3_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d33e5e249ba3_16 .day 2, check_d33e5e249ba3_16 .day 3, check_d33e5e249ba3_16 .day 4, check_d33e5e249ba3_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第十七条　任何单位和个人不得在道路两侧和其他公共场地堆放物料，搭建建筑物、构筑物或者其他设施。因建设等特殊需要，在道路两侧和其他公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，应当征得城市管理部门同意，按照有关规定办理审批手续。
未经批准或者不按批准内容，擅自在道路两侧和其他公共场地堆放物料，影响市容的，由城市管理部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以处二百元以上二千元以下罚款。
未经批准或者不按批准内容，擅自在道路两侧和其他公共场地搭建建筑物、构筑物或者其他设施，影响市容的，由城市管理部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d33e5e249ba3_17 := inBand 20000 200000
theorem rule_d33e5e249ba3_17 (fen : Nat) :
    check_d33e5e249ba3_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d33e5e249ba3_17 19999, check_d33e5e249ba3_17 20000, check_d33e5e249ba3_17 200000, check_d33e5e249ba3_17 200001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第十八条　禁止擅自占用道路和其他公共场地从事售卖、生产、加工、修配、机动车清洗和餐饮等经营活动。违反规定的，由城市管理部门责令限期改正；逾期不改正的，处五十元以上五百元以下罚款，情节严重的，没收非法财物，并可以处五百元以上五千元以下罚款。
区人民政府综合考虑市容和环境卫生、交通安全、公共安全、消费需求等因素，可以根据实际需要划定一定的公共区域用于从事临时经营活动。区人民政府应当组织制定具体方案，明确允许经营活动的区域范围、时段、业态以及市容和环境卫生责任主体及管理要求等，并向社会公布。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_d33e5e249ba3_18 := inBand 5000 50000
theorem rule_d33e5e249ba3_18 (fen : Nat) :
    check_d33e5e249ba3_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_d33e5e249ba3_18 4999, check_d33e5e249ba3_18 5000, check_d33e5e249ba3_18 50000, check_d33e5e249ba3_18 50001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第二十三条　设置城市照明设施应当符合本市城市管理相关规划和有关标准、技术规范。未按照国家城市容貌标准和本市城市管理相关规划要求设置城市照明设施的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
城市照明设施的所有人或者管理人应当对城市照明设施进行定期维护，保持设施功能完好，及时修复损坏的设施。违反规定的，由城市管理部门责令限期改正；逾期不改正的，处三百元以上三千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d33e5e249ba3_23 := inBand 100000 1000000
theorem rule_d33e5e249ba3_23 (fen : Nat) :
    check_d33e5e249ba3_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d33e5e249ba3_23 99999, check_d33e5e249ba3_23 100000, check_d33e5e249ba3_23 1000000, check_d33e5e249ba3_23 1000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第二十五条　景观照明设施应当按照城市管理部门规定的时间启闭。城市管理部门规定景观照明启闭时间，应当区分景观照明设施设置的不同情形，因地制宜明确相关要求。未按照城市管理部门规定的时间启闭的，由城市管理部门责令改正；拒不改正的，处三百元以上三千元以下罚款。
重点区域内的景观照明设施应当纳入全市统一控制系统，集中控制启闭。
景观照明设施的所有人或者使用人改变、移动、拆除景观照明设施的，应当符合景观照明工程相关标准、技术规范。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_d33e5e249ba3_25 := inBand 30000 300000
theorem rule_d33e5e249ba3_25 (fen : Nat) :
    check_d33e5e249ba3_25 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_d33e5e249ba3_25 29999, check_d33e5e249ba3_25 30000, check_d33e5e249ba3_25 300000, check_d33e5e249ba3_25 300001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十条　市人民政府应当制定本市招牌设施设置管理规定，明确招牌设施设置的基本要求，并向社会公布。管理规定应当为经营者自主设计牌匾标识提供创意空间，避免样式、色彩、字体等同质化。
招牌设施设置应当符合本市招牌设施设置管理规定。对招牌设施设置违反管理规定的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
区城市管理部门应当结合本行政区域内不同区域功能、风貌特色和单位特点，对招牌设施设置提供指导和服务。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d33e5e249ba3_30 := inBand 100000 1000000
theorem rule_d33e5e249ba3_30 (fen : Nat) :
    check_d33e5e249ba3_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d33e5e249ba3_30 99999, check_d33e5e249ba3_30 100000, check_d33e5e249ba3_30 1000000, check_d33e5e249ba3_30 1000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十一条　户外广告和招牌设施由所有人或者管理人承担安全管理和日常维护责任。
对于图案、文字、灯光显示不全或者破损、缺失、污浊、腐蚀的户外广告和招牌设施，应当及时修复或者更换。未及时修复或者更换的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
对于存在安全隐患的户外广告和招牌设施，应当及时整修或者拆除。违反规定的，由城市管理部门责令限期改正，可以处一千元以上一万元以下罚款。
大风、暴雨、暴雪、雷电等灾害性天气警报和气象灾害预警信号发布后，户外广告和招牌设施所有人或者管理人应当加强对设施的安全检查，采取相应的安全防范措施，消除安全隐患。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d33e5e249ba3_31 := inBand 50000 500000
theorem rule_d33e5e249ba3_31 (fen : Nat) :
    check_d33e5e249ba3_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d33e5e249ba3_31 49999, check_d33e5e249ba3_31 50000, check_d33e5e249ba3_31 500000, check_d33e5e249ba3_31 500001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十二条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、吐口香糖、便溺；
（二）乱丢烟蒂、瓜果皮核、纸屑以及各类包装废弃物等；
（三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者建筑垃圾；
（四）乱泼乱倒污水、粪便；
（五）占用道路、广场等冲洗车辆；
（六）在公共场地随意放置自设垃圾收集容器、破旧家具；
（七）法律、法规规定的其他影响公共环境卫生的行为。
有第一款第（一）、（二）项行为之一的，由城市管理部门责令即时清除，可以并处警告、五十元以上二百元以下罚款。
有第一款第（三）项行为的，按照有关法律、法规规定处理。
有第一款第（四）项行为的，由城市管理部门责令改正，给予警告，对单位可以并处五千元以上五万元以下罚款；对个人可以并处一百元以上五百元以下罚款。
有第一款第（五）项行为的，由城市管理部门责令改正，对单位处一百元以上一千元以下罚款；对个人处一百元以上五百元以下罚款。
有第一款第（六）项行为的，由城市管理部门责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d33e5e249ba3_32 := inBand 5000 20000
theorem rule_d33e5e249ba3_32 (fen : Nat) :
    check_d33e5e249ba3_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d33e5e249ba3_32 4999, check_d33e5e249ba3_32 5000, check_d33e5e249ba3_32 20000, check_d33e5e249ba3_32 20001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十四条　运输车辆应当保持外型完好、整洁，符合下列环境卫生要求：
（一）禁止车轮带泥污染道路；
（二）运载垃圾、渣土、泥浆、砂石、土方、煤炭和其他散装、流体物料的，应当使用密闭运输工具或者采取其他措施防止遗撒；
（三）严禁运输车辆所载物沿途丢弃、泄漏和遗撒。
违反第一款第（一）项行为的，由城市管理部门责令限期清除，并可以处二千元以上二万元以下罚款。
违反第一款第（二）、（三）项行为的，按照有关法律、法规规定处理。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d33e5e249ba3_34 := inBand 200000 2000000
theorem rule_d33e5e249ba3_34 (fen : Nat) :
    check_d33e5e249ba3_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d33e5e249ba3_34 199999, check_d33e5e249ba3_34 200000, check_d33e5e249ba3_34 2000000, check_d33e5e249ba3_34 2000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十五条　公共绿地养护单位进行管理养护作业时，应当遵守下列规定：
（一）及时清运枯树、残枝和废弃物等杂物；
（二）花坛、绿地、树穴靠近边沿部分的土面应当低于侧石，余土及时清除；
（三）施肥、移种花草、松土、除草、浇水时不得污染周边环境。
违反前款规定的，由城市管理部门责令限期改正；逾期不改正的，处二百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d33e5e249ba3_35 := inBand 20000 50000
theorem rule_d33e5e249ba3_35 (fen : Nat) :
    check_d33e5e249ba3_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d33e5e249ba3_35 19999, check_d33e5e249ba3_35 20000, check_d33e5e249ba3_35 50000, check_d33e5e249ba3_35 50001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十六条　工程施工现场的环境卫生应当遵守以下规定：
（一）临街工地设置实体围挡，堆放的工程渣土、建筑材料不得超过实体围挡的高度；停工场地应当及时整理并作必要的覆盖；
（二）不得向建设工地外排放污水、污泥；
（三）工地出入口处应当采取防治措施，避免污染道路；
（四）工程竣工及时对场地进行清整，达到地平场净；
（五）工地内设置符合规定要求的临时厕所，并保持清洁。
违反前款规定的，由有关部门责令限期改正，给予警告，并可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d33e5e249ba3_36 := inBand 500000 2000000
theorem rule_d33e5e249ba3_36 (fen : Nat) :
    check_d33e5e249ba3_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d33e5e249ba3_36 499999, check_d33e5e249ba3_36 500000, check_d33e5e249ba3_36 2000000, check_d33e5e249ba3_36 2000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十八条　集贸市场内的环境卫生应当符合下列规定：
（一）按照规定要求设置公共厕所，并保持公厕内卫生清洁；
（二）组织专人进行全天保洁，保持市场内整洁有序。
违反前款规定的，由城市管理部门责令限期改正；逾期不改正的，对市场经营者或者管理者处二百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d33e5e249ba3_38 := inBand 20000 100000
theorem rule_d33e5e249ba3_38 (fen : Nat) :
    check_d33e5e249ba3_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d33e5e249ba3_38 19999, check_d33e5e249ba3_38 20000, check_d33e5e249ba3_38 100000, check_d33e5e249ba3_38 100001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第三十九条　临时占用道路、广场等公共场地举办文化、体育、商业等活动的，举办单位应当按照要求设置环境卫生设施，及时清除产生的废弃物，保持公共场地整洁；举办活动结束，应当及时清除设置的设施。
违反前款规定的，由城市管理部门责令限期改正；逾期不改正的，处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_d33e5e249ba3_39 := inBand 30000 300000
theorem rule_d33e5e249ba3_39 (fen : Nat) :
    check_d33e5e249ba3_39 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_d33e5e249ba3_39 29999, check_d33e5e249ba3_39 30000, check_d33e5e249ba3_39 300000, check_d33e5e249ba3_39 300001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第四十条　机动车清洗服务单位应当保持车辆清洗场所整洁，采取措施防止污水外溢及废弃物向外散落。违反规定的，由城市管理部门责令限期改正，可以处一千元以上一万元以下罚款。
清洗机动车所产生的油污、淤泥、污水及其他污物，应当按照生态环境、排水、环境卫生的有关规定处理，不得任意排放、堆放和倾倒。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d33e5e249ba3_40 := inBand 100000 1000000
theorem rule_d33e5e249ba3_40 (fen : Nat) :
    check_d33e5e249ba3_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d33e5e249ba3_40 99999, check_d33e5e249ba3_40 100000, check_d33e5e249ba3_40 1000000, check_d33e5e249ba3_40 1000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第四十一条　禁止在城市化管理区域内饲养鸡、鸭、鹅、猪、羊、兔、驴、马、牛、骡、食用鸽等影响市容和环境卫生的畜禽。违反规定的，由城市管理部门责令限期改正；逾期不改正的，予以没收，可以处五十元以上五百元以下罚款。
因科研、教学等特殊需要饲养畜禽的，应当按照有关规定加强管理，不得影响市容和环境卫生。
饲养宠物不得影响环境卫生。对宠物在道路和其他公共场地产生的粪便及其他废弃物，饲养人或者管理人应当立即清除。未及时清除粪便及其他废弃物的，由城市管理部门责令饲养人或者管理人及时清除；拒不清除的，处五十元以上二百元以下罚款。
饲养信鸽应当符合有关规定，具备相应条件，并采取措施防止对市容和环境卫生产生影响。饲养信鸽影响市容和环境卫生的，由城市管理部门责令限期改正；拒不改正的，责令拆除鸽舍，可以处一百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_d33e5e249ba3_41 := inBand 5000 50000
theorem rule_d33e5e249ba3_41 (fen : Nat) :
    check_d33e5e249ba3_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_d33e5e249ba3_41 4999, check_d33e5e249ba3_41 5000, check_d33e5e249ba3_41 50000, check_d33e5e249ba3_41 50001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第四十四条　任何单位和个人不得有下列行为：
（一）将建筑垃圾混入生活垃圾；
（二）将危险废物混入建筑垃圾；
（三）擅自设立弃置场受纳建筑垃圾；
（四）工程施工单位擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾。
违反第一款第（一）项行为的，由城市管理部门责令限期改正，给予警告，对单位处三千元以下罚款，对个人处二百元以下罚款。
违反第一款第（二）项行为的，由生态环境部门按照有关法律规定处罚。
违反第一款第（三）项行为的，由城市管理部门责令限期改正，给予警告，对单位处五千元以上一万元以下罚款，对个人处三千元以下罚款。
违反第一款第（四）项行为的，由城市管理部门按照有关法律规定处罚。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d33e5e249ba3_44 := inBand 500000 1000000
theorem rule_d33e5e249ba3_44 (fen : Nat) :
    check_d33e5e249ba3_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d33e5e249ba3_44 499999, check_d33e5e249ba3_44 500000, check_d33e5e249ba3_44 1000000, check_d33e5e249ba3_44 1000001) =
    (false, true, true, false) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第五十二条　禁止擅自将环境卫生设施和附属物损毁、移动、占用、关闭、闲置、拆除或者改变用途。违反规定的，由城市管理部门责令恢复原状或者补建；拒不恢复原状或者补建的，按照重置价格赔偿损失，并处一千元以上三万元以下罚款。法律、法规对生活垃圾处理设施、场所另有规定的，从其规定。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_d33e5e249ba3_52 := inBand 100000 3000000
theorem rule_d33e5e249ba3_52 (fen : Nat) :
    check_d33e5e249ba3_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_d33e5e249ba3_52 99999, check_d33e5e249ba3_52 100000, check_d33e5e249ba3_52 3000000, check_d33e5e249ba3_52 3000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第十五条　禁止建设工程承包单位下列行为：
（一）施工总承包单位将建设工程分包给不具备相应等级资质的单位；
（二）施工总承包单位将主体工程分包给其他单位；
（三）总承包合同中未作约定，又未经建设单位书面同意，施工总承包单位将其承包的主体工程以外的部分分包给其他单位；
（四）专业承包单位将其承包的建设工程分包给其他专业承包单位；
（五）劳务分包单位将其承包的劳务作业分包给其他劳务分包单位；
（六）法律、法规、规章禁止的其他违法分包行为。
禁止行为 · 「禁止建设工程承包单位下列行为：」
-/
def check_11269947277d_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_11269947277d_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_11269947277d_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_11269947277d_15, and_assoc]
example : (check_11269947277d_15 false false false false false false, check_11269947277d_15 false false false false false true, check_11269947277d_15 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第三十四条　双方当事人应当按照建设工程合同约定的期限，完成工程竣工结算。
建设工程合同对竣工结算期限约定不明确的，由双方当事人协商确定；协商不成的，承包单位应当在所承包的建设工程竣工验收后及时提出竣工结算文件，发包单位应当在收到竣工结算文件之日起五十日内完成审核。
双方当事人约定发包单位逾期不答复视为对竣工结算文件认可的，发包单位逾期不予答复，以承包单位提供的竣工结算文件作为结算依据。
日数余量 · 「五十日内」
-/
def check_11269947277d_34 := remaining .day 50
theorem rule_11269947277d_34 (used : Nat) :
    (∃ r : Int, check_11269947277d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 50 :=
  remaining_iff .day 50 used
example : (check_11269947277d_34 .day 49, check_11269947277d_34 .day 50, check_11269947277d_34 .day 51, check_11269947277d_34 .workday 50) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第四十一条　违反本条例第七条规定，勘察、设计、施工、工程监理单位超越本单位资质等级承包工程的，未取得资质证书承包工程的，以欺骗手段取得资质证书承包工程的，根据国家有关规定进行处罚。
建设工程造价咨询、招标代理和质量检测单位，未取得资质证书或者超越本单位资质等级承包工程的，所出具的成果文件无效，由建设行政主管部门责令停止违法行为，并处以一万元以上三万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_11269947277d_41 := inBand 1000000 3000000
theorem rule_11269947277d_41 (fen : Nat) :
    check_11269947277d_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_11269947277d_41 999999, check_11269947277d_41 1000000, check_11269947277d_41 3000000, check_11269947277d_41 3000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第四十四条　违反法律、行政法规和本条例规定，建设单位将建设工程发包给不具有相应等级资质的承包单位或者委托给不具有相应等级资质的工程监理单位的，由建设行政主管部门责令改正，并处以八十万元以上一百万元以下的罚款。
罚款区间 · 「八十万元以上一百万元以下的罚款」
-/
def check_11269947277d_44 := inBand 80000000 100000000
theorem rule_11269947277d_44 (fen : Nat) :
    check_11269947277d_44 fen = true ↔ 80000000 ≤ fen ∧ fen - 80000000 ≤ 20000000 :=
  offset_iff 80000000 100000000 fen (by decide)
example : (check_11269947277d_44 79999999, check_11269947277d_44 80000000, check_11269947277d_44 100000000, check_11269947277d_44 100000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第四十七条　违反本条例第二十条规定，依法必须公开招标的建设工程，建设单位未在建设工程交易市场内进行招标投标活动的，由建设行政主管部门责令改正，并处以五万元以上十万元以下的罚款；对其主要负责人处以一万元以上三万元以下的罚款；主要负责人是国家工作人员的，依法予以处分。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_11269947277d_47 := inBand 5000000 10000000
theorem rule_11269947277d_47 (fen : Nat) :
    check_11269947277d_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11269947277d_47 4999999, check_11269947277d_47 5000000, check_11269947277d_47 10000000, check_11269947277d_47 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第四十八条　建设工程交易市场的管理服务机构及其工作人员违反本条例第二十二条、第二十三条规定，由建设行政主管部门责令改正，对建设工程交易市场的管理服务机构可处以一万元以上五万元以下的罚款；对主要负责人和直接责任人员可处以五千元以下的罚款；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_11269947277d_48 := inBand 1000000 5000000
theorem rule_11269947277d_48 (fen : Nat) :
    check_11269947277d_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_11269947277d_48 999999, check_11269947277d_48 1000000, check_11269947277d_48 5000000, check_11269947277d_48 5000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第四十九条　违反本条例第三十七条规定，聘用单位未对建筑业劳务用工实行实名管理的，由建设行政主管部门责令限期改正；逾期不改正的，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_11269947277d_49 := inBand 5000000 10000000
theorem rule_11269947277d_49 (fen : Nat) :
    check_11269947277d_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11269947277d_49 4999999, check_11269947277d_49 5000000, check_11269947277d_49 10000000, check_11269947277d_49 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第五十一条　违反本条例第三十九条规定，未建立建设项目劳务用工工资预储账户或者未向账户拨付资金的，由建设行政主管部门责令限期改正；逾期不改正的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_11269947277d_51 := inBand 10000000 20000000
theorem rule_11269947277d_51 (fen : Nat) :
    check_11269947277d_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_11269947277d_51 9999999, check_11269947277d_51 10000000, check_11269947277d_51 20000000, check_11269947277d_51 20000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十条　市和区建设行政主管部门查处建筑节能违法行为时，发现应当由其他管理部门予以处理的违法行为，应当在三个工作日内移送相关管理部门处理。相关管理部门应当将处理情况及时予以反馈。
工作日数余量 · 「三个工作日内」
-/
def check_733c1a1fa6bb_50 := remaining .workday 3
theorem rule_733c1a1fa6bb_50 (used : Nat) :
    (∃ r : Int, check_733c1a1fa6bb_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_733c1a1fa6bb_50 .workday 2, check_733c1a1fa6bb_50 .workday 3, check_733c1a1fa6bb_50 .workday 4, check_733c1a1fa6bb_50 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十一条　建设单位违反本条例规定，使用列入国家和本市禁止使用目录的技术、工艺、材料和设备，或者不按照经审查合格的建筑节能施工图设计文件组织建设的，由建设行政主管部门责令限期改正；逾期不改正的，处以二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_733c1a1fa6bb_51 := inBand 20000000 50000000
theorem rule_733c1a1fa6bb_51 (fen : Nat) :
    check_733c1a1fa6bb_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_733c1a1fa6bb_51 19999999, check_733c1a1fa6bb_51 20000000, check_733c1a1fa6bb_51 50000000, check_733c1a1fa6bb_51 50000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十三条　设计单位违反本条例规定，有下列行为之一的，由建设行政主管部门责令限期改正；逾期不改正的，处以十万元以上三十万元以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）设计使用列入国家和本市禁止使用目录的技术、工艺、材料和设备的；
（二）在施工图设计文件中不设置建筑节能设计专篇的；
（三）新建公共建筑不设计用电、用热用冷、用气、用水等分项计量及其数据采集传输装置的；
（四）新建热源的热力出口及热力站不设计供热计量及其数据采集传输装置的。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_733c1a1fa6bb_53 := inBand 10000000 30000000
theorem rule_733c1a1fa6bb_53 (fen : Nat) :
    check_733c1a1fa6bb_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_733c1a1fa6bb_53 9999999, check_733c1a1fa6bb_53 10000000, check_733c1a1fa6bb_53 30000000, check_733c1a1fa6bb_53 30000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十四条　施工单位违反本条例规定，使用列入国家和本市禁止使用目录的技术、工艺、材料和设备，由建设行政主管部门责令限期改正；逾期不改正的，处以十万元以上二十万元以下的罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_733c1a1fa6bb_54 := inBand 10000000 20000000
theorem rule_733c1a1fa6bb_54 (fen : Nat) :
    check_733c1a1fa6bb_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_733c1a1fa6bb_54 9999999, check_733c1a1fa6bb_54 10000000, check_733c1a1fa6bb_54 20000000, check_733c1a1fa6bb_54 20000001) =
    (false, true, true, false) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十五条　建筑能效测评机构违反本条例规定，出具虚假建筑能效测评报告的，由市建设行政主管部门责令撤回虚假报告，停止其六个月内在本市从事建筑能效测评活动，并处以五万元以上十万元以下的罚款；情节严重的，撤销其建筑能效测评机构的资格认定。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_733c1a1fa6bb_55 := inBand 5000000 10000000
theorem rule_733c1a1fa6bb_55 (fen : Nat) :
    check_733c1a1fa6bb_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_733c1a1fa6bb_55 4999999, check_733c1a1fa6bb_55 5000000, check_733c1a1fa6bb_55 10000000, check_733c1a1fa6bb_55 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第三十七条　施工机械有下列情形之一的，建设行政主管部门不予备案：
（一）国家和本市明令淘汰或者禁止使用的；
（二）超过规定的安全使用年限的；
（三）法律、法规、规章规定的其他不得使用的情形。
任一情形 · 「施工机械有下列情形之一的，建设行政主管部门不予备案：」
-/
def check_a0e88c5e36be_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0e88c5e36be_37 (x1 x2 x3 : Bool) :
    check_a0e88c5e36be_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0e88c5e36be_37, and_assoc]
example : (check_a0e88c5e36be_37 false false false, check_a0e88c5e36be_37 false false true, check_a0e88c5e36be_37 true false false) =
    (false, true, true) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第四十五条　任何单位或者个人对施工安全事故隐患或者建设工程施工安全违法行为，均有权向建设行政主管部门、建设工程安全监督管理机构或者其他有关部门举报、投诉。接受举报、投诉的部门应当及时查处，其中应当由其他有关部门予以处理的违法行为，应当在三个工作日内移送。
工作日数余量 · 「三个工作日内」
-/
def check_a0e88c5e36be_45 := remaining .workday 3
theorem rule_a0e88c5e36be_45 (used : Nat) :
    (∃ r : Int, check_a0e88c5e36be_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a0e88c5e36be_45 .workday 2, check_a0e88c5e36be_45 .workday 3, check_a0e88c5e36be_45 .workday 4, check_a0e88c5e36be_45 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第四十七条　建设单位违反本条例有下列行为之一的，由建设行政主管部门予以处罚：
（一）未对施工影响范围内建筑物、构筑物、管线、设施的倾斜、沉降、开裂及损坏情况进行现状调查而施工的，责令停工补充调查，并处十万元以上二十万元以下罚款；造成他人人身财产损失的，依法承担赔偿责任。
（二）国家规定超过一定规模的危险性较大的分部分项工程，对风险点位未组织施工条件审验而施工的，责令停工组织审验，并处十万元以上二十万元以下罚款。
（三）国家规定超过一定规模的危险性较大的分部分项工程的风险点位施工过程中，项目负责人不在现场带班的，责令限期改正；逾期不改正的，责令停工，并处一万元以上五万元以下罚款。
（四）危险性较大的分部分项工程施工结束后，未按规定组织施工安全验收的，责令限期验收；逾期仍不验收的，处以一万元以上五万元以下罚款。
（五）要求施工单位压缩合理工期或者明示、暗示施工单位使用不符合安全施工要求机械设备和材料、器材的，责令限期改正，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_a0e88c5e36be_47 := inBand 20000000 50000000
theorem rule_a0e88c5e36be_47 (fen : Nat) :
    check_a0e88c5e36be_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a0e88c5e36be_47 19999999, check_a0e88c5e36be_47 20000000, check_a0e88c5e36be_47 50000000, check_a0e88c5e36be_47 50000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第四十八条　施工单位违反本条例有下列行为之一的，由建设行政主管部门予以处罚：
（一）不执行施工安全强制性标准进行施工的，责令限期改正；逾期不改正的，处以五万元以上十万元以下罚款；情节严重的，吊销建筑施工企业安全生产许可证。
（二）项目负责人不在现场带班的，责令改正，并处一万元以上三万元以下罚款。
（三）安全隐患未消除而施工作业或者使用有安全隐患设备、设施的，责令停工消除隐患，并处二万元以上十万元以下罚款；情节严重的，吊销建筑施工企业安全生产许可证。
（四）使用未经验收或者验收不合格的施工起重机械、盾构机械和整体提升脚手架、模板等自升式架设设施的，责令停止使用进行整改；逾期不改正的，处以十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a0e88c5e36be_48 := inBand 5000000 10000000
theorem rule_a0e88c5e36be_48 (fen : Nat) :
    check_a0e88c5e36be_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a0e88c5e36be_48 4999999, check_a0e88c5e36be_48 5000000, check_a0e88c5e36be_48 10000000, check_a0e88c5e36be_48 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第四十九条　施工单位在危险性较大的分部分项工程施工中，违反本条例有下列行为之一的，由建设行政主管部门予以处罚；情节严重的，吊销建筑施工企业安全生产许可证：
（一）施工前对建设项目不进行危险性较大的分部分项工程辨识的，责令限期改正；逾期不改正的，处以二万元以上十万元以下罚款。
（二）不编制危险性较大的分部分项工程专项施工方案或者国家规定超过一定规模的危险性较大的分部分项工程专项施工方案不经专家论证，进行施工的，责令停工整改，并处二十万元以上三十万元以下罚款。
（三）国家规定超过一定规模的危险性较大的分部分项工程的风险点位施工过程中，施工单位负责人不在现场带班的，处以一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a0e88c5e36be_49 := inBand 2000000 10000000
theorem rule_a0e88c5e36be_49 (fen : Nat) :
    check_a0e88c5e36be_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a0e88c5e36be_49 1999999, check_a0e88c5e36be_49 2000000, check_a0e88c5e36be_49 10000000, check_a0e88c5e36be_49 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第五十条　施工机械安装单位违反本条例规定，不编制安装、拆卸方案、不制定施工安全措施而安装、拆卸的，由建设行政主管部门责令改正，并处五万元以上十万元以下罚款；情节严重的，吊销建筑施工企业安全生产许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a0e88c5e36be_50 := inBand 5000000 10000000
theorem rule_a0e88c5e36be_50 (fen : Nat) :
    check_a0e88c5e36be_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a0e88c5e36be_50 4999999, check_a0e88c5e36be_50 5000000, check_a0e88c5e36be_50 10000000, check_a0e88c5e36be_50 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第五十一条　工程监理单位违反本条例有下列行为之一的，由建设行政主管部门责令改正，并处二万元以上五万元以下罚款：
（一）不配备与工程规模和技术要求相适应的安全监理人员；
（二）发现施工现场不具备施工安全条件或者安全隐患未消除进行施工，施工单位拒不整改而不及时报告的；
（三）国家规定超过一定规模的危险性较大的分部分项工程的风险点位施工过程中，不在现场带班或者不进行旁站监理的。
任一情形 · 「工程监理单位违反本条例有下列行为之一的，由建设行政主管部门责令改正，并处二万元以上五万元以下罚款：」
-/
def check_a0e88c5e36be_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0e88c5e36be_51 (x1 x2 x3 : Bool) :
    check_a0e88c5e36be_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0e88c5e36be_51, and_assoc]
example : (check_a0e88c5e36be_51 false false false, check_a0e88c5e36be_51 false false true, check_a0e88c5e36be_51 true false false) =
    (false, true, true) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第五十二条　工程监测单位违反本条例规定，出具虚假监测数据和监测报告造成安全事故的，由建设行政主管部门责令改正，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_a0e88c5e36be_52 := inBand 20000000 50000000
theorem rule_a0e88c5e36be_52 (fen : Nat) :
    check_a0e88c5e36be_52 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a0e88c5e36be_52 19999999, check_a0e88c5e36be_52 20000000, check_a0e88c5e36be_52 50000000, check_a0e88c5e36be_52 50000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第五十三条　施工起重机械、盾构机械和桩工成孔机械在本市初次使用前，未办理备案的，由建设行政主管部门责令限期改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a0e88c5e36be_53 := inBand 500000 1000000
theorem rule_a0e88c5e36be_53 (fen : Nat) :
    check_a0e88c5e36be_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a0e88c5e36be_53 499999, check_a0e88c5e36be_53 500000, check_a0e88c5e36be_53 1000000, check_a0e88c5e36be_53 1000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第二十二条　建设行政主管部门在收到竣工验收备案文件、验证文件齐全后，应当在工程竣工验收备案表上签收。建设行政主管部门发现建设单位在竣工验收过程中有违反国家有关建设工程质量管理规定行为的，应当在收讫竣工验收备案文件之日起十五日内责令建设单位停止使用、重新组织竣工验收。
日数余量 · 「十五日内」
-/
def check_300eb0c46c61_22 := remaining .day 15
theorem rule_300eb0c46c61_22 (used : Nat) :
    (∃ r : Int, check_300eb0c46c61_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_300eb0c46c61_22 .day 14, check_300eb0c46c61_22 .day 15, check_300eb0c46c61_22 .day 16, check_300eb0c46c61_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十四条　建设行政主管部门查处建设工程质量违法行为时，发现应当由其他管理部门予以处理的违法行为，应当在三个工作日内移送有关管理部门处理。有关管理部门应当将处理情况及时予以反馈。
工作日数余量 · 「三个工作日内」
-/
def check_300eb0c46c61_34 := remaining .workday 3
theorem rule_300eb0c46c61_34 (used : Nat) :
    (∃ r : Int, check_300eb0c46c61_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_300eb0c46c61_34 .workday 2, check_300eb0c46c61_34 .workday 3, check_300eb0c46c61_34 .workday 4, check_300eb0c46c61_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十五条　违反本条例第八条、第九条、第十五条、第十六条规定，有下列行为之一的，由建设行政主管部门责令限期改正，并处以十万元以上三十万元以下的罚款；造成工程质量事故的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书；造成损失的，依法承担赔偿责任：
（一）勘察单位未按照工程建设强制性标准进行勘察的，不按照规定参与验收或者出具的验收文件不真实的；
（二）设计单位未根据勘察文件进行工程设计的；
（三）设计单位指定建筑材料、建筑构配件的生产厂、供应商的；
（四）设计单位未按照工程建设强制性标准进行设计的；
（五）设计单位不按照规定派驻设计代表，设计文件未注明建设工程合理使用年限、允许最大沉降量、抗震设防裂度和防火要求，不按照规定参与验收或者出具的验收文件不真实的。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_300eb0c46c61_35 := inBand 10000000 30000000
theorem rule_300eb0c46c61_35 (fen : Nat) :
    check_300eb0c46c61_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_300eb0c46c61_35 9999999, check_300eb0c46c61_35 10000000, check_300eb0c46c61_35 30000000, check_300eb0c46c61_35 30000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十六条　违反本条例第十条第二款、第十一条第二款、第十八条第二款规定有下列行为之一的，由建设行政主管部门责令改正，可处以一万元以上五万元以下的罚款：
（一）施工单位未配备相应项目负责人和专业技术人员、管理人员，或者擅自更换项目负责人的；
（二）工程监理单位未配备相应监理项目负责人和其他监理人员，或者擅自更换监理项目负责人的；
（三）工程监理单位对施工单位违反工程质量技术要求的相关行为未予以制止和报告的。
任一情形 · 「违反本条例第十条第二款、第十一条第二款、第十八条第二款规定有下列行为之一的，由建设行政主管部门责令改正，可处以一万元以上五万元以下的罚款：」
-/
def check_300eb0c46c61_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_300eb0c46c61_36 (x1 x2 x3 : Bool) :
    check_300eb0c46c61_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_300eb0c46c61_36, and_assoc]
example : (check_300eb0c46c61_36 false false false, check_300eb0c46c61_36 false false true, check_300eb0c46c61_36 true false false) =
    (false, true, true) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十八条　违反本条例第十一条规定，工程监理单位与建设单位或者施工单位串通、弄虚作假降低工程质量，或者将不合格的建设工程、建筑材料、建筑构配件和设备按照合格签字的，由建设行政主管部门责令限期改正，并处以五十万元以上一百万元以下的罚款，降低资质等级或者吊销资质证书；有违法所得的，予以没收；造成损失的，承担连带赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_300eb0c46c61_38 := inBand 50000000 100000000
theorem rule_300eb0c46c61_38 (fen : Nat) :
    check_300eb0c46c61_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_300eb0c46c61_38 49999999, check_300eb0c46c61_38 50000000, check_300eb0c46c61_38 100000000, check_300eb0c46c61_38 100000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十九条　违反本条例第十二条、第十九条规定，建设工程质量检测单位有下列行为之一的，由建设行政主管部门责令改正，并处以一万元以上三万元以下的罚款：
（一）超越资质范围从事检测业务的；
（二）出现检测结果不合格项目未及时通知委托单位和建设工程质量监督机构的；
（三）对未见证取样的试块、试件以及有关材料，出具见证取样检测报告的。
建设工程质量检测单位伪造检测数据、出具虚假检测报告或者鉴定结论，情节严重的，吊销资质证书。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_300eb0c46c61_39 := inBand 1000000 3000000
theorem rule_300eb0c46c61_39 (fen : Nat) :
    check_300eb0c46c61_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_300eb0c46c61_39 999999, check_300eb0c46c61_39 1000000, check_300eb0c46c61_39 3000000, check_300eb0c46c61_39 3000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第四十条　违反本条例第十三条规定，施工图审查机构未按照规定的审查内容进行审查或者出具虚假审查合格书的，由建设行政主管部门责令改正，并处以五万元以上十万元以下的罚款；情节严重的，由市建设行政主管部门撤销其施工图审查机构认定。
对擅自修改经审查合格的施工图设计文件的单位和个人，由建设行政主管部门责令改正，并处以一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_300eb0c46c61_40 := inBand 5000000 10000000
theorem rule_300eb0c46c61_40 (fen : Nat) :
    check_300eb0c46c61_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_300eb0c46c61_40 4999999, check_300eb0c46c61_40 5000000, check_300eb0c46c61_40 10000000, check_300eb0c46c61_40 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第四十一条　违反本条例第十七条规定，施工单位对建设工程质量控制资料记录不真实、不准确、不完整或者与建设工程进度不同步的，由建设行政主管部门责令改正，可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_300eb0c46c61_41 := inBand 1000000 5000000
theorem rule_300eb0c46c61_41 (fen : Nat) :
    check_300eb0c46c61_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_300eb0c46c61_41 999999, check_300eb0c46c61_41 1000000, check_300eb0c46c61_41 5000000, check_300eb0c46c61_41 5000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第四十二条　违反本条例第十八条规定，建设单位未按照规定组织阶段验收要求施工单位进入下一工序施工的，施工单位未经阶段验收或者验收不合格擅自进入下一工序施工的，由建设行政主管部门责令限期改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_300eb0c46c61_42 := inBand 5000000 10000000
theorem rule_300eb0c46c61_42 (fen : Nat) :
    check_300eb0c46c61_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_300eb0c46c61_42 4999999, check_300eb0c46c61_42 5000000, check_300eb0c46c61_42 10000000, check_300eb0c46c61_42 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第四十三条　违反本条例第十九条规定，施工单位未对涉及结构安全的试块、试件以及有关材料取样检测或者对所送检的试块、试件以及有关材料弄虚作假的，由建设行政主管部门责令限期改正，并处以十万元以上二十万元以下的罚款，情节严重的，责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_300eb0c46c61_43 := inBand 10000000 20000000
theorem rule_300eb0c46c61_43 (fen : Nat) :
    check_300eb0c46c61_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_300eb0c46c61_43 9999999, check_300eb0c46c61_43 10000000, check_300eb0c46c61_43 20000000, check_300eb0c46c61_43 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
