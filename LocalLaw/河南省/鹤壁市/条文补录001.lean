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

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第十二条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等；
（二）占用保护发展规划确定保留的园林绿地、河塘水系、道路等；
（三）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设；
（四）擅自拆除、迁建传统建筑或者拆卸传统建筑构件；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_dae0d98ef92d_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dae0d98ef92d_12 (x1 x2 x3 x4 x5 : Bool) :
    check_dae0d98ef92d_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dae0d98ef92d_12, and_assoc]
example : (check_dae0d98ef92d_12 false false false false false, check_dae0d98ef92d_12 false false false false true, check_dae0d98ef92d_12 true false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第二十一条　违反本条例第十二条第三项规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府、法律法规授权的部门责令停止建设、限期改正；逾期不改正的，可以拆除。
违反本条例第十二条第四项规定，擅自拆除传统建筑的，由建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_dae0d98ef92d_21 := inBand 5000000 10000000
theorem rule_dae0d98ef92d_21 (fen : Nat) :
    check_dae0d98ef92d_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dae0d98ef92d_21 4999999, check_dae0d98ef92d_21 5000000, check_dae0d98ef92d_21 10000000, check_dae0d98ef92d_21 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第二十四条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_dae0d98ef92d_24 := reached 20220301
theorem rule_dae0d98ef92d_24 (d : Nat) (h : check_dae0d98ef92d_24 d) (later : Nat) (le : d ≤ later) :
    check_dae0d98ef92d_24 later := reached_later h le
example : ¬ check_dae0d98ef92d_24 20220228 ∧ check_dae0d98ef92d_24 20220301 := by
  unfold check_dae0d98ef92d_24 reached
  decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第二十二条　游人应当文明游园、爱护公物、保护环境，不得影响和妨碍他人游览、休憩。
公园内禁止下列行为：
（一）翻越围墙、栏杆、绿篱，攀爬建筑、雕塑、假山等；
（二）非法捕捉、伤害动物，擅自放生动物等；
（三）携带未系犬绳的犬只入园；
（四）其他违反法律、法规和公序良俗的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_5c0c15245c16_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5c0c15245c16_22 (x1 x2 x3 x4 : Bool) :
    check_5c0c15245c16_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5c0c15245c16_22, and_assoc]
example : (check_5c0c15245c16_22 false false false false, check_5c0c15245c16_22 false false false true, check_5c0c15245c16_22 true false false false) =
    (false, true, true) := by decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第二十五条　违反本条例第二十三条规定，车辆擅自进入公园，或者允许进入的车辆未按照规定行驶、停放的，由城市管理主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_5c0c15245c16_25 := inBand 5000 20000
theorem rule_5c0c15245c16_25 (fen : Nat) :
    check_5c0c15245c16_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5c0c15245c16_25 4999, check_5c0c15245c16_25 5000, check_5c0c15245c16_25 20000, check_5c0c15245c16_25 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第二十八条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_5c0c15245c16_28 := reached 20231201
theorem rule_5c0c15245c16_28 (d : Nat) (h : check_5c0c15245c16_28 d) (later : Nat) (le : d ≤ later) :
    check_5c0c15245c16_28 later := reached_later h le
example : ¬ check_5c0c15245c16_28 20231130 ∧ check_5c0c15245c16_28 20231201 := by
  unfold check_5c0c15245c16_28 reached
  decide

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文
第十六条　在垃圾治理中，禁止实施下列行为：
（一）随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾；
（二）将城市医疗废物、工业废弃物、危险废弃物等向指定场所以外的农村倾倒、抛撒、堆放；
（三）侵占、损坏、擅自迁移生活垃圾收集、转运、处置设施、场所，或者擅自改变其用途；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「在垃圾治理中，禁止实施下列行为：」
-/
def check_7695cffe7983_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7695cffe7983_16 (x1 x2 x3 x4 : Bool) :
    check_7695cffe7983_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7695cffe7983_16, and_assoc]
