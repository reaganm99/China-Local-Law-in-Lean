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

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文
第六十一条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_91637a509686_61 := reached 20250901
theorem rule_91637a509686_61 (d : Nat) (h : check_91637a509686_61 d) (later : Nat) (le : d ≤ later) :
    check_91637a509686_61 later := reached_later h le
example : ¬ check_91637a509686_61 20250831 ∧ check_91637a509686_61 20250901 := by
  unfold check_91637a509686_61 reached
  decide

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文
第二十五条　违反本条例第十三条第一款规定的，由有关行政主管部门按照自然保护区管理的相关法律法规进行处罚。
违反本条例第十三条第二款规定，有下列行为之一的，由三江并流管理机构责令停止违法行为、限期拆除违法建筑和恢复原状，并处罚款：
（一）在三江并流遗产地风景名胜区一级保护区内进行违法建设的，处建筑面积每平方米100元以上500元以下罚款；
（二）在三江并流通产地风景名胜区二级保护区内进行违法建设的，处建筑面积每平方米50元以上300元以下罚款；
（三）在三江并流遗产地风景名胜区三级保护区内进行违法建设的，处建筑面积每平方米20元以上100元以下罚款。
任一情形 · 「违反本条例第十三条第二款规定，有下列行为之一的，由三江并流管理机构责令停止违法行为、限期拆除违法建筑和恢复原状，并处罚款：」
-/
def check_66a9e790836c_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_66a9e790836c_25 (x1 x2 x3 : Bool) :
    check_66a9e790836c_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_66a9e790836c_25, and_assoc]
example : (check_66a9e790836c_25 false false false, check_66a9e790836c_25 false false true, check_66a9e790836c_25 true false false) =
    (false, true, true) := by decide

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文
第二十七条　违反本条例第十六条规定，擅自使用三江并流遗产地标识、标志的，由三江并流管理机构责令停止违法行为，限期改正，逾期不改的处3000元以上3万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_66a9e790836c_27 := inBand 300000 3000000
theorem rule_66a9e790836c_27 (fen : Nat) :
    check_66a9e790836c_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_66a9e790836c_27 299999, check_66a9e790836c_27 300000, check_66a9e790836c_27 3000000, check_66a9e790836c_27 3000001) =
    (false, true, true, false) := by decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文
第二十八条　禁止任何单位和个人实施下列行为：
（一）非法实施他人专利；
（二）假冒专利；
（三）以专利评奖、获奖、编入名录、介绍许可转让等名义实施诈骗；
（四）擅自启封、转移、处理被查封、扣押的假冒专利产品；
（五）故意为第一项至第四项违法行为提供帮助或者便利条件。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_8db0bf5a8a17_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8db0bf5a8a17_28 (x1 x2 x3 x4 x5 : Bool) :
    check_8db0bf5a8a17_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8db0bf5a8a17_28, and_assoc]
example : (check_8db0bf5a8a17_28 false false false false false, check_8db0bf5a8a17_28 false false false false true, check_8db0bf5a8a17_28 true false false false false) =
    (false, true, true) := by decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文
第二十九条　专利中介服务机构及其工作人员应当依法开展专利中介服务，禁止实施下列行为：
（一）出具虚假报告；
（二）以诋毁竞争对手商誉、虚假广告宣传等不正当手段招揽业务；
（三）与委托人串通骗取政府专利资助；
（四）泄露委托人的技术秘密；
（五）法律、法规禁止的其他行为。
禁止行为 · 「专利中介服务机构及其工作人员应当依法开展专利中介服务，禁止实施下列行为：」
-/
def check_8db0bf5a8a17_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8db0bf5a8a17_29 (x1 x2 x3 x4 x5 : Bool) :
    check_8db0bf5a8a17_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8db0bf5a8a17_29, and_assoc]
example : (check_8db0bf5a8a17_29 false false false false false, check_8db0bf5a8a17_29 false false false false true, check_8db0bf5a8a17_29 true false false false false) =
    (false, true, true) := by decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文
第三十条　国家机关及其工作人员有下列情形之一的，由其所在单位的上级机关责令改正，并可根据具体情况，对责任人员给予行政处分：
（一）对推诿、拖延、压制有关侵害个体工商户或者私营企业权益的申诉、控告、检举不予查处的；
（二）在专业技术职称评定等方面，违反平等原则，侵害个体工商户或者私营企业及其从业人员合法权益的；
（三）违反自愿原则，强迫个体工商户或者私营企业加入各种行业协会、社会团体的；
（四）不履行本条例规定的其他义务的。
任一情形 · 「国家机关及其工作人员有下列情形之一的，由其所在单位的上级机关责令改正，并可根据具体情况，对责任人员给予行政处分：」
-/
def check_0ba4a75d5e8c_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0ba4a75d5e8c_30 (x1 x2 x3 x4 : Bool) :
    check_0ba4a75d5e8c_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0ba4a75d5e8c_30, and_assoc]
example : (check_0ba4a75d5e8c_30 false false false false, check_0ba4a75d5e8c_30 false false false true, check_0ba4a75d5e8c_30 true false false false) =
    (false, true, true) := by decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文
第三十三条　行政机关以外的其他单位或者组织违反法律、法规、规章的规定，向个体工商户和私营企业收费、罚款、摊派的，由县级以上人民政府或者有关部门责令其停止执行并退还已收取的款项，处违法收取款项数额三倍以上五倍以下的罚款；对责任人员处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_0ba4a75d5e8c_33 := inBand 100000 300000
theorem rule_0ba4a75d5e8c_33 (fen : Nat) :
    check_0ba4a75d5e8c_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0ba4a75d5e8c_33 99999, check_0ba4a75d5e8c_33 100000, check_0ba4a75d5e8c_33 300000, check_0ba4a75d5e8c_33 300001) =
    (false, true, true, false) := by decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文
第十九条　禁止下列影响丽江古城市容环境卫生的行为：
（一）在河道内捕鱼、洗涤物品，向河道内排放污水、倾倒垃圾、粪便，扔动物尸体等废弃物；
（二）随地吐痰、便溺；
（三）扔果皮、纸屑、烟蒂、饮料罐、香口胶渣等；
（四）在露天场所和垃圾收容器内焚烧树叶、垃圾或者其他废弃物；
（五）焚烧沥青、油毡、橡胶、塑料、皮革等产生有毒有害烟尘和恶臭气体的物质；
（六）放养家禽家畜和宠物；
（七）设置宣传促销摊点、商业广告，发放促销传单；
（八）占道经营和流动经营；
（九）未经批准在建筑物、公共设施、树木上涂写、刻画、悬挂；
（十）其他有损市容环境卫生的行为。
禁止行为 · 「禁止下列影响丽江古城市容环境卫生的行为：」
-/
def check_94c6a4fb732b_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_94c6a4fb732b_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_94c6a4fb732b_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_94c6a4fb732b_19, and_assoc]
example : (check_94c6a4fb732b_19 false false false false false false false false false false, check_94c6a4fb732b_19 false false false false false false false false false true, check_94c6a4fb732b_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文
第二十九条　违反本条例，有下列行为之一的，由丽江古城保护管理机构责令停止违法行为，限期改正或者恢复原状，有违法所得的，没收违法所得，并可以处以下罚款：
（一）未经批准，对重点保护民居擅自进行修缮改造的，处1万元以上2万元以下罚款，对保护民居擅自进行修缮改造的，处5000元以上1万元以下罚款，对一般民居和其他建（构）筑物擅自进行修缮改造的，处500元以上1000元以下罚款；
（二）未经批准，擅自开挖道路和河道的，处500元以上2000元以下罚款；
（三）擅自拆除、占用、迁移、封闭公共环境卫生设施或者损毁各类公共环境卫生设施的，依附公共环境卫生设施搭建构筑物的，直接燃烧原煤或者排烟装置未采取消烟除尘措施的，处200元以上500元以下罚款；
（四）未经授权使用丽江古城标识、标志的，处1万元以上3万元以下罚款。
任一情形 · 「违反本条例，有下列行为之一的，由丽江古城保护管理机构责令停止违法行为，限期改正或者恢复原状，有违法所得的，没收违法所得，并可以处以下罚款：」
-/
def check_94c6a4fb732b_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_94c6a4fb732b_29 (x1 x2 x3 x4 : Bool) :
    check_94c6a4fb732b_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_94c6a4fb732b_29, and_assoc]
example : (check_94c6a4fb732b_29 false false false false, check_94c6a4fb732b_29 false false false true, check_94c6a4fb732b_29 true false false false) =
    (false, true, true) := by decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文
第三十条　违反本条例第十二条第四款、第十五条、第十七条、第十九条、第二十三条、第二十四条规定的，由丽江古城保护管理机构给予警告，责令改正或者恢复原状，并可以处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_94c6a4fb732b_30 := inBand 10000 50000
theorem rule_94c6a4fb732b_30 (fen : Nat) :
    check_94c6a4fb732b_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_94c6a4fb732b_30 9999, check_94c6a4fb732b_30 10000, check_94c6a4fb732b_30 50000, check_94c6a4fb732b_30 50001) =
    (false, true, true, false) := by decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文
第三十二条　违反本条例第十六条第一款规定的，由公安消防部门按照有关法律法规予以处罚。
违反本条例第十六条第二款规定，销售烟花爆竹的，由丽江古城保护管理机构没收全部烟花爆竹和违法所得，并处500元以上1000元以下罚款；燃放烟花爆竹的，对单位处1000元以上3000元以下罚款，对个人予以警告，并可以处100元以上200元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_94c6a4fb732b_32 := inBand 50000 100000
theorem rule_94c6a4fb732b_32 (fen : Nat) :
    check_94c6a4fb732b_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_94c6a4fb732b_32 49999, check_94c6a4fb732b_32 50000, check_94c6a4fb732b_32 100000, check_94c6a4fb732b_32 100001) =
    (false, true, true, false) := by decide

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文
第五十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c42008274b45_58 := reached 20250101
theorem rule_c42008274b45_58 (d : Nat) (h : check_c42008274b45_58 d) (later : Nat) (le : d ≤ later) :
    check_c42008274b45_58 later := reached_later h le
example : ¬ check_c42008274b45_58 20241231 ∧ check_c42008274b45_58 20250101 := by
  unfold check_c42008274b45_58 reached
  decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文
第二十二条　准保护区内禁止下列行为：
（一）新建、扩建排污口；
（二）新建、改建、扩建污染环境或者水质的建设项目；
（三）擅自开垦林地、改变林地用途；
（四）生产、销售和使用国家明令禁止或者淘汰的农药及农药混合物；
（五）使用含磷洗涤用品、不可自然降解的塑料袋和一次性塑料餐具；
（六）向河道、沟渠倾倒固体废弃物，排放粪便、废液及其他超过污染物排放标准的污水、废水；
（七）在河道滩地和岸坡堆放、贮存固体废弃物和其他污染物，或者将其埋入集水区范围内的土壤中；
（八）移动或者破坏界桩、界碑；
（九）新建经营性的陵园、公墓。
禁止行为 · 「准保护区内禁止下列行为：」
-/
def check_59a511bca632_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_59a511bca632_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_59a511bca632_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_59a511bca632_22, and_assoc]
example : (check_59a511bca632_22 false false false false false false false false false, check_59a511bca632_22 false false false false false false false false true, check_59a511bca632_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文
第二十三条　除准保护区禁止的行为外，二级保护区内还禁止下列行为：
（一）直接排放或者利用溶洞、渗井、渗坑、裂隙、坑塘排放、倾倒含有毒有害物质的废水、废渣；
（二）挖砂、采石、取土、采矿；
（三）盗伐、滥伐林木和采种、采脂等破坏林业资源的行为；
（四）规模化畜禽养殖、设置屠宰场；
（五）设置储存有害化学物品的仓库或者堆栈；
（六）运输剧毒和危险物品。
禁止行为 · 「除准保护区禁止的行为外，二级保护区内还禁止下列行为：」
-/
def check_59a511bca632_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_59a511bca632_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_59a511bca632_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_59a511bca632_23, and_assoc]
example : (check_59a511bca632_23 false false false false false false, check_59a511bca632_23 false false false false false true, check_59a511bca632_23 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文
第二十四条　除二级保护区和准保护区禁止的行为外，一级保护区内还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）围堰、网箱、围网养殖或者暂养水生生物；
（三）捕鱼、毒鱼、炸鱼、电鱼、钓鱼，捕猎水生动物和其他水禽；
（四）围填水库造田、造地等侵占水体或者缩小水面的行为；
（五）在水域进行水上训练、影视拍摄以及其他文化、体育、娱乐活动；
（六）损毁枢纽工程、堤防、护岸、堤坝、桥闸、泵站、码头、水利、水文、航标、航道、渔标、科研、气象、测量、环境监测、防护网等设施设备；
（七）设置商业、饮食等服务网点或者临时搭棚、摆摊、设点经营；
（八）擅自采捞对净化水质有益的水草和其他水生植物；
（九）旅游、露营、野炊、游泳；
（十）在水库及河道内洗刷生产、生活用具以及其他污染水域的物品；
（十一）其他污染水体水质的行为。
禁止行为 · 「除二级保护区和准保护区禁止的行为外，一级保护区内还禁止下列行为：」
-/
def check_59a511bca632_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_59a511bca632_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_59a511bca632_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_59a511bca632_24, and_assoc]
example : (check_59a511bca632_24 false false false false false false false false false false false, check_59a511bca632_24 false false false false false false false false false false true, check_59a511bca632_24 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文
第三十六条　个人违反本条例第二十四条第七、八、九、十项规定的，由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构责令改正，拒不改正的，处200元以上500元以下罚款；组织进行条例第二十四条第七、八、九、十项活动或者其他可能污染饮用水水体的活动的，按照有关法律、法规的规定处罚。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_59a511bca632_36 := inBand 20000 50000
theorem rule_59a511bca632_36 (fen : Nat) :
    check_59a511bca632_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_59a511bca632_36 19999, check_59a511bca632_36 20000, check_59a511bca632_36 50000, check_59a511bca632_36 50001) =
    (false, true, true, false) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第十三条　对实施先行登记保存或者扣押的产品，应当在七日内作出结论。因办案需要延长先行登记保存或者扣押期限的，应当在期满前向上一级技术监督管理部门申请批准，并通知当事人。延长期限一般不得超过三十日。因案情复杂需要再延长期限的，应当报省技术监督管理部门审批。
日数余量 · 「七日内」
-/
def check_a038fca6cae9_13 := remaining .day 7
theorem rule_a038fca6cae9_13 (used : Nat) :
    (∃ r : Int, check_a038fca6cae9_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a038fca6cae9_13 .day 6, check_a038fca6cae9_13 .day 7, check_a038fca6cae9_13 .day 8, check_a038fca6cae9_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第十八条　被检方对检验结果有异议的，可以在收到检验结果通知之日起十五日内，向承检单位申请复检；也可以向下达检验任务的技术监督管理部门申请复检，由其重新指定的产品质量检验机构复检，复检结论为终局结论。
日数余量 · 「十五日内」
-/
def check_a038fca6cae9_18 := remaining .day 15
theorem rule_a038fca6cae9_18 (used : Nat) :
    (∃ r : Int, check_a038fca6cae9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a038fca6cae9_18 .day 14, check_a038fca6cae9_18 .day 15, check_a038fca6cae9_18 .day 16, check_a038fca6cae9_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文
第六条　设立为人才与用人单位提供服务的中介组织，必须具备下列条件：
（一）有与国家有关法律、法规相符合的章程和工作制度；
（二）有固定的工作场所和必需的资金及设备；
（三）有熟悉人事管理法规、政策并具有与开展业务相适应的文化程度的专职人员，其主要管理人员应当具有大专以上文化程度。
全部条件 · 「设立为人才与用人单位提供服务的中介组织，必须具备下列条件：」
-/
def check_0f5246af47fb_6 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0f5246af47fb_6 (x1 x2 x3 : Bool) :
    check_0f5246af47fb_6 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0f5246af47fb_6, and_assoc]
example : (check_0f5246af47fb_6 true true true, check_0f5246af47fb_6 true true false, check_0f5246af47fb_6 false true true) =
    (true, false, false) := by decide

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文
第二十二条　违反本条例，有下列行为之一的单位和个人，由当地人事行政部门会同市场监督管理、物价等部门给予警告、责令停办或者限期改正，没收违法所得，可以并处二千元以上二万元以下罚款：
（一）未经批准，擅自设立人才中介组织的；
（二）违反法律、法规的规定，阻挠人才合理流动的；
（三）侵害流动人员依法享有的社会保险权益的；
（四）流动人员泄露国家秘密和商业秘密，侵害原所在单位合法权益的；
（五）提供虚假证件或者有其他欺诈行为的。
任一情形 · 「违反本条例，有下列行为之一的单位和个人，由当地人事行政部门会同市场监督管理、物价等部门给予警告、责令停办或者限期改正，没收违法所得，可以并处二千元以上二万元以下罚款：」
-/
def check_0f5246af47fb_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0f5246af47fb_22 (x1 x2 x3 x4 x5 : Bool) :
    check_0f5246af47fb_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0f5246af47fb_22, and_assoc]
