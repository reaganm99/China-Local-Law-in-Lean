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

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文
第三十一条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_39234059e347_31 := reached 20240201
theorem rule_39234059e347_31 (d : Nat) (h : check_39234059e347_31 d) (later : Nat) (le : d ≤ later) :
    check_39234059e347_31 later := reached_later h le
example : ¬ check_39234059e347_31 20240131 ∧ check_39234059e347_31 20240201 := by
  unfold check_39234059e347_31 reached
  decide

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文
第三十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_2e46446fe4ad_31 := reached 20251001
theorem rule_2e46446fe4ad_31 (d : Nat) (h : check_2e46446fe4ad_31 d) (later : Nat) (le : d ≤ later) :
    check_2e46446fe4ad_31 later := reached_later h le
example : ¬ check_2e46446fe4ad_31 20250930 ∧ check_2e46446fe4ad_31 20251001 := by
  unfold check_2e46446fe4ad_31 reached
  decide

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文
第三十三条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_80f3ed62bca2_33 := reached 20211201
theorem rule_80f3ed62bca2_33 (d : Nat) (h : check_80f3ed62bca2_33 d) (later : Nat) (le : d ≤ later) :
    check_80f3ed62bca2_33 later := reached_later h le
example : ¬ check_80f3ed62bca2_33 20211130 ∧ check_80f3ed62bca2_33 20211201 := by
  unfold check_80f3ed62bca2_33 reached
  decide

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_485ca466dd1f_36 := reached 20250101
theorem rule_485ca466dd1f_36 (d : Nat) (h : check_485ca466dd1f_36 d) (later : Nat) (le : d ≤ later) :
    check_485ca466dd1f_36 later := reached_later h le
example : ¬ check_485ca466dd1f_36 20241231 ∧ check_485ca466dd1f_36 20250101 := by
  unfold check_485ca466dd1f_36 reached
  decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文
第四十七条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_689b32c685c6_47 := remaining .day 15
theorem rule_689b32c685c6_47 (used : Nat) :
    (∃ r : Int, check_689b32c685c6_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_689b32c685c6_47 .day 14, check_689b32c685c6_47 .day 15, check_689b32c685c6_47 .day 16, check_689b32c685c6_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文
第五十二条　法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
地方性法规解释作出后，应当在十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_689b32c685c6_52 := remaining .day 15
theorem rule_689b32c685c6_52 (used : Nat) :
    (∃ r : Int, check_689b32c685c6_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_689b32c685c6_52 .day 14, check_689b32c685c6_52 .day 15, check_689b32c685c6_52 .day 16, check_689b32c685c6_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第十六条　在品清湖海域禁止下列行为：
（一）新建入海排污口；
（二）非法围海、填海；
（三）非法采挖海砂；
（四）擅自倾倒生活垃圾、建筑垃圾、工业废渣等废弃物；
（五）船舶及相关作业违反规定排放船舶垃圾、生活污水、含油污水、含有毒有害物质污水、废气等污染物，废弃物，压载水及其他有害物质；
（六）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，违反关于禁渔区、禁渔期的规定进行捕捞的，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞或者渔获物中幼鱼超过规定比例；
（七）以筑池、网箱、浮筏等方式非法占用品清湖海域从事渔业养殖活动；
（八）法律法规规定的其他违法行为。
禁止行为 · 「在品清湖海域禁止下列行为：」
-/
def check_413127287423_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_413127287423_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_413127287423_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_413127287423_16, and_assoc]
example : (check_413127287423_16 false false false false false false false false, check_413127287423_16 false false false false false false false true, check_413127287423_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第十七条　在品清湖沿岸陆域影响区禁止下列行为：
（一）向品清湖海域排放油类、酸液、碱液和剧毒废液；
（二）在岸滩弃置、堆放和处理固体废弃物；
（三）企业事业单位和其他生产经营者未依法取得排污许可证或者不按照排污许可证的要求排放污染物；
（四）擅自关闭、闲置、拆除生活垃圾集中转运、处置设施；
（五）擅自在山体采石、挖砂、取土、采伐林木、烧山毁林、建造坟墓；
（六）法律法规规定的其他违法行为。
禁止行为 · 「在品清湖沿岸陆域影响区禁止下列行为：」
-/
def check_413127287423_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_413127287423_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_413127287423_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_413127287423_17, and_assoc]
example : (check_413127287423_17 false false false false false false, check_413127287423_17 false false false false false true, check_413127287423_17 true false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第二十九条　违反本条例第十七条规定，由相关主管部门按照下列规定予以处罚：
（一）向品清湖海域排放油类、酸液、碱液，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施，情节严重的，报经有批准权的人民政府批准，责令停业、关闭。向品清湖海域排放剧毒废液，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二十万元以上二百万元以下的罚款，可以责令采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
（二）在岸滩弃置、堆放、处理固体废物，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。个人擅自在岸滩弃置、堆放和处理生活垃圾的，按次处一百元以上一千元以下的罚款。
（三）企业事业单位和其他生产经营者未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关依法处理。企业事业单位和其他生产经营者不按照排污许可证的要求排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
（四）擅自关闭、闲置、拆除生活垃圾集中转运、处置设施的单位，由环境卫生主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款。
（五）擅自在山体采石、挖砂、取土、采伐林木、烧山毁林、建造坟墓的，由自然资源、林业或者民政主管部门按照各自职责依法予以处理。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_413127287423_29 := inBand 20000000 200000000
theorem rule_413127287423_29 (fen : Nat) :
    check_413127287423_29 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_413127287423_29 19999999, check_413127287423_29 20000000, check_413127287423_29 200000000, check_413127287423_29 200000001) =
    (false, true, true, false) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第三十条　违反本条例第十九条的规定，建设单位未依法报批，或者未依照本法有关规定重新报批或者报请重新审核环境影响报告书（表），建设项目生态环境影响报告书（表）未经批准或者未经原审批部门重新审核同意，擅自开工建设的，由生态环境主管部门、海警机构责令其停止建设，并可以责令恢复原状，报批、审核类型为生态环境影响报告书的，处二十万元以上一百万元以下的罚款，情节严重的，处一百万元以上一千万元以下的罚款；报批、审核类型为生态环境影响报告表的，处十万元以上五十万元以下的罚款，情节严重的，处五十万元以上五百万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_413127287423_30 := inBand 20000000 100000000
theorem rule_413127287423_30 (fen : Nat) :
    check_413127287423_30 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_413127287423_30 19999999, check_413127287423_30 20000000, check_413127287423_30 100000000, check_413127287423_30 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第三十一条　违反本条例第二十条规定，港口、码头、装卸站、船舶修造拆解单位未按照规定配备或者有效运行船舶污染物、废弃物接收设施，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_413127287423_31 := inBand 2000000 20000000
theorem rule_413127287423_31 (fen : Nat) :
    check_413127287423_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_413127287423_31 1999999, check_413127287423_31 2000000, check_413127287423_31 20000000, check_413127287423_31 20000001) =
    (false, true, true, false) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第三十二条　违反本条例第二十一条第一款规定，船舶的材料、结构、配备的防污设备和器材不符合国家防污规定或者未经检验合格的，由负有生态环境保护监督管理职责的部门、机构按职责分工责令改正处一万元以上十万元以下的罚款，拒不改正的，责令船舶临时停航。
