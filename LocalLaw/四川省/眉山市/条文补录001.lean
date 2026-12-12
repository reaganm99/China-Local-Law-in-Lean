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

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第二十一条　三苏遗址遗迹保护范围内，禁止下列行为：
（一）在文物本体上刻划、涂污、张贴、攀爬或者以其他方式故意毁坏文物；
（二）垦荒、放养动物；
（三）在非规定地点燃烧祭祀用品；
（四）倾倒垃圾、污水、粪便等废弃物；
（五）擅自砍伐、损坏树竹花草或者损毁园林绿地；
（六）法律、法规规定的其他禁止性行为。
禁止行为 · 「三苏遗址遗迹保护范围内，禁止下列行为：」
-/
def check_75ab04cb9e41_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_75ab04cb9e41_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_75ab04cb9e41_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_75ab04cb9e41_21, and_assoc]
example : (check_75ab04cb9e41_21 false false false false false false, check_75ab04cb9e41_21 false false false false false true, check_75ab04cb9e41_21 true false false false false false) =
    (false, true, true) := by decide

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第三十一条　为制作出版物、音像制品等拍摄三苏遗址遗迹和馆藏文物的，应当征得三苏遗址遗迹保护管理机构同意，签署拍摄协议，制定文物和环境保护方案，采取相应防护措施，并接受三苏遗址遗迹保护管理机构的监督指导。三苏遗址遗迹保护管理机构应当自拍摄工作完成后十个工作日内，将拍摄情况向文物行政主管部门报告。
在三苏遗址遗迹保护区域内举办大型群众性活动的，应当依法取得公安机关安全许可，并在三苏遗址遗迹保护管理机构的监督指导下制定文物和环境保护方案，采取相应防护措施。
工作日数余量 · 「十个工作日内」
-/
def check_75ab04cb9e41_31 := remaining .workday 10
theorem rule_75ab04cb9e41_31 (used : Nat) :
    (∃ r : Int, check_75ab04cb9e41_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_75ab04cb9e41_31 .workday 9, check_75ab04cb9e41_31 .workday 10, check_75ab04cb9e41_31 .workday 11, check_75ab04cb9e41_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第三十九条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_75ab04cb9e41_39 := reached 20190901
theorem rule_75ab04cb9e41_39 (d : Nat) (h : check_75ab04cb9e41_39 d) (later : Nat) (le : d ≤ later) :
    check_75ab04cb9e41_39 later := reached_later h le
example : ¬ check_75ab04cb9e41_39 20190831 ∧ check_75ab04cb9e41_39 20190901 := by
  unfold check_75ab04cb9e41_39 reached
  decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第三十一条　禁止下列影响村容村貌的行为：
（一）违规搭建生产生活用房；
（二）擅自涂写、刻画和张贴广告、墙报、标语、海报等宣传品；
（三）随意丢弃泡沫塑料餐饮具、塑料袋等生活垃圾；
（四）占用道路、广场等公共场地违规堆放物料；
（五）侵占、损毁公共绿地、广场、道路及其配套设施；
（六）其他影响村容村貌的行为。
禁止行为 · 「禁止下列影响村容村貌的行为：」
-/
def check_e94d9ca5beb4_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e94d9ca5beb4_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e94d9ca5beb4_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e94d9ca5beb4_31, and_assoc]
example : (check_e94d9ca5beb4_31 false false false false false false, check_e94d9ca5beb4_31 false false false false false true, check_e94d9ca5beb4_31 true false false false false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第三十九条　禁止下列影响垃圾治理的行为：
（一）将城镇生活垃圾、建筑垃圾、工业固体废物、医疗废物等向农村转移、倾倒、填埋；
（二）擅自丢弃、倾倒、堆放农村生活垃圾；
（三）擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾，或者未按照规定对施工过程中产生的固体废物进行利用或者处置；
（四）在露天场所或者垃圾收集容器内焚烧垃圾；
（五）擅自拆除、迁移、损毁、占用、停用农村生活垃圾收运处置设施、场所；
（六）其他影响生活垃圾治理的行为。
禁止行为 · 「禁止下列影响垃圾治理的行为：」
-/
def check_e94d9ca5beb4_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e94d9ca5beb4_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e94d9ca5beb4_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e94d9ca5beb4_39, and_assoc]
example : (check_e94d9ca5beb4_39 false false false false false false, check_e94d9ca5beb4_39 false false false false false true, check_e94d9ca5beb4_39 true false false false false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第四十四条　禁止下列影响厕所改造及粪污处置的行为：
（一）新建旱厕和露天粪坑；
（二）擅自排放、倾倒厕所粪污；
（三）其他影响厕所改造的行为。
禁止行为 · 「禁止下列影响厕所改造及粪污处置的行为：」
-/
def check_e94d9ca5beb4_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e94d9ca5beb4_44 (x1 x2 x3 : Bool) :
    check_e94d9ca5beb4_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e94d9ca5beb4_44, and_assoc]