example : (check_0f5246af47fb_22 false false false false false, check_0f5246af47fb_22 false false false false true, check_0f5246af47fb_22 true false false false false) =
    (false, true, true) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第五十三条　常务委员会对报请批准的设区的市、自治州的地方性法规，应当对其合法性进行审查，没有下列情形之一的，应当在4个月内作出决议，予以批准：
（一）违反宪法、法律、行政法规和本省的地方性法规的具体规定或者基本原则的；
（二）超越立法权限的；
（三）违背法定程序的。
任一情形 · 「常务委员会对报请批准的设区的市、自治州的地方性法规，应当对其合法性进行审查，没有下列情形之一的，应当在4个月内作出决议，予以批准：」
-/
def check_97c3cc85b930_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_97c3cc85b930_53 (x1 x2 x3 : Bool) :
    check_97c3cc85b930_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_97c3cc85b930_53, and_assoc]
example : (check_97c3cc85b930_53 false false false, check_97c3cc85b930_53 false false true, check_97c3cc85b930_53 true false false) =
    (false, true, true) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文
第二十一条　企业单方面解除职工劳动合同时，应当事先将理由书面通知企业工会。企业工会认为企业违反法律、法规或者劳动合同的，可以要求企业纠正，企业应当研究工会意见，并在收到工会意见之日起10个工作日内将处理结果书面通知工会。
工作日数余量 · 「10个工作日内」
-/
def check_7f8c9d6542a0_21 := remaining .workday 10
theorem rule_7f8c9d6542a0_21 (used : Nat) :
    (∃ r : Int, check_7f8c9d6542a0_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7f8c9d6542a0_21 .workday 9, check_7f8c9d6542a0_21 .workday 10, check_7f8c9d6542a0_21 .workday 11, check_7f8c9d6542a0_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文
第二十二条　企业工会有权对企业执行劳动保障法律、法规，履行劳动合同、集体合同的情况进行监督。
企业工会对企业违反劳动保障法律、法规，侵犯职工权益的行为，应当要求企业改正；企业应当在工会提出改正要求后5个工作日内做出书面答复；企业拒不改正又不按期答复的，企业工会可以向上级工会报告，由上级工会提请人力资源和社会保障行政部门依法处理，或者支持、帮助职工依法申请仲裁、提起诉讼。
工作日数余量 · 「5个工作日内」
-/
def check_7f8c9d6542a0_22 := remaining .workday 5
theorem rule_7f8c9d6542a0_22 (used : Nat) :
    (∃ r : Int, check_7f8c9d6542a0_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7f8c9d6542a0_22 .workday 4, check_7f8c9d6542a0_22 .workday 5, check_7f8c9d6542a0_22 .workday 6, check_7f8c9d6542a0_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文
第三十六条　企业有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令改正；拒不改正的，处2000元以上2万元以下罚款；造成严重后果的，依法追究责任:
（一）以胁迫、利诱、欺骗手段阻碍职工加入工会的；
（二）无正当理由解除企业工会筹建发起人劳动关系或者调整其工作岗位、降低工资待遇的；
（三）企业法定代表人、主要负责人拒绝与上级工会就建立企业工会进行协商的。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_7f8c9d6542a0_36 := inBand 200000 2000000
theorem rule_7f8c9d6542a0_36 (fen : Nat) :
    check_7f8c9d6542a0_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7f8c9d6542a0_36 199999, check_7f8c9d6542a0_36 200000, check_7f8c9d6542a0_36 2000000, check_7f8c9d6542a0_36 2000001) =
    (false, true, true, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第二十一条　企业方与职工方均有权提出工资集体协商要求，提出方应当向对方发出协商要约书，提出协商的主要内容、时间等。对方应当在收到要约书之日起20日内予以书面答复，并在答复后10个工作日内进行协商。
本企业五分之一以上的职工提出工资集体协商要求的，企业工会或者上级工会应当向企业方发出协商要约书。
日数余量 · 「20日内」
-/
def check_0cffaca70271_21 := remaining .day 20
theorem rule_0cffaca70271_21 (used : Nat) :
    (∃ r : Int, check_0cffaca70271_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_0cffaca70271_21 .day 19, check_0cffaca70271_21 .day 20, check_0cffaca70271_21 .day 21, check_0cffaca70271_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第二十六条　企业方应当在工资专项集体合同签订后10个工作日内，将工资专项集体合同文本报送人力资源和社会保障行政部门。
人力资源和社会保障行政部门收到工资专项集体合同文本后，15日内未提出异议的，工资专项集体合同即行生效；提出修改意见的，应当告知企业重新协商或者修改完善。企业方和职工方应当针对修改意见重新协商或者修改完善，并重新报送人力资源和社会保障行政部门。
工作日数余量 · 「10个工作日内」
-/
def check_0cffaca70271_26 := remaining .workday 10
theorem rule_0cffaca70271_26 (used : Nat) :
    (∃ r : Int, check_0cffaca70271_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0cffaca70271_26 .workday 9, check_0cffaca70271_26 .workday 10, check_0cffaca70271_26 .workday 11, check_0cffaca70271_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第三十五条　工资集体协商过程中发生争议，自首次协商会议之日起30日内未达成一致意见的，协商双方中的任何一方可以申请人力资源和社会保障行政部门协调处理。人力资源和社会保障行政部门应当及时协调处理或者组织同级工会和企业代表组织共同协调处理，并向企业出具协调处理建议书。
日数余量 · 「自首次协商会议之日起30日内」
-/
def check_0cffaca70271_35 := remaining .day 30
theorem rule_0cffaca70271_35 (used : Nat) :
    (∃ r : Int, check_0cffaca70271_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0cffaca70271_35 .day 29, check_0cffaca70271_35 .day 30, check_0cffaca70271_35 .day 31, check_0cffaca70271_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第三十七条　地方总工会或者产业工会对企业违反本条例规定的行为，可以发出工会劳动法律监督意见书，要求企业予以改正，企业应当在15日内改正并作出书面答复；逾期不改正的，地方总工会或者产业工会可以向人力资源和社会保障行政部门提出工会劳动法律监督建议书。
日数余量 · 「15日内」
-/
def check_0cffaca70271_37 := remaining .day 15
theorem rule_0cffaca70271_37 (used : Nat) :
    (∃ r : Int, check_0cffaca70271_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0cffaca70271_37 .day 14, check_0cffaca70271_37 .day 15, check_0cffaca70271_37 .day 16, check_0cffaca70271_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第三十九条　企业违反本条例规定，有下列情形之一的，由人力资源和社会保障行政部门责令改正，并处5000元以上2万元以下罚款；引发群体性事件，造成严重后果的，由有关部门依法追究相关责任人责任:
（一）职工方或者上级工会提出协商要求后，拒绝开展工资集体协商或者拖延答复的；
（二）不提供与工资集体协商有关信息资料或者提供虚假信息资料的；
（三）不向协商代表提供开展工资集体协商所必需的工作条件和工作时间的；
（四）不履行工资专项集体合同的。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0cffaca70271_39 := inBand 500000 2000000
theorem rule_0cffaca70271_39 (fen : Nat) :
    check_0cffaca70271_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0cffaca70271_39 499999, check_0cffaca70271_39 500000, check_0cffaca70271_39 2000000, check_0cffaca70271_39 2000001) =
    (false, true, true, false) := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第五十二条　行业协会商会应当加强行业自律，反映行业诉求，化解行业纠纷，维护会员合法权益。行业协会商会及其工作人员不得有下列行为：
（一）非法向市场主体收费或者强制要求市场主体捐赠、赞助等变相收费；
（二）没有法律、法规依据，强制或者变相强制市场主体参加评比、认证等活动；
（三）组织市场主体达成垄断协议，排除或者限制竞争。
禁止行为 · 「行业协会商会及其工作人员不得有下列行为：」
-/
def check_dbcf27b4b922_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dbcf27b4b922_52 (x1 x2 x3 : Bool) :
    check_dbcf27b4b922_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dbcf27b4b922_52, and_assoc]
example : (check_dbcf27b4b922_52 false false false, check_dbcf27b4b922_52 false false true, check_dbcf27b4b922_52 true false false) =
    (false, true, true) := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第六十九条　供水、供电、供气等公用企事业单位有下列情形之一的，由有关部门责令改正，依法追究法律责任：
（一）不向社会公开服务范围、服务标准、资费标准、服务流程、办理时限等信息的；
（二）在材料齐全的情况下，办理报装超过期限的；
（三）强迫市场主体接受不合理的服务条件的；
（四）向市场主体收取不合理费用的。
任一情形 · 「供水、供电、供气等公用企事业单位有下列情形之一的，由有关部门责令改正，依法追究法律责任：」
-/
def check_dbcf27b4b922_69 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dbcf27b4b922_69 (x1 x2 x3 x4 : Bool) :
    check_dbcf27b4b922_69 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dbcf27b4b922_69, and_assoc]
example : (check_dbcf27b4b922_69 false false false false, check_dbcf27b4b922_69 false false false true, check_dbcf27b4b922_69 true false false false) =
    (false, true, true) := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第七十条　行业协会商会有下列情形之一的，由有关部门责令改正，依法追究法律责任：
（一）强制或者变相强制市场主体入会、退会的；
（二）非法向市场主体收费或者强制要求市场主体捐赠、赞助等变相收费的；
（三）没有法律、法规依据，强制或者变相强制市场主体参加评比、认证等活动的；
（四）组织市场主体达成垄断协议，排除或者限制竞争的。
任一情形 · 「行业协会商会有下列情形之一的，由有关部门责令改正，依法追究法律责任：」
-/
def check_dbcf27b4b922_70 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dbcf27b4b922_70 (x1 x2 x3 x4 : Bool) :
    check_dbcf27b4b922_70 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dbcf27b4b922_70, and_assoc]
example : (check_dbcf27b4b922_70 false false false false, check_dbcf27b4b922_70 false false false true, check_dbcf27b4b922_70 true false false false) =
    (false, true, true) := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第七十二条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_dbcf27b4b922_72 := reached 20221201
theorem rule_dbcf27b4b922_72 (d : Nat) (h : check_dbcf27b4b922_72 d) (later : Nat) (le : d ≤ later) :
    check_dbcf27b4b922_72 later := reached_later h le
example : ¬ check_dbcf27b4b922_72 20221130 ∧ check_dbcf27b4b922_72 20221201 := by
  unfold check_dbcf27b4b922_72 reached
  decide

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文
第十九条　违反本条例第十五条规定，擅自改变体育设施使用性质的，由县级以上体育行政部门会同土地管理部门和建设规划部门责令限期改正；逾期不改正的，体育行政部门可以对单位负责人和直接责任人处以500元以上5000元以下的罚款，并由其上级机关或者所在单位给予行政处分。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_700b1c6fe47b_19 := inBand 50000 500000
theorem rule_700b1c6fe47b_19 (fen : Nat) :
    check_700b1c6fe47b_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_700b1c6fe47b_19 49999, check_700b1c6fe47b_19 50000, check_700b1c6fe47b_19 500000, check_700b1c6fe47b_19 500001) =
    (false, true, true, false) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第十七条　供电企业应当按时、准确抄表。容量315千伏安及以上的用户，供电企业可以每月分三次抄表，在抄表后5日内结清电费。
供电企业对用户可以预收电费，但不得超过用户一个月预计用电量的电费。
日数余量 · 「5日内」
-/
def check_84dfb87b5f1a_17 := remaining .day 5
theorem rule_84dfb87b5f1a_17 (used : Nat) :
    (∃ r : Int, check_84dfb87b5f1a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_84dfb87b5f1a_17 .day 4, check_84dfb87b5f1a_17 .day 5, check_84dfb87b5f1a_17 .day 6, check_84dfb87b5f1a_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第十九条　有下列情形之一的，供电企业有权对用户的生产经营用电中止供电：
（一）用户逾期未交清电费，自逾期之日起15日仍未交清的；
（二）受电装置经有资质的单位检验不合格，在电力行政主管部门规定期限内仍未达到要求的；
（三）生产经营用户不在供电企业规定期限内退出私增用电容量设备或者补办增容手续的；
（四）擅自向外转供电的。
供电企业中止供电的，应当提前7日将中止供电通知书送达，并在中止供电前30分钟将停电时间再次通知用户。中止供电可能会导致人身伤亡或者财产重大损失的，须报电力行政主管部门批准；电力行政主管部门应当自接到报送之日起7日内给予答复。
引起中止供电的原因消除后，供电企业应当及时恢复供电。
用户对中止供电有异议的，可以向电力行政主管部门投诉；电力行政主管部门应当依法处理，并向用户通报处理结果。
日数余量 · 「自接到报送之日起7日内」
-/
def check_84dfb87b5f1a_19 := remaining .day 7
theorem rule_84dfb87b5f1a_19 (used : Nat) :
    (∃ r : Int, check_84dfb87b5f1a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_84dfb87b5f1a_19 .day 6, check_84dfb87b5f1a_19 .day 7, check_84dfb87b5f1a_19 .day 8, check_84dfb87b5f1a_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第二十一条　供电企业用电检查人员实施现场检查时，用电检查人员不得少于两人，并应当向被检查的用户出示用电检查证件。现场检查结束后，用电检查人员应当向用户出具《用电检查结果通知书》。用户应当为用电检查人员依法履行职责提供方便。
用户有权拒绝未出示用电检查证件的用电检查人员的检查，并可以向供电企业投诉；供电企业应当自接到投诉之日起5日内处理，并将处理情况告知用户。
日数余量 · 「自接到投诉之日起5日内」
-/
def check_84dfb87b5f1a_21 := remaining .day 5
theorem rule_84dfb87b5f1a_21 (used : Nat) :
    (∃ r : Int, check_84dfb87b5f1a_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_84dfb87b5f1a_21 .day 4, check_84dfb87b5f1a_21 .day 5, check_84dfb87b5f1a_21 .day 6, check_84dfb87b5f1a_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第二十九条　用户对计量装置的记录、电价和电费收取有异议的，可以向供电企业查询，供电企业应当自查询之日起5日内答复。
对于用户的查询，供电企业逾期不答复或者不处理的，用户可以直接向电力行政主管部门或者价格行政主管部门、质量技术监督部门投诉，也可以向人民法院起诉。受理投诉的有关行政部门应当自接到投诉之日起7日内依法处理，并将处理结果告知用户。
日数余量 · 「自查询之日起5日内」
-/
def check_84dfb87b5f1a_29 := remaining .day 5
theorem rule_84dfb87b5f1a_29 (used : Nat) :
    (∃ r : Int, check_84dfb87b5f1a_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_84dfb87b5f1a_29 .day 4, check_84dfb87b5f1a_29 .day 5, check_84dfb87b5f1a_29 .day 6, check_84dfb87b5f1a_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第三十九条　在供用电设施上发生的人身损害和财产损失有下列情形之一的，产权人不承担民事责任：
（一）不可抗力；
（二）受害人以触电方式自杀、自残；
（三）受害人盗窃电能，盗窃、破坏供用电设施或者因其他违法行为而引起触电事故；
（四）受害人或者第三人从事法律、法规所禁止的行为。
任一情形 · 「在供用电设施上发生的人身损害和财产损失有下列情形之一的，产权人不承担民事责任：」
-/
def check_84dfb87b5f1a_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_84dfb87b5f1a_39 (x1 x2 x3 x4 : Bool) :
    check_84dfb87b5f1a_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_84dfb87b5f1a_39, and_assoc]
example : (check_84dfb87b5f1a_39 false false false false, check_84dfb87b5f1a_39 false false false true, check_84dfb87b5f1a_39 true false false false) =
    (false, true, true) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第四十一条　违反本条例第六条规定，用户妨碍供电企业通过其设施向其他用户供电的，由电力行政主管部门责令改正，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_84dfb87b5f1a_41 := inBand 1000000 10000000
theorem rule_84dfb87b5f1a_41 (fen : Nat) :
    check_84dfb87b5f1a_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_84dfb87b5f1a_41 999999, check_84dfb87b5f1a_41 1000000, check_84dfb87b5f1a_41 10000000, check_84dfb87b5f1a_41 10000001) =
    (false, true, true, false) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第四十五条　违反本条例第二十三条第三款规定的，由电力行政主管部门责令改正，并处一万元以上十万元以下的罚款；给用户造成损失的，供电企业应当依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_84dfb87b5f1a_45 := inBand 1000000 10000000
theorem rule_84dfb87b5f1a_45 (fen : Nat) :
    check_84dfb87b5f1a_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_84dfb87b5f1a_45 999999, check_84dfb87b5f1a_45 1000000, check_84dfb87b5f1a_45 10000000, check_84dfb87b5f1a_45 10000001) =
    (false, true, true, false) := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文
第三十九条　违反本条例第十三条第一款规定，项目完成后未经竣工验收或者验收不合格即投入使用的，由县级以上人民政府信息化主管部门责令改正，处1万元以上10万元以下罚款；造成重大损失的，由上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_e153af2ce67c_39 := inBand 1000000 10000000
theorem rule_e153af2ce67c_39 (fen : Nat) :
    check_e153af2ce67c_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e153af2ce67c_39 999999, check_e153af2ce67c_39 1000000, check_e153af2ce67c_39 10000000, check_e153af2ce67c_39 10000001) =
    (false, true, true, false) := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文
第四十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_3da02191aee0_43 := reached 20260901
theorem rule_3da02191aee0_43 (d : Nat) (h : check_3da02191aee0_43 d) (later : Nat) (le : d ≤ later) :
    check_3da02191aee0_43 later := reached_later h le
example : ¬ check_3da02191aee0_43 20260831 ∧ check_3da02191aee0_43 20260901 := by
  unfold check_3da02191aee0_43 reached
  decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文
第十五条　有下列情形之一的，不得招聘为警务辅助人员：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）受过司法拘留、行政拘留的；
（三）因卖淫、嫖娼、赌博、吸毒等受过治安管理处罚的；
（四）被开除公职、开除军籍，因严重违纪违规被辞退或者解聘的；
（五）被依法列为失信联合惩戒对象的；
（六）参加非法组织、邪教组织或者从事其他危害国家安全活动的；
（七）法律、法规和国家有关规定不得从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为警务辅助人员：」
-/
def check_78a7762085a8_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_78a7762085a8_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_78a7762085a8_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_78a7762085a8_15, and_assoc]
example : (check_78a7762085a8_15 false false false false false false false, check_78a7762085a8_15 false false false false false false true, check_78a7762085a8_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文
第二十四条　警务辅助人员不得有下列行为：
（一）散布有损宪法权威、中国共产党和国家声誉的言论，组织或者参加非法集会、游行、示威等活动；
（二）泄露国家秘密、警务工作秘密或者因履行职责知悉的商业秘密、个人隐私和信息；
（三）组织或者参加非法组织；
（四）参与或者支持色情、吸毒、赌博、迷信等活动；
（五）侮辱、体罚、虐待犯罪嫌疑人、违法人员；
（六）违反有关规定参与禁止的网络传播行为或者网络活动；
（七）利用工作之便为自己或者他人谋取私利；
（八）从事或者参与与履行职责相关的营利性活动；
（九）拒不履行或者不正确履行职责；
（十）其他违法违纪行为。
禁止行为 · 「警务辅助人员不得有下列行为：」
-/
def check_78a7762085a8_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_78a7762085a8_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_78a7762085a8_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_78a7762085a8_24, and_assoc]
example : (check_78a7762085a8_24 false false false false false false false false false false, check_78a7762085a8_24 false false false false false false false false false true, check_78a7762085a8_24 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文
第四十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_78a7762085a8_45 := reached 20240701
theorem rule_78a7762085a8_45 (d : Nat) (h : check_78a7762085a8_45 d) (later : Nat) (le : d ≤ later) :
    check_78a7762085a8_45 later := reached_later h le
example : ¬ check_78a7762085a8_45 20240630 ∧ check_78a7762085a8_45 20240701 := by
  unfold check_78a7762085a8_45 reached
  decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第十六条　公路、公路用地范围内禁止下列行为：
（一）打场晒粮、种植作物、放养牲畜；
（二）摆摊设点、堆放物品、排放污水、倾倒废弃物；
（三）挖沟引水、堵塞、损坏公路排水设施；
（四）采石采矿、挖砂取土、爆破作业；
（五）破坏、损坏、涂改或者擅自移动公路标志、标线、标桩、护栏和其他公路附属设施；
（六）擅自搭建建筑物、构筑物和其他设施；
（七）运输车辆载物拖地行驶或者泄漏、抛撒物品损害、污染公路及其附属设施；
（八）其他影响公路畅通或者损害公路的行为。
禁止行为 · 「公路、公路用地范围内禁止下列行为：」
-/
def check_cf49fd4f3a54_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cf49fd4f3a54_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cf49fd4f3a54_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cf49fd4f3a54_16, and_assoc]
example : (check_cf49fd4f3a54_16 false false false false false false false false, check_cf49fd4f3a54_16 false false false false false false false true, check_cf49fd4f3a54_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第三十七条　违反本条例第十六条规定的，由公路路政管理机构责令停止违法行为，并按照下列规定进行处罚：
（一）违反第一项至第三项规定情节较轻的，予以警告；情节较重的，处300元以上1000元以下的罚款；造成公路路产损坏、污染或者影响公路畅通的，处1000元以上5000元以下的罚款；
（二）违反第四项至第六项规定的，处2000元以上1万元以下的罚款；可能危及公路安全的，处1万元以上3万元以下的罚款；
（三）违反第七项、第八项规定情节较轻的，予以警告；情节较重的，处1000元以上2000元以下的罚款；造成公路路产损坏、污染或者影响公路畅通的，处2000元以上5000元以下的罚款。
罚款区间 · 「300元以上1000元以下的罚款」
-/
def check_cf49fd4f3a54_37 := inBand 30000 100000
theorem rule_cf49fd4f3a54_37 (fen : Nat) :
    check_cf49fd4f3a54_37 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_cf49fd4f3a54_37 29999, check_cf49fd4f3a54_37 30000, check_cf49fd4f3a54_37 100000, check_cf49fd4f3a54_37 100001) =
    (false, true, true, false) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第三十八条　违反本条例第十七条规定情节较轻的，由公路路政管理机构责令改正，可以处500元以上2000元以下的罚款；情节较重的，处2000元以上5000元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_cf49fd4f3a54_38 := inBand 50000 200000
