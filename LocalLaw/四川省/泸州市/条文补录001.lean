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

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第十八条　有下列情形之一，确需修改山体保护专项规划的，由市人民政府自然资源和规划行政主管部门提出修改方案，并按照本条例第十三条规定的程序进行修改：
（一）泸州市国土空间规划发生变更的；
（二）因国家、省人民政府的重大基础设施项目建设需要，确需变更中心城区山体保护界线的；
（三）经评估确需修改规划的其他情形。
任一情形 · 「有下列情形之一，确需修改山体保护专项规划的，由市人民政府自然资源和规划行政主管部门提出修改方案，并按照本条例第十三条规定的程序进行修改：」
-/
def check_351d3dfb8959_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_351d3dfb8959_18 (x1 x2 x3 : Bool) :
    check_351d3dfb8959_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_351d3dfb8959_18, and_assoc]
example : (check_351d3dfb8959_18 false false false, check_351d3dfb8959_18 false false true, check_351d3dfb8959_18 true false false) =
    (false, true, true) := by decide

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第二十三条　在山体保护范围内禁止下列行为：
（一）擅自改变山体土地用途性质或者超出批准范围占用山体；
（二）未经规划许可或者违反规划许可修建建（构）筑物；
（三）毁林开垦、采石、采砂、采土、采矿；
（四）擅自砍伐林木、猎捕野生动物、采挖野生植物；
（五）砍伐和擅自移植古树名木；
（六）倾倒、堆放、填埋生活垃圾、建筑垃圾、工业固体废物和危险废物等废弃物；
（七）烧荒、烧秸秆、野炊等野外用火；
（八）其他破坏山体及其生态环境的行为。
禁止行为 · 「在山体保护范围内禁止下列行为：」
-/
def check_351d3dfb8959_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_351d3dfb8959_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_351d3dfb8959_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_351d3dfb8959_23, and_assoc]
example : (check_351d3dfb8959_23 false false false false false false false false, check_351d3dfb8959_23 false false false false false false false true, check_351d3dfb8959_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文
第四十一条　行政机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处理：
（一）未按照本条例规定的程序编制和修改山体保护专项规划的；
（二）在山体保护范围内违法批准建设项目的；
（三）未依法查处山体保护范围内破坏山体的违法行为的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「行政机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处理：」
-/
def check_351d3dfb8959_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_351d3dfb8959_41 (x1 x2 x3 x4 : Bool) :
    check_351d3dfb8959_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_351d3dfb8959_41, and_assoc]
example : (check_351d3dfb8959_41 false false false false, check_351d3dfb8959_41 false false false true, check_351d3dfb8959_41 true false false false) =
    (false, true, true) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第四十二条　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本和说明及有关资料。
