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

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十条　禁止任何单位和个人从事下列行为：
（一） 未经专利权人许可，实施其专利；
（二） 假冒他人专利；
（三） 以非专利产品冒充专利产品，以非专利方法冒充专利方法。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_511dfeb2afa4_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_511dfeb2afa4_20 (x1 x2 x3 : Bool) :
    check_511dfeb2afa4_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_511dfeb2afa4_20, and_assoc]
example : (check_511dfeb2afa4_20 false false false, check_511dfeb2afa4_20 false false true, check_511dfeb2afa4_20 true false false) =
    (false, true, true) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十一条　开展专利发明创造活动有下列情形之一的，可以就专利申请权、专利申请费用、专利年费、利益分配等事项作出约定：
（一） 利用本单位的物质条件进行发明创造的；
（二） 个人兼职进行发明创造的；
（三） 合作或者委托进行发明创造的；
（四） 在其他单位进修、学习或者工作期间进行发明创造的；
（五） 订立其他科学技术研究、开发合同涉及发明创造的。
任一情形 · 「开展专利发明创造活动有下列情形之一的，可以就专利申请权、专利申请费用、专利年费、利益分配等事项作出约定：」
-/
def check_511dfeb2afa4_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_511dfeb2afa4_21 (x1 x2 x3 x4 x5 : Bool) :
    check_511dfeb2afa4_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_511dfeb2afa4_21, and_assoc]
example : (check_511dfeb2afa4_21 false false false false false, check_511dfeb2afa4_21 false false false false true, check_511dfeb2afa4_21 true false false false false) =
    (false, true, true) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十四条　当事人请求市管理专利工作的部门调解专利纠纷，应当符合下列条件：
（一） 请求人是专利权人或者利害关系人；
（二） 有明确的被请求人；
（三） 有明确的请求事项和具体的事实、理由；
（四） 被请求人住所地或者侵权行为地在本市行政区域范围内；
（五） 当事人未就该专利纠纷向人民法院起诉。
全部条件 · 「当事人请求市管理专利工作的部门调解专利纠纷，应当符合下列条件：」
-/
def check_511dfeb2afa4_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_511dfeb2afa4_24 (x1 x2 x3 x4 x5 : Bool) :
    check_511dfeb2afa4_24 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_511dfeb2afa4_24, and_assoc]
example : (check_511dfeb2afa4_24 true true true true true, check_511dfeb2afa4_24 true true true true false, check_511dfeb2afa4_24 false true true true true) =
    (true, false, false) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十七条　市管理专利工作的部门调解专利纠纷时，可以根据双方当事人的意愿调解。经调解达成协议的，应当制作调解书；调解不成或者自决定受理之日起十五个工作日内未达成协议的，终止调解，并告知双方当事人可以依法向人民法院起诉。
工作日数余量 · 「自决定受理之日起十五个工作日内」
-/
def check_511dfeb2afa4_27 := remaining .workday 15
theorem rule_511dfeb2afa4_27 (used : Nat) :
    (∃ r : Int, check_511dfeb2afa4_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_511dfeb2afa4_27 .workday 14, check_511dfeb2afa4_27 .workday 15, check_511dfeb2afa4_27 .workday 16, check_511dfeb2afa4_27 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十九条　市管理专利工作的部门建立举报制度，鼓励单位和个人对专利违法行为进行举报，并为举报人保密。
市管理专利工作的部门接到举报或者发现本条例第二十条所列行为之一的，应当在五个工作日内立案。
工作日数余量 · 「五个工作日内」
-/
def check_511dfeb2afa4_29 := remaining .workday 5
theorem rule_511dfeb2afa4_29 (used : Nat) :
    (∃ r : Int, check_511dfeb2afa4_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_511dfeb2afa4_29 .workday 4, check_511dfeb2afa4_29 .workday 5, check_511dfeb2afa4_29 .workday 6, check_511dfeb2afa4_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第三十七条　违反本条例第三十三条规定，广告经营者、发布者为未提供专利权有效证明的广告主，设计、制作、发布涉及专利的广告的，由市工商行政管理部门责令其限期改正；逾期不改的，可以处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_511dfeb2afa4_37 := inBand 500000 1000000
theorem rule_511dfeb2afa4_37 (fen : Nat) :
    check_511dfeb2afa4_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_511dfeb2afa4_37 499999, check_511dfeb2afa4_37 500000, check_511dfeb2afa4_37 1000000, check_511dfeb2afa4_37 1000001) =
    (false, true, true, false) := by decide

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文
第十五条　五当召保护范围和建设控制地带内禁止下列行为：
（一）建设污染五当召及其环境的设施；
（二）建设与民族风俗习惯、寺庙建筑风格不相协调的建筑物；
（三）未经批准设置监测、测量标志；
（四）滥采乱伐林木、放牧毁坏植被；
（五）野外用火，禁烟区吸烟、燃放烟花爆竹；
（六）在建筑物、附属建筑物上涂污、刻划；
（七）在设有禁止拍摄标志的馆藏文物展馆、陈列馆内拍摄；
（八）在宗教活动区域内张贴广告、使用高音喇叭或者以其他方式造成高噪音污染；
（九）损害各类公共设施；
（十）法律、法规禁止的其他行为。
禁止行为 · 「五当召保护范围和建设控制地带内禁止下列行为：」
-/
def check_4028106d266e_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4028106d266e_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4028106d266e_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4028106d266e_15, and_assoc]
example : (check_4028106d266e_15 false false false false false false false false false false, check_4028106d266e_15 false false false false false false false false false true, check_4028106d266e_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文
第二十五条　违反本条例第十条规定，擅自在五当召保护范围内进行其他工程建设或者爆破、钻探、挖掘等作业的，由市文物行政部门责令改正，造成严重后果的，除赔偿损失外，处5万元以上50万元以下的罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_4028106d266e_25 := inBand 5000000 50000000
theorem rule_4028106d266e_25 (fen : Nat) :
    check_4028106d266e_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_4028106d266e_25 4999999, check_4028106d266e_25 5000000, check_4028106d266e_25 50000000, check_4028106d266e_25 50000001) =
    (false, true, true, false) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第六条　设立公共职业介绍机构和职业中介机构应当具备下列条件：
（一）有明确的业务范围，机构章程和管理制度；
（二）有三十平方米以上的固定场所、计算机等必要办公设施和一定的自有资金；
（三）有三名以上具有大专以上学历、熟悉劳动人事法律、法规、政策，掌握中介服务相关业务知识，并取得中介服务执业资格证书；
（四）有独立承担民事责任的能力；
（五）法律、法规规定的其他条件。
全部条件 · 「设立公共职业介绍机构和职业中介机构应当具备下列条件：」
-/
def check_114b03176ccc_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_114b03176ccc_6 (x1 x2 x3 x4 x5 : Bool) :
    check_114b03176ccc_6 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_114b03176ccc_6, and_assoc]
example : (check_114b03176ccc_6 true true true true true, check_114b03176ccc_6 true true true true false, check_114b03176ccc_6 false true true true true) =
    (true, false, false) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第十一条　公共职业介绍机构和职业中介机构不得有下列行为：
（一）超出核准的业务范围经营；
（二）提供虚假供求信息；
（三）为未满十六周岁的人员介绍职业；
（四）为无合法有效证照的用人单位或者无合法有效身份证件的求职者进行职业介绍；
（五）超标准收费；
（六）以暴力、胁迫、欺诈等方式进行职业介绍活动；
（七）法律、法规规定不得从事的其他活动。
禁止行为 · 「公共职业介绍机构和职业中介机构不得有下列行为：」
-/
def check_114b03176ccc_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_114b03176ccc_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_114b03176ccc_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_114b03176ccc_11, and_assoc]
example : (check_114b03176ccc_11 false false false false false false false, check_114b03176ccc_11 false false false false false false true, check_114b03176ccc_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第十六条　用人单位在招聘人员时不得有下列行为：
（一）提供虚假招聘信息；
（二）招聘无合法有效身份证件的人员；
（三）向被招聘人员收取招聘费用；
（四）以招聘人员为名牟取不正当利益或者进行其他违法活动；
（五）向被招聘人员收取抵押金或者保证金；
（六）扣押被招聘人员身份、学历等证件；
（七）随意到处张贴、发布招聘广告。
禁止行为 · 「用人单位在招聘人员时不得有下列行为：」
-/
def check_114b03176ccc_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_114b03176ccc_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_114b03176ccc_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_114b03176ccc_16, and_assoc]
example : (check_114b03176ccc_16 false false false false false false false, check_114b03176ccc_16 false false false false false false true, check_114b03176ccc_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第二十二条　违反本条例第十条，第十一条第二项、第三项，第十六条第一项、第二项、第七项规定的，由劳动和社会保障、人事行政主管部门责令限期改正，逾期不改正的，处以二百元以上一千元以下罚款。
违反本条例第十一条第一项、第五项规定的，由有关主管部门责令改正，拒不改正的，吊销中介服务许可证。
违反本条例第十六条第三项规定的，由有关主管部门责令停止违法活动，退还所收费用，有违法所得的，没收违法所得。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_114b03176ccc_22 := inBand 20000 100000
theorem rule_114b03176ccc_22 (fen : Nat) :
    check_114b03176ccc_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_114b03176ccc_22 19999, check_114b03176ccc_22 20000, check_114b03176ccc_22 100000, check_114b03176ccc_22 100001) =
    (false, true, true, false) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第二十七条　劳动和社会保障、人事行政主管部门工作人员，有下列行为之一的，给予行政处分，构成犯罪的，依法追究刑事责任：
（一）不按规定条件和时限办理许可证审批手续的；
（二）不及时受理检举、控告，不履行人力资源市场监督管理职责，影响对违法案件查处的；
（三）违法实施行政处罚的；
（四）有玩忽职守、滥用职权、徇私舞弊、收受贿赂等行为的。
任一情形 · 「劳动和社会保障、人事行政主管部门工作人员，有下列行为之一的，给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_114b03176ccc_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_114b03176ccc_27 (x1 x2 x3 x4 : Bool) :
    check_114b03176ccc_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_114b03176ccc_27, and_assoc]
example : (check_114b03176ccc_27 false false false false, check_114b03176ccc_27 false false false true, check_114b03176ccc_27 true false false false) =
    (false, true, true) := by decide

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文
第五十六条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_bdab6769688f_56 := reached 20260701
theorem rule_bdab6769688f_56 (d : Nat) (h : check_bdab6769688f_56 d) (later : Nat) (le : d ≤ later) :
    check_bdab6769688f_56 later := reached_later h le
example : ¬ check_bdab6769688f_56 20260630 ∧ check_bdab6769688f_56 20260701 := by
  unfold check_bdab6769688f_56 reached
  decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第四十五条　供水主管部门应当对供水单位的供水水质、供水管网压力和服务质量进行监督，设置用水户投诉电话和投诉接待人员，受理用水户对水质、水压、水费和供水单位服务质量的投诉。对用水户的投诉应当在三个工作日内答复。
工作日数余量 · 「三个工作日内」
-/
def check_dd076b7da067_45 := remaining .workday 3
theorem rule_dd076b7da067_45 (used : Nat) :
    (∃ r : Int, check_dd076b7da067_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_dd076b7da067_45 .workday 2, check_dd076b7da067_45 .workday 3, check_dd076b7da067_45 .workday 4, check_dd076b7da067_45 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第五十八条　任何单位和个人不得有下列行为：
（一）未经供水单位同意，在公共供水管道、管道直饮水供水管道上直接取水的；
（二）未经过结算水表正常计量用水或者干扰结算水表正常计量的；
（三）擅自改变用水性质的；
（四）转供、转售公共供水的。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_dd076b7da067_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dd076b7da067_58 (x1 x2 x3 x4 : Bool) :
    check_dd076b7da067_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dd076b7da067_58, and_assoc]
example : (check_dd076b7da067_58 false false false false, check_dd076b7da067_58 false false false true, check_dd076b7da067_58 true false false false) =
    (false, true, true) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十条　违反本条例第十六条规定，新建住宅未配套建设管道直饮水供水设施的，由供水主管部门责令补建，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_dd076b7da067_60 := inBand 1000000 5000000
theorem rule_dd076b7da067_60 (fen : Nat) :
    check_dd076b7da067_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dd076b7da067_60 999999, check_dd076b7da067_60 1000000, check_dd076b7da067_60 5000000, check_dd076b7da067_60 5000001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十一条　违反本条例第二十三条规定，擅自启闭供水闸阀，妨碍供水设施正常运行的，由供水主管部门责令停止违法行为，对个人处1000元以上3000元以下罚款，对单位处5000元以上1万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_dd076b7da067_61 := inBand 100000 300000