theorem rule_cf49fd4f3a54_38 (fen : Nat) :
    check_cf49fd4f3a54_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cf49fd4f3a54_38 49999, check_cf49fd4f3a54_38 50000, check_cf49fd4f3a54_38 200000, check_cf49fd4f3a54_38 200001) =
    (false, true, true, false) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第三十九条　违反本条例第十九条规定的，由公路路政管理机构责令改正，予以警告；拒不改正的，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_cf49fd4f3a54_39 := inBand 1000000 3000000
theorem rule_cf49fd4f3a54_39 (fen : Nat) :
    check_cf49fd4f3a54_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cf49fd4f3a54_39 999999, check_cf49fd4f3a54_39 1000000, check_cf49fd4f3a54_39 3000000, check_cf49fd4f3a54_39 3000001) =
    (false, true, true, false) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第四十条　违反本条例第二十三条规定未向公路路政管理机构报告的，由公路路政管理机构处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_cf49fd4f3a54_40 := inBand 20000 100000
theorem rule_cf49fd4f3a54_40 (fen : Nat) :
    check_cf49fd4f3a54_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cf49fd4f3a54_40 19999, check_cf49fd4f3a54_40 20000, check_cf49fd4f3a54_40 100000, check_cf49fd4f3a54_40 100001) =
    (false, true, true, false) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第四十一条　违反本条例第三十二条规定的，由公路路政管理机构责令改正，处2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_cf49fd4f3a54_41 := inBand 200000 1000000
theorem rule_cf49fd4f3a54_41 (fen : Nat) :
    check_cf49fd4f3a54_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cf49fd4f3a54_41 199999, check_cf49fd4f3a54_41 200000, check_cf49fd4f3a54_41 1000000, check_cf49fd4f3a54_41 1000001) =
    (false, true, true, false) := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文
第二十四条　有违反本条例第六条、第十条、第十七条（一）至（四）项规定的行为之一的，由县级农机监理机构给予警告，可以并处50元以上，500元以下罚款。
罚款区间 · 「50元以上，500元以下罚款」
-/
def check_20cb3e65ad13_24 := inBand 5000 50000
theorem rule_20cb3e65ad13_24 (fen : Nat) :
    check_20cb3e65ad13_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_20cb3e65ad13_24 4999, check_20cb3e65ad13_24 5000, check_20cb3e65ad13_24 50000, check_20cb3e65ad13_24 50001) =
    (false, true, true, false) := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文
第二十五条　有违反本条例第七条、第八条、第十一条第一款、第十二条、第十四条、第二十条第一款规定的行为之一的，由县级农机监理机构给予警告，可以并处100元以上1000元以下的罚款。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def check_20cb3e65ad13_25 := inBand 10000 100000
theorem rule_20cb3e65ad13_25 (fen : Nat) :
    check_20cb3e65ad13_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_20cb3e65ad13_25 9999, check_20cb3e65ad13_25 10000, check_20cb3e65ad13_25 100000, check_20cb3e65ad13_25 100001) =
    (false, true, true, false) := by decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文
第三十条　违反本条例第二十三条、第二十四条规定，有下列情形之一的，由县级农业机械安全监理机构给予警告，并处100元以上1000元以下的罚款。
（一）无证驾驶、操作农业机械的；
（二）不按规定办理农业机械产权变更、过户手续的；
（三）未参加定期检审从事作业的；
（四）转让已达到报废标准农业机械的。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def check_98bcad48424e_30 := inBand 10000 100000
theorem rule_98bcad48424e_30 (fen : Nat) :
    check_98bcad48424e_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_98bcad48424e_30 9999, check_98bcad48424e_30 10000, check_98bcad48424e_30 100000, check_98bcad48424e_30 100001) =
    (false, true, true, false) := by decide

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文
第二十条　违反本条例规定，有下列行为之一的，由县级以上农业行政主管部门予以处罚：
（一）在农田和农用水源附近弃置、堆放固体废弃物的，或者未经农业行政主管部门同意，在农田以外的农业用地弃置、堆放固体废弃物的，责令限期清除，逾期不清除的，由农业行政主管部门组织清除，费用由责任者承担；造成农业环境污染的，可以处被污染农田或者其他农业用地每平方米10元以下的罚款；
（二）向农业生产者提供不符合国家有关标准的农药、肥料或者作为肥料的城镇垃圾、污泥的，处以警告或者300元以上30000元以下的罚款；
（三）使用不易分解的塑料薄膜后不回收残膜造成农业用地污染的，责令限期回收，逾期不回收的，处以警告或者每亩2元以上20元以下的罚款；
（四）违反国家有关规定使用农药的，责令改正，再次违反的，处以警告或者50元以上500元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上农业行政主管部门予以处罚：」
-/
def check_5daa6db1bd0f_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5daa6db1bd0f_20 (x1 x2 x3 x4 : Bool) :
    check_5daa6db1bd0f_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5daa6db1bd0f_20, and_assoc]
example : (check_5daa6db1bd0f_20 false false false false, check_5daa6db1bd0f_20 false false false true, check_5daa6db1bd0f_20 true false false false) =
    (false, true, true) := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文
第十二条　农作物种质资源保护区、种质资源保护地内禁止下列行为：
（一）私自采集或者采伐种质资源；
（二）狩猎、放牧、开垦、烧荒、采矿；
（三）倾倒废弃物、排放污水和有毒有害物质；
（四）擅自引进外来物种；
（五）其他危害农作物种质资源的行为。
禁止行为 · 「农作物种质资源保护区、种质资源保护地内禁止下列行为：」
-/
def check_013ccef456ad_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_013ccef456ad_12 (x1 x2 x3 x4 x5 : Bool) :
    check_013ccef456ad_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_013ccef456ad_12, and_assoc]
example : (check_013ccef456ad_12 false false false false false, check_013ccef456ad_12 false false false false true, check_013ccef456ad_12 true false false false false) =
    (false, true, true) := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文
第四十二条　违反本条例第十条规定，侵占、破坏农作物种质资源，私自采集或者采伐国家重点保护的农作物天然种质资源的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收种质资源和违法所得，并处5000元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_013ccef456ad_42 := inBand 500000 5000000
theorem rule_013ccef456ad_42 (fen : Nat) :
    check_013ccef456ad_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_013ccef456ad_42 499999, check_013ccef456ad_42 500000, check_013ccef456ad_42 5000000, check_013ccef456ad_42 5000001) =
    (false, true, true, false) := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文
第四十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_013ccef456ad_46 := reached 20260501
theorem rule_013ccef456ad_46 (d : Nat) (h : check_013ccef456ad_46 d) (later : Nat) (le : d ≤ later) :
    check_013ccef456ad_46 later := reached_later h le
example : ¬ check_013ccef456ad_46 20260430 ∧ check_013ccef456ad_46 20260501 := by
  unfold check_013ccef456ad_46 reached
  decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文
第三十六条　农村公路及其用地范围内禁止下列行为：
（一）摆摊设点、堆放物品、打场晒粮、倾倒垃圾、焚烧物品、放养牲畜；
（二）设置障碍、挖沟引水、种植作物；
（三）利用公路边沟排放污物、堵塞边沟；
（四）采石、取土、采空作业；
（五）其他损坏、污染农村公路和影响农村公路畅通的行为。
禁止行为 · 「农村公路及其用地范围内禁止下列行为：」
-/
def check_d68e3d3cfcfe_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d68e3d3cfcfe_36 (x1 x2 x3 x4 x5 : Bool) :
    check_d68e3d3cfcfe_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d68e3d3cfcfe_36, and_assoc]
example : (check_d68e3d3cfcfe_36 false false false false false, check_d68e3d3cfcfe_36 false false false false true, check_d68e3d3cfcfe_36 true false false false false) =
    (false, true, true) := by decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文
第三十一条　国家机关、事业单位、人民团体、国有或者国有控股企业和国家工作人员违反本条例规定有下列行为之一的，依照有关规定给予问责或者依法给予处分：
（一）弄虚作假造成贫困识别、退出严重失实的；
（二）未在规定时限内完成脱贫攻坚任务的；
（三）不按照规定落实扶贫优惠政策或者待遇的；
（四）阻碍贫困县统筹整合使用财政涉农资金的；
（五）其他不履行或者不正确履行扶贫工作职责的。
任一情形 · 「国家机关、事业单位、人民团体、国有或者国有控股企业和国家工作人员违反本条例规定有下列行为之一的，依照有关规定给予问责或者依法给予处分：」
-/
def check_ec6f9c60497f_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ec6f9c60497f_31 (x1 x2 x3 x4 x5 : Bool) :
    check_ec6f9c60497f_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ec6f9c60497f_31, and_assoc]
example : (check_ec6f9c60497f_31 false false false false false, check_ec6f9c60497f_31 false false false false true, check_ec6f9c60497f_31 true false false false false) =
    (false, true, true) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第二十二条　设立出版物印刷企业和中型以上包装装潢印刷企业，必须经省新闻出版行政部门审批；小型包装装潢印刷企业、其他印刷品印刷企业，由地（州、市）负责新闻出版工作的行政部门审批，并报省新闻出版行政部门登记备案。专营复印、影印、打印等经营活动的单位和个人，由县（市、区）级负责新闻出版工作的行政部门审批，报地（州、市）负责新闻出版工作的行政部门备案。
