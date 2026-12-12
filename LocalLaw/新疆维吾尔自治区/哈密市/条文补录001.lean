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

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第九条　任何单位和个人对违法养犬行为有权进行劝阻、举报和投诉。
负有养犬监督管理职责的部门应当公布举报、投诉电话、信箱、电子邮箱，接到举报、投诉后应当登记，及时处理，并在十个工作日内将处理情况告知举报人、投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_057c25c95265_9 := remaining .workday 10
theorem rule_057c25c95265_9 (used : Nat) :
    (∃ r : Int, check_057c25c95265_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_057c25c95265_9 .workday 9, check_057c25c95265_9 .workday 10, check_057c25c95265_9 .workday 11, check_057c25c95265_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第十七条　个人养犬应当符合下列条件：
（一）具有本市常住户口或者居住本市的合法证明；
（二）具有完全民事行为能力；
（三）具有固定住所。
全部条件 · 「个人养犬应当符合下列条件：」
-/
def check_057c25c95265_17 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_057c25c95265_17 (x1 x2 x3 : Bool) :
    check_057c25c95265_17 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_057c25c95265_17, and_assoc]
example : (check_057c25c95265_17 true true true, check_057c25c95265_17 true true false, check_057c25c95265_17 false true true) =
    (true, false, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第十八条　单位养犬应当符合下列条件：
（一）单位具有合法主体资格；
（二）单位所在地位于写字楼、社区居民住宅小区以外；
（三）有实施护卫、守护财物等合理用途；
（四）有养犬管理制度和专门管理人员；
（五）有犬笼、犬舍或围墙等圈养设施。
全部条件 · 「单位养犬应当符合下列条件：」
-/
def check_057c25c95265_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_057c25c95265_18 (x1 x2 x3 x4 x5 : Bool) :
    check_057c25c95265_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_057c25c95265_18, and_assoc]
example : (check_057c25c95265_18 true true true true true, check_057c25c95265_18 true true true true false, check_057c25c95265_18 false true true true true) =
    (true, false, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第二十一条　区（县）公安机关自收到养犬登记材料之日起十个工作日内进行审核，符合养犬条件的，应当予以登记，核发养犬登记证、犬牌，并为犬只植入电子识别标识；不符合条件的，不予登记，并书面说明理由。
工作日数余量 · 「自收到养犬登记材料之日起十个工作日内」
-/
def check_057c25c95265_21 := remaining .workday 10
theorem rule_057c25c95265_21 (used : Nat) :
    (∃ r : Int, check_057c25c95265_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_057c25c95265_21 .workday 9, check_057c25c95265_21 .workday 10, check_057c25c95265_21 .workday 11, check_057c25c95265_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第二十四条　有下列情形之一的，养犬人应当持养犬登记证及相关材料到原登记机关办理相关手续：
（一）饲养的犬只出售或者赠与他人的，购买人或者受赠人应当自购买或者受赠之日起三十日内办理变更手续；
（二）饲养的犬只失踪、死亡的，应当自犬只失踪、死亡之日起三十日内办理注销手续；
（三）放弃所饲养犬只的，应当将犬只送交犬只收容场所，并办理注销手续；
（四）养犬登记证、电子识别标识毁损、遗失的，应当自损毁或者遗失之日起十五日内补办。
任一情形 · 「有下列情形之一的，养犬人应当持养犬登记证及相关材料到原登记机关办理相关手续：」
-/
def check_057c25c95265_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_057c25c95265_24 (x1 x2 x3 x4 : Bool) :
    check_057c25c95265_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_057c25c95265_24, and_assoc]
example : (check_057c25c95265_24 false false false false, check_057c25c95265_24 false false false true, check_057c25c95265_24 true false false false) =
    (false, true, true) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第四十四条　违反本条例第十三条规定的，由城市管理执法部门责令改正，拒不改正的，处一千元以上三千元以下罚款，并将犬只送至收容场所。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_057c25c95265_44 := inBand 100000 300000
theorem rule_057c25c95265_44 (fen : Nat) :
    check_057c25c95265_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_057c25c95265_44 99999, check_057c25c95265_44 100000, check_057c25c95265_44 300000, check_057c25c95265_44 300001) =
    (false, true, true, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第四十五条　违反本条例第十四条第二款规定的，由动物卫生监督机构责令改正，拒不改正的，由动物卫生监督机构依法代作处理，所需费用由违法行为人承担，可以处五百元以上一千元以下罚款。 
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_057c25c95265_45 := inBand 50000 100000
theorem rule_057c25c95265_45 (fen : Nat) :
    check_057c25c95265_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_057c25c95265_45 49999, check_057c25c95265_45 50000, check_057c25c95265_45 100000, check_057c25c95265_45 100001) =
    (false, true, true, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第四十七条　违反本条例第二十九第一、二、三、四、五、六、八项，第三十条第一款规定的，由城市管理执法部门处二百元以上五百元以下罚款。
违反本条例第二十九条第七项规定的，由城市管理执法部门责令改正，拒不改正的，处一百元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_057c25c95265_47 := inBand 20000 50000
theorem rule_057c25c95265_47 (fen : Nat) :
    check_057c25c95265_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_057c25c95265_47 19999, check_057c25c95265_47 20000, check_057c25c95265_47 50000, check_057c25c95265_47 50001) =
    (false, true, true, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第四十八条　违反本条例第三十五条规定的，由城市管理执法部门没收违法所得，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_057c25c95265_48 := inBand 100000 300000
theorem rule_057c25c95265_48 (fen : Nat) :
    check_057c25c95265_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_057c25c95265_48 99999, check_057c25c95265_48 100000, check_057c25c95265_48 300000, check_057c25c95265_48 300001) =
    (false, true, true, false) := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第五十一条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_057c25c95265_51 := reached 20200101