theorem rule_dd076b7da067_61 (fen : Nat) :
    check_dd076b7da067_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_dd076b7da067_61 99999, check_dd076b7da067_61 100000, check_dd076b7da067_61 300000, check_dd076b7da067_61 300001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十二条　违反本条例第二十六条规定，将其他管道接入管道直饮水管网的，由供水主管部门责令停止违法行为，恢复原状或者采取其他补救措施，对单位可以处5万元以下罚款，对个人可以处1万元以下罚款；拒不改正或者情节严重的，对单位处5万元以上50万元以下罚款，对个人处1万元以上5万元以下罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_dd076b7da067_62 := inBand 5000000 50000000
theorem rule_dd076b7da067_62 (fen : Nat) :
    check_dd076b7da067_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_dd076b7da067_62 4999999, check_dd076b7da067_62 5000000, check_dd076b7da067_62 50000000, check_dd076b7da067_62 50000001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十三条　违反本条例第三十三条第一款规定，拒绝、阻挠供水单位抢修作业的，由供水主管部门责令改正，可以处2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_dd076b7da067_63 := inBand 200000 500000
theorem rule_dd076b7da067_63 (fen : Nat) :
    check_dd076b7da067_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_dd076b7da067_63 199999, check_dd076b7da067_63 200000, check_dd076b7da067_63 500000, check_dd076b7da067_63 500001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十五条　违反本条例第四十六条规定，供水单位未在规定时间内处理用水户投诉或者反映的问题，由供水主管部门责令改正，可以处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_dd076b7da067_65 := inBand 100000 500000
theorem rule_dd076b7da067_65 (fen : Nat) :
    check_dd076b7da067_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_dd076b7da067_65 99999, check_dd076b7da067_65 100000, check_dd076b7da067_65 500000, check_dd076b7da067_65 500001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十七条　违反本条例第五十八条规定，擅自在管道直饮水供水管道上直接取水、转售公共供水或者擅自改变用水性质的，由供水主管部门责令改正，按照下列规定处罚：
（一）追缴擅自在管道直饮水供水管道上直接取水的水费，处可认定水量水费三倍以下罚款；水量不能认定的，按照相同用水性质的正常用水量的三个月的标准追缴水费，对个人处500元以上2000元以下罚款，对单位处5000元以上2万元以下罚款；情节严重的，按照管理权限报经市或者旗县区人民政府批准，可以在一定时间内停止供水；
（二）对转售公共供水或者擅自改变用水性质的农村牧区饮用水用水户可以处200元以上1000元以下罚款；
（三）对转售公共供水或者擅自改变用水性质的其他用水户，处可认定水量水费三倍以下罚款；水量不能认定的，对个人处200元以上1000元以下罚款，对单位处5000元以上2万元以下罚款；情节严重的，按照管理权限报经市或者旗县区人民政府批准，可以在一定时间内停止供水。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_dd076b7da067_67 := inBand 50000 200000
theorem rule_dd076b7da067_67 (fen : Nat) :
    check_dd076b7da067_67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_dd076b7da067_67 49999, check_dd076b7da067_67 50000, check_dd076b7da067_67 200000, check_dd076b7da067_67 200001) =
    (false, true, true, false) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第十四条　供热设施发生故障需要抢修时，热源单位或者供热单位可以先行施工，相关单位应当予以配合；抢修开始后两个工作日内补办有关手续，抢修结束后三日内恢复原状。其他法律法规另有规定的，从其规定。
工作日数余量 · 「两个工作日内」
-/
def check_62d4cfe243e5_14 := remaining .workday 2
theorem rule_62d4cfe243e5_14 (used : Nat) :
    (∃ r : Int, check_62d4cfe243e5_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_62d4cfe243e5_14 .workday 1, check_62d4cfe243e5_14 .workday 2, check_62d4cfe243e5_14 .workday 3, check_62d4cfe243e5_14 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第二十二条　供热单位不得有下列行为：
（一）擅自转让或者出租供热经营许可证；
（二）擅自变卖、转让、移交、接管供热设施、供热区域；
（三）超出许可的供热区域经营；
（四）法律、法规禁止的其他行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_62d4cfe243e5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_62d4cfe243e5_22 (x1 x2 x3 x4 : Bool) :
    check_62d4cfe243e5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_62d4cfe243e5_22, and_assoc]
example : (check_62d4cfe243e5_22 false false false false, check_62d4cfe243e5_22 false false false true, check_62d4cfe243e5_22 true false false false) =
    (false, true, true) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第二十四条　因供热单位责任导致室内温度低于18℃的，供热单位应当退还室内温度未达到规定温度期间的热费。温度不达标期为热用户投诉之日起至温度达标之日止。退还热费的，应当在每年采暖期结束之日起十五日内通知用户并办理退费，但双方另有约定的除外。
日数余量 · 「十五日内」
-/
def check_62d4cfe243e5_24 := remaining .day 15
theorem rule_62d4cfe243e5_24 (used : Nat) :
    (∃ r : Int, check_62d4cfe243e5_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_62d4cfe243e5_24 .day 14, check_62d4cfe243e5_24 .day 15, check_62d4cfe243e5_24 .day 16, check_62d4cfe243e5_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第三十四条　违反本条例第十六条规定，任何组织和个人有下列行为之一的，由供热行政主管部门责令其停止违法行为，限期改正，对个人可以并处5000元以上2万元以下罚款，对单位可以并处5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自连接或者隔断供热管网和其他供热设施；
（二）在供热管道及其附属设施安全保护距离范围内装设路灯杆、种植树木。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_62d4cfe243e5_34 := inBand 500000 2000000
theorem rule_62d4cfe243e5_34 (fen : Nat) :
    check_62d4cfe243e5_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_62d4cfe243e5_34 499999, check_62d4cfe243e5_34 500000, check_62d4cfe243e5_34 2000000, check_62d4cfe243e5_34 2000001) =
    (false, true, true, false) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第三十六条　违反本条例第二十条规定，在采暖期未优先保障供热需求，以电量指标限制热电联产机组对外供热的，由供热行政主管部门责令停止违法行为，限期改正，处以5万元以上10万元以下的罚款；造成热用户损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_62d4cfe243e5_36 := inBand 5000000 10000000
theorem rule_62d4cfe243e5_36 (fen : Nat) :
    check_62d4cfe243e5_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_62d4cfe243e5_36 4999999, check_62d4cfe243e5_36 5000000, check_62d4cfe243e5_36 10000000, check_62d4cfe243e5_36 10000001) =
    (false, true, true, false) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第三十七条　违反本条例第二十二条规定，供热单位有下列行为之一的，由供热行政主管部门责令限期改正，没收违法所得，并处以5万元以上10万元以下罚款：
（一）擅自转让或者出租供热经营许可证；
（二）擅自变卖、转让、移交、接管供热设施、供热区域；
（三）超出许可的供热区域经营。
任一情形 · 「违反本条例第二十二条规定，供热单位有下列行为之一的，由供热行政主管部门责令限期改正，没收违法所得，并处以5万元以上10万元以下罚款：」
-/
def check_62d4cfe243e5_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_62d4cfe243e5_37 (x1 x2 x3 : Bool) :
    check_62d4cfe243e5_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_62d4cfe243e5_37, and_assoc]
example : (check_62d4cfe243e5_37 false false false, check_62d4cfe243e5_37 false false true, check_62d4cfe243e5_37 true false false) =
    (false, true, true) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第十四条　养犬人住所地变更的，应当自变更之日起十个工作日内，持养犬登记证到变更后的住所地登记机关办理变更登记。
养犬人将犬只转让给他人的，受让人应当自受让之日起十个工作日内到登记机关办理变更登记。
工作日数余量 · 「自变更之日起十个工作日内」
-/
def check_b1f6bf4449de_14 := remaining .workday 10
theorem rule_b1f6bf4449de_14 (used : Nat) :
    (∃ r : Int, check_b1f6bf4449de_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b1f6bf4449de_14 .workday 9, check_b1f6bf4449de_14 .workday 10, check_b1f6bf4449de_14 .workday 11, check_b1f6bf4449de_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第二十四条　动物诊疗机构违反本条例第八条第二款规定，出具虚假的狂犬病免疫证明的，由农牧部门没收违法所得和狂犬病免疫证明，并处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b1f6bf4449de_24 := inBand 500000 2000000
theorem rule_b1f6bf4449de_24 (fen : Nat) :
    check_b1f6bf4449de_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b1f6bf4449de_24 499999, check_b1f6bf4449de_24 500000, check_b1f6bf4449de_24 2000000, check_b1f6bf4449de_24 2000001) =
    (false, true, true, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第二十六条　违反本条例第十七条第一款规定，养犬人、犬类经营场所和动物诊疗机构未将死亡犬只送至动物及动物产品无害化处理场所进行处理，由农牧部门责令限期改正，处3000元以上3万元以下罚款；对情节严重的犬类经营场所和动物诊疗机构责令停业整顿，处3万元以上10万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_b1f6bf4449de_26 := inBand 300000 3000000
theorem rule_b1f6bf4449de_26 (fen : Nat) :
    check_b1f6bf4449de_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_b1f6bf4449de_26 299999, check_b1f6bf4449de_26 300000, check_b1f6bf4449de_26 3000000, check_b1f6bf4449de_26 3000001) =
    (false, true, true, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第二十七条　违反本条例第十八条第一款规定，养犬人斗犬、弃犬、虐犬的，由公安机关予以警告；情节严重的，处500元以上3000元以下罚款。
违反本条例第十八条第二款、第三款规定，养犬干扰他人正常生活、污染周边环境，犬吠影响他人学习、休息未有效制止，或者纵犬伤人、扰乱社会秩序，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_b1f6bf4449de_27 := inBand 50000 300000
theorem rule_b1f6bf4449de_27 (fen : Nat) :
    check_b1f6bf4449de_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b1f6bf4449de_27 49999, check_b1f6bf4449de_27 50000, check_b1f6bf4449de_27 300000, check_b1f6bf4449de_27 300001) =
    (false, true, true, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第二十八条　违反本条例第十九条规定，在养犬重点管理区携犬出户时有下列情形之一的，由公安机关责令改正；拒不改正的，处50元以上500元以下罚款：
（一）未为犬只佩戴犬牌；
（二）未由完全民事行为能力人用犬链（绳）牵领；
（三）在楼道、电梯及其他拥挤场合，未收紧犬绳贴身携带犬只；
（四）未主动避让他人，尤其是老年人、残疾人、孕妇和儿童等特殊人群；
（五）未即时清理犬只粪便；
（六）未有效制止犬只吠叫、追咬等攻击他人的行为。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_b1f6bf4449de_28 := inBand 5000 50000
theorem rule_b1f6bf4449de_28 (fen : Nat) :
    check_b1f6bf4449de_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b1f6bf4449de_28 4999, check_b1f6bf4449de_28 5000, check_b1f6bf4449de_28 50000, check_b1f6bf4449de_28 50001) =
    (false, true, true, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第三十条　违反本条例第二十二条第二款规定，在养犬重点管理区从事犬类规模养殖和大型犬、烈性犬销售活动的，由公安机关责令限期改正，处1万元以上5万元以下罚款；逾期未改正的，没收违法养殖、销售的犬只。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b1f6bf4449de_30 := inBand 1000000 5000000
theorem rule_b1f6bf4449de_30 (fen : Nat) :
    check_b1f6bf4449de_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b1f6bf4449de_30 999999, check_b1f6bf4449de_30 1000000, check_b1f6bf4449de_30 5000000, check_b1f6bf4449de_30 5000001) =
    (false, true, true, false) := by decide

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文
第二十三条　禁止下列损害再生水利用设施和危及再生水使用安全的行为：
（一）将再生水管道与其他供水管道连接；
（二）私装、改装、拆卸、倒装、损坏计量器具；
（三）擅自接入、拆卸、移动、占压、操作、改装、损坏再生水利用设施；
（四）在再生水利用设施保护范围内排放腐蚀性、放射性、易燃易爆等有毒有害物质和污水，倾倒垃圾，搭建建筑物或者构筑物，挖坑取土，爆破，打桩，埋设线杆，堆物，种植树木和农作物；
（五）其他损害再生水利用设施和危及再生水使用安全的行为。
禁止行为 · 「禁止下列损害再生水利用设施和危及再生水使用安全的行为：」
-/
def check_17accc1d7e15_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_17accc1d7e15_23 (x1 x2 x3 x4 x5 : Bool) :
    check_17accc1d7e15_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_17accc1d7e15_23, and_assoc]
