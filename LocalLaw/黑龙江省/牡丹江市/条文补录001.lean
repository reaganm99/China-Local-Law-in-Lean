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

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第八条　首次业主大会会议筹备经费由建设单位承担。建设单位应当在提出召开首次业主大会会议申请之前，或者街道办事处、乡镇人民政府启动业主大会筹备工作之日起七日内，将筹备经费交至物业所在地街道办事处、乡镇人民政府。
首次业主大会会议筹备经费的管理办法，由市人民政府住房和城乡建设主管部门制定。
日数余量 · 「七日内」
-/
def check_e0f78c6b535f_8 := remaining .day 7
theorem rule_e0f78c6b535f_8 (used : Nat) :
    (∃ r : Int, check_e0f78c6b535f_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e0f78c6b535f_8 .day 6, check_e0f78c6b535f_8 .day 7, check_e0f78c6b535f_8 .day 8, check_e0f78c6b535f_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第九条　街道办事处、乡镇人民政府应当依法指导成立首次业主大会会议筹备组（以下简称筹备组）。
筹备组应当依法完成召开首次业主大会会议的准备工作，自组建之日起九十日内组织召开首次业主大会会议。首次业主大会会议结束时，筹备组自动解散。
筹备组未在九十日内组织召开首次业主大会会议的，由物业所在地街道办事处、乡镇人民政府解散并公告。
日数余量 · 「自组建之日起九十日内」
-/
def check_e0f78c6b535f_9 := remaining .day 90
theorem rule_e0f78c6b535f_9 (used : Nat) :
    (∃ r : Int, check_e0f78c6b535f_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e0f78c6b535f_9 .day 89, check_e0f78c6b535f_9 .day 90, check_e0f78c6b535f_9 .day 91, check_e0f78c6b535f_9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第十五条　新一届业主委员会依法选举产生后五日内，上一届业主委员会应当在物业所在地街道办事处、乡镇人民政府的指导、监督下，将其保管的有关凭证、档案等资料和印章，以及其他属于全体业主共有的财物，移交给新一届业主委员会，并办理交接手续。
未选举产生新一届业主委员会的，上述资料和印章交物业所在地街道办事处、乡镇人民政府保管。
日数余量 · 「五日内」
-/
def check_e0f78c6b535f_15 := remaining .day 5
theorem rule_e0f78c6b535f_15 (used : Nat) :
    (∃ r : Int, check_e0f78c6b535f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e0f78c6b535f_15 .day 4, check_e0f78c6b535f_15 .day 5, check_e0f78c6b535f_15 .day 6, check_e0f78c6b535f_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第三十二条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_e0f78c6b535f_32 := reached 20220601
theorem rule_e0f78c6b535f_32 (d : Nat) (h : check_e0f78c6b535f_32 d) (later : Nat) (le : d ≤ later) :
    check_e0f78c6b535f_32 later := reached_later h le
example : ¬ check_e0f78c6b535f_32 20220531 ∧ check_e0f78c6b535f_32 20220601 := by
  unfold check_e0f78c6b535f_32 reached
  decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文
第三十条　禁止下列损坏城市树木花草和绿化设施的行为：
（一）在绿地内停放车辆、倾倒垃圾、挖沙掘土、践踏草坪、挖掘植物、营火烧烤、放养牲畜、驯遛宠物、堆放物品、种植农作物等；
（二）在树木上拴钉刻挂、承重搭线、攀爬折枝、采花摘果，对树木剥皮挖根等；
（三）硬化树穴、树池或者向树穴、树池内倾倒妨害树木正常生长的物质；
（四）损坏树木防护支架、树池、花池、绿地隔离护栏和景观小品等绿化设施；
（五）其他损坏城市树木花草和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市树木花草和绿化设施的行为：」
-/
def check_cbc12a4c2d66_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cbc12a4c2d66_30 (x1 x2 x3 x4 x5 : Bool) :
    check_cbc12a4c2d66_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cbc12a4c2d66_30, and_assoc]
example : (check_cbc12a4c2d66_30 false false false false false, check_cbc12a4c2d66_30 false false false false true, check_cbc12a4c2d66_30 true false false false false) =
    (false, true, true) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文
第三十八条　违反本条例规定，损坏城市树木花草和绿化设施的，由城市绿化行政主管部门责令停止侵害，情节轻微、未造成危害后果的，给予警告；造成树木花草或者绿化设施轻微损坏的，并处五十元以上二百元以下的罚款；造成树木花草或者绿化设施严重损坏的，并处二百元以上一千元以下的罚款；造成树木死亡、绿地或者绿化设施损毁的，并处一千元以上五千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_cbc12a4c2d66_38 := inBand 5000 20000
theorem rule_cbc12a4c2d66_38 (fen : Nat) :
    check_cbc12a4c2d66_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cbc12a4c2d66_38 4999, check_cbc12a4c2d66_38 5000, check_cbc12a4c2d66_38 20000, check_cbc12a4c2d66_38 20001) =
    (false, true, true, false) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文
第三十二条　违反本条例规定，有下列行为之一的，由市、县（市）人民政府文化行政主管部门按照下列规定给予处罚：
（一）擅自迁移、拆除不可移动红色文化遗存的，责令限期改正，并处二万元以上十万元以下罚款。
（二）污损、破坏不可移动红色文化遗存的，予以警告，责令限期改正；拒不改正或者造成严重后果的，处二千元以上二万元以下罚款。
（三）污损、破坏不可移动红色文化遗存附属设施、保护标志的，予以警告，责令限期改正；拒不改正或者造成严重后果的，处五百元以上五千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a2f0d393d55a_32 := inBand 2000000 10000000
theorem rule_a2f0d393d55a_32 (fen : Nat) :
    check_a2f0d393d55a_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a2f0d393d55a_32 1999999, check_a2f0d393d55a_32 2000000, check_a2f0d393d55a_32 10000000, check_a2f0d393d55a_32 10000001) =
    (false, true, true, false) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文
