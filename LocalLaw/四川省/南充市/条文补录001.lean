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

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文
第二十四条　禁止下列畜禽养殖、水产养殖、屠宰等破坏生态环境的行为：
（一）在嘉陵江干流两百米内的陆域建立畜禽养殖场（小区）、发展养殖专业户，以上距离内有分水岭的以分水岭为界；
（二）除以提升安全、生态环境保护水平为目的的改建外，在嘉陵江干流两百米、一级支流一百米内的陆域新建、改建、扩建屠宰加工场（厂）；
（三）在嘉陵江干支流以及湖库从事网箱（围堰）养殖；
（四）以向水体投放化肥、粪便、动物尸体（肢体、内脏）、动物源性饲料等污染水体的方式从事水产养殖；
（五）未采取防扬散、防流失、防渗漏等措施露天存放处理畜禽粪便，或者利用未做雨污分流、无防渗、无防外溢措施的坑、塘、堰等储存畜禽粪便、污水以及其他废弃物；
（六）未按照国家和省级有关规定处理水产养殖底沉积物，或者将未达到排放标准的水产养殖尾水排向水体或者土壤；
（七）未按照规定将肥料等农业投入品的包装废弃物或者农用薄膜及时回收，或者未按照规定将农药包装废弃物及时交由专门的机构或者组织进行无害化处理；
（八）法律法规禁止的其他行为。
禁止行为 · 「禁止下列畜禽养殖、水产养殖、屠宰等破坏生态环境的行为：」
-/
def check_ca9bca9bef45_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ca9bca9bef45_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ca9bca9bef45_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ca9bca9bef45_24, and_assoc]
example : (check_ca9bca9bef45_24 false false false false false false false false, check_ca9bca9bef45_24 false false false false false false false true, check_ca9bca9bef45_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文
第六十一条　市人民政府制定的规章应当自公布之日起三十日内报市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等，并附有关法律、法规、规章等制定依据，规章制定机关应当按照规定的要求报送纸质备案材料及其电子文本。
日数余量 · 「自公布之日起三十日内」
-/
def check_d463517bf8b4_61 := remaining .day 30
theorem rule_d463517bf8b4_61 (used : Nat) :
    (∃ r : Int, check_d463517bf8b4_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d463517bf8b4_61 .day 29, check_d463517bf8b4_61 .day 30, check_d463517bf8b4_61 .day 31, check_d463517bf8b4_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文
第六十四条　市人民代表大会有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府制定的规章同宪法、法律、法规等上位法相抵触的，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当自收到书面审查意见之日起三十日内提出是否修改或者废止的意见，并向市人民代表大会法制委员会和有关的专门委员会、常务委员会法制工作机构反馈。
日数余量 · 「自收到书面审查意见之日起三十日内」
-/
def check_d463517bf8b4_64 := remaining .day 30
theorem rule_d463517bf8b4_64 (used : Nat) :
    (∃ r : Int, check_d463517bf8b4_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d463517bf8b4_64 .day 29, check_d463517bf8b4_64 .day 30, check_d463517bf8b4_64 .day 31, check_d463517bf8b4_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文
第七十四条　制定或者修改的地方性法规实施满两年的，市人民政府及其有关法规实施部门应当在期满之日起九十日内向市人民代表大会常务委员会书面报告法规实施情况。
日数余量 · 「九十日内」
-/
def check_d463517bf8b4_74 := remaining .day 90
theorem rule_d463517bf8b4_74 (used : Nat) :
    (∃ r : Int, check_d463517bf8b4_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d463517bf8b4_74 .day 89, check_d463517bf8b4_74 .day 90, check_d463517bf8b4_74 .day 91, check_d463517bf8b4_74 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文
第三十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4b4f180cab7f_38 := reached 20220101
theorem rule_4b4f180cab7f_38 (d : Nat) (h : check_4b4f180cab7f_38 d) (later : Nat) (le : d ≤ later) :
    check_4b4f180cab7f_38 later := reached_later h le
example : ¬ check_4b4f180cab7f_38 20211231 ∧ check_4b4f180cab7f_38 20220101 := by
  unfold check_4b4f180cab7f_38 reached
  decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十二条　城市绿地中的树木妨碍城市管线安全、交通安全、建（构）筑物安全需要修剪的，设施管理部门应当向城市园林绿化主管部门提出申请，由城市园林绿化主管部门统一组织修剪。
因不可抗力致使树木危及人员、管线及其他设施安全的紧急情况，相关部门可以先行排除危害，并在三个工作日内向城市园林绿化主管部门报告。
工作日数余量 · 「三个工作日内」
-/
def check_76e0923632b9_22 := remaining .workday 3
theorem rule_76e0923632b9_22 (used : Nat) :
    (∃ r : Int, check_76e0923632b9_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_76e0923632b9_22 .workday 2, check_76e0923632b9_22 .workday 3, check_76e0923632b9_22 .workday 4, check_76e0923632b9_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十五条　禁止在自然山体、风景林地、滨河绿带、公园绿地等城市绿地内从事下列行为：
（一）擅自采摘花果枝叶、掘取树根、剥取树皮；
（二）依树搭建或者在树木及绿化设施上拴挂、钉钉、刻划、晾晒衣物、涂抹、粘贴宣传品；
（三）堆放物品、倾倒垃圾，祭祀、焚烧物品；
（四）向树穴、树池内倾倒热水、油污、酸碱性物质等妨害树木正常生长的物质；
（五）跳广场舞、停放车辆、烧烤露营等踩踏毁损草坪的行为；
（六）种植农作物或者饲养家禽家畜；
（七）擅自设置营业摊点、广告设施，建造坟墓；
（八）乱倒乱堆建筑渣土；
（九）未经许可修建建（构）筑物；
（十）未经许可从事开山、采石、开垦林地等开采活动；
（十一）其他损毁城市绿地和绿化设施的行为。
禁止行为 · 「禁止在自然山体、风景林地、滨河绿带、公园绿地等城市绿地内从事下列行为：」
-/
def check_76e0923632b9_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_76e0923632b9_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_76e0923632b9_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_76e0923632b9_25, and_assoc]
example : (check_76e0923632b9_25 false false false false false false false false false false false, check_76e0923632b9_25 false false false false false false false false false false true, check_76e0923632b9_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十八条　违反本条例第十九条规定，建设单位未在该项目的显著位置公示绿地平面图的，责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_76e0923632b9_28 := inBand 500000 1000000
theorem rule_76e0923632b9_28 (fen : Nat) :
    check_76e0923632b9_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_76e0923632b9_28 499999, check_76e0923632b9_28 500000, check_76e0923632b9_28 1000000, check_76e0923632b9_28 1000001) =
    (false, true, true, false) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第二十九条　违反本条例第二十一条规定，未按照国家、省、市绿化养护技术规范和标准养护管理的，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_76e0923632b9_29 := inBand 100000 500000
theorem rule_76e0923632b9_29 (fen : Nat) :
    check_76e0923632b9_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_76e0923632b9_29 99999, check_76e0923632b9_29 100000, check_76e0923632b9_29 500000, check_76e0923632b9_29 500001) =
    (false, true, true, false) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第三十二条　违反本条例第二十五条规定，损毁城市绿地及绿化设施的，给予批评教育，责令停止侵害、限期改正；造成损失的，责令赔偿损失，并按照下列规定给予处罚：
（一）违反第一、第二、第三项规定的，处以五十元罚款；
（二）违反第四、第五、第六项规定的，处以一百元以上二百元以下罚款；
（三）违反第七项规定，擅自设置营业摊点、广告设施或者建造坟墓的，处以二百元以上五百元以下罚款；
（四）违反第八、第九、第十项规定，乱倒乱堆建筑渣土、未经许可修建建（构）筑物或者未经许可从事开山、采石、开垦林地等开采活动的，处以造成损害价值的一至五倍罚款；
（五）违反第十一项规定，损毁绿化设施的，可以处二千元以上一万元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_76e0923632b9_32 := inBand 10000 20000
theorem rule_76e0923632b9_32 (fen : Nat) :
    check_76e0923632b9_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_76e0923632b9_32 9999, check_76e0923632b9_32 10000, check_76e0923632b9_32 20000, check_76e0923632b9_32 20001) =
    (false, true, true, false) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第二十二条　禁止下列影响城市景观风貌的违法建设行为：
（一）擅自在嘉陵江及其支流沿岸、城市道路、城市公园、城市广场、城市绿地、风景名胜区、历史文化街区等区域进行建设；
（二）擅自在城市景观风貌重点管控区域内的建筑搭建附属用房及设施；
（三）擅自在建筑外墙搭建建（构）筑物；
（四）擅自在建筑屋顶搭建彩钢棚、玻璃房等建（构）筑物；
（五）其他影响城市景观风貌的违法建设行为。
禁止行为 · 「禁止下列影响城市景观风貌的违法建设行为：」
-/
def check_cff42ec3936d_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cff42ec3936d_22 (x1 x2 x3 x4 x5 : Bool) :
    check_cff42ec3936d_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cff42ec3936d_22, and_assoc]
example : (check_cff42ec3936d_22 false false false false false, check_cff42ec3936d_22 false false false false true, check_cff42ec3936d_22 true false false false false) =
    (false, true, true) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第二十七条　山体景观风貌保护范围内，禁止从事下列行为：
（一）擅自占用林地或者超出批准范围占用山体；
（二）擅自改变山体土地用途性质；
（三）擅自挖山、填沟等整体性损毁或者破坏山脉自然形态；
（四）开矿、采石、取土、开垦等破坏山体完整性和原貌；
（五）未经规划许可或者违反规划许可修建建（构）筑物；
（六）擅自砍伐林木、猎捕野生动物、采挖野生植物；
（七）擅自倾倒、堆放、填埋、焚烧生活垃圾、建筑垃圾、工业固体废物和危险废物等废弃物；
（八）烧荒、烧秸秆、野炊等野外用火；
（九）其他破坏山体及其生态环境的行为。
禁止行为 · 「山体景观风貌保护范围内，禁止从事下列行为：」
-/
def check_cff42ec3936d_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cff42ec3936d_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cff42ec3936d_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cff42ec3936d_27, and_assoc]
example : (check_cff42ec3936d_27 false false false false false false false false false, check_cff42ec3936d_27 false false false false false false false false true, check_cff42ec3936d_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第三十六条　江河景观风貌保护范围内，禁止从事下列行为：
（一）倾倒生活垃圾、建筑垃圾、工业固体废物和危险废物等废弃物；
（二）排放未经处理或者处理未达标的废水、污水、油类、酸液和碱液等有毒有害液体；
（三）电鱼、毒鱼等非法捕捞；
（四）丢弃动物尸体，排放未经处理的畜禽养殖废弃物；
（五）其他破坏江河景观风貌的行为。
禁止行为 · 「江河景观风貌保护范围内，禁止从事下列行为：」
-/
def check_cff42ec3936d_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cff42ec3936d_36 (x1 x2 x3 x4 x5 : Bool) :
    check_cff42ec3936d_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cff42ec3936d_36, and_assoc]
