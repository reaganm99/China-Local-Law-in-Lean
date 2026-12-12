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

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文
第五十二条　市人民政府制定的规章应当在公布后三十日内报市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_2b25cd94db11_52 := remaining .day 30
theorem rule_2b25cd94db11_52 (used : Nat) :
    (∃ r : Int, check_2b25cd94db11_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2b25cd94db11_52 .day 29, check_2b25cd94db11_52 .day 30, check_2b25cd94db11_52 .day 31, check_2b25cd94db11_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文
第二十四条　养老机构违反本条例第十二条第二款规定，未将预收费存入规定账户的，由市、县（市、区）人民政府民政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5c7da169b3a0_24 := inBand 200000 1000000
theorem rule_5c7da169b3a0_24 (fen : Nat) :
    check_5c7da169b3a0_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5c7da169b3a0_24 199999, check_5c7da169b3a0_24 200000, check_5c7da169b3a0_24 1000000, check_5c7da169b3a0_24 1000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文
第三十条　违反本条例第二十四条规定，在农贸市场擅自设立活禽屠宰点、非法屠宰活禽的，由农业农村部门责令改正，没收违法所得，对市场开办者处五千元以上三万元以下罚款，对场内经营者处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e89975e9bbcb_30 := inBand 500000 3000000
theorem rule_e89975e9bbcb_30 (fen : Nat) :
    check_e89975e9bbcb_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e89975e9bbcb_30 499999, check_e89975e9bbcb_30 500000, check_e89975e9bbcb_30 3000000, check_e89975e9bbcb_30 3000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第十七条　有下列情形之一的，不得收取机动车停车费：
（一）停放时间不足十五分钟的；
（二）执行任务的军车、警车、消防车、救护车、救灾抢险车等特殊车辆；
（三）依据法律、法规及其他有关规定应当免收停车服务费的车辆。
任一情形 · 「有下列情形之一的，不得收取机动车停车费：」
-/
def check_fe72df39421f_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fe72df39421f_17 (x1 x2 x3 : Bool) :
    check_fe72df39421f_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fe72df39421f_17, and_assoc]
example : (check_fe72df39421f_17 false false false, check_fe72df39421f_17 false false true, check_fe72df39421f_17 true false false) =
    (false, true, true) := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第二十一条　违反本条例第十五条规定，未按照规定办理备案或者变更备案的，由城管执法部门责令限期改正；逾期不改正的，对个人处二百元以上五百元以下罚款，对单位处二千元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_fe72df39421f_21 := inBand 20000 50000
theorem rule_fe72df39421f_21 (fen : Nat) :
    check_fe72df39421f_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_fe72df39421f_21 19999, check_fe72df39421f_21 20000, check_fe72df39421f_21 50000, check_fe72df39421f_21 50001) =
    (false, true, true, false) := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第二十二条　违反本条例第二十条第一项规定，擅自将按照规划建成的独立、配建公共停车场停止使用或者改作他用的，由城管执法部门责令限期改正；逾期不改正的，情节较轻的，处五千元以上两万元以下罚款，情节较重的，处两万元以上五万元以下罚款；有违法所得的，没收违法所得。
违反本条例第二十条第二项规定，擅自施划道路停车泊位的，由公安机关交通管理部门责令限期改正；逾期不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_fe72df39421f_22 := inBand 500000 2000000
theorem rule_fe72df39421f_22 (fen : Nat) :
    check_fe72df39421f_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fe72df39421f_22 499999, check_fe72df39421f_22 500000, check_fe72df39421f_22 2000000, check_fe72df39421f_22 2000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_fe72df39421f_24 := reached 20250101
theorem rule_fe72df39421f_24 (d : Nat) (h : check_fe72df39421f_24 d) (later : Nat) (le : d ≤ later) :
    check_fe72df39421f_24 later := reached_later h le
example : ¬ check_fe72df39421f_24 20241231 ∧ check_fe72df39421f_24 20250101 := by
  unfold check_fe72df39421f_24 reached
  decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文
第三十六条　投放人违反本条例第十七条规定，未将生活垃圾投放至指定的收集容器或者收集场所的，由城管执法部门责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五万元以上三十万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b6a3b6533ec8_36 := inBand 5000 20000
theorem rule_b6a3b6533ec8_36 (fen : Nat) :
    check_b6a3b6533ec8_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b6a3b6533ec8_36 4999, check_b6a3b6533ec8_36 5000, check_b6a3b6533ec8_36 20000, check_b6a3b6533ec8_36 20001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文