theorem rule_057c25c95265_51 (d : Nat) (h : check_057c25c95265_51 d) (later : Nat) (le : d ≤ later) :
    check_057c25c95265_51 later := reached_later h le
example : ¬ check_057c25c95265_51 20191231 ∧ check_057c25c95265_51 20200101 := by
  unfold check_057c25c95265_51 reached
  decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第三十条　市人民代表大会通过的地方性法规，常务委员会应当自通过之日起三十日内报请自治区人民代表大会常务委员会审查批准，经批准后由市人民代表大会常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_0e16491dc8bb_30 := remaining .day 30
theorem rule_0e16491dc8bb_30 (used : Nat) :
    (∃ r : Int, check_0e16491dc8bb_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e16491dc8bb_30 .day 29, check_0e16491dc8bb_30 .day 30, check_0e16491dc8bb_30 .day 31, check_0e16491dc8bb_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第四十六条　市人民代表大会及其常务委员会制定的地方性法规，有下列情形之一的，由常务委员会解释：
（一）需要进一步明确具体含义的；
（二）实施后出现新的情况，需要明确适用依据的。
任一情形 · 「市人民代表大会及其常务委员会制定的地方性法规，有下列情形之一的，由常务委员会解释：」
-/
def check_0e16491dc8bb_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0e16491dc8bb_46 (x1 x2 : Bool) :
    check_0e16491dc8bb_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0e16491dc8bb_46]
example : (check_0e16491dc8bb_46 false false, check_0e16491dc8bb_46 false true, check_0e16491dc8bb_46 true false) =
    (false, true, true) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第五十条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，自通过之日起三十日内报请自治区人民代表大会常务委员会审查批准，经批准后由常务委员会发布公告予以公布。
