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

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第四十二条　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和玉溪人大网、市级主要媒体上刊载，以常务委员会公报上刊登的法规文本为标准文本。
地方性法规被修改的，应当公布新的法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_9585e9b28bbf_42 := remaining .day 30
theorem rule_9585e9b28bbf_42 (used : Nat) :
    (∃ r : Int, check_9585e9b28bbf_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9585e9b28bbf_42 .day 29, check_9585e9b28bbf_42 .day 30, check_9585e9b28bbf_42 .day 31, check_9585e9b28bbf_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第四十三条　常务委员会在地方性法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_9585e9b28bbf_43 := remaining .day 15
theorem rule_9585e9b28bbf_43 (used : Nat) :
    (∃ r : Int, check_9585e9b28bbf_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9585e9b28bbf_43 .day 14, check_9585e9b28bbf_43 .day 15, check_9585e9b28bbf_43 .day 16, check_9585e9b28bbf_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文
第二十二条　禁止下列影响农村生活污水、厕所治理的行为：
（一）向河道、湖泊、湿地、水库、沟渠、饮用水水源等水体直接排放生活污水、粪便，倾倒垃圾和其他废弃物；
（二）向公共场所、村庄道路倾倒生活污水；
（三）损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）新建旱厕；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列影响农村生活污水、厕所治理的行为：」
-/
def check_2d4b794c1475_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2d4b794c1475_22 (x1 x2 x3 x4 x5 : Bool) :
    check_2d4b794c1475_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2d4b794c1475_22, and_assoc]
example : (check_2d4b794c1475_22 false false false false false, check_2d4b794c1475_22 false false false false true, check_2d4b794c1475_22 true false false false false) =
    (false, true, true) := by decide

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文
第三十三条　禁止下列影响农村垃圾、农业废弃物治理的行为：
（一）在非指定地点堆放、弃置、倾倒、掩埋、焚烧生活垃圾；
（二）将城市生活垃圾、建筑垃圾、工业固体废物、医疗废物等向农村转移、倾倒、填埋；
（三）侵占、损坏、擅自迁移生活垃圾收集、转运、处置设施、场所，或者擅自改变其用途；
（四）未经无害化处理直接向环境排放畜禽养殖废弃物；
（五）在道路、河道、沟渠等场所堆放、弃置秸秆、柴草、废菜叶、废果等；
（六）生产者、经营者、使用者未按照规定及时回收废旧农用薄膜或者农业投入品的包装废弃物；
（七）在禁烧区域或者禁烧时段露天焚烧秸秆；
（八）未按照规定处理或者随意弃置病死动物、病害动物产品；
（九）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列影响农村垃圾、农业废弃物治理的行为：」
-/
def check_2d4b794c1475_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2d4b794c1475_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2d4b794c1475_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2d4b794c1475_33, and_assoc]
example : (check_2d4b794c1475_33 false false false false false false false false false, check_2d4b794c1475_33 false false false false false false false false true, check_2d4b794c1475_33 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文
第四十一条　禁止下列影响村容村貌治理的行为：
（一）随处张贴、悬挂、喷涂小广告；
（二）占用道路、广场等公共场所堆放农家肥、秸秆、建筑材料、杂物等；
（三）擅自搭建生产生活用房、厕所、畜禽圈舍；
（四）侵占、损毁公共绿地、广场、道路及其配套设施；
（五）损坏村庄和集镇的卫生公厕、垃圾和污水处理等公共设施；
（六）乱停乱放车辆、农用机械；
（七）损害古树名木或者盗伐、滥伐农村水源林、景观林；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列影响村容村貌治理的行为：」
-/
def check_2d4b794c1475_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2d4b794c1475_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2d4b794c1475_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2d4b794c1475_41, and_assoc]
example : (check_2d4b794c1475_41 false false false false false false false false, check_2d4b794c1475_41 false false false false false false false true, check_2d4b794c1475_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文
第四十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2d4b794c1475_47 := reached 20260101
theorem rule_2d4b794c1475_47 (d : Nat) (h : check_2d4b794c1475_47 d) (later : Nat) (le : d ≤ later) :
    check_2d4b794c1475_47 later := reached_later h le
example : ¬ check_2d4b794c1475_47 20251231 ∧ check_2d4b794c1475_47 20260101 := by
  unfold check_2d4b794c1475_47 reached
  decide

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_bf961083adc0_40 := reached 20240101
theorem rule_bf961083adc0_40 (d : Nat) (h : check_bf961083adc0_40 d) (later : Nat) (le : d ≤ later) :
    check_bf961083adc0_40 later := reached_later h le
example : ¬ check_bf961083adc0_40 20231231 ∧ check_bf961083adc0_40 20240101 := by
  unfold check_bf961083adc0_40 reached
  decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第十九条　工程建设项目附属绿化工程竣工后，建设单位应当组织验收。
城镇绿化行政主管部门应当按照规定对相关绿化工程是否符合设计方案参与验收，并分别向城乡规划行政主管部门和建设单位出具验收意见。验收不合格的，城乡规划行政主管部门不予规划验收。
建设单位应当在竣工验收后30日内将绿化工程资料报城镇绿化行政主管部门备案。
日数余量 · 「30日内」
-/
def check_841d63c6c2e1_19 := remaining .day 30
theorem rule_841d63c6c2e1_19 (used : Nat) :
    (∃ r : Int, check_841d63c6c2e1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_841d63c6c2e1_19 .day 29, check_841d63c6c2e1_19 .day 30, check_841d63c6c2e1_19 .day 31, check_841d63c6c2e1_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第二十四条　禁止擅自砍伐树木。
有下列情形之一的，由养护责任人提出申请，经城镇绿化行政主管部门批准后方可砍伐：
（一）严重影响居民采光、通风和居住安全的；
（二）对人身安全或者其他设施构成威胁的；
（三）发生严重病虫害已无法挽救或者自然枯死的；
（四）因树木生长抚育需要的。
砍伐公共绿地内树木的，城镇绿化行政主管部门应当听取社会公众意见，砍伐数量较多或者有特殊价值的树木应当召开论证会、听证会等听取意见。
因抢险救灾和处理突发事件确需砍伐树木的，有关部门应当及时告知城镇绿化行政主管部门，并在险情排除后3个工作日内到城镇绿化行政主管部门补办手续。
工作日数余量 · 「3个工作日内」
-/
def check_841d63c6c2e1_24 := remaining .workday 3
theorem rule_841d63c6c2e1_24 (used : Nat) :
    (∃ r : Int, check_841d63c6c2e1_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_841d63c6c2e1_24 .workday 2, check_841d63c6c2e1_24 .workday 3, check_841d63c6c2e1_24 .workday 4, check_841d63c6c2e1_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第二十七条　禁止下列损坏绿化及其设施的行为：
（一）攀折花木、采摘花果枝叶，损坏草坪、绿篱，在树木上钉拴、划刻、晾晒衣物；
（二）在绿地内行驶、停放车辆、燃放烟花爆竹；
（三）在绿地、花坛（池）内倾倒垃圾、废渣，排放废水、废气，堆放物料或者取土、填埋、焚烧物品；
（四）在绿地内擅自设置营业摊位、广告设施，或者在树木上设置广告；
（五）在绿地内种植蔬菜等农作物或者饲养家禽家畜；
（六）对树木剥皮、挖根，向树木倾倒热水、酸液、机油等妨害树木正常生长的物质或者硬化树穴、树池；
（七）将树木作为承重支撑物、固定物，依树搭棚、盖房或者围圈树木；
（八）其他损害绿化及其设施的行为。
禁止行为 · 「禁止下列损坏绿化及其设施的行为：」
-/
def check_841d63c6c2e1_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_841d63c6c2e1_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_841d63c6c2e1_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_841d63c6c2e1_27, and_assoc]
example : (check_841d63c6c2e1_27 false false false false false false false false, check_841d63c6c2e1_27 false false false false false false false true, check_841d63c6c2e1_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第三十一条　有下列行为之一的，由城镇绿化行政主管部门予以处罚；造成损失的，应当负赔偿责任：
（一）工程建设项目竣工后未达到本条例第十五条规定的绿地率标准的，责令限期改正；逾期不改的，按照不足绿地面积处以每平方米1万元以上3万元以下的罚款；
（二）养护责任人未按照本条例第二十二条第一款规定履行养护责任的，责令限期改正，可以处2000元以上1万元以下的罚款；
（三）违反本条例第二十四条第一款规定，擅自砍伐树木的，责令停止违法行为，按照规定补植树木，并处以2000元以上1万元以下的罚款；
（四）违反本条例第二十六条第一款、第三款规定，擅自占用绿地或者临时占用绿地未按期归还的，责令改正，恢复原状，可以并处1000元以上3000元以下罚款；情节严重的处以5000元以上2万元以下罚款；
（五）违反本条例第二十七条第一项、第二项规定的，责令改正，可以处50元以上200元以下的罚款；
（六）违反本条例第二十七条第三项至七项规定的，责令停止侵害，并处以1000元以上5000元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_841d63c6c2e1_31 := inBand 1000000 3000000
theorem rule_841d63c6c2e1_31 (fen : Nat) :
    check_841d63c6c2e1_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_841d63c6c2e1_31 999999, check_841d63c6c2e1_31 1000000, check_841d63c6c2e1_31 3000000, check_841d63c6c2e1_31 3000001) =
    (false, true, true, false) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第三十四条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_841d63c6c2e1_34 := reached 20180301
theorem rule_841d63c6c2e1_34 (d : Nat) (h : check_841d63c6c2e1_34 d) (later : Nat) (le : d ≤ later) :
    check_841d63c6c2e1_34 later := reached_later h le
example : ¬ check_841d63c6c2e1_34 20180228 ∧ check_841d63c6c2e1_34 20180301 := by
  unfold check_841d63c6c2e1_34 reached
  decide

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文
第三十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_ebc49b155cab_38 := reached 20220101
theorem rule_ebc49b155cab_38 (d : Nat) (h : check_ebc49b155cab_38 d) (later : Nat) (le : d ≤ later) :
    check_ebc49b155cab_38 later := reached_later h le
example : ¬ check_ebc49b155cab_38 20211231 ∧ check_ebc49b155cab_38 20220101 := by
  unfold check_ebc49b155cab_38 reached
  decide

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文
第十二条　违反本条例规定，有下列行为之一的，由易门县人民政府工业和信息化主管部门予以处罚：
（一）损坏或者擅自移动、拆除工业遗产标志和其他工业遗产保护设施的，责令改正，给予警告，可以并处200元以上1000元以下的罚款；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀爬的，责令改正；拒不改正的，给予警告，可以并处50元以上200元以下的罚款；情节较重的，处200元以上1000元以下的罚款；
（三）损毁或者擅自移动、拆除工业遗产的，责令改正，处2万元以上10万元以下的罚款；造成严重后果的，处10万元以上50万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由易门县人民政府工业和信息化主管部门予以处罚：」
-/
def check_b6de7b4ee791_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b6de7b4ee791_12 (x1 x2 x3 : Bool) :
    check_b6de7b4ee791_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b6de7b4ee791_12, and_assoc]
example : (check_b6de7b4ee791_12 false false false, check_b6de7b4ee791_12 false false true, check_b6de7b4ee791_12 true false false) =
    (false, true, true) := by decide

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文
第十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b6de7b4ee791_14 := reached 20250501
theorem rule_b6de7b4ee791_14 (d : Nat) (h : check_b6de7b4ee791_14 d) (later : Nat) (le : d ≤ later) :
    check_b6de7b4ee791_14 later := reached_later h le
example : ¬ check_b6de7b4ee791_14 20250430 ∧ check_b6de7b4ee791_14 20250501 := by
  unfold check_b6de7b4ee791_14 reached
  decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第二十八条　森林防火期内，在森林防火区禁止下列行为：
（一）吸烟、烧纸、烧香、烧蜂、烧荒、烤火、野炊、使用火把照明、焚烧垃圾、燃放烟花爆竹和孔明灯；
（二）使用烟熏、火攻、电击等方式狩猎；
（三）携带火种、易燃易爆物品以及其他可能引起森林火灾的物品进入森林防火区；
（四）擅自实施烧除、炼山造林、勘察、开采矿藏和建设工程的野外用火；
（五）擅自进行烧灰积肥、烧秸秆、烧炭等野外农事用火；
（六）其他易引发森林火灾的行为。
禁止行为 · 「森林防火期内，在森林防火区禁止下列行为：」
-/
def check_0fb1064fbee3_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0fb1064fbee3_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0fb1064fbee3_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0fb1064fbee3_28, and_assoc]
example : (check_0fb1064fbee3_28 false false false false false false, check_0fb1064fbee3_28 false false false false false true, check_0fb1064fbee3_28 true false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十三条　违反本条例第十五条第二款规定，拒不执行政府发布的决定、命令，擅自进入森林高火险区活动的，由县级以上人民政府森林防火主管部门责令改正，给予警告，对个人并处500元以上2000元以下罚款，对单位并处2000元以上5000元以下罚款；阻碍国家机关工作人员依法执行职务的，依照《中华人民共和国治安管理处罚法》有关规定处理。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_0fb1064fbee3_43 := inBand 50000 200000
theorem rule_0fb1064fbee3_43 (fen : Nat) :
    check_0fb1064fbee3_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0fb1064fbee3_43 49999, check_0fb1064fbee3_43 50000, check_0fb1064fbee3_43 200000, check_0fb1064fbee3_43 200001) =
    (false, true, true, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十五条　对违反本条例第二十三条规定，拒绝实名登记、接受检查的单位和个人，由县级以上人民政府森林防火主管部门责令改正，给予警告，对个人并处200元以上1000元以下罚款，对单位并处5000元以上1万元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_0fb1064fbee3_45 := inBand 20000 100000
theorem rule_0fb1064fbee3_45 (fen : Nat) :
    check_0fb1064fbee3_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0fb1064fbee3_45 19999, check_0fb1064fbee3_45 20000, check_0fb1064fbee3_45 100000, check_0fb1064fbee3_45 100001) =
    (false, true, true, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十六条　违反本条例第二十四条规定，森林防火区内的有关单位或者个人接到森林火灾隐患整改通知书后逾期不消除火灾隐患的，由县级以上人民政府森林防火主管部门责令改正，给予警告，对个人并处500元以上2000元以下罚款，对单位并处5000元以上1万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_0fb1064fbee3_46 := inBand 50000 200000
theorem rule_0fb1064fbee3_46 (fen : Nat) :
    check_0fb1064fbee3_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0fb1064fbee3_46 49999, check_0fb1064fbee3_46 50000, check_0fb1064fbee3_46 200000, check_0fb1064fbee3_46 200001) =
    (false, true, true, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十七条　违反本条例第十九条第二款、第二十八条、第二十九条规定，未引起森林火灾的，由县级以上人民政府森林防火主管部门责令停止违法行为，给予警告，对个人并处200元以上1000元以下罚款，对单位并处1万元以上2万元以下罚款；引起森林火灾的，责令限期更新造林，对个人并处1000元以上3000元以下罚款，对单位并处2万元以上5万元以下罚款，并应当依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_0fb1064fbee3_47 := inBand 20000 100000
theorem rule_0fb1064fbee3_47 (fen : Nat) :
    check_0fb1064fbee3_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0fb1064fbee3_47 19999, check_0fb1064fbee3_47 20000, check_0fb1064fbee3_47 100000, check_0fb1064fbee3_47 100001) =
    (false, true, true, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十八条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_0fb1064fbee3_48 := reached 20180601
theorem rule_0fb1064fbee3_48 (d : Nat) (h : check_0fb1064fbee3_48 d) (later : Nat) (le : d ≤ later) :
    check_0fb1064fbee3_48 later := reached_later h le
example : ¬ check_0fb1064fbee3_48 20180531 ∧ check_0fb1064fbee3_48 20180601 := by
  unfold check_0fb1064fbee3_48 reached
  decide

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文
第十四条　泉域保护范围内，禁止下列行为：
（一）新建、改建、扩建可能造成地下水污染的建设项目；
（二）擅自打井、挖泉、截流、引水；
（三）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（五）畜禽规模养殖；
（六）法律、法规规定的其他行为。
禁止行为 · 「泉域保护范围内，禁止下列行为：」
-/
def check_aa6ea792ce09_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_aa6ea792ce09_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_aa6ea792ce09_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_aa6ea792ce09_14, and_assoc]
example : (check_aa6ea792ce09_14 false false false false false false, check_aa6ea792ce09_14 false false false false false true, check_aa6ea792ce09_14 true false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文
第十七条　违反本条例规定，损毁、涂改或者擅自移动保护标志和提示标识的，由县（市、区）人民政府水行政主管部门责令改正，恢复原状，可以处200元以上1000元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_aa6ea792ce09_17 := inBand 20000 100000
theorem rule_aa6ea792ce09_17 (fen : Nat) :
    check_aa6ea792ce09_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_aa6ea792ce09_17 19999, check_aa6ea792ce09_17 20000, check_aa6ea792ce09_17 100000, check_aa6ea792ce09_17 100001) =
    (false, true, true, false) := by decide

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文
第二十七条　违反本条例规定有下列行为之一的，按照下列规定给予处罚：
（一）违反第十七条第七项规定的，由县人民政府相关主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，县人民政府相关主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任；
（二）违反第十八条第一项至第三项规定的，由县人民政府综合行政执法部门责令限期改正，恢复原状；逾期不改正的，由有关行政执法部门依法拆除。
任一情形 · 「违反本条例规定有下列行为之一的，按照下列规定给予处罚：」
-/
def check_6b0a80e7f27c_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6b0a80e7f27c_27 (x1 x2 : Bool) :
    check_6b0a80e7f27c_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6b0a80e7f27c_27]
