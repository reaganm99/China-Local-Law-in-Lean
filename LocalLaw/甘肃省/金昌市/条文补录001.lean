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

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文
第二十六条　任何单位和个人都应当自觉维护乡村清洁，不得有下列行为：
（一）侵占、损坏或者擅自拆除、停运乡村环卫设施、生活污水处理设施等乡村清洁设施；
（二）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（三）随意丢弃、堆放、倾倒、掩埋废弃蔬菜；
（四）随意排放生活污水、厕所粪污、畜禽粪污；
（五）随意丢弃、掩埋畜禽尸体及染疫污染物；
（六）随意在公共区域堆放农家肥、秸秆、木柴等杂物；
（七）其他破坏乡村清洁的行为。
禁止行为 · 「任何单位和个人都应当自觉维护乡村清洁，不得有下列行为：」
-/
def check_5a0cacbf064b_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5a0cacbf064b_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5a0cacbf064b_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5a0cacbf064b_26, and_assoc]
example : (check_5a0cacbf064b_26 false false false false false false false, check_5a0cacbf064b_26 false false false false false false true, check_5a0cacbf064b_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第三十三条　市人民代表大会常务委员会法制工作机构应当在常务委员会会议第一次审议后的十日内，将法规草案及其起草、修改的说明等向社会公布，征求意见，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
各机关、组织和公民对法规案的意见或者建议，可以通过来函或者电子邮件等方式向常务委员会法制工作机构提出。常务委员会法制工作机构收到社会各界提出的修改建议后，连同分组审议中常务委员会组成人员和列席人员的发言记录及其他相关资料，一并移送市人民代表大会法制委员会，为法制委员会进行统一审议做好准备工作。
日数余量 · 「十日内」
-/
def check_a7ab5fc4ae73_33 := remaining .day 10
theorem rule_a7ab5fc4ae73_33 (used : Nat) :
    (∃ r : Int, check_a7ab5fc4ae73_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a7ab5fc4ae73_33 .day 9, check_a7ab5fc4ae73_33 .day 10, check_a7ab5fc4ae73_33 .day 11, check_a7ab5fc4ae73_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第四十九条　常务委员会法制工作机构负责拟订法规解释草案，由常务委员会主任会议决定提请常务委员会会议审议。法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。表决稿通过后，由常务委员会发布公告予以公布，并在公布之日起二十日内，由常务委员会法制工作机构报省人民代表大会常务委员会备案。
日数余量 · 「二十日内」
-/
def check_a7ab5fc4ae73_49 := remaining .day 20
theorem rule_a7ab5fc4ae73_49 (used : Nat) :
    (∃ r : Int, check_a7ab5fc4ae73_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a7ab5fc4ae73_49 .day 19, check_a7ab5fc4ae73_49 .day 20, check_a7ab5fc4ae73_49 .day 21, check_a7ab5fc4ae73_49 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第十五条　对违法养犬行为，任何单位和个人有权进行劝阻、举报和投诉。
城市管理部门应当设立并公布举报、投诉电话、信箱、电子邮箱，接到举报、投诉后应当登记，及时处理，并在五个工作日内将处理情况告知举报人、投诉人。
建立对举报人的保护和奖励机制。
工作日数余量 · 「五个工作日内」
-/
def check_2f4a81e183ee_15 := remaining .workday 5
theorem rule_2f4a81e183ee_15 (used : Nat) :
    (∃ r : Int, check_2f4a81e183ee_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2f4a81e183ee_15 .workday 4, check_2f4a81e183ee_15 .workday 5, check_2f4a81e183ee_15 .workday 6, check_2f4a81e183ee_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第二十一条　犬只饲养人、管理人的相关信息发生变更或者饲养的犬只死亡的，应当自变更或者死亡之日起十五日内，到原犬只登记部门办理变更登记或者注销手续。
日数余量 · 「自变更或者死亡之日起十五日内」
-/
def check_2f4a81e183ee_21 := remaining .day 15
theorem rule_2f4a81e183ee_21 (used : Nat) :
    (∃ r : Int, check_2f4a81e183ee_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2f4a81e183ee_21 .day 14, check_2f4a81e183ee_21 .day 15, check_2f4a81e183ee_21 .day 16, check_2f4a81e183ee_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第二十二条　犬只《动物免疫证》由农业农村部门统一印制发放，《养犬登记证》由城市管理部门统一印制发放。遗失或者损毁的，犬只饲养人、管理人应当在十五日内到原发证部门补办。
日数余量 · 「十五日内」
-/
def check_2f4a81e183ee_22 := remaining .day 15
theorem rule_2f4a81e183ee_22 (used : Nat) :
    (∃ r : Int, check_2f4a81e183ee_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2f4a81e183ee_22 .day 14, check_2f4a81e183ee_22 .day 15, check_2f4a81e183ee_22 .day 16, check_2f4a81e183ee_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第三十七条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）违反本条例第五条规定的，责令限期自行处置；逾期不处置的，处以每只五百元罚款，并没收犬只。
（二）违反本条例第十七条规定的，责令限期补办手续，逾期不补办的，对单位处以五百元以上一千元以下罚款，对个人处以二百元以上五百元以下罚款，并没收犬只。
（三）违反本条例第二十四条第四项规定的，没收犬只，吊销《养犬登记证》，处以三百元罚款。
（四）违反本条例第二十四条第五项规定的，给予警告；警告后拒不改正的，处以一百元以上三百元以下罚款。
（五）违反本条例第二十五条第二项、第六项和第二十六条第一款规定的，责令改正；拒不改正的，处以二百元罚款。
（六）违反本条例第三十二条规定的，责令限期改正；逾期不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2f4a81e183ee_37 := inBand 20000 50000
theorem rule_2f4a81e183ee_37 (fen : Nat) :
    check_2f4a81e183ee_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2f4a81e183ee_37 19999, check_2f4a81e183ee_37 20000, check_2f4a81e183ee_37 50000, check_2f4a81e183ee_37 50001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第四十五条　违反本条例第十五条第一款、第二款规定的，由县（区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_70b5883bd33c_45 := inBand 5000 20000
theorem rule_70b5883bd33c_45 (fen : Nat) :
    check_70b5883bd33c_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_70b5883bd33c_45 4999, check_70b5883bd33c_45 5000, check_70b5883bd33c_45 20000, check_70b5883bd33c_45 20001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第四十八条　违反本条例第二十二条第一款、第三款规定的，由县（区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_70b5883bd33c_48 := inBand 100000 300000
theorem rule_70b5883bd33c_48 (fen : Nat) :
    check_70b5883bd33c_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_70b5883bd33c_48 99999, check_70b5883bd33c_48 100000, check_70b5883bd33c_48 300000, check_70b5883bd33c_48 300001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第四十九条　违反本条例第二十七条第二款规定的，由县（区）人民政府市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第二十七条第三款规定的，由县（区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，对个人处二百元以上一千元以下罚款，对单位处三千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_70b5883bd33c_49 := inBand 100000 500000
theorem rule_70b5883bd33c_49 (fen : Nat) :
    check_70b5883bd33c_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_70b5883bd33c_49 99999, check_70b5883bd33c_49 100000, check_70b5883bd33c_49 500000, check_70b5883bd33c_49 500001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第五十条　违反本条例第三十条第一款规定的，由县（区）人民政府市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_70b5883bd33c_50 := inBand 1000000 10000000
theorem rule_70b5883bd33c_50 (fen : Nat) :
    check_70b5883bd33c_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_70b5883bd33c_50 999999, check_70b5883bd33c_50 1000000, check_70b5883bd33c_50 10000000, check_70b5883bd33c_50 10000001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第五十一条　违反本条例第四十条第一款、第二款规定的，由县（区）人民政府市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
违反本条例第四十条第三款规定的，由县（区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_70b5883bd33c_51 := inBand 10000 100000
theorem rule_70b5883bd33c_51 (fen : Nat) :
    check_70b5883bd33c_51 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_70b5883bd33c_51 9999, check_70b5883bd33c_51 10000, check_70b5883bd33c_51 100000, check_70b5883bd33c_51 100001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第五十二条　违反本条例第四十一条规定的，由县（区）人民政府市容环境卫生行政主管部门责令限期改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_70b5883bd33c_52 := inBand 100000 500000
theorem rule_70b5883bd33c_52 (fen : Nat) :
    check_70b5883bd33c_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_70b5883bd33c_52 99999, check_70b5883bd33c_52 100000, check_70b5883bd33c_52 500000, check_70b5883bd33c_52 500001) =
    (false, true, true, false) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第五十六条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_70b5883bd33c_56 := reached 20220501
theorem rule_70b5883bd33c_56 (d : Nat) (h : check_70b5883bd33c_56 d) (later : Nat) (le : d ≤ later) :
    check_70b5883bd33c_56 later := reached_later h le
example : ¬ check_70b5883bd33c_56 20220430 ∧ check_70b5883bd33c_56 20220501 := by
  unfold check_70b5883bd33c_56 reached
  decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文
第三十三条　违反本条例第十五条规定，生活垃圾分类投放管理责任人未按照要求合理配置、清洁维护生活垃圾收集容器的，由县（区）人民政府城市市容和环境卫生主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_640436e9e365_33 := inBand 100000 1000000
theorem rule_640436e9e365_33 (fen : Nat) :
    check_640436e9e365_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_640436e9e365_33 99999, check_640436e9e365_33 100000, check_640436e9e365_33 1000000, check_640436e9e365_33 1000001) =
    (false, true, true, false) := by decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文
第三十四条　违反本条例第十六条第二款规定，未在指定地点分类投放生活垃圾的，由县（区）人民政府城市市容和环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_640436e9e365_34 := inBand 5000000 50000000
theorem rule_640436e9e365_34 (fen : Nat) :
    check_640436e9e365_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_640436e9e365_34 4999999, check_640436e9e365_34 5000000, check_640436e9e365_34 50000000, check_640436e9e365_34 50000001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第十五条　禁止下列损害市政道路、桥涵设施的行为：
（一）在道路、桥涵保护范围内倾倒垃圾；
（二）在道路和桥涵上冲洗车辆、焚烧杂物、倾倒污水、晾晒碾打农作物；
（三）在非指定的道路和桥涵上试刹车；
（四）机动车和畜力车在铺装人行道路上非指定区域行驶、停放或者碾压路缘石；
（五）在道路、桥涵保护范围内取土、取石、采砂、爆破、打井和存放易燃、易爆、有毒有害等违禁物品；
（六）其他损害道路、桥涵设施的行为。
禁止行为 · 「禁止下列损害市政道路、桥涵设施的行为：」
-/
def check_cf855e6c3864_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf855e6c3864_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf855e6c3864_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf855e6c3864_15, and_assoc]
example : (check_cf855e6c3864_15 false false false false false false, check_cf855e6c3864_15 false false false false false true, check_cf855e6c3864_15 true false false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第十六条　未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：
（一）履带车、铁轮车或者超重、超高、超长车辆在道路、桥涵上行驶；
（二）在道路、桥涵上设置广告标牌，牵引、吊装作业；
（三）在道路、桥涵及其保护范围内修筑建筑物（构筑物）；
（四）在桥涵上架设管线、高压电线等；
（五）其他禁止行为。
禁止行为 · 「未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：」
-/
def check_cf855e6c3864_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf855e6c3864_16 (x1 x2 x3 x4 x5 : Bool) :
    check_cf855e6c3864_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf855e6c3864_16, and_assoc]
example : (check_cf855e6c3864_16 false false false false false, check_cf855e6c3864_16 false false false false true, check_cf855e6c3864_16 true false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第二十条　禁止下列损害市政道路照明设施的行为：
（一）擅自在市政道路照明设施上悬挂物品、设置广告标牌、拉线接电；
（二）擅自迁移、拆卸、改动市政道路照明设施；
（三）依附市政道路照明设施搭建构筑物、堆放物料、牵引作业或搭设线路；
（四）盗窃、损坏市政道路照明设施及附属设备；
（五）其他损害市政道路照明设施的行为。
禁止行为 · 「禁止下列损害市政道路照明设施的行为：」
-/
def check_cf855e6c3864_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf855e6c3864_20 (x1 x2 x3 x4 x5 : Bool) :
    check_cf855e6c3864_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf855e6c3864_20, and_assoc]
example : (check_cf855e6c3864_20 false false false false false, check_cf855e6c3864_20 false false false false true, check_cf855e6c3864_20 true false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第二十三条　禁止下列损害市政供水设施的行为：
（一）在供水设施保护范围内取土、取石、采砂、爆破、堆放物料、存放易燃易爆等违禁物品；
（二）向供水设施中排放雨水、污水、工业废液和易燃易爆残液或者倾倒垃圾和其他杂物；
（三）盗窃、损坏供水设施的管道、检查井、井盖（圈）、阀门、水表等；
（四）其他污染水质或者危害供水设施安全的活动。
禁止行为 · 「禁止下列损害市政供水设施的行为：」
-/
def check_cf855e6c3864_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cf855e6c3864_23 (x1 x2 x3 x4 : Bool) :
    check_cf855e6c3864_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cf855e6c3864_23, and_assoc]
example : (check_cf855e6c3864_23 false false false false, check_cf855e6c3864_23 false false false true, check_cf855e6c3864_23 true false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第二十四条　未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：
（一）启、闭供水管道的井盖、阀门；
（二）改装、拆除、迁移、连接供水管道及其附属设施；
（三）在供水管道、市政消火栓上取水；
（四）在供水设施保护范围内开挖、敷设管线、修筑建筑物（构筑物）；
（五）其他禁止行为。
禁止行为 · 「未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：」
-/
def check_cf855e6c3864_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf855e6c3864_24 (x1 x2 x3 x4 x5 : Bool) :
    check_cf855e6c3864_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf855e6c3864_24, and_assoc]
example : (check_cf855e6c3864_24 false false false false false, check_cf855e6c3864_24 false false false false true, check_cf855e6c3864_24 true false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第二十六条　禁止下列损害市政排水、防洪设施的行为：
（一）拦渠筑坝，堵塞防洪管渠；
（二）向排水、防洪设施内倾倒垃圾或者排放不符合标准的污水和其他有害物质；
（三）在排水、防洪设施及其保护范围内取土、挖砂、破堤、填埋、堆物、垦植、打井和修筑建筑物（构筑物）；
（四）盗窃、毁坏排水井盖、井箅、阀门、管道；
（五）在排水管道内设闸堵水或安泵抽水；
（六）擅自连接、更改排（中）水管线；
（七）其他损害市政排水、防洪设施的行为。
禁止行为 · 「禁止下列损害市政排水、防洪设施的行为：」
-/
def check_cf855e6c3864_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cf855e6c3864_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cf855e6c3864_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cf855e6c3864_26, and_assoc]
example : (check_cf855e6c3864_26 false false false false false false false, check_cf855e6c3864_26 false false false false false false true, check_cf855e6c3864_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第三十条　禁止下列损害市政供热设施的行为：
（一）阻挠、影响供热单位检查、维修供热设施；
（二）在供热设施保护范围内取土、取石、采砂、爆破、堆放物料、存放易燃易爆等违禁物品；
（三）向供热管道的控制设施中排放雨水、污水、工业废液和易燃易爆残液或者倾倒垃圾和其他杂物；
（四）盗窃、损坏供热设施的管道、检查井、井盖（圈）、阀门、仪表等；
（五）其他损害市政供热设施的行为。
禁止行为 · 「禁止下列损害市政供热设施的行为：」
-/
def check_cf855e6c3864_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf855e6c3864_30 (x1 x2 x3 x4 x5 : Bool) :
    check_cf855e6c3864_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf855e6c3864_30, and_assoc]
example : (check_cf855e6c3864_30 false false false false false, check_cf855e6c3864_30 false false false false true, check_cf855e6c3864_30 true false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第三十一条　未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：
（一）启、闭供热阀门；
（二）改装、移动、拆除、连接供热设施；
（三）扩大供热面积；
（四）安装过水热、放水阀、管道泵，排放供热循环水；
（五）在供热设施保护范围内开挖、敷设管线、修筑建筑物（构筑物）；
（六）其他禁止行为。
禁止行为 · 「未经市政公用设施行政主管部门或者设施管理单位的批准，禁止下列行为：」
-/
def check_cf855e6c3864_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf855e6c3864_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf855e6c3864_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf855e6c3864_31, and_assoc]
example : (check_cf855e6c3864_31 false false false false false false, check_cf855e6c3864_31 false false false false false true, check_cf855e6c3864_31 true false false false false false) =
    (false, true, true) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十二条　违反本条例第十五条第（一）、（二）、（三）、（四）、（六）项，第二十条第（一）、（五）项，第二十三条第（四）项，第三十条第（一）、（五）项规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令改正，并对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款；情节严重的，对单位处五千元以上一万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cf855e6c3864_42 := inBand 20000 100000
theorem rule_cf855e6c3864_42 (fen : Nat) :
    check_cf855e6c3864_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cf855e6c3864_42 19999, check_cf855e6c3864_42 20000, check_cf855e6c3864_42 100000, check_cf855e6c3864_42 100001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十三条　违反本条例第十五条第（五）项，第二十条第（二）、（三）、（四）项，第二十三条第（一）、（二）、（三）项，第三十条第（二）、（三）、（四）项规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令改正，有违法所得的，没收违法所得，并对单位处一千元以上二万元以下罚款，对个人处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_cf855e6c3864_43 := inBand 100000 2000000
theorem rule_cf855e6c3864_43 (fen : Nat) :
    check_cf855e6c3864_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_cf855e6c3864_43 99999, check_cf855e6c3864_43 100000, check_cf855e6c3864_43 2000000, check_cf855e6c3864_43 2000001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十四条　违反本条例第十六条、第二十四条、第三十一条规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令停止违法行为，限期补办相应手续，并对单位处五千元以上一万元以下罚款，对个人处一千元以上五千元以下罚款；情节严重的，对单位处一万元以上二万元以下罚款，对个人处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cf855e6c3864_44 := inBand 100000 500000
theorem rule_cf855e6c3864_44 (fen : Nat) :
    check_cf855e6c3864_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cf855e6c3864_44 99999, check_cf855e6c3864_44 100000, check_cf855e6c3864_44 500000, check_cf855e6c3864_44 500001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十五条　违反本条例第十七条规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令改正，处以一千元以上五千元以下罚款；情节严重的，处以一万元以上两万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cf855e6c3864_45 := inBand 100000 500000
theorem rule_cf855e6c3864_45 (fen : Nat) :
    check_cf855e6c3864_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cf855e6c3864_45 99999, check_cf855e6c3864_45 100000, check_cf855e6c3864_45 500000, check_cf855e6c3864_45 500001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十六条　违反本条例第十八条规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令改正，处以五千元以上一万元以下罚款；情节严重的，处以一万元以上两万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_cf855e6c3864_46 := inBand 500000 1000000
theorem rule_cf855e6c3864_46 (fen : Nat) :
    check_cf855e6c3864_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cf855e6c3864_46 499999, check_cf855e6c3864_46 500000, check_cf855e6c3864_46 1000000, check_cf855e6c3864_46 1000001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十七条　违反本条例第二十六条规定的，由市政公用设施行政主管部门或者其委托的设施管理单位责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处10万元以上30万元以下罚款，对个人处2万元以上10万元以下罚款。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_cf855e6c3864_47 := inBand 10000000 30000000
theorem rule_cf855e6c3864_47 (fen : Nat) :
    check_cf855e6c3864_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_cf855e6c3864_47 9999999, check_cf855e6c3864_47 10000000, check_cf855e6c3864_47 30000000, check_cf855e6c3864_47 30000001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第五十三条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_cf855e6c3864_53 := reached 20181001
theorem rule_cf855e6c3864_53 (d : Nat) (h : check_cf855e6c3864_53 d) (later : Nat) (le : d ≤ later) :
    check_cf855e6c3864_53 later := reached_later h le
example : ¬ check_cf855e6c3864_53 20180930 ∧ check_cf855e6c3864_53 20181001 := by
  unfold check_cf855e6c3864_53 reached
  decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第十六条　县（区）住房和城乡建设主管部门应当在接到成立业主大会书面材料后三十日内，会同乡（镇）人民政府、街道办事处对材料进行审核，符合业主大会成立条件的，由乡（镇）人民政府、街道办事处代表担任筹备组组长。
日数余量 · 「三十日内」
-/
def check_376494846322_16 := remaining .day 30
theorem rule_376494846322_16 (used : Nat) :
    (∃ r : Int, check_376494846322_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_376494846322_16 .day 29, check_376494846322_16 .day 30, check_376494846322_16 .day 31, check_376494846322_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第十七条　筹备组组长应当于三十日内组织业主代表、建设单位、产权单位、乡（镇）人民政府、街道办事处、村（居）民委员会代表召开首次筹备组会议，成立筹备组。筹备组人数应当为五人以上单数，其中业主推选代表不得少于百分之五十。
筹备组应当在成立十五日内，将成员名单和工作职责以书面形式在物业管理区域内显著位置公示，公示时间不得少于十五日。
筹备组中的业主成员被提名为业主委员会委员候选人的，其筹备组成员资格即行终止，筹备组应当从符合条件的推选人员中依次递补。
日数余量 · 「三十日内」
-/
def check_376494846322_17 := remaining .day 30
theorem rule_376494846322_17 (used : Nat) :
    (∃ r : Int, check_376494846322_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_376494846322_17 .day 29, check_376494846322_17 .day 30, check_376494846322_17 .day 31, check_376494846322_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，向县（区）住房和城乡建设主管部门和乡（镇）人民政府、街道办事处备案。备案时应当提交下列资料：
（一）业主大会议事规则、管理规约；
（二）业主大会表决结果明细表、汇总表；
（三）业主大会会议决定；
（四）业主委员会委员和候补委员的姓名、职务、联系方式等基本情况。
报送资料齐全、符合法定条件的，县（区）住房和城乡建设主管部门、物业所在地的乡（镇）人民政府、街道办事处应当在五个工作日内予以备案。属于首次召开业主大会的，同时解散筹备组。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_376494846322_23 := remaining .day 30
theorem rule_376494846322_23 (used : Nat) :
    (∃ r : Int, check_376494846322_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_376494846322_23 .day 29, check_376494846322_23 .day 30, check_376494846322_23 .day 31, check_376494846322_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第三十条　已成立业主大会、选举产生业主委员会，并按照规定备案的，或者因物业管理区域调整、房屋灭失等其他客观原因致使物业管理委员会无法存续的，乡（镇）人民政府、街道办事处应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_376494846322_30 := remaining .day 30
theorem rule_376494846322_30 (used : Nat) :
    (∃ r : Int, check_376494846322_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_376494846322_30 .day 29, check_376494846322_30 .day 30, check_376494846322_30 .day 31, check_376494846322_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第三十五条　现场查验二十日前，建设单位应当向前期物业服务人移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）共用设施设备清单及其安装、使用和维护保养等技术资料；
（三）供水、供电、供气、供热、通信、有线电视等准许使用文件；
（四）物业质量保修文件和物业使用说明文件；
（五）承接查验所必需的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的详细清单并书面承诺补交的具体时限。
前期物业服务人应当在前期物业服务合同终止之日起十日内将上述资料移交给业主委员会或者物业管理委员会。
日数余量 · 「十日内」
-/
def check_376494846322_35 := remaining .day 10
theorem rule_376494846322_35 (used : Nat) :
    (∃ r : Int, check_376494846322_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_376494846322_35 .day 9, check_376494846322_35 .day 10, check_376494846322_35 .day 11, check_376494846322_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第六十六条　违反本条例第四十四条规定，物业服务人未按照要求公布相关信息的，由县（区）住房和城乡建设主管部门或者市场监管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_376494846322_66 := inBand 100000 500000
theorem rule_376494846322_66 (fen : Nat) :
    check_376494846322_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_376494846322_66 99999, check_376494846322_66 100000, check_376494846322_66 500000, check_376494846322_66 500001) =
    (false, true, true, false) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第六十七条　违反本条例第四十六条第四款规定，物业服务人通过断（控）水电气热或者限制业主及其车辆出入等方式催收物业服务费的，由县（区）住房和城乡建设主管部门责令立即改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_376494846322_67 := inBand 200000 500000
theorem rule_376494846322_67 (fen : Nat) :
    check_376494846322_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_376494846322_67 199999, check_376494846322_67 200000, check_376494846322_67 500000, check_376494846322_67 500001) =
    (false, true, true, false) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第六十八条　违反本条例相关规定，不移交有关资料的，由县（区）住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，予以通报，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_376494846322_68 := inBand 1000000 10000000
theorem rule_376494846322_68 (fen : Nat) :
    check_376494846322_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_376494846322_68 999999, check_376494846322_68 1000000, check_376494846322_68 10000000, check_376494846322_68 10000001) =
    (false, true, true, false) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第六十九条　违反本条例第五十八条第一款第四项规定，擅自变动房屋建筑主体和承重结构的，由县（区）住房和城乡建设主管部门责令立即改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_376494846322_69 := inBand 5000000 10000000
theorem rule_376494846322_69 (fen : Nat) :
    check_376494846322_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_376494846322_69 4999999, check_376494846322_69 5000000, check_376494846322_69 10000000, check_376494846322_69 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
