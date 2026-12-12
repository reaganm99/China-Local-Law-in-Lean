import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文
第三十四条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由大会主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a86f31bf00d7_34 := moreThanHalf
theorem rule_a86f31bf00d7_34 (total yes : Nat) :
    check_a86f31bf00d7_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a86f31bf00d7_34 6 3, check_a86f31bf00d7_34 6 4, check_a86f31bf00d7_34 5 3, check_a86f31bf00d7_34 5 6, check_a86f31bf00d7_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第十条　餐具、饮具集中消毒服务单位专用场所应当符合下列要求：
（一）不得设置于居民住宅楼内；
（二）环境整洁，专用场所选址距离非水冲式厕所、露天垃圾堆、污水池、粪坑等污染源不少于三十米，与畜禽圈舍等较大污染源的距离不少于一百米；无积水、无杂草、无露天堆放垃圾、无蚊蝇孳生地，配置有污染物处理设施，垃圾日产日清；
（三）生产区和非生产区分开，生产车间面积、净高符合国家有关标准和卫生规范要求，车间内不得设置厕所，地面应有适当坡度排除积水；
（四）按照清洗、消毒工艺流程设置功能间（区），人流和物流分开，公共餐具、饮具回收入口和产品出口通道分开设置，配置有员工更衣室及洗手、消毒、二次更衣设施等通过式预进间，粗洗间（区）配备足量加盖密闭的垃圾存储设施，包装间配备空气消毒设施；
（五）生产区应当配备通风、防尘、防霉、防虫、防鼠等设施，车间所用材质符合国家有关标准和卫生规范要求；
（六）法律法规和行政规范关于餐具、饮具集中消毒服务单位专用场所及其内外环境的其他要求。
数量下限 · 「不少于三十米」
-/
def check_b074ccfd5f01_10 := floorMet 30
theorem rule_b074ccfd5f01_10 (actual : Nat) : check_b074ccfd5f01_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b074ccfd5f01_10 29, check_b074ccfd5f01_10 30, check_b074ccfd5f01_10 31) = (false, true, true) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第十二条　餐具、饮具集中消毒服务单位清洗消毒后的公共餐具饮具应当无毒、无害、清洁、卫生，产品质量管理符合下列要求：
（一）建立并执行从业人员健康管理与卫生知识培训制度和公共餐具、饮具集中消毒卫生管理制度，配备专职或者兼职卫生管理人员，有条件的可以设置卫生质量管理部门；
（二）建立健全消毒间安全操作规章制度、消毒灭菌程序制度以及执行过程记录制度；
（三）建立并执行包装、贮存、消毒灭菌后物品管理制度和消毒剂、洗涤剂、包装材料的进货、索证、验收制度，建立进货索证和验收的档案；
（四）建立并执行消毒后公共餐具饮具逐批检验制度和不合格餐具、饮具召回制度；
（五）建立公共餐具、饮具出厂检验记录制度，真实、完整记录出厂餐具饮具的种类、数量、消毒方法、消毒日期和批号、使用期限、出厂日期以及委托方的名称、地址、联系方式等并建立档案，不得随意涂改；
（六）向餐饮服务提供者提供公共餐具、饮具时，应当提交本单位出厂批次检验报告和消毒合格证明；
（七）法律法规和行政规范关于公共餐具、饮具产品质量管理的其他要求。
前款规定的各项记录、档案保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_b074ccfd5f01_12 := floorMet 2
theorem rule_b074ccfd5f01_12 (actual : Nat) : check_b074ccfd5f01_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b074ccfd5f01_12 1, check_b074ccfd5f01_12 2, check_b074ccfd5f01_12 3) = (false, true, true) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第二十条　餐饮服务企业和集中用餐单位的食堂，应当建立公共餐具、饮具消毒记录制度，如实记录消毒的责任人、时间、数量、方式等。
前款规定的各项记录，保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_b074ccfd5f01_20 := floorMet 6
theorem rule_b074ccfd5f01_20 (actual : Nat) : check_b074ccfd5f01_20 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_b074ccfd5f01_20 5, check_b074ccfd5f01_20 6, check_b074ccfd5f01_20 7) = (false, true, true) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十二条　城市建成区绿化建设应当符合居民出行三百米见绿、五百米见园的要求，公园绿地服务半径覆盖率不低于百分之九十。
城市建成区绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十，人均公园绿地面积不低于十平方米。
比例下限 · 「不低于百分之九十」
-/
def check_95a3f9332520_12 := fractionMin 90 100
theorem rule_95a3f9332520_12 (total part : Nat) :
    check_95a3f9332520_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_95a3f9332520_12 100 89, check_95a3f9332520_12 100 90, check_95a3f9332520_12 100 91, check_95a3f9332520_12 0 0, check_95a3f9332520_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十三条　城市公园绿地绿化执行下列指标：