example : (check_e94d9ca5beb4_44 false false false, check_e94d9ca5beb4_44 false false true, check_e94d9ca5beb4_44 true false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第四十九条　禁止下列影响生活污水治理的行为：
（一）将国家明令禁止的严重污染水环境的生产工艺、设备和产品向农村转移；
（二）向水体直接排放生活污水，倾倒垃圾和其他废弃物；
（三）擅自堆放污水处理过程中产生的污泥；
（四）擅自关闭、拆除、迁移或者改变污水处理设施的使用性质和内部结构；
（五）其他影响农村生活污水治理的行为。
禁止行为 · 「禁止下列影响生活污水治理的行为：」
-/
def check_e94d9ca5beb4_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e94d9ca5beb4_49 (x1 x2 x3 x4 x5 : Bool) :
    check_e94d9ca5beb4_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e94d9ca5beb4_49, and_assoc]
example : (check_e94d9ca5beb4_49 false false false false false, check_e94d9ca5beb4_49 false false false false true, check_e94d9ca5beb4_49 true false false false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第五十三条　禁止下列影响农业废弃物治理的行为：
（一）擅自直接排放未经处理的畜禽养殖粪污；
（二）擅自丢弃、掩埋、焚烧病死或者死因不明的动物尸体；
（三）在公路、河道、沟渠等场所堆放秸秆；
（四）擅自将无法降解的农用薄膜粉碎还田；
（五）其他影响农业废弃物治理的行为。
禁止行为 · 「禁止下列影响农业废弃物治理的行为：」
-/
def check_e94d9ca5beb4_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e94d9ca5beb4_53 (x1 x2 x3 x4 x5 : Bool) :
    check_e94d9ca5beb4_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e94d9ca5beb4_53, and_assoc]
example : (check_e94d9ca5beb4_53 false false false false false, check_e94d9ca5beb4_53 false false false false true, check_e94d9ca5beb4_53 true false false false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第六十二条　禁止下列影响文明乡风建设的行为：
（一）红白喜事铺张浪费，进行低俗表演、低俗婚闹；
（二）进行封建迷信活动，在公共场所、道路抛撒丧葬用品；
（三）家庭暴力，虐待家庭成员，拒绝履行赡养、扶养、抚养义务；
（四）将骨灰装棺埋葬，占用耕地修建坟墓；
（五）非法食用野生动物；
（六）其他影响文明乡风建设的行为。
禁止行为 · 「禁止下列影响文明乡风建设的行为：」
-/
def check_e94d9ca5beb4_62 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e94d9ca5beb4_62 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e94d9ca5beb4_62 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e94d9ca5beb4_62, and_assoc]
example : (check_e94d9ca5beb4_62 false false false false false false, check_e94d9ca5beb4_62 false false false false false true, check_e94d9ca5beb4_62 true false false false false false) =
    (false, true, true) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第六十六条　违反本条例第三十一条第二项规定，擅自涂写、刻画和张贴广告、墙报、标语、海报等宣传品的，由市、区县人民政府市场监督管理主管部门责令改正或者限期清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e94d9ca5beb4_66 := inBand 5000 20000
theorem rule_e94d9ca5beb4_66 (fen : Nat) :
    check_e94d9ca5beb4_66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e94d9ca5beb4_66 4999, check_e94d9ca5beb4_66 5000, check_e94d9ca5beb4_66 20000, check_e94d9ca5beb4_66 20001) =
    (false, true, true, false) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第六十八条　违反本条例第三十七条规定，未在指定地点分类投放生活垃圾的，由市、区县人民政府环境卫生主管部门责令改正；拒不改正的，对个人处五十元以上一百元以下罚款，对单位按照《中华人民共和国生态环境法典》进行处罚。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_e94d9ca5beb4_68 := inBand 5000 10000