第三十八条　生活垃圾收集单位、运输单位、处理单位违反本条例第二十一条、第二十二条规定，有下列情形之一的，由城管执法部门责令限期改正；逾期不改正的，按照下列规定处罚：
（一）收集单位、运输单位、处理单位未在管理台账中，如实记录生活垃圾来源、类别、数量等情况的，处五千元以上五万元以下罚款；
（二）运输单位在生活垃圾运输过程中丢弃、遗撒生活垃圾或者滴漏污水的，处五万元以上三十万元以下罚款；
（三）运输单位、处理单位将已分类的生活垃圾混合运输或者混合处理的，处五万元以上三十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b6a3b6533ec8_38 := inBand 500000 5000000
theorem rule_b6a3b6533ec8_38 (fen : Nat) :
    check_b6a3b6533ec8_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b6a3b6533ec8_38 499999, check_b6a3b6533ec8_38 500000, check_b6a3b6533ec8_38 5000000, check_b6a3b6533ec8_38 5000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第十六条　禁止下列影响市容环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱倒污水，乱扔烟蒂、果皮、纸屑、塑料袋、宣传单等废弃物；
（三）在江边、渠道保护范围内清洗车辆和衣物、拖把等物品；
（四）影响市容环境卫生的其他行为。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_7a4e2b8569ae_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a4e2b8569ae_16 (x1 x2 x3 x4 : Bool) :
    check_7a4e2b8569ae_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a4e2b8569ae_16, and_assoc]
example : (check_7a4e2b8569ae_16 false false false false, check_7a4e2b8569ae_16 false false false true, check_7a4e2b8569ae_16 true false false false) =
    (false, true, true) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第三十六条　查处在建的违法建（构）筑物，应当自发现之日起二十个工作日内作出行政处理决定；案情特别重大或者复杂的，经本部门主要负责人批准，可以延长二十个工作日。