违反本条例第二十一条第二款规定，船舶发生事故，造成海洋环境污染损害或者其他突发性事件，造成或者可能造成海洋生态环境污染、生态破坏事件，未立即采取有效措施或者逃逸的，由负有生态环境保护监督管理职责的部门、机构按照职责分工处二十万元以上二百万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_413127287423_32 := inBand 1000000 10000000
theorem rule_413127287423_32 (fen : Nat) :
    check_413127287423_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_413127287423_32 999999, check_413127287423_32 1000000, check_413127287423_32 10000000, check_413127287423_32 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文
第三十一条　违反本条例第十六条规定，未按照分类规定投放生活垃圾，或者未按照规定投放大件垃圾的，由市、县级市容和环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_6bcbf1f710e4_31 := inBand 5000000 50000000
theorem rule_6bcbf1f710e4_31 (fen : Nat) :
    check_6bcbf1f710e4_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6bcbf1f710e4_31 4999999, check_6bcbf1f710e4_31 5000000, check_6bcbf1f710e4_31 50000000, check_6bcbf1f710e4_31 50000001) =
    (false, true, true, false) := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文
第二十六条　禁止下列危害三线安全的行为：
（一）擅自压占三线进行建设；
（二）损坏或者擅自占用、迁移、接驳、搭挂三线；
（三）损坏或者擅自移动、覆盖、涂改、拆除三线标识；
（四）排放腐蚀性液体、气体，堆放易燃、易爆、有腐蚀性的物质，可能危害三线安全的；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列危害三线安全的行为：」
-/
def check_7ff37d4643af_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7ff37d4643af_26 (x1 x2 x3 x4 x5 : Bool) :
    check_7ff37d4643af_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7ff37d4643af_26, and_assoc]
example : (check_7ff37d4643af_26 false false false false false, check_7ff37d4643af_26 false false false false true, check_7ff37d4643af_26 true false false false false) =
    (false, true, true) := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文
第四十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_7ff37d4643af_40 := reached 20260501
theorem rule_7ff37d4643af_40 (d : Nat) (h : check_7ff37d4643af_40 d) (later : Nat) (le : d ≤ later) :
    check_7ff37d4643af_40 later := reached_later h le
example : ¬ check_7ff37d4643af_40 20260430 ∧ check_7ff37d4643af_40 20260501 := by
  unfold check_7ff37d4643af_40 reached
  decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文
第四十二条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）随意倾倒、堆放、丢弃、抛撒、遗撒生活垃圾；
（三）乱倒污水、粪便；
（四）乱扔动物尸体；
（五）占用道路、广场从事经营性车辆清洗活动；
（六）临时摊档不及时清理其经营产生的废弃物；
（七）在露天场所和垃圾收集容器内焚烧树叶、生活垃圾等产生烟尘污染的物质；
（八）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_54e14f82404f_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_54e14f82404f_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_54e14f82404f_42 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_54e14f82404f_42, and_assoc]
example : (check_54e14f82404f_42 false false false false false false false false, check_54e14f82404f_42 false false false false false false false true, check_54e14f82404f_42 true false false false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文
第五十一条　违反环境卫生管理行为的，按下列规定予以处罚：
（一）违反本条例第三十六条规定，损坏公共厕所的，责令恢复原状，并可以处重建价二倍以上十倍以下罚款。未经批准擅自拆除公共厕所或者未按批准拆迁方案进行拆迁的，处原设施造价一倍以上三倍以下罚款。单位擅自关闭、闲置或者拆除垃圾转运站的，责令改正，并处十万元以上一百万元以下的罚款。
（二）违反本条例第四十二条规定的，责令改正或者采取补救措施。违反第一项规定的，并可以处二十元以上五十元以下罚款。违反第二项规定的，责令单位停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。对个人处一百元以上一千元以下的罚款。违反第三项规定的，并可以处五十元以上二百元以下罚款。违反第四项规定的，并可以每头（只）处五十元以上二百元以下的罚款。违反第五项规定的，并可以对个人处二百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款。违反第六项规定的，并可以处五十元以上五百元以下罚款。违反第七项规定的，并可以处一百元以上一千元以下罚款。
（三）违反本条例第四十三条规定的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
（四）违反本条例第四十四条第一款规定的，责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款，对个人处一百元以上五百元以下的罚款。
（五）违反本条例第四十五条第二款规定的，责令停止违法行为，采取治理措施消除污染，没收违法所得，对单位处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。对个人随意倾倒建筑垃圾的，责令改正，处一百元以上一千元以下罚款。
（六）违反本条例第四十六条规定的，责令限期处理；逾期不处理的，予以没收，并可以按照禽类每只处五十元罚款，畜类每头处二百元罚款，罚款数额最高不得超过三万元。
（七）违反本条例第四十七条规定的，未即时清理宠物的排泄物，污染公共场所环境卫生的，责令改正，清除污物，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_54e14f82404f_51 := inBand 2000 5000
theorem rule_54e14f82404f_51 (fen : Nat) :
    check_54e14f82404f_51 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_54e14f82404f_51 1999, check_54e14f82404f_51 2000, check_54e14f82404f_51 5000, check_54e14f82404f_51 5001) =
    (false, true, true, false) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文