theorem rule_e94d9ca5beb4_68 (fen : Nat) :
    check_e94d9ca5beb4_68 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_e94d9ca5beb4_68 4999, check_e94d9ca5beb4_68 5000, check_e94d9ca5beb4_68 10000, check_e94d9ca5beb4_68 10001) =
    (false, true, true, false) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文
第五十一条　市人民代表大会及其常务委员会通过的法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
常务委员会法制工作机构应当在通过之日起十五日内将报请批准的书面报告、地方性法规的文本及有关资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_6fd0924362eb_51 := remaining .day 15
theorem rule_6fd0924362eb_51 (used : Nat) :
    (∃ r : Int, check_6fd0924362eb_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6fd0924362eb_51 .day 14, check_6fd0924362eb_51 .day 15, check_6fd0924362eb_51 .day 16, check_6fd0924362eb_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文
第六十九条　本条例自2017年1月1日起施行。
施行日 · 「本条例自2017年1月1日起施行。」
-/
def check_adfa622165bf_69 := reached 20170101
theorem rule_adfa622165bf_69 (d : Nat) (h : check_adfa622165bf_69 d) (later : Nat) (le : d ≤ later) :
    check_adfa622165bf_69 later := reached_later h le
example : ¬ check_adfa622165bf_69 20161231 ∧ check_adfa622165bf_69 20170101 := by
  unfold check_adfa622165bf_69 reached
  decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文
第四十三条　违反本条例第三十七条有关规定，拒不执行重污染天气应急措施的，按照下列规定处理：
（一）拒不执行企业停产、限产的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；
（二）拒不执行停止在房屋建设、大型商业建筑装修、防水作业、外立面改造作业、道路沥青面层摊铺、管道以及栏杆喷涂作业中使用有机溶剂的，由市、县（区）人民政府确定的监督管理部门责令改正，处二万元以上十万元以下的罚款；
（三）拒不执行停止在汽车维修喷涂作业中使用有机溶剂的，由交通运输主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5ab7482024a3_43 := inBand 1000000 10000000
theorem rule_5ab7482024a3_43 (fen : Nat) :
    check_5ab7482024a3_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5ab7482024a3_43 999999, check_5ab7482024a3_43 1000000, check_5ab7482024a3_43 10000000, check_5ab7482024a3_43 10000001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第二十六条　户外广告和招牌的设置应当根据城市风貌特点、区域功能划分等合理布局、分区设置、体现特色。有下列情形之一的，不得设置户外广告：
（一）危及建（构）筑物使用安全的；
（二）利用居住建筑或者综合楼的居住部分的；
（三）利用学校、医院等公共服务性建筑的；
（四）利用屋顶或者跨街的；
（五）法律、法规规定禁止设置户外广告的情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_97d3876da6a5_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_97d3876da6a5_26 (x1 x2 x3 x4 x5 : Bool) :
    check_97d3876da6a5_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_97d3876da6a5_26, and_assoc]
example : (check_97d3876da6a5_26 false false false false false, check_97d3876da6a5_26 false false false false true, check_97d3876da6a5_26 true false false false false) =
    (false, true, true) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第三十九条　任何单位和个人都应当自觉维护环境卫生。禁止下列行为：
（一）随地吐痰，乱扔烟蒂、纸屑、果皮、包装盒（袋）、广告宣传单等废弃物，随地便溺；
（二）从车辆或者建筑物内向外抛掷物品；
（三）随意倾倒生活污水、生活垃圾、餐厨垃圾及其他废弃物；
（四）在道路、广场、绿地等城市公共场所焚烧垃圾、祭祀用品或者其他物品；
（五）法律、法规禁止的其他影响环境卫生的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_97d3876da6a5_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_97d3876da6a5_39 (x1 x2 x3 x4 x5 : Bool) :
    check_97d3876da6a5_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_97d3876da6a5_39, and_assoc]
example : (check_97d3876da6a5_39 false false false false false, check_97d3876da6a5_39 false false false false true, check_97d3876da6a5_39 true false false false false) =
    (false, true, true) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第五十九条　违反本条例第十四条第二项、第二十四条第一款规定的，由市容环境卫生行政主管部门责令限期改正或者清除；逾期未改正或者清除的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_97d3876da6a5_59 := inBand 50000 200000
