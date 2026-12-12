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

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文
第十二条　在七彩丹霞保护范围内，禁止下列行为：
（一）采石、取土、探矿、开矿、放牧、砍伐等；
（二）修建与七彩丹霞保护无关的建筑物或者构筑物；
（三）踩踏、攀爬、涂污、刻划、种植等对七彩丹霞有损害的活动；
（四）擅自采集标本和化石。
禁止行为 · 「在七彩丹霞保护范围内，禁止下列行为：」
-/
def check_b7e42252e9a9_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b7e42252e9a9_12 (x1 x2 x3 x4 : Bool) :
    check_b7e42252e9a9_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b7e42252e9a9_12, and_assoc]
example : (check_b7e42252e9a9_12 false false false false, check_b7e42252e9a9_12 false false false true, check_b7e42252e9a9_12 true false false false) =
    (false, true, true) := by decide

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文
第二十四条　禁止下列毁坏农田防护林的行为：
（一）毁林开垦、采石、采砂、采土、烧荒、修坟、修建建（构）筑物等行为；
（二）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等行为；
（三）在幼林地内砍柴、毁苗、放牧等行为；
（四）其他毁坏行为。
禁止行为 · 「禁止下列毁坏农田防护林的行为：」
-/
def check_2f7c55b5111f_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2f7c55b5111f_24 (x1 x2 x3 x4 : Bool) :
    check_2f7c55b5111f_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2f7c55b5111f_24, and_assoc]
example : (check_2f7c55b5111f_24 false false false false, check_2f7c55b5111f_24 false false false true, check_2f7c55b5111f_24 true false false false) =
    (false, true, true) := by decide

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文
第四十八条　违反本条例规定，农业投入品生产者、销售者、使用者未按照规定及时回收肥料等农业投入品的包装废弃物或者农用薄膜，或者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_93011bd100b7_48 := inBand 1000000 10000000
theorem rule_93011bd100b7_48 (fen : Nat) :
    check_93011bd100b7_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_93011bd100b7_48 999999, check_93011bd100b7_48 1000000, check_93011bd100b7_48 10000000, check_93011bd100b7_48 10000001) =
    (false, true, true, false) := by decide

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文
第五十二条　违反本条例规定，在公共场所随地吐痰、便溺，随地乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物，破坏公厕卫生的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_93011bd100b7_52 := inBand 5000 20000
theorem rule_93011bd100b7_52 (fen : Nat) :
    check_93011bd100b7_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_93011bd100b7_52 4999, check_93011bd100b7_52 5000, check_93011bd100b7_52 20000, check_93011bd100b7_52 20001) =
    (false, true, true, false) := by decide

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文
第三十条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_1df3539796b1_30 := reached 20251101
theorem rule_1df3539796b1_30 (d : Nat) (h : check_1df3539796b1_30 d) (later : Nat) (le : d ≤ later) :
    check_1df3539796b1_30 later := reached_later h le
example : ¬ check_1df3539796b1_30 20251031 ∧ check_1df3539796b1_30 20251101 := by
  unfold check_1df3539796b1_30 reached
  decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第二十八条　违反本条例第七条第二款规定的，由城市管理行政主管部门会同城市规划行政主管部门责令限期改造或者拆除；逾期未改造或者未拆除的，依法组织强制拆除，并可按照擅自改变面积处每平方米三百元以上三千元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_bdbdb847ecdf_28 := inBand 30000 300000