审批部门应当自收到申请书之日起九十日内作出批准或者不批准的决定，不批准的应当说明理由。
设立音像制品、电子出版物复制单位的，按照国家有关规定办理。
日数余量 · 「自收到申请书之日起九十日内」
-/
def check_2599469c35d0_22 := remaining .day 90
theorem rule_2599469c35d0_22 (used : Nat) :
    (∃ r : Int, check_2599469c35d0_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_2599469c35d0_22 .day 89, check_2599469c35d0_22 .day 90, check_2599469c35d0_22 .day 91, check_2599469c35d0_22 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第二十八条　申请从事报纸、期刊、图书、电子出版物批发业务的经营单位，必须经省新闻出版行政部门批准。
申请从事报纸、期刊、图书、电子出版物零售业务的单位和个人，应当经所在地的县（市、区）负责新闻出版工作的行政部门审批，并报州、市负责新闻出版工作的行政部门备案。从事出版物出租业务的单位和个人，应当报所在地的县（市、区）负责新闻出版工作的行政部门备案。
审批部门应当自收到申请书之日起60日内作出批准或者不批准的决定，不批准的应当说明理由。
日数余量 · 「自收到申请书之日起60日内」
-/
def check_2599469c35d0_28 := remaining .day 60
theorem rule_2599469c35d0_28 (used : Nat) :
    (∃ r : Int, check_2599469c35d0_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_2599469c35d0_28 .day 59, check_2599469c35d0_28 .day 60, check_2599469c35d0_28 .day 61, check_2599469c35d0_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文
第六十六条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_289c28b8adbc_66 := reached 20200701
theorem rule_289c28b8adbc_66 (d : Nat) (h : check_289c28b8adbc_66 d) (later : Nat) (le : d ≤ later) :
    check_289c28b8adbc_66 later := reached_later h le
example : ¬ check_289c28b8adbc_66 20200630 ∧ check_289c28b8adbc_66 20200701 := by
  unfold check_289c28b8adbc_66 reached
  decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第二十五条　动物防疫监督工作人员不得有下列行为：
（一）隐瞒和延误疫情报告；
（二）不按照国家和省的规定进行动物防疫监督、检疫、消毒和无害化处理；
（三）对未经检疫或者检疫不合格的动物、动物产品出具检疫证明或者加盖（加封）验讫标志；
（四）动物产品检疫合格而不出具检疫证明、不加盖验讫印章或者不加封验讫标志；
（五）转让他人使用检疫证、章、标志；
（六）违反国家、省的规定收费和罚款。
禁止行为 · 「动物防疫监督工作人员不得有下列行为：」
-/
def check_423421a802a5_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_423421a802a5_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_423421a802a5_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_423421a802a5_25, and_assoc]
example : (check_423421a802a5_25 false false false false false false, check_423421a802a5_25 false false false false false true, check_423421a802a5_25 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十四条　违反本条例第二十条规定的，由动物防疫监督机构给予警告，责令改正，可以并处三千元以下罚款；造成疫情扩散的，责令承担处理疫情的直接费用，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_423421a802a5_34 := inBand 1000000 5000000
theorem rule_423421a802a5_34 (fen : Nat) :
    check_423421a802a5_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_423421a802a5_34 999999, check_423421a802a5_34 1000000, check_423421a802a5_34 5000000, check_423421a802a5_34 5000001) =
    (false, true, true, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十八条　转让、涂改、伪造《动物防疫合格证》、《动物诊疗许可证》、动物检疫验讫印章和标识的，由畜牧兽医行政管理部门或者动物防疫监督机构给予警告，没收违法所得，收缴证件、印章和标识；对涂改、转让证件、印章和标识的，可以并处二千元以上五千元以下罚款；对伪造证件、印章和标识的，可以并处一万元以上三万元以下罚款；违法所得超过三万元的，并处违法所得一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_423421a802a5_38 := inBand 200000 500000
theorem rule_423421a802a5_38 (fen : Nat) :
    check_423421a802a5_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_423421a802a5_38 199999, check_423421a802a5_38 200000, check_423421a802a5_38 500000, check_423421a802a5_38 500001) =
    (false, true, true, false) := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文
第二十三条　经劳动保障部门批准的社会力量办职业培训机构，实行责任保证金制度。责任保证金为3万至6万元。社会力量跨县开办职业培训机构的，责任保证金为6万元。
社会力量办职业培训违反有关法律、法规，损害培训人员利益的，用责任保证金补偿受损者。责任保证金用于补偿后的缺额，主办者应当在接到通知后的30日内，到劳动保障部门补足缺额。
劳动保障部门应当加强对责任保证金的监督，不得挪作他用。停办职业培训机构的，劳动保障部门收回社会力量办学许可证，经审查没有问题后，全部退还责任保证金及银行利息。
日数余量 · 「30日内」
-/
def check_1a799242c1e6_23 := remaining .day 30
theorem rule_1a799242c1e6_23 (used : Nat) :
    (∃ r : Int, check_1a799242c1e6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1a799242c1e6_23 .day 29, check_1a799242c1e6_23 .day 30, check_1a799242c1e6_23 .day 31, check_1a799242c1e6_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文
第二十四条　违反本条例第二十条第四款、第二十一条第二款规定的，由劳动保障部门责令改正，逾期不改正的，可处500元以上5000元以下的罚款，对法定代表人和直接责任人处100元以上500元以下的罚款。对违反第二十一条第二款规定的，劳动保障部门还应责令限期将所收费用退还本人，逾期不退的，可向人民法院申请强制执行。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_1a799242c1e6_24 := inBand 50000 500000
theorem rule_1a799242c1e6_24 (fen : Nat) :
    check_1a799242c1e6_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1a799242c1e6_24 49999, check_1a799242c1e6_24 50000, check_1a799242c1e6_24 500000, check_1a799242c1e6_24 500001) =
    (false, true, true, false) := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文
第二十五条　未取得《中华人民共和国社会力量办学许可证》或者使用无效许可证从事职业培训活动的，由劳动保障部门依法取缔，没收违法所得，对单位或者直接责任人处2万元以上10万元以下的罚款。构成犯罪的，依法追究刑事责任。
社会力量办学责任保证金用于赔偿后，未按照规定补足缺额，通知停止办学期间，仍然进行办学活动的，由劳动保障部门责令改正，没收违法所得，对单位或者直接责任人处以1000元以上1万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_1a799242c1e6_25 := inBand 2000000 10000000
theorem rule_1a799242c1e6_25 (fen : Nat) :
    check_1a799242c1e6_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1a799242c1e6_25 1999999, check_1a799242c1e6_25 2000000, check_1a799242c1e6_25 10000000, check_1a799242c1e6_25 10000001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第十六条　劳动监察应当按照下列程序进行：
（一）应有两名以上劳动监察人员持行政执法证件进行；
（二）告知用人单位监察的内容、要求和方法；
（三）制作现场检查笔录，并由劳动监察人员和被调查人签名或者盖章；
（四）对违法行为经审查确认，登记立案；
（五）调查取证；
（六）依法作出行政处理决定、行政处罚决定并制作行政处理决定书、行政处罚决定书；
（七）自作出处罚决定之日起七日内将处罚决定书送达当事人。
日数余量 · 「自作出处罚决定之日起七日内」
-/
def check_3721f41a2614_16 := remaining .day 7
theorem rule_3721f41a2614_16 (used : Nat) :
    (∃ r : Int, check_3721f41a2614_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_3721f41a2614_16 .day 6, check_3721f41a2614_16 .day 7, check_3721f41a2614_16 .day 8, check_3721f41a2614_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第二十条　用人单位违反招用流动就业人员规定的，责令限期改正，并按每招用一人处以100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_3721f41a2614_20 := inBand 10000 50000
theorem rule_3721f41a2614_20 (fen : Nat) :
    check_3721f41a2614_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_3721f41a2614_20 9999, check_3721f41a2614_20 10000, check_3721f41a2614_20 50000, check_3721f41a2614_20 50001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第二十四条　用人单位有下列行为之一的，责令限期改正，对用人单位处以200元以上1000元以下的罚款；对法定代表人和直接责任人处以100元以上500元以下的罚款：
（一）招用未取得国家规定的技术工种、专业岗位相应职业资格证书人员的；
（二）不按规定报告空缺岗位，或者招用人员后，不到人力资源社会保障等行政管理部门进行录用登记的；
（三）不能向招用人员提供工作岗位的；
（四）违反有关规定发放职业培训证书和职业资格证书的。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_3721f41a2614_24 := inBand 20000 100000
theorem rule_3721f41a2614_24 (fen : Nat) :
    check_3721f41a2614_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3721f41a2614_24 19999, check_3721f41a2614_24 20000, check_3721f41a2614_24 100000, check_3721f41a2614_24 100001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第二十六条　除法律、法规规定的特殊情况外，用人单位违反工作时间和休息休假制度规定的，责令改正并按有关规定给予劳动者经济补偿。拒不改正的，处以罚款：
（一）违反法律、法规规定或者未经劳动者同意，安排劳动者延长工作时间的，按每人超出工作时间一小时处以10元以上50元以下的罚款；
（二）不能依法保证劳动者休息休假（包括少数民族节假日）或者未报经人力资源社会保障部门批准实行其他工作制度和休息办法的，处以1000元以上3000元以下的罚款。
罚款区间 · 「10元以上50元以下的罚款」
-/
def check_3721f41a2614_26 := inBand 1000 5000
theorem rule_3721f41a2614_26 (fen : Nat) :
    check_3721f41a2614_26 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_3721f41a2614_26 999, check_3721f41a2614_26 1000, check_3721f41a2614_26 5000, check_3721f41a2614_26 5001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第二十八条　用人单位违反国家规定，侵害女职工和未成年工、残疾职工合法权益的，责令限期改正，并按每侵害一名职工处以1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_3721f41a2614_28 := inBand 100000 300000
theorem rule_3721f41a2614_28 (fen : Nat) :
    check_3721f41a2614_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3721f41a2614_28 99999, check_3721f41a2614_28 100000, check_3721f41a2614_28 300000, check_3721f41a2614_28 300001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第二十九条　用人单位有下列（一）项行为的，责令改正，并可处以500元以上5000元以下的罚款；有下列（二）至（四）项行为之一的，并可处1000元以上10000元以下的罚款；情节严重构成犯罪的，依法追究责任人的刑事责任：
（一）逾期不执行人力资源社会保障行政部门下达的劳动监察询问通知书或者责令整改指令的；
（二）隐瞒事实真相，出具伪证，或者隐匿、毁灭证据的；
（三）阻挠劳动监察人员依法行使劳动监察职权的；
（四）打击报复举报人、控告人、证人和劳动监察人员的。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_3721f41a2614_29 := inBand 50000 500000
theorem rule_3721f41a2614_29 (fen : Nat) :
    check_3721f41a2614_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3721f41a2614_29 49999, check_3721f41a2614_29 50000, check_3721f41a2614_29 500000, check_3721f41a2614_29 500001) =
    (false, true, true, false) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第十条　县级以上卫生行政部门应当自接到医疗机构设置申请之日起20日内，对其申请事项进行审查。符合条件的，作出拟准予设置医疗机构的书面决定；不符合条件的，作出不予设置医疗机构的书面决定。
日数余量 · 「自接到医疗机构设置申请之日起20日内」
-/
def check_eb51bd8a8dac_10 := remaining .day 20
theorem rule_eb51bd8a8dac_10 (used : Nat) :
    (∃ r : Int, check_eb51bd8a8dac_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb51bd8a8dac_10 .day 19, check_eb51bd8a8dac_10 .day 20, check_eb51bd8a8dac_10 .day 21, check_eb51bd8a8dac_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第十五条　卫生行政部门应当自收到医疗机构执业登记材料之日起20日内进行审查。符合条件的，予以登记并发给《医疗机构执业许可证》；不符合条件的，应当书面告知申请人。
日数余量 · 「自收到医疗机构执业登记材料之日起20日内」
-/
def check_eb51bd8a8dac_15 := remaining .day 20
theorem rule_eb51bd8a8dac_15 (used : Nat) :
    (∃ r : Int, check_eb51bd8a8dac_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb51bd8a8dac_15 .day 19, check_eb51bd8a8dac_15 .day 20, check_eb51bd8a8dac_15 .day 21, check_eb51bd8a8dac_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第二十条　医疗机构应当按照国家有关规定在校验期满前3个月向登记机关申请办理校验手续。登记机关应当在受理校验申请之日起20日内进行校验审查，作出校验结论。校验结论分为校验合格和暂缓校验。
日数余量 · 「20日内」
-/
def check_eb51bd8a8dac_20 := remaining .day 20
theorem rule_eb51bd8a8dac_20 (used : Nat) :
    (∃ r : Int, check_eb51bd8a8dac_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb51bd8a8dac_20 .day 19, check_eb51bd8a8dac_20 .day 20, check_eb51bd8a8dac_20 .day 21, check_eb51bd8a8dac_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第三十四条　医疗机构负责人对本单位的医疗安全负责，做好医疗秩序的维护工作；加强对卫生技术人员的管理，督促提高医疗诊治水平，避免和减少医疗纠纷。
医疗机构应当建立投诉受理制度，对涉及收费、服务质量等能及时处理的投诉，医疗机构应当及时处理，并向投诉人反馈；对情况复杂，不能及时处理的，应当在5个工作日内给予回复。
工作日数余量 · 「5个工作日内」
-/
def check_eb51bd8a8dac_34 := remaining .workday 5
theorem rule_eb51bd8a8dac_34 (used : Nat) :
    (∃ r : Int, check_eb51bd8a8dac_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eb51bd8a8dac_34 .workday 4, check_eb51bd8a8dac_34 .workday 5, check_eb51bd8a8dac_34 .workday 6, check_eb51bd8a8dac_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第三十七条　患者应当遵守医疗机构的规章制度，配合医疗机构及其卫生技术人员开展相关的诊疗活动。
患者及其家属对医疗行为有异议的，应当通过合法途径表达自己的意见和要求，禁止有下列行为：
（一）限制医疗机构工作人员人身自由，或者侮辱、威胁、伤害医疗机构工作人员；
（二）损毁、抢夺医疗机构的财物、医疗文书；
（三）设置障碍或者以其他形式堵塞交通、妨碍他人就诊；
（四）违规停尸、私设灵堂、摆放花圈、焚烧纸钱、燃放烟花炮竹等；
（五）聚众滋事，破坏或者干扰医疗机构的正常秩序；
（六）其他危害医疗秩序的行为。
禁止行为 · 「患者及其家属对医疗行为有异议的，应当通过合法途径表达自己的意见和要求，禁止有下列行为：」
-/
def check_eb51bd8a8dac_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_eb51bd8a8dac_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_eb51bd8a8dac_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_eb51bd8a8dac_37, and_assoc]
example : (check_eb51bd8a8dac_37 false false false false false false, check_eb51bd8a8dac_37 false false false false false true, check_eb51bd8a8dac_37 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第四十条　医疗机构应当自纠纷解决之日起7个工作日内，向所在地县级卫生行政部门作出书面报告，并分别附上自行协商协议书、调解书、人民法院裁判书。
工作日数余量 · 「自纠纷解决之日起7个工作日内」
-/
def check_eb51bd8a8dac_40 := remaining .workday 7
theorem rule_eb51bd8a8dac_40 (used : Nat) :
    (∃ r : Int, check_eb51bd8a8dac_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_eb51bd8a8dac_40 .workday 6, check_eb51bd8a8dac_40 .workday 7, check_eb51bd8a8dac_40 .workday 8, check_eb51bd8a8dac_40 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第四十七条　医疗机构违反本条例第十七条、第十八条规定的，由县级以上卫生行政部门责令限期改正，可以并处5000元以上1万元以下罚款。逾期不改正的，处1万元以上5万元以下罚款；情节严重的，吊销《医疗机构执业许可证》。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_eb51bd8a8dac_47 := inBand 500000 1000000
theorem rule_eb51bd8a8dac_47 (fen : Nat) :
    check_eb51bd8a8dac_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eb51bd8a8dac_47 499999, check_eb51bd8a8dac_47 500000, check_eb51bd8a8dac_47 1000000, check_eb51bd8a8dac_47 1000001) =
    (false, true, true, false) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第四十八条　医疗机构违反本条例第二十四条第三款规定的，由县级以上卫生行政部门责令限期改正，没收违法所得，并处5000元以上1万元以下罚款；逾期不改正的，吊销其相关诊疗科目，直至吊销《医疗机构执业许可证》。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_eb51bd8a8dac_48 := inBand 500000 1000000
theorem rule_eb51bd8a8dac_48 (fen : Nat) :
    check_eb51bd8a8dac_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eb51bd8a8dac_48 499999, check_eb51bd8a8dac_48 500000, check_eb51bd8a8dac_48 1000000, check_eb51bd8a8dac_48 1000001) =
    (false, true, true, false) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第四十九条　医疗机构及其卫生技术人员违反本条例第二十五条第二款规定的，由县级以上卫生行政部门责令限期改正，并对医疗机构处5000元以上2万元以下罚款，对卫生技术人员处2000元以上1万元以下罚款；造成严重后果的，吊销医疗机构的相关诊疗科目，或者吊销卫生技术人员的执业证书。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_eb51bd8a8dac_49 := inBand 500000 2000000
theorem rule_eb51bd8a8dac_49 (fen : Nat) :
    check_eb51bd8a8dac_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_eb51bd8a8dac_49 499999, check_eb51bd8a8dac_49 500000, check_eb51bd8a8dac_49 2000000, check_eb51bd8a8dac_49 2000001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第二十六条　确定保护的建筑物、构筑物或者其他设施一般不得改变使用性质，确需改变使用性质的，产权人应当向产权所在地县级人民政府规划（建设）行政主管部门提出申请，由县级人民政府规划（建设）行政主管部门提出初审意见，经州（市）规划（建设）行政主管部门批准；进行产权转让的，应当依法办理相关手续，并自转让后15日内报所在地县级人民政府规划（建设）行政主管部门备案。
日数余量 · 「15日内」
-/
def check_de6d0d43c97f_26 := remaining .day 15
theorem rule_de6d0d43c97f_26 (used : Nat) :
    (∃ r : Int, check_de6d0d43c97f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de6d0d43c97f_26 .day 14, check_de6d0d43c97f_26 .day 15, check_de6d0d43c97f_26 .day 16, check_de6d0d43c97f_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第三十七条　违反本条例第二十五条规定，未经规划（建设）行政主管部门审核同意，擅自在历史文化名城、名镇、名村、名街保护范围内拆除确定保护的建筑物、构筑物或者其他设施的，由规划（建设）行政主管部门责令停止违法行为，未造成重大影响的，处1万元以上10万元以下的罚款；造成重大影响的，处10万元以上100万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_de6d0d43c97f_37 := inBand 1000000 10000000
theorem rule_de6d0d43c97f_37 (fen : Nat) :
    check_de6d0d43c97f_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_de6d0d43c97f_37 999999, check_de6d0d43c97f_37 1000000, check_de6d0d43c97f_37 10000000, check_de6d0d43c97f_37 10000001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第三十八条　违反本条例第二十八条第一款第（一）项规定的，由规划（建设）行政主管部门予以公告，限期当事人自行拆除，当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，由规划（建设）行政主管部门依法强制拆除，并处1万元以上10万元以下的罚款。
违反本条例第二十八条第一款第（三）至（五）项规定的，由规划（建设）行政主管部门责令停止违法行为，限期修复；逾期不修复的，由规划（建设）行政主管部门组织修复，所需修复费用由行为人承担，并对行为人处1万元以上10万元以下的罚款。
违反本条例第二十八条第一款第（六）项规定的，由规划（建设）行政主管部门责令限期改正，恢复原状；逾期不改正的，对个人处200元以上2000元以下的罚款；对单位处2000元以上2万元以下的罚款。
违反本条例第二十八条第一款第（二）项、第二款规定的，由规划（建设）行政主管部门责令停止违法行为、限期改正或者采取其他补救措施；逾期不改正或者未采取其他补救措施的，处1万元以上10万元以下的罚款；情节严重的，处10万元以上50万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_de6d0d43c97f_38 := inBand 20000 200000
theorem rule_de6d0d43c97f_38 (fen : Nat) :
    check_de6d0d43c97f_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_de6d0d43c97f_38 19999, check_de6d0d43c97f_38 20000, check_de6d0d43c97f_38 200000, check_de6d0d43c97f_38 200001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第三十九条　违反本条例第三十二条、三十三条、三十四条规定，未办理选址意见书、建设用地规划许可证、建设工程规划许可证进行建设的，由规划（建设）行政主管部门责令停止建设，未造成重大影响的，限期补办手续，并处2000元以上2万元以下的罚款；造成重大影响的，由规划（建设）行政主管部门责令停止建设，限期拆除，并处2万元以上10万元以下的罚款；逾期不拆除的，依法强制拆除，并处10万元以上50万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_de6d0d43c97f_39 := inBand 200000 2000000
theorem rule_de6d0d43c97f_39 (fen : Nat) :
    check_de6d0d43c97f_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_de6d0d43c97f_39 199999, check_de6d0d43c97f_39 200000, check_de6d0d43c97f_39 2000000, check_de6d0d43c97f_39 2000001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第四十条　违反本条例第三十四条第三款规定，施工单位未按照建设工程规划许可证规定的要求进行施工的，由规划（建设）行政主管部门责令限期改正；逾期不改正的，由规划（建设）行政主管部门处1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_de6d0d43c97f_40 := inBand 100000 1000000
theorem rule_de6d0d43c97f_40 (fen : Nat) :
    check_de6d0d43c97f_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_de6d0d43c97f_40 99999, check_de6d0d43c97f_40 100000, check_de6d0d43c97f_40 1000000, check_de6d0d43c97f_40 1000001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第四十一条　违反本条例第三十五条规定，未取得规划认可文件组织验收或者工程验收合格后6个月内，未向规划（建设）行政主管部门报送有关竣工资料，办理存档手续的，由规划（建设）行政主管部门责令限期改正；逾期不改正的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_de6d0d43c97f_41 := inBand 1000000 5000000
theorem rule_de6d0d43c97f_41 (fen : Nat) :
    check_de6d0d43c97f_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_de6d0d43c97f_41 999999, check_de6d0d43c97f_41 1000000, check_de6d0d43c97f_41 5000000, check_de6d0d43c97f_41 5000001) =
    (false, true, true, false) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第四十二条　违反本条例规定有下列情形之一的，由县级以上人民政府规划（建设）或者文物行政主管部门责令限期补办手续；逾期未补办的，处2000元以上2万元以下的罚款：
（一）修缮、改建设计方案未经规划（建设）或者文物行政主管部门审查同意；
（二）改变建筑物、构筑物或者其他设施的使用性质，未经规划（建设）行政主管部门批准；
（三）转让建筑物、构筑物或者其他设施的产权，未向规划（建设）行政主管部门备案。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_de6d0d43c97f_42 := inBand 200000 2000000
theorem rule_de6d0d43c97f_42 (fen : Nat) :
    check_de6d0d43c97f_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_de6d0d43c97f_42 199999, check_de6d0d43c97f_42 200000, check_de6d0d43c97f_42 2000000, check_de6d0d43c97f_42 2000001) =
    (false, true, true, false) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第十七条　县、乡人大代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人大代表总名额依法重新确定。
依照前款规定重新确定代表名额的，省人大常委会应当在30日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「30日内」
-/
def check_dbd3652ddcc7_17 := remaining .day 30
theorem rule_dbd3652ddcc7_17 (used : Nat) :
    (∃ r : Int, check_dbd3652ddcc7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dbd3652ddcc7_17 .day 29, check_dbd3652ddcc7_17 .day 30, check_dbd3652ddcc7_17 .day 31, check_dbd3652ddcc7_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文
第二十条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e59ace26e153_20 := reached 20260101
theorem rule_e59ace26e153_20 (d : Nat) (h : check_e59ace26e153_20 d) (later : Nat) (le : d ≤ later) :
    check_e59ace26e153_20 later := reached_later h le
example : ¬ check_e59ace26e153_20 20251231 ∧ check_e59ace26e153_20 20260101 := by
  unfold check_e59ace26e153_20 reached
  decide

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文
第十三条　代表建议、批评和意见的承办单位应当及时研究代表建议、批评和意见，对不属于本单位职责范围内的，应当自交办之日起10个工作日内，向交办机构提出退办申请，经同意后退回，不得滞留或者自行转办。
退办的代表建议、批评和意见，属于人民政府及其相关部门职责范围内的，由人民政府办公厅（室）在10个工作日内，重新协调落实承办单位；属于人民法院、人民检察院和有关机关、组织职责范围内的，由代表工作机构在10个工作日内，重新协调落实承办单位。
工作日数余量 · 「自交办之日起10个工作日内」
-/
def check_e934690c6559_13 := remaining .workday 10
theorem rule_e934690c6559_13 (used : Nat) :
    (∃ r : Int, check_e934690c6559_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e934690c6559_13 .workday 9, check_e934690c6559_13 .workday 10, check_e934690c6559_13 .workday 11, check_e934690c6559_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第二十七条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。对具有下列情形之一的家庭暴力行为，应当出具告诫书：
（一）未取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（三）因实施家庭暴力曾被公安机关给予批评教育的；
（四）法律法规规定应当予以告诫的其他情形。
任一情形 · 「对具有下列情形之一的家庭暴力行为，应当出具告诫书：」
-/
def check_169c35ea7c19_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_169c35ea7c19_27 (x1 x2 x3 x4 : Bool) :
    check_169c35ea7c19_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_169c35ea7c19_27, and_assoc]
example : (check_169c35ea7c19_27 false false false false, check_169c35ea7c19_27 false false false true, check_169c35ea7c19_27 true false false false) =
    (false, true, true) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第三十六条　具有下列情形之一的，妇女联合会、工会、共产主义青年团、残疾人联合会、居民委员会、村民委员会应当为家庭暴力受害人、加害人提供心理辅导：
（一）因家庭暴力造成受害人较重侵害后果的；
（二）加害人长期、多次实施家庭暴力的；
（三）受害人为未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者的；
（四）未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者虽未直接遭受家庭暴力，但因目睹家庭暴力造成精神伤害的；
（五）其他因家庭暴力行为影响，需要接受心理辅导的。
任一情形 · 「具有下列情形之一的，妇女联合会、工会、共产主义青年团、残疾人联合会、居民委员会、村民委员会应当为家庭暴力受害人、加害人提供心理辅导：」
-/
def check_169c35ea7c19_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_169c35ea7c19_36 (x1 x2 x3 x4 x5 : Bool) :
    check_169c35ea7c19_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_169c35ea7c19_36, and_assoc]
example : (check_169c35ea7c19_36 false false false false false, check_169c35ea7c19_36 false false false false true, check_169c35ea7c19_36 true false false false false) =
    (false, true, true) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第三十九条　作出人身安全保护令，应当具备下列条件：
（一）有明确的被申请人；
（二）有具体的请求；
（三）有遭受家庭暴力或者面临家庭暴力现实危险的情形。
全部条件 · 「作出人身安全保护令，应当具备下列条件：」
-/
def check_169c35ea7c19_39 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_169c35ea7c19_39 (x1 x2 x3 : Bool) :
    check_169c35ea7c19_39 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_169c35ea7c19_39, and_assoc]
example : (check_169c35ea7c19_39 true true true, check_169c35ea7c19_39 true true false, check_169c35ea7c19_39 false true true) =
    (true, false, false) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第五十条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_169c35ea7c19_50 := reached 20210301
theorem rule_169c35ea7c19_50 (d : Nat) (h : check_169c35ea7c19_50 d) (later : Nat) (le : d ≤ later) :
    check_169c35ea7c19_50 later := reached_later h le
example : ¬ check_169c35ea7c19_50 20210228 ∧ check_169c35ea7c19_50 20210301 := by
  unfold check_169c35ea7c19_50 reached
  decide

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文
第二十五条　违反本条例第十九条第一款规定的，由县级以上住房城乡建设行政主管部门责令改正，并处1万元以上3万元以下的罚款；情节严重的，由省住房城乡建设行政主管部门撤销对该设计单位、审查机构的认定资质。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_224995b3831f_25 := inBand 1000000 3000000
theorem rule_224995b3831f_25 (fen : Nat) :
    check_224995b3831f_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_224995b3831f_25 999999, check_224995b3831f_25 1000000, check_224995b3831f_25 3000000, check_224995b3831f_25 3000001) =
    (false, true, true, false) := by decide

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文
第四十条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_0d599cdc0152_40 := reached 20260201
theorem rule_0d599cdc0152_40 (d : Nat) (h : check_0d599cdc0152_40 d) (later : Nat) (le : d ≤ later) :
    check_0d599cdc0152_40 later := reached_later h le
example : ¬ check_0d599cdc0152_40 20260131 ∧ check_0d599cdc0152_40 20260201 := by
  unfold check_0d599cdc0152_40 reached
  decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文
第十九条　禁止下列危害古茶树及其生长环境的行为：
（一）擅自砍伐、移植古茶树；
（二）对古茶树刻划、折枝、挖根、剥皮；
（三）在古茶树保护范围内使用危害古茶树的生长调节剂、化学除草剂；
（四）破坏古茶树保护范围内的伴生树木或者种植影响古茶树生长的经济林木、农作物；
（五）在古茶树保护范围内挖沙、采石、取土，使用明火，排放废气、废水，倾倒、堆放废渣；
（六）擅自移动、破坏古茶树保护标志或者挂牌。
禁止行为 · 「禁止下列危害古茶树及其生长环境的行为：」
-/
def check_7728ff36266a_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7728ff36266a_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7728ff36266a_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7728ff36266a_19, and_assoc]
example : (check_7728ff36266a_19 false false false false false false, check_7728ff36266a_19 false false false false false true, check_7728ff36266a_19 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文
第二十七条　违反本条例第十九条规定的，由县级以上林业草原、农业农村主管部门按照以下规定予以处罚；造成损失的，依法赔偿；违反治安管理处罚法的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
（一）对古茶树刻划、折枝、挖根、剥皮的，责令停止违法行为，造成古茶树损害的，责令聘请专业人员对受损害树体实施救治，所需费用由违法者承担，可以并处树木价值1倍以上5倍以下罚款；
（二）破坏古茶树保护范围内的伴生树木或者种植影响古茶树生长的经济林木、农作物的，责令停止违法行为，限期修复，可以并处恢复费用1倍以上3倍以下罚款；
（三）在古茶树保护范围内挖沙、采石、取土的，责令停止违法行为，限期修复，可以并处恢复费用1倍以上3倍以下罚款；造成古茶树损害的，可以并处树木价值1倍以上5倍以下罚款；使用明火的，责令停止违法行为，处200元以上1000元以下罚款；
（四）擅自移动、破坏古茶树保护标志或者挂牌的，由县级林业草原、农业农村主管部门恢复保护标志或者挂牌，所需费用由违法者承担。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_7728ff36266a_27 := inBand 20000 100000
theorem rule_7728ff36266a_27 (fen : Nat) :
    check_7728ff36266a_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7728ff36266a_27 19999, check_7728ff36266a_27 20000, check_7728ff36266a_27 100000, check_7728ff36266a_27 100001) =
    (false, true, true, false) := by decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文