example : (check_7695cffe7983_16 false false false false, check_7695cffe7983_16 false false false true, check_7695cffe7983_16 true false false false) =
    (false, true, true) := by decide

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文
第二十一条　在生活污水治理中，禁止实施下列行为：
（一）将国家明令禁止的严重污染水环境的生产工艺、设备和产品向农村转移；
（二）向河道、湖泊、湿地、水库、沟渠等排放生活污水；
（三）向公共场所、村庄道路倾倒生活污水；
（四）擅自损毁、堵塞、关闭、拆除排水与污水处理设施，以及从事其他危及排水与污水处理设施安全的活动；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在生活污水治理中，禁止实施下列行为：」
-/
def check_7695cffe7983_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7695cffe7983_21 (x1 x2 x3 x4 x5 : Bool) :
    check_7695cffe7983_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7695cffe7983_21, and_assoc]
example : (check_7695cffe7983_21 false false false false false, check_7695cffe7983_21 false false false false true, check_7695cffe7983_21 true false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文
第二十六条　违反本条例第十八条规定，未在规定期限内关闭城市供水管网覆盖范围内取水工程的，由所在地人民政府水行政主管部门责令关闭，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_dbaa281283b3_26 := inBand 500000 2000000
theorem rule_dbaa281283b3_26 (fen : Nat) :
    check_dbaa281283b3_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dbaa281283b3_26 499999, check_dbaa281283b3_26 500000, check_dbaa281283b3_26 2000000, check_dbaa281283b3_26 2000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文
第二十七条　违反本条例第二十一条第二款规定，单位和个人以侵占、损毁或者擅自移动、改变等方式干扰、破坏地下水监测设施、设备或者指使干扰、破坏地下水监测设施、设备的，由水行政、自然资源、生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dbaa281283b3_27 := inBand 2000000 20000000
theorem rule_dbaa281283b3_27 (fen : Nat) :
    check_dbaa281283b3_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dbaa281283b3_27 1999999, check_dbaa281283b3_27 2000000, check_dbaa281283b3_27 20000000, check_dbaa281283b3_27 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第二十四条　城市绿地应当定时进行养护，保持植物生长良好，无明显病虫害、枯枝死树、地皮空秃、垃圾杂物等。对损毁的城市绿地、树木等应当及时补植补栽。
任何单位和个人不得擅自改变城市规划绿地用途。
禁止下列损害城市绿化及其设施的行为：
（一）损毁绿化设施；
（二）攀折树枝，采摘花卉、果实；
（三）在绿地内取土、填埋、焚烧物品；
（四）在绿地内种植蔬菜等农作物；
（五）在公共草坪内停放车辆、露营等踩踏毁损草坪；
（六）其他妨害树木、花卉等植物正常生长的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_c9df224107f8_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c9df224107f8_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c9df224107f8_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c9df224107f8_24, and_assoc]
example : (check_c9df224107f8_24 false false false false false false, check_c9df224107f8_24 false false false false false true, check_c9df224107f8_24 true false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第三十三条　禁止下列影响公共场所环境卫生的行为：
（一）乱倒垃圾、污水、粪便；
（二）乱丢电池、荧光灯管、显示屏等有毒有害物品；
（三）在露天场所或者垃圾收集容器内焚烧树枝（叶）、枯草、垃圾等废弃物；
（四）向花坛（池）、绿化带、窨井等处扫入或者倾倒废弃物；
（五）向河渠、湖泊内扫入或者倾倒废弃物；
（六）机动车辆司乘人员车窗抛物；
（七）个人擅自占用城市道路、公共场所冲洗车辆，或者在室内清洗车辆向公共区域排放污水；
（八）法律、法规规定的有损环境卫生的其他行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_c9df224107f8_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c9df224107f8_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c9df224107f8_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c9df224107f8_33, and_assoc]
example : (check_c9df224107f8_33 false false false false false false false false, check_c9df224107f8_33 false false false false false false false true, check_c9df224107f8_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第三十六条　违反本条例第十一条第一款、第二款规定的，责令限期改正，并可处二百元以上五百元以下罚款。
违反本条例第十一条第三款规定的，责令改正，并可处五十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c9df224107f8_36 := inBand 20000 50000
theorem rule_c9df224107f8_36 (fen : Nat) :
    check_c9df224107f8_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c9df224107f8_36 19999, check_c9df224107f8_36 20000, check_c9df224107f8_36 50000, check_c9df224107f8_36 50001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第三十七条　违反本条例第十二条第一款规定的，责令限期清除，并处二百元以上二千元以下罚款。
违反本条例第十二条第二款规定的，责令限期拆除，恢复原状，并可处五百元以上三千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c9df224107f8_37 := inBand 20000 200000
theorem rule_c9df224107f8_37 (fen : Nat) :
    check_c9df224107f8_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c9df224107f8_37 19999, check_c9df224107f8_37 20000, check_c9df224107f8_37 200000, check_c9df224107f8_37 200001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第三十八条　违反本条例第十三条规定，擅自堆放物料的，责令限期改正，逾期未改正的，处二百元以上一千元以下罚款；擅自搭建建（构）筑物或者其他设施的，责令限期拆除，逾期未拆除的，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c9df224107f8_38 := inBand 20000 100000
theorem rule_c9df224107f8_38 (fen : Nat) :
    check_c9df224107f8_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c9df224107f8_38 19999, check_c9df224107f8_38 20000, check_c9df224107f8_38 100000, check_c9df224107f8_38 100001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第三十九条　违反本条例第十四条第一款规定的，责令改正，并可处二百元以上五百元以下罚款。
违反本条例第十四条第二款规定，擅自设置大型户外广告的，责令限期拆除，并处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c9df224107f8_39 := inBand 20000 50000
theorem rule_c9df224107f8_39 (fen : Nat) :
    check_c9df224107f8_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c9df224107f8_39 19999, check_c9df224107f8_39 20000, check_c9df224107f8_39 50000, check_c9df224107f8_39 50001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十条　违反本条例第十六条第二款、第三款规定的，责令改正，并可对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c9df224107f8_40 := inBand 5000 20000
theorem rule_c9df224107f8_40 (fen : Nat) :
    check_c9df224107f8_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c9df224107f8_40 4999, check_c9df224107f8_40 5000, check_c9df224107f8_40 20000, check_c9df224107f8_40 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十一条　违反本条例第十七条规定的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_c9df224107f8_41 := inBand 50000 500000
theorem rule_c9df224107f8_41 (fen : Nat) :
    check_c9df224107f8_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c9df224107f8_41 49999, check_c9df224107f8_41 50000, check_c9df224107f8_41 500000, check_c9df224107f8_41 500001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十二条　违反本条例第十八条第二款、第三款规定的，责令限期改正，并对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_c9df224107f8_42 := inBand 10000 20000
theorem rule_c9df224107f8_42 (fen : Nat) :
    check_c9df224107f8_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c9df224107f8_42 9999, check_c9df224107f8_42 10000, check_c9df224107f8_42 20000, check_c9df224107f8_42 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十三条　违反本条例第二十三条规定的，擅自停用停车场（库）的，责令限期改正，并处五千元以上一万元以下的罚款；擅自改变停车场（库）用途的，责令限期改正，并处每日每平方米三元的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c9df224107f8_43 := inBand 500000 1000000
theorem rule_c9df224107f8_43 (fen : Nat) :
    check_c9df224107f8_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c9df224107f8_43 499999, check_c9df224107f8_43 500000, check_c9df224107f8_43 1000000, check_c9df224107f8_43 1000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十四条　违反本条例第二十四条第二款规定的，由园林绿化行政主管部门责令限期恢复原状，并处所占绿地面积每平方米五百元以上一千元以下罚款；造成损失的，应当赔偿损失。
违反本条例第二十四条第三款第一项、第二项、第三项、第四项、第五项规定的，责令停止侵害，恢复原状；造成损失的，应当赔偿损失，并处五十元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c9df224107f8_44 := inBand 50000 100000
theorem rule_c9df224107f8_44 (fen : Nat) :
    check_c9df224107f8_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c9df224107f8_44 49999, check_c9df224107f8_44 50000, check_c9df224107f8_44 100000, check_c9df224107f8_44 100001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十六条　违反本条例第二十八条第二款规定，擅自关闭、闲置或者拆除环境卫生设施、场所的，责令改正，没收违法所得，并处五百元以上三千元以下的罚款。单位擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，责令改正，没收违法所得，并处十万元以上一百万元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_c9df224107f8_46 := inBand 50000 300000
theorem rule_c9df224107f8_46 (fen : Nat) :
    check_c9df224107f8_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_c9df224107f8_46 49999, check_c9df224107f8_46 50000, check_c9df224107f8_46 300000, check_c9df224107f8_46 300001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十八条　违反本条例第三十一条，饲养犬类等宠物不符合有关规定的，按照有关规定处罚；饲养人不即时清除宠物粪便的，责令及时清除，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c9df224107f8_48 := inBand 5000 20000
theorem rule_c9df224107f8_48 (fen : Nat) :
    check_c9df224107f8_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c9df224107f8_48 4999, check_c9df224107f8_48 5000, check_c9df224107f8_48 20000, check_c9df224107f8_48 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十九条　违反本条例第三十二条第一款规定的，由县级以上地方人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本条例第三十二条第二款规定的，处二百元以上五百元以下罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c9df224107f8_49 := inBand 200000 2000000
theorem rule_c9df224107f8_49 (fen : Nat) :
    check_c9df224107f8_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c9df224107f8_49 199999, check_c9df224107f8_49 200000, check_c9df224107f8_49 2000000, check_c9df224107f8_49 2000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十四条　违反本条例第十三条第一款规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关依法处罚。
违反本条例第十三条第一款规定，未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_1b642e31db52_44 := inBand 20000000 100000000
theorem rule_1b642e31db52_44 (fen : Nat) :
    check_1b642e31db52_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_1b642e31db52_44 19999999, check_1b642e31db52_44 20000000, check_1b642e31db52_44 100000000, check_1b642e31db52_44 100000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十五条　违反本条例第十九条第二款、第二十条第二款规定，有下列情形之一的，由生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处二万元以上二十万元以下的罚款：
（一）在禁燃区内未停止燃用国家规定的高污染燃料；
（二）在禁燃区内新建、扩建燃用高污染燃料的设施；
（三）在城市集中供热管网覆盖区域内新建、扩建分散燃煤供热锅炉。
违反本条例第十九条第二款规定，在禁燃区内销售国家规定的高污染燃料的，由市、县（区）人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_1b642e31db52_45 := inBand 2000000 20000000
theorem rule_1b642e31db52_45 (fen : Nat) :
    check_1b642e31db52_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b642e31db52_45 1999999, check_1b642e31db52_45 2000000, check_1b642e31db52_45 20000000, check_1b642e31db52_45 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十七条　违反本条例第二十四条规定，产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行，未按照规定安装、使用污染防治设施，或者未采取措施使废气排放达到规定要求的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_1b642e31db52_47 := inBand 2000000 20000000
theorem rule_1b642e31db52_47 (fen : Nat) :
    check_1b642e31db52_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b642e31db52_47 1999999, check_1b642e31db52_47 2000000, check_1b642e31db52_47 20000000, check_1b642e31db52_47 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十八条　违反本条例第二十五条规定，加油站、储油库、油罐车、铁路罐车等未按照规定安装油气回收装置并保持正常使用的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_1b642e31db52_48 := inBand 2000000 20000000
theorem rule_1b642e31db52_48 (fen : Nat) :
    check_1b642e31db52_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b642e31db52_48 1999999, check_1b642e31db52_48 2000000, check_1b642e31db52_48 20000000, check_1b642e31db52_48 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十条　违反本条例第三十条第一款规定，建设单位未将防治扬尘污染的费用列入工程造价的，由市、县（区）人民政府住房和城乡建设、交通运输等扬尘监督管理部门责令限期改正；拒不改正的，责令停工整治。工程监理单位未将扬尘污染防治纳入工程监理细则的，由市、县（区）人民政府扬尘监督管理部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
违反本条例第三十条第二款规定，施工工地未设置硬质围挡、未按照规定采取有效防尘降尘措施的，由市、县（区）人民政府住房和城乡建设主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治。
违反本条例第三十条第三款规定，在城市规划区内建设工地现场搅拌混凝土和配制砂浆的，由市、县（区）人民政府住房和城乡建设主管部门责令限期改正，处三千元以上三万元以下的罚款；逾期未改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1b642e31db52_50 := inBand 1000000 5000000
theorem rule_1b642e31db52_50 (fen : Nat) :
    check_1b642e31db52_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1b642e31db52_50 999999, check_1b642e31db52_50 1000000, check_1b642e31db52_50 5000000, check_1b642e31db52_50 5000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十一条　违反本条例第三十一条第一款、第二款规定的，由生态环境主管部门、自然资源和规划主管部门依法按照各自职责责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_1b642e31db52_51 := inBand 2000000 20000000
theorem rule_1b642e31db52_51 (fen : Nat) :
    check_1b642e31db52_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b642e31db52_51 1999999, check_1b642e31db52_51 2000000, check_1b642e31db52_51 20000000, check_1b642e31db52_51 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十二条　违反本条例第三十二条规定，未对裸露地面采取绿化、硬化、遮盖或者透水铺装等方法减轻扬尘污染的，由市、县（区）人民政府住房和城乡建设等主管部门责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1b642e31db52_52 := inBand 1000000 10000000
theorem rule_1b642e31db52_52 (fen : Nat) :
    check_1b642e31db52_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1b642e31db52_52 999999, check_1b642e31db52_52 1000000, check_1b642e31db52_52 10000000, check_1b642e31db52_52 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十三条　违反本条例第三十三条第二款规定，在禁止焚烧的区域和时段露天焚烧秸秆的，由市、县（区）人民政府农业农村等主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_1b642e31db52_53 := inBand 50000 200000
theorem rule_1b642e31db52_53 (fen : Nat) :
    check_1b642e31db52_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1b642e31db52_53 49999, check_1b642e31db52_53 50000, check_1b642e31db52_53 200000, check_1b642e31db52_53 200001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十四条　违反本条例第三十五条第二款规定，排放油烟的餐饮服务业经营者未按照规定安装并正常使用油烟净化等污染防治设施或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（区）人民政府城市管理主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第三十五条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）人民政府城市管理主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例第三十五条第四款规定，在人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）人民政府城市管理主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_1b642e31db52_54 := inBand 500000 5000000
theorem rule_1b642e31db52_54 (fen : Nat) :
    check_1b642e31db52_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1b642e31db52_54 499999, check_1b642e31db52_54 500000, check_1b642e31db52_54 5000000, check_1b642e31db52_54 5000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十五条　违反本条例第三十六条规定，从事服装干洗和机动车维修等服务活动，未设置异味和废气处理装置等污染防治设施并保持正常使用的，由生态环境主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_1b642e31db52_55 := inBand 200000 2000000
theorem rule_1b642e31db52_55 (fen : Nat) :
    check_1b642e31db52_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1b642e31db52_55 199999, check_1b642e31db52_55 200000, check_1b642e31db52_55 2000000, check_1b642e31db52_55 2000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十六条　违反本条例第三十八条第一款规定，在县级以上人民政府禁止的时段和区域内燃放烟花爆竹的，由县级以上人民政府公安部门责令停止燃放，对个人处五百元以上一千元以下的罚款；对单位处一千元以上五千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_1b642e31db52_56 := inBand 50000 100000
theorem rule_1b642e31db52_56 (fen : Nat) :
    check_1b642e31db52_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1b642e31db52_56 49999, check_1b642e31db52_56 50000, check_1b642e31db52_56 100000, check_1b642e31db52_56 100001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第五十七条　违反本条例第四十一条第一款规定，未按照规定制定重污染天气应急响应操作方案并备案的，由生态环境主管部门或者其他有关部门处一千元以上五千元以下的罚款。
违反本条例第四十一条第二款规定，未按照规定及时启动重污染天气应急响应操作方案的，由生态环境主管部门或者其他有关部门处二千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_1b642e31db52_57 := inBand 100000 500000
theorem rule_1b642e31db52_57 (fen : Nat) :
    check_1b642e31db52_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1b642e31db52_57 99999, check_1b642e31db52_57 100000, check_1b642e31db52_57 500000, check_1b642e31db52_57 500001) =
    (false, true, true, false) := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文