第三十九条　违反本条例规定，有下列情形之一的，按照下列规定予以查处：
（一）违反本条例第二十条规定，由公安交通管理部门或城市管理行政主管部门依据职权责令改正，按照《中华人民共和国道路交通安全法》、《广东省道路交通安全条例》等法律、法规的规定予以查处；
（二）违反本条例第二十三条第一款规定，机动车、电动自行车违规通行和停放的，由城市管理行政主管部门、城市绿化主管部门、公安交通管理部门依据职权责令改正，按照《广东省城市绿化条例》、《广东省绿道建设管理规定》等有关法规、规章的规定予以查处；构成违反治安管理行为的，依法给予治安管理处罚；
（三）违反本条例第二十八条规定，不按规定的时间、区域和业态占道经营的，由镇人民政府、街道办事处或城市管理行政主管部门责令限期改正；拒不改正的，按照《汕尾市城市市容和环境卫生管理条例》等法律、法规的规定予以查处；
（四）违反本条例第二十九条规定，由城市管理行政主管部门和公安机关依据职权责令改正，按照《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》等法律、法规的规定予以查处。
任一情形 · 「违反本条例规定，有下列情形之一的，按照下列规定予以查处：」
-/
def check_a24f30ef88c4_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a24f30ef88c4_39 (x1 x2 x3 x4 : Bool) :
    check_a24f30ef88c4_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a24f30ef88c4_39, and_assoc]
example : (check_a24f30ef88c4_39 false false false false, check_a24f30ef88c4_39 false false false true, check_a24f30ef88c4_39 true false false false) =
    (false, true, true) := by decide

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文
第三十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_e4d13a3da7b5_39 := reached 20241001
theorem rule_e4d13a3da7b5_39 (d : Nat) (h : check_e4d13a3da7b5_39 d) (later : Nat) (le : d ≤ later) :
    check_e4d13a3da7b5_39 later := reached_later h le
example : ¬ check_e4d13a3da7b5_39 20240930 ∧ check_e4d13a3da7b5_39 20241001 := by
  unfold check_e4d13a3da7b5_39 reached
  decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第十六条　居住出租房屋信息报送人按以下规定确定：
