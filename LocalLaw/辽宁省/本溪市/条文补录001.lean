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

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文
第三十七条　中小企业对行政机关侵犯其合法权益的行为，有权向侵权机关的上一级机关或者监察机关投诉或者举报；上一级机关或者监察机关接到投诉或者举报后，应当在5个工作日内作出是否受理的决定，并书面答复投诉或者举报人；有处理权的部门应当在15个工作日内作出处理决定，并书面答复投诉人或者举报人；对行政机关作出的具体行政行为不服的，中小企业可以依法申请行政复议或者提起行政诉讼。
工作日数余量 · 「15个工作日内」
-/
def check_3f46e00aabba_37 := remaining .workday 15
theorem rule_3f46e00aabba_37 (used : Nat) :
    (∃ r : Int, check_3f46e00aabba_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3f46e00aabba_37 .workday 14, check_3f46e00aabba_37 .workday 15, check_3f46e00aabba_37 .workday 16, check_3f46e00aabba_37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第二十六条　禁止下列行为：
（一）擅自启闭公用供水阀门；
（二）擅自拆卸、启封计费量水表；
（三）在水门井、水表井内安装水管或穿插其他管线；
（四）擅自启动、拆卸、挪动供水设施；
（五）盗窃、损毁取水、供水及其附属设施；
（六）在输水管道两侧5米内或者在配水管道及其他供水设施周围3米内，修建与供水无关的建筑物或构筑物；
（七）其他管线占压供水管道；
（八）将室内水表及来水方向的上水管道砌入建筑物、隔墙或装饰物内；
（九）其他危害城市供水设施安全的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_2e50890532d3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2e50890532d3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2e50890532d3_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2e50890532d3_26, and_assoc]
example : (check_2e50890532d3_26 false false false false false false false false false, check_2e50890532d3_26 false false false false false false false false true, check_2e50890532d3_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第三十四条　使用城市供水应当向供水企业提出申请，用水申请应当包括下列内容：
（一）申请人名称、地址；
（二）用水性质；
（三）生产规模；
（四）每日或月用水量；
（五）节水措施；
（六）新、改、扩建项目的竣工验收审批手续；
（七）其他与用水有关的资料。
居民生活用水的，由开发建设单位或者物业管理机构自住宅区供水工程移交之日起15日内统一向供水企业提出用水申请。
日数余量 · 「自住宅区供水工程移交之日起15日内」
-/
def check_2e50890532d3_34 := remaining .day 15
theorem rule_2e50890532d3_34 (used : Nat) :
    (∃ r : Int, check_2e50890532d3_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e50890532d3_34 .day 14, check_2e50890532d3_34 .day 15, check_2e50890532d3_34 .day 16, check_2e50890532d3_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第四十六条　供水企业或者供水设施产权维护单位有下列行为之一的，由市、自治县供水行政主管部门责令限期改正，并可处以5000元以上30000元以下罚款；情节严重的，报同级人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予行政处分：
（一）供水水质、水量、水压不符合国家标准；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「5000元以上30000元以下罚款」
-/
def check_2e50890532d3_46 := inBand 500000 3000000
theorem rule_2e50890532d3_46 (fen : Nat) :
    check_2e50890532d3_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2e50890532d3_46 499999, check_2e50890532d3_46 500000, check_2e50890532d3_46 3000000, check_2e50890532d3_46 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第四十八条　违反本条例规定，有下列行为之一的，由市、自治县供水行政主管部门责令停止违法行为，限期改正，并按下列规定进行处罚：
（一）盗用或者转供城市公共供水的，居民用户可处以500元以上2000元以下罚款，单位用户可处以5000元以上20000元以下罚款，并补交水费；
（二）在规定的城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的，可处以3000元以上10000元以下罚款；
（三）擅自将自建设施供水管网系统与城市公共供水管网系统直接连接的，可处以3000元以上30000元以下罚款；
（四）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的，可处以10000元以上30000元以下罚款；
（五）在城市公共供水管道上直接装泵抽水的，可处以500元以上3000元以下罚款；
（六）故意损坏或者擅自拆除、改装，迁移城市公共供水设施的，可处以3000元以上30000元以下罚款。
有前款第（一）项、第（三）项、第（四）项、第（五）项、第（六）项所列行为之一，情节严重的，经同级人民政府批准，可以在一定时间内停止供水；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_2e50890532d3_48 := inBand 50000 200000
theorem rule_2e50890532d3_48 (fen : Nat) :
    check_2e50890532d3_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2e50890532d3_48 49999, check_2e50890532d3_48 50000, check_2e50890532d3_48 200000, check_2e50890532d3_48 200001) =
    (false, true, true, false) := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文
第九条　建设项目的供热设施（包括共用供热设施和居民热用户室内供热设施）竣工后，开发建设单位和供热单位应当组织供热行政主管等部门按照国家和省、市有关规定和规范进行验收。未经验收或者验收不合格的，不得投入使用。
供热设施竣工验收合格之日起九十日内，开发建设单位应当将供热设施建设工程档案报送供热行政主管部门备案。
日数余量 · 「九十日内」
-/
def check_d01c37a854c2_9 := remaining .day 90
theorem rule_d01c37a854c2_9 (used : Nat) :
    (∃ r : Int, check_d01c37a854c2_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d01c37a854c2_9 .day 89, check_d01c37a854c2_9 .day 90, check_d01c37a854c2_9 .day 91, check_d01c37a854c2_9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文
第三十二条　热用户违反本条例第二十二条规定，有下列行为之一的，由供热行政主管部门责令限期改正；逾期不改正的，处三百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_d01c37a854c2_32 := inBand 30000 100000
theorem rule_d01c37a854c2_32 (fen : Nat) :
    check_d01c37a854c2_32 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_d01c37a854c2_32 29999, check_d01c37a854c2_32 30000, check_d01c37a854c2_32 100000, check_d01c37a854c2_32 100001) =
    (false, true, true, false) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第二十二条　申请从事城市公共交通线路经营者应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆或者提供保证符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营要求的线路运营方案；
（四）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（五）具有相应的管理人员和与运营业务相适应的从业人员；
（六）有关法律、法规规定的其他条件。
全部条件 · 「申请从事城市公共交通线路经营者应当符合下列条件：」
-/
def check_85417078c8b3_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_85417078c8b3_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_85417078c8b3_22 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_85417078c8b3_22, and_assoc]
example : (check_85417078c8b3_22 true true true true true true, check_85417078c8b3_22 true true true true true false, check_85417078c8b3_22 false true true true true true) =
    (true, false, false) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十七条　交通运输行政主管部门、道路运输管理机构和公共交通经营者，应当建立举报、投诉处理制度，公开投诉电话，接受社会监督和乘客投诉。
交通运输行政主管部门、道路运输管理机构和公共交通经营者接到举报、投诉后，应当及时核实，并于接到举报、投诉之日起15日内答复举报人、投诉人。
日数余量 · 「15日内」
-/
def check_85417078c8b3_37 := remaining .day 15
theorem rule_85417078c8b3_37 (used : Nat) :
    (∃ r : Int, check_85417078c8b3_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_85417078c8b3_37 .day 14, check_85417078c8b3_37 .day 15, check_85417078c8b3_37 .day 16, check_85417078c8b3_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十八条　违反本条例第十六条规定，有下列情形之一的，由相关部门依照城市管理有关法律、法规予以处罚：
（一）擅自迁移、挤占城市公共交通设施；
（二）涂改、覆盖、毁坏城市公共交通设施；
（三）在公共交通车站沿道路前后30米内（以车站站牌为准）路段停放其他车辆、设置摊点、摆放物品；
（四）改变城市公共交通设施使用用途；
（五）其他影响营运安全的行为。
任一情形 · 「违反本条例第十六条规定，有下列情形之一的，由相关部门依照城市管理有关法律、法规予以处罚：」
-/
def check_85417078c8b3_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_85417078c8b3_38 (x1 x2 x3 x4 x5 : Bool) :
    check_85417078c8b3_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_85417078c8b3_38, and_assoc]
example : (check_85417078c8b3_38 false false false false false, check_85417078c8b3_38 false false false false true, check_85417078c8b3_38 true false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第十一条　在城市建成区内禁止有下列行为：
（一）在市人民政府规定的街道的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品。
（二）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等。
（三）擅自在街道两侧和公共场地堆放物料，搭建非永久性建筑物、构筑物或者其他设施。
（四）在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤提供场地。
违反本条第一款第一项规定的，由市市容环境卫生行政主管部门或者其委托的单位责令其纠正违法行为、采取补救措施，给予警告，对非经营性行为，处100元以上1000元以下罚款；对经营性行为，处500元以上5000元以下罚款。
违反本条第一款第二项规定的，由市市容环境卫生行政主管部门或者其委托的单位责令其纠正违法行为、采取补救措施，给予警告，对非经营性行为，处100元以上1000元以下罚款；对经营性行为且有违法所得的，处违法所得1倍以上3倍以下罚款，最高不得超过3万元；对经营性行为而无违法所得的，处100元以上1000元以下罚款。
违反本条第一款第三项规定影响市容的，由市市容环境卫生行政主管部门或者其委托的单位责令停止违法行为，限期清理、拆除或者采取其他补救措施，对非经营性行为，处100元以上1000元以下罚款；对经营性行为且有违法所得的，处违法所得1倍以上3倍以下罚款，最高不得超过3万元；对经营性行为而无违法所得的，处100元以上1000元以下罚款。
违反本条第一款第四项规定的，责令改正，没收烧烤工具和违法所得，并处500元以上2万元以下的罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_706c2240a204_11 := inBand 50000 500000
theorem rule_706c2240a204_11 (fen : Nat) :
    check_706c2240a204_11 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_706c2240a204_11 49999, check_706c2240a204_11 50000, check_706c2240a204_11 500000, check_706c2240a204_11 500001) =
    (false, true, true, false) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第十七条　城市的工程施工现场的材料、机具应当堆放整齐，渣土应当及时清运。
临街工地应当设置护栏或者围挡遮挡；停工场地应当及时整理并作必要的覆盖；竣工后，应当及时清理和平整场地。
违反本条第二款规定影响市容和环境卫生的，责令其纠正违法行为、采取补救措施，给予警告，并处1万元以上10 万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_706c2240a204_17 := inBand 1000000 10000000
theorem rule_706c2240a204_17 (fen : Nat) :
    check_706c2240a204_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_706c2240a204_17 999999, check_706c2240a204_17 1000000, check_706c2240a204_17 10000000, check_706c2240a204_17 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第二十条　在城市建成区内禁止有下列行为：