example : (check_cff42ec3936d_36 false false false false false, check_cff42ec3936d_36 false false false false true, check_cff42ec3936d_36 true false false false false) =
    (false, true, true) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第四十五条　市、市辖区人民政府应当加强对古树名木的保护，禁止下列损害古树名木的行为：
（一）擅自砍伐；
（二）擅自移植；
（三）刻划、钉钉、攀爬、折枝、挖根、剥损树皮，在古树名木上缠绕、悬挂重物或者以树干为支撑物；
（四）在古树名木保护范围内非通透性硬化地面、敷设管线、架设电线、挖坑取土、非保护性填土、烧火、排烟、采石取沙、倾倒污水垃圾、堆放或者倾倒易燃易爆、有毒有害物品；
（五）其他损害古树名木正常生长的行为。
禁止行为 · 「市、市辖区人民政府应当加强对古树名木的保护，禁止下列损害古树名木的行为：」
-/
def check_cff42ec3936d_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cff42ec3936d_45 (x1 x2 x3 x4 x5 : Bool) :
    check_cff42ec3936d_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cff42ec3936d_45, and_assoc]
example : (check_cff42ec3936d_45 false false false false false, check_cff42ec3936d_45 false false false false true, check_cff42ec3936d_45 true false false false false) =
    (false, true, true) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第六十条　违反本条例第二十七条第七项规定，按照下列规定予以处罚：