example : (check_6b0a80e7f27c_27 false false, check_6b0a80e7f27c_27 false true, check_6b0a80e7f27c_27 true false) =
    (false, true, true) := by decide

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文
第二十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_6b0a80e7f27c_29 := reached 20260101
theorem rule_6b0a80e7f27c_29 (d : Nat) (h : check_6b0a80e7f27c_29 d) (later : Nat) (le : d ≤ later) :
    check_6b0a80e7f27c_29 later := reached_later h le
example : ¬ check_6b0a80e7f27c_29 20251231 ∧ check_6b0a80e7f27c_29 20260101 := by
  unfold check_6b0a80e7f27c_29 reached
  decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第十六条　在准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建建设项目增加排污量；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「在准保护区内，禁止下列行为：」
-/
def check_db6e3f0fe175_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_db6e3f0fe175_16 (x1 x2 x3 : Bool) :
    check_db6e3f0fe175_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_db6e3f0fe175_16, and_assoc]
example : (check_db6e3f0fe175_16 false false false, check_db6e3f0fe175_16 false false true, check_db6e3f0fe175_16 true false false) =
    (false, true, true) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第十七条　在二级保护区内，除第十六条规定禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（三）建设畜禽养殖场、养殖小区；
（四）丢弃农药、化肥及包装物或者清洗施药、施肥器械；
（五）建造坟墓；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「在二级保护区内，除第十六条规定禁止的行为外，还禁止下列行为：」
-/
def check_db6e3f0fe175_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db6e3f0fe175_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db6e3f0fe175_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db6e3f0fe175_17, and_assoc]
example : (check_db6e3f0fe175_17 false false false false false false, check_db6e3f0fe175_17 false false false false false true, check_db6e3f0fe175_17 true false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第十八条　在一级保护区内，除第十六条、第十七条规定禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、餐饮、放养畜禽或者其他可能污染饮用水水体的活动；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「在一级保护区内，除第十六条、第十七条规定禁止的行为外，还禁止下列行为：」
-/
def check_db6e3f0fe175_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_db6e3f0fe175_18 (x1 x2 x3 : Bool) :
    check_db6e3f0fe175_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_db6e3f0fe175_18, and_assoc]