theorem rule_bdbdb847ecdf_28 (fen : Nat) :
    check_bdbdb847ecdf_28 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_bdbdb847ecdf_28 29999, check_bdbdb847ecdf_28 30000, check_bdbdb847ecdf_28 300000, check_bdbdb847ecdf_28 300001) =
    (false, true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第二十九条　违反本条例第八条规定的，由城市管理行政主管部门责令纠正违法行为、采取补救措施，并予以警告；拒不改正的，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_bdbdb847ecdf_29 := inBand 5000 20000
theorem rule_bdbdb847ecdf_29 (fen : Nat) :
    check_bdbdb847ecdf_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_bdbdb847ecdf_29 4999, check_bdbdb847ecdf_29 5000, check_bdbdb847ecdf_29 20000, check_bdbdb847ecdf_29 20001) =
    (false, true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第三十条　违反本条例第九条第一款规定擅自设置大型户外广告影响市容的，由城市管理行政主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_bdbdb847ecdf_30 := inBand 100000 500000
theorem rule_bdbdb847ecdf_30 (fen : Nat) :
    check_bdbdb847ecdf_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bdbdb847ecdf_30 99999, check_bdbdb847ecdf_30 100000, check_bdbdb847ecdf_30 500000, check_bdbdb847ecdf_30 500001) =
    (false, true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第三十一条　违反本条例第十条第一款规定的，由城市管理行政主管部门责令纠正违法行为、采取补救措施外，并予以警告；拒不改正的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_bdbdb847ecdf_31 := inBand 20000 200000
theorem rule_bdbdb847ecdf_31 (fen : Nat) :
    check_bdbdb847ecdf_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bdbdb847ecdf_31 19999, check_bdbdb847ecdf_31 20000, check_bdbdb847ecdf_31 200000, check_bdbdb847ecdf_31 200001) =
    (false, true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第三十二条　违反本条例第十二条第二款规定的，由城市管理行政主管部门责令改正；拒不改正的，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_bdbdb847ecdf_32 := inBand 100000 500000
theorem rule_bdbdb847ecdf_32 (fen : Nat) :
    check_bdbdb847ecdf_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bdbdb847ecdf_32 99999, check_bdbdb847ecdf_32 100000, check_bdbdb847ecdf_32 500000, check_bdbdb847ecdf_32 500001) =
    (false, true, true, false) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文
第二十六条　在城市绿地内禁止下列行为：
（一）攀折树枝、采摘花果、践踏绿地，损坏树木支架、栏杆、花基、供排水设施等；
（二）在树木上涂、写、刻、画及剥、削树皮、挖树根等；
（三）违规摆摊设点、停放车辆；
（四）在非划定区域烧烤、野餐、宿营等；
（五）耕种农作物、饲养家禽家畜；
（六）倾倒有毒有害液体、垃圾、渣土及其他废弃物，堆放、焚烧物料；
（七）取土采石等；
（八）其他损坏城市绿化及其设施的行为。
禁止行为 · 「在城市绿地内禁止下列行为：」
-/
def check_5a6c76bd6ca1_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5a6c76bd6ca1_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5a6c76bd6ca1_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5a6c76bd6ca1_26, and_assoc]
example : (check_5a6c76bd6ca1_26 false false false false false false false false, check_5a6c76bd6ca1_26 false false false false false false false true, check_5a6c76bd6ca1_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文
第三十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_5a6c76bd6ca1_38 := reached 20260101
theorem rule_5a6c76bd6ca1_38 (d : Nat) (h : check_5a6c76bd6ca1_38 d) (later : Nat) (le : d ≤ later) :
    check_5a6c76bd6ca1_38 later := reached_later h le
example : ¬ check_5a6c76bd6ca1_38 20251231 ∧ check_5a6c76bd6ca1_38 20260101 := by
  unfold check_5a6c76bd6ca1_38 reached
  decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十五条　违反本条例第十八条、第十九条规定，销售不符合质量标准的煤炭、石油焦的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
单位燃用不符合质量标准的煤炭或者使用不符合质量标准的石油焦的，由市生态环境主管部门或者其派出机构责令改正，处货值金额一倍以上五倍以下的罚款。
煤矿未按照规定建设配套煤炭洗选设施的，由市、县（区）人民政府能源主管部门责令改正，处十万元以上一百万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
开采含放射性和砷等有毒有害物质超过规定标准的煤炭的，由市、县（区）人民政府按照国家规定的权限责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6f8457095d3f_55 := inBand 10000000 100000000
theorem rule_6f8457095d3f_55 (fen : Nat) :
    check_6f8457095d3f_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6f8457095d3f_55 9999999, check_6f8457095d3f_55 10000000, check_6f8457095d3f_55 100000000, check_6f8457095d3f_55 100000001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十六条　违反本条例第二十三条、第二十四条规定，施工单位有下列行为之一的，按照以下规定予以处罚：
（一）施工工地未设置硬质密闭围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的，由市、县（区）住房和城乡建设部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治；
（二）建筑土方未及时清运，或者未采用密闭式防尘网（布）遮盖的，由市、县（区）住房和城乡建设部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
任一情形 · 「违反本条例第二十三条、第二十四条规定，施工单位有下列行为之一的，按照以下规定予以处罚：」
-/
def check_6f8457095d3f_56 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6f8457095d3f_56 (x1 x2 : Bool) :
    check_6f8457095d3f_56 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6f8457095d3f_56]