1.  在山体保护范围内倾倒、堆放、焚烧生活垃圾，由市辖区以上地方人民政府环境卫生主管部门责令改正，对单位处五万元以上五十万元以下的罚款，没收违法所得；对个人处一百元以上五百元以下的罚款，没收违法所得。
（二）在山体保护范围内倾倒建筑垃圾，由市辖区以上地方人民政府环境卫生主管部门责令改正，对单位处十万元以上一百万元以下的罚款，没收违法所得。
（三）在山体保护范围内倾倒、堆放工业固体废物，由市、市辖区人民政府生态环境主管部门责令改正，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
（四）在山体保护范围内倾倒、堆放危险废物，由市、市辖区人民政府生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下的罚款，所需处置费用不足二十万元的，按二十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_cff42ec3936d_60 := inBand 5000000 50000000
theorem rule_cff42ec3936d_60 (fen : Nat) :
    check_cff42ec3936d_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cff42ec3936d_60 4999999, check_cff42ec3936d_60 5000000, check_cff42ec3936d_60 50000000, check_cff42ec3936d_60 50000001) =
    (false, true, true, false) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第六十一条　违反本条例第四十九条规定，损坏或者擅自迁移、拆除历史建筑的，由市、市辖区人民政府自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市、市辖区人民政府自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_cff42ec3936d_61 := inBand 20000000 50000000