第四十六条　违反本条例第十四条规定，将餐厨废弃物等产生的再生油及其他产品用于食品加工的，由县级以上人民政府市场监督管理部门责令停产停业，没收违法所得；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_815670e9a2aa_46 := inBand 10000000 15000000
theorem rule_815670e9a2aa_46 (fen : Nat) :
    check_815670e9a2aa_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_815670e9a2aa_46 9999999, check_815670e9a2aa_46 10000000, check_815670e9a2aa_46 15000000, check_815670e9a2aa_46 15000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文
第四十八条　违反本条例第十六条规定，将报废摩托车、明令淘汰的机电设备等涉及公共安全的产品重新拼装或者翻新出售的，由县级以上人民政府市场监督管理部门予以没收，依法销毁，并处一万元以上五万元以下的罚款；将报废汽车等涉及公共安全的产品重新拼装或者翻新出售的，由县级以上人民政府市场监督管理部门予以没收，依法销毁，并处五万元以上二十万元以下的罚款；造成损失或者其他严重后果的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_815670e9a2aa_48 := inBand 1000000 5000000
theorem rule_815670e9a2aa_48 (fen : Nat) :
    check_815670e9a2aa_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_815670e9a2aa_48 999999, check_815670e9a2aa_48 1000000, check_815670e9a2aa_48 5000000, check_815670e9a2aa_48 5000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文