example : (check_6f8457095d3f_56 false false, check_6f8457095d3f_56 false true, check_6f8457095d3f_56 true false) =
    (false, true, true) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十七条　违反本条例第二十五条规定，运输煤炭、垃圾、渣土、砂石、土方、水泥、商品混凝土、石灰、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，在城市道路上，由市、县（区）城市管理综合执法、公安机关交通管理部门按照职责责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。在公路上，由市、县（区）交通运输部门按照上述规定予以处罚。
装卸物料未采取密闭或者喷淋等方式控制扬尘排放的，由市、县（区）生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
贮存易产生扬尘的物料未密闭，或者对不能密闭的，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的，由市、县（区）生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6f8457095d3f_57 := inBand 200000 2000000
theorem rule_6f8457095d3f_57 (fen : Nat) :
    check_6f8457095d3f_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6f8457095d3f_57 199999, check_6f8457095d3f_57 200000, check_6f8457095d3f_57 2000000, check_6f8457095d3f_57 2000001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十八条　违反本条例第二十七条规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由市、县（区）住房和城乡建设等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6f8457095d3f_58 := inBand 1000000 10000000
theorem rule_6f8457095d3f_58 (fen : Nat) :
    check_6f8457095d3f_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f8457095d3f_58 999999, check_6f8457095d3f_58 1000000, check_6f8457095d3f_58 10000000, check_6f8457095d3f_58 10000001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第六十一条　违反本条例第三十四条、第三十五条规定，在禁止焚烧的区域和时段露天焚烧秸秆、枯枝落叶等产生烟尘污染的物质或者在人口集中地区对树木、花草喷洒剧毒、高毒农药的，由市、县（区）城市管理综合执法、农业农村部门按照职责责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_6f8457095d3f_61 := inBand 50000 200000
theorem rule_6f8457095d3f_61 (fen : Nat) :
    check_6f8457095d3f_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6f8457095d3f_61 49999, check_6f8457095d3f_61 50000, check_6f8457095d3f_61 200000, check_6f8457095d3f_61 200001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第六十三条　违反本条例第三十八条、第三十九条、第四十八条规定，有下列行为之一的，由市生态环境主管部门或者其派出机构责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）钢铁、建材、有色金属、石油、化工、制药、矿产开采等企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的；
（二）生产和使用产生含挥发性有机物原辅材料和产品，未在密闭空间或者设备中进行并安装、使用污染防治设施或者未采取减少废气排放措施的；
（三）工业涂装企业未使用低挥发性有机物含量的原辅材料和产品的；
（四）未按照规定设置、使用大气污染物排放口的。
通过逃避监管的方式排放大气污染物的，由市生态环境主管部门或者其派出机构责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处五日以上十日以下拘留；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_6f8457095d3f_63 := inBand 2000000 20000000
theorem rule_6f8457095d3f_63 (fen : Nat) :
    check_6f8457095d3f_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_6f8457095d3f_63 1999999, check_6f8457095d3f_63 2000000, check_6f8457095d3f_63 20000000, check_6f8457095d3f_63 20000001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第六十四条　违反本条例第四十条、第四十一条规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，城市建成区内的，由城市管理综合执法部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。城市建成区外的，由市生态环境主管部门或者其派出机构依法按照上述规定予以处罚。
