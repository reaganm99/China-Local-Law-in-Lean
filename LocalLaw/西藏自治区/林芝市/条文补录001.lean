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

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第十一条　出租房应当符合法律、法规的相关要求。有下列情形之一的房屋，不得出租：
（一）经鉴定属于危险房屋的；
（二）不符合安全、防灾等工程建设强制性标准的；
（三）属于违法建筑的；
（四）违反规定改变房屋使用性质的；
（五）法律、法规规定不得出租的其他情形。
任一情形 · 「有下列情形之一的房屋，不得出租：」
-/
def check_f4fe4f2bf951_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f4fe4f2bf951_11 (x1 x2 x3 x4 x5 : Bool) :
    check_f4fe4f2bf951_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f4fe4f2bf951_11, and_assoc]
example : (check_f4fe4f2bf951_11 false false false false false, check_f4fe4f2bf951_11 false false false false true, check_f4fe4f2bf951_11 true false false false false) =
    (false, true, true) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第三十五条　违反本条例第十三条规定，将厨房、卫生间、阳台、地下储藏室、车库等非居住空间出租供人员居住的，由住房城乡建设部门责令限期改正，逾期不改正的，可以处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_f4fe4f2bf951_35 := inBand 500000 3000000
theorem rule_f4fe4f2bf951_35 (fen : Nat) :
    check_f4fe4f2bf951_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f4fe4f2bf951_35 499999, check_f4fe4f2bf951_35 500000, check_f4fe4f2bf951_35 3000000, check_f4fe4f2bf951_35 3000001) =
    (false, true, true, false) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f4fe4f2bf951_38 := reached 20250101
theorem rule_f4fe4f2bf951_38 (d : Nat) (h : check_f4fe4f2bf951_38 d) (later : Nat) (le : d ≤ later) :
    check_f4fe4f2bf951_38 later := reached_later h le
example : ¬ check_f4fe4f2bf951_38 20241231 ∧ check_f4fe4f2bf951_38 20250101 := by
  unfold check_f4fe4f2bf951_38 reached
  decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第三十八条　建设工程工地和拆除建筑物、构筑物施工工地的环境管理应当严格遵守相关作业规定，并符合下列要求：