example : (check_17accc1d7e15_23 false false false false false, check_17accc1d7e15_23 false false false false true, check_17accc1d7e15_23 true false false false false) =
    (false, true, true) := by decide

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文
第二十七条　违反本条例第二十二条规定，未将再生水利用设施的管道、水箱等设备外表统一为绿色，未在出水口处采取防护措施并标有“非饮用水”字样的，由城市管理综合执法部门责令限期改正；逾期不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_17accc1d7e15_27 := inBand 1000000 5000000
theorem rule_17accc1d7e15_27 (fen : Nat) :
    check_17accc1d7e15_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_17accc1d7e15_27 999999, check_17accc1d7e15_27 1000000, check_17accc1d7e15_27 5000000, check_17accc1d7e15_27 5000001) =
    (false, true, true, false) := by decide

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文
第二十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_17accc1d7e15_29 := reached 20240301
theorem rule_17accc1d7e15_29 (d : Nat) (h : check_17accc1d7e15_29 d) (later : Nat) (le : d ≤ later) :
    check_17accc1d7e15_29 later := reached_later h le
example : ¬ check_17accc1d7e15_29 20240229 ∧ check_17accc1d7e15_29 20240301 := by
  unfold check_17accc1d7e15_29 reached
  decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第二十条　用人单位因生产经营困难，暂时无法按照工资支付制度规定或者劳动合同约定的时间足额支付劳动者工资的，应当事先或者在逾期之日起三日内，经与工会或者职工代表协商一致后，向劳动者说明情况，可以延期支付工资；但最长不得超过三十日。
日数余量 · 「三日内」
-/
def check_14d503fd401a_20 := remaining .day 3
theorem rule_14d503fd401a_20 (used : Nat) :
    (∃ r : Int, check_14d503fd401a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_14d503fd401a_20 .day 2, check_14d503fd401a_20 .day 3, check_14d503fd401a_20 .day 4, check_14d503fd401a_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第二十七条　用人单位有下列情形之一的，劳动者有权向劳动保障行政部门举报：
（一）未按照劳动合同约定支付劳动者工资的；
（二）支付劳动者工资低于当地最低工资标准的；
（三）拖欠或者克扣劳动者工资的；
（四）拒不支付或者不足额支付劳动者延长工作时间工资的；
（五）法定代表人或者经营负责人逃匿或者转移财产，可能影响劳动者工资支付的；
（六）以实物、非货币形式支付工资的；
（七）其他工资支付违法行为。
任一情形 · 「用人单位有下列情形之一的，劳动者有权向劳动保障行政部门举报：」
-/
def check_14d503fd401a_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_14d503fd401a_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_14d503fd401a_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_14d503fd401a_27, and_assoc]
example : (check_14d503fd401a_27 false false false false false false false, check_14d503fd401a_27 false false false false false false true, check_14d503fd401a_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第二十八条　劳动保障行政部门应当建立健全工资支付投诉举报制度，设置投诉举报接待室和信箱，公布举报电话，为投诉举报人提供便利条件。
劳动保障行政部门接到举报后，应当在五个工作日内作是否立案的决定；力案后应当及时依法调查处理，在六十日内将处理结果告知举报人。
工作日数余量 · 「五个工作日内」
-/
def check_14d503fd401a_28 := remaining .workday 5
theorem rule_14d503fd401a_28 (used : Nat) :
    (∃ r : Int, check_14d503fd401a_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_14d503fd401a_28 .workday 4, check_14d503fd401a_28 .workday 5, check_14d503fd401a_28 .workday 6, check_14d503fd401a_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第三十四条　用人单位有下列情形之一的，由劳动保障行政部门给予警告，责令限期改正；逾期未改正的，处以二千元以上五千元以下罚款：
（一）未制定、公布工资支付制度的；
（二）未向劳动保障行政部门进行工资制度备案的；
（三）拒绝向劳动者本人提供工资支付清单的；
（四）未保存工资支付清单的；
（五）被列入监控和警示名单未定期书面报告工资支付情况的；
（六）以实物等非货币形式支付劳动者工资的。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_14d503fd401a_34 := inBand 200000 500000
theorem rule_14d503fd401a_34 (fen : Nat) :
    check_14d503fd401a_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_14d503fd401a_34 199999, check_14d503fd401a_34 200000, check_14d503fd401a_34 500000, check_14d503fd401a_34 500001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第三十五条　用人单位伪造、变造、隐匿、销毁工资支付清单和相关资料的，由劳动保障行政部门给予警告，责令限期改正，并对其法定代表人或者主要负责人处以二千元以上二万元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_14d503fd401a_35 := inBand 200000 2000000
theorem rule_14d503fd401a_35 (fen : Nat) :
    check_14d503fd401a_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_14d503fd401a_35 199999, check_14d503fd401a_35 200000, check_14d503fd401a_35 2000000, check_14d503fd401a_35 2000001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第三十六条　建设、施工总承包企业等单位违反第二十三条规定，非法将工程发包、分包或者转包给不具备用工主体资格或者资质条件的组织或者个人，工程项目业主违反第二十四条规定，致使承包单位拖欠劳动者工资的，由劳动保障行政部门责令限期改正；逾期不改正的，可处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_14d503fd401a_36 := inBand 500000 1000000
theorem rule_14d503fd401a_36 (fen : Nat) :
    check_14d503fd401a_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_14d503fd401a_36 499999, check_14d503fd401a_36 500000, check_14d503fd401a_36 1000000, check_14d503fd401a_36 1000001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第三十八条　用人单位未经劳动保障行政部门批准，实行综合计算工时工作制和不定时工作制的，劳动保障行政部门责令其补办审批手续，并依法向劳动者支付延长工作时间的工资，拒不执行的，对用人单位处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_14d503fd401a_38 := inBand 500000 1000000
theorem rule_14d503fd401a_38 (fen : Nat) :
    check_14d503fd401a_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_14d503fd401a_38 499999, check_14d503fd401a_38 500000, check_14d503fd401a_38 1000000, check_14d503fd401a_38 1000001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第三十九条　变更后的用人单位违反第三十一条规定，未清偿所拖欠劳动者工资的，由劳动保障行政部门给予警告，责令限期改正；逾期不改正的，可处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_14d503fd401a_39 := inBand 500000 1000000
theorem rule_14d503fd401a_39 (fen : Nat) :
    check_14d503fd401a_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_14d503fd401a_39 499999, check_14d503fd401a_39 500000, check_14d503fd401a_39 1000000, check_14d503fd401a_39 1000001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第四十条　用人单位无理阻挠、抗拒劳动保障行政部门及其监察人员监督检查或者打击报复举报人员的，劳动保障行政部门视其情节轻重，处以五千元以上一万元以下罚款；违反治安管理的，移交公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_14d503fd401a_40 := inBand 500000 1000000
theorem rule_14d503fd401a_40 (fen : Nat) :
    check_14d503fd401a_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_14d503fd401a_40 499999, check_14d503fd401a_40 500000, check_14d503fd401a_40 1000000, check_14d503fd401a_40 1000001) =
    (false, true, true, false) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文
第二十四条　违反本条例规定，有下列行为之一的，由商业网点行政主管部门责令建设单位限期改正，并可处以二万元以上十万元以下罚款：
（一）新建和改建居民住宅小区未按规划建设配套商业网点的；
（二）新建和改建居民住宅小区未按规划确定的位置和规模建设配套商业网点的；
（三）新建和改建居民住宅小区未与住宅同步建设配套商业网点的。
任一情形 · 「违反本条例规定，有下列行为之一的，由商业网点行政主管部门责令建设单位限期改正，并可处以二万元以上十万元以下罚款：」
-/
def check_16cacf10d39e_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_16cacf10d39e_24 (x1 x2 x3 : Bool) :
    check_16cacf10d39e_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_16cacf10d39e_24, and_assoc]
example : (check_16cacf10d39e_24 false false false, check_16cacf10d39e_24 false false true, check_16cacf10d39e_24 true false false) =
    (false, true, true) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文
第二十五条　违反本条例规定，擅自改变配套商业网点用途的，由商业网点行政主管部门责令限期改正，并可处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_16cacf10d39e_25 := inBand 200000 1000000
theorem rule_16cacf10d39e_25 (fen : Nat) :
    check_16cacf10d39e_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_16cacf10d39e_25 199999, check_16cacf10d39e_25 200000, check_16cacf10d39e_25 1000000, check_16cacf10d39e_25 1000001) =
    (false, true, true, false) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文
第二十六条　违反本条例规定，擅自拆除配套商业网点的，由商业网点行政主管部门责令恢复原建筑或者补建，并可处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_16cacf10d39e_26 := inBand 1000000 10000000
theorem rule_16cacf10d39e_26 (fen : Nat) :
    check_16cacf10d39e_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_16cacf10d39e_26 999999, check_16cacf10d39e_26 1000000, check_16cacf10d39e_26 10000000, check_16cacf10d39e_26 10000001) =
    (false, true, true, false) := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第十三条　有下列情形之一的，应当变更地名：
（一）未体现正确的国家观、历史观、民族观、文化观、宗教观，影响民族团结进步；
（二）因行政区划变更、城乡建设改造或者自然变化等原因造成地理实体的位置、范围发生变化而使原有名称失去存在价值或者名不符实的地名。
任一情形 · 「有下列情形之一的，应当变更地名：」
-/
def check_be39493878b4_13 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_be39493878b4_13 (x1 x2 : Bool) :
    check_be39493878b4_13 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_be39493878b4_13]
example : (check_be39493878b4_13 false false, check_be39493878b4_13 false true, check_be39493878b4_13 true false) =
    (false, true, true) := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第十四条　有下列情形之一的，可以变更地名：
（一）道路起止点、走向或者指位功能发生变化，需要变更路名；
（二）因产权所有人提出申请，需要变更大型建筑（构筑）物名称。
任一情形 · 「有下列情形之一的，可以变更地名：」
-/
def check_be39493878b4_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_be39493878b4_14 (x1 x2 : Bool) :
    check_be39493878b4_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_be39493878b4_14]
example : (check_be39493878b4_14 false false, check_be39493878b4_14 false true, check_be39493878b4_14 true false) =
    (false, true, true) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第五十八条　城乡规划主管部门应当依照国家、自治区有关规定，对建设工程是否符合规划条件予以核实。
