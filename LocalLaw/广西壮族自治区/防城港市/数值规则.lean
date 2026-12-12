import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文
第二十四条　违反本条例规定，侵占、破坏列入非物质文化遗产代表性项目名录的京族文化遗产相关资料、实物、建（构）筑物、场所的，依法承担民事责任，并由县级以上人民政府文化主管部门处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819e48b3aa019efe2dc86d5d8f := inBand 2000000 10000000
theorem rule_ff8081819e48b3aa019efe2dc86d5d8f (fen : Nat) :
    fine_ff8081819e48b3aa019efe2dc86d5d8f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819e48b3aa019efe2dc86d5d8f 1999999, fine_ff8081819e48b3aa019efe2dc86d5d8f 2000000, fine_ff8081819e48b3aa019efe2dc86d5d8f 10000000, fine_ff8081819e48b3aa019efe2dc86d5d8f 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文
第十二条　违反本规定第八条，擅自处置自用仍有剩余的海砂的，由自然资源、市场监督管理等主管部门按照各自职责责令停止违法行为，没收违法所得，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818ada9fbf018b080bdbb82967 := inBand 1000000 10000000
theorem rule_ff8081818ada9fbf018b080bdbb82967 (fen : Nat) :
    fine_ff8081818ada9fbf018b080bdbb82967 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818ada9fbf018b080bdbb82967 999999, fine_ff8081818ada9fbf018b080bdbb82967 1000000, fine_ff8081818ada9fbf018b080bdbb82967 10000000, fine_ff8081818ada9fbf018b080bdbb82967 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十一条　运营企业根据本条例第十九条第二款取得线路运营资格的，应当自收到线路运营授予通知书之日起三十日内与交通运输主管部门签订线路特许经营协议。
线路特许经营协议的内容，应当包括运营线路、站点、班次及其间隔时间、车辆数、车型、车辆载客限额、票价、安全生产、运营服务质量标准、运营评估和考核、运营期限、违约责任以及应当由运营企业履行的义务和主管部门履行的职责。
在线路特许经营协议有效期限内确需变更协议内容的，由运营企业与交通运输主管部门协商签订补充协议，补充协议不得降低运营服务标准。
期限余量 · 「自收到线路运营授予通知书之日起三十日内」
-/
def left_2c90e5ba67fb093a01680c4803790064 := remaining .day 30
theorem rule_2c90e5ba67fb093a01680c4803790064 (used : Nat) :
    (∃ r : Int, left_2c90e5ba67fb093a01680c4803790064 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba67fb093a01680c4803790064 .day 29, left_2c90e5ba67fb093a01680c4803790064 .day 30, left_2c90e5ba67fb093a01680c4803790064 .day 31, left_2c90e5ba67fb093a01680c4803790064 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十一条　公安、农业农村、城市管理综合执法等部门应当利用养犬管理信息系统实现犬只免疫、登记和监督管理信息共享，推行犬只登记和信息采集网上办理。
犬只准养证、犬只标识牌由公安机关统一制作，由养犬人承担制证成本；禁止伪造、变造、涂改、冒用、转让或者买卖；损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请补发。
期限余量 · 「自损毁或者遗失之日起十五日内」
-/
def left_ff808181927f12760195b7ccd0e76286 := remaining .day 15
theorem rule_ff808181927f12760195b7ccd0e76286 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760195b7ccd0e76286 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760195b7ccd0e76286 .day 14, left_ff808181927f12760195b7ccd0e76286 .day 15, left_ff808181927f12760195b7ccd0e76286 .day 16, left_ff808181927f12760195b7ccd0e76286 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第二十九条　农贸市场经营者违反本条例第二十一条规定，未在指定的地点或者区域从事经营活动，或者乱摆、乱搭、乱盖，超出摊（店）界线经营的，由市场监督管理部门责令限期改正；逾期不改正的，处五十元以上二百元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181842c283a01842c645aeb0086 := inBand 5000 20000
theorem rule_ff808181842c283a01842c645aeb0086 (fen : Nat) :
    fine_ff808181842c283a01842c645aeb0086 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181842c283a01842c645aeb0086 4999, fine_ff808181842c283a01842c645aeb0086 5000, fine_ff808181842c283a01842c645aeb0086 20000, fine_ff808181842c283a01842c645aeb0086 20001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十九条　违反本条例第二十一条规定，擅自挖掘城市道路的，责令限期恢复原状，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_2c90e5bb6200722a01638a9b0e414b76 := inBand 200000 2000000
theorem rule_2c90e5bb6200722a01638a9b0e414b76 (fen : Nat) :
    fine_2c90e5bb6200722a01638a9b0e414b76 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_2c90e5bb6200722a01638a9b0e414b76 199999, fine_2c90e5bb6200722a01638a9b0e414b76 200000, fine_2c90e5bb6200722a01638a9b0e414b76 2000000, fine_2c90e5bb6200722a01638a9b0e414b76 2000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十三条　违反本条例第十一条规定，未备案建筑垃圾处理方案的，由城市管理主管部门责令改正，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff80818179b2b3250179d0f8d94e1e72 := inBand 10000000 100000000
theorem rule_ff80818179b2b3250179d0f8d94e1e72 (fen : Nat) :
    fine_ff80818179b2b3250179d0f8d94e1e72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80818179b2b3250179d0f8d94e1e72 9999999, fine_ff80818179b2b3250179d0f8d94e1e72 10000000, fine_ff80818179b2b3250179d0f8d94e1e72 100000000, fine_ff80818179b2b3250179d0f8d94e1e72 100000001) =
    (false, true, true, false) := by decide

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文
第十四条　任何单位和个人不得在公众信息栏等指定范围以外的区域张贴小广告；不得在建（构）筑物、杆线、灯箱、路牌等设施以及树木上喷涂、刻画、悬挂小广告或者在户外公共场所摆放、散发小广告。
违反前款规定的，由城市管理主管部门责令清除，没收小广告，并处五十元以上五百元以下罚款；组织他人从事前款禁止行为的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817a8ab219017a8e5605d80399 := inBand 100000 1000000
theorem rule_ff8081817a8ab219017a8e5605d80399 (fen : Nat) :
    fine_ff8081817a8ab219017a8e5605d80399 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817a8ab219017a8e5605d80399 99999, fine_ff8081817a8ab219017a8e5605d80399 100000, fine_ff8081817a8ab219017a8e5605d80399 1000000, fine_ff8081817a8ab219017a8e5605d80399 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第三十四条　违反本条例第二十七条第二项规定，机动车停车设施经营者未在停车设施出入口的显著位置设置停车设施标志和公示牌，注明相关信息的，由城市管理主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818c24da9e018c32c241c51803 := inBand 100000 1000000
