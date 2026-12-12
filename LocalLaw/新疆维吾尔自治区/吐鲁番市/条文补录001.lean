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

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文
第六十二条　公布本市地方性法规的市人民代表大会和常务委员会公告应当标明该地方性法规的制定机关、通过和施行日期。
本市地方性法规和法规解释，报请自治区人大常委会批准后，应当及时在《吐鲁番市人民代表大会常务委员会公报》和《吐鲁番日报》上全文刊登公布，在公布后的三十日内报自治区人大常委会备案。
在《吐鲁番市人民代表大会常务委员会公报》刊登的地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_6a70113aa015_62 := remaining .day 30
theorem rule_6a70113aa015_62 (used : Nat) :
    (∃ r : Int, check_6a70113aa015_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a70113aa015_62 .day 29, check_6a70113aa015_62 .day 30, check_6a70113aa015_62 .day 31, check_6a70113aa015_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文
第二十三条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_ae5f29ab3957_23 := reached 20231201
theorem rule_ae5f29ab3957_23 (d : Nat) (h : check_ae5f29ab3957_23 d) (later : Nat) (le : d ≤ later) :
    check_ae5f29ab3957_23 later := reached_later h le
example : ¬ check_ae5f29ab3957_23 20231130 ∧ check_ae5f29ab3957_23 20231201 := by
  unfold check_ae5f29ab3957_23 reached
  decide

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文
第二十八条　违反本条例规定，擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋的，由区（县）人民政府城市管理行政执法部门责令改正，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4f296a0cd49_28 := inBand 1000000 5000000
theorem rule_e4f296a0cd49_28 (fen : Nat) :
    check_e4f296a0cd49_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4f296a0cd49_28 999999, check_e4f296a0cd49_28 1000000, check_e4f296a0cd49_28 5000000, check_e4f296a0cd49_28 5000001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文
第三十一条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_e4f296a0cd49_31 := reached 20220301
theorem rule_e4f296a0cd49_31 (d : Nat) (h : check_e4f296a0cd49_31 d) (later : Nat) (le : d ≤ later) :
    check_e4f296a0cd49_31 later := reached_later h le
example : ¬ check_e4f296a0cd49_31 20220228 ∧ check_e4f296a0cd49_31 20220301 := by
  unfold check_e4f296a0cd49_31 reached
  decide

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文
第十一条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_0e5ddd85cdab_11 := reached 20251201
theorem rule_0e5ddd85cdab_11 (d : Nat) (h : check_0e5ddd85cdab_11 d) (later : Nat) (le : d ≤ later) :
    check_0e5ddd85cdab_11 later := reached_later h le
example : ¬ check_0e5ddd85cdab_11 20251130 ∧ check_0e5ddd85cdab_11 20251201 := by
  unfold check_0e5ddd85cdab_11 reached
  decide

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文
第十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_afc1b4cfc2f7_17 := reached 20240101
theorem rule_afc1b4cfc2f7_17 (d : Nat) (h : check_afc1b4cfc2f7_17 d) (later : Nat) (le : d ≤ later) :
    check_afc1b4cfc2f7_17 later := reached_later h le
example : ¬ check_afc1b4cfc2f7_17 20231231 ∧ check_afc1b4cfc2f7_17 20240101 := by
  unfold check_afc1b4cfc2f7_17 reached
  decide

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文
第十二条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_80b63f73ca76_12 := reached 20250301
theorem rule_80b63f73ca76_12 (d : Nat) (h : check_80b63f73ca76_12 d) (later : Nat) (le : d ≤ later) :
    check_80b63f73ca76_12 later := reached_later h le
example : ¬ check_80b63f73ca76_12 20250228 ∧ check_80b63f73ca76_12 20250301 := by
  unfold check_80b63f73ca76_12 reached
  decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第三十三条　违反本条例规定，在公共交通工具、禁止吸烟的室内公共场所吸烟的，由卫生健康部门处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_830dcdfbbb1d_33 := inBand 2000 5000
theorem rule_830dcdfbbb1d_33 (fen : Nat) :
    check_830dcdfbbb1d_33 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_830dcdfbbb1d_33 1999, check_830dcdfbbb1d_33 2000, check_830dcdfbbb1d_33 5000, check_830dcdfbbb1d_33 5001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第三十五条　违反本条例规定，损毁公共绿地花草树木的，由城市园林管理部门责令停止违法行为，并处二百元以上一千元以下罚款；造成花草树木死亡的，赔偿损失。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_830dcdfbbb1d_35 := inBand 20000 100000
theorem rule_830dcdfbbb1d_35 (fen : Nat) :
    check_830dcdfbbb1d_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_830dcdfbbb1d_35 19999, check_830dcdfbbb1d_35 20000, check_830dcdfbbb1d_35 100000, check_830dcdfbbb1d_35 100001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第三十七条　违反本条例规定，携带犬只出户未使用犬绳牵领的，由公安机关处二百元以上五百元以下罚款；未及时清理犬只排泄物的，由城市管理部门处二十元以上五十元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_830dcdfbbb1d_37 := inBand 20000 50000
theorem rule_830dcdfbbb1d_37 (fen : Nat) :
    check_830dcdfbbb1d_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_830dcdfbbb1d_37 19999, check_830dcdfbbb1d_37 20000, check_830dcdfbbb1d_37 50000, check_830dcdfbbb1d_37 50001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第三十八条　违反本条例规定，驾驶摩托车、电动车有下列行为之一的，由公安机关交通管理部门按照下列规定给予处罚：
（一）未在规定的道路上行驶的，处一百元罚款；
（二）未在规定地点停车，或者违反规定载物的，处警告或者十元罚款；
（三）违反规定载人，行驶时驾乘人员不佩戴头盔，驾驶人员接打电话的，处五十元罚款。
任一情形 · 「违反本条例规定，驾驶摩托车、电动车有下列行为之一的，由公安机关交通管理部门按照下列规定给予处罚：」
-/
def check_830dcdfbbb1d_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_830dcdfbbb1d_38 (x1 x2 x3 : Bool) :
    check_830dcdfbbb1d_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_830dcdfbbb1d_38, and_assoc]