theorem rule_cff42ec3936d_61 (fen : Nat) :
    check_cff42ec3936d_61 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_cff42ec3936d_61 19999999, check_cff42ec3936d_61 20000000, check_cff42ec3936d_61 50000000, check_cff42ec3936d_61 50000001) =
    (false, true, true, false) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第六十七条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_cff42ec3936d_67 := reached 20210601
theorem rule_cff42ec3936d_67 (d : Nat) (h : check_cff42ec3936d_67 d) (later : Nat) (le : d ≤ later) :
    check_cff42ec3936d_67 later := reached_later h le
example : ¬ check_cff42ec3936d_67 20210531 ∧ check_cff42ec3936d_67 20210601 := by
  unfold check_cff42ec3936d_67 reached
  decide

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文
第三十四条　违反本条例第十七条第二款规定，擅自设置、撤除道路停车泊位或者设置障碍影响道路停车泊位使用的，由公安机关交通管理部门责令改正；拒不改正的，处以五百元的罚款。
违反本条例第十七条第三款规定的机动车停放规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告；机动车驾驶人不在现场或者虽在现场但拒绝改正，妨碍其他车辆、行人通行的，处以二十元以上二百元以下的罚款，并可以将车辆拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_6e3f3fc1d996_34 := inBand 2000 20000
theorem rule_6e3f3fc1d996_34 (fen : Nat) :
    check_6e3f3fc1d996_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_6e3f3fc1d996_34 1999, check_6e3f3fc1d996_34 2000, check_6e3f3fc1d996_34 20000, check_6e3f3fc1d996_34 20001) =
    (false, true, true, false) := by decide

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文
第三十九条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_6e3f3fc1d996_39 := reached 20190301
theorem rule_6e3f3fc1d996_39 (d : Nat) (h : check_6e3f3fc1d996_39 d) (later : Nat) (le : d ≤ later) :
    check_6e3f3fc1d996_39 later := reached_later h le
example : ¬ check_6e3f3fc1d996_39 20190228 ∧ check_6e3f3fc1d996_39 20190301 := by
  unfold check_6e3f3fc1d996_39 reached
  decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第十四条　禁止下列影响城镇环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢烟蒂、瓜果皮核、纸屑、口香糖、饮料瓶（罐）、塑料袋及食品包装物等废弃物；
