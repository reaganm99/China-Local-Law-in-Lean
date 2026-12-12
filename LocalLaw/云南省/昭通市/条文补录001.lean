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

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文
第二十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_27e85ef42534_25 := reached 20240501
theorem rule_27e85ef42534_25 (d : Nat) (h : check_27e85ef42534_25 d) (later : Nat) (le : d ≤ later) :
    check_27e85ef42534_25 later := reached_later h le
example : ¬ check_27e85ef42534_25 20240430 ∧ check_27e85ef42534_25 20240501 := by
  unfold check_27e85ef42534_25 reached
  decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第四十七条　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和昭通人大网、市级主要媒体上刊载，以常务委员会公报上刊登的法规文本为标准文本。
地方性法规被修改的，应当公布新的法规文本；地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_c0867edde735_47 := remaining .day 30
theorem rule_c0867edde735_47 (used : Nat) :
    (∃ r : Int, check_c0867edde735_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c0867edde735_47 .day 29, check_c0867edde735_47 .day 30, check_c0867edde735_47 .day 31, check_c0867edde735_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文
第四十八条　常务委员会在法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_c0867edde735_48 := remaining .day 15
theorem rule_c0867edde735_48 (used : Nat) :
    (∃ r : Int, check_c0867edde735_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c0867edde735_48 .day 14, check_c0867edde735_48 .day 15, check_c0867edde735_48 .day 16, check_c0867edde735_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文
第十五条　在城市河道管理和保护范围内，禁止下列行为：
（一）在沿河树木、绿篱和护栏、杆线等公用设施上遮挡、覆盖或者晾晒物品；
（二）在禁止水域内游泳、垂钓；
（三）在河道内清洗生产用具、生活物品；
（四）在河道内清洗船舶、机动车；
（五）向河道内抛洒物品；
（六）在河道内放养畜禽；
（七）向河道内弃置畜禽尸体；
（八）未经批准，占用河道、覆盖河道、搭建建（构）筑物；
（九）向城市河道内倾倒渣土、垃圾，妨碍河道行洪的。
禁止行为 · 「在城市河道管理和保护范围内，禁止下列行为：」
-/
def check_92702e30a3cb_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_92702e30a3cb_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_92702e30a3cb_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_92702e30a3cb_15, and_assoc]
example : (check_92702e30a3cb_15 false false false false false false false false false, check_92702e30a3cb_15 false false false false false false false false true, check_92702e30a3cb_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文
第十九条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_92702e30a3cb_19 := reached 20200601
theorem rule_92702e30a3cb_19 (d : Nat) (h : check_92702e30a3cb_19 d) (later : Nat) (le : d ≤ later) :
    check_92702e30a3cb_19 later := reached_later h le
example : ¬ check_92702e30a3cb_19 20200531 ∧ check_92702e30a3cb_19 20200601 := by
  unfold check_92702e30a3cb_19 reached
  decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第十三条　禁止下列危害市政公用设施的行为：
（一）损坏城市道路，擅自拆除、移动市政公用设施，修筑道路出入口；
（二）损毁、移动窨井盖、路名牌等道路附属设施；
（三）污损公共客运交通设施；
（四）在专用地下管线处挖掘、钻探、打桩、堆压物品；
（五）擅自接用城市道路照明电源；
（六）危害市政公用设施的其他行为。
禁止行为 · 「禁止下列危害市政公用设施的行为：」
-/
def check_7e1e9b627027_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7e1e9b627027_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7e1e9b627027_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7e1e9b627027_13, and_assoc]
example : (check_7e1e9b627027_13 false false false false false false, check_7e1e9b627027_13 false false false false false true, check_7e1e9b627027_13 true false false false false false) =
    (false, true, true) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第二十一条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱贴广告，乱扔果皮、纸屑、烟头、饮料罐等废弃物；
（二）放任犬只、宠物在城市道路和其他公共场地排泄粪便；
（三）在露天场所、生活垃圾收集容器内焚烧树叶、秸秆、生活垃圾；
（四）倾倒建筑废弃物、渣土等垃圾。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_7e1e9b627027_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7e1e9b627027_21 (x1 x2 x3 x4 : Bool) :
    check_7e1e9b627027_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7e1e9b627027_21, and_assoc]