（一）随地吐痰、便溺，乱丢烟蒂、瓜果皮核、纸屑、纸钱、包装品、宣传品等废弃物；
（二）随意倾倒垃圾或者污水、粪便，将垃圾扫入排水井、下水道；
（三）在城市道路、公园、广场、绿地等露天场所焚烧垃圾等物品；
（四）其他有碍城市环境卫生的行为。
违反前款第一项规定的，责令停止违法行为，采取补救措施，给予警告，并处50元以上1000元以下罚款。
罚款区间 · 「50元以上1000元以下罚款」
-/
def check_706c2240a204_20 := inBand 5000 100000
theorem rule_706c2240a204_20 (fen : Nat) :
    check_706c2240a204_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_706c2240a204_20 4999, check_706c2240a204_20 5000, check_706c2240a204_20 100000, check_706c2240a204_20 100001) =
    (false, true, true, false) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第二十一条　一切单位和个人，都应当依照城市人民政府市容环境卫生行政主管部门规定的时间、地点、方式，倾倒垃圾、粪便。
违反本条规定的，市市容环境卫生行政主管部门或者其委托的单位除责令其纠正违法行为、采取补救措施外，给予警告，对单位处5万元以上50万元以下罚款；对个人处100元以上500元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_706c2240a204_21 := inBand 5000000 50000000
theorem rule_706c2240a204_21 (fen : Nat) :
    check_706c2240a204_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_706c2240a204_21 4999999, check_706c2240a204_21 5000000, check_706c2240a204_21 50000000, check_706c2240a204_21 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第二十三条　在市区运行的交通运输工具，应当保持外型完好、整洁，货运车辆运输的液体、散装货物，应当密封、包扎、覆盖，避免泄漏、遗撒。
违反前款规定，运输液体、散装货物不作密封、包扎、覆盖，造成泄漏、遗撒的，由公安交通管理部门责令停止行驶，由城市人民政府市容环境卫生行政主管部门或者其委托的单位责令其纠正违法行为、采取补救措施，给予警告，并处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_706c2240a204_23 := inBand 200000 2000000
theorem rule_706c2240a204_23 (fen : Nat) :
    check_706c2240a204_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_706c2240a204_23 199999, check_706c2240a204_23 200000, check_706c2240a204_23 2000000, check_706c2240a204_23 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第七条　权利人（申请人）申请房屋权属登记应当符合国家有关规定，同时提交下列相关证明或者文件：
（一）房屋初始登记时，应当提交建设用地使用权证明、建设工程符合规划的证明、房屋已竣工的证明、房屋测绘报告、物业配套服务设施竣工验收备案证明及共用部位、共用设施设备维修资金交款收据或经办银行出具的收款证明；
（二）人防工程申请权属登记应当出具由市人民防空主管部门签发的《人民防空工程产权登记通知单》；
（三）房屋所处的集体土地转为国有土地时，应当自事实发生之日起30日内申请登记并提交用地证明文件；
（四）依法被征收的国有土地上的房屋，由房屋征收部门持市、县（区）人民政府做出的房屋征收决定和被征收房屋权属证书，在房屋拆除后３0日内申请注销登记；
（五）房产赠与的，受赠人应当提交《赠与合同公证书》或《接受赠与公证书》；房产继承的，遗产继承人应当提交《遗产继承公证书》。
日数余量 · 「自事实发生之日起30日内」
-/
def check_20d1ccc376ad_7 := remaining .day 30
theorem rule_20d1ccc376ad_7 (used : Nat) :
    (∃ r : Int, check_20d1ccc376ad_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_20d1ccc376ad_7 .day 29, check_20d1ccc376ad_7 .day 30, check_20d1ccc376ad_7 .day 31, check_20d1ccc376ad_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第十一条　有下列情形之一的，不予办理房屋所有权登记：
（一）违法建筑、临时建筑；
（二）所有权有争议的；
（三）被依法限制或者查封的；
（四）纳入征收范围或已经灭迹的；
（五）证件、资料不全又不能提交证明的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不予办理房屋所有权登记：」
-/
def check_20d1ccc376ad_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_20d1ccc376ad_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_20d1ccc376ad_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_20d1ccc376ad_11, and_assoc]
example : (check_20d1ccc376ad_11 false false false false false false, check_20d1ccc376ad_11 false false false false false true, check_20d1ccc376ad_11 true false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第十二条　有下列情形之一的，由登记机关注销房屋登记，收回房屋权属证书、登记证明或者公告作废：
（一）申报不实的；
（二）涂改房屋权属证书的；
（三）房屋权利灭失，未在规定期限内办理房屋注销登记的；
（四）因登记机关工作人员失误造成登记不实的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，由登记机关注销房屋登记，收回房屋权属证书、登记证明或者公告作废：」
-/
def check_20d1ccc376ad_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_20d1ccc376ad_12 (x1 x2 x3 x4 x5 : Bool) :
    check_20d1ccc376ad_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_20d1ccc376ad_12, and_assoc]
example : (check_20d1ccc376ad_12 false false false false false, check_20d1ccc376ad_12 false false false false true, check_20d1ccc376ad_12 true false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第十三条　房屋权属证书破损，经登记机构查验需换领的，3个工作日内予以换证。房屋权属证书遗失的，权利人应当在登报声明作废后10个工作日内向登记机构申请补发，由登记机构作出补发公告后，经30日无异议的予以补发。
工作日数余量 · 「10个工作日内」
-/
def check_20d1ccc376ad_13 := remaining .workday 10
theorem rule_20d1ccc376ad_13 (used : Nat) :
    (∃ r : Int, check_20d1ccc376ad_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_20d1ccc376ad_13 .workday 9, check_20d1ccc376ad_13 .workday 10, check_20d1ccc376ad_13 .workday 11, check_20d1ccc376ad_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第二十三条　有下列情形之一的视为房屋租赁经营行为：
（一）以提供房屋使用权为条件与他人联营、入股、合作和承包经营等只获固定收益不负盈亏责任，房屋所有权未发生变更的；
（二）以整体或分割方式出租房屋场地或转让使用权的；
（三）以出借名义变相租赁房屋的；
（四）法律法规规定的其他租赁行为。
任一情形 · 「有下列情形之一的视为房屋租赁经营行为：」
-/
def check_20d1ccc376ad_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_20d1ccc376ad_23 (x1 x2 x3 x4 : Bool) :
    check_20d1ccc376ad_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_20d1ccc376ad_23, and_assoc]
example : (check_20d1ccc376ad_23 false false false false, check_20d1ccc376ad_23 false false false true, check_20d1ccc376ad_23 true false false false) =
    (false, true, true) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第四十四条　有下列行为之一的，由房产行政主管部门依照下列规定予以处罚：
（一）扩大承重墙原有门窗尺寸、将没有防水要求的房间或者阳台改为卫生间、厨房间的；拆除连接阳台的砖、混凝土墙体的；改变住宅外立面、在外墙上开门、窗的；改变生活污水排放设施的，责令改正、恢复原状，并可对装修人处500元以上1000元以下的罚款，对装饰装修企业处1000元以上1万元以下的罚款；
（二）损坏房屋节能设施或者降低节能效果的，对装饰装修企业处1000元以上5000元以下的罚款；
（三）自行封闭的阳台或安装的栅栏超出墙面的；建筑物外吊挂物品的；超出阳台护栏堆放物品的；在公共场地和楼道间乱堆乱放杂物、搭建建筑物、构筑物的，责令限期改正、恢复原状。逾期不改正的，由县级以上人民政府决定，责成有关部门予以强制拆除，并可处以1000元以下的罚款；
（四）擅自拆改、变动房屋建筑主体和承重结构，对房屋进行装修、改建、扩建；依附房屋设置设施和安装设备，搭建建筑物、构筑物，加大房屋荷载的，责令限期改正、恢复原状。逾期不改正的，由县级以上人民政府决定，责成有关部门予以强制拆除。经鉴定危及房屋使用安全，情节严重的，可以并处5万元以上10万元以下的罚款；
（五）未经市房产行政主管部门同意，擅自改变住宅房屋设计用途的，责令改正，并可处以1000元以下的罚款。
违反规划擅自屋顶接层或挖掘地面扩大房屋使用空间；擅自改变供水、供热、燃气管线；装饰装修使用不符合防火安全要求的材料等违法行为，由规划建设、综合执法、水务、消防等相关部门依照相关法律法规予以处罚。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_20d1ccc376ad_44 := inBand 50000 100000
theorem rule_20d1ccc376ad_44 (fen : Nat) :
    check_20d1ccc376ad_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_20d1ccc376ad_44 49999, check_20d1ccc376ad_44 50000, check_20d1ccc376ad_44 100000, check_20d1ccc376ad_44 100001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第二十条　房屋室内装饰装修禁止下列行为：
（一）擅自变动建筑主体和承重结构及超过设计标准或规范增加楼面荷载、穿凿楼面；
（二）扩大承重墙上原有的门窗尺寸，拆除连接阳台的砖、混凝土墙体；
（三）在楼面结构层上凿槽，安装各类管线；
（四）改变生活污水排放共用设施；
（五）损坏房屋原有节能设施；
（六）将没有防水要求的房间或阳台改为卫生间和厨房；
（七）在楼梯间、消防通道、电梯间、单元入口处堆放废弃物；从楼上向地面或由垃圾道、下水道抛弃装饰装修产生的废弃物；
（八）拆改消防设施及封堵消防通道；
（九）在12时至14时、20时至次日7时之间及高考、中考期间或市政府有特殊规定的时段进行产生噪声、振动的装饰装修作业。
禁止行为 · 「房屋室内装饰装修禁止下列行为：」
-/
def check_41179af19f2f_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_41179af19f2f_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_41179af19f2f_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_41179af19f2f_20, and_assoc]
example : (check_41179af19f2f_20 false false false false false false false false false, check_41179af19f2f_20 false false false false false false false false true, check_41179af19f2f_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第二十九条　物业服务企业和房屋管理单位应当对管辖区域内房屋室内装饰装修施工现场进行巡查，发现装修人或者施工方在装饰装修施工中违反法律、法规规定和《装饰装修管理协议》约定的，应当予以制止；对不听劝阻、拒不纠正的，及时向业主委员会或有关行政管理部门报告。有关行政管理部门在接到报告后，应当及时到现场检查核实，对违反法律、法规规定的，由相关部门依法进行处理；对违反《装饰装修管理协议》约定的，由物业服务企业或房屋管理单位依据协议约定追究违约责任。
物业服务企业和房屋管理单位在房屋室内装饰装修管理中不得有下列行为：
（一）指派装饰装修企业或者限制其他合法装饰装修企业及施工作业人员进入本物业管理区域；
（二）强行推销装饰装修材料或者限制装修人购置的装饰装修材料进入本物业管理区域；
（三）违背装修人意愿直接或者间接提供各种与室内装饰装修活动相关的有偿服务；
（四）违法收取费用。
禁止行为 · 「物业服务企业和房屋管理单位在房屋室内装饰装修管理中不得有下列行为：」
-/
def check_41179af19f2f_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_41179af19f2f_29 (x1 x2 x3 x4 : Bool) :
    check_41179af19f2f_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_41179af19f2f_29, and_assoc]