theorem rule_ff8081818c24da9e018c32c241c51803 (fen : Nat) :
    fine_ff8081818c24da9e018c32c241c51803 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818c24da9e018c32c241c51803 99999, fine_ff8081818c24da9e018c32c241c51803 100000, fine_ff8081818c24da9e018c32c241c51803 1000000, fine_ff8081818c24da9e018c32c241c51803 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第三十六条　违反本条例第二十二条规定弃置船舶的，由自然资源、海洋主管部门责令改正，船舶所有权人应当自限期迁移通知送达之日起三十日内将船舶迁移；船舶所有权人拒不迁移或者无法确定所有权人的，自然资源、海洋主管部门有权依法进行处置。
期限余量 · 「自限期迁移通知送达之日起三十日内」
-/
def left_ff8080816f8ed853016f8f3d03e40107 := remaining .day 30
theorem rule_ff8080816f8ed853016f8f3d03e40107 (used : Nat) :
    (∃ r : Int, left_ff8080816f8ed853016f8f3d03e40107 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f8ed853016f8f3d03e40107 .day 29, left_ff8080816f8ed853016f8f3d03e40107 .day 30, left_ff8080816f8ed853016f8f3d03e40107 .day 31, left_ff8080816f8ed853016f8f3d03e40107 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第四十二条　违反本条例第二十四条第一款规定，新建、扩建餐饮经营项目的，由市场监督管理部门责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817cdb024e017cde363bb00ee4 := inBand 1000000 10000000
theorem rule_ff8081817cdb024e017cde363bb00ee4 (fen : Nat) :
    fine_ff8081817cdb024e017cde363bb00ee4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817cdb024e017cde363bb00ee4 999999, fine_ff8081817cdb024e017cde363bb00ee4 1000000, fine_ff8081817cdb024e017cde363bb00ee4 10000000, fine_ff8081817cdb024e017cde363bb00ee4 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