example : (check_7e1e9b627027_21 false false false false, check_7e1e9b627027_21 false false false true, check_7e1e9b627027_21 true false false false) =
    (false, true, true) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第二十三条　禁止下列破坏城市绿化的行为：
（一）穿行隔离绿化带、翻越园林围墙护栏，攀折花木、采摘果实；
（二）在公共绿地内或者树木旁搭架设棚、生火置炉，在树上拴绳挂物、架设管线；
（三）损坏草坪、绿篱、花坛或者损坏护树桩架等绿化设施；
（四）在公共绿地内倾倒废弃物、排放污水、堆置物品、挖坑取土、钻井取水、开垦种植；
（五）擅自砍伐、挖掘、损毁树木。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_7e1e9b627027_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7e1e9b627027_23 (x1 x2 x3 x4 x5 : Bool) :
    check_7e1e9b627027_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7e1e9b627027_23, and_assoc]
example : (check_7e1e9b627027_23 false false false false false, check_7e1e9b627027_23 false false false false true, check_7e1e9b627027_23 true false false false false) =
    (false, true, true) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第二十五条　禁止下列产生噪声污染的行为：
（一）从事营销宣传活动产生超标噪声；
（二）在公共场所开展健身等活动产生超标噪声；
（三）在室内进行严重影响周围居民生活的娱乐、健身等活动；
（四）除抢修、抢险等工程及特殊需要必须连续作业以外，
22时至次日7时进行产生噪声的施工、装修、加工等活动；
（五）中考、高考等重大社会活动期间，产生噪声污染的行为；
（六）其他产生噪声污染的行为。
禁止行为 · 「禁止下列产生噪声污染的行为：」
-/
def check_7e1e9b627027_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7e1e9b627027_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7e1e9b627027_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7e1e9b627027_25, and_assoc]
example : (check_7e1e9b627027_25 false false false false false false, check_7e1e9b627027_25 false false false false false true, check_7e1e9b627027_25 true false false false false false) =
    (false, true, true) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十三条　违反本条例第九条规定的，由城市管理综合行政执法部门责令限期改正、恢复原状，对个人处500元以上2000元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_7e1e9b627027_33 := inBand 50000 200000
theorem rule_7e1e9b627027_33 (fen : Nat) :
    check_7e1e9b627027_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7e1e9b627027_33 49999, check_7e1e9b627027_33 50000, check_7e1e9b627027_33 200000, check_7e1e9b627027_33 200001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十四条　违反本条例第十条第二款规定的，由城市管理综合行政执法部门责令限期改正、恢复原状，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7e1e9b627027_34 := inBand 1000000 3000000
theorem rule_7e1e9b627027_34 (fen : Nat) :
    check_7e1e9b627027_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7e1e9b627027_34 999999, check_7e1e9b627027_34 1000000, check_7e1e9b627027_34 3000000, check_7e1e9b627027_34 3000001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十五条　违反本条例第十一条规定的，由城市管理综合行政执法部门责令限期改正，对个人处500元以上2000元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_7e1e9b627027_35 := inBand 50000 200000
theorem rule_7e1e9b627027_35 (fen : Nat) :
    check_7e1e9b627027_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7e1e9b627027_35 49999, check_7e1e9b627027_35 50000, check_7e1e9b627027_35 200000, check_7e1e9b627027_35 200001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十六条　违反本条例第十三条规定的，由城市管理综合行政执法部门责令停止违法行为，处300元以上1500元以下罚款；造成设施设备损坏的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上1500元以下罚款」
-/
def check_7e1e9b627027_36 := inBand 30000 150000
theorem rule_7e1e9b627027_36 (fen : Nat) :
    check_7e1e9b627027_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 120000 :=
  offset_iff 30000 150000 fen (by decide)