example : (check_41179af19f2f_29 false false false false, check_41179af19f2f_29 false false false true, check_41179af19f2f_29 true false false false) =
    (false, true, true) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十条　核发施工许可证的房屋室内装饰装修工程实行竣工验收备案制度。房屋室内装饰装修工程结束后，装修人应当组织设计、施工、监理等相关单位进行竣工验收，验收合格的，装修人应当在十五日内将竣工验收相关资料报市房产行政主管部门备案。
装修人持市房产行政主管部门核发的施工许可证、备案证明向消防机构进行消防设计备案、竣工验收消防备案。
其他房屋室内装饰装修工程经装修人验收合格后，装饰装修企业应当向装修人交付装饰装修工程质量保修书和各类管线施工图。
日数余量 · 「十五日内」
-/
def check_41179af19f2f_30 := remaining .day 15
theorem rule_41179af19f2f_30 (used : Nat) :
    (∃ r : Int, check_41179af19f2f_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_41179af19f2f_30 .day 14, check_41179af19f2f_30 .day 15, check_41179af19f2f_30 .day 16, check_41179af19f2f_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十四条　装修人违反本条例第十二条规定的，由市房产行政主管部门责令限期改正，逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_41179af19f2f_34 := inBand 500000 3000000
theorem rule_41179af19f2f_34 (fen : Nat) :
    check_41179af19f2f_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_41179af19f2f_34 499999, check_41179af19f2f_34 500000, check_41179af19f2f_34 3000000, check_41179af19f2f_34 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十五条　装修人违反本条例第二十条第（一）项规定，经鉴定危及房屋使用安全，情节严重的，由市房产行政主管部门责令改正，并可处五万元以上十万元以下的罚款；造成损失的，承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十条第（二）项、第（三）项、第（四）项规定的，由市房产行政主管部门责令改正，恢复原状，并对装修人处五百元以上一万元以下的罚款。
违反本条例第二十条第（五）项、第（六）项、第（七）项规定的，由市房产行政主管部门依照相关法律法规的规定予以处罚；违反第（八）项、第（九）项规定的由公安机关依据相关法律法规的规定予以查处。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_41179af19f2f_35 := inBand 5000000 10000000
theorem rule_41179af19f2f_35 (fen : Nat) :
    check_41179af19f2f_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_41179af19f2f_35 4999999, check_41179af19f2f_35 5000000, check_41179af19f2f_35 10000000, check_41179af19f2f_35 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十七条　装修人违反本条例第二十七条规定的，由市房产行政主管部门责令限期改正，逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_41179af19f2f_37 := inBand 500000 5000000
theorem rule_41179af19f2f_37 (fen : Nat) :
    check_41179af19f2f_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_41179af19f2f_37 499999, check_41179af19f2f_37 500000, check_41179af19f2f_37 5000000, check_41179af19f2f_37 5000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十九条　开发建设单位、物业服务企业或房屋管理单位及装饰装修企业有违反本条例第十七条第二款、第三十条第三款规定，需要开发建设单位、物业服务企业或房屋管理单位提供电气及其他管线线路图不予配合的，以及装饰装修企业验收合格后不向装修人交付工程质量保修书和各类管线施工图的，由市房产行政主管部门责令限期改正，逾期不改正的，可处五百元以上两千元以下的罚款。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def check_41179af19f2f_39 := inBand 50000 200000
theorem rule_41179af19f2f_39 (fen : Nat) :
    check_41179af19f2f_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_41179af19f2f_39 49999, check_41179af19f2f_39 50000, check_41179af19f2f_39 200000, check_41179af19f2f_39 200001) =
    (false, true, true, false) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第十八条　有下列情形之一的，应当免收停车费：
（一）在市公安机关车辆停放管理机构划定的免费停车泊位停车的；
（二）执行任务的军车、警车、消防车、救护车、工程抢险车辆需要在停车场内停放的；
（三）机动车在计时性收费停车场内停留不足15分钟的。
任一情形 · 「有下列情形之一的，应当免收停车费：」
-/
def check_e342a16ff523_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e342a16ff523_18 (x1 x2 x3 : Bool) :
    check_e342a16ff523_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e342a16ff523_18, and_assoc]
example : (check_e342a16ff523_18 false false false, check_e342a16ff523_18 false false true, check_e342a16ff523_18 true false false) =
    (false, true, true) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第三十四条　禁止下列行为：
（一）在城市道路车行道内非停车路段或者停车泊位线以外停放机动车辆；
（二）在人行道停车泊位线以外停放机动车辆；
（三）在城市道路和虽在单位管辖范围内但允许社会机动车辆通行的地方，擅自设置停车位、施划停车标线或者设置障碍影响合法停车泊位、车辆、行人通行、乘降车道口以及各类标志牌的正常使用；
（四）损坏道路停车泊位线及停车附属设施；
（五）占用道路停车泊位或利用机动车摆摊设点；
（六）营运车辆、运输车辆在道路临时停车泊位长期停放或者载客拉货。
禁止行为 · 「禁止下列行为：」
-/
def check_e342a16ff523_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e342a16ff523_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e342a16ff523_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e342a16ff523_34, and_assoc]
example : (check_e342a16ff523_34 false false false false false false, check_e342a16ff523_34 false false false false false true, check_e342a16ff523_34 true false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第三十六条　违反本条例第十五条第一款规定，未取得《本溪市经营性停车场许可证》，擅自提供机动车有偿停放服务的，由市公安机关责令限期改正，并没收违法所得；逾期不改正的，对停车场管理单位处以5000元以上20000元以下的罚款。
罚款区间 · 「5000元以上20000元以下的罚款」
-/
def check_e342a16ff523_36 := inBand 500000 2000000
theorem rule_e342a16ff523_36 (fen : Nat) :
    check_e342a16ff523_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e342a16ff523_36 499999, check_e342a16ff523_36 500000, check_e342a16ff523_36 2000000, check_e342a16ff523_36 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第三十七条　违反本条例第二十条、第二十三条规定，停车场管理单位未履行职责的，由市公安机关责令限期改正，逾期未改正的，处以200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_e342a16ff523_37 := inBand 20000 200000
theorem rule_e342a16ff523_37 (fen : Nat) :
    check_e342a16ff523_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e342a16ff523_37 19999, check_e342a16ff523_37 20000, check_e342a16ff523_37 200000, check_e342a16ff523_37 200001) =
    (false, true, true, false) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第四十四条　本条例自2011年3月1日起施行。
施行日 · 「本条例自2011年3月1日起施行。」
-/
def check_e342a16ff523_44 := reached 20110301
theorem rule_e342a16ff523_44 (d : Nat) (h : check_e342a16ff523_44 d) (later : Nat) (le : d ≤ later) :
    check_e342a16ff523_44 later := reached_later h le
example : ¬ check_e342a16ff523_44 20110228 ∧ check_e342a16ff523_44 20110301 := by
  unfold check_e342a16ff523_44 reached
  decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文
第二十四条　禁止下列损害城市绿化的行为：
（一）践踏草坪、穿行绿篱、爬树、摇树、攀枝、采花、采果或者在树木上刻划、张贴、钉钉子；
（二）扒剥树皮，在树木上架电线、拴绳挂物或者拴系牲畜，绿地用火，占压绿地或绿化设施停放车辆、设置临时商亭、搭棚或摆放摊点；
（三）在施工等作业时借用树木作为支撑物或者固定物；
（四）在树木旁或者绿地内堆放物料、垃圾，以及倾倒有害污水、污油、融雪剂等影响植物生长的物质；
（五）在绿地内擅自设置广告牌或者搭建建筑物、构筑物或埋坟造墓；
（六）在绿地内采石、挖砂、取土、养殖放牧或者种植农作物；
（七）损坏绿化设施及其他损害绿化的行为。
禁止行为 · 「禁止下列损害城市绿化的行为：」
-/
def check_ccc165c7283c_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ccc165c7283c_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ccc165c7283c_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ccc165c7283c_24, and_assoc]
example : (check_ccc165c7283c_24 false false false false false false false, check_ccc165c7283c_24 false false false false false false true, check_ccc165c7283c_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文
第二十八条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门责令停止违法行为、恢复原状、赔偿损失，拒不改正的，由综合执法部门按照下列规定处以罚款：
（一）践踏草坪、穿行绿篱、攀枝、采花、采果或者在树木上刻划、张贴、钉钉子，在树木上架电线、拴绳挂物或者拴系牲畜的，处以50元罚款；
（二）占压绿地或绿化设施停放车辆损坏花草树木的，处以100元罚款；
（三）扒剥树皮，绿地内设置临时商亭、搭棚或摆放摊点的，处以200元罚款；
（四）在施工等作业时借用树木作为支撑物或者固定物的，处以500元以上1000元以下罚款；
（五）在树木旁或者绿地内堆放物料、垃圾，以及倾倒有害污水、污油、融雪剂等影响植物生长物质的，处以1000元以上2000元以下罚款；
（六）在绿地内擅自设置广告牌或者搭建建筑物、构筑物，绿地用火或埋坟造墓的，处以2000元罚款；
（七）在绿地内采石、挖砂、取土、养殖放牧或者种植农作物的，处以2000元以上5000元以下罚款；
（八）损坏绿化设施的，处该绿化设施价值三倍的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市绿化行政主管部门责令停止违法行为、恢复原状、赔偿损失，拒不改正的，由综合执法部门按照下列规定处以罚款：」
-/
def check_ccc165c7283c_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ccc165c7283c_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ccc165c7283c_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ccc165c7283c_28, and_assoc]
example : (check_ccc165c7283c_28 false false false false false false false false, check_ccc165c7283c_28 false false false false false false false true, check_ccc165c7283c_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文
第四十八条　在实施城市规划中遇有下列情形之一的，市、自治县（区）城市规划行政主管部门应吊销其《建设用地规划许可证》或《临时建设用地规划许可证》：
（一）城市规划区内使用国有土地的单位或个人，未经城市规划行政主管部门同意改变土地使用权出让合同规定的土地用途的；
（二）临时用地逾期不退回，或在批准使用期限内因城市建设需要退回而拒不执行的；
（三）未按《建设用地规划许可证》或《临时建设用地规划许可证》规定使用土地的。
任一情形 · 「在实施城市规划中遇有下列情形之一的，市、自治县（区）城市规划行政主管部门应吊销其《建设用地规划许可证》或《临时建设用地规划许可证》：」
-/
def check_2665932de1b0_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2665932de1b0_48 (x1 x2 x3 : Bool) :
    check_2665932de1b0_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2665932de1b0_48, and_assoc]