在城市人民政府规定的禁止燃放时段和区域内燃放烟花爆竹的，由市、县（区）公安部门责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6f8457095d3f_64 := inBand 1000000 10000000
theorem rule_6f8457095d3f_64 (fen : Nat) :
    check_6f8457095d3f_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f8457095d3f_64 999999, check_6f8457095d3f_64 1000000, check_6f8457095d3f_64 10000000, check_6f8457095d3f_64 10000001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第六十五条　违反本条例第四十三条规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（区）市场监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）市场监督管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）城市管理综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6f8457095d3f_65 := inBand 500000 5000000
theorem rule_6f8457095d3f_65 (fen : Nat) :
    check_6f8457095d3f_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6f8457095d3f_65 499999, check_6f8457095d3f_65 500000, check_6f8457095d3f_65 5000000, check_6f8457095d3f_65 5000001) =
    (false, true, true, false) := by decide

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文
第二十六条　违反本条例第八条第三项、第四项规定，随地乱扔烟头、果皮、果核、纸屑、塑料袋、口香糖、包装物等废弃物，随地吐痰、便溺，破坏公厕卫生的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上二百元以下罚款。
违反本条例第八条第五项规定，在建筑物、构筑物等公共设施和地面、树木上涂写、刻画、喷涂、粘贴的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f91168fe104d_26 := inBand 5000 20000
theorem rule_f91168fe104d_26 (fen : Nat) :
    check_f91168fe104d_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f91168fe104d_26 4999, check_f91168fe104d_26 5000, check_f91168fe104d_26 20000, check_f91168fe104d_26 20001) =
    (false, true, true, false) := by decide

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文
第二十七条　违反本条例第十二条规定，携带犬只外出进入禁犬区域，未按规定使用束犬链，未及时清理犬只粪便的，由相应行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。不听劝阻，携带宠物强行进入宾馆、饭店等公共场所，处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f91168fe104d_27 := inBand 5000 20000
theorem rule_f91168fe104d_27 (fen : Nat) :
    check_f91168fe104d_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f91168fe104d_27 4999, check_f91168fe104d_27 5000, check_f91168fe104d_27 20000, check_f91168fe104d_27 20001) =
    (false, true, true, false) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第十一条　地方性法规的立项，应当具备下列条件：
（一）立法的事项在地方立法的权限内；
（二）拟设定的主要制度、措施无法通过其他制度、措施替代，或者以其他制度、措施替代达不到应有效果；
（三）所涉及的管理问题和体制矛盾通过立法能够得到有效解决；
（四）拟设定的主要制度、措施能够有效施行；
（五）社会发展、管理改革急迫需要该项立法；
（六）法规案草稿基本成型。
全部条件 · 「地方性法规的立项，应当具备下列条件：」
-/
def check_0c81645cd16c_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_0c81645cd16c_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c81645cd16c_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_0c81645cd16c_11, and_assoc]
example : (check_0c81645cd16c_11 true true true true true true, check_0c81645cd16c_11 true true true true true false, check_0c81645cd16c_11 false true true true true true) =
    (true, false, false) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第四十六条　市人民代表大会及其常务委员会通过的法规经报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。公告应当注明制定机关、通过时间、批准机关、批准时间和施行日期，并在公布之日起十五日内，将公告、法规文本、法规说明等有关备案材料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_0c81645cd16c_46 := remaining .day 15
theorem rule_0c81645cd16c_46 (used : Nat) :
    (∃ r : Int, check_0c81645cd16c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c81645cd16c_46 .day 14, check_0c81645cd16c_46 .day 15, check_0c81645cd16c_46 .day 16, check_0c81645cd16c_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第五十三条　市人民政府制定的规章，应当在公布后的三十日内，报送市人民代表大会常务委员会备案。报送备案的文件包括规章文本、说明和备案报告。
依照《中华人民共和国立法法》等有关规定，市人民政府制定的规章应当同时报送省人民代表大会常务委员会、省人民政府备案的，依照有关法律法规规定的程序执行。
日数余量 · 「三十日内」
-/
def check_0c81645cd16c_53 := remaining .day 30
theorem rule_0c81645cd16c_53 (used : Nat) :
    (∃ r : Int, check_0c81645cd16c_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c81645cd16c_53 .day 29, check_0c81645cd16c_53 .day 30, check_0c81645cd16c_53 .day 31, check_0c81645cd16c_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