有关的专门委员会应当在收到地方性法规案之日起二十日内，对法规案是否符合本条例第二十六条至第二十九条的规定进行研究，就制定该法规的必要性、合法性、可行性等问题组织调研、论证，进行审议。
有关的专门委员会认为地方性法规案不符合本条例规定的，应当向起草单位提出理由、依据和补充完善的意见；认为法规案符合本条例规定的，应当建议主任会议决定列入常务委员会会议议程；如有特殊情况，可以提请主任会议审议。
提案人不能按照年度立法计划确定的时间提出地方性法规案的，应当作出书面说明，由有关的专门委员会向主任会议报告。
日数余量 · 「二十日内」
-/
def check_27c17fb32b75_42 := remaining .day 20
theorem rule_27c17fb32b75_42 (used : Nat) :
    (∃ r : Int, check_27c17fb32b75_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_27c17fb32b75_42 .day 19, check_27c17fb32b75_42 .day 20, check_27c17fb32b75_42 .day 21, check_27c17fb32b75_42 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第六十三条　市人民政府制定的规章应当在公布后的三十日内报送市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_27c17fb32b75_63 := remaining .day 30
theorem rule_27c17fb32b75_63 (used : Nat) :
    (∃ r : Int, check_27c17fb32b75_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27c17fb32b75_63 .day 29, check_27c17fb32b75_63 .day 30, check_27c17fb32b75_63 .day 31, check_27c17fb32b75_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文
第六十七条　市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府规章同宪法、法律、行政法规、本省地方性法规及省人民政府规章、本市地方性法规相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当在三十日内提出是否修改或者废止的意见，并向法制委员会、有关的专门委员会或者常务委员会工作机构反馈。
日数余量 · 「三十日内」
-/
def check_27c17fb32b75_67 := remaining .day 30
theorem rule_27c17fb32b75_67 (used : Nat) :
    (∃ r : Int, check_27c17fb32b75_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27c17fb32b75_67 .day 29, check_27c17fb32b75_67 .day 30, check_27c17fb32b75_67 .day 31, check_27c17fb32b75_67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文
第十七条　网格化工作机构、网格化联动部门工作人员和网格员不得有下列行为：
（一）泄露国家秘密、工作秘密、商业秘密、依法受法律保护的个人信息；
（二）利用工作之便为自己或者他人谋取不正当利益；
（三）在工作中弄虚作假、推诿拖延；
（四）其他不履职或者不正确履职的行为。
禁止行为 · 「网格化工作机构、网格化联动部门工作人员和网格员不得有下列行为：」
-/
def check_d6dd2227706e_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d6dd2227706e_17 (x1 x2 x3 x4 : Bool) :
    check_d6dd2227706e_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d6dd2227706e_17, and_assoc]
example : (check_d6dd2227706e_17 false false false false, check_d6dd2227706e_17 false false false true, check_d6dd2227706e_17 true false false false) =
    (false, true, true) := by decide

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文
第二十六条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_d6dd2227706e_26 := reached 20241001
theorem rule_d6dd2227706e_26 (d : Nat) (h : check_d6dd2227706e_26 d) (later : Nat) (le : d ≤ later) :
    check_d6dd2227706e_26 later := reached_later h le
example : ¬ check_d6dd2227706e_26 20240930 ∧ check_d6dd2227706e_26 20241001 := by
  unfold check_d6dd2227706e_26 reached
  decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第三十四条　历史风貌建筑保护实行保护责任人制度。保护责任人按照下列规定确定：
（一）历史城区保护责任人为所在地市、县（区）人民政府；
（二）历史文化街区、名镇名村和传统风貌建筑区保护责任人为所在地县（区）人民政府；
（三）文物建筑保护责任人为管理人、使用人；
（四）历史建筑、传统风貌建筑保护责任人为所有权人；所有权人不明但有使用人的，使用人为保护责任人；所有权人不明且使用人不明的，县（区）人民政府应当指定保护责任人。
乡（镇）人民政府或者街道办事处应当自保护名录公布后十个工作日内将保护责任告知保护责任人。
工作日数余量 · 「十个工作日内」
-/
def check_05671ee0ffd9_34 := remaining .workday 10
theorem rule_05671ee0ffd9_34 (used : Nat) :
    (∃ r : Int, check_05671ee0ffd9_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_05671ee0ffd9_34 .workday 9, check_05671ee0ffd9_34 .workday 10, check_05671ee0ffd9_34 .workday 11, check_05671ee0ffd9_34 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第四十三条　在历史风貌建筑和历史风貌建筑区保护范围内，禁止下列行为：
（一）变动建筑主体承重结构、开挖地下空间、危害建筑安全；
（二）违法搭建建（构）筑物；
（三）在建筑内生产、存储、经营易燃、易爆、剧毒、放射性和腐蚀性等危险物品；
（四）在建筑上刻划、涂污等；
（五）违反市容管理规定，堆放、晾晒、吊挂有碍建筑风貌的物品；
（六）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（七）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（八）燃放烟花爆竹、燃放孔明灯等产生或者使用明火且不可控制的空中漂移物；
（九）对保护对象可能造成破坏性影响的其他行为。
禁止行为 · 「在历史风貌建筑和历史风貌建筑区保护范围内，禁止下列行为：」
-/
def check_05671ee0ffd9_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_05671ee0ffd9_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_05671ee0ffd9_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_05671ee0ffd9_43, and_assoc]
example : (check_05671ee0ffd9_43 false false false false false false false false false, check_05671ee0ffd9_43 false false false false false false false false true, check_05671ee0ffd9_43 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第五十三条　违反本条例第二十二条第二款规定，擅自设置、移动或者涂抹、改动、损毁保护标志的，由县（区）人民政府城市管理行政执法部门责令限期改正；逾期未改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_05671ee0ffd9_53 := inBand 1000000 5000000
theorem rule_05671ee0ffd9_53 (fen : Nat) :
    check_05671ee0ffd9_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_05671ee0ffd9_53 999999, check_05671ee0ffd9_53 1000000, check_05671ee0ffd9_53 5000000, check_05671ee0ffd9_53 5000001) =
    (false, true, true, false) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第五十四条　违反本条例第三十五条第一款规定，保护责任人未履行保护职责，造成历史建筑、传统风貌建筑损害的，由市、县人民政府城市管理行政执法部门责令限期改正；造成严重后果的，对单位并处二万元以上十万元以下的罚款，对个人并处五千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_05671ee0ffd9_54 := inBand 2000000 10000000
theorem rule_05671ee0ffd9_54 (fen : Nat) :
    check_05671ee0ffd9_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_05671ee0ffd9_54 1999999, check_05671ee0ffd9_54 2000000, check_05671ee0ffd9_54 10000000, check_05671ee0ffd9_54 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第五十五条　违反本条例第三十九条规定，未经批准对传统风貌建筑进行外部修缮装饰、添加设施以及改变建筑的结构或者使用性质的，由市、县人民政府城市管理行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二万元以上十万元以下的罚款，对个人并处五千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_05671ee0ffd9_55 := inBand 2000000 10000000
theorem rule_05671ee0ffd9_55 (fen : Nat) :
    check_05671ee0ffd9_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_05671ee0ffd9_55 1999999, check_05671ee0ffd9_55 2000000, check_05671ee0ffd9_55 10000000, check_05671ee0ffd9_55 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第五十六条　违反本条例第四十条第一款规定，损坏或者擅自迁移、拆除传统风貌建筑的，由市、县人民政府城市管理行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上二十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_05671ee0ffd9_56 := inBand 5000000 20000000
theorem rule_05671ee0ffd9_56 (fen : Nat) :
    check_05671ee0ffd9_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_05671ee0ffd9_56 4999999, check_05671ee0ffd9_56 5000000, check_05671ee0ffd9_56 20000000, check_05671ee0ffd9_56 20000001) =
    (false, true, true, false) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第五十七条　违反本条例第四十一条第一款第一项、第二项规定进行建设活动的，由市、县人民政府城市管理行政执法部门责令停止建设，限期拆除，并处建设工程造价百分之十以下的罚款。
违反本条例第四十一条第一款第三项规定，在历史风貌建筑区的核心保护范围和建设控制地带内新建污染环境的设施，或者现有污染环境的设施或者企业未按规定限期搬迁或者治理的，由市、县人民政府生态环境保护主管部门按照环境保护有关法律法规的规定予以处罚。
违反本条例第四十一条第一款第五项规定，设置户外广告、招牌等外部设施不符合保护规划规定的，由市、县人民政府城市管理行政执法部门责令限期改正或者恢复原状；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_05671ee0ffd9_57 := inBand 5000000 10000000
theorem rule_05671ee0ffd9_57 (fen : Nat) :
    check_05671ee0ffd9_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_05671ee0ffd9_57 4999999, check_05671ee0ffd9_57 5000000, check_05671ee0ffd9_57 10000000, check_05671ee0ffd9_57 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第六十条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_05671ee0ffd9_60 := reached 20211101
theorem rule_05671ee0ffd9_60 (d : Nat) (h : check_05671ee0ffd9_60 d) (later : Nat) (le : d ≤ later) :
    check_05671ee0ffd9_60 later := reached_later h le
example : ¬ check_05671ee0ffd9_60 20211031 ∧ check_05671ee0ffd9_60 20211101 := by
  unfold check_05671ee0ffd9_60 reached
  decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第二十六条　违反本条例第十条第一款规定，新建、改建和扩建的农贸市场不符合建设规范的，由商务部门责令市场开办者限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1ad7fd2212c1_26 := inBand 500000 3000000
theorem rule_1ad7fd2212c1_26 (fen : Nat) :
    check_1ad7fd2212c1_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1ad7fd2212c1_26 499999, check_1ad7fd2212c1_26 500000, check_1ad7fd2212c1_26 3000000, check_1ad7fd2212c1_26 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第二十七条　违反本条例第十二条第二款规定，擅自改变农贸市场用途的，由市场监督管理部门责令市场开办者限期改正，并没收违法所得；逾期不改正的，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1ad7fd2212c1_27 := inBand 2000000 10000000
theorem rule_1ad7fd2212c1_27 (fen : Nat) :
    check_1ad7fd2212c1_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1ad7fd2212c1_27 1999999, check_1ad7fd2212c1_27 2000000, check_1ad7fd2212c1_27 10000000, check_1ad7fd2212c1_27 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第三十条　违反本条例第十七条第五项规定，有下列情形之一的，由城市管理行政执法部门责令改正；拒不改正的，对市场开办者处五百元以上二千元以下罚款：
（一）未按照规定清理农贸市场内生活垃圾、建筑垃圾、积水的；
（二）未对农贸市场公共厕所进行保洁，环境卫生未达到有关标准的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1ad7fd2212c1_30 := inBand 50000 200000
theorem rule_1ad7fd2212c1_30 (fen : Nat) :
    check_1ad7fd2212c1_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1ad7fd2212c1_30 49999, check_1ad7fd2212c1_30 50000, check_1ad7fd2212c1_30 200000, check_1ad7fd2212c1_30 200001) =
    (false, true, true, false) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第三十一条　违反本条例第十八条第一项规定，经营者未在经营场所显著位置公示相关证照的，由市场监督管理部门责令改正；拒不改正的，给予警告；情节严重的，处五百元罚款。