example : (check_2665932de1b0_48 false false false, check_2665932de1b0_48 false false true, check_2665932de1b0_48 true false false) =
    (false, true, true) := by decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文
第十九条　景区内禁止下列行为：
（一）破坏、侵占、毁损太子河景区的拦河坝、堤防、排水闸、阀门井、泵房、护岸排污涵等水利设施；
（二）爆破、钻探、挖筑鱼塘或者采砂、取土、淘金、弃置砂石和淤泥；
（三）毒鱼、炸鱼、电鱼以及采用其他破坏性方式方法捕捞水生动植物；
（四）投放建筑垃圾、生活垃圾、冰雪以及其他废弃物；
（五）践踏绿地，攀折树木花草、采摘果实，开荒种植，破坏、损毁花坛、花带、草坪、绿篱等景观设施；
（六）破坏、占用、损毁甬道、停车场、照明、喷泉、导向标志、界限标志、解说牌、公告栏、画廊和雕塑等设施；
（七）在建筑物、构筑物、雕塑及其他设施上张贴、刻画、涂写广告或者宣传品；
（八）在非指定地点野炊、烧烤；
（九）刷车、清洗物品和宠物；
（十）堆放、吊挂、晾晒物品；
（十一）其他损害景区设施、影响景观以及危害人身安全的行为。
禁止行为 · 「景区内禁止下列行为：」
-/
def check_a96037fe70b4_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a96037fe70b4_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a96037fe70b4_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a96037fe70b4_19, and_assoc]
example : (check_a96037fe70b4_19 false false false false false false false false false false false, check_a96037fe70b4_19 false false false false false false false false false false true, check_a96037fe70b4_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文
第二十一条　违反本条例规定，有下列行为之一的，分别由市水行政主管部门、农业农村行政主管部门按照各自职责，除责令其纠正违法行为、采取补救措施外，可以并处罚款：
（一）未经批准，擅自设置公共设施、经营性设施，修建妨碍行洪的建筑物、构筑物的，责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，市水行政主管部门可以委托第三方代履行，并处10000元以上100000元以下罚款。
（二）在景区内违法进行施工作业的，处1000元以上10000元以下罚款；造成损失的，责令赔偿损失。
（三）擅自引水、取水（取冰）的，责令停止违法行为，处20000元以上100000元以下罚款。
（四）破坏、侵占、毁损景区的拦河坝、堤防、排水闸、阀门井、泵房、护岸排污涵等水利设施的，责令停止违法行为，限期恢复原状；违法行为人拒不恢复原状的，委托具有资质的单位代为恢复，并对违法行为人处10000元以上50000元以下罚款。
（五）爆破、钻探、挖筑鱼塘或者采砂、取土、淘金、弃置砂石和淤泥的，责令停止违法行为，恢复原状；违法行为人拒不恢复原状的，委托第三方代为恢复，并处10000元以上50000元以下罚款。
（六）毒鱼、炸鱼、电鱼以及采用其他破坏性方式方法捕捞水生动植物的，处200元以上5000元以下罚款；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「10000元以上100000元以下罚款」
-/
def check_a96037fe70b4_21 := inBand 1000000 10000000
theorem rule_a96037fe70b4_21 (fen : Nat) :
    check_a96037fe70b4_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a96037fe70b4_21 999999, check_a96037fe70b4_21 1000000, check_a96037fe70b4_21 10000000, check_a96037fe70b4_21 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文
第十九条　生产经营单位不得有下列行为：
（一）生产、经营、使用不符合国家标准或行业标准，不能保证生产安全的产品、物品和设备、设施；
（二）违章指挥或强令从业人员冒险作业；
（三）占用、封闭、封堵生产经营场所或员工宿舍的安全通道；
（四）与从业人员订立协议，免除或者减轻其对从业人员因生产安全事故伤亡依法应当承担的责任；
（五）为从业人员提供不符合国家标准或者行业标准的劳动防护用品；
（六）将生产经营项目、场所、设备发包或出租给不具备安全生产条件或者相应资质的单位或个人；
（七）发包或者出租存在生产安全事故隐患的生产经营项目、场所和设备。
禁止行为 · 「生产经营单位不得有下列行为：」
-/
def check_65ffe5cd980a_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_65ffe5cd980a_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_65ffe5cd980a_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_65ffe5cd980a_19, and_assoc]
example : (check_65ffe5cd980a_19 false false false false false false false, check_65ffe5cd980a_19 false false false false false false true, check_65ffe5cd980a_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文
第三十三条　生产经营单位发生生产安全事故造成人身伤亡的，应当在事故发生之日起30日内，向统筹地人力资源和社会保障部门提出工伤认定申请。遇有特殊情况，经报社会保险行政部门同意，申请时限可以适当延长。
人力资源和社会保障部门应当将工伤认定结果抄送同级安全生产监督管理部门。
日数余量 · 「30日内」
-/
def check_65ffe5cd980a_33 := remaining .day 30
theorem rule_65ffe5cd980a_33 (used : Nat) :
    (∃ r : Int, check_65ffe5cd980a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_65ffe5cd980a_33 .day 29, check_65ffe5cd980a_33 .day 30, check_65ffe5cd980a_33 .day 31, check_65ffe5cd980a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第二十七条　设立职业中介机构，应当经市、自治县人力资源和社会保障行政部门批准，依法取得行政许可后，到工商行政管理部门登记。未经许可和登记的机构，不得从事职业介绍活动。
设立职业中介机构应当具备下列条件：
（一）有明确的章程和管理制度；
（二）有开展业务必备的固定场所、办公设施和一定数额的开办资金；
（三）有一定数量具备相应职业资格的专职工作人员；
（四）法律、法规规定的其他条件。
全部条件 · 「设立职业中介机构应当具备下列条件：」
-/
def check_95bc22e31300_27 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_95bc22e31300_27 (x1 x2 x3 x4 : Bool) :
    check_95bc22e31300_27 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_95bc22e31300_27, and_assoc]
example : (check_95bc22e31300_27 true true true true, check_95bc22e31300_27 true true true false, check_95bc22e31300_27 false true true true) =
    (true, false, false) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第二十九条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法证照的用人单位提供职业中介服务；
（三）伪造、涂改、转让职业中介许可证；
（四）扣押劳动者的居民身份证和其他证件，或者向劳动者收取抵押金；
（五）发布包含歧视性内容的就业信息；
（六）与用人单位恶意串通损害求职者合法权益；
（七）介绍未满十六周岁的未成年人就业；
（八）为无合法身份证件的劳动者提供职业中介服务；
（九）介绍劳动者从事法律、法规禁止的职业；
（十）违反法律、法规规定的其他行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_95bc22e31300_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_95bc22e31300_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_95bc22e31300_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_95bc22e31300_29, and_assoc]
example : (check_95bc22e31300_29 false false false false false false false false false false, check_95bc22e31300_29 false false false false false false false false false true, check_95bc22e31300_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第十二条　市政设施行政主管部门应当配合有关部门对市政设施工程建设进行监管，并参与市政设施工程施工图的审查。
市政设施工程由建设单位组织验收，并在验收合格后的15日内将有关资料报市政设施行政主管部门备案。未经验收或者验收不合格的不得交付使用。
日数余量 · 「15日内」
-/
def check_e302e78354fc_12 := remaining .day 15
theorem rule_e302e78354fc_12 (used : Nat) :
    (∃ r : Int, check_e302e78354fc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e302e78354fc_12 .day 14, check_e302e78354fc_12 .day 15, check_e302e78354fc_12 .day 16, check_e302e78354fc_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第三十八条　违反本条例第十九条规定，有下列行为之一的，责令停止违法行为，赔偿损失；并处以罚款：
（一）擅自占用或者挖掘城市道路的，处以5000元以上2万元以下罚款；
（二）擅自建设建筑物、构筑物的，处以500元以上5000元以下罚款；
（三）擅自改变城市道路设施结构和使用功能的，处以1000元罚款；
（四）擅自设置护栏，修建台阶、坡道和道口的，处以200元以上2000元以下罚款；
（五）车辆载物拖刮路面的，处以2000元罚款；
（六）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶的，处以1000元罚款；
（七）在铺装路面上进行有损路面的各种作业的，处以200元罚款；
（八）排放污水、倾倒垃圾（渣土）、焚烧物品、修理和冲洗车辆以及撒漏损害路面的其他液体、固体物质的，处以200元罚款；
（九）机动车辆碾压道路边石或在人行道上行驶的，处以100元罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_e302e78354fc_38 := inBand 500000 2000000
theorem rule_e302e78354fc_38 (fen : Nat) :
    check_e302e78354fc_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e302e78354fc_38 499999, check_e302e78354fc_38 500000, check_e302e78354fc_38 2000000, check_e302e78354fc_38 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第四十二条　违反本条例第二十六条规定，紧急抢修埋设在城市道路下的管线，不按照规定办理批准手续的，责令限期补办批准手续；逾期未补办批准手续的，处以2000元以上2万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_e302e78354fc_42 := inBand 200000 2000000
theorem rule_e302e78354fc_42 (fen : Nat) :
    check_e302e78354fc_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e302e78354fc_42 199999, check_e302e78354fc_42 200000, check_e302e78354fc_42 2000000, check_e302e78354fc_42 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第四十七条　违反本条例第三十六条规定，有下列损害城市排水设施或者影响城市排水设施使用功能行为之一的，责令停止违法行为，赔偿损失，并可视情节轻重处以罚款；逾期未修复的，由市政设施管理机构代为修复或者采取其他补救措施，由违法行为人承担修复和赔偿费用：
（一）向城市排水设施内倾倒垃圾、渣土、施工泥浆、残土、积雪等易堵物或者排放剧毒、易燃易爆物质和有害气体的，处以2000元以上1万元以下罚款；
（二）擅自将自建排水管网接入城市公共排水管网、沟渠或者改变排水流向的，处以2万元罚款；
（三）占压、掩埋、堵塞、拆卸、移动城市排水设施的，处以1万元罚款；
（四）穿凿城市排水管网、检查井、雨水井、明沟、暗渠敷设工程管线的，处以1万元罚款；
（五）擅自向城市公共排水管网及其附属设施加压排放污水的，处以2万元罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_e302e78354fc_47 := inBand 200000 1000000
theorem rule_e302e78354fc_47 (fen : Nat) :
    check_e302e78354fc_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e302e78354fc_47 199999, check_e302e78354fc_47 200000, check_e302e78354fc_47 1000000, check_e302e78354fc_47 1000001) =
    (false, true, true, false) := by decide

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_757fea11c5aa_32 := reached 20220101
theorem rule_757fea11c5aa_32 (d : Nat) (h : check_757fea11c5aa_32 d) (later : Nat) (le : d ≤ later) :
    check_757fea11c5aa_32 later := reached_later h le
example : ¬ check_757fea11c5aa_32 20211231 ∧ check_757fea11c5aa_32 20220101 := by
  unfold check_757fea11c5aa_32 reached
  decide

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文
第十八条　违反本条例，有下列行为之一的，由相关部门按照各自职责给予行政处罚；构成犯罪的，依法追究刑事责任。
（一）盗伐、盗挖枫树林木的，限期在原地或者异地补种盗伐株数1倍以上5倍以下的枫树林木，并处盗伐枫树林木价值5倍以上10倍以下的罚款。
滥伐、滥挖移植枫树林木的，责令限期在原地或者异地补种滥伐株数1倍以上3倍以下的枫树林木，可以处滥伐枫树林木价值3倍以上5倍以下的罚款；
（二）折枝、剥皮、掘根等损毁枫树的，情节轻微的，应及时制止违法行为并进行批评教育，情节严重的，处100元以上500元以下罚款；
（三）在施工等作业时借用枫树活立木作为支撑物或者固定物的，处500元以上1000元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_3a9ad7149e42_18 := inBand 10000 50000
theorem rule_3a9ad7149e42_18 (fen : Nat) :
    check_3a9ad7149e42_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_3a9ad7149e42_18 9999, check_3a9ad7149e42_18 10000, check_3a9ad7149e42_18 50000, check_3a9ad7149e42_18 50001) =
    (false, true, true, false) := by decide

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文
第二十二条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_3a9ad7149e42_22 := reached 20210501
theorem rule_3a9ad7149e42_22 (d : Nat) (h : check_3a9ad7149e42_22 d) (later : Nat) (le : d ≤ later) :
    check_3a9ad7149e42_22 later := reached_later h le