建设工程竣工后，建设单位或者个人应当持有关材料向城乡规划主管部门申请建设工程规划核实。城乡规划主管部门应当于二十个工作日内作出核实决定。对符合规划条件的，核发建设工程规划核实合格证。未经核实或者经核实不合格的，建设单位不得组织竣工验收，房产管理部门不得办理房屋产权登记手续。
旧小区改建时，应当将批准地块内规划确定不予保留的建（构）筑物全部拆除后，方可对建设工程是否符合规划条件予以核实。
建设单位应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
工作日数余量 · 「二十个工作日内」
-/
def check_4bcc27febdad_58 := remaining .workday 20
theorem rule_4bcc27febdad_58 (used : Nat) :
    (∃ r : Int, check_4bcc27febdad_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4bcc27febdad_58 .workday 19, check_4bcc27febdad_58 .workday 20, check_4bcc27febdad_58 .workday 21, check_4bcc27febdad_58 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第六十三条　建设单位应当按照规划条件进行建设。确需调整规划条件的，建设单位应当持建设项目批准、核准或者备案文件、土地使用权属证件、建设用地规划许可证和现状地形图，向城乡规划主管部门提出书面申请。经审查对符合控制性详细规划的，应当自提出调整规划条件申请之日起二十日内批准，并将依法调整后的规划条件通报同级国土资源主管部门并依法公示；对不符合控制性详细规划的，城乡规划主管部门不得批准，并书面告知理由。
建设单位应当及时将依法调整后的规划条件报同级国土资源主管部门备案。
日数余量 · 「自提出调整规划条件申请之日起二十日内」
-/
def check_4bcc27febdad_63 := remaining .day 20
theorem rule_4bcc27febdad_63 (used : Nat) :
    (∃ r : Int, check_4bcc27febdad_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4bcc27febdad_63 .day 19, check_4bcc27febdad_63 .day 20, check_4bcc27febdad_63 .day 21, check_4bcc27febdad_63 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第六十九条　任何单位和个人都有权对城乡规划的制定、实施、修改调整和监督检查提出意见和建议，有权向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划的行为。城乡规划主管部门和城市管理部门应当健全制度，畅通渠道，认真研究相关意见和建议；接到举报或者控告违反城乡规划行为的，应当自接到举报或者控告之日起十日内组织核查、处理。
日数余量 · 「自接到举报或者控告之日起十日内」
-/
def check_4bcc27febdad_69 := remaining .day 10
theorem rule_4bcc27febdad_69 (used : Nat) :
    (∃ r : Int, check_4bcc27febdad_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4bcc27febdad_69 .day 9, check_4bcc27febdad_69 .day 10, check_4bcc27febdad_69 .day 11, check_4bcc27febdad_69 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第八十条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4bcc27febdad_80 := inBand 1000000 5000000
theorem rule_4bcc27febdad_80 (fen : Nat) :
    check_4bcc27febdad_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4bcc27febdad_80 999999, check_4bcc27febdad_80 1000000, check_4bcc27febdad_80 5000000, check_4bcc27febdad_80 5000001) =
    (false, true, true, false) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第八十一条　擅自调整已建成建筑物、构筑物的规划使用性质的，由城乡规划主管部门责令限期改正，并处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_4bcc27febdad_81 := inBand 500000 1000000
theorem rule_4bcc27febdad_81 (fen : Nat) :
    check_4bcc27febdad_81 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4bcc27febdad_81 499999, check_4bcc27febdad_81 500000, check_4bcc27febdad_81 1000000, check_4bcc27febdad_81 1000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第二十三条　申请城市公共汽车线路运营权应当具备下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆或者提供保证符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营要求的线路运营方案以及经营资金；
（四）具有相应的管理人员和与运营业务相适应的从业人员；
（五）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（六）法律、法规规定的其他条件。
全部条件 · 「申请城市公共汽车线路运营权应当具备下列条件：」
-/
def check_843d252c2bb0_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_843d252c2bb0_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_843d252c2bb0_23 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_843d252c2bb0_23, and_assoc]
example : (check_843d252c2bb0_23 true true true true true true, check_843d252c2bb0_23 true true true true true false, check_843d252c2bb0_23 false true true true true true) =
    (true, false, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第二十六条　城市公共汽车线路运营权期限内，运营企业应当提供连续运营服务，不得擅自停止运营。
确需暂停或者终止运营服务的，运营企业应当提前三个月向城市公共交通主管部门提出书面申请。城市公共交通主管部门应当在接到申请之日起六十日内作出决定并向社会公布。决定作出之日前，运营企业不得停止运营服务。
日数余量 · 「六十日内」
-/
def check_843d252c2bb0_26 := remaining .day 60
theorem rule_843d252c2bb0_26 (used : Nat) :
    (∃ r : Int, check_843d252c2bb0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_843d252c2bb0_26 .day 59, check_843d252c2bb0_26 .day 60, check_843d252c2bb0_26 .day 61, check_843d252c2bb0_26 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第三十一条　从事城市公共汽车客运服务的驾驶人员应当具备下列条件：
（一）具有履行岗位职责的能力；
（二）身心健康，无可能危及运营安全的疾病或者病史；
（三）无吸毒或者暴力犯罪记录；
（四）取得与准驾车型相符的机动车驾驶证且实习期满；
（五）最近连续三个记分周期内没有记满十二分违规记录；
（六）无交通肇事犯罪、危险驾驶犯罪记录，无饮酒后驾驶记录。
全部条件 · 「从事城市公共汽车客运服务的驾驶人员应当具备下列条件：」
-/
def check_843d252c2bb0_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_843d252c2bb0_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_843d252c2bb0_31 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_843d252c2bb0_31, and_assoc]
example : (check_843d252c2bb0_31 true true true true true true, check_843d252c2bb0_31 true true true true true false, check_843d252c2bb0_31 false true true true true true) =
    (true, false, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第三十四条　有下列情形之一的，乘客可以拒绝支付车费：
（一）运营车辆未按照规定公布收费标准；
（二）运营企业未按规定的标准收费；
（三）运营企业无法提供车票凭证或者车票凭证不符合规定。
任一情形 · 「有下列情形之一的，乘客可以拒绝支付车费：」
-/
def check_843d252c2bb0_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_843d252c2bb0_34 (x1 x2 x3 : Bool) :
    check_843d252c2bb0_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_843d252c2bb0_34, and_assoc]
example : (check_843d252c2bb0_34 false false false, check_843d252c2bb0_34 false false true, check_843d252c2bb0_34 true false false) =
    (false, true, true) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第四十三条　城市公共交通主管部门和运营企业应当分别建立城市公共汽车客运服务投诉受理制度并向社会公布，通过公布监督投诉电话、电子邮箱、网络平台等方式，接受公众对城市公共汽车客运服务和管理的建议和投诉。对实名提出并留有明确联系方式的，应当在十个工作日内将处理情况反馈建议人、投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_843d252c2bb0_43 := remaining .workday 10
theorem rule_843d252c2bb0_43 (used : Nat) :
    (∃ r : Int, check_843d252c2bb0_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_843d252c2bb0_43 .workday 9, check_843d252c2bb0_43 .workday 10, check_843d252c2bb0_43 .workday 11, check_843d252c2bb0_43 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第四十七条　违反本条例第十四条、第十五条、第十六条、第十七条、第二十九条规定，运营企业对城市公共汽车客运服务设施管理不善，线路站牌、候车亭设置不符合标准和规范要求，广告设置不规范，未遵守运营规定的，由城市公共交通主管部门责令限期改正；逾期不改正的，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_843d252c2bb0_47 := inBand 500000 1000000
theorem rule_843d252c2bb0_47 (fen : Nat) :
    check_843d252c2bb0_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_843d252c2bb0_47 499999, check_843d252c2bb0_47 500000, check_843d252c2bb0_47 1000000, check_843d252c2bb0_47 1000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十条　违反本条例第二十五条规定，取得城市公共汽车线路运营权之日起六个月内，无正当理由未开始运营的，由城市公共交通主管部门责令限期改正；逾期未改正的，处1万元以上3万元以下罚款；拒不改正或者不具备改正条件的，收回线路运营权。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_843d252c2bb0_50 := inBand 1000000 3000000
theorem rule_843d252c2bb0_50 (fen : Nat) :
    check_843d252c2bb0_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_843d252c2bb0_50 999999, check_843d252c2bb0_50 1000000, check_843d252c2bb0_50 3000000, check_843d252c2bb0_50 3000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十一条　违反本条例第二十六条规定，运营企业擅自停止运营服务的，由城市公共交通主管部门责令立即改正，处1万元以上3万元以下罚款；拒不改正或者不具备改正条件的，收回线路运营权。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_843d252c2bb0_51 := inBand 1000000 3000000
theorem rule_843d252c2bb0_51 (fen : Nat) :
    check_843d252c2bb0_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_843d252c2bb0_51 999999, check_843d252c2bb0_51 1000000, check_843d252c2bb0_51 3000000, check_843d252c2bb0_51 3000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十二条　违反本条例第三十条规定，运营企业未在运营开始前将车辆配置情况报城市公共交通主管部门备案，投入运营的车辆不符合规定要求的，由城市公共交通主管部门责令限期改正；逾期未改正的，处1万元以上3万元以下罚款；拒不改正或者有其他严重情节的，可以收回线路运营权。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_843d252c2bb0_52 := inBand 1000000 3000000
theorem rule_843d252c2bb0_52 (fen : Nat) :
    check_843d252c2bb0_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_843d252c2bb0_52 999999, check_843d252c2bb0_52 1000000, check_843d252c2bb0_52 3000000, check_843d252c2bb0_52 3000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十三条　违反本条例第三十一条规定，从事城市公共汽车客运服务的驾驶人员不具备规定条件的，由城市公共交通主管部门对其所属运营企业责令限期改正；逾期未改正的，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_843d252c2bb0_53 := inBand 500000 1000000
theorem rule_843d252c2bb0_53 (fen : Nat) :
    check_843d252c2bb0_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_843d252c2bb0_53 499999, check_843d252c2bb0_53 500000, check_843d252c2bb0_53 1000000, check_843d252c2bb0_53 1000001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十四条　违反本条例第三十六条规定，运营企业不提前公告变更运营线路和站点，并报公安机关交通管理部门和城市公共交通主管部门备案的，由城市公共交通主管部门责令限期改正；逾期未改正的，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_843d252c2bb0_54 := inBand 50000 100000
theorem rule_843d252c2bb0_54 (fen : Nat) :
    check_843d252c2bb0_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_843d252c2bb0_54 49999, check_843d252c2bb0_54 50000, check_843d252c2bb0_54 100000, check_843d252c2bb0_54 100001) =
    (false, true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第五十六条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_843d252c2bb0_56 := reached 20240601
theorem rule_843d252c2bb0_56 (d : Nat) (h : check_843d252c2bb0_56 d) (later : Nat) (le : d ≤ later) :
    check_843d252c2bb0_56 later := reached_later h le
example : ¬ check_843d252c2bb0_56 20240531 ∧ check_843d252c2bb0_56 20240601 := by
  unfold check_843d252c2bb0_56 reached
  decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第五条　设立房地产开发企业，应当符合下列条件：
（一）有自己的名称和组织机构；（二）有固定的经营场所；（三）注册资本２００万元以上（其中流动资本不少于１００万元）；
（四）有４名以上房地产、建筑工程专业技术人员（其中中级以上职称的不少于３名），有２名以上专业专职会计人员（其中中级以上职称的不少于１名）；（五）法律、法规规定的其他条件。
全部条件 · 「设立房地产开发企业，应当符合下列条件：」
-/
def check_8b7e46a3ca14_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8b7e46a3ca14_5 (x1 x2 x3 x4 x5 : Bool) :
    check_8b7e46a3ca14_5 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8b7e46a3ca14_5, and_assoc]
example : (check_8b7e46a3ca14_5 true true true true true, check_8b7e46a3ca14_5 true true true true false, check_8b7e46a3ca14_5 false true true true true) =
    (true, false, false) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第十九条　房地产开发项目转让中的受让人，应当在办理土地使用权变更登记手续后的十五日内，持转让合同到房产行政主管部门备案，并办理项目开发人变更等有关手续。
日数余量 · 「十五日内」
-/
def check_8b7e46a3ca14_19 := remaining .day 15
theorem rule_8b7e46a3ca14_19 (used : Nat) :
    (∃ r : Int, check_8b7e46a3ca14_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8b7e46a3ca14_19 .day 14, check_8b7e46a3ca14_19 .day 15, check_8b7e46a3ca14_19 .day 16, check_8b7e46a3ca14_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第二十五条　市房产行政主管部门应当在房地产开发企业申请办理预售登记之日起十日内，详细查验各项证件和资料，并到现场进行查勘。经审查合格的，方可核发《商品房预售许可证》。
日数余量 · 「十日内」
-/
def check_8b7e46a3ca14_25 := remaining .day 10
theorem rule_8b7e46a3ca14_25 (used : Nat) :
    (∃ r : Int, check_8b7e46a3ca14_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8b7e46a3ca14_25 .day 9, check_8b7e46a3ca14_25 .day 10, check_8b7e46a3ca14_25 .day 11, check_8b7e46a3ca14_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第二十七条　商品房预售人应当向商品房预购人出示《商品房预售许可证》。
商品房预售人应当在商品房预售合同签订之日起三十日内，持商品房预售合同到市房产行政主管部门登记备案。
日数余量 · 「三十日内」
-/
def check_8b7e46a3ca14_27 := remaining .day 30
theorem rule_8b7e46a3ca14_27 (used : Nat) :
    (∃ r : Int, check_8b7e46a3ca14_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8b7e46a3ca14_27 .day 29, check_8b7e46a3ca14_27 .day 30, check_8b7e46a3ca14_27 .day 31, check_8b7e46a3ca14_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第三十一条　商品房预购人将预售商品房再次转让的，商品房预售人、预购人与受让人必须签订预售合同的变更协议，并将原合同中约定的内容同时转移给受让人。
预售人在签订预售合同变更协议之日起十五日内，持预售合同变更协议到房产行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_8b7e46a3ca14_31 := remaining .day 15
theorem rule_8b7e46a3ca14_31 (used : Nat) :
    (∃ r : Int, check_8b7e46a3ca14_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8b7e46a3ca14_31 .day 14, check_8b7e46a3ca14_31 .day 15, check_8b7e46a3ca14_31 .day 16, check_8b7e46a3ca14_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第三十二条　违反本条例规定有下列行为之一的，由市房产行政主管部门责令停止违法开发经营活动，并处以开发项目投资额百分之五以下的罚款：
（一）未取得资质证书，擅自从事房地产开发经营活动的；
（二）不按资质等级从事相应开发业务的。
任一情形 · 「违反本条例规定有下列行为之一的，由市房产行政主管部门责令停止违法开发经营活动，并处以开发项目投资额百分之五以下的罚款：」
-/
def check_8b7e46a3ca14_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8b7e46a3ca14_32 (x1 x2 : Bool) :
    check_8b7e46a3ca14_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8b7e46a3ca14_32]
example : (check_8b7e46a3ca14_32 false false, check_8b7e46a3ca14_32 false true, check_8b7e46a3ca14_32 true false) =
    (false, true, true) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第三十五条　违反本条例规定有下列行为之一的，由市房产行政主管部门予以警告、责令限期改正，并处以两万元以下罚款：（一）外埠房地产开发企业到本市从事开发经营活动，未到主管部门登记备案的；（二）不如实记录，不定期报送《房地产开发项目手册》的；（三）不按期办理商品房预售登记备案手续的；（四）未在限期内办理预售合同变更协议备案手续的。
任一情形 · 「违反本条例规定有下列行为之一的，由市房产行政主管部门予以警告、责令限期改正，并处以两万元以下罚款：」
-/
def check_8b7e46a3ca14_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8b7e46a3ca14_35 (x1 x2 x3 x4 : Bool) :
    check_8b7e46a3ca14_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8b7e46a3ca14_35, and_assoc]
example : (check_8b7e46a3ca14_35 false false false false, check_8b7e46a3ca14_35 false false false true, check_8b7e46a3ca14_35 true false false false) =
    (false, true, true) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第四十二条　政府有关部门有下列行为之一的，由其上级主管部门责令其改正，并追究直接责任者的行政责任：（一）违反本条例第十条规定，侵占房地产开发企业正当收益，向房地产开发企业收取国家规定以外费用的；（二）违反本条例第十六条规定，将不符合验收标准的房地产开发项目，验收合格的；（三）违反本条例第二十三条规定，将不符合预售条件的商品房，核发了《商品房预售许可证》批准文号的。
任一情形 · 「政府有关部门有下列行为之一的，由其上级主管部门责令其改正，并追究直接责任者的行政责任：」
-/
def check_8b7e46a3ca14_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8b7e46a3ca14_42 (x1 x2 x3 : Bool) :
    check_8b7e46a3ca14_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8b7e46a3ca14_42, and_assoc]
example : (check_8b7e46a3ca14_42 false false false, check_8b7e46a3ca14_42 false false true, check_8b7e46a3ca14_42 true false false) =
    (false, true, true) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文
第五十六条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_ece0151f5db6_56 := reached 20260701
theorem rule_ece0151f5db6_56 (d : Nat) (h : check_ece0151f5db6_56 d) (later : Nat) (le : d ≤ later) :
    check_ece0151f5db6_56 later := reached_later h le
example : ¬ check_ece0151f5db6_56 20260630 ∧ check_ece0151f5db6_56 20260701 := by
  unfold check_ece0151f5db6_56 reached
  decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第三十八条　违反本条例第二十二条规定，侵占、破坏城市绿地，买卖、转让、租赁、抵押公园绿地、广场用地、防护绿地、区域绿地或者进行与绿地管理、养护无关的建设活动以及其他占用绿地活动的，由区人民政府城市管理部门责令限期退还、恢复原状，可以按照所占绿地面积处每平方米300元以上3000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_fb6ea4ccd338_38 := inBand 30000 300000
theorem rule_fb6ea4ccd338_38 (fen : Nat) :
    check_fb6ea4ccd338_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_fb6ea4ccd338_38 29999, check_fb6ea4ccd338_38 30000, check_fb6ea4ccd338_38 300000, check_fb6ea4ccd338_38 300001) =
    (false, true, true, false) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第三十九条　违反本条例第二十四条规定，有下列行为之一的，由区人民政府城市管理部门责令停止侵害，可以按照下列规定处以罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）在绿地内放养宠物的，处500元以上1000元以下罚款；
（二）在绿地内打鸟的，每次处100元以上200元以下罚款；
（三）在绿地内挖砂的，处1000元以上5000元以下的罚款；
（四）在绿地内利用绿化用水清洗车辆的，处100元以上200元以下罚款；
（五）在绿地内燃放烟花爆竹的，处100元以上500元以下罚款；
（六）在树木上涂、写、刻、画，擅自悬挂、张贴广告或者其他物品的，责令自行清除广告或者其他物品，每处处100元以上200元以下罚款；
（七）除紧急抢修临时搭建围挡外，在树木一米范围内搭建施工围挡以及五米内设置广告牌的，限期拆除，处1000元以上3000元以下罚款；
（八）在非指定区域内露营的，处200元以上500元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_fb6ea4ccd338_39 := inBand 50000 100000
theorem rule_fb6ea4ccd338_39 (fen : Nat) :
    check_fb6ea4ccd338_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fb6ea4ccd338_39 49999, check_fb6ea4ccd338_39 50000, check_fb6ea4ccd338_39 100000, check_fb6ea4ccd338_39 100001) =
    (false, true, true, false) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第四十条　违反本条例第二十五条规定，不服从公共绿地管理单位管理的商业、服务摊点，由区人民政府城市管理部门给予警告，可以并处2000元以上5000元以下罚款；情节严重的，依据国务院《城市绿化条例》第二十八条规定处罚。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_fb6ea4ccd338_40 := inBand 200000 500000
theorem rule_fb6ea4ccd338_40 (fen : Nat) :
    check_fb6ea4ccd338_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_fb6ea4ccd338_40 199999, check_fb6ea4ccd338_40 200000, check_fb6ea4ccd338_40 500000, check_fb6ea4ccd338_40 500001) =
    (false, true, true, false) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_fb6ea4ccd338_45 := reached 20260101
