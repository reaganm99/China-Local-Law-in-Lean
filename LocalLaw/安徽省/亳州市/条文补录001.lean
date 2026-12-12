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

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文
第三十六条　违反本条例规定，有下列行为之一的，由城市管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取补救措施的，城市管理部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）违反本条例第十八条第四项规定，未经批准，拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）违反本条例第十八条第五项、第六项规定，对传统格局、历史风貌或者历史建筑造成破坏性影响的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_58af7047817d_36 := inBand 5000000 10000000
theorem rule_58af7047817d_36 (fen : Nat) :
    check_58af7047817d_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_58af7047817d_36 4999999, check_58af7047817d_36 5000000, check_58af7047817d_36 10000000, check_58af7047817d_36 10000001) =
    (false, true, true, false) := by decide

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文
第三十九条　违反本条例规定，在历史文化名城保护范围内有下列行为之一的，由城市管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）采砂、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_58af7047817d_39 := inBand 50000000 100000000
theorem rule_58af7047817d_39 (fen : Nat) :
    check_58af7047817d_39 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_58af7047817d_39 49999999, check_58af7047817d_39 50000000, check_58af7047817d_39 100000000, check_58af7047817d_39 100000001) =
    (false, true, true, false) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文
第二十四条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《亳州晚报》、亳州市人民代表大会网站全文公布，并在《亳州市人民代表大会常务委员会公报》上全文刊登。
在《亳州市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_e7a6107746f6_24 := remaining .day 20
theorem rule_e7a6107746f6_24 (used : Nat) :
    (∃ r : Int, check_e7a6107746f6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7a6107746f6_24 .day 19, check_e7a6107746f6_24 .day 20, check_e7a6107746f6_24 .day 21, check_e7a6107746f6_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文
第三十一条　本规定自2016年10月1日起施行。
施行日 · 「本规定自2016年10月1日起施行。」
-/
def check_e7a6107746f6_31 := reached 20161001
theorem rule_e7a6107746f6_31 (d : Nat) (h : check_e7a6107746f6_31 d) (later : Nat) (le : d ≤ later) :
    check_e7a6107746f6_31 later := reached_later h le
example : ¬ check_e7a6107746f6_31 20160930 ∧ check_e7a6107746f6_31 20161001 := by
  unfold check_e7a6107746f6_31 reached
  decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第八条　物业管理区域内，已交付的专有部分面积超过建筑物总面积百分之五十或者首批物业交付满三年的，街道办事处（乡镇人民政府）应当在收到业主提出筹备业主大会书面申请后六十日内，负责组织、指导成立首次业主大会会议筹备组，召开业主大会，选举业主委员会。
符合成立业主大会条件，但六个月内未及时召开大会的，街道办事处（乡镇人民政府）应当在收到建设单位、前期物业服务企业或者业主提出筹备业主大会书面申请后四十五日内，负责组建首次业主大会会议筹备组。
筹备组应当自组成之日起六个月内组织召开首次业主大会会议。筹备组在业主委员会成立后自行解散。
县（区）物业管理主管部门可以制定并发布首次业主大会成立与业主委员会选举工作指引，指导街道办事处（乡镇人民政府）为业主大会提供流程指导、示范文本、合规提示等服务。
日数余量 · 「六十日内」
-/
def check_fc821af5943a_8 := remaining .day 60
theorem rule_fc821af5943a_8 (used : Nat) :
    (∃ r : Int, check_fc821af5943a_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_fc821af5943a_8 .day 59, check_fc821af5943a_8 .day 60, check_fc821af5943a_8 .day 61, check_fc821af5943a_8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第九条　首次业主大会会议的筹备经费由建设单位承担，具体标准由市物业管理主管部门会同发展改革部门制定。
筹备经费应当专款专用。首次业主大会会议召开后十日内，筹备组应当将筹备经费的支出明细公开，接受全体业主监督。
日数余量 · 「十日内」
-/
def check_fc821af5943a_9 := remaining .day 10
theorem rule_fc821af5943a_9 (used : Nat) :
    (∃ r : Int, check_fc821af5943a_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fc821af5943a_9 .day 9, check_fc821af5943a_9 .day 10, check_fc821af5943a_9 .day 11, check_fc821af5943a_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第十七条　业主委员会应当与业主大会选聘的物业服务企业依法订立书面物业服务合同。签订物业服务合同前，业主委员会应当将拟签订的物业服务合同文本等在物业管理区域内显著位置和智慧物业管理公共服务平台公示。
物业服务企业应当自订立或者变更物业服务合同之日起十五日内，向县（区）物业管理主管部门备案，业主有权查阅和复制。
日数余量 · 「自订立或者变更物业服务合同之日起十五日内」
-/
def check_fc821af5943a_17 := remaining .day 15
theorem rule_fc821af5943a_17 (used : Nat) :
    (∃ r : Int, check_fc821af5943a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fc821af5943a_17 .day 14, check_fc821af5943a_17 .day 15, check_fc821af5943a_17 .day 16, check_fc821af5943a_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第三十四条　违反本条例第十九条第二款规定，物业服务企业擅自撤离物业管理区域、停止物业服务的，由县（区）物业管理主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fc821af5943a_34 := inBand 5000000 10000000
theorem rule_fc821af5943a_34 (fen : Nat) :
    check_fc821af5943a_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fc821af5943a_34 4999999, check_fc821af5943a_34 5000000, check_fc821af5943a_34 10000000, check_fc821af5943a_34 10000001) =
    (false, true, true, false) := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第十条　住宅电梯有下列情形之一的，电梯使用单位应当按照安全技术规范的要求通过检验或者安全评估，并按照规定将检验结论或者评估结论在该电梯显著位置公示：
（一）因故障发生过安全事故；
（二）因故障频率高或者被多次投诉、影响正常使用；
（三）因受水浸、火灾、地震等灾害影响；
（四）整机投入使用年限超过十五年或者主要零部件达到设计使用年限；
（五）需要进行检验或者安全评估的其他情形。
任一情形 · 「住宅电梯有下列情形之一的，电梯使用单位应当按照安全技术规范的要求通过检验或者安全评估，并按照规定将检验结论或者评估结论在该电梯显著位置公示：」
-/
def check_d66c86b18850_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d66c86b18850_10 (x1 x2 x3 x4 x5 : Bool) :
    check_d66c86b18850_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d66c86b18850_10, and_assoc]
example : (check_d66c86b18850_10 false false false false false, check_d66c86b18850_10 false false false false true, check_d66c86b18850_10 true false false false false) =
    (false, true, true) := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第十四条　住宅电梯使用单位违反本条例第七条规定，有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款：
（一）未按要求设置安全管理机构或者配备安全管理人员的；
（二）未建立安全技术档案或者安全技术档案不符合规定要求的；
（三）未对住宅电梯进行经常性维护保养和定期自行检查的；
（四）未确保住宅电梯应急救援通道畅通，或者未确保紧急报警装置、通话装置正常使用的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d66c86b18850_14 := inBand 2000000 5000000
theorem rule_d66c86b18850_14 (fen : Nat) :
    check_d66c86b18850_14 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d66c86b18850_14 1999999, check_d66c86b18850_14 2000000, check_d66c86b18850_14 5000000, check_d66c86b18850_14 5000001) =
    (false, true, true, false) := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第十五条　维护保养单位违反本条例第九条、第十三条规定，有下列情形之一的，由市场监督管理部门责令改正，处二万元以上五万元以下罚款；有违法所得的，没收违法所得：
（一）未按要求进行电梯维护保养和真实记录维护保养情况的；
（二）维护保养现场持证作业人员少于一人的；
（三）未在规定时间内抵达现场实施救援的；
（四）通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d66c86b18850_15 := inBand 2000000 5000000
theorem rule_d66c86b18850_15 (fen : Nat) :
    check_d66c86b18850_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d66c86b18850_15 1999999, check_d66c86b18850_15 2000000, check_d66c86b18850_15 5000000, check_d66c86b18850_15 5000001) =
    (false, true, true, false) := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第十七条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_d66c86b18850_17 := reached 20251001
