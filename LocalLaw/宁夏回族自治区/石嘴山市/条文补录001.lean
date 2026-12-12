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

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文
第四十一条　法规自通过之日起十五日内，由常务委员会报请自治区人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_0230585ca992_41 := remaining .day 15
theorem rule_0230585ca992_41 (used : Nat) :
    (∃ r : Int, check_0230585ca992_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0230585ca992_41 .day 14, check_0230585ca992_41 .day 15, check_0230585ca992_41 .day 16, check_0230585ca992_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文
第四十五条　常务委员会法制工作委员会会同常务委员会有关工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并在法规解释通过后的十五日内报送自治区人民代表大会常务委员会审批，批准后由常务委员会发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_0230585ca992_45 := remaining .day 15
theorem rule_0230585ca992_45 (used : Nat) :
    (∃ r : Int, check_0230585ca992_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0230585ca992_45 .day 14, check_0230585ca992_45 .day 15, check_0230585ca992_45 .day 16, check_0230585ca992_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文
第四十九条　主任会议根据工作需要，可以安排专门委员会、常务委员会工作机构对法规或者法规中有关规定开展立法后评估。
评估报告经主任会议决定，提请常务委员会会议审议。常务委员会组成人员审议评估报告的意见，常务委员会工作机构应当会同有关部门研究；建议完善配套制度或者法规实施工作的，有关部门应当在六十日内向专门委员会或者常务委员会工作机构反馈处理情况。
日数余量 · 「六十日内」
-/
def check_0230585ca992_49 := remaining .day 60
theorem rule_0230585ca992_49 (used : Nat) :
    (∃ r : Int, check_0230585ca992_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0230585ca992_49 .day 59, check_0230585ca992_49 .day 60, check_0230585ca992_49 .day 61, check_0230585ca992_49 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第三十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7678dc79ca7b_39 := reached 20260101
theorem rule_7678dc79ca7b_39 (d : Nat) (h : check_7678dc79ca7b_39 d) (later : Nat) (le : d ≤ later) :
    check_7678dc79ca7b_39 later := reached_later h le
example : ¬ check_7678dc79ca7b_39 20251231 ∧ check_7678dc79ca7b_39 20260101 := by
  unfold check_7678dc79ca7b_39 reached
  decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第十一条　个人申请养犬登记，应当具备下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得犬只狂犬病免疫证明；
（四）有犬只站立正面及侧面全身彩色照片。
全部条件 · 「个人申请养犬登记，应当具备下列条件：」
-/
def check_cd3283d9c163_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_cd3283d9c163_11 (x1 x2 x3 x4 : Bool) :
    check_cd3283d9c163_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_cd3283d9c163_11, and_assoc]
example : (check_cd3283d9c163_11 true true true true, check_cd3283d9c163_11 true true true false, check_cd3283d9c163_11 false true true true) =
    (true, false, false) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第十二条　单位申请养犬登记，应当具备下列条件：
（一）确有安全护卫工作需要；
（二）具备养犬管理制度和管理人员；
（三）有犬笼、犬舍等圈养设施；
（四）取得犬只狂犬病免疫证明；
（五）有犬只站立正面及侧面全身彩色照片。
全部条件 · 「单位申请养犬登记，应当具备下列条件：」
-/
def check_cd3283d9c163_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_cd3283d9c163_12 (x1 x2 x3 x4 x5 : Bool) :
    check_cd3283d9c163_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_cd3283d9c163_12, and_assoc]
example : (check_cd3283d9c163_12 true true true true true, check_cd3283d9c163_12 true true true true false, check_cd3283d9c163_12 false true true true true) =
    (true, false, false) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第十三条　有下列情形之一的，养犬人应当在三十日内，办理变更、补办、注销养犬登记手续：
（一）养犬人姓名、住所地、联系方式变更的；
（二）登记犬只出售或者赠与他人的；
（三）犬只电子标识、犬只登记证损毁或者遗失的；
（四）犬只死亡或者丢失的。
任一情形 · 「有下列情形之一的，养犬人应当在三十日内，办理变更、补办、注销养犬登记手续：」
-/
def check_cd3283d9c163_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd3283d9c163_13 (x1 x2 x3 x4 : Bool) :
    check_cd3283d9c163_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd3283d9c163_13, and_assoc]