example : (check_830dcdfbbb1d_38 false false false, check_830dcdfbbb1d_38 false false true, check_830dcdfbbb1d_38 true false false) =
    (false, true, true) := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第四十三条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_830dcdfbbb1d_43 := reached 20200601
theorem rule_830dcdfbbb1d_43 (d : Nat) (h : check_830dcdfbbb1d_43 d) (later : Nat) (le : d ≤ later) :
    check_830dcdfbbb1d_43 later := reached_later h le
example : ¬ check_830dcdfbbb1d_43 20200531 ∧ check_830dcdfbbb1d_43 20200601 := by
  unfold check_830dcdfbbb1d_43 reached
  decide

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文
第二十九条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_25ff0a544b86_29 := reached 20170901
theorem rule_25ff0a544b86_29 (d : Nat) (h : check_25ff0a544b86_29 d) (later : Nat) (le : d ≤ later) :
    check_25ff0a544b86_29 later := reached_later h le
example : ¬ check_25ff0a544b86_29 20170831 ∧ check_25ff0a544b86_29 20170901 := by
  unfold check_25ff0a544b86_29 reached
  decide

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文
第十条　吐鲁番市人民政府与哈密市人民政府建立百里风区公路极端天气应急响应联动机制，有下列情形之一的，应当联合启动应急响应：
（一）吐鲁番市、哈密市气象主管机构所属气象台发布极端天气预警信号且预测影响范围跨两市行政区域；
（二）极端天气已造成或者可能造成跨区域交通中断、基础设施损毁、重大人员伤亡；
（三）经吐鲁番-哈密百里风区公路极端天气防范应对联合指挥机构会商，认为需要启动应急响应联动机制的其他情形。
任一情形 · 「吐鲁番市人民政府与哈密市人民政府建立百里风区公路极端天气应急响应联动机制，有下列情形之一的，应当联合启动应急响应：」
-/
def check_7881e297d18d_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7881e297d18d_10 (x1 x2 x3 : Bool) :
    check_7881e297d18d_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7881e297d18d_10, and_assoc]
example : (check_7881e297d18d_10 false false false, check_7881e297d18d_10 false false true, check_7881e297d18d_10 true false false) =
    (false, true, true) := by decide

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文
第十一条　艾丁湖湿地内禁止下列行为：
（一）过度放牧、过度捕捞或者灭绝式捕捞、违法狩猎、开（围）垦、烧荒、采矿、采沙、取土；
（二）擅自引用艾丁湖湖水、排干自然湿地、擅自填埋自然湿地、永久性截断自然湿地水源；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）滥采野生植物，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）破坏野生动物栖息地，捡拾鸟蛋以及其他危及野生动物生存、繁衍的行为；
（六）擅自引进、放生外来物种；
（七）其他破坏艾丁湖湿地及其生态功能的行为。
禁止行为 · 「艾丁湖湿地内禁止下列行为：」
-/
def check_32a54ee923d0_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_32a54ee923d0_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_32a54ee923d0_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_32a54ee923d0_11, and_assoc]
example : (check_32a54ee923d0_11 false false false false false false false, check_32a54ee923d0_11 false false false false false false true, check_32a54ee923d0_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文
第二十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_32a54ee923d0_21 := reached 20241001
theorem rule_32a54ee923d0_21 (d : Nat) (h : check_32a54ee923d0_21 d) (later : Nat) (le : d ≤ later) :
    check_32a54ee923d0_21 later := reached_later h le
example : ¬ check_32a54ee923d0_21 20240930 ∧ check_32a54ee923d0_21 20241001 := by
  unfold check_32a54ee923d0_21 reached
  decide

end LocalLaw.Supplement