theorem rule_97d3876da6a5_59 (fen : Nat) :
    check_97d3876da6a5_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_97d3876da6a5_59 49999, check_97d3876da6a5_59 50000, check_97d3876da6a5_59 200000, check_97d3876da6a5_59 200001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十条　违反本条例第十四条第六项、第十四条第七项、第二十九条第二款、第三十二条第二款、第四十条第一款、第四十条第二款、第四十一条第二款规定的，由市容环境卫生行政主管部门责令改正或者限期清除；拒不改正或者清除的，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_97d3876da6a5_60 := inBand 5000 20000
theorem rule_97d3876da6a5_60 (fen : Nat) :
    check_97d3876da6a5_60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_97d3876da6a5_60 4999, check_97d3876da6a5_60 5000, check_97d3876da6a5_60 20000, check_97d3876da6a5_60 20001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十二条　违反本条例第二十七条规定，未经市容环境卫生行政主管部门同意，擅自设置大型户外广告，影响市容的，由市容环境卫生行政主管部门责令限期拆除，并可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_97d3876da6a5_62 := inBand 200000 2000000
theorem rule_97d3876da6a5_62 (fen : Nat) :
    check_97d3876da6a5_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_97d3876da6a5_62 199999, check_97d3876da6a5_62 200000, check_97d3876da6a5_62 2000000, check_97d3876da6a5_62 2000001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十三条　违反本条例第二十八条规定，大型户外广告设置期限届满后未依法办理审批手续的，由市容环境卫生行政主管部门责令限期改正或者拆除；逾期未改正或者拆除的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_97d3876da6a5_63 := inBand 20000 200000
theorem rule_97d3876da6a5_63 (fen : Nat) :
    check_97d3876da6a5_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_97d3876da6a5_63 19999, check_97d3876da6a5_63 20000, check_97d3876da6a5_63 200000, check_97d3876da6a5_63 200001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十四条　违反本条例第三十一条规定，店招店牌不符合户外广告设置规划的，由市容环境卫生行政主管部门责令限期改正；逾期未改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_97d3876da6a5_64 := inBand 10000 100000
theorem rule_97d3876da6a5_64 (fen : Nat) :
    check_97d3876da6a5_64 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_97d3876da6a5_64 9999, check_97d3876da6a5_64 10000, check_97d3876da6a5_64 100000, check_97d3876da6a5_64 100001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_97d3876da6a5_67 := reached 20190101
theorem rule_97d3876da6a5_67 (d : Nat) (h : check_97d3876da6a5_67 d) (later : Nat) (le : d ≤ later) :
    check_97d3876da6a5_67 later := reached_later h le
example : ¬ check_97d3876da6a5_67 20181231 ∧ check_97d3876da6a5_67 20190101 := by
  unfold check_97d3876da6a5_67 reached
  decide

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文
第三十条　违反本条例第十五条规定，携带犬只出户不束犬链（绳）或者未装入犬袋、犬笼，干扰他人正常生活的，由公安机关予以警告，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_35ace803d647_30 := inBand 20000 50000
theorem rule_35ace803d647_30 (fen : Nat) :
    check_35ace803d647_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_35ace803d647_30 19999, check_35ace803d647_30 20000, check_35ace803d647_30 50000, check_35ace803d647_30 50001) =
    (false, true, true, false) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第十六条　符合设立业主大会条件的，建设单位应当在条件具备之日起三十日内向物业服务区域所在地街道办事处（乡、镇人民政府）书面申请设立业主大会，并同时移交业主名册、业主专有部分面积、建筑物总面积等相关资料。