第三十三条　违反本条例规定，在不可移动红色文化遗存保护范围内开荒、取土、放牧等破坏红色文化遗存环境的，由市、县（市）人民政府文化行政主管部门予以警告，责令限期改正；拒不改正或者造成严重后果的，处二千元以上一万元以下罚款。
违反本条例规定，在不可移动红色文化遗存保护范围内存放易燃、易爆、易腐蚀等危及红色文化遗存安全物品的，由公安机关依照有关法律、法规予以处罚。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_a2f0d393d55a_33 := inBand 200000 1000000
theorem rule_a2f0d393d55a_33 (fen : Nat) :
    check_a2f0d393d55a_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a2f0d393d55a_33 199999, check_a2f0d393d55a_33 200000, check_a2f0d393d55a_33 1000000, check_a2f0d393d55a_33 1000001) =
    (false, true, true, false) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文
第三十四条　违反本条例规定，擅自在不可移动红色文化遗存保护范围内进行与红色文化遗存保护无关的建设工程或者爆破、钻探、挖掘等作业的，由相关主管部门依照有关法律、法规予以处罚；造成不可移动红色文化遗存毁坏的，由市、县（市）人民政府文化行政主管部门责令限期改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a2f0d393d55a_34 := inBand 2000000 5000000
theorem rule_a2f0d393d55a_34 (fen : Nat) :
    check_a2f0d393d55a_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a2f0d393d55a_34 1999999, check_a2f0d393d55a_34 2000000, check_a2f0d393d55a_34 5000000, check_a2f0d393d55a_34 5000001) =
    (false, true, true, false) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文