第四十九条　违反本条例第二十二条第二款规定，具备使用再生水条件的企业未优先使用再生水的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_815670e9a2aa_49 := inBand 1000000 5000000
theorem rule_815670e9a2aa_49 (fen : Nat) :
    check_815670e9a2aa_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_815670e9a2aa_49 999999, check_815670e9a2aa_49 1000000, check_815670e9a2aa_49 5000000, check_815670e9a2aa_49 5000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文
第三十八条　违反本条例第九条第五项规定，在公共场所组织或者开展娱乐、健身活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_7ba15b4c85b7_38 := inBand 20000 100000
theorem rule_7ba15b4c85b7_38 (fen : Nat) :
    check_7ba15b4c85b7_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7ba15b4c85b7_38 19999, check_7ba15b4c85b7_38 20000, check_7ba15b4c85b7_38 100000, check_7ba15b4c85b7_38 100001) =
    (false, true, true, false) := by decide

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文
第二十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_ca5b4197d59e_28 := reached 20240301
theorem rule_ca5b4197d59e_28 (d : Nat) (h : check_ca5b4197d59e_28 d) (later : Nat) (le : d ≤ later) :
    check_ca5b4197d59e_28 later := reached_later h le
example : ¬ check_ca5b4197d59e_28 20240229 ∧ check_ca5b4197d59e_28 20240301 := by
  unfold check_ca5b4197d59e_28 reached
  decide

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文
第三十七条　违反本条例第二十条第二款规定的，由浚县人民政府城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_a41118621cb2_37 := inBand 20000000 50000000
theorem rule_a41118621cb2_37 (fen : Nat) :
    check_a41118621cb2_37 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a41118621cb2_37 19999999, check_a41118621cb2_37 20000000, check_a41118621cb2_37 50000000, check_a41118621cb2_37 50000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文