example : ¬ check_3a9ad7149e42_22 20210430 ∧ check_3a9ad7149e42_22 20210501 := by
  unfold check_3a9ad7149e42_22 reached
  decide

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文
第十五条　自森林资源流转合同签订之日起30日内，森林资源流转双方应当向所在地林业行政主管部门申请办理林权变更登记。
办理林权变更登记应当提交下列资料：
（一）林权变更登记申请表；
（二）双方权利人的身份证明、法人或者其他组织的资格证明、法定代表人或者负责人的身份证明；
（三）申请登记的森林资源权属证明；
（四）森林资源流转合同；
（五）农民集体表决同意文件、发包方同意或备案文件；
（六）相关部门批准文件；
（七）有关法律法规规章规定的其他文件。
日数余量 · 「自森林资源流转合同签订之日起30日内」
-/
def check_f68e13a011d1_15 := remaining .day 30
theorem rule_f68e13a011d1_15 (used : Nat) :
    (∃ r : Int, check_f68e13a011d1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f68e13a011d1_15 .day 29, check_f68e13a011d1_15 .day 30, check_f68e13a011d1_15 .day 31, check_f68e13a011d1_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第十三条　有下列情形之一的，不得核发林木采伐许可证：
（一）林木权属不清或存有争议；
（二）采伐封山育林期、封山育林区内林木；
（三）申请单位或个人上年度采伐后未完成更新造林任务；
（四）上年度发生重大滥伐案件、森林火灾或者大面积林业有害生物的，未采取预防和改进措施的行政村和单独编限单位；
（五）林权类不动产证书上已载明抵押登记内容，林权抵押期间，未经抵押权人书面同意；
（六）法律、法规和国务院林业主管部门明确规定禁止采伐或不得核发采伐证的其他情形。
任一情形 · 「有下列情形之一的，不得核发林木采伐许可证：」
-/
def check_fcf47e6b22a1_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fcf47e6b22a1_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fcf47e6b22a1_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fcf47e6b22a1_13, and_assoc]
example : (check_fcf47e6b22a1_13 false false false false false false, check_fcf47e6b22a1_13 false false false false false true, check_fcf47e6b22a1_13 true false false false false false) =
    (false, true, true) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第二十四条　有下列行为之一的，依照森林法和森林法实施条例的有关规定处罚：
（一）国有林业企业事业单位和集体所有制单位未取得林木采伐许可证，擅自采伐林木，或者年木材产量超过采伐许可证规定数量百分之五；
（二）国有林业企业事业单位不按批准的采伐设计文件进行采伐作业的面积占批准的作业面积百分之五以上；集体所有制单位按照林木采伐许可证的规定进行采伐时，不符合采伐质量要求的作业面积占批准的作业面积百分之五以上；
（三）个人未取得林木采伐许可证，擅自采伐林木，或者违反林木采伐许可证规定的采伐数量、地点、方式、树种，采伐的林木超过半立方米。
任一情形 · 「有下列行为之一的，依照森林法和森林法实施条例的有关规定处罚：」
-/
def check_fcf47e6b22a1_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fcf47e6b22a1_24 (x1 x2 x3 : Bool) :
    check_fcf47e6b22a1_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fcf47e6b22a1_24, and_assoc]
example : (check_fcf47e6b22a1_24 false false false, check_fcf47e6b22a1_24 false false true, check_fcf47e6b22a1_24 true false false) =
    (false, true, true) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第二十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_fcf47e6b22a1_26 := reached 20260501
theorem rule_fcf47e6b22a1_26 (d : Nat) (h : check_fcf47e6b22a1_26 d) (later : Nat) (le : d ≤ later) :
    check_fcf47e6b22a1_26 later := reached_later h le
example : ¬ check_fcf47e6b22a1_26 20260430 ∧ check_fcf47e6b22a1_26 20260501 := by
  unfold check_fcf47e6b22a1_26 reached
  decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第三十五条　殡仪服务中心（站）、殡仪馆应当具备下列条件：
（一）环境清洁、优雅；
（二）有符合国家规定技术标准的卫生棺、殡仪车、遗体冷藏柜等殡葬设备；
（三）具备消毒设施；
（四）有举行殡仪活动的灵堂、遗体告别厅；
（五）有满足不同消费水平的服务项目和殡葬用品；
（六）方便丧户举办殡仪活动的其他条件。
全部条件 · 「殡仪服务中心（站）、殡仪馆应当具备下列条件：」
-/
def check_8e4aec44149c_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8e4aec44149c_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8e4aec44149c_35 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8e4aec44149c_35, and_assoc]
example : (check_8e4aec44149c_35 true true true true true true, check_8e4aec44149c_35 true true true true true false, check_8e4aec44149c_35 false true true true true true) =
    (true, false, false) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第四十三条　办理丧事活动妨害公共秩序和公共卫生，危害公共安全，侵害他人合法权益有下列行为之一的，由县以上民政部门予以制止，并可以采取强制执行措施，构成违反治安管理行为的，由公安机关依法给予治安管理处罚：
（一）在城市中心区和自治县人民政府所在地外搭灵棚、设灵堂，高音播放或吹奏祭奠乐曲、抛撒纸钱的；
（二）未经批准，将遗体运往外地的；
（三）不在指定的宗教场所内举行宗教仪式的。
任一情形 · 「办理丧事活动妨害公共秩序和公共卫生，危害公共安全，侵害他人合法权益有下列行为之一的，由县以上民政部门予以制止，并可以采取强制执行措施，构成违反治安管理行为的，由公安机关依法给予治安管理处罚：」
-/
def check_8e4aec44149c_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8e4aec44149c_43 (x1 x2 x3 : Bool) :
    check_8e4aec44149c_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8e4aec44149c_43, and_assoc]
example : (check_8e4aec44149c_43 false false false, check_8e4aec44149c_43 false false true, check_8e4aec44149c_43 true false false) =
    (false, true, true) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第五十二条　本条例自2002年9月1日起施行。
施行日 · 「本条例自2002年9月1日起施行。」
-/
def check_8e4aec44149c_52 := reached 20020901
theorem rule_8e4aec44149c_52 (d : Nat) (h : check_8e4aec44149c_52 d) (later : Nat) (le : d ≤ later) :
    check_8e4aec44149c_52 later := reached_later h le
example : ¬ check_8e4aec44149c_52 20020831 ∧ check_8e4aec44149c_52 20020901 := by
  unfold check_8e4aec44149c_52 reached
  decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文
第三十四条　违反本条例，有下列行为之一的，由县级以上气象主管机构按照权限责令停止违法行为，处以5万元以上10万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）无资质或者超越资质许可范围从事雷电防护装置检测的；
（二）在雷电防护装置设计、施工、检测中弄虚作假的；
（三）雷电防护装置未经设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_85c3ef75d930_34 := inBand 5000000 10000000
theorem rule_85c3ef75d930_34 (fen : Nat) :
    check_85c3ef75d930_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_85c3ef75d930_34 4999999, check_85c3ef75d930_34 5000000, check_85c3ef75d930_34 10000000, check_85c3ef75d930_34 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文
第三十五条　违反本条例，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，处以5000元以上3万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
（二）广播、电视、报纸、电信、网络等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）编造、传播气象灾害预测信息和应急处置工作的信息的。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_85c3ef75d930_35 := inBand 500000 3000000
theorem rule_85c3ef75d930_35 (fen : Nat) :
    check_85c3ef75d930_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_85c3ef75d930_35 499999, check_85c3ef75d930_35 500000, check_85c3ef75d930_35 3000000, check_85c3ef75d930_35 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第四十七条　违反本条例第十四条第二款规定，排污单位未经环境保护行政主管部门同意进行试生产，或者未按规定要求试生产的，由环境保护行政主管部门责令停止违法行为，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_cc71a3922a2c_47 := inBand 5000000 50000000
theorem rule_cc71a3922a2c_47 (fen : Nat) :
    check_cc71a3922a2c_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cc71a3922a2c_47 4999999, check_cc71a3922a2c_47 5000000, check_cc71a3922a2c_47 50000000, check_cc71a3922a2c_47 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十条　违反本条例第十九条规定，未按照规定安装水污染物排放自动监测设施或者未按照规定与环境保护行政主管部门的监控系统联网，监测设施不能正常运行的，由环境保护行政主管部门责令限期改正；逾期不改正的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_cc71a3922a2c_50 := inBand 1000000 10000000