（一）按照建设施工相关规定设置硬质围挡；
（二）对施工场地实行分段作业、择时作业，出入口应当硬化，在施工场地出入口设置车辆冲洗台，冲洗出场车辆，采取洒水抑尘等有效措施；
（三）建筑土方、工程渣土、建筑垃圾不得超过围挡高度，应当在产生后30日内清运完毕；在场地内堆放的，应当采用密闭式防尘网遮盖。
待建工地土地所有人或建设单位应当符合（一）（三）项内容，并对裸露地面进行覆盖；超过三个月不能开工的，应当进行绿化、铺装或者遮盖。
日数余量 · 「30日内」
-/
def check_c6fdfacb15a4_38 := remaining .day 30
theorem rule_c6fdfacb15a4_38 (used : Nat) :
    (∃ r : Int, check_c6fdfacb15a4_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6fdfacb15a4_38 .day 29, check_c6fdfacb15a4_38 .day 30, check_c6fdfacb15a4_38 .day 31, check_c6fdfacb15a4_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第四十五条　违反本条例第十四条、第十七条第二款、第十八条第二款、第三款、第四款、第二十条、第二十五条、第三十一条第二项、第三十二条、第三十三条第二款、第三十九条规定的，予以警告，责令改正；拒不改正的，由市容和环境卫生主管部门代为履行，对个人并处一百元以上二百元以下罚款，对单位并处三百元以上三千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_c6fdfacb15a4_45 := inBand 10000 20000
theorem rule_c6fdfacb15a4_45 (fen : Nat) :
    check_c6fdfacb15a4_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c6fdfacb15a4_45 9999, check_c6fdfacb15a4_45 10000, check_c6fdfacb15a4_45 20000, check_c6fdfacb15a4_45 20001) =
    (false, true, true, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第四十八条　违反第二十一条规定，责令改正；拒不改正的，由市容和环境卫生主管部门代为履行，对个人并处一百元以上二百元以下罚款，对单位并处三百元以上三千元以下罚款；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_c6fdfacb15a4_48 := inBand 10000 20000
theorem rule_c6fdfacb15a4_48 (fen : Nat) :
    check_c6fdfacb15a4_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c6fdfacb15a4_48 9999, check_c6fdfacb15a4_48 10000, check_c6fdfacb15a4_48 20000, check_c6fdfacb15a4_48 20001) =
    (false, true, true, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第四十九条　违反第二十二条规定，予以警告，责令改正，拒不改正的，由市容和环境卫生主管部门代为履行，对个人并处以二百元以上一千元以下罚款，对单位并处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c6fdfacb15a4_49 := inBand 20000 100000
theorem rule_c6fdfacb15a4_49 (fen : Nat) :
    check_c6fdfacb15a4_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6fdfacb15a4_49 19999, check_c6fdfacb15a4_49 20000, check_c6fdfacb15a4_49 100000, check_c6fdfacb15a4_49 100001) =
    (false, true, true, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第五十一条　违反第三十一条第一项规定的，由市容和环境卫生主管部门予以警告，责令改正，拒不改正的，对个人并处二十元以上一百元以下罚款；违反第三十一条第三项规定的，由市容和环境卫生主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；违反第三十一条第四项规定的，予以警告，责令改正，拒不改正的，由市容和环境卫生主管部门代为履行，对个人并处二万元以上十万元以下罚款，对单位并处十万元以上二十万以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_c6fdfacb15a4_51 := inBand 2000 10000
theorem rule_c6fdfacb15a4_51 (fen : Nat) :
    check_c6fdfacb15a4_51 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_c6fdfacb15a4_51 1999, check_c6fdfacb15a4_51 2000, check_c6fdfacb15a4_51 10000, check_c6fdfacb15a4_51 10001) =
    (false, true, true, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第五十二条　违反第三十三条第一款规定的，产生社会生活噪声污染，对周边群众正常生产生活秩序造成干扰的，由有关监管部门予以警告，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c6fdfacb15a4_52 := inBand 20000 50000
theorem rule_c6fdfacb15a4_52 (fen : Nat) :
    check_c6fdfacb15a4_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c6fdfacb15a4_52 19999, check_c6fdfacb15a4_52 20000, check_c6fdfacb15a4_52 50000, check_c6fdfacb15a4_52 50001) =
    (false, true, true, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第五十四条　违反本条例第三十八条规定的，由市容和环境卫生主管部门责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c6fdfacb15a4_54 := inBand 1000000 10000000
theorem rule_c6fdfacb15a4_54 (fen : Nat) :
    check_c6fdfacb15a4_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c6fdfacb15a4_54 999999, check_c6fdfacb15a4_54 1000000, check_c6fdfacb15a4_54 10000000, check_c6fdfacb15a4_54 10000001) =
    (false, true, true, false) := by decide

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文
第十三条　禁止在生态公益林内从事下列行为：
（一）非法用火；
（二）砍柴、采脂、剥树皮、掘根、放牧；
（三）盗挖珍稀野生植物、乱采滥挖；
（四）毁林开垦、采石、采砂、爆破，擅自修筑建筑物；
（五）排放污染物和堆放固体废物；
（六）乱扔乱倒白色垃圾、废弃物；
（七）其他破坏生态公益林的行为。
禁止行为 · 「禁止在生态公益林内从事下列行为：」
-/
def check_f5e18b26812c_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f5e18b26812c_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f5e18b26812c_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f5e18b26812c_13, and_assoc]
example : (check_f5e18b26812c_13 false false false false false false false, check_f5e18b26812c_13 false false false false false false true, check_f5e18b26812c_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文
第三十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f5e18b26812c_39 := reached 20200101
theorem rule_f5e18b26812c_39 (d : Nat) (h : check_f5e18b26812c_39 d) (later : Nat) (le : d ≤ later) :
    check_f5e18b26812c_39 later := reached_later h le
example : ¬ check_f5e18b26812c_39 20191231 ∧ check_f5e18b26812c_39 20200101 := by
  unfold check_f5e18b26812c_39 reached
  decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文
第十九条　禁止下列破坏红色文化资源或者危害其安全的行为：
（一）擅自在红色文化资源的保护范围内进行建设工程或者爆破、钻探、挖掘等作业；
（二）在红色文化资源的保护范围内存放易燃、易爆、具有腐蚀性的物品；
（三）在红色文化资源的保护范围内排放污染物，倾倒、焚烧垃圾和其他废弃物；
（四）刻划、涂污或者损坏红色文化资源本体；
（五）擅自设置、移动、拆除红色文化资源保护标志；
（六）擅自改变红色文化遗址主体结构和外观；
（七）法律、法规规定的其他破坏红色文化资源或者危害其安全的行为。
禁止行为 · 「禁止下列破坏红色文化资源或者危害其安全的行为：」
-/
def check_baf2b0814e43_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_baf2b0814e43_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_baf2b0814e43_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_baf2b0814e43_19, and_assoc]
example : (check_baf2b0814e43_19 false false false false false false false, check_baf2b0814e43_19 false false false false false false true, check_baf2b0814e43_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_baf2b0814e43_39 := reached 20240101
theorem rule_baf2b0814e43_39 (d : Nat) (h : check_baf2b0814e43_39 d) (later : Nat) (le : d ≤ later) :
    check_baf2b0814e43_39 later := reached_later h le
example : ¬ check_baf2b0814e43_39 20231231 ∧ check_baf2b0814e43_39 20240101 := by
  unfold check_baf2b0814e43_39 reached
  decide

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文
第五十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_bca12989c8dc_53 := reached 20230501
theorem rule_bca12989c8dc_53 (d : Nat) (h : check_bca12989c8dc_53 d) (later : Nat) (le : d ≤ later) :
    check_bca12989c8dc_53 later := reached_later h le
example : ¬ check_bca12989c8dc_53 20230430 ∧ check_bca12989c8dc_53 20230501 := by
  unfold check_bca12989c8dc_53 reached
  decide

end LocalLaw.Supplement