对已经建成的违法建（构）筑物，应当自发现之日起四十五个工作日内作出行政处理决定；案情特别重大或者复杂的，经本部门主要负责人批准，可以延长四十五个工作日。
需要进行鉴定或者检测的，鉴定和检测的期间不计入查处期限。
工作日数余量 · 「自发现之日起二十个工作日内」
-/
def check_7a4e2b8569ae_36 := remaining .workday 20
theorem rule_7a4e2b8569ae_36 (used : Nat) :
    (∃ r : Int, check_7a4e2b8569ae_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_7a4e2b8569ae_36 .workday 19, check_7a4e2b8569ae_36 .workday 20, check_7a4e2b8569ae_36 .workday 21, check_7a4e2b8569ae_36 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第三十九条　禁止在城市供排水设施及其保护范围内实施下列行为：
（一）将污水排入雨水管网，或者混接雨水和污水管网；
（二）未采取隔油、滤渣等处理措施，直接排放污水、废水和倾倒杂物；
（三）倾倒垃圾、渣土、泥浆、砂浆、混凝土浆等易堵塞物；
（四）擅自安装管线或者其他设施；
（五）擅自挖沟、采石、取土、堆物或者修筑建（构）筑物；
（六）排放有毒、有害、易燃、易爆等物质；
（七）损害城市供排水设施的其他行为。
禁止行为 · 「禁止在城市供排水设施及其保护范围内实施下列行为：」
-/
def check_7a4e2b8569ae_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7a4e2b8569ae_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7a4e2b8569ae_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7a4e2b8569ae_39, and_assoc]
example : (check_7a4e2b8569ae_39 false false false false false false false, check_7a4e2b8569ae_39 false false false false false false true, check_7a4e2b8569ae_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第五十五条　禁止下列影响城市道路交通安全的行为：
（一）在机动车道内从事乞讨、兜售物品、散发宣传品等行为；
（二）翻越道路隔离栏；
（三）从车辆内向外抛掷物品；
（四）占用道路从事材料加工、货物装卸、堆放物料等作业；
（五）擅自设置道路出入口，在人行道和车行道之间搭建上下桥；
（六）占用道路维修、清洗车辆；
（七）设置地桩、地锁等障碍物影响通行和阻碍车辆停放；
（八）遮挡、移动、占用、损毁交通信号灯、交通标志、交通标线、隔离栏等交通安全设施；
（九）影响城市道路交通安全的其他行为。
禁止行为 · 「禁止下列影响城市道路交通安全的行为：」
-/
def check_7a4e2b8569ae_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7a4e2b8569ae_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7a4e2b8569ae_55 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7a4e2b8569ae_55, and_assoc]
example : (check_7a4e2b8569ae_55 false false false false false false false false false, check_7a4e2b8569ae_55 false false false false false false false false true, check_7a4e2b8569ae_55 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第六十八条　违反本条例第十三条规定情形之一，影响城市照明设施正常运行的，由城市管理综合行政执法部门责令限期改正；逾期不改正的，对个人处二百元以上一千元以下的罚款，对单位处一千元以上三万元以下的罚款；造成损失的，依法赔偿。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_7a4e2b8569ae_68 := inBand 20000 100000
theorem rule_7a4e2b8569ae_68 (fen : Nat) :
    check_7a4e2b8569ae_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7a4e2b8569ae_68 19999, check_7a4e2b8569ae_68 20000, check_7a4e2b8569ae_68 100000, check_7a4e2b8569ae_68 100001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第六十九条　违反本条例第十八条第二款规定，将餐厨垃圾交给无资质的回收单位处置的，由城市管理综合行政执法部门对个人处二百元以下的罚款，对单位处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_7a4e2b8569ae_69 := inBand 500000 5000000
theorem rule_7a4e2b8569ae_69 (fen : Nat) :
    check_7a4e2b8569ae_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7a4e2b8569ae_69 499999, check_7a4e2b8569ae_69 500000, check_7a4e2b8569ae_69 5000000, check_7a4e2b8569ae_69 5000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第七十条　违反本条例第二十六条第二款规定，在建（构）筑物临街面安装外置式防护栏（网）的，由城市管理综合行政执法部门责令限期改正；逾期不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_7a4e2b8569ae_70 := inBand 5000 20000
theorem rule_7a4e2b8569ae_70 (fen : Nat) :
    check_7a4e2b8569ae_70 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7a4e2b8569ae_70 4999, check_7a4e2b8569ae_70 5000, check_7a4e2b8569ae_70 20000, check_7a4e2b8569ae_70 20001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第七十一条　违反本条例第三十三条第六款规定，供水、供电、供气等公用企业向在建违法建设提供服务的，由城市管理综合行政执法部门责令改正，可处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_7a4e2b8569ae_71 := inBand 500000 2000000
theorem rule_7a4e2b8569ae_71 (fen : Nat) :
    check_7a4e2b8569ae_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7a4e2b8569ae_71 499999, check_7a4e2b8569ae_71 500000, check_7a4e2b8569ae_71 2000000, check_7a4e2b8569ae_71 2000001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第七十三条　违反本条例第五十二条规定情形之一，未按照规定提供服务的，由出租汽车行政主管部门责令改正，可处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_7a4e2b8569ae_73 := inBand 20000 200000
theorem rule_7a4e2b8569ae_73 (fen : Nat) :
    check_7a4e2b8569ae_73 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7a4e2b8569ae_73 19999, check_7a4e2b8569ae_73 20000, check_7a4e2b8569ae_73 200000, check_7a4e2b8569ae_73 200001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第七十四条　违反本条例第五十五条规定情形之一，实施影响城市道路交通安全行为的，由公安机关交通管理部门处警告或者五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_7a4e2b8569ae_74 := inBand 5000 20000
theorem rule_7a4e2b8569ae_74 (fen : Nat) :
    check_7a4e2b8569ae_74 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7a4e2b8569ae_74 4999, check_7a4e2b8569ae_74 5000, check_7a4e2b8569ae_74 20000, check_7a4e2b8569ae_74 20001) =
    (false, true, true, false) := by decide

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文
第三十四条　在饮用水水源一级保护区游泳、垂钓的，由生态环境部门责令改正，可处二百元以上五百元以下罚款。
在景观河道、湖泊内游泳、垂钓的，由城市管理综合行政执法部门责令改正，可处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_5414b83900be_34 := inBand 20000 50000
theorem rule_5414b83900be_34 (fen : Nat) :
    check_5414b83900be_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5414b83900be_34 19999, check_5414b83900be_34 20000, check_5414b83900be_34 50000, check_5414b83900be_34 50001) =
    (false, true, true, false) := by decide

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文
第三十五条　在禁止吸烟的公共场所吸烟的，按照《四川省公共场所卫生管理办法》第二十二条规定，由相关部门责令改正，并处五十元以上二百元以下罚款。
禁止吸烟公共场所管理单位未设置禁止吸烟标识的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
禁止吸烟公共场所管理单位对吸烟行为未予以劝阻，或者未向有关部门报告的，予以警告，并处一千元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_5414b83900be_35 := inBand 5000 20000
theorem rule_5414b83900be_35 (fen : Nat) :
    check_5414b83900be_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5414b83900be_35 4999, check_5414b83900be_35 5000, check_5414b83900be_35 20000, check_5414b83900be_35 20001) =
    (false, true, true, false) := by decide

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文
第三十六条　携带犬只进行户外活动未牵引的，由城市管理综合行政执法部门责令改正；拒不改正的，处一百元以上五百元以下罚款。
携带犬只进行户外活动未及时清理犬只粪便的，由城市管理综合行政执法部门责令清除；拒不清除的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_5414b83900be_36 := inBand 10000 50000
theorem rule_5414b83900be_36 (fen : Nat) :
    check_5414b83900be_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5414b83900be_36 9999, check_5414b83900be_36 10000, check_5414b83900be_36 50000, check_5414b83900be_36 50001) =
    (false, true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第十二条　业主大会筹备组需要查询建筑物面积清册、核实业主身份和联系电话等事项，由街道办事处（乡镇人民政府）出具相应衔接函件，不动产登记、住房城乡建设等有关部门和通信、供水、供电、供气等专业经营单位应当依法予以协助，并在接到函件之日起五个工作日内提供相关资料。
筹备组及成员不得将业主、物业使用人的相关资料用于与筹备无关的活动。
工作日数余量 · 「五个工作日内」
-/
def check_8fcc0df56b5b_12 := remaining .workday 5
theorem rule_8fcc0df56b5b_12 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8fcc0df56b5b_12 .workday 4, check_8fcc0df56b5b_12 .workday 5, check_8fcc0df56b5b_12 .workday 6, check_8fcc0df56b5b_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第十五条　业主委员会组织业主大会会议，应当在会议公告发布三十日前将会议方案报告物业所在地街道办事处（乡镇人民政府），并接受指导和监督。
业主表决应当采取实名制，具有真实性和可追溯性。鼓励业主通过全市统一的物业管理信息平台表决。
业主表决结果应当依法公示。业主认为表决情况及统计结果存在弄虚作假等情形的，可以持相关材料和业主身份证明，向业主委员会或者物业所在地街道办事处（乡镇人民政府）书面申请核实。业主委员会或者街道办事处（乡镇人民政府）应当自收到申请之日起三十日内进行核实，根据核实情况作出处理决定，并及时向申请人反馈。属于本条例第十四条第二款规定情形的，业主可以持相关材料和业主身份证明，向物业所在地县（市、区）住房城乡建设主管部门书面申请核实处理。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_8fcc0df56b5b_15 := remaining .day 30
theorem rule_8fcc0df56b5b_15 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fcc0df56b5b_15 .day 29, check_8fcc0df56b5b_15 .day 30, check_8fcc0df56b5b_15 .day 31, check_8fcc0df56b5b_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第十九条　一个物业服务区域开设一个业主共有资金账户。业主委员会、物业服务人不得以个人名义开设业主共有资金账户，业主共有资金不得存入私人账户。
未成立业主委员会的，物业服务人应当在本条例施行后三十日内开设专门账户，存入代收的业主共有资金。成立业主委员会的，业主委员会应当按照规定开设业主共有资金账户。物业服务人在业主共有资金账户开设后十五日内，应当将代收的业主共有资金转入业主共有资金账户，并移交资金账目明细及相关资料。
物业服务人开设的业主共有资金专门账户、业主委员会开设的业主共有资金账户应当接入全市统一的物业管理信息平台，为业主查询共有资金收支情况提供便利，接受住房城乡建设主管部门、街道办事处（乡镇人民政府）指导监督。
日数余量 · 「三十日内」
-/
def check_8fcc0df56b5b_19 := remaining .day 30
theorem rule_8fcc0df56b5b_19 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fcc0df56b5b_19 .day 29, check_8fcc0df56b5b_19 .day 30, check_8fcc0df56b5b_19 .day 31, check_8fcc0df56b5b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第二十二条　物业服务区域内有下列情形之一的，经专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当依法组织成立物业管理委员会：
（一）符合召开首次业主大会会议情形的，经物业所在地街道办事处（乡镇人民政府）指导后仍不能成立业主大会的；
（二）业主委员会任期届满，经组织换届仍不能产生新一届业主委员会的；
（三）其他不能依法选举产生业主委员会的情形。
物业管理委员会组成人员为七人至十五人的单数，一般由街道办事处（乡镇人民政府）、居（村）民委员会、辖区公安派出所和业主代表组成。物业管理委员会中的业主代表不少于成员总数的二分之一。物业管理委员会主任由街道办事处（乡镇人民政府）指派人员担任。业主代表由街道办事处（乡镇人民政府）根据业主自荐或者推荐确定，并在物业服务区域显著位置公示。
街道办事处（乡镇人民政府）应当将物业管理委员会成立情况向全体业主公示，物业管理委员会自公示之日起成立。自成立之日起三十日内，街道办事处（乡镇人民政府）应当书面告知物业所在地县（市、区）住房城乡建设主管部门。
物业管理委员会可以持街道办事处（乡镇人民政府）出具的成立证明，向公安机关申请刻制物业管理委员会专用印章，并开设基本存款账户。
日数余量 · 「自成立之日起三十日内」
-/
def check_8fcc0df56b5b_22 := remaining .day 30
theorem rule_8fcc0df56b5b_22 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fcc0df56b5b_22 .day 29, check_8fcc0df56b5b_22 .day 30, check_8fcc0df56b5b_22 .day 31, check_8fcc0df56b5b_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第二十四条　建设单位应当依法选聘前期物业服务人，并将临时管理规约、前期物业服务合同以及物业服务区域划分意见书作为商品房买卖合同的附件书面告知买受人。
建设单位应当在确定前期物业服务人之日起三十日内，将临时管理规约、前期物业服务合同向物业所在地县（市、区）住房城乡建设主管部门备案，并向其抄报物业服务人拟派驻物业服务项目负责人名册。
日数余量 · 「三十日内」
-/
def check_8fcc0df56b5b_24 := remaining .day 30
theorem rule_8fcc0df56b5b_24 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fcc0df56b5b_24 .day 29, check_8fcc0df56b5b_24 .day 30, check_8fcc0df56b5b_24 .day 31, check_8fcc0df56b5b_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第二十六条　物业服务人应当按照物业服务合同约定配备服务力量，向物业服务区域派驻物业服务项目负责人和其他必要的从业人员。
物业服务人应当自物业服务合同签订之日起三十日内，将物业服务合同、营业执照、拟派驻物业服务项目负责人名册报送物业所在地县（市、区）住房城乡建设主管部门备案；以上事项发生变更的，物业服务人应当在变更之日起三十日内报送备案机关。
备案机关办理备案后，应当在五个工作日内将上述事项抄送街道办事处（乡镇人民政府）。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_8fcc0df56b5b_26 := remaining .day 30
theorem rule_8fcc0df56b5b_26 (used : Nat) :
    (∃ r : Int, check_8fcc0df56b5b_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fcc0df56b5b_26 .day 29, check_8fcc0df56b5b_26 .day 30, check_8fcc0df56b5b_26 .day 31, check_8fcc0df56b5b_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第四十五条　建设单位违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反本条例第二十四条第二款规定，未办理临时管理规约、前期物业服务合同备案的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门处三万元以上十万元以下罚款。
（二）违反本条例第四十一条第二款的规定，建设单位擅自处分属于业主共有的公共绿地、公共场所、共用设施设备、物业服务用房的，由县（市、区）城市管理执法部门处五万元以上二十万元以下罚款；给业主造成损失的，建设单位依法承担赔偿责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_8fcc0df56b5b_45 := inBand 3000000 10000000
theorem rule_8fcc0df56b5b_45 (fen : Nat) :
    check_8fcc0df56b5b_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8fcc0df56b5b_45 2999999, check_8fcc0df56b5b_45 3000000, check_8fcc0df56b5b_45 10000000, check_8fcc0df56b5b_45 10000001) =
    (false, true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第四十六条　物业服务人违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反本条例第十九条第二款规定，未按照规定开设专门账户或者未将业主共有资金存入专门账户的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门处二万元以上五万元以下罚款。有违法所得的，没收违法所得；给业主造成损失的，依法承担赔偿责任。
（二）违反本条例第十九条第三款规定，未将业主共有资金专门账户接入全市统一的物业管理信息平台的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门处二万元以上五万元以下罚款。
（三）违反本条例第二十条第一款规定，拒绝配合对业主共有资金进行审计的，由县（市、区）住房城乡建设主管部门责令限期改正；拒不改正的，由县（市、区）城市管理执法部门处一万元以上五万元以下罚款。
（四）违反本条例第三十条第一款规定，未通过全市统一的物业管理信息平台公示相关信息的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门处一万元以上三万元以下罚款。
（五）违反本条例第三十五条规定，未按照规定报告的，可以由县（市、区）城市管理执法部门处警告、通报批评或者二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8fcc0df56b5b_46 := inBand 1000000 5000000
theorem rule_8fcc0df56b5b_46 (fen : Nat) :
    check_8fcc0df56b5b_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8fcc0df56b5b_46 999999, check_8fcc0df56b5b_46 1000000, check_8fcc0df56b5b_46 5000000, check_8fcc0df56b5b_46 5000001) =
    (false, true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第四十七条　业主委员会违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反本条例第十九条第一款、第二款规定，未按照规定开设业主共有资金账户或者将业主共有资金存入私人账户的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门对直接责任人员处五千元以上二万元以下罚款；有违法所得的，没收违法所得；给业主造成损失的，依法承担赔偿责任。
（二）违反本条例第十九条第三款规定，未将业主共有资金账户接入全市统一的物业管理信息平台的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期未改正的，由县（市、区）城市管理执法部门对直接责任人员处三千元以上一万元以下罚款。
（三）违反本条例第二十条第一款规定，拒绝配合对业主共有资金进行审计的，由县（市、区）住房城乡建设主管部门责令限期改正；拒不改正的，由县（市、区）城市管理执法部门对直接责任人员处五千元以上二万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_8fcc0df56b5b_47 := inBand 300000 1000000
theorem rule_8fcc0df56b5b_47 (fen : Nat) :
    check_8fcc0df56b5b_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_8fcc0df56b5b_47 299999, check_8fcc0df56b5b_47 300000, check_8fcc0df56b5b_47 1000000, check_8fcc0df56b5b_47 1000001) =
    (false, true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第四十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_8fcc0df56b5b_48 := reached 20251001
theorem rule_8fcc0df56b5b_48 (d : Nat) (h : check_8fcc0df56b5b_48 d) (later : Nat) (le : d ≤ later) :
    check_8fcc0df56b5b_48 later := reached_later h le
example : ¬ check_8fcc0df56b5b_48 20250930 ∧ check_8fcc0df56b5b_48 20251001 := by
  unfold check_8fcc0df56b5b_48 reached
  decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文
第二十五条　观音湖保护范围内禁止实施下列行为：
（一）堆放、存贮固体废弃物和其他污染物；
（二）损坏或者擅自拆除护（围）栏、栈道、座椅、照明灯等市政公用设施；
（三）向水域排放油类、酸液、碱液或者剧毒废液；
（四）在水域清洗装贮过油类或者有毒污染物的车辆和容器；
（五）野炊，露天烟熏、烧烤食品，焚烧祭祀用品；
（六）法律法规禁止的其他行为。
禁止行为 · 「观音湖保护范围内禁止实施下列行为：」
-/
def check_9e0923b58264_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e0923b58264_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e0923b58264_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e0923b58264_25, and_assoc]
example : (check_9e0923b58264_25 false false false false false false, check_9e0923b58264_25 false false false false false true, check_9e0923b58264_25 true false false false false false) =
    (false, true, true) := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第三十三条　违反本条例第二十一条第六项规定，组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
个人在集中式饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8b097fe53623_33 := inBand 2000000 10000000
theorem rule_8b097fe53623_33 (fen : Nat) :
    check_8b097fe53623_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8b097fe53623_33 1999999, check_8b097fe53623_33 2000000, check_8b097fe53623_33 10000000, check_8b097fe53623_33 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