第三十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_7728ff36266a_30 := reached 20230301
theorem rule_7728ff36266a_30 (d : Nat) (h : check_7728ff36266a_30 d) (later : Nat) (le : d ≤ later) :
    check_7728ff36266a_30 later := reached_later h le
example : ¬ check_7728ff36266a_30 20230228 ∧ check_7728ff36266a_30 20230301 := by
  unfold check_7728ff36266a_30 reached
  decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十一条　法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理，并出具不予受理决定书：
（一）不符合本条例第十条规定；
（二）法定代表人或者负责人受过刑事处罚或者开除公职处分。
任一情形 · 「法人或者其他组织申请设立司法鉴定机构，有下列情形之一的，司法行政部门不予受理，并出具不予受理决定书：」
-/
def check_1e78d0a27883_11 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1e78d0a27883_11 (x1 x2 : Bool) :
    check_1e78d0a27883_11 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1e78d0a27883_11]
example : (check_1e78d0a27883_11 false false, check_1e78d0a27883_11 false true, check_1e78d0a27883_11 true false) =
    (false, true, true) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十三条　申请司法鉴定执业的人员，有下列情形之一的，司法行政部门不予受理，并出具不予受理决定书：
（一）不符合本条例第十二条规定；
（二）因职务犯罪或者其他故意犯罪受过刑事处罚；
（三）受过开除公职处分；
（四）无民事行为能力或者限制行为能力；
（五）法律、行政法规规定的其他情形。
任一情形 · 「申请司法鉴定执业的人员，有下列情形之一的，司法行政部门不予受理，并出具不予受理决定书：」
-/
def check_1e78d0a27883_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e78d0a27883_13 (x1 x2 x3 x4 x5 : Bool) :
    check_1e78d0a27883_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e78d0a27883_13, and_assoc]