example : (check_cd3283d9c163_13 false false false false, check_cd3283d9c163_13 false false false true, check_cd3283d9c163_13 true false false false) =
    (false, true, true) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第十七条　饲养犬只禁止下列行为：
（一）在住宅小区公共区域养犬、设置犬舍；
（二）放任犬吠影响他人正常生活；
（三）遗弃、虐待犬只；
（四）驱使犬只恐吓他人或者放任犬只伤害他人。
禁止行为 · 「饲养犬只禁止下列行为：」
-/
def check_cd3283d9c163_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd3283d9c163_17 (x1 x2 x3 x4 : Bool) :
    check_cd3283d9c163_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd3283d9c163_17, and_assoc]
example : (check_cd3283d9c163_17 false false false false, check_cd3283d9c163_17 false false false true, check_cd3283d9c163_17 true false false false) =
    (false, true, true) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第二十七条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
1.  未按照规定办理养犬登记的，责令养犬人限期改正；逾期不办理的，对养犬个人处五百元罚款，对养犬单位处一千元罚款，并可没收犬只；
2.  养犬超过限养数量的，责令养犬人限期改正；逾期不改正的，没收超养犬只，每超养一只，处一千元罚款；
3.  未及时办理养犬登记变更、补办、注销手续的，责令限期改正，并处五十元以上一百元以下罚款；逾期不改正的，处一百元以上五百元以下罚款；
4.  违反本条例规定，养犬人未采取有效措施制止犬吠影响他人正常生活的，予以警告；拒不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款；
5.  遗弃饲养的犬只，责令改正，处五百元罚款；拒不改正的，对个人处二千元罚款，对单位处三千元罚款；
（六）治安重点保护单位饲养的烈性犬或者其他禁养犬超出护卫场所活动的，或者因正当事由携犬外出没有按照规定采取安全措施的，处三千元罚款，并可没收犬只；
（七）擅自饲养烈性犬和其他禁养犬的，没收犬只，对个人处五千元罚款，对单位处一万元罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_cd3283d9c163_27 := inBand 5000 10000
theorem rule_cd3283d9c163_27 (fen : Nat) :
    check_cd3283d9c163_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_cd3283d9c163_27 4999, check_cd3283d9c163_27 5000, check_cd3283d9c163_27 10000, check_cd3283d9c163_27 10001) =
    (false, true, true, false) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第二十九条　违反本条例规定，携带或者放任犬只进入设有禁入标识的河道、湖泊、水库等水体的，由水行政主管部门给予警告，并对个人处二百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cd3283d9c163_29 := inBand 20000 50000
theorem rule_cd3283d9c163_29 (fen : Nat) :
    check_cd3283d9c163_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cd3283d9c163_29 19999, check_cd3283d9c163_29 20000, check_cd3283d9c163_29 50000, check_cd3283d9c163_29 50001) =
    (false, true, true, false) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第三十四条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_cd3283d9c163_34 := reached 20201001
theorem rule_cd3283d9c163_34 (d : Nat) (h : check_cd3283d9c163_34 d) (later : Nat) (le : d ≤ later) :
    check_cd3283d9c163_34 later := reached_later h le
example : ¬ check_cd3283d9c163_34 20200930 ∧ check_cd3283d9c163_34 20201001 := by
  unfold check_cd3283d9c163_34 reached
  decide

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文
第二十九条　违反本条例第二十五条第二款第一项、第二项、第四项规定的，由城市公园行政主管部门责令改正，给予警告；拒不改正的，处五元以上五十元以下罚款。
违反本条例第二十五条第二款第三项规定的，由城市公园行政主管部门责令改正，给予警告；拒不改正的，处一百元以上一千元以下罚款;情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_216f9cbd1eb5_29 := inBand 500 5000
theorem rule_216f9cbd1eb5_29 (fen : Nat) :
    check_216f9cbd1eb5_29 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_216f9cbd1eb5_29 499, check_216f9cbd1eb5_29 500, check_216f9cbd1eb5_29 5000, check_216f9cbd1eb5_29 5001) =
    (false, true, true, false) := by decide

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文
第三十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_216f9cbd1eb5_31 := reached 20230101
theorem rule_216f9cbd1eb5_31 (d : Nat) (h : check_216f9cbd1eb5_31 d) (later : Nat) (le : d ≤ later) :
    check_216f9cbd1eb5_31 later := reached_later h le