theorem rule_cc71a3922a2c_50 (fen : Nat) :
    check_cc71a3922a2c_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_50 999999, check_cc71a3922a2c_50 1000000, check_cc71a3922a2c_50 10000000, check_cc71a3922a2c_50 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十二条　违反本条例第二十六条相关规定的，由环境保护行政主管部门责令改正，并按下列规定进行处罚：
（一）违反本条例第二十六条第（三）项规定，在二级饮用水源保护区内排放、倾倒、堆放、填埋、焚烧剧毒物品造成严重水体污染的，处5万元以上10万元以下罚款；排放、倾倒、堆放、填埋、焚烧放射性物质、油类、酸碱类物质、工业废渣的，处以2万元以上5万元以下罚款；
（二）违反本条例第二十六条第（四）项、第（五）项、第（十三）项规定，在二级饮用水源保护区内从事污染饮用水水源活动，造成饮用水水源污染的，处3万元以上10万元以下的罚款。
（三）违反本条例第二十六条第（九）项规定，在二级饮用水源保护区内设置固体废物贮存、堆放场所或者设置畜禽养殖场的，报请同级人民政府责令限期拆除；逾期不拆除的，可以代为拆除，所需费用由违法者承担。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_cc71a3922a2c_52 := inBand 5000000 10000000
theorem rule_cc71a3922a2c_52 (fen : Nat) :
    check_cc71a3922a2c_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_52 4999999, check_cc71a3922a2c_52 5000000, check_cc71a3922a2c_52 10000000, check_cc71a3922a2c_52 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十五条　违反本条例第三十四条规定，有下列行为之一的，由市环境保护行政主管部门责令改正；情节严重的，并处2万元以上10万元以下罚款：
（一）企业事业单位未按照规定制定水污染事故的应急预案；
（二）企业事业单位未按照规定建立事故状态下的水污染防治设施、储备相应的应急救援物资；
（三）水污染事故发生后，造成事故的单位和个人未及时采取有关应急措施，做好事故的事后处置和事后恢复工作。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_cc71a3922a2c_55 := inBand 2000000 10000000
theorem rule_cc71a3922a2c_55 (fen : Nat) :
    check_cc71a3922a2c_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_55 1999999, check_cc71a3922a2c_55 2000000, check_cc71a3922a2c_55 10000000, check_cc71a3922a2c_55 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十六条　违反本条例第三十八条规定，以规避监管的方式排放水污染物的，由环境保护行政主管部门责令停止违法行为，消除污染，并处2万元以上10万元以下的罚款；逾期不改正的，处10万元以上50万元以下的罚款；情节严重的，环境保护行政主管部门可以提请本级人民政府责令停产整顿。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_cc71a3922a2c_56 := inBand 2000000 10000000
theorem rule_cc71a3922a2c_56 (fen : Nat) :
    check_cc71a3922a2c_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_56 1999999, check_cc71a3922a2c_56 2000000, check_cc71a3922a2c_56 10000000, check_cc71a3922a2c_56 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十七条　违反本条例第三十九条第四款规定，用倾倒、堆放、直接填埋的方式处置污泥的，由环境保护行政主管部门责令停止违法行为，限期改正，逾期不改正造成水体污染的，处1万元以上10万元以下罚款；属于危险废物的，逾期不采取治理措施或者其处置不符合国家有关规定的，环境保护行政主管部门可以指定有治理能力的单位代为处置，所需费用由违法者承担。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_cc71a3922a2c_57 := inBand 1000000 10000000
theorem rule_cc71a3922a2c_57 (fen : Nat) :
    check_cc71a3922a2c_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_57 999999, check_cc71a3922a2c_57 1000000, check_cc71a3922a2c_57 10000000, check_cc71a3922a2c_57 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十八条　违反本条例第四十一条规定，未按规定对排放的水污染物进行预处理或处理未达到标准的，由环境保护行政主管部门责令限期改正，并处5万元以上50万元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_cc71a3922a2c_58 := inBand 5000000 50000000
theorem rule_cc71a3922a2c_58 (fen : Nat) :
    check_cc71a3922a2c_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cc71a3922a2c_58 4999999, check_cc71a3922a2c_58 5000000, check_cc71a3922a2c_58 50000000, check_cc71a3922a2c_58 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十九条　违反本条例第四十二条第一款规定，未按照规定将实验室废液单独收集，并依法进行安全处置的，由环境保护行政主管部门责令限期改正，逾期不改正的，处1万元以上10万元以下罚款。
违反本条例第四十二条第二款规定，选（洗）矿企业未按照规定建设尾矿库，没有闭路水循环设施，直接向水体排放污染物或废水的，由环境保护行政主管部门责令改正，并处5万元以上50万元以下的罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_cc71a3922a2c_59 := inBand 1000000 10000000
theorem rule_cc71a3922a2c_59 (fen : Nat) :
    check_cc71a3922a2c_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cc71a3922a2c_59 999999, check_cc71a3922a2c_59 1000000, check_cc71a3922a2c_59 10000000, check_cc71a3922a2c_59 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第九条　新建住宅小区的公共服务配套设施应当具备下列条件：
（一）生活用水纳入公共供水管网，并安装分户计量表；
（二）雨水、污水排放纳入城市雨水、污水排放系统；
（三）小区用电纳入城市供电网络，并安装分户计量表；
（四）在城市管道燃气、集中供热主管网覆盖的区域，完成住宅室内室外燃气、供热管道的敷设并与相应管网连接，安装燃气分户计量表和供热分户计量表及控制装置；
（五）电话通讯线、有线电视线和宽带数据传输信息端口敷设到户，安全监控装置及其他安全防范设施设备、信报箱等按规划设计要求配置到位；
（六）按照规划要求完成消防供水、消防车通道等公共消防设施建设；
（七）小区道路与城市道路或者公路之间有直达的道路相连；
（八）按照规划要求完成教育、卫生、交通、环卫、商业服务、物业服务和政务管理等公共服务配套设施建设；
（九）按照规划要求完成绿化建设及车库、车位的配置；
（十）住宅小区分期建设的，已建成的住宅区周边场地与施工工地应当设置有效隔离设施；
（十一）法律、法规规定的其他条件。
全部条件 · 「新建住宅小区的公共服务配套设施应当具备下列条件：」
-/
def check_aebbb4524b01_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9 && x10 && x11
theorem rule_aebbb4524b01_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_aebbb4524b01_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true ∧ x10 = true ∧ x11 = true := by
  simp [check_aebbb4524b01_9, and_assoc]
example : (check_aebbb4524b01_9 true true true true true true true true true true true, check_aebbb4524b01_9 true true true true true true true true true true false, check_aebbb4524b01_9 false true true true true true true true true true true) =
    (true, false, false) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第十三条　开发建设单位应当在商品住宅预售前、非住宅建筑竣工验收备案前90日，依法选聘具有相应资质的物业服务企业，签订书面《前期物业服务合同》，并在30日内报自治县、区物业行政主管部门备案。