建设单位未及时书面申请设立业主大会的，同一物业服务区域内二十名以上业主可以联名向物业服务区域所在地街道办事处（乡、镇人民政府）提出设立业主大会的书面申请，并提供业主身份证明材料。
建设单位已注销的，街道办事处（乡、镇人民政府）或者居民（村民）委员会可以向市、区县人民政府住房和城乡建设、自然资源、不动产登记等主管部门、专业经营单位申请查询和调取筹备成立业主大会所需要的资料，相关单位应当依法予以配合。
日数余量 · 「三十日内」
-/
def check_f8d46ccd85fa_16 := remaining .day 30
theorem rule_f8d46ccd85fa_16 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8d46ccd85fa_16 .day 29, check_f8d46ccd85fa_16 .day 30, check_f8d46ccd85fa_16 .day 31, check_f8d46ccd85fa_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第十七条　街道办事处（乡、镇人民政府）应当自收到设立业主大会书面申请之日起三十日内，组织业主成立业主大会筹备组。
筹备组应当将成员名单以书面形式在物业服务区域内予以公示，公示时间不少于七日。业主对成员名单有异议的，由街道办事处（乡、镇人民政府）、居民（村民）委员会协调解决。
筹备组人数应当为单数，组长由街道办事处（乡、镇人民政府）代表担任。居民（村民）委员会应当在筹备组开展筹备工作前，组织筹备组成员进行培训。
筹备组应当自公告成立之日起六个月内组织召开首次业主大会会议，逾期不能召开的，筹备组自行解散。
日数余量 · 「自收到设立业主大会书面申请之日起三十日内」
-/
def check_f8d46ccd85fa_17 := remaining .day 30
theorem rule_f8d46ccd85fa_17 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8d46ccd85fa_17 .day 29, check_f8d46ccd85fa_17 .day 30, check_f8d46ccd85fa_17 .day 31, check_f8d46ccd85fa_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十二条　业主委员会由业主大会选举产生，由五至十五人单数组成，实行任期制，每届任期不超过五年，可以连选连任。委员具体人数、任期和选举结果的确认应当在业主大会议事规则中明确约定。
业主委员会应当自选举之日起七日内召开首次会议，推选业主委员会主任和副主任。
业主委员会可以设置候补委员，候补委员名额不得超过业主委员人数的百分之五十。业主委员会出现缺额时，应当按照候补委员得票数顺序依次递补，并将人员变动情况在物业服务区域显著位置公告十五日。候补委员的产生办法由业主大会会议决定或者在业主大会议事规则中规定。
日数余量 · 「自选举之日起七日内」
-/
def check_f8d46ccd85fa_22 := remaining .day 7
theorem rule_f8d46ccd85fa_22 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f8d46ccd85fa_22 .day 6, check_f8d46ccd85fa_22 .day 7, check_f8d46ccd85fa_22 .day 8, check_f8d46ccd85fa_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十四条　业主委员会应当在选举产生之日起三十日内持相关资料到物业服务区域所在地的街道办事处（乡、镇人民政府）备案，街道办事处（乡、镇人民政府）应当在收到备案材料后抄送区县人民政府住房和城乡建设主管部门、公安派出所、居民（村民）委员会。
业主委员会备案的有关事项发生变更的，应当自变更之日起三十日内向街道办事处（乡、镇人民政府）报告变更登记事项，并在物业服务区域内显著位置公告十五日。
业主委员会持街道办事处（乡、镇人民政府）相关证明材料可以刻制印章、开立银行账户，并将印章式样和银行账号报送街道办事处（乡、镇人民政府）。
日数余量 · 「自变更之日起三十日内」
-/
def check_f8d46ccd85fa_24 := remaining .day 30
theorem rule_f8d46ccd85fa_24 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8d46ccd85fa_24 .day 29, check_f8d46ccd85fa_24 .day 30, check_f8d46ccd85fa_24 .day 31, check_f8d46ccd85fa_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十九条　业主委员会应当在任期届满九十日前向街道办事处（乡、镇人民政府）书面提交换届选举工作方案，组织召开业主大会会议，进行换届选举。业主委员会在规定时间内不组织换届选举的，街道办事处（乡、镇人民政府）应当责令其限期改选；逾期仍不组织的，应当在街道办事处（乡、镇人民政府）、居民（村民）委员会指导和协助下，成立换届选举筹备组选举产生新一届业主委员会。
换届选举期间，业主委员会不得就选聘、解聘物业服务人或者调整物业收费标准等重大事项作出决定。但发生危及房屋安全和人身、财产安全的紧急情况，需要立即使用住宅专项维修资金维修、改造的除外。
业主委员会应当自换届完成之日起十日内，将保管的档案资料、印章及其他属于全体业主共有的财物移交至新一届业主委员会。拒不移交的，新一届业主委员会可以请求街道办事处（乡、镇人民政府）责令移交。有侵占公共财物、隐匿会计账簿等违法行为的，由公安机关依法调查、处理。
日数余量 · 「自换届完成之日起十日内」
-/
def check_f8d46ccd85fa_29 := remaining .day 10
theorem rule_f8d46ccd85fa_29 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f8d46ccd85fa_29 .day 9, check_f8d46ccd85fa_29 .day 10, check_f8d46ccd85fa_29 .day 11, check_f8d46ccd85fa_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第三十条　市、区县人民政府住房和城乡建设主管部门应当根据建设单位或者业主委员会的申请，以建设用地规划许可证确定的红线图范围为基础，综合考虑规划条件、土地使用权属范围、建筑物规模、共用设施设备、自然界线、社区建设等因素，自受理申请之日起二十日内依法划定辖区内的物业服务区域，并于划定后七日内书面告知街道办事处（乡、镇人民政府）。
分期开发建设或者两个以上建设单位开发建设的物业，其配套设施设备是共用的，应当划分为一个物业服务区域；物业服务区域已经分割成多个自然街区，且其配套设施设备能够分割、独立使用的，可以向主管部门申请划分为不同的物业服务区域，但影响消防安全的除外。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_f8d46ccd85fa_30 := remaining .day 20
theorem rule_f8d46ccd85fa_30 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f8d46ccd85fa_30 .day 19, check_f8d46ccd85fa_30 .day 20, check_f8d46ccd85fa_30 .day 21, check_f8d46ccd85fa_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第三十六条　建设单位应当在物业交付使用十五日前组织物业服务人，对物业共有部位、共用设施设备及项目相关工程建设竣工验收技术资料开展承接查验。承接前期物业服务项目时，应当按照国家相关规定和前期物业服务合同的约定，由双方共同签订承接查验协议，制作承接查验记录，并逐项登记。物业承接查验应当邀请买受人代表、居民（村民）委员会、街道办事处（乡、镇人民政府）、区县人民政府住房和城乡建设主管部门参加，可以聘请相关专业机构协助进行。
物业服务人应当自物业交接之日起三十日内，将前期物业服务合同、建设单位移交的资料、物业承接查验记录、承接查验协议及其他有关资料向市、区县人民政府住房和城乡建设主管部门备案，并在物业服务区域显著位置公示。市、区县人民政府住房和城乡建设主管部门应当自备案后七日内将备案材料抄送街道办事处（乡、镇人民政府）存档。
前期物业服务合同终止时，物业服务人应当将承接查验资料移交业主委员会。
日数余量 · 「自物业交接之日起三十日内」
-/
def check_f8d46ccd85fa_36 := remaining .day 30
theorem rule_f8d46ccd85fa_36 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8d46ccd85fa_36 .day 29, check_f8d46ccd85fa_36 .day 30, check_f8d46ccd85fa_36 .day 31, check_f8d46ccd85fa_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第四十条　物业服务人应当及时将下列信息在物业服务区域内显著位置公布，并及时更新：
（一）营业执照、项目负责人及联系方式、专业人员资格证书、客服及工程维修联系电话、物业服务投诉电话；
（二）物业管理方案及物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）物业服务工作安排及完成情况；
（四）电梯、消防、监控等专项设施设备维修保养合同、维修保养单位资质、联系方式和应急处置方案等；
（五）住宅专项维修资金使用情况；
（六）文明卫生公约；
（七）房屋装饰装修中的注意事项和禁止行为；
（八）树木修剪移栽等容易引发业主争议的维修养护事项；
（九）入户家政保洁、儿童代接代送、病人送医看护、居家养老等特约服务项目种类及收费标准；
（十）停车库（位）收费标准及空余情况；
（十一）物业共有部分及共用设施设备经营收益的使用情况；
（十二）节假日服务事项、社区文化活动安排；
（十三）其他应当公开发布的信息。
业主对公示内容有异议的，物业服务人应当在三日内答复。
日数余量 · 「三日内」
-/
def check_f8d46ccd85fa_40 := remaining .day 3
theorem rule_f8d46ccd85fa_40 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f8d46ccd85fa_40 .day 2, check_f8d46ccd85fa_40 .day 3, check_f8d46ccd85fa_40 .day 4, check_f8d46ccd85fa_40 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第五十条　物业服务人不得有下列行为：
（一）擅自提高物业服务收费标准，降低物业服务标准或者减少服务项目；
（二）擅自利用共有部分及共用设施设备进行经营；
（三）擅自设置或者允许他人设置营业摊点；
（四）擅自改变物业服务用房等共有物业用途；
（五）擅自停水、停电、停燃气；
（六）挪用住宅专项维修资金；
（七）将全部物业服务业务整体转让；
（八）骗取、挪用或者侵占业主共有财产或者收益；
（九）泄露业主、物业使用人信息；
（十）恶意骚扰或者打击报复业主、物业使用人；
（十一）法律、法规规定的其他禁止行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_f8d46ccd85fa_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_f8d46ccd85fa_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_f8d46ccd85fa_50 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_f8d46ccd85fa_50, and_assoc]
example : (check_f8d46ccd85fa_50 false false false false false false false false false false false, check_f8d46ccd85fa_50 false false false false false false false false false false true, check_f8d46ccd85fa_50 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第六十三条　发生下列情况时，物业服务人应当配合业主委员会或者相关业主采取应急防范措施，并先行组织维修、更新。同时，由业主大会或者业主委员会凭应急使用住宅专项维修资金使用方案向物业所在地市、区县人民政府住房和城乡建设主管部门报告，经核准后其费用在住宅专项维修资金中列支。业主委员会申请使用维修资金的，事后应当向业主大会书面说明情况：
（一）屋顶防水损坏造成渗漏的；
（二）电梯、消防、安防、无障碍设施等共用设施设备故障，存在严重安全隐患的；
（三）楼体外墙墙面、建筑附属构件有脱落危险，危及人身安全的；
（四）专用供排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（五）公共护栏（围）破损严重，危害公共安全的；
（六）尚未移交给专业经营单位运营管理和维护的供水、供电相关管线和设施设备发生故障，严重影响业主生活或者危及人身财产安全的；
（七）因自然灾害等其他原因导致物业共有部分及共用设施设备损坏，需要应急使用住宅专项维修资金的。
市、区县人民政府住房和城乡建设主管部门应当自收到应急维修资金使用书面申请之日起三个工作日内办理相关手续。应急维修工程竣工验收后，应当将使用维修资金总额及业主分摊情况在物业服务区域内显著位置公告。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起三个工作日内」
-/
def check_f8d46ccd85fa_63 := remaining .workday 3
theorem rule_f8d46ccd85fa_63 (used : Nat) :
    (∃ r : Int, check_f8d46ccd85fa_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_f8d46ccd85fa_63 .workday 2, check_f8d46ccd85fa_63 .workday 3, check_f8d46ccd85fa_63 .workday 4, check_f8d46ccd85fa_63 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第七十五条　建设单位违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门按照下列规定予以处罚：
（一）违反本条例第十五条第一款、第十六条第一款规定，未缴存首次业主大会筹备经费或者未报告申请成立业主大会的，责令限期改正；逾期未改正的，处十万元以上十五万元以下罚款。
（二）违反本条例第三十一条规定，未向物业买受人明示相关事项的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（三）违反本条例第三十二条规定，未按照规定配置或者擅自处分物业服务用房和业主委员会议事活动用房的，责令限期改正，给予警告，没收违法所得，并处二十万元以上五十万元以下罚款。
（四）违反本条例第三十三条第二款、第三款规定，未依法选聘物业服务人，或者未经批准，擅自采用协议方式选聘物业服务人的，责令限期改正，给予警告，可以并处五万元以上十万元以下罚款。
（五）违反本条例第三十六条第一款规定，将未经查验或者查验不合格的物业交付使用的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_f8d46ccd85fa_75 := inBand 10000000 15000000
theorem rule_f8d46ccd85fa_75 (fen : Nat) :
    check_f8d46ccd85fa_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_f8d46ccd85fa_75 9999999, check_f8d46ccd85fa_75 10000000, check_f8d46ccd85fa_75 15000000, check_f8d46ccd85fa_75 15000001) =
    (false, true, true, false) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第七十六条　物业服务人违反本条例的规定，有下列行为之一的，由住房和城乡建设主管部门按照下列规定予以处罚：
（一）违反本条例第三十七条第二款规定，承接未经查验或者查验不合格物业的，责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；给业主造成损害的，应当依法承担赔偿责任。
（二）违反本条例第四十条规定，未公布物业服务相关信息的，给予警告，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（三）违反本条例第四十三条第二款规定，未履行退出交接手续，擅自退出物业服务区域或者停止服务业务的，责令限期改正；逾期未改正的，处三万元以上五万元以下罚款。
（四）违反本条例第四十九条第四款规定，未履行报告义务的，处二千元以上一万元以下罚款。
（五）违反本条例第五十条第五项规定，擅自停水、停电、停燃气的，责令限期改正，处二千元以上一万元以下的罚款。
（六）违反本条例第五十条第九项规定，泄露业主、物业使用人信息的，责令改正，没收违法所得，给予警告；拒不改正的，处五千元以上两万元以下罚款。
物业服务人违反本条例第五十条第一项规定，擅自提高物业服务收费标准、降低物业服务标准或者减少服务项目的，由市、区县人民政府市场监督管理主管部门依法查处。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_f8d46ccd85fa_76 := inBand 3000000 10000000
theorem rule_f8d46ccd85fa_76 (fen : Nat) :
    check_f8d46ccd85fa_76 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f8d46ccd85fa_76 2999999, check_f8d46ccd85fa_76 3000000, check_f8d46ccd85fa_76 10000000, check_f8d46ccd85fa_76 10000001) =
    (false, true, true, false) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第四十六条　违反本条例第十五条第三款规定，擅自改变、破坏集中式饮用水水源保护区地理界标、警示标志、隔离设施和监控设施的，由市、区县人民政府环境保护主管部门责令停止违法行为，恢复原状；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_004236776583_46 := inBand 500000 2000000