example : ¬ check_216f9cbd1eb5_31 20221231 ∧ check_216f9cbd1eb5_31 20230101 := by
  unfold check_216f9cbd1eb5_31 reached
  decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第十三条　禁止任何单位和个人实施下列行为：
（一）以餐厨垃圾为原料生产加工食品；
（二）使用未经无害化处理的餐厨垃圾养殖畜禽；
（三）利用废弃食用油脂生产食用油；
（四）擅自掏捞餐厨垃圾；
（五）其他利用餐厨垃圾危害食品安全的行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_abb49b143a3f_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_abb49b143a3f_13 (x1 x2 x3 x4 x5 : Bool) :
    check_abb49b143a3f_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_abb49b143a3f_13, and_assoc]
example : (check_abb49b143a3f_13 false false false false false, check_abb49b143a3f_13 false false false false true, check_abb49b143a3f_13 true false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第二十三条　餐厨垃圾收运、处置单位违反本条例规定，有下列行为之一的，由县（区）城市管理主管部门责令限期改正，并视其情节按以下规定处以罚款；造成损失的，依法承担赔偿责任：
（一）收运单位未按照环境卫生作业标准和规范及规定时间、地点收运餐厨垃圾的，处五千元以上三万元以下罚款；
未建立餐厨垃圾收运、处置台账，或者未按规定期限保存台账的，处一千元以上三千元以下罚款；
（三）收运单位丢弃、遗撒餐厨垃圾的，处五千元以上五万元以下罚款；
将餐厨垃圾交给无餐厨垃圾处置特许经营许可证的单位或者个人处置的，处五千元以上三万元以下罚款；
（五）处置单位未按规定时间和要求接收餐厨垃圾，未按相关规定和技术标准处置餐厨垃圾的，由县（区）城市管理主管部门责令限期改正，并可处三万元以上十万元以下罚款；
（六）收运单位未经批准停业、歇业的，由县（区）城市管理主管部门责令限期改正，并可处一万元以上三万元以下罚款；处置单位未经批准停业、歇业的，由县（区）城市管理主管部门责令限期改正，并可处五万元以上十万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_abb49b143a3f_23 := inBand 100000 300000
theorem rule_abb49b143a3f_23 (fen : Nat) :
    check_abb49b143a3f_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_abb49b143a3f_23 99999, check_abb49b143a3f_23 100000, check_abb49b143a3f_23 300000, check_abb49b143a3f_23 300001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二十三条　违反本条例规定，工业企业需要配套建设的环境保护设施未建成、未经验收或者验收不合格，建设项目即投入生产或者使用的，或者在环境保护设施验收中弄虚作假的，由生态环境主管部门责令限期改正，处二十万元以上一百万元以下的罚款；逾期不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他责任人员，处五万元以上二十万元以下的罚款；造成重大环境污染或者生态破坏的，责令停止生产或者使用，或者报经有批准权的人民政府批准，责令关闭。
建设单位未依法向社会公开环境保护设施验收报告的，由生态环境主管部门责令公开，处五万元以上二十万元以下的罚款，并予以公告。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_cf4631e12b72_23 := inBand 20000000 100000000
theorem rule_cf4631e12b72_23 (fen : Nat) :
    check_cf4631e12b72_23 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_cf4631e12b72_23 19999999, check_cf4631e12b72_23 20000000, check_cf4631e12b72_23 100000000, check_cf4631e12b72_23 100000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二十四条　违反本条例规定，以侵占、损毁或者擅自移动、改变等方式干扰、破坏大气环境监测设施、设备或者指使干扰、破坏生态环境监测设施、设备的，由生态环境主管部门或者其他负有相关监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_cf4631e12b72_24 := inBand 2000000 20000000
theorem rule_cf4631e12b72_24 (fen : Nat) :
    check_cf4631e12b72_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cf4631e12b72_24 1999999, check_cf4631e12b72_24 2000000, check_cf4631e12b72_24 20000000, check_cf4631e12b72_24 20000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二十五条　违反本条例规定，有下列行为之一的，由生态环境主管部门或者其他负有相关监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治：
（一）未对所排放的污染物自行监测，未制定自行监测方案，未建立管理台账，未保存原始监测记录和管理台账，以及未如实报告；
（二）未安装、使用、维护、正常运行污染物排放自动监测、监控设备，未与主管部门的监控设备联网，未保存原始监测记录，以及未如实报告；
（三）未对排放有毒有害污染物的排污口和周边环境进行监测，以及未公开有毒有害污染物信息。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_cf4631e12b72_25 := inBand 2000000 20000000
theorem rule_cf4631e12b72_25 (fen : Nat) :
    check_cf4631e12b72_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cf4631e12b72_25 1999999, check_cf4631e12b72_25 2000000, check_cf4631e12b72_25 20000000, check_cf4631e12b72_25 20000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）生产和使用产生含挥发性有机物辅材料和产品，未在密闭空间或者设备中进行，未按照规定安装、使用污染防治设施，或者未采取减少废气排放措施的；
（二）生产和使用有机溶剂的工业企业，未采取措施对管道、设备进行日常维护、维修，减少物料泄漏或者对泄漏的物料未及时收集处理的；
（三）工业生产活动中产生的可燃性气体未回收利用，不具备回收利用条件未进行防治污染处理，或者可燃性气体回收利用装置不能正常作业，未及时修复或者更新的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_cf4631e12b72_26 := inBand 2000000 20000000
theorem rule_cf4631e12b72_26 (fen : Nat) :
    check_cf4631e12b72_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cf4631e12b72_26 1999999, check_cf4631e12b72_26 2000000, check_cf4631e12b72_26 20000000, check_cf4631e12b72_26 20000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文
第三十一条　违反本条例规定，工业固体废物贮存、处置场所运营管理单位未按照规定自行监测土壤、地下水环境，或者未将监测数据如实报告生态环境主管部门的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5a84f254ab96_31 := inBand 2000000 20000000
theorem rule_5a84f254ab96_31 (fen : Nat) :
    check_5a84f254ab96_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5a84f254ab96_31 1999999, check_5a84f254ab96_31 2000000, check_5a84f254ab96_31 20000000, check_5a84f254ab96_31 20000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第十五条　工业遗产的所有权人为工业遗产保护责任人，负责工业遗产的防护加固、修缮整治、安全防卫等日常维护管理。
工业遗产所有权人、管理人或者使用人对保护责任有约定的，从其约定。
工业遗产发生权属变更、转让、消灭等情形的，工业遗产保护责任人应当在三十日内将有关情况书面报告市人民政府工业和信息化主管部门。
工业遗产的保护责任按照前款规定无法确定的，由所在地县（区）人民政府负责先行保护。
日数余量 · 「三十日内」
-/
def check_5d52a1278cf9_15 := remaining .day 30
theorem rule_5d52a1278cf9_15 (used : Nat) :
    (∃ r : Int, check_5d52a1278cf9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5d52a1278cf9_15 .day 29, check_5d52a1278cf9_15 .day 30, check_5d52a1278cf9_15 .day 31, check_5d52a1278cf9_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第十八条　工业遗产保护责任人应当指定相应机构和人员负责工业遗产保护，采取有效保护措施，保持工业遗产格局、结构、样式和风貌特征。
工业遗产格局、结构、样式和风貌特征出现较大改变的，或者核心物项发生损坏的，应当及时修复，并在三十日内向县（区）人民政府工业和信息化主管部门报告。
县（区）人民政府工业和信息化主管部门应当与工业遗产保护责任人签订工业遗产保护协议，明确相关权利与义务。
工业遗产所有权人可以向政府捐赠工业遗产核心物项，由市、县（区）人民政府工业和信息化主管部门会同有关部门依法接收。
日数余量 · 「三十日内」
-/
def check_5d52a1278cf9_18 := remaining .day 30
theorem rule_5d52a1278cf9_18 (used : Nat) :
    (∃ r : Int, check_5d52a1278cf9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5d52a1278cf9_18 .day 29, check_5d52a1278cf9_18 .day 30, check_5d52a1278cf9_18 .day 31, check_5d52a1278cf9_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第二十一条　禁止下列破坏或者危害工业遗产的行为：
（一）在工业遗产或者保护设施上涂污、刻划、攀爬等；
（二）损坏或者擅自移动、拆除保护标识、界桩和其他工业遗产保护设施；
（三）损毁或者擅自改造、迁移、拆除工业遗产核心物项；
（四）擅自迁移、拆除工业遗产；
（五）其他违反法律法规的行为。
禁止行为 · 「禁止下列破坏或者危害工业遗产的行为：」
-/
def check_5d52a1278cf9_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5d52a1278cf9_21 (x1 x2 x3 x4 x5 : Bool) :
    check_5d52a1278cf9_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5d52a1278cf9_21, and_assoc]
example : (check_5d52a1278cf9_21 false false false false false, check_5d52a1278cf9_21 false false false false true, check_5d52a1278cf9_21 true false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第三十条　违反本条例规定，工业遗产保护责任人未履行保护、维护、修缮管理责任的，由所在地人民政府工业和信息化主管部门责令限期改正；逾期不改正的，给予警告或者通报批评，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_5d52a1278cf9_30 := inBand 100000 1000000
theorem rule_5d52a1278cf9_30 (fen : Nat) :
    check_5d52a1278cf9_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_5d52a1278cf9_30 99999, check_5d52a1278cf9_30 100000, check_5d52a1278cf9_30 1000000, check_5d52a1278cf9_30 1000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第三十一条　违反本条例第二十一条第一项、第二项规定的，由所在地人民政府工业和信息化主管部门责令改正，拒不改正的，给予警告，并处二百元以上一千元以下的罚款；情节严重的，处一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_5d52a1278cf9_31 := inBand 20000 100000
theorem rule_5d52a1278cf9_31 (fen : Nat) :
    check_5d52a1278cf9_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5d52a1278cf9_31 19999, check_5d52a1278cf9_31 20000, check_5d52a1278cf9_31 100000, check_5d52a1278cf9_31 100001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第三十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5d52a1278cf9_34 := reached 20240101
theorem rule_5d52a1278cf9_34 (d : Nat) (h : check_5d52a1278cf9_34 d) (later : Nat) (le : d ≤ later) :
    check_5d52a1278cf9_34 later := reached_later h le
example : ¬ check_5d52a1278cf9_34 20231231 ∧ check_5d52a1278cf9_34 20240101 := by
  unfold check_5d52a1278cf9_34 reached
  decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第十八条　建（构）筑物应当保持设计建造时的形态和色彩，未经批准，不得有下列行为：
（一）改变建（构）筑物外立面色彩、材质；
（二）在外墙上开门、开窗或者变更形式、位置等改变外墙形态；
（三）搭建建（构）筑物。
禁止行为 · 「建（构）筑物应当保持设计建造时的形态和色彩，未经批准，不得有下列行为：」
-/
def check_049b5ff1637b_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_049b5ff1637b_18 (x1 x2 x3 : Bool) :
    check_049b5ff1637b_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_049b5ff1637b_18, and_assoc]
example : (check_049b5ff1637b_18 false false false, check_049b5ff1637b_18 false false true, check_049b5ff1637b_18 true false false) =
    (false, true, true) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第二十八条　从事洗车经营，禁止下列行为：
（一）占用道路、人行通道进行洗车作业、堆放物品、搭建洗车设施；
（二）损坏城市道路、排水管道等市政设施；
（三）未按照国家、自治区、本市相关技术规范处置洗车废水。
禁止行为 · 「从事洗车经营，禁止下列行为：」
-/
def check_049b5ff1637b_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_049b5ff1637b_28 (x1 x2 x3 : Bool) :
    check_049b5ff1637b_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_049b5ff1637b_28, and_assoc]
example : (check_049b5ff1637b_28 false false false, check_049b5ff1637b_28 false false true, check_049b5ff1637b_28 true false false) =
    (false, true, true) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第三十二条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、消防安全设施、交通标志正常使用或者妨碍车辆和行人通行的；
（三）妨碍他人生产经营或者影响居民生活、影响他人对建筑物使用权益的；
（四）利用违章建筑、危险房屋以及其他可能危及安全的建筑物和设施的；
（五）国家机关、学校、文物保护单位和名胜风景点的建筑控制地带以及市人民政府禁止设置户外广告的其他区域；
（六）其他有损市容市貌或者建筑物形象的。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_049b5ff1637b_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_049b5ff1637b_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_049b5ff1637b_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_049b5ff1637b_32, and_assoc]
example : (check_049b5ff1637b_32 false false false false false false, check_049b5ff1637b_32 false false false false false true, check_049b5ff1637b_32 true false false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第四十二条　处置建筑垃圾等废弃物的，应当由处置单位向县（区）市容和环境卫生管理部门提出申请，主管部门应当在接到申请后的五个工作日内作出决定。不予核准的，应当告知申请人，并说明理由。
建筑垃圾等废弃物应当在指定地点倾倒，不得乱堆乱倒，不得倒入居民生活垃圾中。
工作日数余量 · 「五个工作日内」
-/
def check_049b5ff1637b_42 := remaining .workday 5
theorem rule_049b5ff1637b_42 (used : Nat) :
    (∃ r : Int, check_049b5ff1637b_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_049b5ff1637b_42 .workday 4, check_049b5ff1637b_42 .workday 5, check_049b5ff1637b_42 .workday 6, check_049b5ff1637b_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第四十四条　禁止下列影响环境卫生的行为：
（一）在公共场所随地吐痰、便溺；
（二）在公共场所乱扔烟头、纸屑、果皮（核）、口香糖、饮料瓶、废旧电池和一次性餐具、塑料等废弃物；
（三）在街巷和居住区焚烧枯枝树叶；
（四）乱倒污水、渣土、粪便等污物；
（五）在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动；
（六）在街道两侧从事经营性废品收购和废弃物接纳作业；
（七）焚烧垃圾、沥青等产生有毒有害烟尘和恶臭气体物质的；
（八）其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_049b5ff1637b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_049b5ff1637b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_049b5ff1637b_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_049b5ff1637b_44, and_assoc]
example : (check_049b5ff1637b_44 false false false false false false false false, check_049b5ff1637b_44 false false false false false false false true, check_049b5ff1637b_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第十二条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者采取灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）擅自向湿地引进和放生外来物种；
（六）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_01a1ca8ec1fb_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_01a1ca8ec1fb_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_01a1ca8ec1fb_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_01a1ca8ec1fb_12, and_assoc]
example : (check_01a1ca8ec1fb_12 false false false false false false, check_01a1ca8ec1fb_12 false false false false false true, check_01a1ca8ec1fb_12 true false false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第二十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_01a1ca8ec1fb_20 := reached 20250101
theorem rule_01a1ca8ec1fb_20 (d : Nat) (h : check_01a1ca8ec1fb_20 d) (later : Nat) (le : d ≤ later) :
    check_01a1ca8ec1fb_20 later := reached_later h le
example : ¬ check_01a1ca8ec1fb_20 20241231 ∧ check_01a1ca8ec1fb_20 20250101 := by
  unfold check_01a1ca8ec1fb_20 reached
  decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第十五条　建设单位与前期物业服务人应当在县（区）物业主管部门的指导、监督下，对物业管理区域内的共用部位、共用设施设备进行查验，确认现场查验结果，形成查验记录，签订物业承接查验协议，并向业主公开查验结果。
承接查验协议应当对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。对于承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托前期物业服务人整改。
日数余量 · 「三十日内」
-/
def check_e18d872fbe8c_15 := remaining .day 30
theorem rule_e18d872fbe8c_15 (used : Nat) :
    (∃ r : Int, check_e18d872fbe8c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e18d872fbe8c_15 .day 29, check_e18d872fbe8c_15 .day 30, check_e18d872fbe8c_15 .day 31, check_e18d872fbe8c_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十三条　物业管理区域内，交付的专有部分建筑面积达到该区域建筑物总面积百分之五十以上，建设单位或者百分之二十以上的业主公开联名向街道办事处、乡（镇）人民政府提出成立业主大会书面申请的，街道办事处、乡（镇）人民政府应当自接到申请之日起六十日内，推举业主代表担任筹备组组长，指导成立首次业主大会会议筹备组（以下简称筹备组）。
首次业主大会的费用由建设单位承担。
日数余量 · 「自接到申请之日起六十日内」
-/
def check_e18d872fbe8c_23 := remaining .day 60
theorem rule_e18d872fbe8c_23 (used : Nat) :
    (∃ r : Int, check_e18d872fbe8c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e18d872fbe8c_23 .day 59, check_e18d872fbe8c_23 .day 60, check_e18d872fbe8c_23 .day 61, check_e18d872fbe8c_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第三十条　业主委员会应当每两个月召开一次会议，经三分之一以上业主委员会委员提议，可以召开临时会议。
业主委员会应当在会议前五日将会议议题告知物业所在地的居（村）民委员会，并听取意见和建议。居（村）民委员会可以根据情况指派人员参加。
业主委员会会议应当有三分之二以上委员出席，作出的决定应当经全体委员过半数同意。会议结束后三日内，业主委员会应当将会议情况以及确定事项在物业管理区域内显著位置公示。
日数余量 · 「三日内」
-/
def check_e18d872fbe8c_30 := remaining .day 3
theorem rule_e18d872fbe8c_30 (used : Nat) :
    (∃ r : Int, check_e18d872fbe8c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e18d872fbe8c_30 .day 2, check_e18d872fbe8c_30 .day 3, check_e18d872fbe8c_30 .day 4, check_e18d872fbe8c_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第三十三条　业主委员会应当自选举产生之日起三十日内，持以下材料向物业所在地县（区）物业主管部门备案：
（一）业主大会设立和业主委员会选举情况的报告；
（二）业主大会决议；
（三）管理规约、业主大会议事规则；
（四）业主委员会委员名单；
（五）相关公示材料。
前款第二项至第四项内容发生变更时，应当及时办理备案变更手续。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_e18d872fbe8c_33 := remaining .day 30
theorem rule_e18d872fbe8c_33 (used : Nat) :
    (∃ r : Int, check_e18d872fbe8c_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e18d872fbe8c_33 .day 29, check_e18d872fbe8c_33 .day 30, check_e18d872fbe8c_33 .day 31, check_e18d872fbe8c_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第四十五条　有下列情形之一的，可以终止物业服务：
1.  物业服务期限届满前，物业服务人决定不再续签物业服务合同的；
2.  业主依照法定程序共同决定解聘物业服务人的；
（三）约定解除物业服务合同的其他情形。
业主委员会或者物业服务人应当自物业服务合同终止之日起五日内，在物业管理区域内公告，并书面告知所在地物业行政主管部门。
日数余量 · 「自物业服务合同终止之日起五日内」
-/
def check_e18d872fbe8c_45 := remaining .day 5
theorem rule_e18d872fbe8c_45 (used : Nat) :
    (∃ r : Int, check_e18d872fbe8c_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e18d872fbe8c_45 .day 4, check_e18d872fbe8c_45 .day 5, check_e18d872fbe8c_45 .day 6, check_e18d872fbe8c_45 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第五十七条　违反本条例规定，建设单位或者前期物业服务人有下列行为之一的，由县（区）物业主管部门按照下列规定进行处罚：
1.  在物业管理区域内不按照规定配置必要的物业服务用房的，责令限期改正，给予警告，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得；
2.  擅自处分属于业主的物业共用部位、共用设施设备的所有权或者使用权的，处五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任；
（三）不移交有关资料的，责令限期改正；逾期不改正的，通报批评，处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e18d872fbe8c_57 := inBand 10000000 50000000
theorem rule_e18d872fbe8c_57 (fen : Nat) :
    check_e18d872fbe8c_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e18d872fbe8c_57 9999999, check_e18d872fbe8c_57 10000000, check_e18d872fbe8c_57 50000000, check_e18d872fbe8c_57 50000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第五十八条　违反本条例规定，物业服务人有下列行为之一的，由县（区）物业主管部门按照下列规定进行处罚：
1.  将一个物业管理区域内的全部物业管理一并委托给他人的，责令限期改正，处委托合同价款百分之三十以上百分之五十以下的罚款。委托所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用；给业主造成损失的，依法承担赔偿责任；
2.  擅自改变物业服务用房的用途的，责令限期改正，给予警告，并处一万元以上十万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用；
3.  挪用专项维修资金的，责令退回挪用的专项维修资金，给予警告，可以并处挪用数额二倍以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e18d872fbe8c_58 := inBand 1000000 10000000
theorem rule_e18d872fbe8c_58 (fen : Nat) :
    check_e18d872fbe8c_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e18d872fbe8c_58 999999, check_e18d872fbe8c_58 1000000, check_e18d872fbe8c_58 10000000, check_e18d872fbe8c_58 10000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第六十二条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_e18d872fbe8c_62 := reached 20211101
theorem rule_e18d872fbe8c_62 (d : Nat) (h : check_e18d872fbe8c_62 d) (later : Nat) (le : d ≤ later) :
    check_e18d872fbe8c_62 later := reached_later h le
example : ¬ check_e18d872fbe8c_62 20211031 ∧ check_e18d872fbe8c_62 20211101 := by
  unfold check_e18d872fbe8c_62 reached
  decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第十三条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体严重污染的建设项目；
（二）改建的建设项目，新增水污染物和排污量；
（三）使用剧毒、高残留农药；
（四）影响地下水的开矿、采石、挖沙、非抚育和更新性砍伐水源涵养林；
（五）利用渗井、渗坑、裂隙、暗管排放、灌注、倾倒废水、含病原体的污水或者其他放射性固体废物；
（六）利用或者开挖无防渗漏措施的沟渠、坑塘输送或者储存含有毒污染物的废水；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_ee218804171f_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ee218804171f_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ee218804171f_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ee218804171f_13, and_assoc]
example : (check_ee218804171f_13 false false false false false false false, check_ee218804171f_13 false false false false false false true, check_ee218804171f_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第十四条　在饮用水水源二级保护区内，除第十三条规定的禁止行为外，禁止下列行为：
（一）新建、改建、扩建排放水污染物的建设项目；
（二）从事有污染饮用水水源的畜禽、水产养殖、旅游等活动，未采取防止污染措施的；
（三）清洗装贮过油类或有毒污染物的车辆和容器；
（四）排放油类、酸液、碱液；
（五）排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水；
（六）排放剧毒废液，将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣排放、倾倒或者直接埋入地下；
（七）违反国家有关规定或者标准，向水源排放含低放射性物质的废水、热废水或者含病原体的污水；
（八）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（九）使用不符合标准的污水进行农田灌溉；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，除第十三条规定的禁止行为外，禁止下列行为：」
-/
def check_ee218804171f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ee218804171f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ee218804171f_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ee218804171f_14, and_assoc]
example : (check_ee218804171f_14 false false false false false false false false false false, check_ee218804171f_14 false false false false false false false false false true, check_ee218804171f_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第十五条　在饮用水水源一级保护区内，除第十三条、第十四条规定的禁止行为外，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水源的活动；
（三）设置垃圾、粪便和其他污染物堆放场所和处置场所；
（四）新建墓地、丢弃或者掩埋动物尸体；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除第十三条、第十四条规定的禁止行为外，禁止下列行为：」
-/
def check_ee218804171f_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee218804171f_15 (x1 x2 x3 x4 x5 : Bool) :
    check_ee218804171f_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee218804171f_15, and_assoc]
example : (check_ee218804171f_15 false false false false false, check_ee218804171f_15 false false false false true, check_ee218804171f_15 true false false false false) =
    (false, true, true) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第三十二条　违反本条例第十三条第（一）项、第（二）项、第十四条第（一）项、第十五条第（一）项规定行为之一的，由市人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。已建成的项目，由市、县（区）人民政府依法责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ee218804171f_32 := inBand 10000000 50000000
theorem rule_ee218804171f_32 (fen : Nat) :
    check_ee218804171f_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ee218804171f_32 9999999, check_ee218804171f_32 10000000, check_ee218804171f_32 50000000, check_ee218804171f_32 50000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第三十四条　违反本条例第十五条第（二）项规定，在饮用水水源一级保护区内从事网箱养殖或者组织旅游、垂钓或者其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_ee218804171f_34 := inBand 2000000 10000000
theorem rule_ee218804171f_34 (fen : Nat) :
    check_ee218804171f_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ee218804171f_34 1999999, check_ee218804171f_34 2000000, check_ee218804171f_34 10000000, check_ee218804171f_34 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