theorem rule_d66c86b18850_17 (d : Nat) (h : check_d66c86b18850_17 d) (later : Nat) (le : d ≤ later) :
    check_d66c86b18850_17 later := reached_later h le
example : ¬ check_d66c86b18850_17 20250930 ∧ check_d66c86b18850_17 20251001 := by
  unfold check_d66c86b18850_17 reached
  decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文
第二十八条　禁止下列损害公共环境卫生的行为：
（一）随地吐痰、便溺，乱扔瓜果皮（核）、纸屑、烟蒂、包装物、口香糖等废弃物，抛撒焚烧冥纸；
（二）违反规定倾倒废（污）水、垃圾、粪便；
（三）占用城市道路、街巷经营机动车辆修理、清洗业务；
（四）其他损害公共环境卫生的行为。
禁止行为 · 「禁止下列损害公共环境卫生的行为：」
-/
def check_ba2e2f132241_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba2e2f132241_28 (x1 x2 x3 x4 : Bool) :
    check_ba2e2f132241_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba2e2f132241_28, and_assoc]
example : (check_ba2e2f132241_28 false false false false, check_ba2e2f132241_28 false false false true, check_ba2e2f132241_28 true false false false) =
    (false, true, true) := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文
第三十五条　有下列行为之一的，城市管理行政主管部门除责令其纠正违法行为、采取补救措施外，可以给予警告，并可按照下列规定处以罚款：
（一）违反本条例第十一条规定，责任人不履行卫生责任区清扫保洁义务或者不按规定清运、处理垃圾和粪便的，处二百元以上一千元以下罚款；
（二）违反本条例第十四条第二款规定，在城市主要道路两侧和重点区域的建（构）筑物外立面、顶部、阳（平）台和窗外堆放、吊挂有碍市容的物品，拒不改正的，处五十元罚款；违反第三款规定，未按规定在建（构）筑物上安装空调室外机、排气扇（管）、防盗门窗（网）、遮阳篷、太阳能热水器，拒不改正的，处二百元罚款；
（三）违反本条例第二十八条规定，随地吐痰，乱扔瓜果皮（核）、纸屑、烟蒂、包装物、口香糖等废弃物的，处二十元罚款；随地便溺的，处二十元以上五十元以下罚款；违反规定倾倒垃圾、粪便的，按照有关法律、法规的规定予以处罚；占用城市道路、街巷经营机动车辆修理、清洗业务，影响环境卫生的，处二百元以上一千元以下罚款。
任一情形 · 「有下列行为之一的，城市管理行政主管部门除责令其纠正违法行为、采取补救措施外，可以给予警告，并可按照下列规定处以罚款：」
-/
def check_ba2e2f132241_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ba2e2f132241_35 (x1 x2 x3 : Bool) :
    check_ba2e2f132241_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ba2e2f132241_35, and_assoc]