theorem rule_004236776583_46 (fen : Nat) :
    check_004236776583_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_004236776583_46 499999, check_004236776583_46 500000, check_004236776583_46 2000000, check_004236776583_46 2000001) =
    (false, true, true, false) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第四十七条　违反本条例第十九条规定，在集中式饮用水水源准保护区内有下列行为之一的，按照规定给予处罚：
（一）违反第一款第一项规定，使用炸药、毒药、电具等捕杀各种水生动物的，由市、区县人民政府农业和畜牧主管部门没收渔获物和违法所得，情节严重的，处一千元以上五万元以下的罚款。
（二）违反第一款第二项规定，使用窝料诱饵进行垂钓活动的，由市、区县人民政府环境保护主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_004236776583_47 := inBand 100000 5000000
theorem rule_004236776583_47 (fen : Nat) :
    check_004236776583_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_004236776583_47 99999, check_004236776583_47 100000, check_004236776583_47 5000000, check_004236776583_47 5000001) =
    (false, true, true, false) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第五十条　在集中式饮用水水源保护区内建设畜禽养殖场（小区）的，由市、区县人民政府环境保护主管部门责令停止违法行为，处二十万元以上五十万元以下罚款，并报市、区县人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_004236776583_50 := inBand 20000000 50000000
theorem rule_004236776583_50 (fen : Nat) :
    check_004236776583_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_004236776583_50 19999999, check_004236776583_50 20000000, check_004236776583_50 50000000, check_004236776583_50 50000001) =
    (false, true, true, false) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第五十一条　在集中式饮用水水源保护区内使用农药的，由区县人民政府农业和畜牧或者林业主管部门按照职责分工责令改正，使用者为单位的，处五万元以上十万元以下罚款；使用者为个人的，处五千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_004236776583_51 := inBand 5000000 10000000