（一）自行出租的，由出租人报送；
（二）出租人委托管理人管理出租房屋的，应当书面明确出租房屋信息报送人；未明确的，由管理人报送；
（三）通过房屋出租中介服务机构出租的，由房屋出租中介服务机构报送。
居住出租房屋信息应当自签订出租合同之日起三个工作日内报送；未签订合同的，应当自承租人入住之日起三个工作日内报送；承租人变更或者房屋停止出租的，应当自承租人变更之日起或者自停止出租之日起三个工作日内报送；转租房屋给他人的，应当自房屋转租之日起三个工作日内报送。
本条例颁布前已出租且仍处于出租状态的房屋，应当在本条例施行后三十日内报送。
工作日数余量 · 「自签订出租合同之日起三个工作日内」
-/
def check_1f7a8b958c6a_16 := remaining .workday 3
theorem rule_1f7a8b958c6a_16 (used : Nat) :
    (∃ r : Int, check_1f7a8b958c6a_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1f7a8b958c6a_16 .workday 2, check_1f7a8b958c6a_16 .workday 3, check_1f7a8b958c6a_16 .workday 4, check_1f7a8b958c6a_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第十八条　有下列情形之一，不符合安全要求的房屋，不得用于居住出租：
（一）经鉴定为危险房屋的；
（二）原规划为非居住用途的地下室或者半地下室；
（三）通天式自建房屋六层以上的房屋；
（四）同一建筑物内设置生产、储存、经营易燃易爆物品、危险化学品、放射性物品场所的；
（五）存在重大火灾、地质灾害等安全隐患的；
（六）法律法规规定不得出租的其他房屋。
任一情形 · 「有下列情形之一，不符合安全要求的房屋，不得用于居住出租：」
-/
def check_1f7a8b958c6a_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f7a8b958c6a_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f7a8b958c6a_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f7a8b958c6a_18, and_assoc]
example : (check_1f7a8b958c6a_18 false false false false false false, check_1f7a8b958c6a_18 false false false false false true, check_1f7a8b958c6a_18 true false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第十九条　出租人应当在首次签订出租合同或者首个承租人入住出租房屋后三个工作日内，到出租房屋所在地公安派出所签订治安安全责任书；在本条例颁布前已出租且仍处于出租状态的房屋,应当在本条例颁布施行后三十日内签订。
出租人委托管理人管理出租房屋的，可以由管理人代为签订，双方明确约定不得由管理人代为签订的除外。
工作日数余量 · 「三个工作日内」
-/
def check_1f7a8b958c6a_19 := remaining .workday 3
theorem rule_1f7a8b958c6a_19 (used : Nat) :
    (∃ r : Int, check_1f7a8b958c6a_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1f7a8b958c6a_19 .workday 2, check_1f7a8b958c6a_19 .workday 3, check_1f7a8b958c6a_19 .workday 4, check_1f7a8b958c6a_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第二十条　出租房屋所在地公安机关应当在与出租人、管理人签订治安安全责任书之日起三个工作日内，向出租人、管理人发放出租房屋信息技术识别标识并张贴在出租房屋的显眼位置。
发放出租房屋信息技术识别标识不得收费。
工作日数余量 · 「三个工作日内」
-/
def check_1f7a8b958c6a_20 := remaining .workday 3
theorem rule_1f7a8b958c6a_20 (used : Nat) :
    (∃ r : Int, check_1f7a8b958c6a_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1f7a8b958c6a_20 .workday 2, check_1f7a8b958c6a_20 .workday 3, check_1f7a8b958c6a_20 .workday 4, check_1f7a8b958c6a_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第二十二条　出租人、管理人应当遵守以下规定：
（一）提供具备基本居住功能且符合安全要求的出租房屋，并签订治安安全和消防安全责任书；
（二）按照规定在房屋出租合同订立后三十日内到租赁房屋所在地住房城乡建设（房地产）管理部门依法办理租赁登记备案；
（三）核对登记承租人和共同居住人的身份证件信息，不得将房屋出租给无身份证件的个人居住，或者未经监护人同意向不满十六周岁的未成年人出租房屋；
（四）按规定要求报送信息，并确保信息真实准确；
（五）督促承租人和共同居住人中的流动人口按照规定及时申报居住登记或者居住变更登记，承租人或者共同居住人为境外人员的，督促其办理暂住登记手续；
（六）对出租房屋的电气线路和消防设施、器材进行日常管理和维护，并书面告知承租人消防设施、消防器材操作使用方法等消防安全常识和用火、用电、用气、电动车停放充电等消防安全注意事项；
（七）发现居住出租房屋存在安全隐患的，应当及时消除或者督促承租人消除；
（八）配合有关单位对居住出租房屋实施安全管理；
（九）发现治安安全隐患和出租房屋内有涉嫌违法犯罪活动或者犯罪嫌疑人的，应当及时报告公安机关，并配合公安机关查处；
（十）接受消防安全等教育培训；
（十一）法律法规规定的其他义务。
日数余量 · 「三十日内」
-/
def check_1f7a8b958c6a_22 := remaining .day 30
theorem rule_1f7a8b958c6a_22 (used : Nat) :
    (∃ r : Int, check_1f7a8b958c6a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1f7a8b958c6a_22 .day 29, check_1f7a8b958c6a_22 .day 30, check_1f7a8b958c6a_22 .day 31, check_1f7a8b958c6a_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第二十三条　承租人和共同居住人应当遵守以下规定：
（一）向出租人如实提供真实有效的身份证件；
（二）按照规定在房屋出租合同订立后三十日内到租赁房屋所在地住房城乡建设（房地产）管理部门依法办理租赁登记备案；
（三）承租人、共同居住人是流动人口的，应当按照规定及时申报居住登记、居住变更登记；
（四）承租人和共同居住人是境外人员的，及时到公安机关办理暂住登记手续；
（五）安全使用所居住的房屋，不得改变影响房屋安全的结构和使用功能，不得违规使用明火、电和燃气设施，不得违规停放电动车和为电动车充电；
（六）发现居住房屋存在安全隐患的，应当及时消除或者通知出租人消除；
（七）配合有关单位对居住出租房屋的检查；
（八）不得留宿无身份证件的人员；
（九）不得利用出租房屋进行违法犯罪活动；
（十）遵守小区物业管理的各项规定，接受消防安全等教育培训；
（十一）法律法规规定的其他义务。
日数余量 · 「三十日内」
-/
def check_1f7a8b958c6a_23 := remaining .day 30
theorem rule_1f7a8b958c6a_23 (used : Nat) :
    (∃ r : Int, check_1f7a8b958c6a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1f7a8b958c6a_23 .day 29, check_1f7a8b958c6a_23 .day 30, check_1f7a8b958c6a_23 .day 31, check_1f7a8b958c6a_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第三十九条　承租人违反本条例第二十三条第一款第八项规定，留宿无身份证明人员的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1f7a8b958c6a_39 := inBand 20000 50000
theorem rule_1f7a8b958c6a_39 (fen : Nat) :
    check_1f7a8b958c6a_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1f7a8b958c6a_39 19999, check_1f7a8b958c6a_39 20000, check_1f7a8b958c6a_39 50000, check_1f7a8b958c6a_39 50001) =
    (false, true, true, false) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第四十条　出租人、管理人、承租人、房地产中介服务机构未按本条例规定报送居住出租房屋信息的，由公安机关责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1f7a8b958c6a_40 := inBand 20000 50000
theorem rule_1f7a8b958c6a_40 (fen : Nat) :
    check_1f7a8b958c6a_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1f7a8b958c6a_40 19999, check_1f7a8b958c6a_40 20000, check_1f7a8b958c6a_40 50000, check_1f7a8b958c6a_40 50001) =
    (false, true, true, false) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第四十一条　出租人违反本条例第二十四条第一款第三项规定，未按要求安装、运行视频监控，或者保存信息少于十五日的，由公安机关责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1f7a8b958c6a_41 := inBand 50000 500000
theorem rule_1f7a8b958c6a_41 (fen : Nat) :
    check_1f7a8b958c6a_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1f7a8b958c6a_41 49999, check_1f7a8b958c6a_41 50000, check_1f7a8b958c6a_41 500000, check_1f7a8b958c6a_41 500001) =
    (false, true, true, false) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第四十二条　出租人违反本条例第二十八条第一款第五项规定，在不符合消防安全要求的居住出租房屋内停放电动车或者为电动车充电的，由消防管理部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1f7a8b958c6a_42 := inBand 50000 100000
theorem rule_1f7a8b958c6a_42 (fen : Nat) :
    check_1f7a8b958c6a_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1f7a8b958c6a_42 49999, check_1f7a8b958c6a_42 50000, check_1f7a8b958c6a_42 100000, check_1f7a8b958c6a_42 100001) =
    (false, true, true, false) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第四十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_1f7a8b958c6a_44 := reached 20210101
theorem rule_1f7a8b958c6a_44 (d : Nat) (h : check_1f7a8b958c6a_44 d) (later : Nat) (le : d ≤ later) :
    check_1f7a8b958c6a_44 later := reached_later h le
example : ¬ check_1f7a8b958c6a_44 20201231 ∧ check_1f7a8b958c6a_44 20210101 := by
  unfold check_1f7a8b958c6a_44 reached
  decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第十五条　在山体保护范围内，禁止下列行为：
（一）破坏或者擅自移动界碑、标志；
（二）擅自探矿、采矿；
（三）擅自采伐林木、开垦林地、采石、采砂、取土等；
（四）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物；
（五）排放油类、酸碱液体等有毒有害废液；
（六）其他破坏自然生态和人文景观以及生物多样性的行为。
禁止行为 · 「在山体保护范围内，禁止下列行为：」
-/
def check_d1635d5953e7_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d1635d5953e7_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d1635d5953e7_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d1635d5953e7_15, and_assoc]
example : (check_d1635d5953e7_15 false false false false false false, check_d1635d5953e7_15 false false false false false true, check_d1635d5953e7_15 true false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第十七条　在森林防火区野外，禁止下列行为：
（一）上坟烧纸、烧香点烛或者焚烧其他祭品等；
（二）燃放烟花爆竹、孔明灯等；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火取暖；
（五）烧黄蜂、熏蛇鼠、烧山狩猎；
（六）炼山、烧杂、烧灰积肥、烧荒烧炭或者烧田基草、甘蔗叶、稻草、果园草等；
（七）其他容易引起森林火灾的用火行为。
禁止行为 · 「在森林防火区野外，禁止下列行为：」
-/
def check_d1635d5953e7_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d1635d5953e7_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d1635d5953e7_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d1635d5953e7_17, and_assoc]
example : (check_d1635d5953e7_17 false false false false false false false, check_d1635d5953e7_17 false false false false false false true, check_d1635d5953e7_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第二十四条　违反本条例第十五条第一项规定，破坏或者擅自移动界碑、标志的，由林业主管部门责令停止违法行为、赔偿损失，并对个人处一千元以上二千元以下罚款，对单位处一万元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_d1635d5953e7_24 := inBand 100000 200000
theorem rule_d1635d5953e7_24 (fen : Nat) :
    check_d1635d5953e7_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_d1635d5953e7_24 99999, check_d1635d5953e7_24 100000, check_d1635d5953e7_24 200000, check_d1635d5953e7_24 200001) =
    (false, true, true, false) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第二十六条　违反本条例第十五条第四项规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款，情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_d1635d5953e7_26 := inBand 10000000 100000000
