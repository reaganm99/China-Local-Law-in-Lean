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

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文
第十九条　有下列行为之一的，由市或者区（市）县卫生行政管理部门予以取缔，没收违法所得，可并处一万元以上五万元以下的罚款;情节严重的，处五万元以上十万元以下罚款;构成犯罪的，依法追究刑事责任:
（一）非法采集血液的;
（二）非法买卖或者转让无偿献血的血液的;
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a6da7749e7e3_19 := inBand 1000000 5000000
theorem rule_a6da7749e7e3_19 (fen : Nat) :
    check_a6da7749e7e3_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a6da7749e7e3_19 999999, check_a6da7749e7e3_19 1000000, check_a6da7749e7e3_19 5000000, check_a6da7749e7e3_19 5000001) =
    (false, true, true, false) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第十九条　禁止在三岔湖湖区水域从事下列行为：
（一）围湖造地、围垦种植、网箱养殖、家禽养殖等；
（二）炸鱼、毒鱼、电鱼等破坏渔业资源的；
（三）捕猎野生动物、捡拾鸟卵和其他妨碍野生动物生息繁衍的活动，以及采摘水生植物和私自投放水生生物；
（四）向水体排放超过标准的污水；
（五）在湖区水体中清洗车辆、装储油类或者有毒有害污染物的容器和其他可能污染水体的物品；
（六）在三岔湖水域内洗澡、便溺、洗涤污物，以及未在规定范围内垂钓和游泳；
（七）其他危害水生态环境的行为。
禁止行为 · 「禁止在三岔湖湖区水域从事下列行为：」
-/
def check_fd93cda3a578_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fd93cda3a578_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fd93cda3a578_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fd93cda3a578_19, and_assoc]
example : (check_fd93cda3a578_19 false false false false false false false, check_fd93cda3a578_19 false false false false false false true, check_fd93cda3a578_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第二十四条　禁止在绿化控制带内从事下列行为：
（一）擅自挖掘、采集野生植物等破坏植被的行为；
（二）放牧、狩猎、开垦、烧荒；
（三）倾倒垃圾、秸秆、废碴、尾矿，堆放杂物、废弃物和掩埋污染水体的物体；
（四）露营、野炊、燃放烟花爆竹和孔明灯等其他可能污染水质的休闲娱乐活动；
（五）乱扔塑料泡沫、包装袋、玻璃瓶、饮料罐和其他污染物；
（六）其他破坏绿化控制带的行为。
禁止行为 · 「禁止在绿化控制带内从事下列行为：」
-/
def check_fd93cda3a578_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fd93cda3a578_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fd93cda3a578_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fd93cda3a578_24, and_assoc]
example : (check_fd93cda3a578_24 false false false false false false, check_fd93cda3a578_24 false false false false false true, check_fd93cda3a578_24 true false false false false false) =
    (false, true, true) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第三十五条　违反本条例第十七条规定，未经批准擅自建设水上活动设施、开展水上活动的，由管委会责令停止违法行为，限期拆除，并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_fd93cda3a578_35 := inBand 1000000 2000000
theorem rule_fd93cda3a578_35 (fen : Nat) :
    check_fd93cda3a578_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_fd93cda3a578_35 999999, check_fd93cda3a578_35 1000000, check_fd93cda3a578_35 2000000, check_fd93cda3a578_35 2000001) =
    (false, true, true, false) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第三十六条　违反本条例第十九条、第二十四条规定有下列行为的，由管委会依据法定职责责令改正，拒不改正的，处四百元以上二千元以下罚款：
（一）在绿化控制带范围内放牧、露营、野炊、燃放烟花爆竹和孔明灯等其他可能污染水质的休闲娱乐活动；
（二）在湖区猎捕野生动物、捡拾鸟卵和其他妨碍野生动物生息繁衍的活动，以及采摘水生植物和私自投放水生生物；
（三）在三岔湖水域内洗澡、便溺、洗涤污物，以及未在规定范围内垂钓和游泳。
在绿化控制带和三岔湖水域范围内乱扔塑料泡沫、包装袋、玻璃瓶、饮料罐和其他污染物的，按照有关法律、法规处罚。
罚款区间 · 「四百元以上二千元以下罚款」
-/
def check_fd93cda3a578_36 := inBand 40000 200000
theorem rule_fd93cda3a578_36 (fen : Nat) :
    check_fd93cda3a578_36 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_fd93cda3a578_36 39999, check_fd93cda3a578_36 40000, check_fd93cda3a578_36 200000, check_fd93cda3a578_36 200001) =
    (false, true, true, false) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第十一条　市场监管部门应当建立举报制度，鼓励单位和个人对涉嫌假冒专利行为进行举报，并为举报人保密。
市场监管部门接到举报或者发现本条例第七条第一款第二项所列行为的，应当于七日内审查立案。
日数余量 · 「七日内」
-/
def check_44591fc634ca_11 := remaining .day 7
theorem rule_44591fc634ca_11 (used : Nat) :
    (∃ r : Int, check_44591fc634ca_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_44591fc634ca_11 .day 6, check_44591fc634ca_11 .day 7, check_44591fc634ca_11 .day 8, check_44591fc634ca_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第十四条　当事人请求市市场监管部门处理专利侵权纠纷，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人；
（三）有明确的请求事项和具体的事实、理由；
（四）属于本市市场监管部门的受案和管辖范围；
（五）当事人无仲裁协议并且一方当事人未就该专利侵权纠纷向人民法院起诉。
全部条件 · 「当事人请求市市场监管部门处理专利侵权纠纷，应当符合下列条件：」
-/
def check_44591fc634ca_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_44591fc634ca_14 (x1 x2 x3 x4 x5 : Bool) :
    check_44591fc634ca_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_44591fc634ca_14, and_assoc]
example : (check_44591fc634ca_14 true true true true true, check_44591fc634ca_14 true true true true false, check_44591fc634ca_14 false true true true true) =
    (true, false, false) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第三十二条　展览会、推广会、交易会等展会的举办者违反本条例第二十条第一款规定，怠于履行其法定义务的，由市市场监管部门予以警告，责令改正，可并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_44591fc634ca_32 := inBand 1000000 3000000
theorem rule_44591fc634ca_32 (fen : Nat) :
    check_44591fc634ca_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_44591fc634ca_32 999999, check_44591fc634ca_32 1000000, check_44591fc634ca_32 3000000, check_44591fc634ca_32 3000001) =
    (false, true, true, false) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第三十三条　从事专利服务的中介机构违反本条例第二十一条规定，出具虚假专利检索报告的，由市市场监管部门责令改正，没收违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_44591fc634ca_33 := inBand 500000 3000000
theorem rule_44591fc634ca_33 (fen : Nat) :
    check_44591fc634ca_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_44591fc634ca_33 499999, check_44591fc634ca_33 500000, check_44591fc634ca_33 3000000, check_44591fc634ca_33 3000001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第二十二条　受检者对抽查检验数据和检验结论有异议的，可以在接到检验报告之日起15日内向实施抽查的产品质量监督部门或者其上级产品质量监督部门书面申请复检，由受理复检的产品质量监督部门作出复检结论。复检费由申请人预付，责任方承担。国家对复检另有规定的，从其规定。
日数余量 · 「15日内」
-/
def check_6c9af649edd1_22 := remaining .day 15
theorem rule_6c9af649edd1_22 (used : Nat) :
    (∃ r : Int, check_6c9af649edd1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6c9af649edd1_22 .day 14, check_6c9af649edd1_22 .day 15, check_6c9af649edd1_22 .day 16, check_6c9af649edd1_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第二十六条　违反本条例第八条第一项规定的，责令限期改正，逾期不改或者重犯的，处以500元以上5000元以下的罚款；情节严重或者违反第二、三、四、六、七项规定之一的，责令停止生产、销售，处以生产、销售产品（包括已售出和未售出的产品，下同）货值金额10%以上30%以下的罚款，有违法所得的，没收违法所得;对直接责任者可处以1000元以上5000元以下的罚款。
违反本条例第八条第五项规定的，责令改正;情节严重的，责令停止生产、销售，并处违法生产、销售产品货值金额10%以上30%以下的罚款;有违法所得的，并处没收违法所得。销售无产品合格证明、无中文标明的产品名称和厂名厂址的产品的，责令停止销售。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_6c9af649edd1_26 := inBand 50000 500000
theorem rule_6c9af649edd1_26 (fen : Nat) :
    check_6c9af649edd1_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6c9af649edd1_26 49999, check_6c9af649edd1_26 50000, check_6c9af649edd1_26 500000, check_6c9af649edd1_26 500001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第二十八条　违反本条例第十条第一、二、三项规定之一的，责令停止生产、销售，可没收违法生产、销售的产品，并处违法生产、销售产品货值金额30%以上等值以下的罚款；有违法所得的，并处没收违法所得。
违反本条例第十条第四、五、七项的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上3倍以下的罚款；有违法所得的，并处没收违法所得。
违反本条例第十条第六项的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额50%以上2倍以下的罚款；有违法所得的，并处没收违法所得。
违反本条例第十条各项规定之一的，对直接责任者可处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_6c9af649edd1_28 := inBand 100000 1000000
theorem rule_6c9af649edd1_28 (fen : Nat) :
    check_6c9af649edd1_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6c9af649edd1_28 99999, check_6c9af649edd1_28 100000, check_6c9af649edd1_28 1000000, check_6c9af649edd1_28 1000001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第二十九条　违反本条例第十一条第一款规定的，没收违法销售的产品，并处违法销售产品货值金额等值以上3倍以下的罚款;有违法所得的，并处没收违法所得；对直接责任者可处以1000元以上5000元以下的罚款。
违反第二款规定的，责令改正，没收违法所得；对生产者处以该批产品总值15%至20%的罚款，对销售者处以该批产品总销售额15%至20%的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_6c9af649edd1_29 := inBand 100000 500000
theorem rule_6c9af649edd1_29 (fen : Nat) :
    check_6c9af649edd1_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6c9af649edd1_29 99999, check_6c9af649edd1_29 100000, check_6c9af649edd1_29 500000, check_6c9af649edd1_29 500001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第三十一条　违反本条例第十四条规定的，没收违法印制品和违法收入，并处违法收入1倍以上5倍以下的罚款；对直接责任者可处以1000元以上1万元以下的罚款；并没收印制者专门用于印制违法物品的印制工具、设备和原材料。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_6c9af649edd1_31 := inBand 100000 1000000
theorem rule_6c9af649edd1_31 (fen : Nat) :
    check_6c9af649edd1_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6c9af649edd1_31 99999, check_6c9af649edd1_31 100000, check_6c9af649edd1_31 1000000, check_6c9af649edd1_31 1000001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第三十五条　生产者、销售者、服务业的经营者、施工单位继续生产、销售、使用已被责令停止生产、销售、使用的产品的，没收其产品，处以该批产品货值金额等值以上5倍以下的罚款；对直接责任者可处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_6c9af649edd1_35 := inBand 100000 1000000
theorem rule_6c9af649edd1_35 (fen : Nat) :
    check_6c9af649edd1_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6c9af649edd1_35 99999, check_6c9af649edd1_35 100000, check_6c9af649edd1_35 1000000, check_6c9af649edd1_35 1000001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第三十六条　对依法进行的产品质量监督检查，拒绝提供、不如实提供或者隐匿有关票据、帐册等材料或者提供伪证，致使对货值金额、违法所得、违法收入难以确认的，处以5000元以上10万元以下的罚款。尚未销售的违法产品可予以没收。
罚款区间 · 「5000元以上10万元以下的罚款」
-/
def check_6c9af649edd1_36 := inBand 500000 10000000
theorem rule_6c9af649edd1_36 (fen : Nat) :
    check_6c9af649edd1_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_6c9af649edd1_36 499999, check_6c9af649edd1_36 500000, check_6c9af649edd1_36 10000000, check_6c9af649edd1_36 10000001) =
    (false, true, true, false) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第三十八条　本条例规定的行政处罚，由产品质量监督部门或者工商行政管理部门依照各自职权决定。依法应当吊销营业执照的，由工商行政管理部门决定。在查处违法行为过程中，经审
理认为不属于本部门管辖的，应当作出移送案件的决定，并在7日内移送给有管辖权的部门。法律、行政法规对行使行政处罚权的机关另有规定的，从其规定。
日数余量 · 「7日内」
-/
def check_6c9af649edd1_38 := remaining .day 7
theorem rule_6c9af649edd1_38 (used : Nat) :
    (∃ r : Int, check_6c9af649edd1_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6c9af649edd1_38 .day 6, check_6c9af649edd1_38 .day 7, check_6c9af649edd1_38 .day 8, check_6c9af649edd1_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文
第十九条　市人大常委会组成人员对执法检查报告的审议意见，由有关专门委员会或者常委会工作机构负责在常委会会议闭会后七日内整理完毕。
审议意见经主任会议审议通过后，形成审议意见书，连同执法检查报告，由市人大常委会办公厅送交市人民政府及相关部门或者市人民法院、市人民检察院研究处理。
审议意见书应当包括相关法律、法规实施情况的总体评价、存在的主要问题、改进工作的建议和办理期限等内容。
日数余量 · 「七日内」
-/
def check_f1fee392650e_19 := remaining .day 7
theorem rule_f1fee392650e_19 (used : Nat) :
    (∃ r : Int, check_f1fee392650e_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f1fee392650e_19 .day 6, check_f1fee392650e_19 .day 7, check_f1fee392650e_19 .day 8, check_f1fee392650e_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文
第二十七条　本条例自2014年1月1日起施行。
施行日 · 「本条例自2014年1月1日起施行。」
-/
def check_f1fee392650e_27 := reached 20140101
theorem rule_f1fee392650e_27 (d : Nat) (h : check_f1fee392650e_27 d) (later : Nat) (le : d ≤ later) :
    check_f1fee392650e_27 later := reached_later h le
example : ¬ check_f1fee392650e_27 20131231 ∧ check_f1fee392650e_27 20140101 := by
  unfold check_f1fee392650e_27 reached
  decide

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文
第三十三条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_4043a63a668d_33 := reached 20210801
theorem rule_4043a63a668d_33 (d : Nat) (h : check_4043a63a668d_33 d) (later : Nat) (le : d ≤ later) :
    check_4043a63a668d_33 later := reached_later h le
example : ¬ check_4043a63a668d_33 20210731 ∧ check_4043a63a668d_33 20210801 := by
  unfold check_4043a63a668d_33 reached
  decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第十二条　出租人和承租人应当依法签订住房租赁合同。鼓励当事人使用住房租赁合同示范文本。
出租人应当自住房租赁合同签订之日起三十日内，通过住房租赁管理服务平台或者镇人民政府、街道办事处等向租赁住房所在地县（市、区）人民政府住建主管部门备案。出租人未办理住房租赁合同备案的，承租人可以办理备案。
通过住房租赁管理服务平台完成住房租赁合同网上签约的，自动备案。
备案内容发生变化、续租或者租赁终止的，出租人应当自上述情形发生之日起三十日内办理变更、延续或者注销手续；住房租赁合同到期，备案自动注销。
住房租赁合同备案，不得收取任何费用。
日数余量 · 「自住房租赁合同签订之日起三十日内」
-/
def check_5fd4f1b8ea7f_12 := remaining .day 30
theorem rule_5fd4f1b8ea7f_12 (used : Nat) :
    (∃ r : Int, check_5fd4f1b8ea7f_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5fd4f1b8ea7f_12 .day 29, check_5fd4f1b8ea7f_12 .day 30, check_5fd4f1b8ea7f_12 .day 31, check_5fd4f1b8ea7f_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第二十二条　住房租赁企业、住房租赁经纪机构发布住房租赁信息应当遵守下列规定：
（一）房源信息真实、准确、完整；
（二）通过住房租赁管理服务平台进行房源核验，注明房源核验码；
（三）注明住房租赁企业或者住房租赁经纪机构信息和从业人员信息；
（四）在经营场所、互联网等不同渠道发布的房源信息保持一致；
（五）住房租赁经纪机构发布房源信息前取得委托人书面同意，发布房源价格与委托人的委托价格一致；
（六）已成交或者取消委托的房源信息，应当在五个工作日内撤销。
工作日数余量 · 「五个工作日内」
-/
def check_5fd4f1b8ea7f_22 := remaining .workday 5
theorem rule_5fd4f1b8ea7f_22 (used : Nat) :
    (∃ r : Int, check_5fd4f1b8ea7f_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5fd4f1b8ea7f_22 .workday 4, check_5fd4f1b8ea7f_22 .workday 5, check_5fd4f1b8ea7f_22 .workday 6, check_5fd4f1b8ea7f_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第三十五条　出租人违反本条例第九条第三、四、五项规定情形之一出租住房的，由县（市、区）人民政府住建主管部门责令改正，给予警告；拒不改正的，对单位处二万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5fd4f1b8ea7f_35 := inBand 2000000 10000000
theorem rule_5fd4f1b8ea7f_35 (fen : Nat) :
    check_5fd4f1b8ea7f_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5fd4f1b8ea7f_35 1999999, check_5fd4f1b8ea7f_35 2000000, check_5fd4f1b8ea7f_35 10000000, check_5fd4f1b8ea7f_35 10000001) =
    (false, true, true, false) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第三十六条　住房租赁企业、住房租赁经纪机构违反本条例第二十二条第一、四、五项规定情形之一的，由县（市、区）人民政府住建主管部门责令改正，给予警告，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；拒不改正的，责令停业整顿；情节严重的，提请市场监管部门依照国务院《住房租赁条例》吊销营业执照。
住房租赁企业、住房租赁经纪机构违反本条例第二十二条第二、三、六项规定情形之一的，由县（市、区）人民政府住建主管部门责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5fd4f1b8ea7f_36 := inBand 2000000 10000000
theorem rule_5fd4f1b8ea7f_36 (fen : Nat) :
    check_5fd4f1b8ea7f_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5fd4f1b8ea7f_36 1999999, check_5fd4f1b8ea7f_36 2000000, check_5fd4f1b8ea7f_36 10000000, check_5fd4f1b8ea7f_36 10000001) =
    (false, true, true, false) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第三十七条　住房租赁企业、住房租赁经纪机构违反本条例第二十五条第四项规定的，由市场监管部门依照相关法律、法规规定处理。
住房租赁企业、住房租赁经纪机构违反本条例第二十五条其他各项规定情形之一的，由县（市、区）人民政府住建主管部门责令改正，给予警告，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；拒不改正的，责令停业整顿。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5fd4f1b8ea7f_37 := inBand 2000000 10000000
theorem rule_5fd4f1b8ea7f_37 (fen : Nat) :
    check_5fd4f1b8ea7f_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5fd4f1b8ea7f_37 1999999, check_5fd4f1b8ea7f_37 2000000, check_5fd4f1b8ea7f_37 10000000, check_5fd4f1b8ea7f_37 10000001) =
    (false, true, true, false) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第三十九条　网络平台经营者违反本条例第二十七条第二、三、四款规定或者第二十九条第一款规定情形之一发布房源的，由网信部门责令改正，给予警告；拒不改正的，处二万元以上十万元以下罚款；情节严重的，由网信部门责令暂停相关业务或者停业整顿。
网络平台经营者违反本条例第二十八条第一款规定情形的，由网信部门依照相关法律、法规规定处理。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5fd4f1b8ea7f_39 := inBand 2000000 10000000
theorem rule_5fd4f1b8ea7f_39 (fen : Nat) :
    check_5fd4f1b8ea7f_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5fd4f1b8ea7f_39 1999999, check_5fd4f1b8ea7f_39 2000000, check_5fd4f1b8ea7f_39 10000000, check_5fd4f1b8ea7f_39 10000001) =
    (false, true, true, false) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第四十三条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_5fd4f1b8ea7f_43 := reached 20260801