经营者使用不合格的计量器具，由市场监督管理部门没收计量器具；造成消费者损失的，责令赔偿损失，可并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1ad7fd2212c1_31 := inBand 20000 200000
theorem rule_1ad7fd2212c1_31 (fen : Nat) :
    check_1ad7fd2212c1_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1ad7fd2212c1_31 19999, check_1ad7fd2212c1_31 20000, check_1ad7fd2212c1_31 200000, check_1ad7fd2212c1_31 200001) =
    (false, true, true, false) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第三十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1ad7fd2212c1_33 := reached 20260101
theorem rule_1ad7fd2212c1_33 (d : Nat) (h : check_1ad7fd2212c1_33 d) (later : Nat) (le : d ≤ later) :
    check_1ad7fd2212c1_33 later := reached_later h le
example : ¬ check_1ad7fd2212c1_33 20251231 ∧ check_1ad7fd2212c1_33 20260101 := by
  unfold check_1ad7fd2212c1_33 reached
  decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第二十三条　大型户外广告设置期限不得超过五年，期限届满后需要继续设置的，应当重新办理审批手续；期限届满后不再设置的，设置人应当在三十日内自行拆除户外广告及其设施。
日数余量 · 「三十日内」
-/
def check_e4c724de63d9_23 := remaining .day 30
theorem rule_e4c724de63d9_23 (used : Nat) :
    (∃ r : Int, check_e4c724de63d9_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4c724de63d9_23 .day 29, check_e4c724de63d9_23 .day 30, check_e4c724de63d9_23 .day 31, check_e4c724de63d9_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第三十八条　宾馆、饭店、餐馆以及机关、院校等单位产生的餐厨垃圾，在投放、收集、运输、处置过程中，不得有下列行为：
（一）将餐厨垃圾裸露存放；
（二）收运过程中滴漏、撒落餐厨垃圾；
（三）将餐厨垃圾混入其他生活垃圾存放、收运；
（四）将餐厨垃圾随意倾倒、堆放，或者直接排放到公共排水设施、河道、公厕、生活垃圾收集设施等；
（五）未按照相关规定处置餐厨垃圾的其他行为。
禁止行为 · 「宾馆、饭店、餐馆以及机关、院校等单位产生的餐厨垃圾，在投放、收集、运输、处置过程中，不得有下列行为：」
-/
def check_e4c724de63d9_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e4c724de63d9_38 (x1 x2 x3 x4 x5 : Bool) :
    check_e4c724de63d9_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e4c724de63d9_38, and_assoc]
example : (check_e4c724de63d9_38 false false false false false, check_e4c724de63d9_38 false false false false true, check_e4c724de63d9_38 true false false false false) =
    (false, true, true) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第四十九条　违反本条例第十一条第一款规定，堆放、吊挂的物品影响市容的，责令改正或者清除；拒不改正或者清除的，代为清除，其费用由违法行为人承担，并可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4c724de63d9_49 := inBand 5000 20000
theorem rule_e4c724de63d9_49 (fen : Nat) :
    check_e4c724de63d9_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4c724de63d9_49 4999, check_e4c724de63d9_49 5000, check_e4c724de63d9_49 20000, check_e4c724de63d9_49 20001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十一条　违反本条例第十三条规定，临街建筑物设置的防盗窗、防护网等防护设施超过建筑物外立面的，责令限期改正或者清除；逾期未改正或者清除的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_51 := inBand 50000 200000