theorem rule_fb6ea4ccd338_45 (d : Nat) (h : check_fb6ea4ccd338_45 d) (later : Nat) (le : d ≤ later) :
    check_fb6ea4ccd338_45 later := reached_later h le
example : ¬ check_fb6ea4ccd338_45 20251231 ∧ check_fb6ea4ccd338_45 20260101 := by
  unfold check_fb6ea4ccd338_45 reached
  decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文
第四十一条　离婚时，双方都主张子女抚养权的，有下列情形之一，且子女随女方生活更有利于其健康成长的，应当以女方的要求为优先：
（一）子女在两周岁以下的；
（二）女方丧失生育能力的；
（三）子女随女方生活时间较长的；
（四）女方无其他子女，而男方尚有其他子女的；
（五）男方有家庭暴力、吸毒、赌博、酗酒等不良行为的；
（六）其他应当优先考虑女方要求的。
任一情形 · 「离婚时，双方都主张子女抚养权的，有下列情形之一，且子女随女方生活更有利于其健康成长的，应当以女方的要求为优先：」
-/
def check_a0e9d924ed5c_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a0e9d924ed5c_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a0e9d924ed5c_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a0e9d924ed5c_41, and_assoc]
example : (check_a0e9d924ed5c_41 false false false false false false, check_a0e9d924ed5c_41 false false false false false true, check_a0e9d924ed5c_41 true false false false false false) =
    (false, true, true) := by decide

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文
第二十七条　本办法自2025年6月1日起施行。
施行日 · 「本办法自2025年6月1日起施行。」
-/
def check_c2caa68dc84c_27 := reached 20250601
theorem rule_c2caa68dc84c_27 (d : Nat) (h : check_c2caa68dc84c_27 d) (later : Nat) (le : d ≤ later) :
    check_c2caa68dc84c_27 later := reached_later h le
example : ¬ check_c2caa68dc84c_27 20250531 ∧ check_c2caa68dc84c_27 20250601 := by
  unfold check_c2caa68dc84c_27 reached
  decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第二十七条　因工程建设需要挖掘、穿越或者临时占用城市道路的，须按照职责管理权限征得市政设施主管部门和公安交通管理部门的同意，方可按照规定进行。
市政设施主管部门和公安交通管理部门应当按照职责管理权限在收到挖掘、穿越或者临时占用城市道路申请之日起十五日内作出决定，并告知申请单位或者个人。
因处置突发公共事件或者抢修、抢建交通安全管理设施需要立即挖掘、穿越城市道路的，可先行挖掘、穿越，并同时按照职责管理权限通知市政设施主管部门和公安交通管理部门，在二十四小时内按照规定补办批准手续。
日数余量 · 「十五日内」
-/
def check_2adbdcce9b70_27 := remaining .day 15
theorem rule_2adbdcce9b70_27 (used : Nat) :
    (∃ r : Int, check_2adbdcce9b70_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2adbdcce9b70_27 .day 14, check_2adbdcce9b70_27 .day 15, check_2adbdcce9b70_27 .day 16, check_2adbdcce9b70_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第四十一条　在城市桥涵及安全保护区域内，禁止下列行为：
（一）损坏、增设、变更或者移动桥涵及其附属设施；
（二）挖坑取土、施工作业、堆放物品；
（三）利用桥涵设施进行牵拉、吊装；
（四）机动车在桥梁上试刹车；
（五）在桥涵范围内燃放烟花爆竹和明火作业；
（六）在桥梁上架设压力在4公斤/平方厘米（0.4兆帕）以上的煤气管道、10千伏以上的高压电力线和其他易燃易爆管线；
（七）本条例第二十六条规定的行为；
（八）其他损害、侵占桥涵设施的行为。
禁止行为 · 「在城市桥涵及安全保护区域内，禁止下列行为：」
-/
def check_2adbdcce9b70_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2adbdcce9b70_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2adbdcce9b70_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2adbdcce9b70_41, and_assoc]
example : (check_2adbdcce9b70_41 false false false false false false false false, check_2adbdcce9b70_41 false false false false false false false true, check_2adbdcce9b70_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第四十八条　在城市排水设施及其安全区域内，禁止下列行为：
（一）损毁、盗窃、穿凿、堵塞，擅自拆卸、移动和接入城市排水设施；
（二）排放、倾倒剧毒、腐蚀性、放射性、易燃易爆等有毒有害物品和超标污（废）水、垃圾、废渣、粪便、施工泥浆、油脂、污泥等易堵塞物以及其他废弃物；
（三）建设占压城镇排水与污水处理设施的建筑物、构筑物或者其他设施；
（四）将未经隔油池分离的餐饮污（废）水或者未经沉淀池（井）沉淀的施工降水直接排入城市排水设施；
（五）修筑妨碍排水设施功能发挥和安全的建（构）筑物；
（六）种植树木和农作物、挖坑取土；
（七）在雨水、污水分流地区，将污水排入雨水管网或者将雨水排入污水管网；
（八）在排水管道上堵管截流，抽水灌溉；
（九）向城镇排水设施排放有害气体和烹饪油烟；
（十）擅自向城镇排水设施加压排放污水；
（十一）其他损害、侵占城市排水设施的行为。
禁止行为 · 「在城市排水设施及其安全区域内，禁止下列行为：」
-/
def check_2adbdcce9b70_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2adbdcce9b70_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2adbdcce9b70_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2adbdcce9b70_48, and_assoc]
example : (check_2adbdcce9b70_48 false false false false false false false false false false false, check_2adbdcce9b70_48 false false false false false false false false false false true, check_2adbdcce9b70_48 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第五十四条　排水户不得有下列行为：
（一）未取得城市排水许可证，向城市排水设施排放污（废）水；
（二）超过城市排水许可证有效期，向城市排水设施排放污（废）水；
（三）违反城市排水许可证规定的内容，向城市排水设施排放污（废）水。
禁止行为 · 「排水户不得有下列行为：」
-/
def check_2adbdcce9b70_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2adbdcce9b70_54 (x1 x2 x3 : Bool) :
    check_2adbdcce9b70_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2adbdcce9b70_54, and_assoc]
example : (check_2adbdcce9b70_54 false false false, check_2adbdcce9b70_54 false false true, check_2adbdcce9b70_54 true false false) =
    (false, true, true) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第六十五条　违反本条例第三十九条第三款规定，未按规定迁移、改建相关设施的，责令限期改正，处以5000元以上2万元以下罚款。因在机动车道和非机动车道留存各类线杆等造成交通事故或者其他损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_2adbdcce9b70_65 := inBand 500000 2000000
theorem rule_2adbdcce9b70_65 (fen : Nat) :
    check_2adbdcce9b70_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2adbdcce9b70_65 499999, check_2adbdcce9b70_65 500000, check_2adbdcce9b70_65 2000000, check_2adbdcce9b70_65 2000001) =
    (false, true, true, false) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第六十七条　违反本条例第四十八条规定，有下列行为之一的，责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处以10万元以上30万元以下罚款，对个人处以2万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）将未经隔油池分离的餐饮污（废）水或者未经沉淀池（井）沉淀的施工降水直接排入城市排水设施；
（二）修筑妨碍排水设施功能发挥和安全的建（构）筑物；
（三）在排水设施安全区域内种植树木和农作物、挖坑取土；
（四）在排水管道上堵管截流，抽水灌溉。
违反本条例第四十八条规定，在雨水、污水分流地区，将污水排入雨水管网或者将雨水排入污水管网的，责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处以10万元以上20万元以下罚款，对个人处以2万元以上10万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_2adbdcce9b70_67 := inBand 10000000 30000000
theorem rule_2adbdcce9b70_67 (fen : Nat) :
    check_2adbdcce9b70_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2adbdcce9b70_67 9999999, check_2adbdcce9b70_67 10000000, check_2adbdcce9b70_67 30000000, check_2adbdcce9b70_67 30000001) =
    (false, true, true, false) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第六十八条　违反本条例第五十九条规定，有下列行为之一的，责令限期改正，对个人处以200元以上1000元以下罚款；对单位处以3000元以上3万元以下罚款；造成损失的，依法赔偿损失：