theorem rule_d1635d5953e7_26 (fen : Nat) :
    check_d1635d5953e7_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_d1635d5953e7_26 9999999, check_d1635d5953e7_26 10000000, check_d1635d5953e7_26 100000000, check_d1635d5953e7_26 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第二十八条　违反本条例第十八条规定，未经批准野外用火，未引起森林火灾的，由林业主管部门责令停止违法行为，给予警告，对个人并处五百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处三千元罚款，对单位并处五万元罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d1635d5953e7_28 := inBand 50000 200000
theorem rule_d1635d5953e7_28 (fen : Nat) :
    check_d1635d5953e7_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d1635d5953e7_28 49999, check_d1635d5953e7_28 50000, check_d1635d5953e7_28 200000, check_d1635d5953e7_28 200001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十二条　违反本条例第十八条第一款、第十九条第一款第一项、第三十条规定，施工工地未设置硬质密闭围挡的，由住房城乡建设等主管部门按照职责责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6f3808e8ec6e_42 := inBand 1000000 10000000
theorem rule_6f3808e8ec6e_42 (fen : Nat) :
    check_6f3808e8ec6e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f3808e8ec6e_42 999999, check_6f3808e8ec6e_42 1000000, check_6f3808e8ec6e_42 10000000, check_6f3808e8ec6e_42 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十三条　违反本条例第十九条第一款第二项、第二十条、第二十三条第一款、第二十四条、第二十五条第一款第二项规定，未安装视频监控设备的，在施工现场采用干式方法切割装饰块件的，未及时清运建筑垃圾的，违反道路和管线工程施工防尘措施的，运输车辆驶出施工现场未进行清洗的，由住房城乡建设等主管部门按照职责责令限期改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6f3808e8ec6e_43 := inBand 5000000 10000000
theorem rule_6f3808e8ec6e_43 (fen : Nat) :
    check_6f3808e8ec6e_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6f3808e8ec6e_43 4999999, check_6f3808e8ec6e_43 5000000, check_6f3808e8ec6e_43 10000000, check_6f3808e8ec6e_43 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十四条　违反本条例第二十五条第一款第二项、第三项规定，运输建筑垃圾、建筑土方、预拌混凝土等易产生扬尘污染的车辆未采取密闭运输、未配备卫星定位装置、或者未按照规定的时间、路线要求行驶的，由交通运输、公安机关交通管理等主管部门按照职责责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6f3808e8ec6e_44 := inBand 500000 2000000
theorem rule_6f3808e8ec6e_44 (fen : Nat) :
    check_6f3808e8ec6e_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6f3808e8ec6e_44 499999, check_6f3808e8ec6e_44 500000, check_6f3808e8ec6e_44 2000000, check_6f3808e8ec6e_44 2000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十五条　违反本条例第二十九条规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房城乡建设等主管部门按照职责责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6f3808e8ec6e_45 := inBand 1000000 10000000
theorem rule_6f3808e8ec6e_45 (fen : Nat) :
    check_6f3808e8ec6e_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f3808e8ec6e_45 999999, check_6f3808e8ec6e_45 1000000, check_6f3808e8ec6e_45 10000000, check_6f3808e8ec6e_45 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十六条　违反本条例第三十二条规定，物料堆场未按照要求采取扬尘污染防治措施的，由生态环境主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6f3808e8ec6e_46 := inBand 1000000 10000000
theorem rule_6f3808e8ec6e_46 (fen : Nat) :
    check_6f3808e8ec6e_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f3808e8ec6e_46 999999, check_6f3808e8ec6e_46 1000000, check_6f3808e8ec6e_46 10000000, check_6f3808e8ec6e_46 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十七条　违反本条例第三十三条规定，预拌混凝土和预拌砂浆生产企业未采取密闭或者围挡、遮盖、清扫、洒水等扬尘污染防治措施的，由住房城乡建设主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6f3808e8ec6e_47 := inBand 1000000 10000000