theorem rule_e4c724de63d9_51 (fen : Nat) :
    check_e4c724de63d9_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_51 49999, check_e4c724de63d9_51 50000, check_e4c724de63d9_51 200000, check_e4c724de63d9_51 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十二条　违反本条例第十四条规定，建设单位未将防盗窗、防护网、遮阳（雨）棚、空调外箱等设计图纸在销售现场予以公示的，责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e4c724de63d9_52 := inBand 1000000 3000000
theorem rule_e4c724de63d9_52 (fen : Nat) :
    check_e4c724de63d9_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e4c724de63d9_52 999999, check_e4c724de63d9_52 1000000, check_e4c724de63d9_52 3000000, check_e4c724de63d9_52 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十三条　违反本条例第十六条规定，设置单位未按照城乡规划和市容标准设置相关设施的，或者设施出现污渍、腐蚀、陈旧、破损，设置单位未及时清洗、修复、拆除或者更换的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_53 := inBand 50000 200000
theorem rule_e4c724de63d9_53 (fen : Nat) :
    check_e4c724de63d9_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_53 49999, check_e4c724de63d9_53 50000, check_e4c724de63d9_53 200000, check_e4c724de63d9_53 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十四条　违反本条例第十七条第二款规定，检查井盖、沟盖板有破损、移位、丢失或者其他安全隐患，所有权人或者管理人未立即设置警示标识，采取更换、正位、补缺等措施，排除安全隐患的，责令改正，处一千元以上五千元以下罚款；造成严重后果的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e4c724de63d9_54 := inBand 100000 500000
theorem rule_e4c724de63d9_54 (fen : Nat) :
    check_e4c724de63d9_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e4c724de63d9_54 99999, check_e4c724de63d9_54 100000, check_e4c724de63d9_54 500000, check_e4c724de63d9_54 500001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十五条　违反本条例第十八条第一款规定，擅自设置停车场、停车位的，责令恢复原状；拒不恢复的，没收设施设备和违法所得，并处二万元以下罚款。
违反本条例第十八条第二款规定，未规范停车行为的，未保持道路畅通或者设施设备完好的，责令限期改正，可以处五百元以下罚款。
违反本条例第十八条第三款规定，擅自设置隔离桩、隔离栏、地锁等隔离设施的，责令恢复原状；拒不恢复的，没收设施设备和违法所得，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_55 := inBand 50000 200000
theorem rule_e4c724de63d9_55 (fen : Nat) :
    check_e4c724de63d9_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_55 49999, check_e4c724de63d9_55 50000, check_e4c724de63d9_55 200000, check_e4c724de63d9_55 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十六条　违反本条例第十九条第一款规定，擅自占用城市道路、广场、桥梁、下穿通（隧）道以及其他公共场地开展经营、宣传等活动的，责令改正；拒不改正的，对个人处二百元罚款，对单位处一千元以上二千元以下罚款。
违反本条例第十九条第二款规定，占用城市道路开展棋牌等娱乐活动的，责令改正；拒不改正的，处二百元罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_e4c724de63d9_56 := inBand 100000 200000
theorem rule_e4c724de63d9_56 (fen : Nat) :
    check_e4c724de63d9_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_e4c724de63d9_56 99999, check_e4c724de63d9_56 100000, check_e4c724de63d9_56 200000, check_e4c724de63d9_56 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十七条　违反本条例第二十条规定，经营者超出门窗、外墙摆卖物品或者进行其他经营活动的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4c724de63d9_57 := inBand 5000 20000
theorem rule_e4c724de63d9_57 (fen : Nat) :
    check_e4c724de63d9_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4c724de63d9_57 4999, check_e4c724de63d9_57 5000, check_e4c724de63d9_57 20000, check_e4c724de63d9_57 20001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十八条　违反本条例第二十二条规定，未经批准擅自设置大型户外广告的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可以处一万元以上五万元以下罚款；户外广告设置违反标准和规范的，责令限期改正，逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4c724de63d9_58 := inBand 1000000 5000000
theorem rule_e4c724de63d9_58 (fen : Nat) :
    check_e4c724de63d9_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4c724de63d9_58 999999, check_e4c724de63d9_58 1000000, check_e4c724de63d9_58 5000000, check_e4c724de63d9_58 5000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十条　违反本条例第二十六条第一款规定，围挡陈旧、破损、污脏不及时修缮、更换的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_60 := inBand 50000 200000
theorem rule_e4c724de63d9_60 (fen : Nat) :
    check_e4c724de63d9_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_60 49999, check_e4c724de63d9_60 50000, check_e4c724de63d9_60 200000, check_e4c724de63d9_60 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十一条　违反本条例第二十七条规定，有下列情形之一的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款：
（一）在施工工地外堆放物料、机具和废弃物等的；
（二）在施工工地内堆放物料，高度超过围挡顶部，或者紧贴围挡堆放的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e4c724de63d9_61 := inBand 200000 1000000
theorem rule_e4c724de63d9_61 (fen : Nat) :
    check_e4c724de63d9_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e4c724de63d9_61 199999, check_e4c724de63d9_61 200000, check_e4c724de63d9_61 1000000, check_e4c724de63d9_61 1000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十二条　违反本条例第二十八条第二款规定，未按照建设工程设计方案设置景观照明的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4c724de63d9_62 := inBand 2000000 10000000
theorem rule_e4c724de63d9_62 (fen : Nat) :
    check_e4c724de63d9_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4c724de63d9_62 1999999, check_e4c724de63d9_62 2000000, check_e4c724de63d9_62 10000000, check_e4c724de63d9_62 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十三条　违反本条例第三十条第一款规定，经营者未在规定的时间和场地经营的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。经营者未保持摊位及周围整洁，影响环境卫生的，责令改正或者清除；拒不改正或者清除的，代为清除，其费用由违法行为人承担，并可以处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_63 := inBand 50000 200000