（一）擅自停用、改动城市照明设施；
（二）在城市照明设施周围堆放物品、修建建（构）筑物；
（三）其他损害城市照明设施的行为。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_2adbdcce9b70_68 := inBand 20000 100000
theorem rule_2adbdcce9b70_68 (fen : Nat) :
    check_2adbdcce9b70_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2adbdcce9b70_68 19999, check_2adbdcce9b70_68 20000, check_2adbdcce9b70_68 100000, check_2adbdcce9b70_68 100001) =
    (false, true, true, false) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第七十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_2adbdcce9b70_70 := reached 20260501
theorem rule_2adbdcce9b70_70 (d : Nat) (h : check_2adbdcce9b70_70 d) (later : Nat) (le : d ≤ later) :
    check_2adbdcce9b70_70 later := reached_later h le
example : ¬ check_2adbdcce9b70_70 20260430 ∧ check_2adbdcce9b70_70 20260501 := by
  unfold check_2adbdcce9b70_70 reached
  decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第二十八条　违反本条例第十五条第二项规定，未使用密封的专用车辆运输建筑垃圾的，由旗县区人民政府市容环境卫生主管部门责令改正，处5000元以上2万元以下罚款。
违反第五项规定，运输车辆未统一标识，统一安装、使用记录路线、时间和建筑垃圾处置地点的电子信息装置的，由旗县区人民政府市容环境卫生主管部门责令限期改正；逾期不改正的，对车辆所属单位处5000元以上1万元以下罚款。
违反第七项规定，运输车辆未按照建筑垃圾处理方案中公安机关交通管理部门规定的路线、时间行驶的，由公安机关交通管理部门依法查处。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_93474a5f59a9_28 := inBand 500000 2000000
theorem rule_93474a5f59a9_28 (fen : Nat) :
    check_93474a5f59a9_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_93474a5f59a9_28 499999, check_93474a5f59a9_28 500000, check_93474a5f59a9_28 2000000, check_93474a5f59a9_28 2000001) =
    (false, true, true, false) := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文
第二十三条　志愿服务组织安排志愿者提供志愿服务，有下列情形之一的，志愿服务组织应当分别或者同时与志愿者、志愿服务对象签订志愿服务协议：
（一）可能危及人身安全、身心健康的；
（二）连续一个月以上专职服务的；
（三）为大型社会公益活动、抢险救灾、治安防范等提供志愿服务的；
（四）组织志愿者在本市行政区域以外开展志愿服务活动的；
（五）志愿服务活动涉及外籍人员的；
（六）任何一方要求签订书面协议的。
任一情形 · 「志愿服务组织安排志愿者提供志愿服务，有下列情形之一的，志愿服务组织应当分别或者同时与志愿者、志愿服务对象签订志愿服务协议：」
-/
def check_194f17f0e88d_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_194f17f0e88d_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_194f17f0e88d_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_194f17f0e88d_23, and_assoc]
example : (check_194f17f0e88d_23 false false false false false false, check_194f17f0e88d_23 false false false false false true, check_194f17f0e88d_23 true false false false false false) =
    (false, true, true) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第十三条　父母或者其他监护人不得有下列行为：
（一）教唆、诱骗、胁迫、纵容或者包庇未成年人违法犯罪；
（二）歧视、侮辱、体罚、虐待、遗弃、买卖未成年人或者溺婴；
（三）允许或者强迫未成年人订婚、换亲或者与他人同居；
（四）放任、迫使接受义务教育阶段的未成年人失学、辍学；
（五）允许或者强迫不满十六周岁的未成年人脱离监护单独居住、务工、务农、经商、卖艺、乞讨；
（六）非法侵占、处分未成年人的财产；
（七）使未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；
（八）其他侵害未成年人权益的行为。
禁止行为 · 「父母或者其他监护人不得有下列行为：」
-/
def check_99d6c6655cee_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_99d6c6655cee_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_99d6c6655cee_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_99d6c6655cee_13, and_assoc]
example : (check_99d6c6655cee_13 false false false false false false false false, check_99d6c6655cee_13 false false false false false false false true, check_99d6c6655cee_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第二十一条　学校及其教职员工应当遵守法律、法规和职业道德规范，不得有下列行为：
（一）对未成年人实施侮辱、恐吓、歧视、体罚、变相体罚、性侵或者其他侵犯人身权利的行为；
（二）张榜公布未成年人考试成绩名次；
（三）向未成年人索要或者变相索要礼品和财物；
（四）接受未成年人家长馈赠的财物、礼品或者宴请；
（五）强迫、变相强迫未成年人购买或者向未成年人推销读物和其他物品；
（六）其他侵害未成年人合法权益的行为。
禁止行为 · 「学校及其教职员工应当遵守法律、法规和职业道德规范，不得有下列行为：」
-/
def check_99d6c6655cee_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_99d6c6655cee_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_99d6c6655cee_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_99d6c6655cee_21, and_assoc]
example : (check_99d6c6655cee_21 false false false false false false, check_99d6c6655cee_21 false false false false false true, check_99d6c6655cee_21 true false false false false false) =
    (false, true, true) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第四十五条　市、旗县区人民政府民政部门应当设置未成年人保护综合服务平台，设置并公开全市统一的专用电话和网址，为未成年人及其父母或者其他监护人提供咨询，及时受理侵害未成年人合法权益的投诉、举报、求助。
民政部门通过综合服务平台受理投诉、举报、求助事项后应当及时移交有关部门和单位处理，并告知投诉、举报、求助人。有关部门和单位应当自受理之日起三十日内作出处理意见，答复相关人员，并将处理情况反馈民政部门，法律、法规另有规定的除外。
日数余量 · 「自受理之日起三十日内」
-/
def check_99d6c6655cee_45 := remaining .day 30
theorem rule_99d6c6655cee_45 (used : Nat) :
    (∃ r : Int, check_99d6c6655cee_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_99d6c6655cee_45 .day 29, check_99d6c6655cee_45 .day 30, check_99d6c6655cee_45 .day 31, check_99d6c6655cee_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文
第三十三条　违反本条例第十条、第十一条规定，河道整治项目未将工程建设方案报送河道主管部门审查同意，或者未按照经审查同意的工程建设方案施工的，由河道主管部门责令改正，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_882f73f9d970_33 := inBand 1000000 10000000
theorem rule_882f73f9d970_33 (fen : Nat) :
    check_882f73f9d970_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_882f73f9d970_33 999999, check_882f73f9d970_33 1000000, check_882f73f9d970_33 10000000, check_882f73f9d970_33 10000001) =
    (false, true, true, false) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文
第三十五条　违反本条例第十八条第一款第一项、第二项、第五项、第六项、第二款规定，在河道管理范围内，非管理人员操作河道上的涵闸闸门；侵占或者毁坏堤防、险工、护岸、涵闸、泵站等水工程设施及其通讯、照明、监测等设施的；倾倒矿渣、砂石、煤灰、泥土、垃圾等物体的；在属于水工程的管理范围和有堤防河道保护范围内进行爆破、打井、采矿、采石、采砂、取土、挖掘、葬坟的，由河道主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处1万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_882f73f9d970_35 := inBand 1000000 5000000
theorem rule_882f73f9d970_35 (fen : Nat) :
    check_882f73f9d970_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_882f73f9d970_35 999999, check_882f73f9d970_35 1000000, check_882f73f9d970_35 5000000, check_882f73f9d970_35 5000001) =
    (false, true, true, false) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文
第三十六条　违反本条例第二十七条规定，建设单位未按照河道管理要求清除施工废弃物及相关阻水障碍物、恢复河道原貌的，由河道主管部门责令改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_882f73f9d970_36 := inBand 1000000 5000000
theorem rule_882f73f9d970_36 (fen : Nat) :
    check_882f73f9d970_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_882f73f9d970_36 999999, check_882f73f9d970_36 1000000, check_882f73f9d970_36 5000000, check_882f73f9d970_36 5000001) =
    (false, true, true, false) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第十二条　货物装载源头单位不得有下列行为：
（一）对没有车辆行驶证、道路运输证或者其他未注册登记的货物运输车辆装载、配载货物；
（二）对未取得道路运输从业资格的驾驶人员驾驶的货物运输车辆装载、配载货物；
（三）对拼装、擅自改变外形和已登记的有关技术数据的货物运输车辆装载、配载货物；
（四）超过标准装载、配载货物；
（五）擅自放行超限超载货物运输车辆；
（六）为超限超载的货物运输车辆提供虚假装载、配载证明。
禁止行为 · 「货物装载源头单位不得有下列行为：」
-/
def check_9192bddd54e8_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9192bddd54e8_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9192bddd54e8_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9192bddd54e8_12, and_assoc]
example : (check_9192bddd54e8_12 false false false false false false, check_9192bddd54e8_12 false false false false false true, check_9192bddd54e8_12 true false false false false false) =
    (false, true, true) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第二十三条　市和旗县区人民政府交通运输主管部门、公安机关现场检测认定的超限超载货物运输车辆，应当按照下列规定处理：
（一）对运载可分载货物且具备现场卸载条件的，应当责令当事人采取自行卸载、分装等改正措施，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶；
（二）对运载可分载货物但不具备现场卸载条件的，应当责令当事人到就近的具备卸载条件的场所进行卸载、分装，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶；
（三）对运载不可解体大件物品未办理超限运输许可手续的，应当责令当事人消除违法状态，接受调查处理，并告知当事人到有关部门申请办理超限运输许可手续。
承运人应当在五日内对卸载的货物进行处置；逾期不处置的，由交通运输主管部门依照国家和自治区有关规定处理。
日数余量 · 「五日内」
-/
def check_9192bddd54e8_23 := remaining .day 5
theorem rule_9192bddd54e8_23 (used : Nat) :
    (∃ r : Int, check_9192bddd54e8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9192bddd54e8_23 .day 4, check_9192bddd54e8_23 .day 5, check_9192bddd54e8_23 .day 6, check_9192bddd54e8_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第二十九条　货物运输车辆经过路面动态检测技术监控设备的监控区域、收费站称重检测设备和技术监控设备时，不得有下列行为：
（一）不按照规定车道、违反信号指示标识、超过规定速度行驶以及逆向行驶、违反规定停车等；
（二）采取跨道、压线、故意遮挡、污损、未悬挂车辆号牌或者使用伪造、变造的车辆号牌等方式逃避检测；
（三）故意采取超低速行驶、急刹车、多车辆并排、首尾紧随或者偏离称重装置等方式逃避检测；
（四）其他逃避、干扰技术监控设备检测的行为。
禁止行为 · 「货物运输车辆经过路面动态检测技术监控设备的监控区域、收费站称重检测设备和技术监控设备时，不得有下列行为：」
-/
def check_9192bddd54e8_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9192bddd54e8_29 (x1 x2 x3 x4 : Bool) :
    check_9192bddd54e8_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9192bddd54e8_29, and_assoc]
example : (check_9192bddd54e8_29 false false false false, check_9192bddd54e8_29 false false false true, check_9192bddd54e8_29 true false false false) =
    (false, true, true) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第三十二条　违反本条例第十一条第二项、第五项规定，货物装载源头单位有下列行为之一的，由交通运输主管部门责令改正，处1000元以上3000元以下罚款；拒不改正的，由交通运输主管部门抄告负有安全生产监督管理职责的部门依照《中华人民共和国安全生产法》等有关法律、法规处理：
（一）未按照规定配置符合国家标准的货运计量称重和监控设备；
（二）采集的货物运输车辆称重数据和监控数据未与治理货物运输车辆超限超载信息平台联网；
（三）未建立健全治理超限超载登记、统计和档案管理制度，未向交通运输主管部门报送相关信息。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_9192bddd54e8_32 := inBand 100000 300000
theorem rule_9192bddd54e8_32 (fen : Nat) :
    check_9192bddd54e8_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9192bddd54e8_32 99999, check_9192bddd54e8_32 100000, check_9192bddd54e8_32 300000, check_9192bddd54e8_32 300001) =
    (false, true, true, false) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第三十三条　违反本条例第十二条第一项、第三项、第四项、第五项、第六项规定，货物装载源头单位有下列行为之一的，由交通运输主管部门责令改正，处1万元以上3万元以下罚款：