theorem rule_5fd4f1b8ea7f_43 (d : Nat) (h : check_5fd4f1b8ea7f_43 d) (later : Nat) (le : d ≤ later) :
    check_5fd4f1b8ea7f_43 later := reached_later h le
example : ¬ check_5fd4f1b8ea7f_43 20260731 ∧ check_5fd4f1b8ea7f_43 20260801 := by
  unfold check_5fd4f1b8ea7f_43 reached
  decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文
第二十四条　禁止实施下列行为：
（一）盗用或者转供公共供水；
（二）擅自在公共供水管道上或者结算水表后装泵抽水；
（三）擅自改装、拆除或者迁移公共供水设施；
（四）产生或者使用有毒有害物质的单位将其生产用水管网系统与公共供水管网系统直接连接；
（五）擅自将自建设施供水管网系统与公共供水管网系统连接；
（六）擅自安装、改装、拆除、损坏结算水表或者干扰结算水表正常计量；
（七）在供水设施安全保护范围内进行损坏供水管道或者危害供水管网安全的活动；
（八）其他危害供水安全的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_2b41c3236617_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2b41c3236617_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2b41c3236617_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2b41c3236617_24, and_assoc]
example : (check_2b41c3236617_24 false false false false false false false false, check_2b41c3236617_24 false false false false false false false true, check_2b41c3236617_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文
第二十九条　新增或者超过水表额定流量需要增加用水量的用户，应当向供水单位提出用水申请，供水单位应当自接到申请之日起五个工作日内答复。不予办理的，应当书面告知理由。
用户改变用水性质、扩大用水范围、变更户名、终止用水的，应当向供水单位办理相关手续。
工作日数余量 · 「自接到申请之日起五个工作日内」
-/
def check_2b41c3236617_29 := remaining .workday 5
theorem rule_2b41c3236617_29 (used : Nat) :
    (∃ r : Int, check_2b41c3236617_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2b41c3236617_29 .workday 4, check_2b41c3236617_29 .workday 5, check_2b41c3236617_29 .workday 6, check_2b41c3236617_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文
第三十六条　任何单位和个人违反本条例第二十四条第一项规定，盗用或者转供公共供水的，由县（市、区）供水主管部门责令限期改正，并对单位处以五万元以上十五万元以下罚款，对个人处以一千元以上三千元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_2b41c3236617_36 := inBand 5000000 15000000
theorem rule_2b41c3236617_36 (fen : Nat) :
    check_2b41c3236617_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_2b41c3236617_36 4999999, check_2b41c3236617_36 5000000, check_2b41c3236617_36 15000000, check_2b41c3236617_36 15000001) =
    (false, true, true, false) := by decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文
第三十七条　违反本条例第二十五条规定，供水单位不按规定运营的，由县（市、区）供水主管部门按照法律、法规和规章有关规定予以处理。
违反本条例第二十六条第一款规定，供水单位不按规定运营的，由县（市、区）供水主管部门责令限期改正，采取补救措施；逾期不改或者整改不合格的，对供水单位处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2b41c3236617_37 := inBand 500000 2000000
theorem rule_2b41c3236617_37 (fen : Nat) :
    check_2b41c3236617_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2b41c3236617_37 499999, check_2b41c3236617_37 500000, check_2b41c3236617_37 2000000, check_2b41c3236617_37 2000001) =
    (false, true, true, false) := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文
第十二条　有下列情形之一的，责任单位应当按照相关标准和规范进行补建、改建或者修缮：
（一）按照本条例规定应当设置公厕的场所未设置的；
（二）原有的公厕不符合规定标准的；
（三）原有的公厕损坏严重、年久失修的；
（四）其他应当进行补建、改建或者修缮的情形。
任一情形 · 「有下列情形之一的，责任单位应当按照相关标准和规范进行补建、改建或者修缮：」
-/
def check_a88d2e34a41d_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a88d2e34a41d_12 (x1 x2 x3 x4 : Bool) :
    check_a88d2e34a41d_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a88d2e34a41d_12, and_assoc]
example : (check_a88d2e34a41d_12 false false false false, check_a88d2e34a41d_12 false false false true, check_a88d2e34a41d_12 true false false false) =
    (false, true, true) := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文
第三十二条　有下列行为之一的，按照《成都市市容和环境卫生管理条例》有关规定予以处罚：
（一）违反本条例第十五条规定，未按规定设置标志的；
（二）违反本条例第二十七条规定，占用、损坏公厕及其附属设施设备或者擅自关闭、拆除、迁移公厕及其附属设施的。
任一情形 · 「有下列行为之一的，按照《成都市市容和环境卫生管理条例》有关规定予以处罚：」
-/
def check_a88d2e34a41d_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a88d2e34a41d_32 (x1 x2 : Bool) :
    check_a88d2e34a41d_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a88d2e34a41d_32]
example : (check_a88d2e34a41d_32 false false, check_a88d2e34a41d_32 false true, check_a88d2e34a41d_32 true false) =
    (false, true, true) := by decide

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文
第十九条　公共场所经营者、管理者违反本条例第八条第一项至第五项规定之一的，有关部门按照第十七条规定的职责，责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
学校、幼儿园和其他未成年人集中活动的公共场所经营者、管理者，违反本条例第八条第五项规定，未及时履行劝阻义务的，给予警告，并处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c70095156d47_19 := inBand 100000 500000
theorem rule_c70095156d47_19 (fen : Nat) :
    check_c70095156d47_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c70095156d47_19 99999, check_c70095156d47_19 100000, check_c70095156d47_19 500000, check_c70095156d47_19 500001) =
    (false, true, true, false) := by decide

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文
第二十条　个人违反本条例规定，在禁止吸烟场所吸烟且不听劝阻的，有关部门按照第十七条规定的职责，责令改正；拒不改正的，处五十元罚款；情节严重的，处一百元以上二百元以下罚款。
在学校、幼儿园和其他未成年人集中活动的公共场所吸烟的，责令改正，给予警告，并处二百元以上五百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_c70095156d47_20 := inBand 10000 20000
theorem rule_c70095156d47_20 (fen : Nat) :
    check_c70095156d47_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_c70095156d47_20 9999, check_c70095156d47_20 10000, check_c70095156d47_20 20000, check_c70095156d47_20 20001) =
    (false, true, true, false) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文
第九条　公共场所依法取得营业执照后，应当在十五日内主动向所在地县级公安部门备案。
公共场所改建、扩建营业场所或者变更场地、主要设施设备、投资人员，或者变更经营许可证载明的事项的，应当向原发证机关申请重新核发经营许可证，并向公安部门备案；需要办理变更登记的，应当依法向工商行政管理部门办理变更登记。
日数余量 · 「十五日内」
-/
def check_bad9d2312979_9 := remaining .day 15
theorem rule_bad9d2312979_9 (used : Nat) :
    (∃ r : Int, check_bad9d2312979_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bad9d2312979_9 .day 14, check_bad9d2312979_9 .day 15, check_bad9d2312979_9 .day 16, check_bad9d2312979_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文
第十条　有本规定第二条第一款第五项所列内容之一的，主办或承办单位应于活动举办前十五日前，持书面申请、治安保卫工作方案、其与承办场所的安全责任书等材料向市公安局申请安全审查。市公安局应在接到申请后十五日内作出批准或不批准的书面决定并通知主办或承办单位。逾期不通知的，视为批准。
经批准举办大型群众性活动，应当遵守有关规定，防止发生安全事故。
日数余量 · 「十五日内」
-/
def check_bad9d2312979_10 := remaining .day 15
theorem rule_bad9d2312979_10 (used : Nat) :
    (∃ r : Int, check_bad9d2312979_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bad9d2312979_10 .day 14, check_bad9d2312979_10 .day 15, check_bad9d2312979_10 .day 16, check_bad9d2312979_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文
第十六条　本规定所列公共场所有下列情形之一的，由公安机关对治安责任人或者直接责任人处以警告或者二百元以上一千元以下罚款，对公共场所并处以二千元以上一万元以下罚款，并可以责令停业整顿一个月以上三个月以下：
（一）发生治安、刑事案件或者治安灾害事故隐瞒不报的；
（二）对存在的治安或者安全隐患不按公安机关要求限期改正的。
任一情形 · 「本规定所列公共场所有下列情形之一的，由公安机关对治安责任人或者直接责任人处以警告或者二百元以上一千元以下罚款，对公共场所并处以二千元以上一万元以下罚款，并可以责令停业整顿一个月以上三个月以下：」
-/
def check_bad9d2312979_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bad9d2312979_16 (x1 x2 : Bool) :
    check_bad9d2312979_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bad9d2312979_16]
example : (check_bad9d2312979_16 false false, check_bad9d2312979_16 false true, check_bad9d2312979_16 true false) =
    (false, true, true) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第三十六条　违反本条例规定，有下列行为之一的建设单位，责令其限期改正，拒不改正的，按下列规定予以处罚:
(一)新建公园的绿化用地面积达不到国家规定标准的，按差欠面积处以临时绿地占用费2至3倍罚款;
(二)公园建设项目设计未经批准进行建设或擅自改变设计以及公园建设项目竣工后未按规定验收的，可处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_150ddaea0c1c_36 := inBand 1000000 5000000
theorem rule_150ddaea0c1c_36 (fen : Nat) :
    check_150ddaea0c1c_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_150ddaea0c1c_36 999999, check_150ddaea0c1c_36 1000000, check_150ddaea0c1c_36 5000000, check_150ddaea0c1c_36 5000001) =
    (false, true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第三十八条　违反本条例规定，有下列行为之一的，责令限期改正，并可按以下规定予以处罚:
(一)未经批准，在公园内举办大型临时性活动的，处以2000元以上1万元以下罚款;
(二)擅自闭园的，处以500元以上2000元以下罚款;
(三)违反本条例第三十一条规定的，处以50元以上100元以下罚款;
(四)在公园内从事商业服务的经营者擅自扩大经营面积，搭建经营设施的，依法强制拆除，并处以500元以上2000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_150ddaea0c1c_38 := inBand 200000 1000000
theorem rule_150ddaea0c1c_38 (fen : Nat) :
    check_150ddaea0c1c_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_150ddaea0c1c_38 199999, check_150ddaea0c1c_38 200000, check_150ddaea0c1c_38 1000000, check_150ddaea0c1c_38 1000001) =
    (false, true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第三十九条　违反本条例规定，在公园内从事下列行为之一的，责令改正;拒不改正的予以警告，有第(一)、(二)项行为之一的，并处以50元以上200元以下罚款，有第(三)、(四)、(五)项行为之一的，并处以10元以上50元以下罚款:
(一)堆放杂物，焚烧树叶、垃圾，倾倒废土、废渣，排放污水、烟尘或其他有害气体;
(二)擅自张贴、设置标语;
(三)随地吐痰、便溺，随地抛弃果皮(核)、纸屑、烟蒂、包装袋(盒)、口香糖等废弃物;
(四)在禁烟区吸烟;
(五)其他有碍公园环境卫生的行为。
前款第(一)项行为，本市其他地方性法规作出了更重处罚规定的，适用其规定。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_150ddaea0c1c_39 := inBand 5000 20000
theorem rule_150ddaea0c1c_39 (fen : Nat) :
    check_150ddaea0c1c_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_150ddaea0c1c_39 4999, check_150ddaea0c1c_39 5000, check_150ddaea0c1c_39 20000, check_150ddaea0c1c_39 20001) =
    (false, true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第四十一条　在公园内有下列行为之一者，责令其改正，拒不改正的可按本条第二款规定予以处罚:
(一)赌博、打架斗殴或寻衅滋事;
(二)算命、占卜等封建迷信活动;
(三)擅自占用公园场地、设施从事经营活动;
(四)兜售物品、乞讨;
(五)在禁止区域内游泳、钓鱼、踢球、滑冰等;
(六)晾晒衣物或者在水景区域内沐浴、洗涤;
(七)携带猫、狗、蛇、猴等动物入园;
(八)公园闭园清场后仍在公园内逗留;
(九)其他有碍公园正常管理秩序的行为。
有前款第(一)、(二)、(三)项行为之一的，可处以200元以上500元以下罚款;有前款第(四)、(五)、(六)、(七)、(八)、(九)项行为之一的，可处以1O元以上50元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_150ddaea0c1c_41 := inBand 20000 50000
theorem rule_150ddaea0c1c_41 (fen : Nat) :
    check_150ddaea0c1c_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_150ddaea0c1c_41 19999, check_150ddaea0c1c_41 20000, check_150ddaea0c1c_41 50000, check_150ddaea0c1c_41 50001) =
    (false, true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第四十八条　本条例自2006年9月1日起施行。
施行日 · 「本条例自2006年9月1日起施行。」
-/
def check_150ddaea0c1c_48 := reached 20060901
theorem rule_150ddaea0c1c_48 (d : Nat) (h : check_150ddaea0c1c_48 d) (later : Nat) (le : d ≤ later) :
    check_150ddaea0c1c_48 later := reached_later h le
example : ¬ check_150ddaea0c1c_48 20060831 ∧ check_150ddaea0c1c_48 20060901 := by
  unfold check_150ddaea0c1c_48 reached
  decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第二十八条　违反本条例规定，单位或者个人有下列行为之一的，由市规划和自然资源主管部门责令退还非法占用的土地，恢复土地原状：
（一）未经批准或者采取欺骗手段骗取批准，非法占用生态用地的；
（二）违反兴隆湖区域土地利用专项规划，不按照土地利用总体规划用途管制要求改变土地用途的。
任一情形 · 「违反本条例规定，单位或者个人有下列行为之一的，由市规划和自然资源主管部门责令退还非法占用的土地，恢复土地原状：」
-/
def check_4c9598dcd48e_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4c9598dcd48e_28 (x1 x2 : Bool) :
    check_4c9598dcd48e_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4c9598dcd48e_28]