地方性法规解释自公布后三十日内，由常务委员会报自治区人民代表大会常务委员会备案。
日数余量 · 「自通过之日起三十日内」
-/
def check_0e16491dc8bb_50 := remaining .day 30
theorem rule_0e16491dc8bb_50 (used : Nat) :
    (∃ r : Int, check_0e16491dc8bb_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e16491dc8bb_50 .day 29, check_0e16491dc8bb_50 .day 30, check_0e16491dc8bb_50 .day 31, check_0e16491dc8bb_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第六十一条　市人民代表大会及其常务委员会制定和修改的地方性法规，由常务委员会在地方性法规公布后的三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_0e16491dc8bb_61 := remaining .day 30
theorem rule_0e16491dc8bb_61 (used : Nat) :
    (∃ r : Int, check_0e16491dc8bb_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e16491dc8bb_61 .day 29, check_0e16491dc8bb_61 .day 30, check_0e16491dc8bb_61 .day 31, check_0e16491dc8bb_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第三十六条　违反本条例第二十八条第一款第一项至五项规定的，由住房和城乡建设主管部门责令改正，对公民处二百元以下罚款，对法人或者其他组织处一千元以下罚款；属于经营活动的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6b3f4aedbbce_36 := inBand 1000000 3000000
theorem rule_6b3f4aedbbce_36 (fen : Nat) :
    check_6b3f4aedbbce_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6b3f4aedbbce_36 999999, check_6b3f4aedbbce_36 1000000, check_6b3f4aedbbce_36 3000000, check_6b3f4aedbbce_36 3000001) =
    (false, true, true, false) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第三十八条　违反本条例第三十三条第一项至四项规定的，由住房和城乡建设主管部门责令改正，处五千元以上三万元以下罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6b3f4aedbbce_38 := inBand 500000 3000000
theorem rule_6b3f4aedbbce_38 (fen : Nat) :
    check_6b3f4aedbbce_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6b3f4aedbbce_38 499999, check_6b3f4aedbbce_38 500000, check_6b3f4aedbbce_38 3000000, check_6b3f4aedbbce_38 3000001) =
    (false, true, true, false) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第三十九条　违反本条例第三十五条规定，未及时采取抢修措施恢复供热的，由住房和城乡建设主管部门责令改正，处三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_6b3f4aedbbce_39 := inBand 300000 1000000
theorem rule_6b3f4aedbbce_39 (fen : Nat) :
    check_6b3f4aedbbce_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_6b3f4aedbbce_39 299999, check_6b3f4aedbbce_39 300000, check_6b3f4aedbbce_39 1000000, check_6b3f4aedbbce_39 1000001) =
    (false, true, true, false) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第四十三条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_6b3f4aedbbce_43 := reached 20220601
theorem rule_6b3f4aedbbce_43 (d : Nat) (h : check_6b3f4aedbbce_43 d) (later : Nat) (le : d ≤ later) :
    check_6b3f4aedbbce_43 later := reached_later h le
example : ¬ check_6b3f4aedbbce_43 20220531 ∧ check_6b3f4aedbbce_43 20220601 := by
  unfold check_6b3f4aedbbce_43 reached
  decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文
第三十四条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_794d13e6434f_34 := reached 20230801
theorem rule_794d13e6434f_34 (d : Nat) (h : check_794d13e6434f_34 d) (later : Nat) (le : d ≤ later) :
    check_794d13e6434f_34 later := reached_later h le
example : ¬ check_794d13e6434f_34 20230731 ∧ check_794d13e6434f_34 20230801 := by
  unfold check_794d13e6434f_34 reached
  decide

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文
第十九条　违反本条例第十五条规定，在戈壁区域未按照划定的范围和路线开展旅游、赛事等活动的，由市、区（县）文体广旅主管部门责令改正，对个人处二百元以上二千元以下罚款；对单位处二万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5fe796f193c5_19 := inBand 20000 200000
theorem rule_5fe796f193c5_19 (fen : Nat) :
    check_5fe796f193c5_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5fe796f193c5_19 19999, check_5fe796f193c5_19 20000, check_5fe796f193c5_19 200000, check_5fe796f193c5_19 200001) =
    (false, true, true, false) := by decide

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文
第二十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_5fe796f193c5_22 := reached 20250301
theorem rule_5fe796f193c5_22 (d : Nat) (h : check_5fe796f193c5_22 d) (later : Nat) (le : d ≤ later) :
    check_5fe796f193c5_22 later := reached_later h le