（一）对没有车辆行驶证、道路运输证或者其他未注册登记的货物运输车辆装载、配载货物；
（二）对拼装、擅自改变外形和已登记的有关技术数据的货物运输车辆装载、配载货物；
（三）超过标准装载、配载货物；
（四）擅自放行超限超载货物运输车辆；
（五）为超限超载的货物运输车辆提供虚假装载、配载证明。
任一情形 · 「违反本条例第十二条第一项、第三项、第四项、第五项、第六项规定，货物装载源头单位有下列行为之一的，由交通运输主管部门责令改正，处1万元以上3万元以下罚款：」
-/
def check_9192bddd54e8_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9192bddd54e8_33 (x1 x2 x3 x4 x5 : Bool) :
    check_9192bddd54e8_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9192bddd54e8_33, and_assoc]
example : (check_9192bddd54e8_33 false false false false false, check_9192bddd54e8_33 false false false false true, check_9192bddd54e8_33 true false false false false) =
    (false, true, true) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第三十四条　违反本条例第二十七条规定，干扰、破坏、擅自移动或者拆除技术监控设备的，由交通运输主管部门责令改正，处1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。造成设备损坏的，应当依法赔偿。构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_9192bddd54e8_34 := inBand 1000000 3000000
theorem rule_9192bddd54e8_34 (fen : Nat) :
    check_9192bddd54e8_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9192bddd54e8_34 999999, check_9192bddd54e8_34 1000000, check_9192bddd54e8_34 3000000, check_9192bddd54e8_34 3000001) =
    (false, true, true, false) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_9192bddd54e8_38 := reached 20250101
theorem rule_9192bddd54e8_38 (d : Nat) (h : check_9192bddd54e8_38 d) (later : Nat) (le : d ≤ later) :
    check_9192bddd54e8_38 later := reached_later h le
example : ¬ check_9192bddd54e8_38 20241231 ∧ check_9192bddd54e8_38 20250101 := by
  unfold check_9192bddd54e8_38 reached
  decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文
第二十九条　违反本条例第二十条规定，在湿地取水或者拦截湿地水源，影响湿地合理水位或者截断湿地水系与外围水系联系的，由林业主管部门责令限期恢复原状，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3a11f916d54c_29 := inBand 500000 1000000
theorem rule_3a11f916d54c_29 (fen : Nat) :
    check_3a11f916d54c_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3a11f916d54c_29 499999, check_3a11f916d54c_29 500000, check_3a11f916d54c_29 1000000, check_3a11f916d54c_29 1000001) =
    (false, true, true, false) := by decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文
第三十条　违反本条例第二十一条规定，擅自占用湿地或者改变湿地状态、湿地用途的，由林业主管部门责令限期改正，恢复原状，处以五千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_3a11f916d54c_30 := inBand 500000 2000000
theorem rule_3a11f916d54c_30 (fen : Nat) :
    check_3a11f916d54c_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3a11f916d54c_30 499999, check_3a11f916d54c_30 500000, check_3a11f916d54c_30 2000000, check_3a11f916d54c_30 2000001) =
    (false, true, true, false) := by decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文
第三十一条　违反本条例第二十二条、第二十六条规定，在湿地保护范围内开垦，捡拾鸟卵破坏鸟类繁殖，非因防洪、防汛、抢险采石、采砂、取土，或者违反规定的时限和范围从事割草、割芦苇、放牧、捕鱼、采药等活动的，由林业主管部门没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对湿地造成破坏的，可以处以三百元以上一千元以下的罚款；情节严重的，处以一千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三百元以上一千元以下的罚款」
-/
def check_3a11f916d54c_31 := inBand 30000 100000
theorem rule_3a11f916d54c_31 (fen : Nat) :
    check_3a11f916d54c_31 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_3a11f916d54c_31 29999, check_3a11f916d54c_31 30000, check_3a11f916d54c_31 100000, check_3a11f916d54c_31 100001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第十二条　燃气工程竣工后，建设单位应当依法组织竣工验收；未经验收或者验收不合格的，不得交付使用。
建设单位在燃气工程竣工验收合格之日起十五日内，按照国家有关规定向当地燃气主管部门备案，并在规定时限内向城建档案管理机构移交完整的工程项目档案。
日数余量 · 「十五日内」
-/
def check_7ab5320e6888_12 := remaining .day 15
theorem rule_7ab5320e6888_12 (used : Nat) :
    (∃ r : Int, check_7ab5320e6888_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7ab5320e6888_12 .day 14, check_7ab5320e6888_12 .day 15, check_7ab5320e6888_12 .day 16, check_7ab5320e6888_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第十四条　从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_7ab5320e6888_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7ab5320e6888_14 (x1 x2 x3 x4 x5 : Bool) :
    check_7ab5320e6888_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7ab5320e6888_14, and_assoc]
example : (check_7ab5320e6888_14 true true true true true, check_7ab5320e6888_14 true true true true false, check_7ab5320e6888_14 false true true true true) =
    (true, false, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第二十六条　管道燃气的用气量，应当以法定计量检定机构检定合格的燃气计量装置显示的记录为准。
供气、用气任何一方对燃气计量装置准确度有异议的，可以申请法定计量检定机构检定，另外一方应当予以配合。
检定误差在法定范围之内的，检定费由提出异议的一方支付。
检定误差超出法定范围的，检定费由提供燃气计量装置的一方支付。居民用户的燃气计量装置由管道燃气经营者负责更换，非居民用户的燃气计量装置按照双方供用气合同约定更换。对于超出误差产生的燃气费用，应当按照计量误差累积量计算，获利方应当给予损失方补偿，累计时间自检定之日前一年计算。安装使用不足一年的，按实际使用时间计算。人为损坏燃气计量装置的除外。
对检定结果有异议的，可以向市场监督管理部门投诉。市场监督管理部门应当自受理投诉之日起十五日内予以处理。
日数余量 · 「自受理投诉之日起十五日内」
-/
def check_7ab5320e6888_26 := remaining .day 15
theorem rule_7ab5320e6888_26 (used : Nat) :
    (∃ r : Int, check_7ab5320e6888_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7ab5320e6888_26 .day 14, check_7ab5320e6888_26 .day 15, check_7ab5320e6888_26 .day 16, check_7ab5320e6888_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第四十四条　市、旗县区人民政府燃气主管部门应当受理公民、法人和其他组织有关燃气安全、燃气质量、收费标准和服务质量的举报和投诉，并在五个工作日内答复当事人；需立案处理的，按照法律法规规定的程序和时限办理。
市、旗县区人民政府燃气主管部门应当公开举报和投诉电话、信箱或者电子邮件地址。
工作日数余量 · 「五个工作日内」
-/
def check_7ab5320e6888_44 := remaining .workday 5
theorem rule_7ab5320e6888_44 (used : Nat) :
    (∃ r : Int, check_7ab5320e6888_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7ab5320e6888_44 .workday 4, check_7ab5320e6888_44 .workday 5, check_7ab5320e6888_44 .workday 6, check_7ab5320e6888_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第四十六条　违反本条例第十条第二款规定，无正当理由阻挠经依法批准的燃气工程项目施工的，由市或者旗县区人民政府燃气主管部门按照职责管理权限责令改正；拒不改正的，对个人处500元以上2000元以下罚款，对单位处5000元以上2万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_7ab5320e6888_46 := inBand 50000 200000
theorem rule_7ab5320e6888_46 (fen : Nat) :
    check_7ab5320e6888_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7ab5320e6888_46 49999, check_7ab5320e6888_46 50000, check_7ab5320e6888_46 200000, check_7ab5320e6888_46 200001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第四十七条　违反本条例第十八条规定，瓶装燃气经营单位未将超过规定的燃气残液量抽出后再充装的，由市或者旗县区人民政府燃气主管部门按照职责管理权限处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_7ab5320e6888_47 := inBand 50000 200000
theorem rule_7ab5320e6888_47 (fen : Nat) :
    check_7ab5320e6888_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7ab5320e6888_47 49999, check_7ab5320e6888_47 50000, check_7ab5320e6888_47 200000, check_7ab5320e6888_47 200001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第四十八条　违反本条例第二十七条规定，燃气用户及相关单位和个人违反规程使用存放燃气或者擅自处理液化石油气残液的，由市或者旗县区人民政府燃气主管部门按照职责管理权限责令限期改正；逾期不改正的，对个人用户处500元以上1000元以下罚款，对单位用户处1万元以上3万元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_7ab5320e6888_48 := inBand 50000 100000
theorem rule_7ab5320e6888_48 (fen : Nat) :
    check_7ab5320e6888_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7ab5320e6888_48 49999, check_7ab5320e6888_48 50000, check_7ab5320e6888_48 100000, check_7ab5320e6888_48 100001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第四十九条　违反本条例第三十三条第一款、第二款规定，燃气站点、室内公共场所、地下建筑物内使用燃气不安装燃气泄漏安全保护装置的，安装的燃气泄漏安全保护装置不经检测的，由燃气主管部门责令限期整改，逾期不改正的，可以处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_7ab5320e6888_49 := inBand 100000 500000
theorem rule_7ab5320e6888_49 (fen : Nat) :
    check_7ab5320e6888_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7ab5320e6888_49 99999, check_7ab5320e6888_49 100000, check_7ab5320e6888_49 500000, check_7ab5320e6888_49 500001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第五十条　违反本条例第三十七条规定，施工单位未按规定协助燃气企业进行抢修的，由市或者旗县区人民政府燃气主管部门按照职责管理权限责令其暂停建设，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7ab5320e6888_50 := inBand 1000000 5000000
theorem rule_7ab5320e6888_50 (fen : Nat) :
    check_7ab5320e6888_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7ab5320e6888_50 999999, check_7ab5320e6888_50 1000000, check_7ab5320e6888_50 5000000, check_7ab5320e6888_50 5000001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第五十一条　违反本条例第三十九条规定，在通往调压箱（柜）、调压站、气化站、混气站、储配站的主要通道上，修建建筑物、构筑物，设置停车场、集贸市场或者堆放物品的，由市或者旗县区人民政府燃气主管部门按照职责管理权限责令改正，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_7ab5320e6888_51 := inBand 50000 100000
theorem rule_7ab5320e6888_51 (fen : Nat) :
    check_7ab5320e6888_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7ab5320e6888_51 49999, check_7ab5320e6888_51 50000, check_7ab5320e6888_51 100000, check_7ab5320e6888_51 100001) =
    (false, true, true, false) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第二十八条　市和旗县区爱国卫生工作机构应当设立公开投诉举报电话、电子信箱；接到属于爱国卫生工作机构职责范围的投诉举报，应当及时办理；属于同级爱卫会有关成员单位工作职责范围的，应当及时移交；实名投诉举报的，办结后应当向投诉举报者反馈办理情况。
爱卫会成员单位接到同级爱国卫生工作机构移交的群众投诉举报事项，应当及时依法进行办理，并于五个工作日内反馈办理结果。
工作日数余量 · 「五个工作日内」
-/
def check_a9f5e7c9cad1_28 := remaining .workday 5
theorem rule_a9f5e7c9cad1_28 (used : Nat) :
    (∃ r : Int, check_a9f5e7c9cad1_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a9f5e7c9cad1_28 .workday 4, check_a9f5e7c9cad1_28 .workday 5, check_a9f5e7c9cad1_28 .workday 6, check_a9f5e7c9cad1_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第三十二条　违反本条例第二十四条规定，病媒生物密度超过国家标准的，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_a9f5e7c9cad1_32 := inBand 100000 300000
theorem rule_a9f5e7c9cad1_32 (fen : Nat) :
    check_a9f5e7c9cad1_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_a9f5e7c9cad1_32 99999, check_a9f5e7c9cad1_32 100000, check_a9f5e7c9cad1_32 300000, check_a9f5e7c9cad1_32 300001) =
    (false, true, true, false) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第三十三条　违反本条例第二十五条第一款规定，病媒生物预防控制服务机构未向市爱国卫生工作机构备案的，予以警告，责令限期改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a9f5e7c9cad1_33 := inBand 500000 1000000
theorem rule_a9f5e7c9cad1_33 (fen : Nat) :
    check_a9f5e7c9cad1_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a9f5e7c9cad1_33 499999, check_a9f5e7c9cad1_33 500000, check_a9f5e7c9cad1_33 1000000, check_a9f5e7c9cad1_33 1000001) =
    (false, true, true, false) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第三十四条　违反本条例第二十五条第二款规定，未经培训合格从事病媒生物预防控制服务的，予以警告，责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a9f5e7c9cad1_34 := inBand 100000 500000
theorem rule_a9f5e7c9cad1_34 (fen : Nat) :
    check_a9f5e7c9cad1_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a9f5e7c9cad1_34 99999, check_a9f5e7c9cad1_34 100000, check_a9f5e7c9cad1_34 500000, check_a9f5e7c9cad1_34 500001) =
    (false, true, true, false) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第三十五条　违反本条例第二十五条第三款规定，病媒生物预防控制服务机构或个人使用药物、器械不符合国家有关规定或者使用违禁药品的，没收其违法所得和药品、器械，并处违法所得一倍以上三倍以下罚款；没有违法所得的，对单位处五千元以上三万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_a9f5e7c9cad1_35 := inBand 500000 3000000