（一）生态公园绿地率不低于百分之九十，绿化覆盖率不低于百分之九十五；
（二）综合公园绿地率不低于百分之七十，绿化覆盖率不低于百分之七十五；
（三）社区公园绿地率不低于百分之七十五，绿化覆盖率不低于百分之八十；
（四）其他公园绿地率不低于百分之六十五，绿化覆盖率不低于百分之七十。
已建成公园的绿地绿化指标未达到前款规定的，不得新建、扩建永久性建（构）筑物。
比例下限 · 「不低于百分之九十五」
-/
def check_95a3f9332520_13 := fractionMin 95 100
theorem rule_95a3f9332520_13 (total part : Nat) :
    check_95a3f9332520_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 95 * total - 100 * part = 0 :=
  fraction_min_gap 95 100 total part
example : (check_95a3f9332520_13 100 94, check_95a3f9332520_13 100 95, check_95a3f9332520_13 100 96, check_95a3f9332520_13 0 0, check_95a3f9332520_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十四条　邓小平故里绿色长廊主干道两侧绿地，每侧宽度不低于五十米。个别地形地貌特殊地段，经市人民政府界定，绿地宽度可以略为降低。
数量下限 · 「不低于五十米」
-/
def check_95a3f9332520_14 := floorMet 50
theorem rule_95a3f9332520_14 (actual : Nat) : check_95a3f9332520_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_95a3f9332520_14 49, check_95a3f9332520_14 50, check_95a3f9332520_14 51) = (false, true, true) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十五条　城市规划区河道两侧绿地执行下列指标：
（一）渠江、嘉陵江城区段，堤防外绿地每侧宽度不低于五十米；
（二）城市主要景观河道或者河流控制宽度二十米以上的河道，堤防外绿地每侧宽度不低于二十米；
（三）河流控制宽度十五米以上二十米以下的河道，堤防外绿地每侧宽度不低于十五米；
（四）河流控制宽度十五米以下的河道，堤防外绿地每侧宽度不低于十米。
数量下限 · 「不低于五十米」
-/
def check_95a3f9332520_15 := floorMet 50
theorem rule_95a3f9332520_15 (actual : Nat) : check_95a3f9332520_15 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_95a3f9332520_15 49, check_95a3f9332520_15 50, check_95a3f9332520_15 51) = (false, true, true) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十六条　城市规划区防护绿地执行下列指标：
（一）城市快速路两侧绿地，每侧宽度不低于二十五米；
（二）铁路中心线外两侧绿地，每侧宽度不低于三十米；
（三）湖泊沿岸的防护绿地，宽度不低于三十米；
（四）新建传染病医院周边绿地，宽度不低于五十米；
（五）新建易产生有害气体及污染的工厂、危险品仓库周边绿地，宽度不低于五十米，有防爆要求的，按相关规范标准执行；
（六）其他防护绿地的宽度按照国家、省有关规定执行；国家、省没有规定的，按照控制性详细规划或者修建性详细规划确定的宽度执行。
城市快速路、铁路、河道改（扩）建确实难以落实前款规定的防护绿地指标的，可以依照本条例第十一条第二、三款规定的条件和程序，适当调整防护绿地的宽度，但控制区域内不得新（扩）建永久性建（构）筑物。
数量下限 · 「不低于二十五米」
-/
def check_95a3f9332520_16 := floorMet 25
theorem rule_95a3f9332520_16 (actual : Nat) : check_95a3f9332520_16 actual = true ↔ 25 - actual = 0 :=
  floor_gap 25 actual
example : (check_95a3f9332520_16 24, check_95a3f9332520_16 25, check_95a3f9332520_16 26) = (false, true, true) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第十七条　城市道路绿地绿化执行下列指标：
（一）城市道路红线宽度大于四十五米的，绿地率不低于百分之二十，绿化覆盖率不低于百分之二十五；
（二）城市道路红线宽度在三十米至四十五米之间的，绿地率不低于百分之十五，绿化覆盖率不低于百分之二十；
（三）城市道路红线宽度在十五米至三十米之间的，绿地率不低于百分之十，绿化覆盖率不低于百分之十五；
（四）城市道路红线宽度小于十五米的，按照实际情况进行绿化。
比例下限 · 「不低于百分之二十五」
-/
def check_95a3f9332520_17 := fractionMin 25 100
theorem rule_95a3f9332520_17 (total part : Nat) :
    check_95a3f9332520_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_95a3f9332520_17 100 24, check_95a3f9332520_17 100 25, check_95a3f9332520_17 100 26, check_95a3f9332520_17 0 0, check_95a3f9332520_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文