theorem rule_6f3808e8ec6e_47 (fen : Nat) :
    check_6f3808e8ec6e_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f3808e8ec6e_47 999999, check_6f3808e8ec6e_47 1000000, check_6f3808e8ec6e_47 10000000, check_6f3808e8ec6e_47 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十九条　违反本条例第三十八条规定，被检查的单位和个人拒不接受现场监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门按照职责责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6f3808e8ec6e_49 := inBand 5000000 20000000
theorem rule_6f3808e8ec6e_49 (fen : Nat) :
    check_6f3808e8ec6e_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6f3808e8ec6e_49 4999999, check_6f3808e8ec6e_49 5000000, check_6f3808e8ec6e_49 20000000, check_6f3808e8ec6e_49 20000001) =
    (false, true, true, false) := by decide

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_fb670b6773b9_45 := reached 20240101
theorem rule_fb670b6773b9_45 (d : Nat) (h : check_fb670b6773b9_45 d) (later : Nat) (le : d ≤ later) :
    check_fb670b6773b9_45 later := reached_later h le
example : ¬ check_fb670b6773b9_45 20231231 ∧ check_fb670b6773b9_45 20240101 := by
  unfold check_fb670b6773b9_45 reached
  decide

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文
第三十九条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_91b5f1221b2f_39 := reached 20220101
theorem rule_91b5f1221b2f_39 (d : Nat) (h : check_91b5f1221b2f_39 d) (later : Nat) (le : d ≤ later) :
    check_91b5f1221b2f_39 later := reached_later h le
example : ¬ check_91b5f1221b2f_39 20211231 ∧ check_91b5f1221b2f_39 20220101 := by
  unfold check_91b5f1221b2f_39 reached
  decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第二十九条　违反本条例第十三条第一款规定，在江河、水库集水区域使用剧毒和高毒农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bf13a5c89a4c_29 := inBand 5000000 10000000
theorem rule_bf13a5c89a4c_29 (fen : Nat) :
    check_bf13a5c89a4c_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf13a5c89a4c_29 4999999, check_bf13a5c89a4c_29 5000000, check_bf13a5c89a4c_29 10000000, check_bf13a5c89a4c_29 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十一条　违反本条例第十八条第一款规定，在饮用水水源保护区内设置排污口的，由市、县级人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款，责令限制生产、停产整治。
违反本条例第十八条第三款规定，在饮用水水源准保护区新建、扩建对水体污染严重的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_bf13a5c89a4c_31 := inBand 50000000 100000000
theorem rule_bf13a5c89a4c_31 (fen : Nat) :
    check_bf13a5c89a4c_31 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_bf13a5c89a4c_31 49999999, check_bf13a5c89a4c_31 50000000, check_bf13a5c89a4c_31 100000000, check_bf13a5c89a4c_31 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十二条　违反本条例第二十条第二款规定，无河道采砂许可证采砂的，由水行政主管部门责令停止违法行为，扣押违法采砂作业工具，没收违法开采的砂石和违法所得，并处五万元以上五十万元以下罚款。
无河道采砂许可证采砂，且有下列情形之一的，由水行政主管部门责令停止违法行为，没收违法开采的砂石和违法所得，并处五十万元以上一百万元以下罚款，可以没收非法采砂作业工具；危害防洪安全、损坏工程设施、损害水生态环境、破坏矿产资源，构成犯罪的，依法追究刑事责任：
（一）在可采区非法采砂两次以上的；
（二）在禁采区、临时禁采区采砂的；
（三）在禁采期、禁止采砂作业的时段采砂的；
（四）无正当理由擅自离开停泊区并实施非法采砂的。
不按照河道采砂许可证规定采砂或者在禁采期、禁止采砂作业时段采砂的，由水行政主管部门责令停止违法行为，扣押违法采砂作业工具，没收违法开采的砂石和违法所得，并处五万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款，并吊销河道采砂许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bf13a5c89a4c_32 := inBand 5000000 50000000
theorem rule_bf13a5c89a4c_32 (fen : Nat) :
    check_bf13a5c89a4c_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bf13a5c89a4c_32 4999999, check_bf13a5c89a4c_32 5000000, check_bf13a5c89a4c_32 50000000, check_bf13a5c89a4c_32 50000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十三条　违反本条例第二十一条第一款规定，向江河、水库、水塘、湖泊、渠道排放、倾倒生活垃圾、建筑垃圾或者其他废弃物的，由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
违反本条例第二十一条第二款规定，擅自填堵或者覆盖河道、渠道的，或者经批准填堵河道、渠道但不按照批复要求采取等效替代或补救措施的，由水行政主管部门责令停止违法行为，限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_bf13a5c89a4c_33 := inBand 10000000 100000000
theorem rule_bf13a5c89a4c_33 (fen : Nat) :
    check_bf13a5c89a4c_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_bf13a5c89a4c_33 9999999, check_bf13a5c89a4c_33 10000000, check_bf13a5c89a4c_33 100000000, check_bf13a5c89a4c_33 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十四条　违反本条例第二十二条第二款规定，企业事业单位和其他生产经营者未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关依法处理。超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十二条第三款规定，排水户未取得污水排入排水管网许可证向城镇排水设施排放污水的，由城镇排水主管部门责令停止违法行为，限期采取治理措施，补办污水排入排水管网许可证，可以处五十万元以下罚款。排水户不按照污水排入排水管网许可证的要求排放污水的，由城镇排水主管部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报。造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_bf13a5c89a4c_34 := inBand 20000000 100000000
theorem rule_bf13a5c89a4c_34 (fen : Nat) :
    check_bf13a5c89a4c_34 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_bf13a5c89a4c_34 19999999, check_bf13a5c89a4c_34 20000000, check_bf13a5c89a4c_34 100000000, check_bf13a5c89a4c_34 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十五条　违反本条例第二十三条规定，城镇排水与污水处理设施覆盖范围内的排水单位和个人，未按照规定将污水排入城镇排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_bf13a5c89a4c_35 := inBand 10000000 20000000