example : ¬ check_5fe796f193c5_22 20250228 ∧ check_5fe796f193c5_22 20250301 := by
  unfold check_5fe796f193c5_22 reached
  decide

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文
第二十五条　违反本条例规定，有下列情形之一的，由城市管理执法部门责令改正，并按照下列规定予以处罚：
（一）随地便溺、吐痰，乱扔果皮、纸屑、烟蒂等废弃物的，处五十元罚款；
（二）在建（构）筑物、市政公用设施和树木上涂写、刻画或者违法张贴、悬挂商业性广告的，处二百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由城市管理执法部门责令改正，并按照下列规定予以处罚：」
-/
def check_6dfdd79723ff_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6dfdd79723ff_25 (x1 x2 : Bool) :
    check_6dfdd79723ff_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6dfdd79723ff_25]
example : (check_6dfdd79723ff_25 false false, check_6dfdd79723ff_25 false true, check_6dfdd79723ff_25 true false) =
    (false, true, true) := by decide

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文
第二十九条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_6dfdd79723ff_29 := reached 20201101
theorem rule_6dfdd79723ff_29 (d : Nat) (h : check_6dfdd79723ff_29 d) (later : Nat) (le : d ≤ later) :
    check_6dfdd79723ff_29 later := reached_later h le
example : ¬ check_6dfdd79723ff_29 20201031 ∧ check_6dfdd79723ff_29 20201101 := by
  unfold check_6dfdd79723ff_29 reached
  decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第十四条　市、区（县）人民政府应当加强冰川保护与监测，划定冰川保护范围。冰川保护范围内禁止实施下列行为：
（一）放牧、砍伐、狩猎或者养殖的；
（二）旅游、探险的；
（三）开矿、采石、挖砂、爆破或者采挖野生植物的；
（四）其他影响冰川的行为。
禁止行为 · 「冰川保护范围内禁止实施下列行为：」
-/
def check_e74a124d20f1_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e74a124d20f1_14 (x1 x2 x3 x4 : Bool) :
    check_e74a124d20f1_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e74a124d20f1_14, and_assoc]
example : (check_e74a124d20f1_14 false false false false, check_e74a124d20f1_14 false false false true, check_e74a124d20f1_14 true false false false) =
    (false, true, true) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第十八条　禁止实施下列行为：
（一）在河流、湖泊、水库设置排污口；
（二）向水体或者岸坡倾倒、抛撒、堆放、排放、掩埋工业废物、危险化学品、有毒有害废弃物、建筑垃圾、渣土、生活垃圾、动物尸体等；
（三）向水体丢弃农（兽）药、农（兽）药包装物或者清洗施药器械；
（四）在具有饮用水水源功能的水库，旅游、垂钓、游泳以及其他可能污染饮用水水体的活动；
（五）法律法规规定的其他可能污染水体的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_e74a124d20f1_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e74a124d20f1_18 (x1 x2 x3 x4 x5 : Bool) :
    check_e74a124d20f1_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e74a124d20f1_18, and_assoc]
example : (check_e74a124d20f1_18 false false false false false, check_e74a124d20f1_18 false false false false true, check_e74a124d20f1_18 true false false false false) =
    (false, true, true) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第二十三条　有下列情形之一的，由市人民政府对区（县）人民政府及有关部门主要负责人进行问责：
（一）未执行水资源保护法律、法规及规章的；
（二）未执行用水总量控制制度或者对地下水超采区治理履责不力的；
（三）对辖区内发生重大水污染事件或者其他涉及水资源保护的公共事件处置不力的；
（四）其他未履行水资源节约和保护职责或者履责不力的行为。
任一情形 · 「有下列情形之一的，由市人民政府对区（县）人民政府及有关部门主要负责人进行问责：」
-/
def check_e74a124d20f1_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e74a124d20f1_23 (x1 x2 x3 x4 : Bool) :
    check_e74a124d20f1_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e74a124d20f1_23, and_assoc]