前期物业服务费标准应当在《前期物业服务合同》中约定。《前期物业服务合同》生效至物业竣工验收合格交付使用前的物业服务费由开发建设单位承担；竣工验收合格交付使用后的物业服务费由业主按照建筑面积承担。
日数余量 · 「30日内」
-/
def check_aebbb4524b01_13 := remaining .day 30
theorem rule_aebbb4524b01_13 (used : Nat) :
    (∃ r : Int, check_aebbb4524b01_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aebbb4524b01_13 .day 29, check_aebbb4524b01_13 .day 30, check_aebbb4524b01_13 .day 31, check_aebbb4524b01_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第十七条　业主大会选聘物业服务企业或其他管理人后，前期物业服务合同自行终止。前期物业服务企业应当在前期物业服务合同终止之日起30日内，在所在地自治县、区物业行政主管部门的监督下，向业主委员会和新选聘的物业服务企业移交本条例第十六条规定的资料以及下列文件和资产：
（一）实施前期物业服务期间有关物业改造、维修、保养的技术资料；
（二）物业管理用房和属于业主共有的场地、设施设备；
（三）使用共用部位、共用设施设备的经营性收益和使用该款项购置的资产；
（四）预收的物业管理服务费、场地占用费和共用部位、共用设施设备经营性收益的结余；
（五）债权债务清单；
（六）专项维修资金明细账；
（七）应当移交的其他管理资料和资产。
前款所称其他管理人是指物业服务企业以外的，从事物业服务或者从事设施设备维修养护、清洁卫生、园林绿化、房屋修缮、秩序维护等专项物业管理的组织和个人。
日数余量 · 「30日内」
-/
def check_aebbb4524b01_17 := remaining .day 30
theorem rule_aebbb4524b01_17 (used : Nat) :
    (∃ r : Int, check_aebbb4524b01_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aebbb4524b01_17 .day 29, check_aebbb4524b01_17 .day 30, check_aebbb4524b01_17 .day 31, check_aebbb4524b01_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第二十四条　业主委员会应当自选举产生之日起30日内，持下列资料到自治县、区物业行政主管部门备案：
（一）业主大会成立和业主委员会选举情况；
（二）业主大会议事规则和管理规约；
（三）业主委员会委员名单和业主大会决定的其他重大事项；
（四）法律、法规规定的其他资料。
自治县、区物业行政主管部门应当自收到前款规定资料之日起5个工作日内，对符
合条件的发给业主委员会备案证明，并出具业主委员会刻制印章证明。业主委员会应当依法刻制、使用、管理印章和开设账户。
业主委员会任期内备案内容发生变更的，业主委员会应当自变更之日起30日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起30日内」
-/
def check_aebbb4524b01_24 := remaining .day 30
theorem rule_aebbb4524b01_24 (used : Nat) :
    (∃ r : Int, check_aebbb4524b01_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aebbb4524b01_24 .day 29, check_aebbb4524b01_24 .day 30, check_aebbb4524b01_24 .day 31, check_aebbb4524b01_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第三十三条　业主委员会成立后30日内，应当与业主大会通过招投标或者协议选聘的具有相应资质的物业服务企业或者其他管理人，签订书面物业服务合同。
物业服务合同应当约定下列主要内容：
（一）物业服务项目及其内容、服务标准；
（二）物业服务费用的标准、收取办法及计费方式；
（三）双方权利义务；
（四）违约责任；
（五）合同期限；
（六）合同争议及纠纷解决的办法；
（七）其他应当在合同中约定的事项。
物业服务项目一般包括：共用部位和共用设施设备的维护、公共秩序维护、保洁服务、绿化养护管理、车辆停放管理等。具体项目和服务标准由业主委员会与物业服务企业在合同中约定。
物业服务企业应当严格按照合同约定，履行物业服务义务。
日数余量 · 「30日内」
-/
def check_aebbb4524b01_33 := remaining .day 30
theorem rule_aebbb4524b01_33 (used : Nat) :
    (∃ r : Int, check_aebbb4524b01_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aebbb4524b01_33 .day 29, check_aebbb4524b01_33 .day 30, check_aebbb4524b01_33 .day 31, check_aebbb4524b01_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第四十一条　物业服务企业依照有关规定履行退出程序后，应当在合同终止之日起10日内，将本条例第十六条、第十七条规定的资料和资产移交给业主委员会。
新聘任的物业服务企业确定后，业主委员会应当及时将相关资料和资产进行移交。
日数余量 · 「10日内」
-/
def check_aebbb4524b01_41 := remaining .day 10
theorem rule_aebbb4524b01_41 (used : Nat) :
    (∃ r : Int, check_aebbb4524b01_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_aebbb4524b01_41 .day 9, check_aebbb4524b01_41 .day 10, check_aebbb4524b01_41 .day 11, check_aebbb4524b01_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第四十二条　物业管理区域内禁止下列行为：
（一）拆改房屋主体结构和承重结构，私开门窗、扩大承重墙上原有的门窗尺寸，在室内下挖地面扩大房屋使用空间，擅自改变房屋、公共建筑和共用设施使用用途；
（二）擅自搭建棚厦或插建其他建筑物、构筑物；
（三）擅自占用、挖掘物业管理区域内的道路、场地，损害业主共同利益；
（四）侵占、损坏或者擅自移动物业共用部位、共用设施设备；
（五）侵占通道、绿地，毁坏绿化和园艺雕塑品，乱设摊点、商亭、露天烧烤；
（六）在建筑物、构筑物上随意悬挂、张贴、涂写、刻画，随意倾倒垃圾、杂物；
（七）堆放易燃、易爆、剧毒、放射性等危险性物品，组织赌博和迷信活动，饲养动物干扰他人正常生活；
（八）排放有毒、有害物质，排放超过规定标准噪音；
（九）法律、法规及管理规约禁止的其他行为。
禁止行为 · 「物业管理区域内禁止下列行为：」
-/
def check_aebbb4524b01_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_aebbb4524b01_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_aebbb4524b01_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_aebbb4524b01_42, and_assoc]
example : (check_aebbb4524b01_42 false false false false false false false false false, check_aebbb4524b01_42 false false false false false false false false true, check_aebbb4524b01_42 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第五十六条　开发建设单位违反本条例规定，有下列行为之一的，由自治县、区物业行政主管部门予以处罚；给业主造成损失的，依法承担赔偿责任：
（一）未按照规定配套建设物业管理用房或未在规定时间内向物业服务企业移交物业管理用房的，责令限期改正，逾期未改正的，给予警告，并处10万元以上50万元以下罚款；
（二）未在规定时间内向物业服务企业移交物业管理有关资料的，责令限期改正；逾期未改正的，处1万元以上10万元以下罚款；
（三）未依法通过招投标的方式选聘物业服务企业或者未经批准，擅自采用协议方式选聘物业服务企业的，责令限期改正，给予警告，并可处10万元以下罚款；
（四）擅自处分依法属于业主的物业共用部位、共用设施设备的所有权或者使用权的，责令恢复原状，没收违法所得，并处5万元以上20万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_aebbb4524b01_56 := inBand 10000000 50000000
theorem rule_aebbb4524b01_56 (fen : Nat) :
    check_aebbb4524b01_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_aebbb4524b01_56 9999999, check_aebbb4524b01_56 10000000, check_aebbb4524b01_56 50000000, check_aebbb4524b01_56 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第五十七条　物业服务企业违反本条例规定，有下列行为之一的，由自治县、区物业行政主管部门予以处罚；给业主造成损失的，依法承担赔偿责任：
（一）未在规定时间内移交有关资料和资产的，责令限期改正；逾期仍不移交有关资料和资产的，予以通报，处1万元以上10万元以下罚款；
（二）将全部物业管理项目一并委托给他人的，责令限期改正，处委托合同价款30%以上50%以下罚款；情节严重的，由颁发资质证书的部门吊销资质证书；委托所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用；
（三）擅自出售物业管理区域内按照规划建设的物业管理用房、停车库等公共服务配套设施或擅自改变其用途的，责令限期改正，给予警告，处1万元以上10万元以下罚
款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用；
（四）超越资质等级承接物业服务业务的，没收违法所得，并处5万元以上20万元以下罚款；
（五）未取得资质证书从事物业管理的，处5万元以上20万元以下罚款；
（六）以欺骗手段取得资质证书的，处5万元以上20万元以下罚款，并由颁发资质证书的部门吊销资质证书；
（七）聘用未取得物业管理职业资格证书的人员从事物业管理活动的，责令停止违法行为，处5万元以上20万元以下罚款。
（八）转让或者以出租、挂靠、外借等形式变相转让物业服务企业资质证书的，给予警告，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_aebbb4524b01_57 := inBand 1000000 3000000
theorem rule_aebbb4524b01_57 (fen : Nat) :
    check_aebbb4524b01_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_aebbb4524b01_57 999999, check_aebbb4524b01_57 1000000, check_aebbb4524b01_57 3000000, check_aebbb4524b01_57 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第五十九条　违反本条例第四十二条规定的，依照下列规定予以处罚；给他人造成损失的，依法予以赔偿：
（一）拆改房屋主体结构和承重结构，私开门窗、扩大承重墙上原有的门窗尺寸，擅自改变房屋、公共建筑和公用设施使用用途的，由市物业行政主管部门责令恢复原状，并可处5000元以上3万元以下罚款；情节严重，经鉴定危及房屋安全的，处5万元以上10万元以下罚款。
（二）擅自搭建建筑物、构筑物，在室内下挖地面扩大房屋使用空间的，由市、自治县、区人民政府责成相关部门责令改正，逾期不改正的，强制拆除，并可处1000元以上1万元以下罚款。
（三）擅自占用、挖掘物业管理区域内的道路、场地，损害业主共同利益的，由自治县、区物业行政主管部门责令恢复原状，并对个人处1000元以上1万元以下罚款；对单位处5万元以上20万元以下罚款。
（四）擅自利用物业共用部位、共用设施设备进行经营的，由自治县、区物业行政主管部门责令改正，没收违法所得，并对个人处1000元以上1万元以下罚款；对单位处5万元以上20万元以下罚款。
（五）侵占通道、绿地，毁坏绿化和园艺雕塑品，乱设摊点、商亭、露天烧烤的由自治县、区物业行政主管部门责令改正，并可处1000元以上1万元以下罚款。
违反第四十二条第（一）项、第（二）项规定，未经相关部门处理或拒不接受处理的，在物业产权转移时登记机关不予办理产权变更登记。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_aebbb4524b01_59 := inBand 500000 3000000
theorem rule_aebbb4524b01_59 (fen : Nat) :
    check_aebbb4524b01_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_aebbb4524b01_59 499999, check_aebbb4524b01_59 500000, check_aebbb4524b01_59 3000000, check_aebbb4524b01_59 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第三十七条　违反本条例第十三条规定，未在指定的地点分类投放生活垃圾的，由市、县（区）住房和城乡建设部门责令改正，情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_b347e2929cd9_37 := inBand 5000000 50000000
theorem rule_b347e2929cd9_37 (fen : Nat) :
    check_b347e2929cd9_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b347e2929cd9_37 4999999, check_b347e2929cd9_37 5000000, check_b347e2929cd9_37 50000000, check_b347e2929cd9_37 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第三十八条　违反本条例第二十五条规定，生产经营者未遵守限制商品过度包装的强制性标准的，由市、县（区）市场监管部门责令改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b347e2929cd9_38 := inBand 200000 2000000
theorem rule_b347e2929cd9_38 (fen : Nat) :
    check_b347e2929cd9_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b347e2929cd9_38 199999, check_b347e2929cd9_38 200000, check_b347e2929cd9_38 2000000, check_b347e2929cd9_38 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第四十一条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_b347e2929cd9_41 := reached 20221201
theorem rule_b347e2929cd9_41 (d : Nat) (h : check_b347e2929cd9_41 d) (later : Nat) (le : d ≤ later) :
    check_b347e2929cd9_41 later := reached_later h le
example : ¬ check_b347e2929cd9_41 20221130 ∧ check_b347e2929cd9_41 20221201 := by
  unfold check_b347e2929cd9_41 reached
  decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文
第十四条　在电力设施保护区内禁止下列行为：
（一）破坏、哄抢、盗窃、损坏电力设施；
（二）堆放垃圾杂物、易燃易爆物品或者焚烧物体；
（三）攀登电力线路的杆塔，利用杆塔、支柱、拉线做起重牵引地锚或悬挂物体；
（四）在架空电力线路下钓鱼、释放气球等空飘物、燃放礼花、抛掷物体、喷放各种彩带；
（五）在设有地下电力设施标记区域内挖掘或修建建筑物、构筑物；
（六）在架空电力杆塔、拉线基础周围10米内进行取土、打桩、钻探、挖掘或倾倒酸、碱、盐及其他有害化学物品；
（七）66千伏以上变电站周边300米内实施爆破作业或周边100米内燃放烟花爆竹；
（八）法律、法规禁止的其他危害电力设施行为。
禁止行为 · 「在电力设施保护区内禁止下列行为：」
-/
def check_fd4160b97f50_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fd4160b97f50_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fd4160b97f50_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fd4160b97f50_14, and_assoc]
example : (check_fd4160b97f50_14 false false false false false false false false, check_fd4160b97f50_14 false false false false false false false true, check_fd4160b97f50_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文
第十八条　在已办理征占用林地手续的架空电力线路保护区内，任何单位或个人不得种植可能危及电力设施和供电安全的树木。已办理征占用林地手续的架空电力线路保护区内的树木高度超过安全距离的，树木所有者应当及时修剪。树木所有者不修剪或者砍伐的，电力设施保护工作机构可以进行修剪或者砍伐，砍伐的树木归树木所有人所有。
有下列情形之一的，电力设施所有权人可以先行对树木采取修剪、砍伐或者其他处理措施，事后十五日内书面通知树木所有权人，并将砍伐树木的情况报所在地县以上林业行政主管部门：
（一）生产作业、交通事故等外力因素致使树木倾斜或者倒伏，危及电力设施安全的；
（二）因不可抗力造成树木危及电力设施安全的；
（三）自然生长树木已经造成放电、碰线、电力供应中断或者森林火灾的；
（四）线树距离不得小于《安规》表3中，10kV及以下：0.7米，20及35kV：1米，66kV：1.5米，220kV：3米的规定时，邻近或达到此距离时，供电公司内部履行紧急避险程序后；
（五）处置电力设施突发事件，需要采取相应应急措施的；
（六）其他严重危害电力设施安全的情形。
电力设施建设单位占用林地、砍伐树木，应当依法办理占用、砍伐手续，并对林权所有者依法补偿。
日数余量 · 「十五日内」
-/
def check_fd4160b97f50_18 := remaining .day 15
theorem rule_fd4160b97f50_18 (used : Nat) :
    (∃ r : Int, check_fd4160b97f50_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fd4160b97f50_18 .day 14, check_fd4160b97f50_18 .day 15, check_fd4160b97f50_18 .day 16, check_fd4160b97f50_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文
第二十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_1358dffe842e_27 := reached 20250701
theorem rule_1358dffe842e_27 (d : Nat) (h : check_1358dffe842e_27 d) (later : Nat) (le : d ≤ later) :
    check_1358dffe842e_27 later := reached_later h le
example : ¬ check_1358dffe842e_27 20250630 ∧ check_1358dffe842e_27 20250701 := by
  unfold check_1358dffe842e_27 reached
  decide

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文
第二十八条　矿业权有下列情形之一的，不得延续：
（一）未提交矿山地质环境保护与土地复垦方案的；
（二）未按规定缴纳矿业权出让收益的；
（三）已有矿山不符合矿产资源规划确定的最低开采规模，未按规定整改到位的；
（四）未按照矿产资源开发利用方案开采的；
（五）未按照矿山地质环境保护与土地复垦方案完成修复治理任务的；
（六）法律、法规规定的其他情形。
任一情形 · 「矿业权有下列情形之一的，不得延续：」
-/
def check_04824f619835_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04824f619835_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04824f619835_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04824f619835_28, and_assoc]
example : (check_04824f619835_28 false false false false false false, check_04824f619835_28 false false false false false true, check_04824f619835_28 true false false false false false) =
    (false, true, true) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第九条　在饮用水水源二级保护区内，除本条例第八条禁止行为外，还应禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）处置城镇生活垃圾；
（四）未采取防渗漏措施设置生活垃圾转运站；
（五）从事经营性取土、采矿、采砂、采石等活动；
（六）建设畜禽养殖场、养殖小区；
（七）使用炸药、毒药、电具等捕杀各种水生动物；
（八）堆放、贮存危险化学品、工业固体废弃物和其他有毒、有害废弃物；
（九）修建墓地，丢弃或者掩埋动物尸体；
（十）法律、法规规定的其他可能污染二级保护区内饮用水水体的活动。
禁止行为 · 「在饮用水水源二级保护区内，除本条例第八条禁止行为外，还应禁止下列行为：」
-/
def check_ddc9b75de941_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ddc9b75de941_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ddc9b75de941_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ddc9b75de941_9, and_assoc]
example : (check_ddc9b75de941_9 false false false false false false false false false false, check_ddc9b75de941_9 false false false false false false false false false true, check_ddc9b75de941_9 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第十条　在饮用水水源一级保护区内，除本条例第八条、第九条禁止行为外，还应禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置与保护水源无关的码头；
（三）非供水、防汛和保护水源无关的船只、排筏及各类自制工具停靠、装卸或者作业；
（四）使用含磷洗涤剂以及其他可能污染饮用水水体的化学品；
（五）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（六）新增农业种植和经济林；
（七）法律、法规规定的其他可能污染一级保护区内饮用水水体的活动。
禁止行为 · 「在饮用水水源一级保护区内，除本条例第八条、第九条禁止行为外，还应禁止下列行为：」
-/
def check_ddc9b75de941_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ddc9b75de941_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ddc9b75de941_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ddc9b75de941_10, and_assoc]
example : (check_ddc9b75de941_10 false false false false false false false, check_ddc9b75de941_10 false false false false false false true, check_ddc9b75de941_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第三十二条　违反本条例第七条第二款规定，损毁、涂改或者擅自移动饮用水水源保护区的地理界标、警示标志、隔离防护等设施的，由市、县生态环境主管部门责令停止违法行为，恢复原状；对单位处五千元以上二万元以下罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ddc9b75de941_32 := inBand 500000 2000000
theorem rule_ddc9b75de941_32 (fen : Nat) :
    check_ddc9b75de941_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ddc9b75de941_32 499999, check_ddc9b75de941_32 500000, check_ddc9b75de941_32 2000000, check_ddc9b75de941_32 2000001) =
    (false, true, true, false) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第三十四条　违反本条例第九条规定，在饮用水水源二级保护区内有下列行为之一的，按照规定给予处罚：
（一）违反第六项规定，建设畜禽养殖场、养殖小区的，由市、县人民政府生态环境主管部门责令停止违法行为，处二十万元以上五十万元以下的罚款，并报经同级人民政府批准，责令拆除或者关闭。
前款所称的畜禽养殖场、养殖小区是指达到市人民政府确定的养殖规模标准的畜禽集中饲养场所。
（二）违反第七项规定，使用炸药、毒药、电具等捕杀各种水生动物的，由市、县人民政府农业和畜牧主管部门没收渔获物和违法所得，情节严重的，处一千元以上五万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_ddc9b75de941_34 := inBand 20000000 50000000
theorem rule_ddc9b75de941_34 (fen : Nat) :
    check_ddc9b75de941_34 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_ddc9b75de941_34 19999999, check_ddc9b75de941_34 20000000, check_ddc9b75de941_34 50000000, check_ddc9b75de941_34 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第三十六条　在饮用水水源一级保护区、二级保护区内使用农药的，由市、县人民政府、农业和农村或者林业和草原主管部门按照职责分工责令改正，使用者为单位的，处五万元以上十万元以下罚款；使用者为个人的，处五百元罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_ddc9b75de941_36 := inBand 5000000 10000000
theorem rule_ddc9b75de941_36 (fen : Nat) :
    check_ddc9b75de941_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ddc9b75de941_36 4999999, check_ddc9b75de941_36 5000000, check_ddc9b75de941_36 10000000, check_ddc9b75de941_36 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文
第十八条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_cb6c914ff5f0_18 := reached 20230401
theorem rule_cb6c914ff5f0_18 (d : Nat) (h : check_cb6c914ff5f0_18 d) (later : Nat) (le : d ≤ later) :
    check_cb6c914ff5f0_18 later := reached_later h le
example : ¬ check_cb6c914ff5f0_18 20230331 ∧ check_cb6c914ff5f0_18 20230401 := by
  unfold check_cb6c914ff5f0_18 reached
  decide

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文
第十七条　对因调整非税收入标准需要退还已收款项的，以及经依法确认属于误缴误征、多缴多征的非税收入，财政部门应当及时退还缴款义务人。
缴入非税收入财政专户的待结算资金，符合返还条件的，经本级财政非税收入管理机构核准后，执收单位应当在5个工作日内退还缴款义务人。
工作日数余量 · 「5个工作日内」
-/
def check_2626df5d829c_17 := remaining .workday 5
theorem rule_2626df5d829c_17 (used : Nat) :
    (∃ r : Int, check_2626df5d829c_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2626df5d829c_17 .workday 4, check_2626df5d829c_17 .workday 5, check_2626df5d829c_17 .workday 6, check_2626df5d829c_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文
第二十二条　禁止任何单位和个人从事违反非税收入票据管理规定的下列行为：
（一）转让、出借、串用、代开非税收入票据；
（二）非法印制、伪造、涂改、买卖非税收入票据；
（三）使用非法票据或者不按照规定开具非税收入票据；
（四）擅自销毁非税收入票据。
禁止行为 · 「禁止任何单位和个人从事违反非税收入票据管理规定的下列行为：」
-/
def check_2626df5d829c_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2626df5d829c_22 (x1 x2 x3 x4 : Bool) :
    check_2626df5d829c_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2626df5d829c_22, and_assoc]
example : (check_2626df5d829c_22 false false false false, check_2626df5d829c_22 false false false true, check_2626df5d829c_22 true false false false) =
    (false, true, true) := by decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文
第二十一条　环城森林公园内的林地不得擅自占用。确需征用、占用的，应当按照国家规定向林业主管部门提出用地申请，经审核同意后，依照有关法律法规的规定办理审批手续。
依法办理了征用、占用、流转和转让手续的，权属人应当自办理手续后30日内报市、区环城森林公园管理机构备案。
日数余量 · 「30日内」
-/
def check_98ce71ba8d75_21 := remaining .day 30
theorem rule_98ce71ba8d75_21 (used : Nat) :
    (∃ r : Int, check_98ce71ba8d75_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_98ce71ba8d75_21 .day 29, check_98ce71ba8d75_21 .day 30, check_98ce71ba8d75_21 .day 31, check_98ce71ba8d75_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文
第二十八条　违反本条例第二十条第（一）项、第（二）项、第（四）项、第（五）项、第（六）项、第（十一）项和第（十三）项规定的，按职责权限，分别由市、区环城森林公园行政主管部门责令停止侵害，恢复原状，赔偿损失，并会同有关部门依照有关法律、法规予以处罚。
违反本条例第二十条第（三）项、第（七）项、第（八）项、第（九）项、第（十）项、第（十二）项和第二十四条第二款规定的，按照职责权限，分别由市、区环城森林公园行政主管部门或其委托的管理机构，责令停止侵害，恢复原状，赔偿损失，并按照下列规定予以处罚：
（一）损毁林木的，补种毁坏株数一至三倍树木，并处以毁坏树木价值一至三倍的罚款；
（二）采伐、损毁和擅自移植古树名木的，没收古树名木及非法所得，并处以古树名木价值2倍以上５倍以下的罚款；
（三）猎捕保护的野生动物的，按《辽宁省实施〈中华人民共和国野生动物保护法〉办法》第三十二条规定处罚；
（四）在封山禁牧区放牧的，给予警告，拒不改正的，按每只（头）牲畜处以十元以上三十元以下罚款，补种毁坏株数一至三倍树木；
（五）森林防火期内擅自野外用火，但未造成损失的，处以二百元以上三千元以下
罚款；
（六）随意丢弃生活垃圾和刻写涂画的，处以二百元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_98ce71ba8d75_28 := inBand 1000 3000
theorem rule_98ce71ba8d75_28 (fen : Nat) :
    check_98ce71ba8d75_28 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_98ce71ba8d75_28 999, check_98ce71ba8d75_28 1000, check_98ce71ba8d75_28 3000, check_98ce71ba8d75_28 3001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