theorem rule_bf13a5c89a4c_35 (fen : Nat) :
    check_bf13a5c89a4c_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_bf13a5c89a4c_35 9999999, check_bf13a5c89a4c_35 10000000, check_bf13a5c89a4c_35 20000000, check_bf13a5c89a4c_35 20000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十六条　违反本条例第二十四条第一款规定，城镇污水集中处理设施的运营单位擅自停运污水处理设施，未按照规定事先报告或者采取应急处理措施的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处二十万元以上五十万元以下罚款。未按照规定检测出水水质或者未达标排放的，责令改正，处一万元以上五万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_bf13a5c89a4c_36 := inBand 20000000 50000000
theorem rule_bf13a5c89a4c_36 (fen : Nat) :
    check_bf13a5c89a4c_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_bf13a5c89a4c_36 19999999, check_bf13a5c89a4c_36 20000000, check_bf13a5c89a4c_36 50000000, check_bf13a5c89a4c_36 50000001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十七条　违反本条例第二十五条第二款规定，实行排污许可重点管理的企业事业单位和其他生产经营者未按照规定安装、使用、维护污染物排放自动监测设备或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行的，由市生态环境主管部门责令限期改正，处三万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「三万元以上二十万元以下的罚款」
-/
def check_bf13a5c89a4c_37 := inBand 3000000 20000000
theorem rule_bf13a5c89a4c_37 (fen : Nat) :
    check_bf13a5c89a4c_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_bf13a5c89a4c_37 2999999, check_bf13a5c89a4c_37 3000000, check_bf13a5c89a4c_37 20000000, check_bf13a5c89a4c_37 20000001) =
    (false, true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第十一条　沿海县级人民政府应当严格保护沙滩资源，建立沙滩管护制度，明确沙滩管护责任主体，保持沙滩清洁。
禁止在沙滩从事下列行为：
（一）违反法律法规、国务院生态环境主管部门的规定、排污许可证规定设置排污口；
（二）擅自立桩、布网、敷设管线，搭建建（构）筑物或者其他设施；
（三）倾倒建筑垃圾；
（四）擅自堆放物料；
（五）擅自设置经营摊点；
（六）在城市建成区内沙滩从事露天烧烤或者为露天烧烤提供场地等污染沙滩环境的行为；
（七）其他破坏沙滩资源的行为。
禁止行为 · 「禁止在沙滩从事下列行为：」
-/
def check_6e496d53be81_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6e496d53be81_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6e496d53be81_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6e496d53be81_11, and_assoc]
example : (check_6e496d53be81_11 false false false false false false false, check_6e496d53be81_11 false false false false false false true, check_6e496d53be81_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第二十七条　违反本条例第十条规定，在海岸带陆域范围开采海砂的，由自然资源主管部门责令停止采砂、赔偿损失，没收采出的海砂，并处货值金额三倍以上五倍以下罚款；货值金额不足十万元的，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6e496d53be81_27 := inBand 10000000 100000000
theorem rule_6e496d53be81_27 (fen : Nat) :
    check_6e496d53be81_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6e496d53be81_27 9999999, check_6e496d53be81_27 10000000, check_6e496d53be81_27 100000000, check_6e496d53be81_27 100000001) =
    (false, true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第三十条　违反本条例第十一条第二款的规定，在沙滩从事下列行为之一的，城市建成区内由城管执法部门处罚，建成区外由自然资源主管部门进行处罚：
（一）擅自立桩、布网、敷设管线，搭建建（构）筑物或者其他设施的，责令限期拆除，可以并处五千元以上二万元以下罚款。逾期未拆除的，依法强制拆除；
（二）擅自堆放物料的，责令限期清理，可以并处五千元以上二万元以下罚款。逾期未清理的，依法强制清理；
（三）擅自设置经营摊点的，责令改正，拒不改正的，处一百元以上四百元以下罚款；
违反本条例第十一条第二款第一项的规定，在沙滩设置排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。设置入海排污口未备案的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款。
违反本条例第十一条第二款第三项的规定，在沙滩倾倒建筑垃圾的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令限期清理，对单位处十万元以上一百万元以下罚款，对个人处一百元以上一千元以下罚款。逾期未清理的，依法强制清理。
违反本条例第十一条第二款第六项的规定，在城市建成区内沙滩从事露天烧烤或者为露天烧烤提供场地等行为的，由城管执法部门责令改正；拒不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上四百元以下罚款」
-/
def check_6e496d53be81_30 := inBand 10000 40000
theorem rule_6e496d53be81_30 (fen : Nat) :
    check_6e496d53be81_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 30000 :=
  offset_iff 10000 40000 fen (by decide)
example : (check_6e496d53be81_30 9999, check_6e496d53be81_30 10000, check_6e496d53be81_30 40000, check_6e496d53be81_30 40001) =
    (false, true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第三十一条　违反本条例第十二条规定，圈占沙滩，限制他人正常通行、亲近海洋活动的，在城市建成区内，由城管执法部门责令改正，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。在城市建成区外，由自然资源主管部门进行处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6e496d53be81_31 := inBand 200000 2000000
theorem rule_6e496d53be81_31 (fen : Nat) :
    check_6e496d53be81_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6e496d53be81_31 199999, check_6e496d53be81_31 200000, check_6e496d53be81_31 2000000, check_6e496d53be81_31 2000001) =
    (false, true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第三十四条　违反本条例第二十三条第二款，海砂开采时不开启监控设备，或者监控设备发生故障时继续生产的，由海洋综合执法机构责令改正，并处二万元以下罚款。
违反本条例第二十三条第三款，故意干扰、破坏监控设备，篡改、删除监控数据的，由海洋综合执法机构责令改正，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_6e496d53be81_34 := inBand 2000000 20000000
theorem rule_6e496d53be81_34 (fen : Nat) :
    check_6e496d53be81_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_6e496d53be81_34 1999999, check_6e496d53be81_34 2000000, check_6e496d53be81_34 20000000, check_6e496d53be81_34 20000001) =
    (false, true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第三十一条　禁止非法出售、收购电力设施废旧器材。
从事废旧电力设施器材收购的企业和个体工商户，应当自取得营业执照或者办理变更登记之日起十五日内向所在地公安派出所备案。
从事废旧电力设施器材收购的企业和个体工商户，应当建立收购台账，如实登记出售人的单位名称、住所或者姓名、身份证件号码、住址以及废旧电力设施器材的名称、数量、规格、新旧程度、收购日期等内容，核查废旧电力设施器材的来源或要求出售人提供有关部门出具的证明文件，发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时，应当立即报告公安机关。收购登记记录的保存期不得少于一年。
日数余量 · 「自取得营业执照或者办理变更登记之日起十五日内」
-/
def check_0a0db946e73b_31 := remaining .day 15
theorem rule_0a0db946e73b_31 (used : Nat) :
    (∃ r : Int, check_0a0db946e73b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0a0db946e73b_31 .day 14, check_0a0db946e73b_31 .day 15, check_0a0db946e73b_31 .day 16, check_0a0db946e73b_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第三十八条　有下列情形之一的，供电企业可以中止供电：
（一）因新建、改建、扩建电力设施建设或者计划检修、维修、抢修需要中止供电的；
（二）因电力紧缺需要限电的；
（三）用户逾期缴纳电费超过三十日经催缴仍未缴纳的；
（四）非居民用户运行中的受电设施不符合有关安全规范和标准，危及电网安全经整改仍不合格的；
（五）非居民用户不按规定退出私增用电容量设备或者补办增容手续的；
（六）用户违反约定擅自向外转供电的；
（七）用户用电行为危害供用电安全，扰乱供用电秩序，拒不接受用电检查或者拒不改正的；
（八）依法配合行政机关行政执法停电的；
（九）法律、法规规定可以中止供电的其他情形。
任一情形 · 「有下列情形之一的，供电企业可以中止供电：」
-/
def check_0a0db946e73b_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_0a0db946e73b_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_0a0db946e73b_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_0a0db946e73b_38, and_assoc]
example : (check_0a0db946e73b_38 false false false false false false false false false, check_0a0db946e73b_38 false false false false false false false false true, check_0a0db946e73b_38 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十条　电力行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）擅自改变经批准的电网专项规划的；
（二）受理投诉举报案件未及时处理，泄露投诉举报人信息的；
（三）徇私舞弊，对电力违法行为不予查处的；
（四）利用职权侵犯他人合法权益的；
（五）不依法履行电力设施保护和供用电秩序维护的其他行为。
任一情形 · 「电力行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0a0db946e73b_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0a0db946e73b_40 (x1 x2 x3 x4 x5 : Bool) :
    check_0a0db946e73b_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0a0db946e73b_40, and_assoc]
example : (check_0a0db946e73b_40 false false false false false, check_0a0db946e73b_40 false false false false true, check_0a0db946e73b_40 true false false false false) =
    (false, true, true) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十一条　电力企业有下列行为之一，给用户造成损失的，应当依法予以赔偿，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法律、法规规定和本条例规定中断供电的；
（二）中止供电的情形消除后，未依法及时恢复供电的；
（三）因电网经营企业的原因导致计量偏差超过国家有关规定的；
（四）因职工违反规章制度造成供电事故的。
任一情形 · 「电力企业有下列行为之一，给用户造成损失的，应当依法予以赔偿，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0a0db946e73b_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0a0db946e73b_41 (x1 x2 x3 x4 : Bool) :
    check_0a0db946e73b_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0a0db946e73b_41, and_assoc]
example : (check_0a0db946e73b_41 false false false false, check_0a0db946e73b_41 false false false true, check_0a0db946e73b_41 true false false false) =
    (false, true, true) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十三条　违反本条例第二十三条第四款规定，破坏电力设施的保护标志、安全标志，由电力行政主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_0a0db946e73b_43 := inBand 100000 1000000
theorem rule_0a0db946e73b_43 (fen : Nat) :
    check_0a0db946e73b_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0a0db946e73b_43 99999, check_0a0db946e73b_43 100000, check_0a0db946e73b_43 1000000, check_0a0db946e73b_43 1000001) =
    (false, true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十四条　违反本条例第二十四条规定，危害电力设施的，由电力行政主管部门责令改正；拒不改正的，处一千元以上一万元以下的罚款。法律法规另有规定的，从其规定。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_0a0db946e73b_44 := inBand 100000 1000000
theorem rule_0a0db946e73b_44 (fen : Nat) :
    check_0a0db946e73b_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0a0db946e73b_44 99999, check_0a0db946e73b_44 100000, check_0a0db946e73b_44 1000000, check_0a0db946e73b_44 1000001) =
    (false, true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十六条　违反本条例第三十一条规定，从事废旧电力设施器材收购的企业和个体工商户未如实登记出售人相关信息以及核实废旧电力设施器材合法来源的，由公安机关给予警告，责令改正，处二千元以上五千元以下罚款；涉及物品数量较大或者经警告后仍不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_0a0db946e73b_46 := inBand 200000 500000
theorem rule_0a0db946e73b_46 (fen : Nat) :
    check_0a0db946e73b_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0a0db946e73b_46 199999, check_0a0db946e73b_46 200000, check_0a0db946e73b_46 500000, check_0a0db946e73b_46 500001) =
    (false, true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第四十八条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_0a0db946e73b_48 := reached 20210301
theorem rule_0a0db946e73b_48 (d : Nat) (h : check_0a0db946e73b_48 d) (later : Nat) (le : d ≤ later) :
    check_0a0db946e73b_48 later := reached_later h le
example : ¬ check_0a0db946e73b_48 20210228 ∧ check_0a0db946e73b_48 20210301 := by
  unfold check_0a0db946e73b_48 reached
  decide

end LocalLaw.Supplement