example : (check_ba2e2f132241_35 false false false, check_ba2e2f132241_35 false false true, check_ba2e2f132241_35 true false false) =
    (false, true, true) := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文
第三十六条　有下列行为之一的，由城市管理行政主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可按照下列规定处以罚款：
（一）违反本条例第十八条第一款规定，未经批准在街道两侧和公共场地堆放物料，影响市容的，处一百元以上五百元以下罚款；未经批准搭建建（构）筑物或者其他设施，影响市容的，处五百元以上二千五百元以下罚款；违反第三款规定，占用城市道路、公共场地支灶设宴的，处二万元以下罚款；
（二）违反本条例第十九条第一款规定，未经批准在城市道路路沿、道路隔离带、人行道上设置斜坡、台阶的，处五百元以上二千五百元以下罚款；
（三）违反本条例第二十条第二款规定，擅自在城市道路和公共场地划定停车位、停车点，或者设置地桩、地锁等设施的，处一百元以上五百元以下罚款；
（四）违反第二十六条第二款规定，在公共场地举办大型文体娱乐等活动未及时恢复原状，保持场地整洁的，对举办者处二百元以上一千元以下罚款。
任一情形 · 「有下列行为之一的，由城市管理行政主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可按照下列规定处以罚款：」
-/
def check_ba2e2f132241_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba2e2f132241_36 (x1 x2 x3 x4 : Bool) :
    check_ba2e2f132241_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba2e2f132241_36, and_assoc]
example : (check_ba2e2f132241_36 false false false false, check_ba2e2f132241_36 false false false true, check_ba2e2f132241_36 true false false false) =
    (false, true, true) := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文
第三十八条　违反本条例第三十四条规定，未采取密闭、覆盖等有效措施防止遗撒、泄漏的，或者未按照规定路线行驶的，由城市管理行政主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；造成遗撒、泄漏的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ba2e2f132241_38 := inBand 200000 2000000
theorem rule_ba2e2f132241_38 (fen : Nat) :
    check_ba2e2f132241_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ba2e2f132241_38 199999, check_ba2e2f132241_38 200000, check_ba2e2f132241_38 2000000, check_ba2e2f132241_38 2000001) =
    (false, true, true, false) := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文
第十八条　城市绿化工程竣工后，建设单位应当依法组织竣工验收，并在竣工验收合格后十五个工作日内，将绿化工程的竣工验收相关资料报送所在地城市绿化行政主管部门。
工作日数余量 · 「十五个工作日内」
-/
def check_cf94f0279985_18 := remaining .workday 15
theorem rule_cf94f0279985_18 (used : Nat) :
    (∃ r : Int, check_cf94f0279985_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_cf94f0279985_18 .workday 14, check_cf94f0279985_18 .workday 15, check_cf94f0279985_18 .workday 16, check_cf94f0279985_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文
第二十七条　禁止下列损害城市绿化及其设施的行为：
（一）倚树搭建，钉栓刻划树木，围圈树木以及利用树木、护栏搭晒衣物和其他物品；
（二）在公共绿地和道路两侧绿篱内饲养家禽家畜或者种植蔬菜等农作物；
（三）在绿地内挖土、焚烧、非法摆摊设点、私搭乱建，堆放物品、停放车辆、倾倒生活垃圾、污水等废弃物，向树穴、树池内倾倒妨害树木正常生长的物质或者硬化树穴、树池；
（四）进入设有明示禁入标志的绿地或者在绿地内露宿；
（五）随意攀折树枝、采摘花果、破坏草坪、绿篱等，造成花草树木损害；
（六）其他损害城市绿化及其绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_cf94f0279985_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf94f0279985_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf94f0279985_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf94f0279985_27, and_assoc]
example : (check_cf94f0279985_27 false false false false false false, check_cf94f0279985_27 false false false false false true, check_cf94f0279985_27 true false false false false false) =
    (false, true, true) := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文