example : (check_1e78d0a27883_13 false false false false false, check_1e78d0a27883_13 false false false false true, check_1e78d0a27883_13 true false false false false) =
    (false, true, true) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十四条　法人或者其他组织申请设立司法鉴定机构，应当向所在地的设区的市、自治州司法行政部门申请。受理申请的部门应当在10日内对申请材料进行核实，报省司法行政部门审核。省司法行政部门应当自收到报送材料之日起20日内作出是否准予登记的决定。准予登记的，自作出决定之日起10日内向申请人颁发《司法鉴定许可证》；不准予登记的，书面通知申请人并说明理由。
个人申请从事司法鉴定业务，应当通过拟执业的司法鉴定机构提出，参照第一款的规定办理。准予登记的，向申请人颁发《司法鉴定人执业证》；不准予登记的，书面通知申请人并说明理由。
省司法行政部门在审核期间应当组织专家对执业场所、检测实验室、仪器、设备等进行评审，对拟执业人员的专业技术能力进行考核评价；必要时，可以和其他相关主管部门进行联合评审、测试。评审、考核评价、联合评审、测试所需时间不计入审核时限。
日数余量 · 「自收到报送材料之日起20日内」
-/
def check_1e78d0a27883_14 := remaining .day 20
theorem rule_1e78d0a27883_14 (used : Nat) :
    (∃ r : Int, check_1e78d0a27883_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1e78d0a27883_14 .day 19, check_1e78d0a27883_14 .day 20, check_1e78d0a27883_14 .day 21, check_1e78d0a27883_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十六条　司法鉴定机构和司法鉴定人变更原登记事项，由司法鉴定机构依照本条例第十四条规定申请变更登记。
司法鉴定机构因登记事项发生变化不能保持法定设立条件或者某项司法鉴定业务不具备执业条件，应当自发生变化之日起15日内向省司法行政部门申请机构停业或者该项鉴定业务停业整改，期限不超过1年。整改后，达到法定条件的，可以申请恢复执业；达不到法定条件或者未申请整改的，予以注销登记并公告。
日数余量 · 「自发生变化之日起15日内」
-/
def check_1e78d0a27883_16 := remaining .day 15
theorem rule_1e78d0a27883_16 (used : Nat) :
    (∃ r : Int, check_1e78d0a27883_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1e78d0a27883_16 .day 14, check_1e78d0a27883_16 .day 15, check_1e78d0a27883_16 .day 16, check_1e78d0a27883_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十七条　司法鉴定机构有下列情形之一的，省司法行政部门应当注销登记并予公告：
（一）申请终止司法鉴定业务活动；
（二）无正当理由停业6个月以上或者自愿解散；
（三）《司法鉴定许可证》有效期届满未申请延续。
任一情形 · 「司法鉴定机构有下列情形之一的，省司法行政部门应当注销登记并予公告：」
-/
def check_1e78d0a27883_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1e78d0a27883_17 (x1 x2 x3 : Bool) :
    check_1e78d0a27883_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1e78d0a27883_17, and_assoc]
example : (check_1e78d0a27883_17 false false false, check_1e78d0a27883_17 false false true, check_1e78d0a27883_17 true false false) =
    (false, true, true) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十八条　司法鉴定人有下列情形之一的，省司法行政部门应当注销登记并予公告：
（一）申请终止司法鉴定执业活动；
（二）无正当理由连续1年以上未开展司法鉴定业务；
（三）死亡或者丧失司法鉴定能力；
（四）《司法鉴定人执业证》有效期届满未申请延续；
（五）所在司法鉴定机构被注销或者被撤销，个人未通过其他司法鉴定机构申请执业；
（六）个人专业资格被有关主管部门撤销。
任一情形 · 「司法鉴定人有下列情形之一的，省司法行政部门应当注销登记并予公告：」
-/
def check_1e78d0a27883_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1e78d0a27883_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1e78d0a27883_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1e78d0a27883_18, and_assoc]
example : (check_1e78d0a27883_18 false false false false false false, check_1e78d0a27883_18 false false false false false true, check_1e78d0a27883_18 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第二十九条　司法鉴定机构可以与委托人对司法鉴定时限进行约定。没有约定的，司法鉴定机构应当自受理委托之日起30个工作日内完成委托鉴定事项，并出具司法鉴定意见书。鉴定事项涉及复杂、疑难、特殊技术问题需要延长鉴定时间的，经司法鉴定机构负责人批准，最多可以延长30个工作日。
司法鉴定过程中，需要补充或者重新提取鉴定材料的时间，不计入鉴定时限。
工作日数余量 · 「自受理委托之日起30个工作日内」
-/
def check_1e78d0a27883_29 := remaining .workday 30
theorem rule_1e78d0a27883_29 (used : Nat) :
    (∃ r : Int, check_1e78d0a27883_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_1e78d0a27883_29 .workday 29, check_1e78d0a27883_29 .workday 30, check_1e78d0a27883_29 .workday 31, check_1e78d0a27883_29 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第三十四条　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格；
（二）原司法鉴定机构超出登记的业务范围组织鉴定；
（三）原司法鉴定人应当回避没有回避；
（四）办案机关认为需要重新鉴定；
（五）法律规定的其他情形。
任一情形 · 「有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_1e78d0a27883_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e78d0a27883_34 (x1 x2 x3 x4 x5 : Bool) :
    check_1e78d0a27883_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e78d0a27883_34, and_assoc]
example : (check_1e78d0a27883_34 false false false false false, check_1e78d0a27883_34 false false false false true, check_1e78d0a27883_34 true false false false false) =
    (false, true, true) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第四十四条　未经省司法行政部门审核登记的机构和人员从事司法鉴定活动，由设区的市或者自治州司法行政部门责令停止违法活动，并处1万元以上3万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_1e78d0a27883_44 := inBand 1000000 3000000
theorem rule_1e78d0a27883_44 (fen : Nat) :
    check_1e78d0a27883_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1e78d0a27883_44 999999, check_1e78d0a27883_44 1000000, check_1e78d0a27883_44 3000000, check_1e78d0a27883_44 3000001) =
    (false, true, true, false) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第四十六条　司法鉴定人有下列行为之一的，由省或者设区的市、自治州司法行政部门根据情节轻重给予警告、停止执业3个月以上1年以下的处罚：