（三）从室内、车内、船内向外抛弃废弃物；
（四）在非指定场所抛撒、焚烧冥纸等祭祀用品以及燃放烟花爆竹；
（五）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧树叶、枯草或者其他废弃物；
（六）在道路、广场等露天场所屠宰畜禽等动物；
（七）其他影响城镇环境卫生的行为。
禁止行为 · 「禁止下列影响城镇环境卫生的行为：」
-/
def check_421bb1e539e8_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_421bb1e539e8_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_421bb1e539e8_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_421bb1e539e8_14, and_assoc]
example : (check_421bb1e539e8_14 false false false false false false false, check_421bb1e539e8_14 false false false false false false true, check_421bb1e539e8_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第四十四条　违反本条例第十六条规定，经营主体属于单位的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
经营主体属于个人的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_421bb1e539e8_44 := inBand 10000000 100000000
theorem rule_421bb1e539e8_44 (fen : Nat) :
    check_421bb1e539e8_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_421bb1e539e8_44 9999999, check_421bb1e539e8_44 10000000, check_421bb1e539e8_44 100000000, check_421bb1e539e8_44 100000001) =
    (false, true, true, false) := by decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第四十五条　违反本条例第十八条规定，从事车辆清洗和修理、废品收购以及水产品经营等活动，导致污水外流和垃圾向外散落，对环境卫生造成影响的，责令改正，处二百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_421bb1e539e8_45 := inBand 20000 100000
theorem rule_421bb1e539e8_45 (fen : Nat) :
    check_421bb1e539e8_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_421bb1e539e8_45 19999, check_421bb1e539e8_45 20000, check_421bb1e539e8_45 100000, check_421bb1e539e8_45 100001) =
    (false, true, true, false) := by decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第四十六条　违反本条例第十九条规定，室外活动结束后未及时清除垃圾、移走垃圾收集设施和移动厕所，对环境卫生造成影响的，责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_421bb1e539e8_46 := inBand 50000 500000
theorem rule_421bb1e539e8_46 (fen : Nat) :
    check_421bb1e539e8_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_421bb1e539e8_46 49999, check_421bb1e539e8_46 50000, check_421bb1e539e8_46 500000, check_421bb1e539e8_46 500001) =
    (false, true, true, false) := by decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第四十七条　违反本条例第二十九条规定，从事餐厨废弃物处置的单位其转运餐厨废弃物的集散点、储存场地及设施不符合环境卫生要求的，责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_421bb1e539e8_47 := inBand 100000 1000000
theorem rule_421bb1e539e8_47 (fen : Nat) :
    check_421bb1e539e8_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_421bb1e539e8_47 99999, check_421bb1e539e8_47 100000, check_421bb1e539e8_47 1000000, check_421bb1e539e8_47 1000001) =
    (false, true, true, false) := by decide

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文
第三十八条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_8d200477b451_38 := reached 20251201
theorem rule_8d200477b451_38 (d : Nat) (h : check_8d200477b451_38 d) (later : Nat) (le : d ≤ later) :
    check_8d200477b451_38 later := reached_later h le
example : ¬ check_8d200477b451_38 20251130 ∧ check_8d200477b451_38 20251201 := by
  unfold check_8d200477b451_38 reached
  decide

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文
第十九条　在朱德纪念地内禁止下列行为：
（一）从事开山、采石、挖砂取土、围湖造田、掘矿开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）采伐、毁坏或者擅自移植古树名木；
（三）损毁、占用消防通道、应急通道；
（四）擅自架设、铺设电线电缆；
（五）在禁火区域内吸烟、生火、烧香点蜡、燃放烟花爆竹，焚烧秸秆、垃圾、杂物，放飞带有明火的空中飘移物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在朱德纪念地内禁止下列行为：」
-/
def check_2e0867b974c7_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2e0867b974c7_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2e0867b974c7_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2e0867b974c7_19, and_assoc]
example : (check_2e0867b974c7_19 false false false false false false, check_2e0867b974c7_19 false false false false false true, check_2e0867b974c7_19 true false false false false false) =
    (false, true, true) := by decide

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文
第三十六条　违反本条例第二十六条第一项、第二项、第三项规定的，由城市管理部门或者其他有关部门依法责令改正，限期恢复原状或者采取其他补救措施；逾期不改正或者不采取补救措施的，按照下列规定处罚：
（一）损坏或者擅自移动海绵设施区域的警示标识，处二百元以上五百元以下罚款；
（二）损坏或者擅自移动海绵设施区域的监测预警装置，处一万元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款；
（三）损坏或者擅自挖掘、拆除、改动、占用海绵设施，向海绵设施倾倒垃圾、渣土、施工泥浆、粪污等易堵塞物，影响海绵设施正常安全运行的，按照《中华人民共和国固体废物污染环境防治法》《城市道路管理条例》《城镇排水与污水处理条例》《南充市城市园林绿化条例》等法律法规予以处罚。
违反本条例第二十六条第四项规定，由相关部门根据《中华人民共和国治安管理处罚法》《中华人民共和国固体废物污染环境防治法》《城镇排水与污水处理条例》等法律法规予以处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_5e3af66f11c0_36 := inBand 20000 50000
theorem rule_5e3af66f11c0_36 (fen : Nat) :
    check_5e3af66f11c0_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5e3af66f11c0_36 19999, check_5e3af66f11c0_36 20000, check_5e3af66f11c0_36 50000, check_5e3af66f11c0_36 50001) =
    (false, true, true, false) := by decide

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文
第三十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_5e3af66f11c0_38 := reached 20230701
theorem rule_5e3af66f11c0_38 (d : Nat) (h : check_5e3af66f11c0_38 d) (later : Nat) (le : d ≤ later) :
    check_5e3af66f11c0_38 later := reached_later h le