example : (check_db6e3f0fe175_18 false false false, check_db6e3f0fe175_18 false false true, check_db6e3f0fe175_18 true false false) =
    (false, true, true) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第十九条　在地下水集中式饮用水水源保护区内，除遵守地表水保护区的相关规定外，还禁止下列行为：
（一）利用高压水井、渗井、渗坑、矿井、矿坑、裂隙和溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
（二）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒污染物的废水、含病原体的污水和其他废弃物；
（三）兴建地下工程设施或者进行地下勘探、采矿等活动，不采取防止地下水污染的措施；
（四）对停止使用的取水口不及时封闭；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在地下水集中式饮用水水源保护区内，除遵守地表水保护区的相关规定外，还禁止下列行为：」
-/
def check_db6e3f0fe175_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_db6e3f0fe175_19 (x1 x2 x3 x4 x5 : Bool) :
    check_db6e3f0fe175_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_db6e3f0fe175_19, and_assoc]
example : (check_db6e3f0fe175_19 false false false false false, check_db6e3f0fe175_19 false false false false true, check_db6e3f0fe175_19 true false false false false) =
    (false, true, true) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第二十一条　在革命遗址保护范围内，禁止下列行为：
（一）损坏革命遗址；
（二）擅自拆除、迁移、改（扩）建革命遗址；
（三）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（四）采矿、采石、取土；
（五）生产、经营或者储存易燃、易爆、腐蚀性等危险物品；
（六）建设污染革命遗址及其环境的设施；
（七）在革命遗址及其附属设施上刻划、涂抹；
（八）损坏革命遗址保护设施；
（九）损毁或者擅自移动、拆除革命遗址保护标志；
（十）攀折花木，损坏草坪；
（十一）倾倒、堆放、焚烧生活垃圾和其他废弃物；
（十二）其他影响、危害革命遗址安全和环境的行为。
禁止行为 · 「在革命遗址保护范围内，禁止下列行为：」
-/
def check_5db6512e4cd0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_5db6512e4cd0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_5db6512e4cd0_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_5db6512e4cd0_21, and_assoc]
example : (check_5db6512e4cd0_21 false false false false false false false false false false false false, check_5db6512e4cd0_21 false false false false false false false false false false false true, check_5db6512e4cd0_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第三十一条　市、县（市、区）人民政府文化和旅游、退役军人事务行政部门应当建立投诉举报制度，及时受理对损坏革命遗址行为的投诉举报。对属于本部门职责范围内的事项，应当及时调查处理；对不属于本部门职责范围内的事项，应当在3个工作日内移交有关部门处理。
工作日数余量 · 「3个工作日内」
-/
def check_5db6512e4cd0_31 := remaining .workday 3
theorem rule_5db6512e4cd0_31 (used : Nat) :
    (∃ r : Int, check_5db6512e4cd0_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_5db6512e4cd0_31 .workday 2, check_5db6512e4cd0_31 .workday 3, check_5db6512e4cd0_31 .workday 4, check_5db6512e4cd0_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第四十一条　违反本条例规定，在革命遗址保护范围内有下列行为之一的，由市、县（市、区）人民政府文化和旅游行政部门或者退役军人事务行政部门责令改正，给予警告，可以并处50元以上200元以下的罚款；造成严重后果的，处1000元以上5000元以下的罚款：
（一）在革命遗址及其附属设施上刻划、涂抹的；
（二）损坏革命遗址保护设施的；
（三）损毁或者擅自移动、拆除革命遗址保护标志的；
（四）攀折花木，损坏草坪的。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_5db6512e4cd0_41 := inBand 5000 20000
theorem rule_5db6512e4cd0_41 (fen : Nat) :
    check_5db6512e4cd0_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5db6512e4cd0_41 4999, check_5db6512e4cd0_41 5000, check_5db6512e4cd0_41 20000, check_5db6512e4cd0_41 20001) =
    (false, true, true, false) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第四十二条　违反本条例规定，有下列行为之一的，由公安机关依照有关法律、法规的规定给予处罚：
（一）在革命遗址保护范围内生产、经营或者储存易燃、易爆、腐蚀性等危险物品的；
（二）以歪曲、贬损、丑化等方式利用革命遗址的。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关依照有关法律、法规的规定给予处罚：」
-/
def check_5db6512e4cd0_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5db6512e4cd0_42 (x1 x2 : Bool) :
    check_5db6512e4cd0_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5db6512e4cd0_42]
example : (check_5db6512e4cd0_42 false false, check_5db6512e4cd0_42 false true, check_5db6512e4cd0_42 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