example : (check_7e1e9b627027_36 29999, check_7e1e9b627027_36 30000, check_7e1e9b627027_36 150000, check_7e1e9b627027_36 150001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十七条　违反本条例第十八条规定的，由城市管理综合行政执法部门责令停止违法行为，采取补救措施，对个人处300元以上1500元以下罚款，对单位处1000元以上3000元以下罚款。
罚款区间 · 「300元以上1500元以下罚款」
-/
def check_7e1e9b627027_37 := inBand 30000 150000
theorem rule_7e1e9b627027_37 (fen : Nat) :
    check_7e1e9b627027_37 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 120000 :=
  offset_iff 30000 150000 fen (by decide)
example : (check_7e1e9b627027_37 29999, check_7e1e9b627027_37 30000, check_7e1e9b627027_37 150000, check_7e1e9b627027_37 150001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十八条　违反本条例第十九条、第二十条、第二十七条第三款规定的，由城市管理综合行政执法部门责令限期改正，处300元以上1500元以下罚款。
违反本条例第二十七条第二款规定的，由城市管理综合行政执法部门责令改正；拒不改正的，处20元以上100元以下罚款。
违反本条例第二十七条第四款规定的，由城市管理综合行政执法部门责令停止违法行为，对组织者处500元以上2000元以下罚款。
罚款区间 · 「300元以上1500元以下罚款」
-/
def check_7e1e9b627027_38 := inBand 30000 150000
theorem rule_7e1e9b627027_38 (fen : Nat) :
    check_7e1e9b627027_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 120000 :=
  offset_iff 30000 150000 fen (by decide)
example : (check_7e1e9b627027_38 29999, check_7e1e9b627027_38 30000, check_7e1e9b627027_38 150000, check_7e1e9b627027_38 150001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第三十九条　违反本条例第二十一条第一项至第三项规定的，由城市管理综合行政执法部门给予批评教育，责令改正；拒不改正的，处10元以上50元以下罚款。
违反本条例第二十一条第四项规定的，由城市管理综合行政执法部门给予批评教育，责令清除，对个人处200元以上1000元以下罚款，对单位处1000元以上5000元以下罚款。
罚款区间 · 「10元以上50元以下罚款」
-/
def check_7e1e9b627027_39 := inBand 1000 5000
theorem rule_7e1e9b627027_39 (fen : Nat) :
    check_7e1e9b627027_39 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_7e1e9b627027_39 999, check_7e1e9b627027_39 1000, check_7e1e9b627027_39 5000, check_7e1e9b627027_39 5001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十一条　违反本条例第二十三条第一项、第二项规定的，由城市管理综合行政执法部门责令改正；拒不改正的，处20元以上100元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十三条第三项至第五项规定的，由城市管理综合行政执法部门责令停止违法行为，处200元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「20元以上100元以下罚款」
-/
def check_7e1e9b627027_41 := inBand 2000 10000
theorem rule_7e1e9b627027_41 (fen : Nat) :
    check_7e1e9b627027_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_7e1e9b627027_41 1999, check_7e1e9b627027_41 2000, check_7e1e9b627027_41 10000, check_7e1e9b627027_41 10001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十二条　违反本条例第二十四条第二款规定的，由城市管理综合行政执法部门责令限期改正；拒不改正的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_7e1e9b627027_42 := inBand 50000 200000
theorem rule_7e1e9b627027_42 (fen : Nat) :
    check_7e1e9b627027_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7e1e9b627027_42 49999, check_7e1e9b627027_42 50000, check_7e1e9b627027_42 200000, check_7e1e9b627027_42 200001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十三条　违反本条例第二十五条第一项至第三项规定的，由城市管理综合行政执法部门责令改正；拒不改正的，处200元以上500元以下罚款。
违反本条例第二十五条第四项、第五项规定的，由城市管理综合行政执法部门责令改正，处1000元以上5000元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_7e1e9b627027_43 := inBand 20000 50000
theorem rule_7e1e9b627027_43 (fen : Nat) :
    check_7e1e9b627027_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7e1e9b627027_43 19999, check_7e1e9b627027_43 20000, check_7e1e9b627027_43 50000, check_7e1e9b627027_43 50001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十四条　违反本条例第二十六条规定的，由城市管理综合行政执法部门责令停止燃放，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_7e1e9b627027_44 := inBand 10000 50000
theorem rule_7e1e9b627027_44 (fen : Nat) :
    check_7e1e9b627027_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_7e1e9b627027_44 9999, check_7e1e9b627027_44 10000, check_7e1e9b627027_44 50000, check_7e1e9b627027_44 50001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十五条　违反本条例第二十九条第二款第一项至第三项规定的，由城市管理综合行政执法部门对机动车驾驶人予以口头警告或者处20元以上50元以下罚款；对非机动车驾驶人予以口头警告或者处20元以下罚款。
违反本条例第二十九条第二款第四项规定的，由城市管理综合行政执法部门责令改正、恢复原状，处100元以上500元以下罚款。
违法停放的机动车、非机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆和行人通行的，由城市管理综合行政执法部门依法拖移到指定地点停放。
罚款区间 · 「20元以上50元以下罚款」
-/
def check_7e1e9b627027_45 := inBand 2000 5000
theorem rule_7e1e9b627027_45 (fen : Nat) :
    check_7e1e9b627027_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_7e1e9b627027_45 1999, check_7e1e9b627027_45 2000, check_7e1e9b627027_45 5000, check_7e1e9b627027_45 5001) =
    (false, true, true, false) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第四十七条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_7e1e9b627027_47 := reached 20180601
theorem rule_7e1e9b627027_47 (d : Nat) (h : check_7e1e9b627027_47 d) (later : Nat) (le : d ≤ later) :
    check_7e1e9b627027_47 later := reached_later h le
example : ¬ check_7e1e9b627027_47 20180531 ∧ check_7e1e9b627027_47 20180601 := by
  unfold check_7e1e9b627027_47 reached
  decide

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文
第二十八条　违反本条例第十二条、第十三条、第十四条规定的，由县级以上人民政府住房和城乡建设主管部门（或者城市管理综合行政执法部门）责令限期改正，处1万元以上5万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_fa9499f38c15_28 := inBand 1000000 5000000
theorem rule_fa9499f38c15_28 (fen : Nat) :
    check_fa9499f38c15_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fa9499f38c15_28 999999, check_fa9499f38c15_28 1000000, check_fa9499f38c15_28 5000000, check_fa9499f38c15_28 5000001) =
    (false, true, true, false) := by decide

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文
第二十九条　违反本条例第十五条、第十六条、第十七条、第十八条规定的，由县级以上人民政府生态环境主管部门责令限期改正，处2万元以上10万元以下罚款；逾期不改正的，责令停工整治、停产整治或者停业整治。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_fa9499f38c15_29 := inBand 2000000 10000000
theorem rule_fa9499f38c15_29 (fen : Nat) :
    check_fa9499f38c15_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fa9499f38c15_29 1999999, check_fa9499f38c15_29 2000000, check_fa9499f38c15_29 10000000, check_fa9499f38c15_29 10000001) =
    (false, true, true, false) := by decide

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文
第三十三条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_fa9499f38c15_33 := reached 20220601
theorem rule_fa9499f38c15_33 (d : Nat) (h : check_fa9499f38c15_33 d) (later : Nat) (le : d ≤ later) :
    check_fa9499f38c15_33 later := reached_later h le
example : ¬ check_fa9499f38c15_33 20220531 ∧ check_fa9499f38c15_33 20220601 := by
  unfold check_fa9499f38c15_33 reached
  decide

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文
第三十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_dadf61f4a22f_34 := reached 20230501
theorem rule_dadf61f4a22f_34 (d : Nat) (h : check_dadf61f4a22f_34 d) (later : Nat) (le : d ≤ later) :
    check_dadf61f4a22f_34 later := reached_later h le
example : ¬ check_dadf61f4a22f_34 20230430 ∧ check_dadf61f4a22f_34 20230501 := by
  unfold check_dadf61f4a22f_34 reached
  decide

end LocalLaw.Supplement