第四十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_a41118621cb2_41 := reached 20210101
theorem rule_a41118621cb2_41 (d : Nat) (h : check_a41118621cb2_41 d) (later : Nat) (le : d ≤ later) :
    check_a41118621cb2_41 later := reached_later h le
example : ¬ check_a41118621cb2_41 20201231 ∧ check_a41118621cb2_41 20210101 := by
  unfold check_a41118621cb2_41 reached
  decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第十六条　在淇河区域内，任何单位和个人不得有下列行为：
（一）违规垂钓；
（二）折损花草，采摘槐花、柳絮、榆钱等花果；
（三）在非指定区域野炊烧烤、游泳；
（四）乱扔果皮、纸屑、口香糖、包装物等废弃物；
（五）在淇河水域内清洗车辆、洗涤衣物等；
（六）其他不利于保护淇河的行为。
禁止行为 · 「在淇河区域内，任何单位和个人不得有下列行为：」
-/
def check_b57c8a14ed80_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b57c8a14ed80_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b57c8a14ed80_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b57c8a14ed80_16, and_assoc]
example : (check_b57c8a14ed80_16 false false false false false false, check_b57c8a14ed80_16 false false false false false true, check_b57c8a14ed80_16 true false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第十七条　在淇河保护管理区域内禁止下列行为：
（一）倾倒、堆放、填埋、焚烧生活垃圾、建筑垃圾、工业固体废物、医疗废物等；
（二）除经批准的淇河缠丝鸭蛋养殖以外，建设畜禽养殖场、养殖小区和开挖鱼塘；
（三）采石、采砂；
（四）损坏水利、水文监测等基础设施；
（五）非法猎捕野生动物，破坏野生动物繁殖区、栖息地；
（六）非法砍伐林木、采集野生植物；
（七）垦荒、放牧；
（八）其他影响生态环境的行为。
禁止行为 · 「在淇河保护管理区域内禁止下列行为：」
-/
def check_b57c8a14ed80_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b57c8a14ed80_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b57c8a14ed80_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b57c8a14ed80_17, and_assoc]
example : (check_b57c8a14ed80_17 false false false false false false false false, check_b57c8a14ed80_17 false false false false false false false true, check_b57c8a14ed80_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第十九条　在淇河河道内禁止下列行为：
（一）设置排污口或者以其他形式排放工业废水、医疗污水及生活污水；
（二）网箱养殖、拦网养殖；
（三）电鱼、毒鱼、炸鱼等；
（四）擅自开展水上娱乐活动；
（五）放流鳄龟等不符合生态要求的水生生物物种；
（六）其他影响水体的行为。
禁止行为 · 「在淇河河道内禁止下列行为：」
-/
def check_b57c8a14ed80_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b57c8a14ed80_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b57c8a14ed80_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b57c8a14ed80_19, and_assoc]
example : (check_b57c8a14ed80_19 false false false false false false, check_b57c8a14ed80_19 false false false false false true, check_b57c8a14ed80_19 true false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第二十五条　违反本条例第十七条第二项规定，在淇河保护管理区域内违法建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报同级人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_b57c8a14ed80_25 := inBand 3000000 10000000
theorem rule_b57c8a14ed80_25 (fen : Nat) :
    check_b57c8a14ed80_25 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_b57c8a14ed80_25 2999999, check_b57c8a14ed80_25 3000000, check_b57c8a14ed80_25 10000000, check_b57c8a14ed80_25 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第二十六条　违反本条例第十七条第三项规定，在淇河保护管理区域内采石、采砂的，由市、县（区）人民政府水行政主管部门责令停止违法行为，采取补救措施，没收非法所得，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b57c8a14ed80_26 := inBand 5000000 10000000
theorem rule_b57c8a14ed80_26 (fen : Nat) :
    check_b57c8a14ed80_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b57c8a14ed80_26 4999999, check_b57c8a14ed80_26 5000000, check_b57c8a14ed80_26 10000000, check_b57c8a14ed80_26 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第二十七条　违反本条例第十九条第一项规定，在淇河河道内设置排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b57c8a14ed80_27 := inBand 2000000 10000000
theorem rule_b57c8a14ed80_27 (fen : Nat) :
    check_b57c8a14ed80_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b57c8a14ed80_27 1999999, check_b57c8a14ed80_27 2000000, check_b57c8a14ed80_27 10000000, check_b57c8a14ed80_27 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第二十九条　违反本条例第十九条第三项规定，在淇河河道内使用电鱼、毒鱼、炸鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞的，由市、县（区）人民政府渔业主管部门没收装置、器具、有毒物质、渔获物和违法所得，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，可以没收船舶。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_b57c8a14ed80_29 := inBand 20000000 200000000
theorem rule_b57c8a14ed80_29 (fen : Nat) :
    check_b57c8a14ed80_29 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_b57c8a14ed80_29 19999999, check_b57c8a14ed80_29 20000000, check_b57c8a14ed80_29 200000000, check_b57c8a14ed80_29 200000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文
第十条　电动自行车有下列情形之一的，不得上道路行驶：
（一）拆除或者改动限速装置；
（二）改装提高电动机功率；
（三）加装棚、厢、伞具等更改电动自行车原有技术参数、影响通行安全的装置；
（四）法律、法规规定的其他影响通行安全的行为。
任一情形 · 「电动自行车有下列情形之一的，不得上道路行驶：」
-/
def check_9360361b7127_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9360361b7127_10 (x1 x2 x3 x4 : Bool) :
    check_9360361b7127_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9360361b7127_10, and_assoc]