theorem rule_e4c724de63d9_63 (fen : Nat) :
    check_e4c724de63d9_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_63 49999, check_e4c724de63d9_63 50000, check_e4c724de63d9_63 200000, check_e4c724de63d9_63 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十四条　违反本条例第三十一条第一款规定，所有权人或者管理人未制定管理制度的，或者未督促经营者遵守管理规定的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c724de63d9_64 := inBand 50000 200000
theorem rule_e4c724de63d9_64 (fen : Nat) :
    check_e4c724de63d9_64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c724de63d9_64 49999, check_e4c724de63d9_64 50000, check_e4c724de63d9_64 200000, check_e4c724de63d9_64 200001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十五条　违反本条例第三十二条规定，经营者未采取有效措施防止路面污损、污水外流或者废弃物抛撒滴漏的，责令改正或者限期清除；拒不改正或者清除的，代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4c724de63d9_65 := inBand 5000 20000
theorem rule_e4c724de63d9_65 (fen : Nat) :
    check_e4c724de63d9_65 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4c724de63d9_65 4999, check_e4c724de63d9_65 5000, check_e4c724de63d9_65 20000, check_e4c724de63d9_65 20001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十六条　违反本条例第三十三条规定，在居民住宅区、学校、医院、机关等噪声敏感建筑物周围产生社会生活噪声污染的，责令改正，予以警告；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处一万元以上三万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_e4c724de63d9_66 := inBand 20000 50000
theorem rule_e4c724de63d9_66 (fen : Nat) :
    check_e4c724de63d9_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e4c724de63d9_66 19999, check_e4c724de63d9_66 20000, check_e4c724de63d9_66 50000, check_e4c724de63d9_66 50001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十七条　违反本条例第三十四条第二款规定，建筑垃圾消纳场未办理建筑垃圾处置核准手续，擅自接收或者处置建筑垃圾的，责令限期改正，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4c724de63d9_67 := inBand 2000000 10000000
theorem rule_e4c724de63d9_67 (fen : Nat) :
    check_e4c724de63d9_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4c724de63d9_67 1999999, check_e4c724de63d9_67 2000000, check_e4c724de63d9_67 10000000, check_e4c724de63d9_67 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第六十八条　违反本条例第三十五条规定，有下列情形之一的，责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）未按照规定设置硬质密闭围挡、沉砂池、洒水抑尘、车辆冲洗等设施设备的；
（二）未有效使用前项规定的设施设备的；
（三）未硬化处理进出口路面的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4c724de63d9_68 := inBand 2000000 10000000
theorem rule_e4c724de63d9_68 (fen : Nat) :
    check_e4c724de63d9_68 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4c724de63d9_68 1999999, check_e4c724de63d9_68 2000000, check_e4c724de63d9_68 10000000, check_e4c724de63d9_68 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第七十条　违反本条例第三十八条规定的，责令限期改正，对个人处五十元以上二百元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4c724de63d9_70 := inBand 5000 20000
theorem rule_e4c724de63d9_70 (fen : Nat) :
    check_e4c724de63d9_70 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4c724de63d9_70 4999, check_e4c724de63d9_70 5000, check_e4c724de63d9_70 20000, check_e4c724de63d9_70 20001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第七十一条　违反本条例第三十九条规定，未按照规定的时间或者地点投放大件垃圾的，责令限期改正，对个人处五十元以上二百元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4c724de63d9_71 := inBand 5000 20000
theorem rule_e4c724de63d9_71 (fen : Nat) :
    check_e4c724de63d9_71 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4c724de63d9_71 4999, check_e4c724de63d9_71 5000, check_e4c724de63d9_71 20000, check_e4c724de63d9_71 20001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第七十二条　违反本条例第四十条规定，未按照标准设置环境卫生设施的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e4c724de63d9_72 := inBand 100000 500000
theorem rule_e4c724de63d9_72 (fen : Nat) :
    check_e4c724de63d9_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e4c724de63d9_72 99999, check_e4c724de63d9_72 100000, check_e4c724de63d9_72 500000, check_e4c724de63d9_72 500001) =
    (false, true, true, false) := by decide

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_7794bf47bbd3_33 := reached 20250101
theorem rule_7794bf47bbd3_33 (d : Nat) (h : check_7794bf47bbd3_33 d) (later : Nat) (le : d ≤ later) :
    check_7794bf47bbd3_33 later := reached_later h le
example : ¬ check_7794bf47bbd3_33 20241231 ∧ check_7794bf47bbd3_33 20250101 := by
  unfold check_7794bf47bbd3_33 reached
  decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第四十五条　违反本条例第三十九条规定，有下列情形之一的，由有关部门予以处罚：
（一）对饲养的犬只不进行强制免疫接种的，由动物卫生监督机构责令改正，给予警告；拒不改正的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以并处一千元以下罚款；
（二）携带犬只出户，未使用牵引绳的或者乘坐电梯、出入人员密集场所未采取给犬只配戴嘴套、将犬只装入犬笼犬袋等安全防范措施的，由公安机关给予警告；拒不改正的，处二百元以上五百元以下罚款；
（三）携带犬只出户，未及时清理犬只粪便的，由城管执法部门责令清理；拒不清理的，可以代为清理，所需费用由违法行为人承担，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例第三十九条规定，有下列情形之一的，由有关部门予以处罚：」
-/
def check_7271edafc76c_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7271edafc76c_45 (x1 x2 x3 : Bool) :
    check_7271edafc76c_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7271edafc76c_45, and_assoc]
example : (check_7271edafc76c_45 false false false, check_7271edafc76c_45 false false true, check_7271edafc76c_45 true false false) =
    (false, true, true) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第十条　业主大会会议或者其他共同决定可以采用现场集体讨论、书面征求意见或者电子信息技术等方式召开。表决应当采取实名制，具有真实性和可追溯性。