（一）超出登记的业务范围从事司法鉴定业务；
（二）同时在两个以上司法鉴定机构执业；
（三）涂改、出借、出租、转让《司法鉴定人执业证》；
（四）私自接受委托、收取费用或者当事人财物；
（五）司法鉴定机构停业整改期间，继续从事司法鉴定业务；
（六）违反保密和回避规定；
（七）违反司法鉴定程序、技术标准和操作规范进行司法鉴定；
（八）无正当理由拒绝或者不按时出具司法鉴定意见书；
（九）经人民法院依法通知，无正当理由拒绝出庭作证；
（十）拒绝接受司法行政部门监督、检查或者提供虚假材料。
任一情形 · 「司法鉴定人有下列行为之一的，由省或者设区的市、自治州司法行政部门根据情节轻重给予警告、停止执业3个月以上1年以下的处罚：」
-/
def check_1e78d0a27883_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1e78d0a27883_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1e78d0a27883_46 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1e78d0a27883_46, and_assoc]
example : (check_1e78d0a27883_46 false false false false false false false false false false, check_1e78d0a27883_46 false false false false false false false false false true, check_1e78d0a27883_46 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第十五条　规范性文件应当自公布之日起30日内报送备案。
规范性文件报送备案材料包括备案报告，规范性文件正式文本、有关修改或者废止的决定、规范性文件起草或者修改情况的说明，制定、修改或者废止规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
规范性文件报送备案的，按照规定的格式标准和要求报送一式3份的纸质材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起30日内」
-/
def check_82e591382a37_15 := remaining .day 30
theorem rule_82e591382a37_15 (used : Nat) :
    (∃ r : Int, check_82e591382a37_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82e591382a37_15 .day 29, check_82e591382a37_15 .day 30, check_82e591382a37_15 .day 31, check_82e591382a37_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第十六条　备案审查工作机构应当自收到备案材料之日起10日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
对不符合备案材料格式标准和其他备案要求的，备案审查工作机构暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起10日内补充报送备案材料或者重新报送备案。对不属于本条例规定的备案范围的，备案审查工作机构以电子指令形式予以退回并说明理由。
日数余量 · 「自收到备案材料之日起10日内」
-/
def check_82e591382a37_16 := remaining .day 10
theorem rule_82e591382a37_16 (used : Nat) :
    (∃ r : Int, check_82e591382a37_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82e591382a37_16 .day 9, check_82e591382a37_16 .day 10, check_82e591382a37_16 .day 11, check_82e591382a37_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第二十一条　有关国家机关发现规范性文件可能存在本条例第二十五条所列情形之一，移送本级人民代表大会常务委员会进行处理的，或者其他备案审查机关移送应当由人民代表大会常务委员会审查处理的审查要求、审查建议的，由备案审查工作机构、相关专工委审查处理。
县级以上人民代表大会常务委员会收到对本级人民政府的工作部门制定的规范性文件提出的审查要求、审查建议的，可以开展审查或者移送本级人民政府审查。
对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构、相关专工委应当自收到之日起10日内移送有关备案审查机关处理。备案审查工作机构、相关专工委在移送审查要求、审查建议时，可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起10日内」
-/
def check_82e591382a37_21 := remaining .day 10
theorem rule_82e591382a37_21 (used : Nat) :
    (∃ r : Int, check_82e591382a37_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82e591382a37_21 .day 9, check_82e591382a37_21 .day 10, check_82e591382a37_21 .day 11, check_82e591382a37_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第二十二条　有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人民代表大会及其常务委员会要求开展专项审查；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_82e591382a37_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_82e591382a37_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_82e591382a37_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_82e591382a37_22, and_assoc]
example : (check_82e591382a37_22 false false false false false false, check_82e591382a37_22 false false false false false true, check_82e591382a37_22 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第二十八条　对规范性文件开展主动审查，一般应当自备案登记之日起3个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过3个月。
相关专工委对分送的规范性文件一般应当在30日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过30日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「30日内」
-/
def check_82e591382a37_28 := remaining .day 30
theorem rule_82e591382a37_28 (used : Nat) :
    (∃ r : Int, check_82e591382a37_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82e591382a37_28 .day 29, check_82e591382a37_28 .day 30, check_82e591382a37_28 .day 31, check_82e591382a37_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第二十九条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
对属于本级人民代表大会常务委员会审查范围的审查要求，由备案审查工作机构、相关专工委进行审查，提出意见。对属于本级人民代表大会常务委员会审查范围的审查建议，由备案审查工作机构进行审查；必要时，送相关专工委进行审查，提出意见。
审查要求、审查建议的内容不完整的，备案审查工作机构、相关专工委应当自收到审查要求、审查建议之日起5个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起5个工作日内」
-/
def check_82e591382a37_29 := remaining .workday 5
theorem rule_82e591382a37_29 (used : Nat) :
    (∃ r : Int, check_82e591382a37_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_82e591382a37_29 .workday 4, check_82e591382a37_29 .workday 5, check_82e591382a37_29 .workday 6, check_82e591382a37_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第三十条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划；
（五）其他不需要启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起10日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起10日内」
-/
def check_82e591382a37_30 := remaining .day 10
theorem rule_82e591382a37_30 (used : Nat) :
    (∃ r : Int, check_82e591382a37_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82e591382a37_30 .day 9, check_82e591382a37_30 .day 10, check_82e591382a37_30 .day 11, check_82e591382a37_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第三十八条　制定机关根据备案审查工作机构的书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起30日内向人民代表大会常务委员会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送人民代表大会常务委员会备案。
日数余量 · 「自规范性文件修改或者废止之日起30日内」
-/
def check_82e591382a37_38 := remaining .day 30
theorem rule_82e591382a37_38 (used : Nat) :
    (∃ r : Int, check_82e591382a37_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82e591382a37_38 .day 29, check_82e591382a37_38 .day 30, check_82e591382a37_38 .day 31, check_82e591382a37_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第四十条　经人民代表大会常务委员会会议审议，认为规范性文件存在本条例第二十五条所列情形之一，予以撤销的，人民代表大会常务委员会作出的撤销决定，应当向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后30日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「30日内」
-/
def check_82e591382a37_40 := remaining .day 30
theorem rule_82e591382a37_40 (used : Nat) :
    (∃ r : Int, check_82e591382a37_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82e591382a37_40 .day 29, check_82e591382a37_40 .day 30, check_82e591382a37_40 .day 31, check_82e591382a37_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第五十八条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_82e591382a37_58 := reached 20241101
theorem rule_82e591382a37_58 (d : Nat) (h : check_82e591382a37_58 d) (later : Nat) (le : d ≤ later) :
    check_82e591382a37_58 later := reached_later h le
example : ¬ check_82e591382a37_58 20241031 ∧ check_82e591382a37_58 20241101 := by
  unfold check_82e591382a37_58 reached
  decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第十条　对已受理注册申请的园艺植物新品种，注册机关自受理之日起20日内予以公告。
已受理注册登记的园艺植物新品种，自公告之日起30日内，任何单位或者个人均可以提出书面异议，无异议或者经裁定异议不能成立的，注册机关给予注册登记，发给注册登记证，予以公告，并通知注册登记人缴纳年费；经裁定异议成立的，不予注册登记。
日数余量 · 「自受理之日起20日内」
-/
def check_d5fb545428a6_10 := remaining .day 20
theorem rule_d5fb545428a6_10 (used : Nat) :
    (∃ r : Int, check_d5fb545428a6_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d5fb545428a6_10 .day 19, check_d5fb545428a6_10 .day 20, check_d5fb545428a6_10 .day 21, check_d5fb545428a6_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第十一条　省人民政府设立园艺植物新品种注册登记复审委员会（以下简称复审委员会）。
对注册机关不予受理注册申请的决定或者不予注册登记的裁定不服的，申请人可以自收到通知之日起10日内，向复审委员会申请复审，复审委员会应当自收到复审申请之日起20日内作出决定，并通知申请人。
日数余量 · 「自收到通知之日起10日内」
-/
def check_d5fb545428a6_11 := remaining .day 10
theorem rule_d5fb545428a6_11 (used : Nat) :
    (∃ r : Int, check_d5fb545428a6_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d5fb545428a6_11 .day 9, check_d5fb545428a6_11 .day 10, check_d5fb545428a6_11 .day 11, check_d5fb545428a6_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第二十条　假冒注册登记园艺植物新品种的，由县级以上人民政府农业、林业行政部门依据各自的职权责令停止假冒行为，没收违法所得和品种繁殖材料，并处违法所得1倍以上5倍以下的罚款；无违法所得的，处1000元以上5000元以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_d5fb545428a6_20 := inBand 100000 500000
theorem rule_d5fb545428a6_20 (fen : Nat) :
    check_d5fb545428a6_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d5fb545428a6_20 99999, check_d5fb545428a6_20 100000, check_d5fb545428a6_20 500000, check_d5fb545428a6_20 500001) =
    (false, true, true, false) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第二十二条　对在园艺植物新品种注册登记中，弄虚作假，骗取新品种注册登记的，由省人民政府农业、林业行政部门依据各自的职权，撤销该品种的注册登记，没收其违法所得，并处违法所得1倍以上5倍以下的罚款；无违法所得的处1000元以上5000元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_d5fb545428a6_22 := inBand 100000 500000
theorem rule_d5fb545428a6_22 (fen : Nat) :
    check_d5fb545428a6_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d5fb545428a6_22 99999, check_d5fb545428a6_22 100000, check_d5fb545428a6_22 500000, check_d5fb545428a6_22 500001) =
    (false, true, true, false) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文
第十八条　任何单位和个人都有权对造成固体废物污染环境的单位和个人进行举报。
生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门应当向社会公布举报方式，方便公众举报。
接到举报的部门应当及时按照规定进行登记、核实并处理，对不属于本部门处理权限的移交有权处理的部门，并对举报人的相关信息予以保密。对实名举报的，有关部门应当在10日内反馈办理情况，及时反馈处理结果；对实名举报并查证属实的，给予奖励。
举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
报刊、广播、电视、网络等新闻媒体应当对违反固体废物污染环境防治法律法规的行为进行舆论监督，受监督的单位和个人不得打击报复。
日数余量 · 「10日内」
-/
def check_88f520676101_18 := remaining .day 10
theorem rule_88f520676101_18 (used : Nat) :
    (∃ r : Int, check_88f520676101_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_88f520676101_18 .day 9, check_88f520676101_18 .day 10, check_88f520676101_18 .day 11, check_88f520676101_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文
第八十条　违反本条例第三十八条第二款规定，未在指定的地点分类投放生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正；情节严重的，对单位处5万元以上50万元以下的罚款，对个人处50元以上200元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_88f520676101_80 := inBand 5000000 50000000
theorem rule_88f520676101_80 (fen : Nat) :
    check_88f520676101_80 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_88f520676101_80 4999999, check_88f520676101_80 5000000, check_88f520676101_80 50000000, check_88f520676101_80 50000001) =
    (false, true, true, false) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文
第八十一条　违反本条例第五十二条第一款规定，产生危险废物的单位，未制定危险废物管理计划、未申报危险废物有关资料或者未建立危险废物管理台账并如实记录的，由生态环境主管部门责令改正，没收违法所得，处5万元以上20万元以下的罚款，拒不改正的，处20万元以上100万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_88f520676101_81 := inBand 5000000 20000000
theorem rule_88f520676101_81 (fen : Nat) :
    check_88f520676101_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_88f520676101_81 4999999, check_88f520676101_81 5000000, check_88f520676101_81 20000000, check_88f520676101_81 20000001) =
    (false, true, true, false) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第二十九条　违反本条例第十四条第二款规定的，由国家公园管理机构责令改正，处500元以上1000元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_2a1f5f75a109_29 := inBand 50000 100000
theorem rule_2a1f5f75a109_29 (fen : Nat) :
    check_2a1f5f75a109_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2a1f5f75a109_29 49999, check_2a1f5f75a109_29 50000, check_2a1f5f75a109_29 100000, check_2a1f5f75a109_29 100001) =
    (false, true, true, false) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第三十条　违反本条例第十五条第二款规定的，由国家公园管理机构责令停止建设、限期拆除，对个人处2万元以上5万元以下罚款，对单位处50万元以上100万元以下罚款。
违反本条例第十五条第三款规定的，由国家公园管理机构责令停止建设、限期拆除，对个人处2000元以上5000元以下罚款，对单位处20万元以上50万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_2a1f5f75a109_30 := inBand 2000000 5000000
theorem rule_2a1f5f75a109_30 (fen : Nat) :
    check_2a1f5f75a109_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2a1f5f75a109_30 1999999, check_2a1f5f75a109_30 2000000, check_2a1f5f75a109_30 5000000, check_2a1f5f75a109_30 5000001) =
    (false, true, true, false) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第三十二条　违反本条例第二十条第二款规定的，由县级以上人民政府林业行政部门或者国家公园管理机构按照下列规定处罚：
（一）违反第一项、第二项规定的，责令改正，没收违法所得，对个人并处2000元以上5000元以下罚款；对单位并处50万元以上100万元以下罚款；
（二）违反第三项、第四项规定的，责令改正，对个人处2000元以上5000元以下罚款，对单位处5万元以上10万元以下罚款；
（三）违反第七项规定的，依法赔偿损失，处500元以上1000元以下罚款；
（四）违反第八项规定的，责令改正，处50元以上200元以下罚款。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_2a1f5f75a109_32 := inBand 50000000 100000000
theorem rule_2a1f5f75a109_32 (fen : Nat) :
    check_2a1f5f75a109_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_2a1f5f75a109_32 49999999, check_2a1f5f75a109_32 50000000, check_2a1f5f75a109_32 100000000, check_2a1f5f75a109_32 100000001) =
    (false, true, true, false) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第三十三条　违反本条例第二十二条规定的，由国家公园管理机构按照下列规定处罚：
（一）违反第一项、第二项规定的，责令停止违法行为，处10万元以上30万元以下罚款；
（二）违反第三项规定的，责令停止违法行为，没收获取的生物标本，并处5万元以上10万元以下罚款；
（三）违反第四项规定的，责令改正，处500元以上1000元以下罚款；
（四）违反第五项规定的，责令改正，可以处500元以下罚款。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_2a1f5f75a109_33 := inBand 10000000 30000000
theorem rule_2a1f5f75a109_33 (fen : Nat) :
    check_2a1f5f75a109_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2a1f5f75a109_33 9999999, check_2a1f5f75a109_33 10000000, check_2a1f5f75a109_33 30000000, check_2a1f5f75a109_33 30000001) =
    (false, true, true, false) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第五十五条　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示后，报乡（镇）人民政府或者有宅基地管理职责的街道办事处审核批准。涉及占用农用地的，应当依法办理农用地转用审批手续。
有下列情形之一的，农村村民的宅基地申请不予批准：
（一）宅基地面积已达到规定标准，再申请新宅基地；
（二）出卖、出租、赠与住宅后，再申请宅基地；
（三）不具备分户条件而以分户为由申请宅基地；
（四）不符合乡（镇）国土空间规划和村庄规划；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，农村村民的宅基地申请不予批准：」
-/
def check_05f6355fd45e_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_05f6355fd45e_55 (x1 x2 x3 x4 x5 : Bool) :
    check_05f6355fd45e_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_05f6355fd45e_55, and_assoc]
example : (check_05f6355fd45e_55 false false false false false, check_05f6355fd45e_55 false false false false true, check_05f6355fd45e_55 true false false false false) =
    (false, true, true) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第六十三条　未经批准或者采取欺骗手段骗取批准，非法占用土地的，由县级以上人民政府自然资源主管部门责令退还非法占用的土地，对违反国土空间规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合国土空间规划的，没收在非法占用的土地上新建的建筑物和其他设施，可以并处非法占用土地每平方米100元以上1000元以下的罚款；对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
超过批准的数量占用土地，多占的土地以非法占用土地论处。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def check_05f6355fd45e_63 := inBand 10000 100000
theorem rule_05f6355fd45e_63 (fen : Nat) :
    check_05f6355fd45e_63 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_05f6355fd45e_63 9999, check_05f6355fd45e_63 10000, check_05f6355fd45e_63 100000, check_05f6355fd45e_63 100001) =
    (false, true, true, false) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第六十四条　县级以上人民政府自然资源主管部门依法没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当在行政处罚决定生效之日起90日内移交本级人民政府或者其指定的部门依法管理和处置。
日数余量 · 「90日内」
-/
def check_05f6355fd45e_64 := remaining .day 90
theorem rule_05f6355fd45e_64 (used : Nat) :
    (∃ r : Int, check_05f6355fd45e_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_05f6355fd45e_64 .day 89, check_05f6355fd45e_64 .day 90, check_05f6355fd45e_64 .day 91, check_05f6355fd45e_64 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文
第五十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门按照职责分工责令改正，处以罚款；拒不改正的，责令限制生产、停产整治：
（一）土壤污染重点监管单位未建立并实施土壤、地下水污染隐患排查整治制度；
（二）土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物未制定并实施土壤污染防治工作方案；
（三）拆除设施、设备或者建筑物、构筑物未采取土壤污染防治措施；
（四）尾矿库运营、管理单位未按照规定采取有效措施防止土壤污染，未针对风险隐患采取相应措施，或者需要重点监管的尾矿库的运营、管理单位未进行土壤污染状况监测或者定期评估；
（五）建设和运行污水集中处理设施、固体废物处置设施，未依照法律法规和相关标准的要求采取有效措施防止土壤污染。
有前款规定行为之一的，处2万元以上20万元以下的罚款；有前款第二项至第五项规定行为之一，造成严重后果的，处20万元以上200万元以下的罚款。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_ab2f3d2a2ddd_56 := inBand 2000000 20000000
theorem rule_ab2f3d2a2ddd_56 (fen : Nat) :
    check_ab2f3d2a2ddd_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ab2f3d2a2ddd_56 1999999, check_ab2f3d2a2ddd_56 2000000, check_ab2f3d2a2ddd_56 20000000, check_ab2f3d2a2ddd_56 20000001) =
    (false, true, true, false) := by decide

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文
第二十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_d100e2576239_28 := reached 20240101
theorem rule_d100e2576239_28 (d : Nat) (h : check_d100e2576239_28 d) (later : Nat) (le : d ≤ later) :
    check_d100e2576239_28 later := reached_later h le
example : ¬ check_d100e2576239_28 20231231 ∧ check_d100e2576239_28 20240101 := by
  unfold check_d100e2576239_28 reached
  decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文
第二十条　有下列行为之一的，由县级以上水行政主管部门按规定的权限责令限期改正；逾期不改的，处以1000元以上10000元以下罚款；情节严重的，吊销取水许可证：
（一）未依照取水许可证规定超过限额取水；
（二）未按规定装置计量设施；
（三）拒绝提供取水量测定数据等有关资料或者提供假资料；
（四）终止取水而不办理取水许可证注销手续。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def check_edc736bcaab6_20 := inBand 100000 1000000
theorem rule_edc736bcaab6_20 (fen : Nat) :
    check_edc736bcaab6_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_edc736bcaab6_20 99999, check_edc736bcaab6_20 100000, check_edc736bcaab6_20 1000000, check_edc736bcaab6_20 1000001) =
    (false, true, true, false) := by decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文
第二十一条　有下列行为之一的，由县级以上地质矿产行政主管部门按规定的权限责令限期改正；逾期不改的，处以2000元以上20000元以下罚款；情节严重的，吊销勘查许可证、采矿许可证；造成地热水资源破坏的，赔偿损失，构成犯罪的，依法追究刑事责任。
（一）未依照地热资源地质勘查规范进行地热水资源勘查；
（二）承担无勘查许可证、采矿许可证的地热水资源勘查、开采工程项目施工、监理。
罚款区间 · 「2000元以上20000元以下罚款」
-/
def check_edc736bcaab6_21 := inBand 200000 2000000
theorem rule_edc736bcaab6_21 (fen : Nat) :
    check_edc736bcaab6_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_edc736bcaab6_21 199999, check_edc736bcaab6_21 200000, check_edc736bcaab6_21 2000000, check_edc736bcaab6_21 2000001) =
    (false, true, true, false) := by decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文
第十八条　违反本条例第九条规定，在勘查、开采矿产资源时，矿山地质环境保护设施未与矿山建设工程同时设计、同时施工、同时投入使用的，由国土资源行政主管部门责令限期改正，逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e38c14fe24de_18 := inBand 500000 5000000
theorem rule_e38c14fe24de_18 (fen : Nat) :
    check_e38c14fe24de_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e38c14fe24de_18 499999, check_e38c14fe24de_18 500000, check_e38c14fe24de_18 5000000, check_e38c14fe24de_18 5000001) =
    (false, true, true, false) := by decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文
第十九条　违反本条例第十二条第二款规定，对不进行恢复或者治理的责任人，由县级以上国土资源行政主管部门责令限期恢复或者治理；逾期不恢复或者不治理的，由国土资源行政主管部门组织恢复或者治理，所需费用由责任人承担，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e38c14fe24de_19 := inBand 1000000 5000000
theorem rule_e38c14fe24de_19 (fen : Nat) :
    check_e38c14fe24de_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e38c14fe24de_19 999999, check_e38c14fe24de_19 1000000, check_e38c14fe24de_19 5000000, check_e38c14fe24de_19 5000001) =
    (false, true, true, false) := by decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文
第二十一条　违反本条例第十六条第一款规定，侵占、毁损地质环境监测、保护设备和设施的，由县级以上国土资源行政主管部门责令限期改正，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e38c14fe24de_21 := inBand 200000 1000000
theorem rule_e38c14fe24de_21 (fen : Nat) :
    check_e38c14fe24de_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e38c14fe24de_21 199999, check_e38c14fe24de_21 200000, check_e38c14fe24de_21 1000000, check_e38c14fe24de_21 1000001) =
    (false, true, true, false) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第十九条　城市总体规划、镇总体规划实施过程中，确需进行不涉及总体规划强制性内容调整的局部修改时，由城乡规划主管部门报经本级人民政府同意后纳入总体规划的近期建设规划进行修改。修改后的近期建设规划经本级人民政府审查批准后30日内报总体规划审批机关备案。