example : (check_4c9598dcd48e_28 false false, check_4c9598dcd48e_28 false true, check_4c9598dcd48e_28 true false) =
    (false, true, true) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第三十一条　违反本条例规定，造成兴隆湖区域内树木损坏、绿地毁坏等严重后果的，由市林业园林主管部门责令赔偿损失，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_4c9598dcd48e_31 := inBand 200000 500000
theorem rule_4c9598dcd48e_31 (fen : Nat) :
    check_4c9598dcd48e_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_4c9598dcd48e_31 199999, check_4c9598dcd48e_31 200000, check_4c9598dcd48e_31 500000, check_4c9598dcd48e_31 500001) =
    (false, true, true, false) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第十五条　本市行政区域内实行犬只狂犬病强制免疫制度。
市和县（市、区）人民政府农业农村主管部门应当按照合理布局、方便接种的原则设置犬只狂犬病免疫接种点。
养犬人自犬只出生满三个月或者取得未免疫犬只之日起十五日内，应当为犬只接种狂犬病疫苗，并于免疫有效期届满前三十日内完成定期免疫接种。
日数余量 · 「自犬只出生满三个月或者取得未免疫犬只之日起十五日内」
-/
def check_ee8c05b55d4d_15 := remaining .day 15
theorem rule_ee8c05b55d4d_15 (used : Nat) :
    (∃ r : Int, check_ee8c05b55d4d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ee8c05b55d4d_15 .day 14, check_ee8c05b55d4d_15 .day 15, check_ee8c05b55d4d_15 .day 16, check_ee8c05b55d4d_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第十九条　市和县（市、区）人民政府公安机关应当自收到养犬登记申请之日起七个工作日内进行审核。符合养犬条件的，予以登记并发放养犬登记证明和犬只标识牌；不符合养犬条件的，不予登记并说明理由，告知养犬人在三十日内将犬只自行妥善处理或者送交犬只收容留检场所。需要对犬只是否属于危险犬只种类目录进行核实的，审核时间可以延长三个工作日。
市和县（市、区）人民政府公安机关应当制作依法养犬、文明养犬告知书，在发放养犬登记证明时一并送达。
工作日数余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def check_ee8c05b55d4d_19 := remaining .workday 7
theorem rule_ee8c05b55d4d_19 (used : Nat) :
    (∃ r : Int, check_ee8c05b55d4d_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ee8c05b55d4d_19 .workday 6, check_ee8c05b55d4d_19 .workday 7, check_ee8c05b55d4d_19 .workday 8, check_ee8c05b55d4d_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第二十条　市和县（市、区）人民政府公安机关发放的养犬登记证明有效期应当与犬只强制免疫有效期一致。
养犬人应当在养犬登记期限届满前三十日内到饲养地公安派出所或者通过养犬管理信息系统办理延续登记。逾期未办理延续登记的，注销养犬登记证明。
养犬人的姓名、住址变更的，应当自变更之日起三十日内到饲养地公安派出所或者通过养犬管理信息系统办理变更。犬只标识牌遗失或者损毁的，应当自遗失或者损毁之日起三十日内到原登记机关申请补办。
犬只失踪或者死亡的，养犬人应当自犬只失踪或者死亡之日起六十日内到饲养地公安派出所或者通过养犬管理信息系统办理注销手续。未办理注销手续的，不得再次养犬。
因故确需放弃饲养或者因不符合条件无法办理养犬登记证明的，应当将犬只送交符合条件的其他个人、单位饲养或者送交犬只收容留检场所；已办理养犬登记证明的，应当在三十日内到饲养地公安派出所或者通过养犬管理信息系统办理变更或者注销手续。
日数余量 · 「自变更之日起三十日内」
-/
def check_ee8c05b55d4d_20 := remaining .day 30
theorem rule_ee8c05b55d4d_20 (used : Nat) :
    (∃ r : Int, check_ee8c05b55d4d_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ee8c05b55d4d_20 .day 29, check_ee8c05b55d4d_20 .day 30, check_ee8c05b55d4d_20 .day 31, check_ee8c05b55d4d_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第四十二条　有下列情形之一的，由市、县（市、区）人民政府公安机关按照下列规定予以处理：
（一）违反本条例第十七条第一款、第二十条或者第二十二条规定，养犬人未办理养犬登记手续的，处警告，责令限期十五日办理；逾期未办理的，对个人处二百元罚款，对单位处两千元以上五千元以下罚款，可以没收犬只；
（二）违反本条例第十八条规定，以虚假理由或者材料骗取养犬登记证明的，撤销养犬登记，处警告，并对个人处五百元以上一千元以下罚款，对单位处两千元以上五千元以下罚款；
（三）违反本条例第二十六条第一款或者第二十八条第一项规定，虐待或者遗弃犬只的，责令改正，处五百元以上一千元以下罚款；拒不改正的，可以没收犬只，并吊销养犬登记；
（四）违反本条例第二十八条第三项规定，在禁养区域饲养犬只的，责令限期改正；拒不改正的，没收犬只，并处二百元罚款；
（五）违反本条例第二十八条第五项规定，不及时送诊、垫付医疗费用的，责令立即改正；拒不改正的，处警告，并处五百元以上一千元以下罚款；情节严重的，可以没收犬只，并吊销养犬登记；
（六）违反本条例第三十六条规定，饲养危险犬只未拴养圈养、张贴警示标识、及时报告的，责令改正；拒不改正的，处一百元以上五百元以下罚款；
（七）违反本条例第三十七条第一款规定，携带危险犬只外出未采取防护措施或者带入人员密集区域的，责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款；
（八）违反本条例第三十七条第二款规定，将危险犬只带入限养区的，责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，可以没收犬只，并吊销养犬登记。
饲养犬只伤害他人、放任犬只恐吓他人、饲养犬只干扰他人正常生活，或者在限养区出售、饲养危险犬只，构成违反治安管理行为的，由市、县（市、区）人民政府公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ee8c05b55d4d_42 := inBand 20000 50000
theorem rule_ee8c05b55d4d_42 (fen : Nat) :
    check_ee8c05b55d4d_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ee8c05b55d4d_42 19999, check_ee8c05b55d4d_42 20000, check_ee8c05b55d4d_42 50000, check_ee8c05b55d4d_42 50001) =
    (false, true, true, false) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第四十三条　有下列情形之一的，由市、县（市、区）人民政府城市管理部门按照下列规定予以处理：
（一）违反本条例第二十九条第一款规定，未拴养圈养犬只的，责令改正；拒不改正的，处一百元以上二百元以下罚款；
（二）违反本条例第二十九条第二款第一项或者第四项规定，携犬外出未佩戴犬只标识牌或者未采取防护措施的，责令改正；拒不改正的，处一百元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（三）违反本条例第二十九条第二款第三项规定，未清理犬粪的，责令改正；拒不改正的，处二百元罚款；
（四）违反本条例第三十条第一款场所禁入规定的，责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，可以没收犬只。
违反本条例第三十条第一款场所禁入规定的，市、县（市、区）人民政府城市管理部门可以对犬只予以扣押。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ee8c05b55d4d_43 := inBand 20000 100000
theorem rule_ee8c05b55d4d_43 (fen : Nat) :
    check_ee8c05b55d4d_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ee8c05b55d4d_43 19999, check_ee8c05b55d4d_43 20000, check_ee8c05b55d4d_43 100000, check_ee8c05b55d4d_43 100001) =
    (false, true, true, false) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第四十八条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_ee8c05b55d4d_48 := reached 20260801
theorem rule_ee8c05b55d4d_48 (d : Nat) (h : check_ee8c05b55d4d_48 d) (later : Nat) (le : d ≤ later) :
    check_ee8c05b55d4d_48 later := reached_later h le
example : ¬ check_ee8c05b55d4d_48 20260731 ∧ check_ee8c05b55d4d_48 20260801 := by
  unfold check_ee8c05b55d4d_48 reached
  decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第二十二条　经依法批准的保护规划，不得擅自修改。
有下列情形之一确需修改的，编制机关应当报经原批准机关同意后，按照原批准程序办理：
（一）因保护规划所依据的法律、法规修改、废止或者国土空间规划和上位规划调整，影响规划实施的；
（二）受自然灾害或者其他不可抗力等情形影响，无法继续实施的；
（三）因国家、四川省重大工程建设或者市人民政府批准的市政、交通、水利、能源等公共工程建设，确需修改的；
（四）其他确需修改保护规划的情形。
任一情形 · 「有下列情形之一确需修改的，编制机关应当报经原批准机关同意后，按照原批准程序办理：」
-/
def check_9df9ff1376d5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9df9ff1376d5_22 (x1 x2 x3 x4 : Bool) :
    check_9df9ff1376d5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9df9ff1376d5_22, and_assoc]
example : (check_9df9ff1376d5_22 false false false false, check_9df9ff1376d5_22 false false false true, check_9df9ff1376d5_22 true false false false) =
    (false, true, true) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第三十条　任何单位和个人不得破坏历史文化名镇、名村和传统村落的文物古迹、历史建筑、传统建筑、古树名木或者红色资源。
禁止在市级历史文化名镇、名村和传统村落风貌协调区内从事下列行为：
（一）破坏地形地貌、传统格局、历史风貌；
（二）破坏川西林盘、山川水系等自然生态环境；
（三）设置危害历史遗存安全的产业业态；
（四）法律、法规及保护规划禁止的其他行为。
禁止行为 · 「禁止在市级历史文化名镇、名村和传统村落风貌协调区内从事下列行为：」
-/
def check_9df9ff1376d5_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9df9ff1376d5_30 (x1 x2 x3 x4 : Bool) :
    check_9df9ff1376d5_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9df9ff1376d5_30, and_assoc]
example : (check_9df9ff1376d5_30 false false false false, check_9df9ff1376d5_30 false false false true, check_9df9ff1376d5_30 true false false false) =
    (false, true, true) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第三十三条　违反本条例第二十四条规定，在市级历史文化名镇、名村和传统村落风貌协调区内，擅自拆除、迁建传统建筑的，由区（市）县人民政府确定的行政执法主体责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处二万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9df9ff1376d5_33 := inBand 2000000 10000000
theorem rule_9df9ff1376d5_33 (fen : Nat) :
    check_9df9ff1376d5_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9df9ff1376d5_33 1999999, check_9df9ff1376d5_33 2000000, check_9df9ff1376d5_33 10000000, check_9df9ff1376d5_33 10000001) =
    (false, true, true, false) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第三十四条　违反本条例第二十五条第一款规定，在市级历史文化名镇、名村和传统村落风貌协调区内，违反保护规划要求新建、改建、扩建、修缮和装饰装修建（构）筑物的，由区（市）县人民政府确定的行政执法主体责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
前款规定行为属于违法用地或者违法建设的，按照土地、城乡规划管理领域法律、法规的规定处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9df9ff1376d5_34 := inBand 1000000 5000000
theorem rule_9df9ff1376d5_34 (fen : Nat) :
    check_9df9ff1376d5_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9df9ff1376d5_34 999999, check_9df9ff1376d5_34 1000000, check_9df9ff1376d5_34 5000000, check_9df9ff1376d5_34 5000001) =
    (false, true, true, false) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第三十五条　违反本条例第二十九条第二款规定，在市级历史文化名镇、名村和传统村落范围内，擅自设置、移动、涂改或者损毁保护标志牌的，由区（市）县人民政府确定的行政执法主体责令限期恢复原状；逾期不恢复的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9df9ff1376d5_35 := inBand 200000 1000000
theorem rule_9df9ff1376d5_35 (fen : Nat) :
    check_9df9ff1376d5_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9df9ff1376d5_35 199999, check_9df9ff1376d5_35 200000, check_9df9ff1376d5_35 1000000, check_9df9ff1376d5_35 1000001) =
    (false, true, true, false) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第三十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_9df9ff1376d5_39 := reached 20230101
theorem rule_9df9ff1376d5_39 (d : Nat) (h : check_9df9ff1376d5_39 d) (later : Nat) (le : d ≤ later) :
    check_9df9ff1376d5_39 later := reached_later h le
example : ¬ check_9df9ff1376d5_39 20221231 ∧ check_9df9ff1376d5_39 20230101 := by
  unfold check_9df9ff1376d5_39 reached
  decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第二十条　市和区（市）县古树名木主管部门在接到古树名木遭受损害或者长势衰弱报告后，应当立即采取抢救措施，并在五个工作日内，组织专家和技术人员现场调查，查明原因和责任。
工作日数余量 · 「五个工作日内」
-/
def check_986f4c53a5f9_20 := remaining .workday 5
theorem rule_986f4c53a5f9_20 (used : Nat) :
    (∃ r : Int, check_986f4c53a5f9_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_986f4c53a5f9_20 .workday 4, check_986f4c53a5f9_20 .workday 5, check_986f4c53a5f9_20 .workday 6, check_986f4c53a5f9_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第二十三条　禁止下列损害古树名木及损坏其附属设施的行为：
（一）在古树名木保护范围内挖坑取土、动用明火、排放废气、倾倒污水污物、堆物、封砌地面、埋设地下管线；
（二）攀树、折枝、剥损树皮，刻划、钉钉、拴绳挂物；
（三）擅自移动或者损毁古树名木保护牌以及保护设施；
（四）借用树干做支撑物或者倚树搭棚；
（五）其他损害行为。
禁止行为 · 「禁止下列损害古树名木及损坏其附属设施的行为：」
-/
def check_986f4c53a5f9_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_986f4c53a5f9_23 (x1 x2 x3 x4 x5 : Bool) :
    check_986f4c53a5f9_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_986f4c53a5f9_23, and_assoc]
example : (check_986f4c53a5f9_23 false false false false false, check_986f4c53a5f9_23 false false false false true, check_986f4c53a5f9_23 true false false false false) =
    (false, true, true) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第二十六条　禁止擅自移植古树名木。
有下列情形之一的，可以申请对古树名木进行移植，实行异地保护：
（一）原生长环境发生改变不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）古树名木可能对公众生命安全造成危害，且无法采取防护措施消除隐患的；
（三）因国家和四川省重点建设项目确实无法避让且无法对古树名木进行有效保护的。
任一情形 · 「有下列情形之一的，可以申请对古树名木进行移植，实行异地保护：」
-/
def check_986f4c53a5f9_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_986f4c53a5f9_26 (x1 x2 x3 : Bool) :
    check_986f4c53a5f9_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_986f4c53a5f9_26, and_assoc]
example : (check_986f4c53a5f9_26 false false false, check_986f4c53a5f9_26 false false true, check_986f4c53a5f9_26 true false false) =
    (false, true, true) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第三十一条　古树名木日常养护责任人拒不履行养护责任书约定的养护职责，有下列情形之一的，由古树名木主管部门责令限期改正，并按照下列规定处以罚款：
（一）造成古树名木损害的，处以每株五百元以上二千元以下罚款；
（二）造成古树名木死亡的，处以每株一万元以上三万元以下罚款。
任一情形 · 「古树名木日常养护责任人拒不履行养护责任书约定的养护职责，有下列情形之一的，由古树名木主管部门责令限期改正，并按照下列规定处以罚款：」
-/
def check_986f4c53a5f9_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_986f4c53a5f9_31 (x1 x2 : Bool) :
    check_986f4c53a5f9_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_986f4c53a5f9_31]
example : (check_986f4c53a5f9_31 false false, check_986f4c53a5f9_31 false true, check_986f4c53a5f9_31 true false) =
    (false, true, true) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第三十二条　违反本规定第二十一条第一款规定，擅自处理疑似死亡古树名木的，由古树名木主管部门处以每株二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_986f4c53a5f9_32 := inBand 200000 1000000
theorem rule_986f4c53a5f9_32 (fen : Nat) :
    check_986f4c53a5f9_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_986f4c53a5f9_32 199999, check_986f4c53a5f9_32 200000, check_986f4c53a5f9_32 1000000, check_986f4c53a5f9_32 1000001) =
    (false, true, true, false) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第三十六条　本规定自2021年6月1日起施行。
施行日 · 「本规定自2021年6月1日起施行。」
-/
def check_986f4c53a5f9_36 := reached 20210601
theorem rule_986f4c53a5f9_36 (d : Nat) (h : check_986f4c53a5f9_36 d) (later : Nat) (le : d ≤ later) :
    check_986f4c53a5f9_36 later := reached_later h le
example : ¬ check_986f4c53a5f9_36 20210531 ∧ check_986f4c53a5f9_36 20210601 := by
  unfold check_986f4c53a5f9_36 reached
  decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第二十四条　修剪公共绿地上乔灌木的，应当执行乔灌木修剪技术规范，不得过度、超强度修剪，不得毁坏树木。