业主大会会议或者其他共同决定的表决情况及统计结果应当客观真实，不得弄虚作假。会议组织方应当在三日内将表决情况及统计结果在物业服务区域显著位置公示，并通过互联网等方式告知业主，公示期不少于七日。
公示期内，业主认为存在弄虚作假等情况的，可以持相关材料，向业主委员会或者物业所在地街道办事处（乡镇人民政府）书面申请核实。业主委员会或者街道办事处（乡镇人民政府）应当自收到申请之日起三十日内进行核实，根据核实情况作出处理决定，并及时向申请人反馈。属于本条例第九条第二款规定情形的，业主可以持相关材料，向物业所在地县（区）人民政府住房城乡建设主管部门书面申请核实。
日数余量 · 「三日内」
-/
def check_a28ed77b1bf1_10 := remaining .day 3
theorem rule_a28ed77b1bf1_10 (used : Nat) :
    (∃ r : Int, check_a28ed77b1bf1_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a28ed77b1bf1_10 .day 2, check_a28ed77b1bf1_10 .day 3, check_a28ed77b1bf1_10 .day 4, check_a28ed77b1bf1_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第十五条　物业服务区域内有下列情形之一的，业主依法向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当依法组织成立物业管理委员会：
（一）不具备设立业主大会条件的；
（二）具备设立条件，经物业所在地街道办事处（乡镇人民政府）指导后仍不能成立业主大会的；
（三）业主委员会任期届满，经组织换届仍不能产生新一届业主委员会的；
（四）不能依法选举产生业主委员会其他情形的。
物业管理委员会组成人员为七人至十五人的单数，一般由业主代表和街道办事处（乡镇人民政府）、居（村）民委员会、辖区公安派出所派员组成。其中，业主代表不少于二分之一。物业管理委员会主任由街道办事处（乡镇人民政府）指派人员担任。
物业管理委员会中的业主代表按照本条例第八条规定的业主大会筹备组中业主代表产生的条件和程序确定。
物业管理委员会成员名单应当自成立之日起三日内在物业服务区域显著位置公示。自物业管理委员会成立之日起十五日内，街道办事处（乡镇人民政府）应当书面告知物业所在地县（区）人民政府住房城乡建设主管部门。
物业管理委员会在临时管理期间，组织业主共同决定物业管理事项，推进业主委员会选举，自业主委员会选举产生之日起停止履行职责并办理移交手续。
日数余量 · 「自成立之日起三日内」
-/
def check_a28ed77b1bf1_15 := remaining .day 3
theorem rule_a28ed77b1bf1_15 (used : Nat) :
    (∃ r : Int, check_a28ed77b1bf1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a28ed77b1bf1_15 .day 2, check_a28ed77b1bf1_15 .day 3, check_a28ed77b1bf1_15 .day 4, check_a28ed77b1bf1_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第十八条　物业交付使用十五日前，建设单位和物业服务人应当邀请买受人代表、物业所在地县（区）人民政府住房城乡建设主管部门、街道办事处（乡镇人民政府）代表参加物业承接查验。
买受人代表应当由县（区）人民政府住房城乡建设主管部门从公开报名的买受人中确定并公示。建设单位和施工单位的股东、工作人员及其近亲属不得作为买受人代表。
物业服务人应当自物业承接后三十日内，制作共用设施设备清单公示牌，在物业服务区域显著位置持续公示。
日数余量 · 「三十日内」
-/
def check_a28ed77b1bf1_18 := remaining .day 30
theorem rule_a28ed77b1bf1_18 (used : Nat) :
    (∃ r : Int, check_a28ed77b1bf1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a28ed77b1bf1_18 .day 29, check_a28ed77b1bf1_18 .day 30, check_a28ed77b1bf1_18 .day 31, check_a28ed77b1bf1_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第三十六条　建设单位违反本条例第二十一条第一款规定，未办理临时管理规约、前期物业服务合同备案的，由县（区）人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，由县（区）人民政府确定的执法部门处三万元以上十万元以下罚款。
建设单位违反本条例第二十九条第三款规定，未按照规定交存首期维修资金的，由市、县（区）人民政府住房城乡建设主管部门责令限期补交；逾期未补交的，除补交欠交数额外，由市、县（区）人民政府确定的执法部门处欠交金额的二倍以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_a28ed77b1bf1_36 := inBand 3000000 10000000
theorem rule_a28ed77b1bf1_36 (fen : Nat) :
    check_a28ed77b1bf1_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_a28ed77b1bf1_36 2999999, check_a28ed77b1bf1_36 3000000, check_a28ed77b1bf1_36 10000000, check_a28ed77b1bf1_36 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第三十七条　物业服务人违反本条例第十八条第三款规定，未制作共用设施设备清单公示牌并持续公示的，由市、县（区）人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，由县（区）人民政府确定的执法部门处一万元以上三万元以下罚款；
物业服务人违反本条例第二十八条第二款规定，拒绝或者阻碍业主查阅、复制相关收支明细、合同等材料的，由县（区）人民政府确定的执法部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a28ed77b1bf1_37 := inBand 1000000 3000000
theorem rule_a28ed77b1bf1_37 (fen : Nat) :
    check_a28ed77b1bf1_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a28ed77b1bf1_37 999999, check_a28ed77b1bf1_37 1000000, check_a28ed77b1bf1_37 3000000, check_a28ed77b1bf1_37 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a28ed77b1bf1_40 := reached 20240101
theorem rule_a28ed77b1bf1_40 (d : Nat) (h : check_a28ed77b1bf1_40 d) (later : Nat) (le : d ≤ later) :
    check_a28ed77b1bf1_40 later := reached_later h le
example : ¬ check_a28ed77b1bf1_40 20231231 ∧ check_a28ed77b1bf1_40 20240101 := by
  unfold check_a28ed77b1bf1_40 reached
  decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第三十六条　违反本条例第十二条第一款规定，未在指定的地点分类投放生活垃圾的，由县（区）人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_9ddc0d9a03f8_36 := inBand 5000000 50000000
theorem rule_9ddc0d9a03f8_36 (fen : Nat) :
    check_9ddc0d9a03f8_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9ddc0d9a03f8_36 4999999, check_9ddc0d9a03f8_36 5000000, check_9ddc0d9a03f8_36 50000000, check_9ddc0d9a03f8_36 50000001) =
    (false, true, true, false) := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第三十八条　生活垃圾分类收集、运输单位违反本条例第十九条第一款规定的，由县（区）人民政府环境卫生主管部门按照下列规定处罚：
（一）分类收集、运输车辆未喷涂分类标识，运输车辆未安装定位和监控系统并与生活垃圾分类管理信息平台联网的，责令改正，逾期未改正的，处二千元以上二万元以下罚款；运输车辆未保持密闭的，责令改正，处二千元以上二万元以下罚款，拒不改正的，车辆不得上道路行驶。
（二）未按照规定的时间、频次收集、运输生活垃圾的，责令改正，处二千元以上二万元以下罚款；未按照规定路线行驶的，责令改正，处二千元以上二万元以下罚款，拒不改正的，车辆不得上道路行驶。
（三）混合收集、运输已分类的生活垃圾的，责令改正，处五千元以上三万元以下罚款。
（四）未公开联系电话的，或者未建立管理台账，未记录生活垃圾来源、种类、数量、去向等情况的，或者未定期向县（区）人民政府环境卫生主管部门报告记录情况的，责令改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9ddc0d9a03f8_38 := inBand 500000 3000000
theorem rule_9ddc0d9a03f8_38 (fen : Nat) :
    check_9ddc0d9a03f8_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9ddc0d9a03f8_38 499999, check_9ddc0d9a03f8_38 500000, check_9ddc0d9a03f8_38 3000000, check_9ddc0d9a03f8_38 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第三十九条　违反本条例第二十条规定，生活垃圾集中转运设施的运营管理单位未按照规定密闭存放厨余垃圾和其他垃圾的，或者存放时间超过二十四小时的，由县（区）人民政府环境卫生主管部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9ddc0d9a03f8_39 := inBand 100000 1000000
theorem rule_9ddc0d9a03f8_39 (fen : Nat) :
    check_9ddc0d9a03f8_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9ddc0d9a03f8_39 99999, check_9ddc0d9a03f8_39 100000, check_9ddc0d9a03f8_39 1000000, check_9ddc0d9a03f8_39 1000001) =
    (false, true, true, false) := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第四十条　生活垃圾分类处理单位违反本条例第二十二条规定的，由县（区）人民政府环境卫生主管部门按照下列规定处罚：
（一）未分类接收并分类处理生活垃圾的，责令改正，处五千元以上三万元以下罚款。
（二）未安装计量系统并与生活垃圾分类管理信息平台联网的，责令改正；逾期未改正的，处一万元以上三万元以下罚款。
（三）未建立管理台账或者未按照要求报送台账的，责令改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9ddc0d9a03f8_40 := inBand 500000 3000000
theorem rule_9ddc0d9a03f8_40 (fen : Nat) :
    check_9ddc0d9a03f8_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9ddc0d9a03f8_40 499999, check_9ddc0d9a03f8_40 500000, check_9ddc0d9a03f8_40 3000000, check_9ddc0d9a03f8_40 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第四十五条　违反本条例第十七条第一款、第二款规定，对非文物保护单位，擅自在划定的保护范围内进行与保护无关的工程建设或者爆破、钻探、挖掘等作业的；在划定的建设控制地带内，因新建、改建、扩建建（构）筑物和其他设施，破坏老窖池、老作坊和储酒空间周边环境和历史风貌的，由市、县（区）人民政府文化主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
违反本条例第十七条第三款规定，在划定的保护范围和建设控制地带内，新建、改建和扩建对老窖池、老作坊和储酒空间及其环境有污染的项目，由承担生态环境保护监管工作的部门依法给予处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_98c468a8704c_45 := inBand 1000000 5000000
theorem rule_98c468a8704c_45 (fen : Nat) :
    check_98c468a8704c_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_98c468a8704c_45 999999, check_98c468a8704c_45 1000000, check_98c468a8704c_45 5000000, check_98c468a8704c_45 5000001) =
    (false, true, true, false) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第四十七条　违反本条例第十九条第一款规定，所有人、管理人或者使用人未严格按照白酒传统酿造技艺规范，持续、合理使用进入名录的老窖池、老作坊和储酒空间，无正当理由空置在用的浓香型白酒老窖池六个月以上、在用的酱香型白酒老作坊一年以上的，或者未经市人民政府文化主管部门同意，擅自移动在用的浓香型白酒老窖池内窖泥的，由市、县（区）人民政府文化主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_98c468a8704c_47 := inBand 1000000 5000000