日数余量 · 「30日内」
-/
def check_bba0e05a6b9b_19 := remaining .day 30
theorem rule_bba0e05a6b9b_19 (used : Nat) :
    (∃ r : Int, check_bba0e05a6b9b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bba0e05a6b9b_19 .day 29, check_bba0e05a6b9b_19 .day 30, check_bba0e05a6b9b_19 .day 31, check_bba0e05a6b9b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第二十三条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发选址意见书，并提交申请和地形图、选址论证报告等材料。
城乡规划主管部门受理后，应当书面征求有关部门的意见，有关部门应当在5个工作日内反馈书面意见。城乡规划主管部门应当自受理申请之日起20日内作出决定。符合条件和标准的，核发选址意见书；不符合条件和标准的，书面告知申请人并说明不予核发的理由。
工作日数余量 · 「5个工作日内」
-/
def check_bba0e05a6b9b_23 := remaining .workday 5
theorem rule_bba0e05a6b9b_23 (used : Nat) :
    (∃ r : Int, check_bba0e05a6b9b_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bba0e05a6b9b_23 .workday 4, check_bba0e05a6b9b_23 .workday 5, check_bba0e05a6b9b_23 .workday 6, check_bba0e05a6b9b_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第二十四条　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，建设单位在申请划拨建设用地前，应当向城乡规划主管部门申请办理建设用地规划许可证，并提交下列材料：
（一）书面申请；
（二）建设项目批准、核准或者备案文件；
（三）建设项目用地预审意见；
（四）建设用地及周边一定范围规定比例尺现状地形图。
城乡规划主管部门应当自受理申请之日起20日内作出决定。符合条件和标准的，核发许可证；不符合条件和标准的，书面告知申请人并说明不予许可的理由。
日数余量 · 「自受理申请之日起20日内」
-/
def check_bba0e05a6b9b_24 := remaining .day 20
theorem rule_bba0e05a6b9b_24 (used : Nat) :
    (∃ r : Int, check_bba0e05a6b9b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bba0e05a6b9b_24 .day 19, check_bba0e05a6b9b_24 .day 20, check_bba0e05a6b9b_24 .day 21, check_bba0e05a6b9b_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第二十五条　在城市、镇规划区内以出让方式提供国有土地使用权的建设项目，国土资源行政主管部门应当书面告知城乡规划主管部门提出建设用地规划条件。城乡规划主管部门应当在收到之日起20日内依据控制性详细规划提出出让地块的位置和面积、使用性质、开发强度、建筑风貌、配套建设的基础设施和公共服务设施、地下空间开发利用要求等规划条件，并作为国有土地使用权出让合同的组成部分。
以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当向城市、县人民政府城乡规划主管部门依法领取建设用地规划许可证。
规划条件不得擅自变更，确需变更规划条件的，需经城乡规划主管部门同意后书面告知国土资源行政主管部门，由国土资源行政主管部门重新签订出让合同。
取得规划条件满一年未出让国有土地使用权的，取得的规划条件自行失效。
日数余量 · 「20日内」
-/
def check_bba0e05a6b9b_25 := remaining .day 20
theorem rule_bba0e05a6b9b_25 (used : Nat) :
    (∃ r : Int, check_bba0e05a6b9b_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bba0e05a6b9b_25 .day 19, check_bba0e05a6b9b_25 .day 20, check_bba0e05a6b9b_25 .day 21, check_bba0e05a6b9b_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第三十条　在城市、县人民政府所在地镇规划区内进行农村住房建设的，由申请人向乡、镇人民政府提出办理乡村建设规划许可证的书面申请。申请书应当附具村民委员会签署的意见和申请人身份证、户口簿复印件，并按照本条例第二十九条第二款的规定办理。
在乡、其他镇和村庄规划区内进行农村住房建设，申请人办理乡村建设规划许可证应当向乡、镇人民政府提出书面申请。申请书应当附具村民委员会签署的意见和申请人居民身份证、户口簿复印件。农村统建住房项目可以统一提交申请，并附具参加统建住房农户名单及其户主签字确认的材料。
乡、镇人民政府应当在受理申请后20日内作出决定。符合条件和标准的，由乡、镇人民政府核发乡村建设规划许可证；不符合条件和标准的，书面告知申请人并说明不予许可的理由。
日数余量 · 「20日内」
-/
def check_bba0e05a6b9b_30 := remaining .day 20
theorem rule_bba0e05a6b9b_30 (used : Nat) :
    (∃ r : Int, check_bba0e05a6b9b_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bba0e05a6b9b_30 .day 19, check_bba0e05a6b9b_30 .day 20, check_bba0e05a6b9b_30 .day 21, check_bba0e05a6b9b_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第三十四条　建设单位应当按照规划条件进行建设，有下列情形之一的，城乡规划主管部门应当根据建设单位提出的规划许可变更申请，依法作出变更决定：
（一）因城乡规划修改而改变地块建设条件，无法按照原规划许可进行建设的；
（二）因历史文化古迹保护，地质灾害防治和基础设施、市政设施、公共服务设施的建设需要，以及其他涉及公共利益原因，造成地块范围和建设条件发生变化，无法按照原规划许可进行建设的；
（三）因不可抗力因素，在建设过程中确需对原规划许可进行变更的；
（四）因法律、法规和政策发生变化，确需对原规划许可进行变更的；
（五）在不改变控制性详细规划强制性内容的前提下，确需变更原规划许可的其他情形。
任一情形 · 「建设单位应当按照规划条件进行建设，有下列情形之一的，城乡规划主管部门应当根据建设单位提出的规划许可变更申请，依法作出变更决定：」
-/
def check_bba0e05a6b9b_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bba0e05a6b9b_34 (x1 x2 x3 x4 x5 : Bool) :
    check_bba0e05a6b9b_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bba0e05a6b9b_34, and_assoc]
example : (check_bba0e05a6b9b_34 false false false false false, check_bba0e05a6b9b_34 false false false false true, check_bba0e05a6b9b_34 true false false false false) =
    (false, true, true) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第四十五条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，并处建设工程造价5%以上10%以下的罚款。
有下列行为之一的，应当认定为前款规定的无法采取改正措施消除影响的情形：
（一）侵占城乡现状或者规划道路红线内用地、禁建区、城市公共绿地、居住小区绿地等各类绿地，以及市政设施和公共服务设施用地的；
（二）侵占交通、通信、电力、煤气、自来水和污水等线路用地和安全保护用地的；
（三）侵占消防、救护、地下防空等紧急通道的；
（四）侵占单位、居民小区、环卫等通道、出入口，影响通行的；
（五）位于水库、湖泊、河道以及水源保护地范围内和机场、国家储备库、危险品等易燃易爆仓库、军事用地安全控制区范围内的；
（六）阻碍无线电微波通道、有碍永久性测量标志或者其他有碍国家安全和国防设施的；
（七）侵入自然保护区、饮用水源保护区、风景名胜区、文物保护区、历史建筑保护区范围内的；
（八）不符合国家和省、州（市）有关标准、规范和规定的；
（九）严重影响城乡规划实施的其他情形。
任一情形 · 「有下列行为之一的，应当认定为前款规定的无法采取改正措施消除影响的情形：」
-/
def check_bba0e05a6b9b_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bba0e05a6b9b_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bba0e05a6b9b_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bba0e05a6b9b_45, and_assoc]
example : (check_bba0e05a6b9b_45 false false false false false false false false false, check_bba0e05a6b9b_45 false false false false false false false false true, check_bba0e05a6b9b_45 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第四十六条　在乡、村庄规划区内，违反规划进行建设，严重影响乡、村庄规划的，由乡、镇人民政府责令停止建设，限期拆除，逾期不拆除的依法拆除；尚可采取改正措施消除影响的，限期改正，并处以下罚款：
（一）形成建筑面积的，按照已形成全部建筑面积处以每平方米100元以上300元以下罚款；
（二）未形成建筑面积的，处以1000元以上3000元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_bba0e05a6b9b_46 := inBand 10000 30000
theorem rule_bba0e05a6b9b_46 (fen : Nat) :
    check_bba0e05a6b9b_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_bba0e05a6b9b_46 9999, check_bba0e05a6b9b_46 10000, check_bba0e05a6b9b_46 30000, check_bba0e05a6b9b_46 30001) =
    (false, true, true, false) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第四十七条　房屋所有人擅自改变建设工程规划许可证确定的房屋用途的，由城乡规划主管部门责令限期改正，没收违法所得，对个人处2000元以上2万元以下罚款，对单位处1万元以上10万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_bba0e05a6b9b_47 := inBand 200000 2000000
theorem rule_bba0e05a6b9b_47 (fen : Nat) :
    check_bba0e05a6b9b_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_bba0e05a6b9b_47 199999, check_bba0e05a6b9b_47 200000, check_bba0e05a6b9b_47 2000000, check_bba0e05a6b9b_47 2000001) =
    (false, true, true, false) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第四十八条　未经规划核实或者经规划核实不符合规划条件、不符合建设工程规划许可要求组织建设工程竣工验收的，由建设工程所在地县级人民政府城乡规划主管部门责令限期改正；逾期不改正的，处10万元以上30万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_bba0e05a6b9b_48 := inBand 10000000 30000000
theorem rule_bba0e05a6b9b_48 (fen : Nat) :
    check_bba0e05a6b9b_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_bba0e05a6b9b_48 9999999, check_bba0e05a6b9b_48 10000000, check_bba0e05a6b9b_48 30000000, check_bba0e05a6b9b_48 30000001) =
    (false, true, true, false) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第五条　从事房地产开发实行资格认证制度。
从事房地产开发的企业自取得营业执照之日起三十日内，持下列文件向省住房城乡建设行政主管部门申请办理资质证书：
（一）营业执照复印件；
（二）企业章程；
（三）企业法定代表人的身份证明；
（四）专业技术人员的资格证书和聘用合同；
（五）国家和省规定的其他文件。
省住房城乡建设行政主管部门应当自接到申请之日起十个工作日内予以答复。
日数余量 · 「自取得营业执照之日起三十日内」
-/
def check_0b2ce50a859b_5 := remaining .day 30
theorem rule_0b2ce50a859b_5 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_5 .day 29, check_0b2ce50a859b_5 .day 30, check_0b2ce50a859b_5 .day 31, check_0b2ce50a859b_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第十六条　转让房地产开发项目，转让人和受让人应当在土地使用权变更手续办理完毕之日起三十日内，持转让合同及有关证明文件到住房城乡建设行政主管部门办理备案手续。
房地产开发项目受让人从事房地产开发，应当先取得与所开发项目相适应的房地产开发资质证书。
日数余量 · 「三十日内」
-/
def check_0b2ce50a859b_16 := remaining .day 30
theorem rule_0b2ce50a859b_16 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_16 .day 29, check_0b2ce50a859b_16 .day 30, check_0b2ce50a859b_16 .day 31, check_0b2ce50a859b_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第十七条　商品房买卖双方应当签订由省住房城乡建设行政主管部门和省市场监督管理部门监制的《商品房买卖合同》。自合同签订之日起三十日内，销售方应当到房屋所在地的县（市、区）住房城乡建设行政主管部门备案。
依法成立的《商品房买卖合同》，当事人应当按照约定履行自己的义务，不得擅自变更或者解除合同。当事人一方违约的，受损害方有权要求其承担违约责任或者侵权责任。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_0b2ce50a859b_17 := remaining .day 30
theorem rule_0b2ce50a859b_17 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_17 .day 29, check_0b2ce50a859b_17 .day 30, check_0b2ce50a859b_17 .day 31, check_0b2ce50a859b_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第十八条　房地产开发项目转让时已经销售、预售商品房但未交付使用的，项目转让人应当及时以书面形式通知购房人。购房人自收到书面通知之日起三十日内有权提出解除原商品房买卖合同。
购房人在三十日内未提出解除商品房买卖合同的，项目转让人、受让人应当与购房人签订变更协议。项目受让人应当在变更协议签订之日起二十日内持项目转让人、购房人原签订的《商品房买卖合同》、变更协议到原《商品房买卖合同》登记机关办理变更手续。
除项目受让人与购房人另有约定外，原买卖合同中的各项约定不变。
日数余量 · 「自收到书面通知之日起三十日内」
-/
def check_0b2ce50a859b_18 := remaining .day 30
theorem rule_0b2ce50a859b_18 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_18 .day 29, check_0b2ce50a859b_18 .day 30, check_0b2ce50a859b_18 .day 31, check_0b2ce50a859b_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第十九条　房地产转让，转让方应当自转让合同签订之日起三十日内，向房屋所在地的县（市、区）住房城乡建设行政主管部门和土地行政主管部门如实申报成交价格。
日数余量 · 「自转让合同签订之日起三十日内」
-/
def check_0b2ce50a859b_19 := remaining .day 30
theorem rule_0b2ce50a859b_19 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_19 .day 29, check_0b2ce50a859b_19 .day 30, check_0b2ce50a859b_19 .day 31, check_0b2ce50a859b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第二十六条　房屋租赁（含转租）合同自签订之日起三十日内，房屋出租人应当持下列文件向房屋所在地的县（市、区）住房城乡建设行政主管部门办理房屋租赁登记备案手续：
（一）书面租赁合同；
（二）房屋所有权证书；
（三）当事人的身份证明文件；
（四）法律、法规、规章规定的其他证明文件及资料。
出租共有房屋的，还应当提交其他共有人同意出租的书面证明；转租房屋的还应当提交原租赁合同；出租代管房屋的，还应当提交委托代管人授权出租的书面证明。
日数余量 · 「自签订之日起三十日内」
-/
def check_0b2ce50a859b_26 := remaining .day 30
theorem rule_0b2ce50a859b_26 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b2ce50a859b_26 .day 29, check_0b2ce50a859b_26 .day 30, check_0b2ce50a859b_26 .day 31, check_0b2ce50a859b_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第三十三条　抵押合同变更或者终止，抵押人应当自变更或者终止之日起十五日内，到原登记机关办理变更或者终止手续。
日数余量 · 「自变更或者终止之日起十五日内」
-/
def check_0b2ce50a859b_33 := remaining .day 15
theorem rule_0b2ce50a859b_33 (used : Nat) :
    (∃ r : Int, check_0b2ce50a859b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0b2ce50a859b_33 .day 14, check_0b2ce50a859b_33 .day 15, check_0b2ce50a859b_33 .day 16, check_0b2ce50a859b_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第三十四条　违反本条例规定，未取得资质证书或者超越资质等级从事房地产开发、房地产交易的，由县级以上住房城乡建设行政主管部门责令限期改正，处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_0b2ce50a859b_34 := inBand 5000000 10000000
theorem rule_0b2ce50a859b_34 (fen : Nat) :
    check_0b2ce50a859b_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0b2ce50a859b_34 4999999, check_0b2ce50a859b_34 5000000, check_0b2ce50a859b_34 10000000, check_0b2ce50a859b_34 10000001) =
    (false, true, true, false) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第三十八条　违反本条例规定，未取得房地产价格评估机构资质从事房地产估价活动或者超越资质等级承揽估价业务的，出具的估价报告无效，由县级以上住房城乡建设行政主管部门给予警告，责令限期改正，并处1万元以上3万元以下的罚款；造成当事人损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_0b2ce50a859b_38 := inBand 1000000 3000000
theorem rule_0b2ce50a859b_38 (fen : Nat) :
    check_0b2ce50a859b_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b2ce50a859b_38 999999, check_0b2ce50a859b_38 1000000, check_0b2ce50a859b_38 3000000, check_0b2ce50a859b_38 3000001) =
    (false, true, true, false) := by decide

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文
第十七条　单位和个人有下列行为之一的，由县级以上人民政府土地行政主管部门责令退还非法占用的基本农田，限期拆除在非法占用基本农田上新建的建筑物和其他设施，并处占用的基本农田每平方米十五元以上三十元以下的罚款；对非法占用基本农田单位的直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任:
（一）未经批准或者采取欺骗手段骗取批准，非法占用基本农田的；
（二）超过批准数量，非法占用基本农田的；
（三）非法批准占用基本农田的；
（四）买卖或者以其他形式非法转让基本农田的。
罚款区间 · 「十五元以上三十元以下的罚款」
-/
def check_9db4b5cfef9b_17 := inBand 1500 3000
theorem rule_9db4b5cfef9b_17 (fen : Nat) :
    check_9db4b5cfef9b_17 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 1500 :=
  offset_iff 1500 3000 fen (by decide)
example : (check_9db4b5cfef9b_17 1499, check_9db4b5cfef9b_17 1500, check_9db4b5cfef9b_17 3000, check_9db4b5cfef9b_17 3001) =
    (false, true, true, false) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第四十四条　违反本条例第二十二条、第二十三条规定的，由县级以上人民政府生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_7174976d2d29_44 := inBand 2000000 20000000
theorem rule_7174976d2d29_44 (fen : Nat) :
    check_7174976d2d29_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7174976d2d29_44 1999999, check_7174976d2d29_44 2000000, check_7174976d2d29_44 20000000, check_7174976d2d29_44 20000001) =
    (false, true, true, false) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第四十五条　违反本条例第三十条第二项至第五项和第三十一条规定的，由县级以上人民政府住房城乡建设等主管部门按照职责责令改正，处1万元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7174976d2d29_45 := inBand 1000000 5000000
theorem rule_7174976d2d29_45 (fen : Nat) :
    check_7174976d2d29_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7174976d2d29_45 999999, check_7174976d2d29_45 1000000, check_7174976d2d29_45 5000000, check_7174976d2d29_45 5000001) =
    (false, true, true, false) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第四十六条　违反本条例第三十二条规定的，由县级以上人民政府确定的监督管理部门、海事管理机构责令改正，处2000元以上2万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_7174976d2d29_46 := inBand 200000 2000000
theorem rule_7174976d2d29_46 (fen : Nat) :
    check_7174976d2d29_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7174976d2d29_46 199999, check_7174976d2d29_46 200000, check_7174976d2d29_46 2000000, check_7174976d2d29_46 2000001) =
    (false, true, true, false) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第四十八条　违反本条例第三十六条、第三十七条第一款规定的，由县级以上人民政府生态环境等主管部门责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_7174976d2d29_48 := inBand 1000000 10000000
theorem rule_7174976d2d29_48 (fen : Nat) :
    check_7174976d2d29_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7174976d2d29_48 999999, check_7174976d2d29_48 1000000, check_7174976d2d29_48 10000000, check_7174976d2d29_48 10000001) =
    (false, true, true, false) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第三十八条　用人单位不依法参加失业保险、不按规定出具解除或者终止劳动、人事关系证明、不向职工公布失业保险费缴纳情况的，由劳动保障行政部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员处以1000元以上5000元以下的罚款，对单位处以2000元以上2万元以下的罚款。
用人单位向失业保险机构瞒报工资额或者职工人数的，由劳动保障行政部门责令改正，并对单位处瞒报工资总额1倍以上3倍以下的罚款。
用人单位因前款规定情形，造成失业人员未能享受失业保险待遇的，由劳动保障行政部门责令用人单位按照失业人员应当领取的失业保险金给予其一次性经济赔偿。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_5613db692789_38 := inBand 100000 500000
theorem rule_5613db692789_38 (fen : Nat) :
    check_5613db692789_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5613db692789_38 99999, check_5613db692789_38 100000, check_5613db692789_38 500000, check_5613db692789_38 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