第三十六条　违反本条例规定，以歪曲、贬损、丑化等方式利用红色文化遗存的，由市、县（市）人民政府文化行政主管部门予以警告，责令停止违法行为，限期消除影响；拒不改正或者造成严重后果的，对单位处二万元以上五万元以下罚款，对个人处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a2f0d393d55a_36 := inBand 2000000 5000000
theorem rule_a2f0d393d55a_36 (fen : Nat) :
    check_a2f0d393d55a_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a2f0d393d55a_36 1999999, check_a2f0d393d55a_36 2000000, check_a2f0d393d55a_36 5000000, check_a2f0d393d55a_36 5000001) =
    (false, true, true, false) := by decide

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文
第十二条　餐厨废弃物收运企业应当遵守下列规定：
（一）对统一收运区域内的餐厨废弃物应收尽收；与产生餐厨废弃物的单位和其他生产经营者签订餐厨废弃物收运协议，约定收运时间等事项，并于协议签订后三十日内报市人民政府环境卫生主管部门备案。
（二）为签订餐厨废弃物收运协议的单位和其他生产经营者提供全密闭的专用收集容器；及时收运餐厨废弃物，收运间隔时限不得超过二十四小时。
（三）为专用运输车辆安装行驶及装卸记录装置，并确保准确运行；安装计量器具，对接收的餐厨废弃物准确称重计量。
（四）使用专用运输车辆密闭化运输餐厨废弃物，保持运输车辆的整洁和收运过程的卫生；将餐厨废弃物交给取得特许经营权的餐厨废弃物处置企业（以下简称餐厨废弃物处置企业）处置。
（五）法律、法规规定的其他要求。
日数余量 · 「三十日内」
-/
def check_124fd57301a6_12 := remaining .day 30
theorem rule_124fd57301a6_12 (used : Nat) :
    (∃ r : Int, check_124fd57301a6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_124fd57301a6_12 .day 29, check_124fd57301a6_12 .day 30, check_124fd57301a6_12 .day 31, check_124fd57301a6_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文
第二十三条　餐厨废弃物收运企业违反本条例规定，未向签订餐厨废弃物收运协议的单位和其他生产经营者提供专用收集容器，未在规定时限内收运餐厨废弃物，未保持专用运输车辆行驶及装卸记录装置准确运行，或者未对接收的餐厨废弃物准确称重计量的，由市人民政府环境卫生主管部门责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_124fd57301a6_23 := inBand 500000 1000000
theorem rule_124fd57301a6_23 (fen : Nat) :
    check_124fd57301a6_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_124fd57301a6_23 499999, check_124fd57301a6_23 500000, check_124fd57301a6_23 1000000, check_124fd57301a6_23 1000001) =
    (false, true, true, false) := by decide

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文
第二十一条　违反本条例第十条规定，船舶擅自进入镜泊湖水域的，由镜泊湖风景名胜区管理机构责令停止违法行为，对船舶所有人、经营人或者驾驶人予以警告，可以并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e1e2cd7aaa95_21 := inBand 50000 300000
theorem rule_e1e2cd7aaa95_21 (fen : Nat) :
    check_e1e2cd7aaa95_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e1e2cd7aaa95_21 49999, check_e1e2cd7aaa95_21 50000, check_e1e2cd7aaa95_21 300000, check_e1e2cd7aaa95_21 300001) =
    (false, true, true, false) := by decide

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文
第二十二条　违反本条例第十一条、第十二条规定，有下列情形之一的，由牡丹江海事管理机构、牡丹江市人民政府有关部门按照职责分工依法予以处罚或者处理：
（一）船舶未配备相应的防污设备和器材，或者未持有合法有效的防治水域环境污染的证书与文书；
（二）船舶向镜泊湖水体倾倒垃圾或者排放船舶的残油、废油、含油污水、生活污水；
（三）船舶未配置相应的救生、通讯、消防、定位、应急等设备和器材，并保持良好的技术状态。
任一情形 · 「违反本条例第十一条、第十二条规定，有下列情形之一的，由牡丹江海事管理机构、牡丹江市人民政府有关部门按照职责分工依法予以处罚或者处理：」
-/
def check_e1e2cd7aaa95_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e1e2cd7aaa95_22 (x1 x2 x3 : Bool) :
    check_e1e2cd7aaa95_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e1e2cd7aaa95_22, and_assoc]
example : (check_e1e2cd7aaa95_22 false false false, check_e1e2cd7aaa95_22 false false true, check_e1e2cd7aaa95_22 true false false) =
    (false, true, true) := by decide

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文
第二十三条　违反本条例第十五条规定，从事运动、娱乐活动的船舶超越划定水域活动的，由镜泊湖风景名胜区管理机构责令改正，可以对船舶所有人、经营人或者驾驶人处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e1e2cd7aaa95_23 := inBand 50000 300000
theorem rule_e1e2cd7aaa95_23 (fen : Nat) :
    check_e1e2cd7aaa95_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e1e2cd7aaa95_23 49999, check_e1e2cd7aaa95_23 50000, check_e1e2cd7aaa95_23 300000, check_e1e2cd7aaa95_23 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