example : ¬ check_5e3af66f11c0_38 20230630 ∧ check_5e3af66f11c0_38 20230701 := by
  unfold check_5e3af66f11c0_38 reached
  decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第二十二条　一个物业服务区域应当且只能开立一个业主共有资金账户，业主委员会、物业服务人不得以个人名义开立业主共有资金账户，业主共有资金不得存入私人账户。
前期物业服务期间，物业服务人应当设立业主共有资金专门账户，存入代收的前期业主共有资金。业主委员会设立业主共有资金账户后十五日内，前期物业服务人应当将业主共有资金转入业主共有资金账户，并注销业主共有资金专门账户。
日数余量 · 「十五日内」
-/
def check_9f4dbcbcf9e2_22 := remaining .day 15
theorem rule_9f4dbcbcf9e2_22 (used : Nat) :
    (∃ r : Int, check_9f4dbcbcf9e2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9f4dbcbcf9e2_22 .day 14, check_9f4dbcbcf9e2_22 .day 15, check_9f4dbcbcf9e2_22 .day 16, check_9f4dbcbcf9e2_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第四十一条　物业服务人违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定予以处罚：
（一）违反本条例第二十二条第一款规定，以个人名义开立业主共有资金账户、将业主共有资金存入私人账户的，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款；有违法所得的，没收违法所得；给业主造成损失的，依法承担赔偿责任；
（二）违反本条例第二十三条第二款规定，拒绝或者阻碍对业主共有资金进行财务审计的，责令立即改正；拒不改正的，处一万元以上五万元以下罚款；
（三）违反本条例第二十六条第一款规定，无正当理由阻止装饰装修人员和材料进出物业服务区域，阻止装饰装修施工的，或者向业主、物业使用人指定装饰装修施工单位、材料供应商以及材料搬运人员的，责令立即改正；拒不改正的，处一万元以上五万元以下罚款；给业主、物业使用人造成损失的，依法承担赔偿责任。
任一情形 · 「物业服务人违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定予以处罚：」
-/
def check_9f4dbcbcf9e2_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9f4dbcbcf9e2_41 (x1 x2 x3 : Bool) :
    check_9f4dbcbcf9e2_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9f4dbcbcf9e2_41, and_assoc]
example : (check_9f4dbcbcf9e2_41 false false false, check_9f4dbcbcf9e2_41 false false true, check_9f4dbcbcf9e2_41 true false false) =
    (false, true, true) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第四十二条　建设单位违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定予以处罚：
（一）违反本条例第二十七条规定，未在房屋销售现场公示车位（库）的规划配建数量、位置、租售价格等信息的，或者未公开各物业类型（区域）的车位（库）配置情况的，责令改正；拒不改正的，处二万元以上十万元以下罚款；
（二）违反本条例第二十八条第二款规定，不公开未出售或者未附赠的车位（库）信息的，或者拒绝业主要求承租车位（库）的，或者每次出租给业主以外的单位或者个人期限超过十二个月的，责令改正；拒不改正的，处五万元以上十万元以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定予以处罚：」
-/
def check_9f4dbcbcf9e2_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9f4dbcbcf9e2_42 (x1 x2 : Bool) :
    check_9f4dbcbcf9e2_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9f4dbcbcf9e2_42]