theorem rule_98c468a8704c_47 (fen : Nat) :
    check_98c468a8704c_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_98c468a8704c_47 999999, check_98c468a8704c_47 1000000, check_98c468a8704c_47 5000000, check_98c468a8704c_47 5000001) =
    (false, true, true, false) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第五十四条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_98c468a8704c_54 := reached 20181201
theorem rule_98c468a8704c_54 (d : Nat) (h : check_98c468a8704c_54 d) (later : Nat) (le : d ≤ later) :
    check_98c468a8704c_54 later := reached_later h le
example : ¬ check_98c468a8704c_54 20181130 ∧ check_98c468a8704c_54 20181201 := by
  unfold check_98c468a8704c_54 reached
  decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文
第十九条　禁止下列侵害红色资源的行为：
（一）刻划、涂污、损坏旧址、遗址、遗迹、纪念设施、代表性实物等红色物质资源，或者在红色物质资源本体及其附属设施上张贴广告；
（二）污损、损坏或者擅自设置、移动、拆除不可移动红色资源保护标识及其他保护设施；
（三）擅自改建、扩建、迁移、拆除不可移动红色资源；
（四）歪曲、丑化、亵渎、否定红色精神资源；
（五）其他侵害红色资源的行为。
禁止行为 · 「禁止下列侵害红色资源的行为：」
-/
def check_4236045c0ac9_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4236045c0ac9_19 (x1 x2 x3 x4 x5 : Bool) :
    check_4236045c0ac9_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4236045c0ac9_19, and_assoc]