第二十八条　城市水体、河道外侧绿化，应当列为城市规划建设重点予以优先建设，发挥保护自然水体、防止水土流失、增加绿化总量、突出湿地生态涵养功能的作用。水体、河道岸线自然化率不低于百分之八十。
比例下限 · 「不低于百分之八十」
-/
def check_95a3f9332520_28 := fractionMin 80 100
theorem rule_95a3f9332520_28 (total part : Nat) :
    check_95a3f9332520_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_95a3f9332520_28 100 79, check_95a3f9332520_28 100 80, check_95a3f9332520_28 100 81, check_95a3f9332520_28 0 0, check_95a3f9332520_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文
第十一条　红色资源认定应当按照下列程序进行：
（一）市、县（市、区）人民政府红色资源主管部门根据申请和调查情况，按照红色资源认定标准和认定办法，提出市、县级拟列入红色资源名录的意见，提交同级联席会议审议，拟订红色资源名录建议名单；
（二）承担红色资源保护传承指导工作的机构将红色资源名录建议名单向社会公示，公示时间不得少于三十日；
（三）公示期满后，根据各方意见建议对红色资源名录建议名单进行修改完善，由同级人民政府核定公布红色资源名录。
有关红色资源主管部门对公示期间提出的异议，应当及时研究处理，并将结果告知异议人。申请人对认定申请未纳入红色资源名录建议名单有异议的，可以提出书面复核申请，承担红色资源保护传承指导工作的机构应当及时组织复核。
县（市、区）人民政府应当按照市级红色资源认定标准，提出拟列入市级红色资源名录的意见，提交市级红色资源保护传承联席会议，参照本条第一款规定程序进行认定。
数量下限 · 「不得少于三十日」
-/
def check_f9e301db3516_11 := floorMet 30
theorem rule_f9e301db3516_11 (actual : Nat) : check_f9e301db3516_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f9e301db3516_11 29, check_f9e301db3516_11 30, check_f9e301db3516_11 31) = (false, true, true) := by decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文
第三条　根据西溪河自然属性、经济社会功能属性以及保护、利用和管理要求，西溪河岸线保护范围分为西溪河城镇段岸线、西溪河全民水库段岸线、西溪河其他河段岸线。
西溪河城镇段岸线（含城区岸线、场镇岸线）保护范围为：城镇规划区内西溪河段常年水位线陆侧外延不少于八十米的带状区域。
西溪河全民水库段岸线保护范围为：全民水库常年水位线陆侧外延不少于二百米的区域；全民水库大坝坝基外侧外延不少于二百米的区域。
西溪河其他河段岸线（含乡村岸线）保护范围为：前两款以外西溪河段常年水位线陆侧外延不少于五十米的带状区域。
岸线保护具体范围由市人民政府划定，设立标志标识，并向社会公布。
数量下限 · 「不少于八十米」
-/
def check_35c5acb87b53_3 := floorMet 80
theorem rule_35c5acb87b53_3 (actual : Nat) : check_35c5acb87b53_3 actual = true ↔ 80 - actual = 0 :=
  floor_gap 80 actual
example : (check_35c5acb87b53_3 79, check_35c5acb87b53_3 80, check_35c5acb87b53_3 81) = (false, true, true) := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文
第三十六条　违反本条例第二十九条第二款规定，城市供水企业未按照规定的频次对饮用水相关指标进行检测的，由城市管理行政执法部门责令限期改正，并可处违法所得三倍以下的罚款，但最高不超过三万元，没有违法所得的可处一万元以下的罚款；逾期不改导致供水水质不符合国家标准的，由城市管理行政执法部门处二万元以上二十万元以下的罚款。
村镇供水企业未定期对原水、出厂水、管网末梢水水质进行检测的，由水行政主管部门责令限期整改；逾期不改导致供水水质不符合国家标准的，由水行政主管部门处二万元以上二十万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_6d672fd32cbf_36 := ceilingMet 1000000
theorem rule_6d672fd32cbf_36 (actual : Nat) : check_6d672fd32cbf_36 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6d672fd32cbf_36 999999, check_6d672fd32cbf_36 1000000, check_6d672fd32cbf_36 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