管理养护责任人应当定期检查树木生长情况。有下列情形之一的，应当按照兼顾公共安全和树木正常生长的原则及时组织修剪：
（一）因树木生长严重影响他人采光、通风，且利害关系人提出修剪要求的；
（二）遮蔽城市道路照明设施，遮挡交通信号灯、交通标志标线或者监控设备的；
（三）影响架空线、管线、交通设施等公共设施使用安全或者交通秩序管理的；
（四）树木自身养护需要。
因不可抗力致使树木倾倒危及公共安全的，管理养护责任人或者其他有关单位可以先行修剪、扶正或者砍伐树木，及时排除安全隐患。
因前款事由砍伐树木的，应当在三个工作日内报告园林绿化主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_09c8087cfe6e_24 := remaining .workday 3
theorem rule_09c8087cfe6e_24 (used : Nat) :
    (∃ r : Int, check_09c8087cfe6e_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_09c8087cfe6e_24 .workday 2, check_09c8087cfe6e_24 .workday 3, check_09c8087cfe6e_24 .workday 4, check_09c8087cfe6e_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第二十五条　禁止擅自占用园林绿地；禁止破坏园林绿地范围内的地形地貌、水体和植被。
因公共利益需要临时占用园林绿地的，在锦江区、青羊区、金牛区、武侯区、成华区和市人民政府确定的特定区域内，由市园林绿化主管部门批准；在其他区域的，由所在地区（市）县园林绿化主管部门批准。
临时占用园林绿地的，应当按照批准占用的面积和期限归还，并恢复原貌。
临时占用园林绿地期限不得超过一年。期满后确需继续占用的，经批准最长可以延期一年。
因抢险救灾、交通管制、处理事故等紧急情况临时占用园林绿地的，应当在紧急情况解除后五个工作日内向园林绿化主管部门补办手续。
工作日数余量 · 「五个工作日内」
-/
def check_09c8087cfe6e_25 := remaining .workday 5
theorem rule_09c8087cfe6e_25 (used : Nat) :
    (∃ r : Int, check_09c8087cfe6e_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_09c8087cfe6e_25 .workday 4, check_09c8087cfe6e_25 .workday 5, check_09c8087cfe6e_25 .workday 6, check_09c8087cfe6e_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第三十条　禁止任何单位和个人在园林绿地内从事下列行为：
（一）穿行绿篱、爬树、摇树、攀枝、采花、采果、剥皮、摘笋或者刻划树木；
（二）
采用钉钉子等损害树木的方式固定树木以及在树木上架电线、拴绳挂物或者拴系牲畜；
（三）倾倒垃圾污物、取土、挖沙、采石、铲草、捕鸟、葬坟或者放牧；
（四）停放车辆、堆放物料、倚树堆物搭棚或者圈围树木；
（五）其他损害树木、园林绿地、破坏绿化成果的行为。
禁止行为 · 「禁止任何单位和个人在园林绿地内从事下列行为：」
-/
def check_09c8087cfe6e_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_09c8087cfe6e_30 (x1 x2 x3 x4 x5 : Bool) :
    check_09c8087cfe6e_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_09c8087cfe6e_30, and_assoc]
example : (check_09c8087cfe6e_30 false false false false false, check_09c8087cfe6e_30 false false false false true, check_09c8087cfe6e_30 true false false false false) =
    (false, true, true) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第三十三条　违反本条例第二十四条第一款规定，造成树木损坏的，由城市管理综合行政执法部门责令赔偿损失，并处损毁乔木赔偿金额一倍以上两倍以下、灌木面积每平方米二千元以上五千元以下的罚款。
违反本条例第二十五条第一款规定，擅自占用园林绿地的，由城市管理综合行政执法部门责令改正，限期退还，恢复原状，赔偿损失，并处赔偿金额一倍以上三倍以下的罚款；破坏园林绿地范围内的地形地貌、水体和植被的，由城市管理综合行政执法部门责令赔偿损失，并处五千元以上一万元以下的罚款。
违反本条例第二十七条第一款或者第二十八条第一款规定，擅自移植或者砍伐树木的，由城市管理综合行政执法部门责令赔偿损失，并处赔偿金额一倍以上两倍以下的罚款。
违反本条例第二十七条第三款规定，造成树木死亡的，由城市管理综合行政执法部门处以赔偿金额一倍以上两倍以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_09c8087cfe6e_33 := inBand 200000 500000
theorem rule_09c8087cfe6e_33 (fen : Nat) :
    check_09c8087cfe6e_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_09c8087cfe6e_33 199999, check_09c8087cfe6e_33 200000, check_09c8087cfe6e_33 500000, check_09c8087cfe6e_33 500001) =
    (false, true, true, false) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第三十四条　在公共绿地内从事本条例第三十条规定各项行为之一的，由城市管理综合行政执法部门责令改正，给予警告；拒不改正的，按照下列规定处理：
（一）有第一项规定行为之一的，处以五十元的罚款；
（二）有第二项规定行为之一的，处以二百元的罚款；
（三）有第三项规定行为之一的，处以五百元的罚款；
（四）有第四项规定行为之一的，处以五百元以上二千元以下的罚款。
前款规定行为，造成树木损坏、绿地毁坏等严重后果的，由城市管理综合行政执法部门按照本条例第三十三条第一款至第三款的规定处理。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_09c8087cfe6e_34 := inBand 50000 200000
theorem rule_09c8087cfe6e_34 (fen : Nat) :
    check_09c8087cfe6e_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_09c8087cfe6e_34 49999, check_09c8087cfe6e_34 50000, check_09c8087cfe6e_34 200000, check_09c8087cfe6e_34 200001) =
    (false, true, true, false) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第三十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_09c8087cfe6e_37 := reached 20200101
theorem rule_09c8087cfe6e_37 (d : Nat) (h : check_09c8087cfe6e_37 d) (later : Nat) (le : d ≤ later) :
    check_09c8087cfe6e_37 later := reached_later h le
example : ¬ check_09c8087cfe6e_37 20191231 ∧ check_09c8087cfe6e_37 20200101 := by
  unfold check_09c8087cfe6e_37 reached
  decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第十一条　有下列情形之一的，民政部门应当根据管理权限按照第十条规定的程序启动更名程序：
（一）在市辖区和市人民政府确定的特定区域范围内或者其他区域县级行政区划范围内同类地名重名的；
（二）因行政区划调整，需要变更区（市）县、镇（街道）、村（社区）等名称的；
（三）依照法律法规应当依法更名的其他情形。
任一情形 · 「有下列情形之一的，民政部门应当根据管理权限按照第十条规定的程序启动更名程序：」
-/
def check_9d4a7a2729ee_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9d4a7a2729ee_11 (x1 x2 x3 : Bool) :
    check_9d4a7a2729ee_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9d4a7a2729ee_11, and_assoc]
example : (check_9d4a7a2729ee_11 false false false, check_9d4a7a2729ee_11 false false true, check_9d4a7a2729ee_11 true false false) =
    (false, true, true) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第十四条　有下列情形之一的，民政部门应当根据管理权限启动注销原地名程序：
（一）因行政区划调整、城市建设或者自然变化而消失的地名；
（二）原有地名已经更名的。
任一情形 · 「有下列情形之一的，民政部门应当根据管理权限启动注销原地名程序：」
-/
def check_9d4a7a2729ee_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9d4a7a2729ee_14 (x1 x2 : Bool) :
    check_9d4a7a2729ee_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9d4a7a2729ee_14]
example : (check_9d4a7a2729ee_14 false false, check_9d4a7a2729ee_14 false true, check_9d4a7a2729ee_14 true false) =
    (false, true, true) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第十五条　本条例所称标准地名是指符合地名管理相关规定，并经市和区（市）县人民政府或者专业部门依法批准的地名。
本条例实施前经市和区（市）县民政部门认定，仍在使用的地名，视为标准地名。
标准地名自批准后五个工作日内，由民政部门或者相关部门以及专业部门向社会公布。
工作日数余量 · 「五个工作日内」
-/
def check_9d4a7a2729ee_15 := remaining .workday 5
theorem rule_9d4a7a2729ee_15 (used : Nat) :
    (∃ r : Int, check_9d4a7a2729ee_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9d4a7a2729ee_15 .workday 4, check_9d4a7a2729ee_15 .workday 5, check_9d4a7a2729ee_15 .workday 6, check_9d4a7a2729ee_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第十九条　地名标志的设置应当在标准地名公布之日起三十个工作日内完成。
地名标志的设置与管理应当符合国家标准和相关规定，地名标志应当设置在适当、明显且不被遮蔽的位置，不得突破建筑物外立面轮廓线设置，并保持地名标志内容准确、清晰和标志牌完好。
地名标志不得承载广告。
工作日数余量 · 「三十个工作日内」
-/
def check_9d4a7a2729ee_19 := remaining .workday 30
theorem rule_9d4a7a2729ee_19 (used : Nat) :
    (∃ r : Int, check_9d4a7a2729ee_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_9d4a7a2729ee_19 .workday 29, check_9d4a7a2729ee_19 .workday 30, check_9d4a7a2729ee_19 .workday 31, check_9d4a7a2729ee_19 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第二十二条　民政部门应当会同有关部门加强对地名标识标牌设置管理情况的监督检查。有下列情形之一的，应当责令地名标志设置单位限期改正：
（一）标准地名公布后，未在规定时间内设置相关地名标志的；
（二）地名标志未使用标准地名、不符合强制性国家标准或者书写、拼写不规范的；
（三）地名已经更名，地名标志未相应更新的；
（四）地名标志锈蚀破损、字迹模糊不清或者残缺不全的；
（五）地名标志设置位置不当的；
（六）利用地名标志承载户外广告的；
（七）应当改正的其他情形。
任一情形 · 「有下列情形之一的，应当责令地名标志设置单位限期改正：」
-/
def check_9d4a7a2729ee_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9d4a7a2729ee_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9d4a7a2729ee_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9d4a7a2729ee_22, and_assoc]
example : (check_9d4a7a2729ee_22 false false false false false false false, check_9d4a7a2729ee_22 false false false false false false true, check_9d4a7a2729ee_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第三十四条　违反本条例第十条第一款第（六）项规定，住宅、商场、写字楼、宾馆等大型建筑物（群）公开使用未经备案名称或者使用与备案不一致名称的，由区（市）县民政部门责令限期改正；逾期不改正的，处以一万元以上二万元以下罚款。
违反本条例第十八条第二款规定，房地产广告经营者、发布者未对广告内容进行核对，发布广告的建筑物名称与备案名称不一致的，由区（市）县民政部门移交同级市场监管部门责令广告经营者、发布者停止发布，逾期不改的，可以处一万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_9d4a7a2729ee_34 := inBand 1000000 2000000
theorem rule_9d4a7a2729ee_34 (fen : Nat) :
    check_9d4a7a2729ee_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_9d4a7a2729ee_34 999999, check_9d4a7a2729ee_34 1000000, check_9d4a7a2729ee_34 2000000, check_9d4a7a2729ee_34 2000001) =
    (false, true, true, false) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第二十三条　法规案有下列情形之一的，在提请审议前，提案人、起草责任单位应当组织立法论证、立法听证、社会稳定风险评估，并将论证报告、听证报告、社会稳定风险评估报告作为法规案的附件一并报送：
（一）对有关事项进行必要性、可行性评价的，应当组织开展立法论证；
（二）拟在法定权限内新设行政许可、行政处罚、行政强制措施的，存在重大意见分歧或者涉及利益关系重大调整的，以及其他涉及行政管理部门与管理相对人之间重大利害关系的，应当组织开展立法听证；
（三）涉及改革发展稳定大局、关系人民群众切身利益的，应当组织开展社会稳定风险评估。
任一情形 · 「法规案有下列情形之一的，在提请审议前，提案人、起草责任单位应当组织立法论证、立法听证、社会稳定风险评估，并将论证报告、听证报告、社会稳定风险评估报告作为法规案的附件一并报送：」
-/
def check_13842227fe27_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_13842227fe27_23 (x1 x2 x3 : Bool) :
    check_13842227fe27_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_13842227fe27_23, and_assoc]
example : (check_13842227fe27_23 false false false, check_13842227fe27_23 false false true, check_13842227fe27_23 true false false) =
    (false, true, true) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第二十六条　法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草责任单位应当向有关专门委员会以及常务委员会法制工作机构报送法规草案文本、起草说明和参阅材料。有关专门委员会应当在收到之日起十日内，对法规草案进行审议。常务委员会法制工作机构应当对法规草案进行研究。
有关专门委员会、常务委员会法制工作机构一致认为法规草案符合本条例规定的，有关专门委员会应当建议主任会议决定列入常务委员会会议议程。
有关专门委员会或者常务委员会法制工作机构认为法规草案存在下列问题之一的，应当向起草责任单位提出修改、补充完善的意见，起草责任单位应当及时修改、补充完善：
（一）与上位法相抵触的；
（二）基本重复上位法的；
（三）照搬外地法规条文且不符合本市实际的；
（四）重大问题争议未解决的；
（五）内容可操作性不强的；
（六）明显不符合立法技术规范的；
（七）未按照本条例第二十二条第二款规定征求意见的；
（八）未按照本条例第二十三条规定组织论证、听证、社会稳定风险评估的；
（九）其他应当修改、补充完善的问题。
法规草案经修改、补充完善后仍存在本条第三款规定情形的，由有关专门委员会报主任会议决定建议提案人进一步修改、补充完善后再向常务委员会提出。
日数余量 · 「十日内」
-/
def check_13842227fe27_26 := remaining .day 10
theorem rule_13842227fe27_26 (used : Nat) :
    (∃ r : Int, check_13842227fe27_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13842227fe27_26 .day 9, check_13842227fe27_26 .day 10, check_13842227fe27_26 .day 11, check_13842227fe27_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第四十六条　列入常务委员会会议议程的法规案，有关专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。有下列情形之一的，有关专门委员会和常务委员会工作机构应当组织立法论证、立法听证，并将论证、听证情况向常务委员会报告：
（一）有关问题需要进行必要性、可行性评价的，应当组织开展立法论证，听取有关专家、部门和市人民代表大会代表等方面的意见；
（二）有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当组织开展立法听证，听取有关基层和群体代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见。
任一情形 · 「有下列情形之一的，有关专门委员会和常务委员会工作机构应当组织立法论证、立法听证，并将论证、听证情况向常务委员会报告：」
-/
def check_13842227fe27_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_13842227fe27_46 (x1 x2 : Bool) :
    check_13842227fe27_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_13842227fe27_46]
example : (check_13842227fe27_46 false false, check_13842227fe27_46 false true, check_13842227fe27_46 true false) =
    (false, true, true) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第五十三条　法规有下列情形之一的，常务委员会应当按照本章规定的程序进行解释：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用法规依据的。
任一情形 · 「法规有下列情形之一的，常务委员会应当按照本章规定的程序进行解释：」
-/
def check_13842227fe27_53 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_13842227fe27_53 (x1 x2 : Bool) :
    check_13842227fe27_53 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_13842227fe27_53]
example : (check_13842227fe27_53 false false, check_13842227fe27_53 false true, check_13842227fe27_53 true false) =
    (false, true, true) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第三十条　总体规划、村规划、专项规划和控制性详细规划的草案以及修改方案，在报送批准前，组织编制机关应当进行评估、论证或者听证，并予以公告。控制性详细规划修改方案的公告时间不得少于十日，其他草案和修改方案的公告时间不少于三十日。公告期间收集的公众意见，组织编制机关应当归纳研究后予以处理。
总体规划、村规划、专项规划和控制性详细规划的草案以及修改方案自批准后二十日内应当向社会公布，运用政府网站和固定场所进行公布的，公布的时间不得少于三十日，在规划期内应当纳入政府信息公开渠道，向社会公开。但法律、法规规定不得公开的内容除外。
城乡规划信息公开的具体办法由市人民政府另行制定。
日数余量 · 「二十日内」
-/
def check_e8fa2328d344_30 := remaining .day 20
theorem rule_e8fa2328d344_30 (used : Nat) :
    (∃ r : Int, check_e8fa2328d344_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e8fa2328d344_30 .day 19, check_e8fa2328d344_30 .day 20, check_e8fa2328d344_30 .day 21, check_e8fa2328d344_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第六十六条　有下列行为之一的，由上级人民政府责令改正，通报批评，依法追究责任：
（一）应当编制城乡规划而未按照本条例规定编制，或者擅自下放城乡规划编制、审批、修改权限的；
（二）未按照本条例规定的程序组织编制、审批、修改城乡规划的；
（三）委托不具有相应资质等级的单位编制、修改城乡规划的。
任一情形 · 「有下列行为之一的，由上级人民政府责令改正，通报批评，依法追究责任：」
-/
def check_e8fa2328d344_66 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e8fa2328d344_66 (x1 x2 x3 : Bool) :
    check_e8fa2328d344_66 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e8fa2328d344_66, and_assoc]