example : (check_e74a124d20f1_23 false false false false, check_e74a124d20f1_23 false false false true, check_e74a124d20f1_23 true false false false) =
    (false, true, true) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第二十六条　直接从江河、湖泊或者地下取用水资源的单位和个人（以下简称取水单位和个人），应当依法办理取水许可。
申请取水或者新增取水项目有下列情形之一的，水行政部门不予批准：
（一）地下水开采达到或者超过年度取用水计划总量控制指标的；
（二）不符合国家产业政策或者列入国家产业结构调整指导目录中淘汰类的；
（三）不符合行业用水定额标准的；
（四）城市公共供水管网覆盖范围内能够满足用水需要的；
（五）法律、法规规定不予批准的其他情形。
任一情形 · 「申请取水或者新增取水项目有下列情形之一的，水行政部门不予批准：」
-/
def check_e74a124d20f1_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e74a124d20f1_26 (x1 x2 x3 x4 x5 : Bool) :
    check_e74a124d20f1_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e74a124d20f1_26, and_assoc]
example : (check_e74a124d20f1_26 false false false false false, check_e74a124d20f1_26 false false false false true, check_e74a124d20f1_26 true false false false false) =
    (false, true, true) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第四十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_e74a124d20f1_43 := reached 20200101
theorem rule_e74a124d20f1_43 (d : Nat) (h : check_e74a124d20f1_43 d) (later : Nat) (le : d ≤ later) :
    check_e74a124d20f1_43 later := reached_later h le
example : ¬ check_e74a124d20f1_43 20191231 ∧ check_e74a124d20f1_43 20200101 := by
  unfold check_e74a124d20f1_43 reached
  decide

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文
第十条　哈密市人民政府与吐鲁番市人民政府建立百里风区公路极端天气应急响应联动机制，有下列情形之一的，应当联合启动应急响应：
（一）哈密市、吐鲁番市气象主管机构所属气象台发布极端天气预警信号且预测影响范围跨两市行政区域；
（二）极端天气已经造成或者可能造成跨区域交通中断、基础设施损毁、重大人员伤亡；
（三）经哈密—吐鲁番百里风区公路极端天气防范应对联合指挥机构会商，认为需要启动应急响应联动机制的其他情形。
任一情形 · 「哈密市人民政府与吐鲁番市人民政府建立百里风区公路极端天气应急响应联动机制，有下列情形之一的，应当联合启动应急响应：」
-/
def check_e9ba955037ec_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e9ba955037ec_10 (x1 x2 x3 : Bool) :
    check_e9ba955037ec_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e9ba955037ec_10, and_assoc]
example : (check_e9ba955037ec_10 false false false, check_e9ba955037ec_10 false false true, check_e9ba955037ec_10 true false false) =
    (false, true, true) := by decide

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文
第十九条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_e9ba955037ec_19 := reached 20251201
theorem rule_e9ba955037ec_19 (d : Nat) (h : check_e9ba955037ec_19 d) (later : Nat) (le : d ≤ later) :
    check_e9ba955037ec_19 later := reached_later h le
example : ¬ check_e9ba955037ec_19 20251130 ∧ check_e9ba955037ec_19 20251201 := by
  unfold check_e9ba955037ec_19 reached
  decide

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文
第三十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_b0f68332bc60_33 := reached 20240301
theorem rule_b0f68332bc60_33 (d : Nat) (h : check_b0f68332bc60_33 d) (later : Nat) (le : d ≤ later) :
    check_b0f68332bc60_33 later := reached_later h le
example : ¬ check_b0f68332bc60_33 20240229 ∧ check_b0f68332bc60_33 20240301 := by
  unfold check_b0f68332bc60_33 reached
  decide

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文
第二十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_593cb5228a2f_23 := reached 20250101
theorem rule_593cb5228a2f_23 (d : Nat) (h : check_593cb5228a2f_23 d) (later : Nat) (le : d ≤ later) :
    check_593cb5228a2f_23 later := reached_later h le
example : ¬ check_593cb5228a2f_23 20241231 ∧ check_593cb5228a2f_23 20250101 := by
  unfold check_593cb5228a2f_23 reached
  decide

end LocalLaw.Supplement