theorem rule_004236776583_51 (fen : Nat) :
    check_004236776583_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_004236776583_51 4999999, check_004236776583_51 5000000, check_004236776583_51 10000000, check_004236776583_51 10000001) =
    (false, true, true, false) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第五十三条　有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人给予处分：
（一）未依法划定或者调整集中式饮用水水源保护区的；
（二）未建立集中式饮用水水源保护联防联控机制的；
（三）未按要求制定和实施饮用水水源保护规划，拟定饮用水水源污染事故处理应急预案的；
（四）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（五）对集中式饮用水水源保护区内难以确定责任人的污染源，不采取有效措施及时处理的；
（六）未按照规定设置界碑、界牌、警示标志、隔离防护设施、监控设施以及建设其他保护与治理工程设施的；
（七）未履行巡查、监测和环境质量评估等职能的；
（八）篡改、伪造或者指使篡改、伪造监测数据的；
（九）未及时公开水环境信息的；
（十）未及时处理投诉举报的；
（十一）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人给予处分：」
-/
def check_004236776583_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_004236776583_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_004236776583_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_004236776583_53, and_assoc]
example : (check_004236776583_53 false false false false false false false false false false false, check_004236776583_53 false false false false false false false false false false true, check_004236776583_53 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文
第三十四条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_1b8df62c3d2f_34 := reached 20230901
theorem rule_1b8df62c3d2f_34 (d : Nat) (h : check_1b8df62c3d2f_34 d) (later : Nat) (le : d ≤ later) :
    check_1b8df62c3d2f_34 later := reached_later h le
example : ¬ check_1b8df62c3d2f_34 20230831 ∧ check_1b8df62c3d2f_34 20230901 := by
  unfold check_1b8df62c3d2f_34 reached
  decide

end LocalLaw.Supplement