example : (check_e8fa2328d344_66 false false false, check_e8fa2328d344_66 false false true, check_e8fa2328d344_66 true false false) =
    (false, true, true) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第六十七条　城乡规划主管部门有下列行为之一的，由有权机关依据职权责令改正，通报批评，依法追究责任：
（一）超越职权或者对不符合规定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、建设工程规划核实意见书的；
（二）对符合规定条件的申请人未在规定期限内核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、建设工程规划核实意见书的；
（三）未按法定程序核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、建设工程规划核实意见书的；
（四）未按规划核发选址意见书的；
（五）未按控制性详细规划及规划管理技术规定或者乡村规划提出规划条件的；
（六）批准变更的规划条件不符合控制性详细规划及规划管理技术规定的、未将依法变更后的规划条件予以公示的；
（七）未按规划条件审查建设工程设计方案，核发建设工程规划许可证的；
（八）未依法对建设工程规划许可证、乡村建设规划许可证的许可内容予以公布的；
（九）同意修改建设工程规划许可证、乡村建设规划许可证及其附图、附件前，未按规定听取利害关系人意见的；
（十）未依据规划条件、建设工程规划许可证及其附图、附件，对建设工程予以核实的；
（十一）办理规划许可手续前，未对历史文化街区保护范围内的建设工程设计方案组织专家论证并公告的。
任一情形 · 「城乡规划主管部门有下列行为之一的，由有权机关依据职权责令改正，通报批评，依法追究责任：」
-/
def check_e8fa2328d344_67 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_e8fa2328d344_67 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_e8fa2328d344_67 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_e8fa2328d344_67, and_assoc]
example : (check_e8fa2328d344_67 false false false false false false false false false false false, check_e8fa2328d344_67 false false false false false false false false false false true, check_e8fa2328d344_67 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第七十一条　建设单位违反本条例第四十七条第二款的规定，未在施工现场等场所设置建设工程规划公示牌的，由城乡规划主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e8fa2328d344_71 := inBand 1000000 3000000
theorem rule_e8fa2328d344_71 (fen : Nat) :
    check_e8fa2328d344_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e8fa2328d344_71 999999, check_e8fa2328d344_71 1000000, check_e8fa2328d344_71 3000000, check_e8fa2328d344_71 3000001) =
    (false, true, true, false) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第七十三条　未按照建设工程规划许可证或者乡村建设规划许可证进行建设的，由城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以违法建设工程造价百分之五以上百分之十以下的罚款，其中，未增加建筑面积的或者无法计算工程造价的，处以五万元以上二十万元以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处该违法建设工程造价百分之五以上百分之十以下的罚款。
建设工程设计方案的图形表达不符合相关技术经济指标造成实际建设不符合许可要求的，建设单位或者个人承担前款规定的法律责任和其他相关法律责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_e8fa2328d344_73 := inBand 5000000 20000000
theorem rule_e8fa2328d344_73 (fen : Nat) :
    check_e8fa2328d344_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e8fa2328d344_73 4999999, check_e8fa2328d344_73 5000000, check_e8fa2328d344_73 20000000, check_e8fa2328d344_73 20000001) =
    (false, true, true, false) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第七十六条　有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价百分之五十以上一倍以下的罚款：
（一）未按照临时建设工程规划许可进行临时建设的；
（二）擅自改变临时建筑物使用性质的；
（三）临时建筑物超过许可期限不自行拆除的。
任一情形 · 「有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价百分之五十以上一倍以下的罚款：」
-/
def check_e8fa2328d344_76 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e8fa2328d344_76 (x1 x2 x3 : Bool) :
    check_e8fa2328d344_76 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e8fa2328d344_76, and_assoc]
example : (check_e8fa2328d344_76 false false false, check_e8fa2328d344_76 false false true, check_e8fa2328d344_76 true false false) =
    (false, true, true) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第三十四条　有下列情形之一的，乘客可以拒绝支付车费：
（一）运营车辆未按照规定公布收费标准；
（二）运营企业无法提供车票凭证或者车票凭证不符合规定；
（三）运营企业未按规定的收费标准收费。
任一情形 · 「有下列情形之一的，乘客可以拒绝支付车费：」
-/
def check_dcffcea8d02f_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dcffcea8d02f_34 (x1 x2 x3 : Bool) :
    check_dcffcea8d02f_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dcffcea8d02f_34, and_assoc]
example : (check_dcffcea8d02f_34 false false false, check_dcffcea8d02f_34 false false true, check_dcffcea8d02f_34 true false false) =
    (false, true, true) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第四十九条　城市公共汽车客运场站设施的日常管理单位违反本条例第十三条规定，未按照有关标准和规定，对城市公共汽车客运场站设施进行管理和养护的，由城市公共交通主管部门责令改正，处以五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_dcffcea8d02f_49 := inBand 500000 2000000
theorem rule_dcffcea8d02f_49 (fen : Nat) :
    check_dcffcea8d02f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dcffcea8d02f_49 499999, check_dcffcea8d02f_49 500000, check_dcffcea8d02f_49 2000000, check_dcffcea8d02f_49 2000001) =
    (false, true, true, false) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第五十条　违反本条例第十六条或者第十七条规定，危害城市公共汽车车辆、客运服务设施的，由城市公共交通主管部门责令改正，对个人处以两百元以上两千元以下罚款，对单位处以两千元以上两万元以下罚款。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_dcffcea8d02f_50 := inBand 20000 200000
theorem rule_dcffcea8d02f_50 (fen : Nat) :
    check_dcffcea8d02f_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_dcffcea8d02f_50 19999, check_dcffcea8d02f_50 20000, check_dcffcea8d02f_50 200000, check_dcffcea8d02f_50 200001) =
    (false, true, true, false) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第五十一条　违反本条例第十八条规定，未取得线路经营权，擅自从事或者变相从事城市公共汽车客运经营的，由城市公共交通主管部门责令停止经营，没收违法所得，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_dcffcea8d02f_51 := inBand 1000000 3000000
theorem rule_dcffcea8d02f_51 (fen : Nat) :
    check_dcffcea8d02f_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_dcffcea8d02f_51 999999, check_dcffcea8d02f_51 1000000, check_dcffcea8d02f_51 3000000, check_dcffcea8d02f_51 3000001) =
    (false, true, true, false) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第五十二条　违反本条例第二十二条规定，未按规定报送运营数据、统计报表和年度会计报告等材料或者信息的，由城市公共交通主管部门责令改正，处以五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_dcffcea8d02f_52 := inBand 50000 200000
theorem rule_dcffcea8d02f_52 (fen : Nat) :
    check_dcffcea8d02f_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_dcffcea8d02f_52 49999, check_dcffcea8d02f_52 50000, check_dcffcea8d02f_52 200000, check_dcffcea8d02f_52 200001) =
    (false, true, true, false) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第五十三条　运营企业违反本条例第二十三条、第二十四条、第二十六条或者第二十七条规定，有下列行为之一的，由城市公共交通主管部门责令改正，处以五千元以上一万元以下罚款：
（一）擅自调整核准的线路、站点、运营间隔、首末班次时间和票价；
（二）投入运营的车辆不符合第二十三条规定；
（三）未按照城市公共交通主管部门的要求和应急预案及时组织车辆、人员进行应急运输；
（四）使用不符合第二十七条规定要求的人员担任驾驶员、乘务员。
任一情形 · 「运营企业违反本条例第二十三条、第二十四条、第二十六条或者第二十七条规定，有下列行为之一的，由城市公共交通主管部门责令改正，处以五千元以上一万元以下罚款：」
-/
def check_dcffcea8d02f_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dcffcea8d02f_53 (x1 x2 x3 x4 : Bool) :
    check_dcffcea8d02f_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dcffcea8d02f_53, and_assoc]
example : (check_dcffcea8d02f_53 false false false false, check_dcffcea8d02f_53 false false false true, check_dcffcea8d02f_53 true false false false) =
    (false, true, true) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第六十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_dcffcea8d02f_61 := reached 20220101
theorem rule_dcffcea8d02f_61 (d : Nat) (h : check_dcffcea8d02f_61 d) (later : Nat) (le : d ≤ later) :
    check_dcffcea8d02f_61 later := reached_later h le
example : ¬ check_dcffcea8d02f_61 20211231 ∧ check_dcffcea8d02f_61 20220101 := by
  unfold check_dcffcea8d02f_61 reached
  decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文
第六十条　本条例自2019年8月1日起施行。
施行日 · 「本条例自2019年8月1日起施行。」
-/
def check_9bd4cf5abcf3_60 := reached 20190801
theorem rule_9bd4cf5abcf3_60 (d : Nat) (h : check_9bd4cf5abcf3_60 d) (later : Nat) (le : d ≤ later) :
    check_9bd4cf5abcf3_60 later := reached_later h le
example : ¬ check_9bd4cf5abcf3_60 20190731 ∧ check_9bd4cf5abcf3_60 20190801 := by
  unfold check_9bd4cf5abcf3_60 reached
  decide

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文
第四十条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_8b551e7085db_40 := reached 20260601
theorem rule_8b551e7085db_40 (d : Nat) (h : check_8b551e7085db_40 d) (later : Nat) (le : d ≤ later) :
    check_8b551e7085db_40 later := reached_later h le
example : ¬ check_8b551e7085db_40 20260531 ∧ check_8b551e7085db_40 20260601 := by
  unfold check_8b551e7085db_40 reached
  decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文
第二十七条　禁止实施下列行为：
（一）擅自迁移、拆除城市照明设施或者将其挪作他用；
（二）擅自在城市照明设施上架设线缆、安置其他设施或者接用电源；
（三）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（四）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告或者装饰物；
（五）在城市照明设施上刻划、涂污；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_3c7f56a488ab_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3c7f56a488ab_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3c7f56a488ab_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3c7f56a488ab_27, and_assoc]
example : (check_3c7f56a488ab_27 false false false false false false, check_3c7f56a488ab_27 false false false false false true, check_3c7f56a488ab_27 true false false false false false) =
    (false, true, true) := by decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文
第二十九条　有本条例第二十七条禁止行为之一的，由城市管理综合行政执法部门责令改正，并对个人处二百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款；影响城市照明设施安全或者正常运行的，由城市管理综合行政执法部门对个人处五百元以上一千元以下罚款，对单位处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3c7f56a488ab_29 := inBand 20000 50000
theorem rule_3c7f56a488ab_29 (fen : Nat) :
    check_3c7f56a488ab_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3c7f56a488ab_29 19999, check_3c7f56a488ab_29 20000, check_3c7f56a488ab_29 50000, check_3c7f56a488ab_29 50001) =
    (false, true, true, false) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第二十条　城市管理综合行政执法人员有下列情形之一的，应当自行回避：
（一）是当事人或者当事人的近亲属；
（二）本人或者近亲属与案件有利害关系；
（三）与当事人有其他关系，可能影响案件公正处理的。
有前款规定情形之一，当事人及其法定代理人有权申请回避，并说明理由。
对当事人及其法定代理人提出的回避申请，城市管理综合行政执法部门应当在收到申请之日起二日内作出决定并告知申请人。
执法人员的回避，由城市管理综合行政执法部门的负责人决定；回避决定作出前，执法人员不能停止对案件的查处。
日数余量 · 「二日内」
-/
def check_0828bd8d83dc_20 := remaining .day 2
theorem rule_0828bd8d83dc_20 (used : Nat) :
    (∃ r : Int, check_0828bd8d83dc_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_0828bd8d83dc_20 .day 1, check_0828bd8d83dc_20 .day 2, check_0828bd8d83dc_20 .day 3, check_0828bd8d83dc_20 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第二十四条　城市管理综合行政执法部门在证据可能灭失或者以后难以取得的情况下，经部门负责人批准，可以先行登记保存。
对先行登记保存的证据，城市管理综合行政执法部门应当在七日内作出处理决定，逾期不作出处理决定的，先行登记保存措施自动解除。
日数余量 · 「七日内」
-/
def check_0828bd8d83dc_24 := remaining .day 7
theorem rule_0828bd8d83dc_24 (used : Nat) :
    (∃ r : Int, check_0828bd8d83dc_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0828bd8d83dc_24 .day 6, check_0828bd8d83dc_24 .day 7, check_0828bd8d83dc_24 .day 8, check_0828bd8d83dc_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第二十七条　城市管理综合行政执法部门应当妥善保管扣押物品，不得使用或者损毁。涉案物品依法应当移送其他部门处理的，应当及时移送。
被扣押的物品易腐烂、变质的，城市管理综合行政执法部门应当通知当事人在二日内到指定地点接受处理；逾期不接受处理的，可以在登记后拍卖、变卖；无法拍卖、变卖的，可以在留存证据后销毁。
解除扣押后，城市管理综合行政执法部门应当通知当事人及时认领。当事人逾期不认领或者当事人难以查明的，城市管理综合行政执法部门应当及时发布认领公告，自公告发布之日起六十日内无人认领的，城市管理综合行政执法部门可以采取拍卖、变卖等方式妥善处置，拍卖、变卖所得款项应当依照规定上缴国库。
日数余量 · 「自公告发布之日起六十日内」
-/
def check_0828bd8d83dc_27 := remaining .day 60
theorem rule_0828bd8d83dc_27 (used : Nat) :
    (∃ r : Int, check_0828bd8d83dc_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0828bd8d83dc_27 .day 59, check_0828bd8d83dc_27 .day 60, check_0828bd8d83dc_27 .day 61, check_0828bd8d83dc_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第三十七条　本市建立城市管理综合行政执法信息互联共享机制。城市管理综合行政执法部门应当与其他有关部门及时通报行政执法信息和相关行政管理信息。
市和区（市）县人民政府有关部门作出与城市管理综合行政执法相关的行政许可决定的，应当自决定作出之日起五日内将有关情况告知同级城市管理综合行政执法部门。
市和区（市）县城市管理综合行政执法部门作出的与行政审批相关的行政处罚的，应当自行政处罚决定作出之日起五日内将有关情况告知审批部门。
城市管理综合行政执法部门查处违法行为，需要向其他部门和单位查询、复印档案等有关资料的，其他部门和单位应当提供。
日数余量 · 「自决定作出之日起五日内」
-/
def check_0828bd8d83dc_37 := remaining .day 5
theorem rule_0828bd8d83dc_37 (used : Nat) :
    (∃ r : Int, check_0828bd8d83dc_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0828bd8d83dc_37 .day 4, check_0828bd8d83dc_37 .day 5, check_0828bd8d83dc_37 .day 6, check_0828bd8d83dc_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第四十五条　城市管理综合行政执法部门及其行政执法人员有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的；
（二）截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的；
（三）包庇、纵容违法行为人的；
（四）利用职务上的便利，索要、收受当事人财物的；
（五）要求当事人承担超出法律、法规规定义务的；
（六）欺骗、引诱当事人实施违法行为的；
（七）其他违反法律、法规规定的情形。
任一情形 · 「城市管理综合行政执法部门及其行政执法人员有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_0828bd8d83dc_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0828bd8d83dc_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0828bd8d83dc_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0828bd8d83dc_45, and_assoc]
example : (check_0828bd8d83dc_45 false false false false false false false, check_0828bd8d83dc_45 false false false false false false true, check_0828bd8d83dc_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第六十五条　城市轨道交通运营单位违反本条例规定，有下列第一至七项规定情形之一的，由市交通运输主管部门责令改正，予以警告，并处五千元以上三万元以下罚款；有下列第八至十三项规定情形之一的，由市交通运输主管部门责令改正，予以警告，并处三千元以上一万元以下罚款；造成严重后果的，依法追究相关责任人的责任：
（一）未制定突发事件应急处置预案，未建立应急救援组织，或者未定期组织应急处置培训和应急演练的；
（二）未建立驾驶、调度和站务等主要岗位的服务作业标准以及车站、列车、设施设备和线路运营管理标准的；
（三）未定期进行安全生产检查，或者未按规定对安全生产隐患进行排查及整改的；
（四）未对从业人员进行安全教育和培训，或者主要行车岗位工作人员以及特种作业、特种设备操作人员无证上岗的；
（五）未按规定设置、配置各类标志、器材、设备，或者未定期检查、维护标志、器材、设施设备的；
（六）发生运行故障，暂时无法恢复运行，未组织乘客疏散和换乘的；
（七）在客流量激增，可能危及运营安全的情况下，未采取限制客流量的临时措施的；
（八）停止运营，未及时向交通运输主管部门报告和向社会公告的；
（九）未在车站醒目处公布首末班车行车时刻和换乘指示的；
（十）调整首末班车行车时间或者因故延误，未及时告知乘客的；
（十一）未建立投诉受理制度或者未依法处理乘客投诉的；
（十二）经市交通运输主管部门查证确属运营单位责任的乘客投诉，每一百万乘客人次超过五次的；
（十三）未遵守运营服务规范和承诺，造成恶劣社会影响的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_41d7b33bcc53_65 := inBand 500000 3000000
theorem rule_41d7b33bcc53_65 (fen : Nat) :
    check_41d7b33bcc53_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_41d7b33bcc53_65 499999, check_41d7b33bcc53_65 500000, check_41d7b33bcc53_65 3000000, check_41d7b33bcc53_65 3000001) =
    (false, true, true, false) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第六十七条　乘客超程乘车的，由城市轨道交通运营单位按其超程部分补收票款。
乘客无票乘车的，由城市轨道交通运营单位按照出（闸）站线网单程最高票价收取票款。有下列情形之一的，由轨道交通运营单位并处一百元以上二百元以下罚款：
（一）冒用他人乘车证件乘车的；
（二）持伪造证件乘车或者采用其他方式逃票的。
任一情形 · 「有下列情形之一的，由轨道交通运营单位并处一百元以上二百元以下罚款：」
-/
def check_41d7b33bcc53_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_41d7b33bcc53_67 (x1 x2 : Bool) :
    check_41d7b33bcc53_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_41d7b33bcc53_67]
example : (check_41d7b33bcc53_67 false false, check_41d7b33bcc53_67 false true, check_41d7b33bcc53_67 true false) =
    (false, true, true) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第六十八条　建设、施工单位或者个人未经依法许可，擅自在城市轨道交通保护区范围内从事建设施工活动的，由规划和自然资源、住建等行业主管部门按照各自职责责令停止施工，恢复原状，消除影响，并按相关法律、法规、规章的规定处理。
建设、施工单位或者个人违反本条例第五十七条第一款、第三款、第四款，未在开工前提交城市轨道交通设施安全保护方案、未按审定的安全保护方案施工的，或者未经城市轨道交通运营单位同意，擅自从事相关作业活动的，或者未委托具备甲级资质的第三方机构进行安全评估的，由规划和自然资源、住建等行业主管部门责令停止作业或者责令限期改正，并处三万元以上二十万元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_41d7b33bcc53_68 := inBand 3000000 20000000
theorem rule_41d7b33bcc53_68 (fen : Nat) :
    check_41d7b33bcc53_68 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_41d7b33bcc53_68 2999999, check_41d7b33bcc53_68 3000000, check_41d7b33bcc53_68 20000000, check_41d7b33bcc53_68 20000001) =
    (false, true, true, false) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文
第四十二条　违反本条例第二十条规定，自建排水设施与市政排水设施擅自接驳的，由排水主管部门责令限期改正，逾期不改正或者造成严重后果的，对单位处十万元以上三十万元以下罚款；对个人处二万元以上十万元以下罚款。
自建排水设施与市政排水设施接驳不符合城镇排水规划及相关规范和标准的，由排水主管部门责令限期改正，逾期不改正或者造成严重后果的，对单位处五万元以上十万元以下罚款；对个人处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_c61c57343173_42 := inBand 10000000 30000000
theorem rule_c61c57343173_42 (fen : Nat) :
    check_c61c57343173_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c61c57343173_42 9999999, check_c61c57343173_42 10000000, check_c61c57343173_42 30000000, check_c61c57343173_42 30000001) =
    (false, true, true, false) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文