example : (check_4236045c0ac9_19 false false false false false, check_4236045c0ac9_19 false false false false true, check_4236045c0ac9_19 true false false false false) =
    (false, true, true) := by decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文
第四十二条　违反本条例第十九条规定，由县（区）人民政府文化和旅游、退役军人事务、住房城乡建设等部门根据各自职责，按照下列规定给予处罚：
（一）违反第一项、第二项规定，未造成严重后果的，给予警告，责令限期改正，逾期未改正的，处五十元以上二百元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
（二）违反第三项规定，责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款。
（三）违反第四项规定，责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_4236045c0ac9_42 := inBand 5000 20000
theorem rule_4236045c0ac9_42 (fen : Nat) :
    check_4236045c0ac9_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4236045c0ac9_42 4999, check_4236045c0ac9_42 5000, check_4236045c0ac9_42 20000, check_4236045c0ac9_42 20001) =
    (false, true, true, false) := by decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文
第四十三条　违反本条例第二十条第一款规定，由县（区）人民政府文化和旅游、退役军人事务、住房城乡建设等部门根据各自职责，按照下列规定给予处罚：
（一）违反第一项、第二项规定，责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款。
（二）违反第三项规定，责令改正；造成安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_4236045c0ac9_43 := inBand 5000000 50000000
theorem rule_4236045c0ac9_43 (fen : Nat) :
    check_4236045c0ac9_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4236045c0ac9_43 4999999, check_4236045c0ac9_43 5000000, check_4236045c0ac9_43 50000000, check_4236045c0ac9_43 50000001) =
    (false, true, true, false) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第十八条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的行为，有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
（一）取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的；
（二）未取得建设工程规划许可证即开工建设，但已取得城乡规划行政主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的。
任一情形 · 「未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的行为，有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：」
-/
def check_c33ddbb2cd12_18 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c33ddbb2cd12_18 (x1 x2 : Bool) :
    check_c33ddbb2cd12_18 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c33ddbb2cd12_18]
example : (check_c33ddbb2cd12_18 false false, check_c33ddbb2cd12_18 false true, check_c33ddbb2cd12_18 true false) =
    (false, true, true) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第二十三条　查处机关作出限期拆除决定后，当事人逾期不拆除的，具有强制拆除权的机关应当在两个工作日内，在违法建（构）筑物所在地的显著位置和本级人民政府、本单位门户网站或者市级公开发行的报刊上张贴或者刊登催告书，催告限期拆除；催告期不少于三日，最长不超过七日。
经催告仍不自行拆除的，依法作出强制拆除决定，同时公告限定当事人在三日内自行拆除。当事人逾期不拆除的，具有强制拆除权的机关应当按照法定程序实施强制拆除。
工作日数余量 · 「两个工作日内」
-/
def check_c33ddbb2cd12_23 := remaining .workday 2
theorem rule_c33ddbb2cd12_23 (used : Nat) :
    (∃ r : Int, check_c33ddbb2cd12_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c33ddbb2cd12_23 .workday 1, check_c33ddbb2cd12_23 .workday 2, check_c33ddbb2cd12_23 .workday 3, check_c33ddbb2cd12_23 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第三十四条　违反本条例规定，自用或者向他人提供违法建（构）筑物作为生产、经营场所的，责令改正，没收违法所得，处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。明知是违法建（构）筑物而使（租）用该场地作为生产、经营场所的，责令改正，没收违法所得，处二千元以上一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c33ddbb2cd12_34 := inBand 500000 2000000
theorem rule_c33ddbb2cd12_34 (fen : Nat) :
    check_c33ddbb2cd12_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c33ddbb2cd12_34 499999, check_c33ddbb2cd12_34 500000, check_c33ddbb2cd12_34 2000000, check_c33ddbb2cd12_34 2000001) =
    (false, true, true, false) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第三十五条　违反本条例规定，供水、供电、供气企业向违法建设提供服务的，责令改正，可以处五千元以上二万元以下罚款。
其他单位和个人向违法建设提供水、电、气接驳的，责令改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c33ddbb2cd12_35 := inBand 500000 2000000
theorem rule_c33ddbb2cd12_35 (fen : Nat) :
    check_c33ddbb2cd12_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c33ddbb2cd12_35 499999, check_c33ddbb2cd12_35 500000, check_c33ddbb2cd12_35 2000000, check_c33ddbb2cd12_35 2000001) =
    (false, true, true, false) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第三十六条　违反本条例规定，建筑施工单位、个人承接违法建设施工的，责令改正；拒不改正的，没收违法所得，对单位处二万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c33ddbb2cd12_36 := inBand 2000000 10000000
theorem rule_c33ddbb2cd12_36 (fen : Nat) :
    check_c33ddbb2cd12_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c33ddbb2cd12_36 1999999, check_c33ddbb2cd12_36 2000000, check_c33ddbb2cd12_36 10000000, check_c33ddbb2cd12_36 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第三十七条　物业服务企业未履行巡查义务的，发现违法建设不予制止、不及时报告的，责令限期改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c33ddbb2cd12_37 := inBand 1000000 3000000
theorem rule_c33ddbb2cd12_37 (fen : Nat) :
    check_c33ddbb2cd12_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c33ddbb2cd12_37 999999, check_c33ddbb2cd12_37 1000000, check_c33ddbb2cd12_37 3000000, check_c33ddbb2cd12_37 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