theorem rule_a9f5e7c9cad1_35 (fen : Nat) :
    check_a9f5e7c9cad1_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a9f5e7c9cad1_35 499999, check_a9f5e7c9cad1_35 500000, check_a9f5e7c9cad1_35 3000000, check_a9f5e7c9cad1_35 3000001) =
    (false, true, true, false) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第十三条　新建建设项目开工建设前，建设单位应当持建设工程规划许可证向旗县区人民政府物业行政主管部门提出物业管理区域划分书面申请。
旗县区人民政府物业行政主管部门应当在接到申请后十个工作日内，在征求物业所在地苏木乡镇人民政府、街道办事处和嘎查村民委员会、居民委员会的意见后，按照本条例第十二条规定划定物业管理区域，并书面告知建设单位。
建设单位销售物业，应当将物业管理区域四至界限在商品房买卖合同中明示。
工作日数余量 · 「十个工作日内」
-/
def check_e2279b50fbf3_13 := remaining .workday 10
theorem rule_e2279b50fbf3_13 (used : Nat) :
    (∃ r : Int, check_e2279b50fbf3_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e2279b50fbf3_13 .workday 9, check_e2279b50fbf3_13 .workday 10, check_e2279b50fbf3_13 .workday 11, check_e2279b50fbf3_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第十四条　已经投入使用的物业，尚未划定物业管理区域或者需要调整物业管理区域的，相关嘎查村民委员会、居民委员会或者经业主大会授权的业主委员会可以向旗县区人民政府物业行政主管部门提出划分或者调整物业管理区域书面申请。
旗县区人民政府物业行政主管部门在接到申请后十个工作日内，在征求相关业主及苏木乡镇人民政府、街道办事处意见后，划定或者调整物业管理区域，并予以公示。
工作日数余量 · 「十个工作日内」
-/
def check_e2279b50fbf3_14 := remaining .workday 10
theorem rule_e2279b50fbf3_14 (used : Nat) :
    (∃ r : Int, check_e2279b50fbf3_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e2279b50fbf3_14 .workday 9, check_e2279b50fbf3_14 .workday 10, check_e2279b50fbf3_14 .workday 11, check_e2279b50fbf3_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第十六条　具备本条例第十五条第二款规定的筹备成立业主大会条件的，建设单位应当在三十日内书面告知旗县区人民政府物业行政主管部门，也可以由十名以上业主联名，书面告知旗县区人民政府物业行政主管部门成立业主大会。
旗县区人民政府物业行政主管部门在接到书面告知后，应当在十日内通知物业项目所在地苏木乡镇人民政府或者街道办事处组织成立业主大会会议筹备组。
筹备组应当自组成之日起六十日内首次召开业主大会会议，并通过管理规约、业主大会议事规则，选举产生业主委员会。
日数余量 · 「三十日内」
-/
def check_e2279b50fbf3_16 := remaining .day 30
theorem rule_e2279b50fbf3_16 (used : Nat) :
    (∃ r : Int, check_e2279b50fbf3_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2279b50fbf3_16 .day 29, check_e2279b50fbf3_16 .day 30, check_e2279b50fbf3_16 .day 31, check_e2279b50fbf3_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第二十一条　原业主委员会应当在其任期届满之日起十日内，在苏木乡镇人民政府、街道办事处监督下将其保管的有关印章、账目、凭证、档案等文件资料及其他属于全体业主共有的财物，移交给新一届业主委员会，并办理好交接手续。拒不移交的，新一届业主委员会可以请求苏木乡镇人民政府、街道办事处协助收回。
没有产生新一届业主委员会的，原业主委员会应当与嘎查村民委员会、居民委员会按照前款规定办理交接手续。
日数余量 · 「十日内」
-/
def check_e2279b50fbf3_21 := remaining .day 10
theorem rule_e2279b50fbf3_21 (used : Nat) :
    (∃ r : Int, check_e2279b50fbf3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e2279b50fbf3_21 .day 9, check_e2279b50fbf3_21 .day 10, check_e2279b50fbf3_21 .day 11, check_e2279b50fbf3_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第二十四条　在办理物业承接验收手续时，建设单位应当向物业服务人移交物业服务用房和下列资料，并接受苏木乡镇人民政府、街道办事处的监督：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）物业管理所必需的其他资料。
建设单位和物业服务人应当自物业交接完成后三十日内持相关文件向旗县区人民政府物业行政主管部门办理备案手续。
物业服务人应当在前期物业服务合同终止时将物业服务用房和上述资料移交给业主委员会。未成立业主委员会的，移交所在地嘎查村民委员会、居民委员会。
日数余量 · 「三十日内」
-/
def check_e2279b50fbf3_24 := remaining .day 30
theorem rule_e2279b50fbf3_24 (used : Nat) :
    (∃ r : Int, check_e2279b50fbf3_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2279b50fbf3_24 .day 29, check_e2279b50fbf3_24 .day 30, check_e2279b50fbf3_24 .day 31, check_e2279b50fbf3_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第二十六条　建设单位应当将竣工验收合格、符合交付条件的房屋交付买受人，并提供房屋质量保证书、房屋使用说明书、前期物业服务合同等资料，按照国家规定的保修期限和保修范围，承担房屋保修责任。
房屋交付使用应当符合下列条件：
（一）所有建设项目按照批准的规划、建设工程设计和合同约定内容全部完成，经建设单位组织勘察、设计、施工、工程监理等单位竣工验收合格；
（二）供水、排水、供电、燃气、供热、通信、有线电视、电梯、消防、监控等设施设备和道路、绿化、物业管理用房等公共配套设施按照规划设计要求建成，并且达到有关建设标准，具备使用条件，其中绿化可以在物业验收合格后的第一个绿化季节内完成；
（三）施工机具、临时设施、建筑垃圾、剩余构件等全部拆除并清运完毕；
（四）物业使用、维护和管理的相关资料完整齐全；
（五）法律、法规规定的其他条件。
全部条件 · 「房屋交付使用应当符合下列条件：」
-/
def check_e2279b50fbf3_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e2279b50fbf3_26 (x1 x2 x3 x4 x5 : Bool) :
    check_e2279b50fbf3_26 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e2279b50fbf3_26, and_assoc]
example : (check_e2279b50fbf3_26 true true true true true, check_e2279b50fbf3_26 true true true true false, check_e2279b50fbf3_26 false true true true true) =
    (true, false, false) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第三十五条　违反本条例第十三条第一款、第十六条规定，建设单位未向旗县区人民政府物业行政主管部门提出划分物业管理区域申请，或者未将符合业主大会成立条件的情况书面告知旗县区人民政府物业行政主管部门的，由旗县区人民政府物业行政主管部门责令改正，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e2279b50fbf3_35 := inBand 1000000 3000000
theorem rule_e2279b50fbf3_35 (fen : Nat) :
    check_e2279b50fbf3_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2279b50fbf3_35 999999, check_e2279b50fbf3_35 1000000, check_e2279b50fbf3_35 3000000, check_e2279b50fbf3_35 3000001) =
    (false, true, true, false) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第三十六条　违反本条例第二十四条规定，建设单位、物业服务人不移交物业服务用房的，由旗县区人民政府物业行政主管部门责令限期改正；逾期不改正的，处1万元以上10万元以下罚款。给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_e2279b50fbf3_36 := inBand 1000000 10000000
theorem rule_e2279b50fbf3_36 (fen : Nat) :
    check_e2279b50fbf3_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e2279b50fbf3_36 999999, check_e2279b50fbf3_36 1000000, check_e2279b50fbf3_36 10000000, check_e2279b50fbf3_36 10000001) =
    (false, true, true, false) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第三十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_e2279b50fbf3_38 := reached 20230101
theorem rule_e2279b50fbf3_38 (d : Nat) (h : check_e2279b50fbf3_38 d) (later : Nat) (le : d ≤ later) :
    check_e2279b50fbf3_38 later := reached_later h le
example : ¬ check_e2279b50fbf3_38 20221231 ∧ check_e2279b50fbf3_38 20230101 := by
  unfold check_e2279b50fbf3_38 reached
  decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第三十八条　违反本条例第十四条规定，在核心保护区内进行与城中草原保护无关的建（构）筑物、游乐场所和生产经营设施等建设活动的，由城中草原行政主管部门及时制止，并责令其停止建设，限期拆除，恢复原状；逾期未拆除的，由市人民政府责成有关部门依法强制拆除，处10万元以上30万元以下罚款；对城中草原造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_36e36358ffd1_38 := inBand 10000000 30000000
theorem rule_36e36358ffd1_38 (fen : Nat) :
    check_36e36358ffd1_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_36e36358ffd1_38 9999999, check_36e36358ffd1_38 10000000, check_36e36358ffd1_38 30000000, check_36e36358ffd1_38 30000001) =
    (false, true, true, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第三十九条　违反本条例第十五条规定，施工结束后未及时清理场地的，由城中草原行政主管部门责令限期改正，逾期未改正的处3万元以上10万元以下罚款；造成城中草原生态功能和景观破坏的，依法承担赔偿责任。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_36e36358ffd1_39 := inBand 3000000 10000000
theorem rule_36e36358ffd1_39 (fen : Nat) :
    check_36e36358ffd1_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_36e36358ffd1_39 2999999, check_36e36358ffd1_39 3000000, check_36e36358ffd1_39 10000000, check_36e36358ffd1_39 10000001) =
    (false, true, true, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十条　违反本条例第十九条规定的，由城中草原行政主管部门责令限期改正，按照下列规定处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定，摆摊设点、张挂广告的，处500元以上1000元以下罚款；
（二）违反第五项规定，损坏公共设施的，处该设施价值一倍以上三倍以下罚款；
（三）违反第六项规定，种植各类与草原植被无关的植物的，处500元以上1000元以下罚款；
（四）违反第七项规定，私设围挡、设立园中园的，处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_36e36358ffd1_40 := inBand 2000000 5000000
theorem rule_36e36358ffd1_40 (fen : Nat) :
    check_36e36358ffd1_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_36e36358ffd1_40 1999999, check_36e36358ffd1_40 2000000, check_36e36358ffd1_40 5000000, check_36e36358ffd1_40 5000001) =
    (false, true, true, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十一条　违反本条例第二十条规定，擅自驾驶机动车辆进入核心保护区的，由城中草原行政主管部门责令其离开核心保护区，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_36e36358ffd1_41 := inBand 50000 100000
theorem rule_36e36358ffd1_41 (fen : Nat) :
    check_36e36358ffd1_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_36e36358ffd1_41 49999, check_36e36358ffd1_41 50000, check_36e36358ffd1_41 100000, check_36e36358ffd1_41 100001) =
    (false, true, true, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十三条　违反本条例第二十二条规定，擅自圈养、放养牲畜和禽类的，由城中草原行政主管部门责令改正，处2000元以上5000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_36e36358ffd1_43 := inBand 200000 500000
theorem rule_36e36358ffd1_43 (fen : Nat) :
    check_36e36358ffd1_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_36e36358ffd1_43 199999, check_36e36358ffd1_43 200000, check_36e36358ffd1_43 500000, check_36e36358ffd1_43 500001) =
    (false, true, true, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十五条　违反本条例第二十六条规定，损害、移动核心保护区界标的，由城中草原行政主管部门责令改正，恢复原状，处1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_36e36358ffd1_45 := inBand 100000 200000
theorem rule_36e36358ffd1_45 (fen : Nat) :
    check_36e36358ffd1_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_36e36358ffd1_45 99999, check_36e36358ffd1_45 100000, check_36e36358ffd1_45 200000, check_36e36358ffd1_45 200001) =
    (false, true, true, false) := by decide

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文
第十二条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建化工、生物发酵、电镀、皮革、冶炼、放射性、炼油、炼焦以及其他严重污染水体的建设项目，改建增加排污量的项目；
（二）进行可能严重影响饮用水水源水质和水量的矿产勘查、采选等活动；
（三）倾倒、堆放工业废渣、垃圾、粪便以及其他废弃物；
（四）破坏水源涵养林、护岸林以及水源保护相关植被的活动；
（五）法律、法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_bf934df222ff_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf934df222ff_12 (x1 x2 x3 x4 x5 : Bool) :
    check_bf934df222ff_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf934df222ff_12, and_assoc]
example : (check_bf934df222ff_12 false false false false false, check_bf934df222ff_12 false false false false true, check_bf934df222ff_12 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