第四十三条　违反本条例第二十五条第一款规定，排水许可证有效期届满，建设单位未拆除临时接驳设施并恢复原状的，由排水主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第二十五条第二款规定，建设单位将施工降水排入污水管网的，由排水主管部门责令改正，处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c61c57343173_43 := inBand 1000000 5000000
theorem rule_c61c57343173_43 (fen : Nat) :
    check_c61c57343173_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c61c57343173_43 999999, check_c61c57343173_43 1000000, check_c61c57343173_43 5000000, check_c61c57343173_43 5000001) =
    (false, true, true, false) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第五十八条　违反本条例第二十九条第一款规定的，由生态环境主管部门责令限期拆除；逾期不拆除的，由市、区（市）县人民政府责成有关部门依法拆除，所需费用由违法者承担，并处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_e5d34c41c2db_58 := inBand 10000000 20000000
theorem rule_e5d34c41c2db_58 (fen : Nat) :
    check_e5d34c41c2db_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e5d34c41c2db_58 9999999, check_e5d34c41c2db_58 10000000, check_e5d34c41c2db_58 20000000, check_e5d34c41c2db_58 20000001) =
    (false, true, true, false) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第六十一条　违反本条例第四十一条第一款规定，在禁止焚烧的区域和时段露天焚烧农作物秸秆、落叶、杂草等产生烟尘污染的物质的，由市、区（市）县城市管理综合行政执法部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_e5d34c41c2db_61 := inBand 50000 200000
theorem rule_e5d34c41c2db_61 (fen : Nat) :
    check_e5d34c41c2db_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e5d34c41c2db_61 49999, check_e5d34c41c2db_61 50000, check_e5d34c41c2db_61 200000, check_e5d34c41c2db_61 200001) =
    (false, true, true, false) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第六十二条　违反本条例第四十一条第二款规定的，由市、区（市）县城市管理综合行政执法部门责令改正，对单位处以二万元以上十万元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e5d34c41c2db_62 := inBand 2000000 10000000
theorem rule_e5d34c41c2db_62 (fen : Nat) :
    check_e5d34c41c2db_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e5d34c41c2db_62 1999999, check_e5d34c41c2db_62 2000000, check_e5d34c41c2db_62 10000000, check_e5d34c41c2db_62 10000001) =
    (false, true, true, false) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第六十三条　违反本条例第四十四条规定，拒不执行市人民政府依法发布的重污染天气应急响应措施的，按照下列规定处理：
（一）工业企业拒不执行停产、限产的，拒不执行停止油罐车卸油作业的，由生态环境主管部门责令改正，处以二万元以上十万元以下罚款；
（二）拒不执行停用施工现场部分非道路移动机械的，由生态环境主管部门责令改正，处以每台次五千元以上二万元以下罚款；
（三）拒不执行停止工地土石方作业或者建（构）筑物拆除施工的，拒不执行停止在房屋建设、房屋修缮、大型商业建筑装修、防水作业、外立面改造等作业中使用有机溶剂的，由市、区（市）县城市管理综合行政执法部门责令停止施工，处以五万元以上十万元以下罚款；
（四）拒不执行停止在道路画线、道路沥青铺设等作业中使用有机溶剂的，由相关主管部门责令停止施工，处以五万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e5d34c41c2db_63 := inBand 2000000 10000000
theorem rule_e5d34c41c2db_63 (fen : Nat) :
    check_e5d34c41c2db_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e5d34c41c2db_63 1999999, check_e5d34c41c2db_63 2000000, check_e5d34c41c2db_63 10000000, check_e5d34c41c2db_63 10000001) =
    (false, true, true, false) := by decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文