example : (check_9f4dbcbcf9e2_42 false false, check_9f4dbcbcf9e2_42 false true, check_9f4dbcbcf9e2_42 true false) =
    (false, true, true) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第四十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_9f4dbcbcf9e2_44 := reached 20240701
theorem rule_9f4dbcbcf9e2_44 (d : Nat) (h : check_9f4dbcbcf9e2_44 d) (later : Nat) (le : d ≤ later) :
    check_9f4dbcbcf9e2_44 later := reached_later h le
example : ¬ check_9f4dbcbcf9e2_44 20240630 ∧ check_9f4dbcbcf9e2_44 20240701 := by
  unfold check_9f4dbcbcf9e2_44 reached
  decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第四十一条　违反本条例第二十条规定的，产生生活垃圾的单位和个人未将生活垃圾分类投放到指定容器或者站（点）的，由城市管理主管部门责令改正，情节严重的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上两百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5c8363c90964_41 := inBand 5000000 50000000
theorem rule_5c8363c90964_41 (fen : Nat) :
    check_5c8363c90964_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5c8363c90964_41 4999999, check_5c8363c90964_41 5000000, check_5c8363c90964_41 50000000, check_5c8363c90964_41 50000001) =
    (false, true, true, false) := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第四十三条　生活垃圾收集、运输单位有下列违法情形之一的，由城市管理主管部门责令限期改正；逾期不改正的，没收违法所得，按照以下规定处罚：
（一）违反本条例第二十三条第二项、第五项规定，未按照规定的时间、地点、频次、线路将生活垃圾分类收集、密闭运输至符合规定的转运、处置场所的，将非生活垃圾混入生活垃圾或者将已分类的生活垃圾混合进行收集、运输的，处五千元以上五万元以下罚款；
（二）违反本条例第二十三条第六项规定，未建立管理台账的，处一千元以上一万元以下罚款；
（三）违反本条例第二十六条规定，未按照国家有关规定取得收集、运输服务许可，或者未遵行有关技术标准、行业规范、操作规程的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5c8363c90964_43 := inBand 500000 5000000
theorem rule_5c8363c90964_43 (fen : Nat) :
    check_5c8363c90964_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5c8363c90964_43 499999, check_5c8363c90964_43 500000, check_5c8363c90964_43 5000000, check_5c8363c90964_43 5000001) =
    (false, true, true, false) := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第四十四条　生活垃圾处理单位有下列违法情形之一的，由城市管理主管部门责令限期改正；逾期不改正的，按照以下规定处罚：
（一）违反本条例第二十五条第五项规定，未建立管理台账或者未按照要求报送台账的，处二千元以上二万元以下罚款；
（二）违反本条例第二十五条第六项规定，将已经分类收集、运输的生活垃圾混合处理的，处二万元以上十万元以下罚款；
（三）违反本条例第二十六规定，未按照国家有关规定取得处置服务许可，或者未遵行有关技术标准、行业规范、操作规程的，处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_5c8363c90964_44 := inBand 200000 2000000
theorem rule_5c8363c90964_44 (fen : Nat) :
    check_5c8363c90964_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5c8363c90964_44 199999, check_5c8363c90964_44 200000, check_5c8363c90964_44 2000000, check_5c8363c90964_44 2000001) =
    (false, true, true, false) := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第四十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_5c8363c90964_46 := reached 20250301
theorem rule_5c8363c90964_46 (d : Nat) (h : check_5c8363c90964_46 d) (later : Nat) (le : d ≤ later) :
    check_5c8363c90964_46 later := reached_later h le
example : ¬ check_5c8363c90964_46 20250228 ∧ check_5c8363c90964_46 20250301 := by
  unfold check_5c8363c90964_46 reached
  decide

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_fc50e20508c1_42 := reached 20230101
theorem rule_fc50e20508c1_42 (d : Nat) (h : check_fc50e20508c1_42 d) (later : Nat) (le : d ≤ later) :
    check_fc50e20508c1_42 later := reached_later h le
example : ¬ check_fc50e20508c1_42 20221231 ∧ check_fc50e20508c1_42 20230101 := by
  unfold check_fc50e20508c1_42 reached
  decide

end LocalLaw.Supplement