example : (check_9360361b7127_10 false false false false, check_9360361b7127_10 false false false true, check_9360361b7127_10 true false false false) =
    (false, true, true) := by decide

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文
第十一条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）未悬挂号牌；
（二）逆向行驶、扶身并行、互相追逐或者曲折竞驶；
（三）牵引、攀扶车辆或者被其他车辆牵引；
（四）醉酒驾驶；
（五）未满十八周岁驾驶电动自行车载人；
（六）以手持方式拨打接听电话或者浏览电子设备；
（七）法律、法规关于道路通行的其他禁止行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_9360361b7127_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9360361b7127_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9360361b7127_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9360361b7127_11, and_assoc]
example : (check_9360361b7127_11 false false false false false false false, check_9360361b7127_11 false false false false false false true, check_9360361b7127_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文
第二十一条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_9360361b7127_21 := reached 20221201
theorem rule_9360361b7127_21 (d : Nat) (h : check_9360361b7127_21 d) (later : Nat) (le : d ≤ later) :
    check_9360361b7127_21 later := reached_later h le
example : ¬ check_9360361b7127_21 20221130 ∧ check_9360361b7127_21 20221201 := by
  unfold check_9360361b7127_21 reached
  decide

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文
第二十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_5b8ddd52f0e3_23 := reached 20220101
theorem rule_5b8ddd52f0e3_23 (d : Nat) (h : check_5b8ddd52f0e3_23 d) (later : Nat) (le : d ≤ later) :
    check_5b8ddd52f0e3_23 later := reached_later h le
example : ¬ check_5b8ddd52f0e3_23 20211231 ∧ check_5b8ddd52f0e3_23 20220101 := by
  unfold check_5b8ddd52f0e3_23 reached
  decide

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文
第二十二条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_1caf5587da9b_22 := reached 20221201
theorem rule_1caf5587da9b_22 (d : Nat) (h : check_1caf5587da9b_22 d) (later : Nat) (le : d ≤ later) :
    check_1caf5587da9b_22 later := reached_later h le
example : ¬ check_1caf5587da9b_22 20221130 ∧ check_1caf5587da9b_22 20221201 := by
  unfold check_1caf5587da9b_22 reached
  decide

end LocalLaw.Supplement