第二十四条　禁止在大遗址保护范围内从事下列行为：
（一）进行打井、挖塘、挖砂、挖渠、取土、垦荒、建坟、立碑、深翻土地、平整土丘等可能影响文物安全及其环境的活动；
（二）存放易燃、易爆、易腐蚀等危害大遗址安全的物品；
（三）种植危害地下文物安全的植物、作物；
（四）刻划、涂污或者以其他方式故意损坏文物保护设施；
（五）在文物保护设施上攀爬、张贴；
（六）损毁、擅自移动大遗址保护标志；
（七）其他危害大遗址安全的行为。
禁止行为 · 「禁止在大遗址保护范围内从事下列行为：」
-/
def check_0dc2fec6ae05_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0dc2fec6ae05_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0dc2fec6ae05_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0dc2fec6ae05_24, and_assoc]
example : (check_0dc2fec6ae05_24 false false false false false false false, check_0dc2fec6ae05_24 false false false false false false true, check_0dc2fec6ae05_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文
第二十六条　违反本条例第二十四条各项规定，从事相应禁止行为的，按照下列规定予以处罚：
（一）违反该条第一项规定的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处一千元以上三千元以下罚款；造成严重后果的，处一万元以上五万元以下罚款。
（二）违反该条第二项规定的，由公安机关责令改正；造成安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处罚。
（三）违反该条第三项规定的，由有关主管部门责令停止违法行为，并处五百元以上一千元以下罚款。
（四）违反该条第四项、第五项或者第六项规定的，由文物主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0dc2fec6ae05_26 := inBand 100000 300000
theorem rule_0dc2fec6ae05_26 (fen : Nat) :
    check_0dc2fec6ae05_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0dc2fec6ae05_26 99999, check_0dc2fec6ae05_26 100000, check_0dc2fec6ae05_26 300000, check_0dc2fec6ae05_26 300001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第八条　从事巡游车经营的，应当取得巡游出租汽车道路运输经营许可证（以下简称巡游车经营许可证）。
申请巡游车经营许可证，应当符合下列条件：
（一）具备企业法人资格；
（二）有按照本条例第十三条规定取得的车辆经营权；
（三）有与车辆经营权相匹配并符合本条例第十八条第二款规定的营运车辆；
（四）有符合本条例第二十七条规定的驾驶人员；
（五）有与其经营规模相适应的办公场所、管理人员、停车场地和综合服务场所；
（六）有健全、规范的经营管理制度、安全生产管理制度和服务质量保障制度；
（七）法律、法规、规章规定的其他条件。
全部条件 · 「申请巡游车经营许可证，应当符合下列条件：」
-/
def check_113683b3c590_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_113683b3c590_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_113683b3c590_8 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_113683b3c590_8, and_assoc]
example : (check_113683b3c590_8 true true true true true true true, check_113683b3c590_8 true true true true true true false, check_113683b3c590_8 false true true true true true true) =
    (true, false, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第九条　申请人拟从事巡游车经营的，应当向市或者区（市）县交通运输主管部门（以下统称交通运输主管部门）提出申请，并提供符合本条例第八条要求的材料。
交通运输主管部门应当自受理申请之日起十五个工作日内作出许可或者不予许可的决定。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_113683b3c590_9 := remaining .workday 15
theorem rule_113683b3c590_9 (used : Nat) :
    (∃ r : Int, check_113683b3c590_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_113683b3c590_9 .workday 14, check_113683b3c590_9 .workday 15, check_113683b3c590_9 .workday 16, check_113683b3c590_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十一条　巡游车经营者经营许可证期限届满，需要申请延续有效期的，应当在有效期届满六十日前向原许可机关提出申请。原许可机关应当自受理之日起十五个工作日内作出是否准予延续的决定；逾期未作决定的，视为准予延续。
巡游车经营者在规定期限内未申请延续的，原许可机关应当在经营期限届满后注销其巡游车经营许可证。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_113683b3c590_11 := remaining .workday 15
theorem rule_113683b3c590_11 (used : Nat) :
    (∃ r : Int, check_113683b3c590_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_113683b3c590_11 .workday 14, check_113683b3c590_11 .workday 15, check_113683b3c590_11 .workday 16, check_113683b3c590_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十九条　从事网约车经营的，应当取得网络预约出租汽车经营许可证（以下简称网约车经营许可证）。
申请网约车经营许可证，应当符合下列条件：
（一）具备企业法人资格；
（二）具备线上线下服务能力，有开展网约车经营的互联网平台和与经营业务相适应的信息数据交互及处理能力，具备供交通、公安、税务等相关监管部门依法调取查询相关网络数据信息的条件；
（三）网络服务平台数据库应当接入交通运输主管部门监管平台，服务器设置在中华人民共和国境内；
（四）使用电子支付的，应当与银行、非银行支付机构签订提供支付结算服务的协议；
（五）有健全、规范的经营管理制度、安全生产管理制度、服务质量保障制度、网络安全和数据管理制度及安全保护技术措施；
（六）在本市有与经营规模相适应的办公场所、服务机构和管理人员；
（七）法律、法规、规章规定的其他条件。
全部条件 · 「申请网约车经营许可证，应当符合下列条件：」
-/
def check_113683b3c590_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_113683b3c590_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_113683b3c590_19 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_113683b3c590_19, and_assoc]
example : (check_113683b3c590_19 true true true true true true true, check_113683b3c590_19 true true true true true true false, check_113683b3c590_19 false true true true true true true) =
    (true, false, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十二条　网约车经营者需要申请延续网约车经营许可证有效期的，应当自有效期届满六十日前向原许可机关提出申请。原许可机关应当自受理之日起十五个工作日内作出是否准予延续的决定；逾期未作决定的，视为准予延续。
网约车经营者在规定期限内未申请延续的，原许可机关应当在经营期限届满后注销其网约车经营许可证。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_113683b3c590_22 := remaining .workday 15
theorem rule_113683b3c590_22 (used : Nat) :
    (∃ r : Int, check_113683b3c590_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_113683b3c590_22 .workday 14, check_113683b3c590_22 .workday 15, check_113683b3c590_22 .workday 16, check_113683b3c590_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十七条　申请驾驶员从业资格证的人员，应当符合下列条件：
（一）年龄六十五周岁以下；
（二）取得中华人民共和国C2以上机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内没有记满十二分记录；
（三）身体健康，无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无酒后驾驶记录；
（四）无客运出租汽车行业终生禁入记录，最近五年内没有被吊销道路运输驾驶员从业资格证的记录，最近五年内没有从事非法营运被查处的记录；
（五）法律、法规、规章规定的其他条件。
全部条件 · 「申请驾驶员从业资格证的人员，应当符合下列条件：」
-/
def check_113683b3c590_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_113683b3c590_27 (x1 x2 x3 x4 x5 : Bool) :
    check_113683b3c590_27 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_113683b3c590_27, and_assoc]
example : (check_113683b3c590_27 true true true true true, check_113683b3c590_27 true true true true false, check_113683b3c590_27 false true true true true) =
    (true, false, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十八条　申请人向市交通运输主管部门申请办理驾驶员从业资格证，应当按照本条例第二十七条的规定提交相关材料。
市交通运输主管部门受理申请后会同公安机关依法审查。经审查符合规定条件的，市交通运输主管部门应当安排申请人参加从业资格考试。
从业资格考试合格的，市交通运输主管部门应当自公布考试成绩之日起五个工作日内向申请人核发驾驶员从业资格证。
工作日数余量 · 「自公布考试成绩之日起五个工作日内」
-/
def check_113683b3c590_28 := remaining .workday 5
theorem rule_113683b3c590_28 (used : Nat) :
    (∃ r : Int, check_113683b3c590_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_113683b3c590_28 .workday 4, check_113683b3c590_28 .workday 5, check_113683b3c590_28 .workday 6, check_113683b3c590_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第三十一条　经营者应当依法履行管理主体责任，规范经营行为，落实行业管理要求，遵守下列规定：
（一）遵守安全生产相关法律、法规和客运出租汽车行业有关标准和规范，落实经营管理、安全生产考核和服务质量信誉考核制度；
（二）执行规定的计价规则和收费标准，提供符合税务机关规定的发票；
（三）落实投诉举报制度，公布服务监督电话，二十四小时受理乘客咨询、投诉、失物查找等事宜，且在受理后三个工作日内处理完毕并反馈；
（四）按照核准的经营类型和经营区域从事客运出租汽车经营，超出经营区域的，起讫点一端应当在许可的经营区域内；
（五）承担承运人责任并投保相关保险，发生运输安全事故及时向企业或者服务机构所在地交通运输主管部门报告；
（六）不得组织、参与非法聚集、停运罢运事件；
（七）合理确定收入分配规则，不得向驾驶员转嫁经营责任和风险；
（八）法律、法规、规章规定的其他要求。
鼓励经营者在发生运输安全事故时先行垫付乘客损失。
鼓励经营者配合政府开展有关抢险救灾、战略物资运送、应急疏散等运输任务。
工作日数余量 · 「三个工作日内」
-/
def check_113683b3c590_31 := remaining .workday 3
theorem rule_113683b3c590_31 (used : Nat) :
    (∃ r : Int, check_113683b3c590_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_113683b3c590_31 .workday 2, check_113683b3c590_31 .workday 3, check_113683b3c590_31 .workday 4, check_113683b3c590_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第三十三条　经营者因合并、分立或者变更经营主体名称的，应当自变更之日起五个工作日内向交通运输主管部门办理经营许可证和车辆经营权使用协议变更手续。
经营者变更法定代表人或者主要办公场所的，应当自变更之日起十个工作日内，将变更信息报交通运输主管部门和公安机关备案。
工作日数余量 · 「自变更之日起五个工作日内」
-/
def check_113683b3c590_33 := remaining .workday 5
theorem rule_113683b3c590_33 (used : Nat) :
    (∃ r : Int, check_113683b3c590_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_113683b3c590_33 .workday 4, check_113683b3c590_33 .workday 5, check_113683b3c590_33 .workday 6, check_113683b3c590_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第四十条　客运出租汽车营运过程中有下列情形之一的，乘客有权拒付车费：
（一）驾驶员因发生道路交通安全违法行为接受处理，不能将乘客及时送达目的地的；
（二）驾驶员在载客途中无正当理由终止服务，或者未经乘客同意拼载其他乘客的；
（三）巡游车驾驶员不按照规定使用计程计价设备，或者计程计价设备发生故障后继续营运的；
（四）法律、法规、规章规定的其他情形。
任一情形 · 「客运出租汽车营运过程中有下列情形之一的，乘客有权拒付车费：」
-/
def check_113683b3c590_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_113683b3c590_40 (x1 x2 x3 x4 : Bool) :
    check_113683b3c590_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_113683b3c590_40, and_assoc]
example : (check_113683b3c590_40 false false false false, check_113683b3c590_40 false false false true, check_113683b3c590_40 true false false false) =
    (false, true, true) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第四十六条　经营者应当服从和配合公安机关的客运出租汽车治安管理，并遵守下列规定：
（一）按照公安机关要求，履行相应的治安管理责任；
（二）定期组织驾驶员进行安全防范知识和法制教育培训，建立培训档案，并定期组织培训总结及考核；
（三）制定和完善突发事件应急处置预案，建立健全人员、车辆档案，值班、信息报告等治安保卫制度，设置治安保卫机构，配备专、兼职保卫人员，并将配备情况报公安机关备案；
（四）执行公安机关关于客运出租汽车治安防范的各项措施，为公安机关依法防范、调查违法犯罪活动、处置突发事件提供必要的技术支持与协助；
（五）巡游车经营者应当自取得巡游车经营许可证、网约车经营者应当自网络正式联通之日起三十日内向公安机关办理治安备案手续；
（六）经营者应当按照相关行业安全标准，落实客运出租汽车安全防范各项要求。
日数余量 · 「自取得巡游车经营许可证、网约车经营者应当自网络正式联通之日起三十日内」
-/
def check_113683b3c590_46 := remaining .day 30
theorem rule_113683b3c590_46 (used : Nat) :
    (∃ r : Int, check_113683b3c590_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_113683b3c590_46 .day 29, check_113683b3c590_46 .day 30, check_113683b3c590_46 .day 31, check_113683b3c590_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第五十七条　违反本条例规定，有下列情形之一的，由交通运输主管部门责令停止违法行为，并按下列规定予以处罚：
（一）未取得本市巡游车或者网约车经营许可，擅自从事客运出租汽车经营的，没收违法所得，并处一万元以上三万元以下罚款；
（二）喷涂、安装与巡游车相同或者相似的专用标志或者专用设施的，责令拆除，拒不拆除的，没收有关标志和设施；使用前述车辆从事营运的，没收车辆和有关标志、设施，按照本款第一项规定处罚。
以私人小客车合乘的名义变相从事客运出租汽车营运的，按照前款第一项规定处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_113683b3c590_57 := inBand 1000000 3000000
theorem rule_113683b3c590_57 (fen : Nat) :
    check_113683b3c590_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_113683b3c590_57 999999, check_113683b3c590_57 1000000, check_113683b3c590_57 3000000, check_113683b3c590_57 3000001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第五十八条　未取得驾驶员从业资格证或者使用失效、伪造、变造的驾驶员从业资格证，驾驶客运出租汽车从事经营活动的，由交通运输主管部门责令改正，处五百元以上二千元以下罚款。
经营者使用无从业资格证的驾驶员从事客运出租汽车营运的，由交通运输主管部门责令改正，处二千元以上五千元以下罚款；情节严重的，吊销其经营许可证。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_113683b3c590_58 := inBand 50000 200000
theorem rule_113683b3c590_58 (fen : Nat) :
    check_113683b3c590_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_113683b3c590_58 49999, check_113683b3c590_58 50000, check_113683b3c590_58 200000, check_113683b3c590_58 200001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第五十九条　经营者有下列情形之一的，由交通运输主管部门责令改正，处一千元以上三千元以下罚款：
（一）客运出租汽车车身外观、标志或者设施不符合规定的；
（二）擅自在车身内外设置、张贴广告的；
（三）不按规定补办营运证件的；
（四）车辆未按规定进行维护、未参加年度审验或者年度审验不合格，存在安全隐患仍继续从事营运的；
（五）提供服务的驾驶员、车辆未按规定办理注册或者报备手续的；
（六）不按规定在服务平台显著位置显示车辆或者驾驶员许可信息的；
（七）发生运输安全事故迟报、瞒报、谎报的。
任一情形 · 「经营者有下列情形之一的，由交通运输主管部门责令改正，处一千元以上三千元以下罚款：」
-/
def check_113683b3c590_59 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_113683b3c590_59 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_113683b3c590_59 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_113683b3c590_59, and_assoc]
example : (check_113683b3c590_59 false false false false false false false, check_113683b3c590_59 false false false false false false true, check_113683b3c590_59 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十条　经营者有下列情形之一的，由交通运输主管部门责令改正，处五千元以上二万元以下罚款；拒不改正或者整改后仍存在下列情形之一的，责令停业整顿或者吊销相关经营许可证：
（一）不按核准的经营类型或者经营区域从事客运出租汽车经营的；
（二）不按规定建立并落实投诉举报、服务质量信誉考核和安全生产考核制度的，不按要求在规定时间内配合处理投诉工作的；
（三）未将相关数据实时准确传输至交通运输主管部门监管系统的；
（四）不按规定组织实施驾驶员继续教育的；
（五）提供服务的车辆无有效运输证的；
（六）转让、出租经营许可证的；
（七）网约车经营者线上提供服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员不一致的；
（八）网约车经营者向接入平台的巡游车及驾驶员提供网约服务时未遵守巡游车经营区域、价格管理等规定的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_113683b3c590_60 := inBand 500000 2000000
theorem rule_113683b3c590_60 (fen : Nat) :
    check_113683b3c590_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_113683b3c590_60 499999, check_113683b3c590_60 500000, check_113683b3c590_60 2000000, check_113683b3c590_60 2000001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十一条　经营者有下列情形之一的，由交通运输主管部门吊销其经营许可证：
（一）取得经营许可后无正当理由超过六个月不投入营运或者营运后连续六个月以上停运的；
（二）不按规定投保承运人责任险，责令限期投保后，仍不投保的；
（三）存在重大运输安全隐患，拒绝整改或者经整改仍不合格的；
（四）服务质量信誉考核连续两年不合格的；
（五）组织、参与非法聚集、停运罢运、堵塞交通的；
（六）擅自暂停经营或者退出经营的；
（七）停业整顿期间继续营运的；
（八）车辆经营权被全部收回的。
任一情形 · 「经营者有下列情形之一的，由交通运输主管部门吊销其经营许可证：」
-/
def check_113683b3c590_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_113683b3c590_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_113683b3c590_61 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_113683b3c590_61, and_assoc]
example : (check_113683b3c590_61 false false false false false false false false, check_113683b3c590_61 false false false false false false false true, check_113683b3c590_61 true false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十二条　驾驶员有下列情形之一的，由交通运输主管部门责令改正，处五十元以上二百元以下罚款：
（一）在车内吸烟或者食用、装载有异味的物品或者兜售商品、服务等影响乘客乘车体验的；
（二）营运期间用语不文明，威胁、辱骂乘客，车容车貌不符合规定的；
（三）巡游车驾驶员不按规定使用空车待租、电召、暂停服务等标志或者出示服务质量监督卡的。
任一情形 · 「驾驶员有下列情形之一的，由交通运输主管部门责令改正，处五十元以上二百元以下罚款：」
-/
def check_113683b3c590_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_113683b3c590_62 (x1 x2 x3 : Bool) :
    check_113683b3c590_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_113683b3c590_62, and_assoc]
example : (check_113683b3c590_62 false false false, check_113683b3c590_62 false false true, check_113683b3c590_62 true false false) =
    (false, true, true) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十三条　驾驶员有下列情形之一的，由交通运输主管部门责令改正，处五百元以上二千元以下罚款：
（一）无正当理由不载客或者接受网络预约后未履行约定的；
（二）无正当理由中断服务、选择不合理路线行驶、强行拼载、离座揽客或者利用他人招揽乘客的；
（三）对投诉人、举报人或者作出不满意评价的人实施报复行为的；
（四）将车辆交给非本车驾驶员或者驾驶他人车辆营运的；
（五）未在机场、火车站、汽车客运站、港口、公共交通枢纽、旅游景区等地的指定区域候客或者不服从调度和管理的；
（六）巡游车驾驶员不按规定使用计程计价设备计费、收费或者违规议价的；
（七）网约车驾驶员违反规定巡游揽客、站点候客的。
驾驶员损坏、擅自改动或者不按规定使用卫星导航定位系统、应急报警装置等车载设施设备的，处二千元以上五千元以下罚款；情节严重的，吊销驾驶员从业资格证。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_113683b3c590_63 := inBand 50000 200000
theorem rule_113683b3c590_63 (fen : Nat) :
    check_113683b3c590_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_113683b3c590_63 49999, check_113683b3c590_63 50000, check_113683b3c590_63 200000, check_113683b3c590_63 200001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十四条　驾驶员有下列情形之一的，由交通运输主管部门吊销其驾驶员从业资格证：
（一）在一个考核年度内服务质量信誉考核累积综合得分两次不合格的，或者服务质量信誉考核连续两年不合格的；
（二）发生交通安全事故后迟报、瞒报或者谎报的；
（三）在营运中发生较大以上且负同等以上责任的交通事故的；
（四）更改计程计价设施设备的；
（五）吸毒、酒后驾驶客运出租汽车或者利用营运车辆进行违法活动的；
（六）殴打乘客、监督检查人员的；
（七）组织、参与非法聚集、停运罢运、堵塞交通的；
（八）法律、法规、规章规定的其他情形。
任一情形 · 「驾驶员有下列情形之一的，由交通运输主管部门吊销其驾驶员从业资格证：」
-/
def check_113683b3c590_64 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_113683b3c590_64 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_113683b3c590_64 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_113683b3c590_64, and_assoc]
example : (check_113683b3c590_64 false false false false false false false false, check_113683b3c590_64 false false false false false false false true, check_113683b3c590_64 true false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第六十六条　经营者违反本条例第四十六条第一项或者第四项规定的，由公安机关责令限期改正。
经营者违反本条例第四十六条第四项规定，逾期不改正，并造成人身伤害、公私财产损失，或者严重威胁人身安全、公私财产安全或者公共安全的，处一万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_113683b3c590_66 := inBand 1000000 5000000
theorem rule_113683b3c590_66 (fen : Nat) :
    check_113683b3c590_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_113683b3c590_66 999999, check_113683b3c590_66 1000000, check_113683b3c590_66 5000000, check_113683b3c590_66 5000001) =
    (false, true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第七十一条　行政机关及其工作人员应当严格规范、公正文明执法，有下列行为之一的，由有权机关依法追究责任：
（一）违反法定权限和程序实施行政许可、监督检查、行政处罚、行政强制的；
（二）发现违法行为不及时依法查处的；
（三）索取、收受他人财物，或者谋取其他非法利益的；
（四）对于不属于本部门管辖的案件应当移送有权管辖的部门而不移送的；
（五）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「行政机关及其工作人员应当严格规范、公正文明执法，有下列行为之一的，由有权机关依法追究责任：」
-/
def check_113683b3c590_71 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_113683b3c590_71 (x1 x2 x3 x4 x5 : Bool) :
    check_113683b3c590_71 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_113683b3c590_71, and_assoc]
example : (check_113683b3c590_71 false false false false false, check_113683b3c590_71 false false false false true, check_113683b3c590_71 true false false false false) =
    (false, true, true) := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文
第十九条　市和区(市)县人力资源社会保障部门应当建立用人单位录用人员、解除或者终止劳动关系人员备案制度。
用人单位应当在录用人员之日起三十日内，到当地公共就业服务机构进行录用备案和就业登记。
用人单位应当在与劳动者解除或者终止劳动关系之日起十五日内，到当地公共就业服务机构办理解除或者终止劳动关系人员备案。
日数余量 · 「三十日内」
-/
def check_b038cac912cf_19 := remaining .day 30
theorem rule_b038cac912cf_19 (used : Nat) :
    (∃ r : Int, check_b038cac912cf_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b038cac912cf_19 .day 29, check_b038cac912cf_19 .day 30, check_b038cac912cf_19 .day 31, check_b038cac912cf_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文
第五十五条　用人单位、人力资源服务机构、培训机构或者个人骗取促进就业资金的，由人力资源社会保障行政部门责令退回，对单位处以五千元以上五万元以下的罚款;对个人处以五百元以上二千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b038cac912cf_55 := inBand 500000 5000000
theorem rule_b038cac912cf_55 (fen : Nat) :
    check_b038cac912cf_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b038cac912cf_55 499999, check_b038cac912cf_55 500000, check_b038cac912cf_55 5000000, check_b038cac912cf_55 5000001) =
    (false, true, true, false) := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文
第五十七条　违反本条例第三十二条规定，企业未按规定提取职工教育经费的，由人力资源社会保障行政部门责令限期改正，逾期未改正的，按应提取金额的一至三倍处以罚款;企业未按规定使用职工教育经费的，由人力资源社会保障行政部门责令改正，并可处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_b038cac912cf_57 := inBand 500000 3000000
theorem rule_b038cac912cf_57 (fen : Nat) :
    check_b038cac912cf_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b038cac912cf_57 499999, check_b038cac912cf_57 500000, check_b038cac912cf_57 3000000, check_b038cac912cf_57 3000001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第三十四条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、玻璃瓶（渣）、饮料罐、包装袋（盒）等废弃物；
（三）在露天场所或者垃圾收集容器内焚烧生活垃圾；
（四）乱倒垃圾、渣土、污水、污油、粪便，乱扔动物尸体等废弃物；
（五）其他破坏环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_20990d653258_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_20990d653258_34 (x1 x2 x3 x4 x5 : Bool) :
    check_20990d653258_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_20990d653258_34, and_assoc]
example : (check_20990d653258_34 false false false false false, check_20990d653258_34 false false false false true, check_20990d653258_34 true false false false false) =
    (false, true, true) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第五十七条　违反本条例第十六条规定，责任人未履行规定义务，责任区的容貌秩序、环境卫生未达到有关标准的，应当予以警告，责令限期改正；逾期不改正的，对个人处二百元罚款，对单位处一千元以上二千元以下罚款，并可建议其上级主管部门对直接责任人及其主管人员给予处分。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_20990d653258_57 := inBand 100000 200000
theorem rule_20990d653258_57 (fen : Nat) :
    check_20990d653258_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_20990d653258_57 99999, check_20990d653258_57 100000, check_20990d653258_57 200000, check_20990d653258_57 200001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第五十九条　违反本条例第二十条第一款规定设置外置式防护栏（网）的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_20990d653258_59 := inBand 50000 200000
theorem rule_20990d653258_59 (fen : Nat) :
    check_20990d653258_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_20990d653258_59 49999, check_20990d653258_59 50000, check_20990d653258_59 200000, check_20990d653258_59 200001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十条　违反本条例第二十二条第二款规定的，处二百元以上一千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_20990d653258_60 := inBand 20000 100000
theorem rule_20990d653258_60 (fen : Nat) :
    check_20990d653258_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_20990d653258_60 19999, check_20990d653258_60 20000, check_20990d653258_60 100000, check_20990d653258_60 100001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十一条　违反本条例第二十三条第一款或者第二十四条第一款规定的，责令改正；拒不改正的，对个人处二百元罚款，对单位处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_20990d653258_61 := inBand 100000 200000
theorem rule_20990d653258_61 (fen : Nat) :
    check_20990d653258_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_20990d653258_61 99999, check_20990d653258_61 100000, check_20990d653258_61 200000, check_20990d653258_61 200001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十二条　违反本条例第二十五条规定的，责令限期改正或者清除，处二百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_20990d653258_62 := inBand 20000 100000
theorem rule_20990d653258_62 (fen : Nat) :
    check_20990d653258_62 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_20990d653258_62 19999, check_20990d653258_62 20000, check_20990d653258_62 100000, check_20990d653258_62 100001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十三条　违反本条例第二十七条第二款、第三十三条第二款或者第四十六条第一款规定的，责令限期改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_20990d653258_63 := inBand 50000 200000
theorem rule_20990d653258_63 (fen : Nat) :
    check_20990d653258_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_20990d653258_63 49999, check_20990d653258_63 50000, check_20990d653258_63 200000, check_20990d653258_63 200001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十四条　违反本条例第三十四条第一项或者第二项规定的，责令改正，可处五十元以上二百元以下罚款。
违反本条例第三十四条第三项、第四项，第三十六条，或者第四十条第三款规定的，责令改正或者清除，对个人处二百元罚款，对单位处一千元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_20990d653258_64 := inBand 5000 20000
theorem rule_20990d653258_64 (fen : Nat) :
    check_20990d653258_64 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_20990d653258_64 4999, check_20990d653258_64 5000, check_20990d653258_64 20000, check_20990d653258_64 20001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十五条　违反本条例第三十五条第一款规定的，责令改正；拒不改正的，处二千元以上一万元以下罚款。
违反本条例第三十五条第二款规定的，责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_20990d653258_65 := inBand 200000 1000000
theorem rule_20990d653258_65 (fen : Nat) :
    check_20990d653258_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_20990d653258_65 199999, check_20990d653258_65 200000, check_20990d653258_65 1000000, check_20990d653258_65 1000001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十六条　违反本条例第三十七条第二款规定的，责令改正，处一千元以上三千元以下罚款；情节严重的，处三千元以上五千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_20990d653258_66 := inBand 100000 300000
theorem rule_20990d653258_66 (fen : Nat) :
    check_20990d653258_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_20990d653258_66 99999, check_20990d653258_66 100000, check_20990d653258_66 300000, check_20990d653258_66 300001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十七条　违反本条例第四十一条或者第五十一条规定的，责令限期改正或者清除，对其不良经营行为予以记录和公示，处一千元以上五千元以下罚款；情节严重的，可终止服务合同，依法吊销服务许可证。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_20990d653258_67 := inBand 100000 500000
theorem rule_20990d653258_67 (fen : Nat) :
    check_20990d653258_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_20990d653258_67 99999, check_20990d653258_67 100000, check_20990d653258_67 500000, check_20990d653258_67 500001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十八条　违反本条例第四十二条第三款或者第四十七条第一款规定的，责令改正，处五百元以上二千元以下罚款；造成损失的，承担赔偿责任。
违反本条例第四十七条第二款规定的，责令改正或者恢复原状，处二千元以上一万元以下罚款；造成损失的，承担赔偿责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_20990d653258_68 := inBand 50000 200000
theorem rule_20990d653258_68 (fen : Nat) :
    check_20990d653258_68 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_20990d653258_68 49999, check_20990d653258_68 50000, check_20990d653258_68 200000, check_20990d653258_68 200001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第二十四条　因紧急抢修供水、排水、供气、供电、通信、交通安全、轨道交通等设施需要挖掘城市道路的，可以先破路抢修，同时通知市政工程设施主管部门和公安机关，并在开始挖掘城市道路之日起一个工作日内补办批准手续。
工作日数余量 · 「一个工作日内」
-/
def check_9d62371b0773_24 := remaining .workday 1
theorem rule_9d62371b0773_24 (used : Nat) :
    (∃ r : Int, check_9d62371b0773_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_9d62371b0773_24 .workday 0, check_9d62371b0773_24 .workday 1, check_9d62371b0773_24 .workday 2, check_9d62371b0773_24 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第三十二条　禁止在城市桥涵范围内从事下列行为：
（一）在桥梁上试刹车；
（二）擅自占用城市桥涵及其附属设施；
（三）擅自修建建（构）筑物；
（四）擅自在桥涵安全保护区内从事疏浚、挖掘、打桩、顶进、爆破等作业；
（五）擅自依附城市桥涵设置管线、广告牌及其他设施；
（六）擅自拆除、改造城市桥涵设施；
（七）法律法规规定的其他危害城市桥涵及其附属设施的行为。
禁止行为 · 「禁止在城市桥涵范围内从事下列行为：」
-/
def check_9d62371b0773_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9d62371b0773_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9d62371b0773_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9d62371b0773_32, and_assoc]
example : (check_9d62371b0773_32 false false false false false false false, check_9d62371b0773_32 false false false false false false true, check_9d62371b0773_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第三十九条　禁止在综合管廊安全保护区内从事下列行为：
（一）排放或者倾倒腐蚀性气体、液体、固体等有害物质；
（二）堆放建筑材料、生活垃圾、建筑垃圾等；
（三）法律法规规定的其他危及管廊安全的行为。
禁止行为 · 「禁止在综合管廊安全保护区内从事下列行为：」
-/
def check_9d62371b0773_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9d62371b0773_39 (x1 x2 x3 : Bool) :
    check_9d62371b0773_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9d62371b0773_39, and_assoc]
example : (check_9d62371b0773_39 false false false, check_9d62371b0773_39 false false true, check_9d62371b0773_39 true false false) =
    (false, true, true) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第四十条　禁止在综合管廊及其附属设施内从事下列行为：
（一）擅自进入管廊及其附属设施；
（二）堵塞管廊通风口、逃生口等通道；
（三）除作业必需外，在廊内携带、存放易燃易爆或者危险化学品；
（四）擅自占用管廊及其附属设施；
（五）法律法规规定的其他危及管廊安全的行为。
禁止行为 · 「禁止在综合管廊及其附属设施内从事下列行为：」
-/
def check_9d62371b0773_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9d62371b0773_40 (x1 x2 x3 x4 x5 : Bool) :
    check_9d62371b0773_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9d62371b0773_40, and_assoc]
example : (check_9d62371b0773_40 false false false false false, check_9d62371b0773_40 false false false false true, check_9d62371b0773_40 true false false false false) =
    (false, true, true) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第四十六条　禁止在城市排水及其附属设施范围内从事下列行为：
（一）向城市排水设施排放剧毒、易燃易爆、腐蚀性废液废渣物质、有害气体等；
（二）向城市排水设施内排放烹饪油烟，或者倾倒粪便、油污、垃圾、渣土、泥浆、砂浆、混凝土浆等易堵塞物；
（三）在城市排水设施安全防护范围内修建建（构）筑物；
（四）在雨水口汇水面积区设障或者堆放物品；
（五）在排水管道、沟渠覆土面上取土、埋杆、打桩、种植高大乔木等；
（六）损毁、穿凿或者擅自拆卸、移动、占压城市排水设施；
（七）法律法规规定的其他损坏城市排水设施的行为。
禁止行为 · 「禁止在城市排水及其附属设施范围内从事下列行为：」
-/
def check_9d62371b0773_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9d62371b0773_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9d62371b0773_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9d62371b0773_46, and_assoc]
example : (check_9d62371b0773_46 false false false false false false false, check_9d62371b0773_46 false false false false false false true, check_9d62371b0773_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第四十九条　禁止在城市河道管理范围内从事下列行为：
（一）擅自占用、挖掘河堤及其通道；
（二）擅自占用、覆盖河道；
（三）擅自采砂、取土、堆物；
（四）向河道倾倒垃圾、废物；
（五）法律法规规定的其他行为。
禁止行为 · 「禁止在城市河道管理范围内从事下列行为：」
-/
def check_9d62371b0773_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9d62371b0773_49 (x1 x2 x3 x4 x5 : Bool) :
    check_9d62371b0773_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9d62371b0773_49, and_assoc]
example : (check_9d62371b0773_49 false false false false false, check_9d62371b0773_49 false false false false true, check_9d62371b0773_49 true false false false false) =
    (false, true, true) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第五十七条　违反本条例规定，有下列行为之一的，由市政工程设施主管部门责令改正，未造成设施损坏的，处二千元以上一万元以下罚款；造成设施损坏的，责令改正或者采取补救措施，处一万元以上二万元以下罚款，并依法承担赔偿责任：
（一）紧急抢修埋设在城市道路下的设施，不按照规定补办道路挖掘手续的；
（二）超高、超重、超长、超宽车辆或者履带车、铁轮车擅自在城市道路行驶或者机动车违反限重、限高、限宽规定在桥涵设施上行驶的；
（三）建设有综合管廊的路段，相关公共设施管线不按照要求入廊的。
违反本条例第十九条、第二十条、第三十二条、第三十九条、第四十条或者第四十一条规定的，按照前款规定处理。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9d62371b0773_57 := inBand 200000 1000000
theorem rule_9d62371b0773_57 (fen : Nat) :
    check_9d62371b0773_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9d62371b0773_57 199999, check_9d62371b0773_57 200000, check_9d62371b0773_57 1000000, check_9d62371b0773_57 1000001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第五十八条　违反本条例第二十二条规定的，由市政工程设施主管部门责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9d62371b0773_58 := inBand 100000 500000
theorem rule_9d62371b0773_58 (fen : Nat) :
    check_9d62371b0773_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9d62371b0773_58 99999, check_9d62371b0773_58 100000, check_9d62371b0773_58 500000, check_9d62371b0773_58 500001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第六十条　违反本条例第四十六条规定，实施危及城市排水设施安全行为的，由市政工程设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对个人处二万元以上十万元以下罚款，对单位处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9d62371b0773_60 := inBand 2000000 10000000
theorem rule_9d62371b0773_60 (fen : Nat) :
    check_9d62371b0773_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9d62371b0773_60 1999999, check_9d62371b0773_60 2000000, check_9d62371b0773_60 10000000, check_9d62371b0773_60 10000001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第六十一条　违反本条例第五十二条规定的，由市政工程设施主管部门责令改正，对个人处二百元以上五百元以下罚款；对单位处一千元以上五千元以下罚款。影响城市道路照明设施安全或者正常运行的，对个人处五百元以上一千元以下罚款；对单位处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第五十三条规定，建设单位未安装临时道路照明设施的，由市政工程设施主管部门责令限期改正，处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9d62371b0773_61 := inBand 20000 50000
theorem rule_9d62371b0773_61 (fen : Nat) :
    check_9d62371b0773_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9d62371b0773_61 19999, check_9d62371b0773_61 20000, check_9d62371b0773_61 50000, check_9d62371b0773_61 50001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第六十三条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_9d62371b0773_63 := reached 20200601
theorem rule_9d62371b0773_63 (d : Nat) (h : check_9d62371b0773_63 d) (later : Nat) (le : d ≤ later) :
    check_9d62371b0773_63 later := reached_later h le
example : ¬ check_9d62371b0773_63 20200531 ∧ check_9d62371b0773_63 20200601 := by
  unfold check_9d62371b0773_63 reached
  decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第十二条　因抢险、救灾等特殊情况需要紧急排放建筑垃圾的，不适用本条例第十一条的规定。但是，建设单位或者施工单位应当在险情、灾情消除后三日内报区（市）县城市管理行政主管部门备案。
日数余量 · 「三日内」
-/
def check_56daf865b7ca_12 := remaining .day 3
theorem rule_56daf865b7ca_12 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_56daf865b7ca_12 .day 2, check_56daf865b7ca_12 .day 3, check_56daf865b7ca_12 .day 4, check_56daf865b7ca_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第十三条　区（市）县城市管理行政主管部门应当在接到申请之日起五日内进行审核。符合规定的，应当核发《建筑垃圾处置（排放）证》；不符合规定的，不予核发，并向申请人书面告知原因。
日数余量 · 「五日内」
-/
def check_56daf865b7ca_13 := remaining .day 5
theorem rule_56daf865b7ca_13 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_56daf865b7ca_13 .day 4, check_56daf865b7ca_13 .day 5, check_56daf865b7ca_13 .day 6, check_56daf865b7ca_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第十五条　建设单位或者施工单位应当配置施工现场建筑垃圾处置（排放）管理员，并按照下列规定加强施工现场管理，防止建筑垃圾污染周围环境：
（一）实施封闭施工；
（二）采取防尘措施；
（三）硬化施工现场出入口道路；
（四）对驶出施工现场的车辆进行除泥除尘处理；
（五）法律、法规、规章规定的其他要求。
工程竣工或者房屋拆除后，建设单位或者施工单位应当在十五日内将建筑垃圾全部清除。
日数余量 · 「十五日内」
-/
def check_56daf865b7ca_15 := remaining .day 15
theorem rule_56daf865b7ca_15 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_56daf865b7ca_15 .day 14, check_56daf865b7ca_15 .day 15, check_56daf865b7ca_15 .day 16, check_56daf865b7ca_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第二十五条　公安机关交通管理部门应当在接到申请之日起十日内进行审核，符合规定的，核发《建筑垃圾处置（运输）证》；不符合规定的，不予核发，并书面告知原因。
《建筑垃圾处置（运输）证》的办理实行一车一证制。
禁止涂改、出租、出借、转让或者倒卖《建筑垃圾处置（运输）证》。
日数余量 · 「十日内」
-/
def check_56daf865b7ca_25 := remaining .day 10
theorem rule_56daf865b7ca_25 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_56daf865b7ca_25 .day 9, check_56daf865b7ca_25 .day 10, check_56daf865b7ca_25 .day 11, check_56daf865b7ca_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第三十五条　区（市）县城市管理行政主管部门应当在接到申请之日起二十日内进行审核。符合规定的，应当核发《建筑垃圾处置（消纳）证》；不符合规定的，不予核发，并向申请人书面告知原因。
日数余量 · 「二十日内」
-/
def check_56daf865b7ca_35 := remaining .day 20
theorem rule_56daf865b7ca_35 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_56daf865b7ca_35 .day 19, check_56daf865b7ca_35 .day 20, check_56daf865b7ca_35 .day 21, check_56daf865b7ca_35 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第三十七条　有下列情形之一的，可以临时对外受纳建筑垃圾，但是应当在受纳后三日内报区（市）县城市管理行政主管部门备案：
（一）再生利用建筑垃圾的；
（二）因建设项目回填或者堆坡造景需要的。
除前款规定外，任何单位和个人未经许可不得擅自受纳建筑垃圾。
日数余量 · 「三日内」
-/
def check_56daf865b7ca_37 := remaining .day 3
theorem rule_56daf865b7ca_37 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_56daf865b7ca_37 .day 2, check_56daf865b7ca_37 .day 3, check_56daf865b7ca_37 .day 4, check_56daf865b7ca_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十三条　任何单位和个人都有权对违反本条例的行为进行举报和投诉。
市和区（市）县人民政府相关部门应当设置举报电话，受理公众举报和投诉。接到公众举报和投诉，应当在三十日内将调查或者处理结果告知举报人或者投诉人。
日数余量 · 「三十日内」
-/
def check_56daf865b7ca_43 := remaining .day 30
theorem rule_56daf865b7ca_43 (used : Nat) :
    (∃ r : Int, check_56daf865b7ca_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56daf865b7ca_43 .day 29, check_56daf865b7ca_43 .day 30, check_56daf865b7ca_43 .day 31, check_56daf865b7ca_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十五条　违反本条例规定，有下列行为之一的，由城市管理行政主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款：
（一）未取得《建筑垃圾处置（排放）证》，擅自排放建筑垃圾的；
（二）未按照《建筑垃圾处置（排放）证》核定的期限和数量排放建筑垃圾的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理行政主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款：」
-/
def check_56daf865b7ca_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_56daf865b7ca_45 (x1 x2 : Bool) :
    check_56daf865b7ca_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_56daf865b7ca_45]
example : (check_56daf865b7ca_45 false false, check_56daf865b7ca_45 false true, check_56daf865b7ca_45 true false) =
    (false, true, true) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十六条　违反本条例第十四条第三款规定的，由城市管理行政主管部门撤销《建筑垃圾处置（排放）证》，并处以五千元以上二万元以下罚款。
运输企业违反本条例第二十五条第三款规定的，由公安机关交通管理部门撤销《建筑垃圾处置（运输）证》，并处以三千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_56daf865b7ca_46 := inBand 500000 2000000
theorem rule_56daf865b7ca_46 (fen : Nat) :
    check_56daf865b7ca_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_56daf865b7ca_46 499999, check_56daf865b7ca_46 500000, check_56daf865b7ca_46 2000000, check_56daf865b7ca_46 2000001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十七条　违反本条例第十六条第一款或者第十七条第一款规定的，由城市管理行政主管部门责令改正，对单位处以三千元以上一万元以下罚款；对个人处以二百元以上五百元以下罚款。
违反本条例第十六条第二款规定的，按照有关法律、法规处罚。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_56daf865b7ca_47 := inBand 300000 1000000
theorem rule_56daf865b7ca_47 (fen : Nat) :
    check_56daf865b7ca_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_56daf865b7ca_47 299999, check_56daf865b7ca_47 300000, check_56daf865b7ca_47 1000000, check_56daf865b7ca_47 1000001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十八条　建设单位或者施工单位违反本条例规定，将建筑垃圾交由本市建筑垃圾运输企业名录以外的单位、个人运输的，由城市管理行政主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款。
本市建筑垃圾运输企业名录以外的单位、个人违反本条例规定，擅自承运建筑垃圾的，由公安机关交通管理部门责令限期改正，并处以三万元以上五万元以下罚款；未取得道路运输经营许可，擅自从事建筑垃圾运输经营的，由交通运输行政主管部门按照道路运输管理法规、规章的规定处理。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_56daf865b7ca_48 := inBand 10000000 100000000
theorem rule_56daf865b7ca_48 (fen : Nat) :
    check_56daf865b7ca_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_56daf865b7ca_48 9999999, check_56daf865b7ca_48 10000000, check_56daf865b7ca_48 100000000, check_56daf865b7ca_48 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