第二十条　行人应当自觉遵守交通规则，按照交通信号的指示通行。不得有下列行为：
（一）在车行道内兜售物品、散发广告宣传品、索要财物，或者放任携带的宠物以及其他动物占用车行道；
（二）在城市道路上使用电动独轮车、电动平衡车、滑板（车）、轮滑、旱冰鞋等滑行工具；
（三）在车行道上等候、拦乘车辆或者随意穿插；
（四）跨越、倚坐道路隔离设施，故意损毁、移动、涂改道路交通设施；
（五）法律、法规规定的其他影响交通秩序的行为。
禁止行为 · 「不得有下列行为：」
-/
def check_cec91aac5cfd_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cec91aac5cfd_20 (x1 x2 x3 x4 x5 : Bool) :
    check_cec91aac5cfd_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cec91aac5cfd_20, and_assoc]
example : (check_cec91aac5cfd_20 false false false false false, check_cec91aac5cfd_20 false false false false true, check_cec91aac5cfd_20 true false false false false) =
    (false, true, true) := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文
第三十二条　违反本条例第二十条规定，有下列情形之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款：
（一）违反交通信号指示通行，或者跨越、倚坐道路隔离设施的；
（二）在城市道路上使用电动独轮车、电动平衡车、滑板（车）、轮滑、旱冰鞋等滑行工具的；
（三）在车行道上拦乘车辆的。
任一情形 · 「违反本条例第二十条规定，有下列情形之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款：」
-/
def check_cec91aac5cfd_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cec91aac5cfd_32 (x1 x2 x3 : Bool) :
    check_cec91aac5cfd_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cec91aac5cfd_32, and_assoc]
example : (check_cec91aac5cfd_32 false false false, check_cec91aac5cfd_32 false false true, check_cec91aac5cfd_32 true false false) =
    (false, true, true) := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文
第三十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_cec91aac5cfd_33 := reached 20230101
theorem rule_cec91aac5cfd_33 (d : Nat) (h : check_cec91aac5cfd_33 d) (later : Nat) (le : d ≤ later) :
    check_cec91aac5cfd_33 later := reached_later h le
example : ¬ check_cec91aac5cfd_33 20221231 ∧ check_cec91aac5cfd_33 20230101 := by
  unfold check_cec91aac5cfd_33 reached
  decide

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文
第二十六条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_6008dd937911_26 := reached 20241201
theorem rule_6008dd937911_26 (d : Nat) (h : check_6008dd937911_26 d) (later : Nat) (le : d ≤ later) :
    check_6008dd937911_26 later := reached_later h le
example : ¬ check_6008dd937911_26 20241130 ∧ check_6008dd937911_26 20241201 := by
  unfold check_6008dd937911_26 reached
  decide

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文
第十一条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）擅自引进和放生外来物种；
（六）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_3268dfc660fc_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3268dfc660fc_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3268dfc660fc_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3268dfc660fc_11, and_assoc]
example : (check_3268dfc660fc_11 false false false false false false, check_3268dfc660fc_11 false false false false false true, check_3268dfc660fc_11 true false false false false false) =
    (false, true, true) := by decide

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文
第十六条　违反本条例第八条第二款规定，餐饮服务提供者未按照规定定期对餐具、饮具和盛放直接入口食品的容器进行清洗、消毒或者清洗、消毒不合格，或者餐饮服务设施、设备未按规定定期维护、清洗、校验的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处以五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_10f7a59474f3_16 := inBand 500000 5000000
theorem rule_10f7a59474f3_16 (fen : Nat) :
    check_10f7a59474f3_16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_10f7a59474f3_16 499999, check_10f7a59474f3_16 500000, check_10f7a59474f3_16 5000000, check_10f7a59474f3_16 5000001) =
    (false, true, true, false) := by decide

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文
第十四条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_4f72969ad21d_14 := reached 20260501
theorem rule_4f72969ad21d_14 (d : Nat) (h : check_4f72969ad21d_14 d) (later : Nat) (le : d ≤ later) :
    check_4f72969ad21d_14 later := reached_later h le
example : ¬ check_4f72969ad21d_14 20260430 ∧ check_4f72969ad21d_14 20260501 := by
  unfold check_4f72969ad21d_14 reached
  decide

end LocalLaw.Supplement
