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

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第二十五条　抵押房地产，抵押人和抵押权人应当签订书面抵押合同，抵押合同签订后二十日内持有关证件到房产管理部门、土地管理部门申请抵押登记。抵押合同自登记之日起生效。
日数余量 · 「二十日内」
-/
def check_08a127f5685d_25 := remaining .day 20
theorem rule_08a127f5685d_25 (used : Nat) :
    (∃ r : Int, check_08a127f5685d_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_08a127f5685d_25 .day 19, check_08a127f5685d_25 .day 20, check_08a127f5685d_25 .day 21, check_08a127f5685d_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文
第四十五条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_472d861e4bd9_45 := reached 20190301
theorem rule_472d861e4bd9_45 (d : Nat) (h : check_472d861e4bd9_45 d) (later : Nat) (le : d ≤ later) :
    check_472d861e4bd9_45 later := reached_later h le
example : ¬ check_472d861e4bd9_45 20190228 ∧ check_472d861e4bd9_45 20190301 := by
  unfold check_472d861e4bd9_45 reached
  decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第八条　企业应当在办理工商登记注册手续之日起三十日内，到所在地社会保险经办机构办理参加职工基本养老保险登记手续。
日数余量 · 「三十日内」
-/
def check_2445d4f8a228_8 := remaining .day 30
theorem rule_2445d4f8a228_8 (used : Nat) :
    (∃ r : Int, check_2445d4f8a228_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2445d4f8a228_8 .day 29, check_2445d4f8a228_8 .day 30, check_2445d4f8a228_8 .day 31, check_2445d4f8a228_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第四十三条　对依照本条例规定应当办理参加企业职工基本养老保险手续而不办理的企业，由劳动行政部门责令其限期办理。逾期仍不办理的，由劳动行政部门对企业处以月应缴纳基本养老保险费一倍以上三倍以下罚款；对企业负责人处以五百元以上五千元以下罚款；对个体劳动者处以二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2445d4f8a228_43 := inBand 50000 500000
theorem rule_2445d4f8a228_43 (fen : Nat) :
    check_2445d4f8a228_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2445d4f8a228_43 49999, check_2445d4f8a228_43 50000, check_2445d4f8a228_43 500000, check_2445d4f8a228_43 500001) =
    (false, true, true, false) := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第四十五条　企业瞒报工资总额、虚报职工人数，造成养老保险基金损失的；截留、挪用职工个人缴纳的基本养老保险费和社会保险经办机构拨付的基本养老金的，由劳动行政部门责令改正，有违法所得的，没收违法所得，并可对企业负责人和直接责任人处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2445d4f8a228_45 := inBand 50000 500000
theorem rule_2445d4f8a228_45 (fen : Nat) :
    check_2445d4f8a228_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2445d4f8a228_45 49999, check_2445d4f8a228_45 50000, check_2445d4f8a228_45 500000, check_2445d4f8a228_45 500001) =
    (false, true, true, false) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文
第三十一条　申请砍伐树木的单位和个人应当提交拟砍伐树木的种类、数量、规格、位置、权属人意见等书面材料，并附有树木补植计划或者措施。
城镇绿化主管部门或者城镇绿化主管部门委托的镇人民政府应当自受理申请之日起10个工作日内，对符合规定的，予以批准；对不符合规定的，不予批准，书面告知申请人并说明理由。
工作日数余量 · 「自受理申请之日起10个工作日内」
-/
def check_71781dd3b785_31 := remaining .workday 10
theorem rule_71781dd3b785_31 (used : Nat) :
    (∃ r : Int, check_71781dd3b785_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_71781dd3b785_31 .workday 9, check_71781dd3b785_31 .workday 10, check_71781dd3b785_31 .workday 11, check_71781dd3b785_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文
第三十四条　城镇绿地范围内禁止下列行为：
（一）增设构筑物和其他设施；
（二）借用树木作为支撑物或者固定物、在树木上悬挂物体；
（三）在树旁和绿地内倾倒垃圾、有害液体或者堆放杂物；
（四）擅自在绿地内设置广告；
（五）在绿地内取土、焚烧；
（六）其他损毁绿地地形、地貌、水体和植被的行为。
禁止行为 · 「城镇绿地范围内禁止下列行为：」
-/
def check_71781dd3b785_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_71781dd3b785_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_71781dd3b785_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_71781dd3b785_34, and_assoc]
example : (check_71781dd3b785_34 false false false false false false, check_71781dd3b785_34 false false false false false true, check_71781dd3b785_34 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文
第三十六条　违反本条例第二十五条规定，擅自占用城镇绿地或者到期未归还、不恢复原状的，由城镇绿化主管部门责令限期归还、恢复原状；逾期仍未归还或者不恢复原状的，按照占用面积每平方米每天处十元以上二十元以下罚款。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_71781dd3b785_36 := inBand 1000 2000
theorem rule_71781dd3b785_36 (fen : Nat) :
    check_71781dd3b785_36 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_71781dd3b785_36 999, check_71781dd3b785_36 1000, check_71781dd3b785_36 2000, check_71781dd3b785_36 2001) =
    (false, true, true, false) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文
第三十九条　违反本条例第三十四条规定，有下列行为之一的，由城镇绿化主管部门责令停止侵害、恢复原状，并可以按照下列规定处以罚款；造成损失的，依法赔偿损失：
（一）增设构筑物和其他设施，处五千元以上五万元以下的罚款；
（二）借用树木作为支撑物或者固定物、在树木上悬挂物体，处一百元以上五百元以下的罚款；
（三）在树旁和绿地内倾倒垃圾或者有害液体或者堆放杂物，处三百元以上三千元以下的罚款；
（四）擅自在绿地内设置广告的，处一千元以上五千元以下的罚款；
（五）在绿地内取土、焚烧的，处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_71781dd3b785_39 := inBand 500000 5000000
theorem rule_71781dd3b785_39 (fen : Nat) :
    check_71781dd3b785_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_71781dd3b785_39 499999, check_71781dd3b785_39 500000, check_71781dd3b785_39 5000000, check_71781dd3b785_39 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文
第七十四条　违反本条例第三十六条规定交易数据的，由县级以上市场监督管理部门或者相关行业主管部门按照职责责令改正，没收违法所得，交易金额不足一万元的，处五万元以上二十万元以下罚款；交易金额一万元以上的，处二十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_81c10b79a073_74 := inBand 5000000 20000000
theorem rule_81c10b79a073_74 (fen : Nat) :
    check_81c10b79a073_74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_81c10b79a073_74 4999999, check_81c10b79a073_74 5000000, check_81c10b79a073_74 20000000, check_81c10b79a073_74 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文
第八十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_81c10b79a073_81 := reached 20230101
theorem rule_81c10b79a073_81 (d : Nat) (h : check_81c10b79a073_81 d) (later : Nat) (le : d ≤ later) :
    check_81c10b79a073_81 later := reached_later h le
example : ¬ check_81c10b79a073_81 20221231 ∧ check_81c10b79a073_81 20230101 := by
  unfold check_81c10b79a073_81 reached
  decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文
第六十四条　违反本条例第十四条第二款规定，以逃避监管的方式排放大气污染物的，由县级以上生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十六条规定，未按规定取得排污许可证排放大气污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_580eaeaf8397_64 := inBand 20000000 100000000
theorem rule_580eaeaf8397_64 (fen : Nat) :
    check_580eaeaf8397_64 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_580eaeaf8397_64 19999999, check_580eaeaf8397_64 20000000, check_580eaeaf8397_64 100000000, check_580eaeaf8397_64 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文
第六十六条　违反本条例第五十一条第二款规定，由县级以上人民政府确定的监督管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例第五十一条第三款规定，由县级以上人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_580eaeaf8397_66 := inBand 1000000 10000000
theorem rule_580eaeaf8397_66 (fen : Nat) :
    check_580eaeaf8397_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_580eaeaf8397_66 999999, check_580eaeaf8397_66 1000000, check_580eaeaf8397_66 10000000, check_580eaeaf8397_66 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文
第五十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_06f6b2a2872b_55 := reached 20220101
theorem rule_06f6b2a2872b_55 (d : Nat) (h : check_06f6b2a2872b_55 d) (later : Nat) (le : d ≤ later) :
    check_06f6b2a2872b_55 later := reached_later h le
example : ¬ check_06f6b2a2872b_55 20211231 ∧ check_06f6b2a2872b_55 20220101 := by
  unfold check_06f6b2a2872b_55 reached
  decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文
第七条　有下列行为之一的，可以举荐、申报为见义勇为行为：
（一）制止正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为的；
（二）制止正在实施的侵害国家财产、集体财产或者他人人身、财产安全的违法犯罪行为的；
（三）协助追捕、抓获罪犯、犯罪嫌疑人的；
（四）抢险、救灾、救人中表现突出的；
（五）其他可以举荐、申报为见义勇为行为的。
任一情形 · 「有下列行为之一的，可以举荐、申报为见义勇为行为：」
-/
def check_4ca281ff9f8d_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4ca281ff9f8d_7 (x1 x2 x3 x4 x5 : Bool) :
    check_4ca281ff9f8d_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4ca281ff9f8d_7, and_assoc]
example : (check_4ca281ff9f8d_7 false false false false false, check_4ca281ff9f8d_7 false false false false true, check_4ca281ff9f8d_7 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文
第十一条　县（市、区）见义勇为工作机构确认见义勇为行为后，认为符合设区的市表彰和奖励标准的，应当向设区的市见义勇为工作机构进行申报。设区的市见义勇为工作机构认为符合省级表彰和奖励标准的，应当向省见义勇为工作机构进行申报。
上一级见义勇为工作机构接到申报后，应当在二十个工作日内完成审核工作，符合表彰奖励标准的，报本级人民政府批准；不符合表彰奖励标准的，书面通知申报单位。
设区的市和省见义勇为工作机构对见义勇为人员的评选应当公示。
工作日数余量 · 「二十个工作日内」
-/
def check_4ca281ff9f8d_11 := remaining .workday 20
theorem rule_4ca281ff9f8d_11 (used : Nat) :
    (∃ r : Int, check_4ca281ff9f8d_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4ca281ff9f8d_11 .workday 19, check_4ca281ff9f8d_11 .workday 20, check_4ca281ff9f8d_11 .workday 21, check_4ca281ff9f8d_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文
第三十八条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_4ca281ff9f8d_38 := reached 20181101
theorem rule_4ca281ff9f8d_38 (d : Nat) (h : check_4ca281ff9f8d_38 d) (later : Nat) (le : d ≤ later) :
    check_4ca281ff9f8d_38 later := reached_later h le
example : ¬ check_4ca281ff9f8d_38 20181031 ∧ check_4ca281ff9f8d_38 20181101 := by
  unfold check_4ca281ff9f8d_38 reached
  decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第四十七条　负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员的安全生产违法行为信息，并依法归集至省、市信用信息共享平台，对生产经营单位作出处罚决定后七个工作日内应当在监督管理部门公示系统予以公开曝光。
对发生生产安全事故的生产经营单位及其相关人员，应当按照国家和本省有关规定列入严重失信主体名单。
对未发生生产安全事故，但有下列情形之一的，应当将有关生产经营单位、机构及其相关人员纳入严重失信主体名单：
（一）未依法取得安全生产相关许可或者许可被暂扣、吊销期间从事相关生产经营活动的；
（二）承担安全评价、认证、检测、检验职责的机构及其直接责任人员有租借资质、挂靠、出具虚假报告或者证书行为的；
（三）负有安全生产监督管理职责的部门作出行政处罚后，有执行能力拒不执行或者逃避执行的；
（四）法律、法规和国家规定的其他情形。
任一情形 · 「对未发生生产安全事故，但有下列情形之一的，应当将有关生产经营单位、机构及其相关人员纳入严重失信主体名单：」
-/
def check_a97f9804cb12_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a97f9804cb12_47 (x1 x2 x3 x4 : Bool) :
    check_a97f9804cb12_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a97f9804cb12_47, and_assoc]
example : (check_a97f9804cb12_47 false false false false, check_a97f9804cb12_47 false false false true, check_a97f9804cb12_47 true false false false) =
    (false, true, true) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第六十一条　生产经营单位违反本条例第十五条规定，未按照规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，处十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_a97f9804cb12_61 := inBand 10000000 20000000
theorem rule_a97f9804cb12_61 (fen : Nat) :
    check_a97f9804cb12_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a97f9804cb12_61 9999999, check_a97f9804cb12_61 10000000, check_a97f9804cb12_61 20000000, check_a97f9804cb12_61 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第六十八条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_a97f9804cb12_68 := reached 20231201
theorem rule_a97f9804cb12_68 (d : Nat) (h : check_a97f9804cb12_68 d) (later : Nat) (le : d ≤ later) :
    check_a97f9804cb12_68 later := reached_later h le
example : ¬ check_a97f9804cb12_68 20231130 ∧ check_a97f9804cb12_68 20231201 := by
  unfold check_a97f9804cb12_68 reached
  decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第十一条　宗教教职人员的资格，由宗教团体依照全国性宗教团体制定的宗教教职人员认定办法认定，并自认定之日起二十日内，按照国家有关规定报县级以上宗教事务行政管理部门备案。
经认定并备案的宗教教职人员，由宗教团体发给宗教教职人员资格证书。
被取消宗教教职人员资格的，由发证的宗教团体收回宗教教职人员资格证书，并到原备案机关办理注销手续。
未取得宗教教职人员资格证书或者被取消宗教教职人员资格的，不得主持宗教活动。
日数余量 · 「自认定之日起二十日内」
-/
def check_c35710361adb_11 := remaining .day 20
theorem rule_c35710361adb_11 (used : Nat) :
    (∃ r : Int, check_c35710361adb_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c35710361adb_11 .day 19, check_c35710361adb_11 .day 20, check_c35710361adb_11 .day 21, check_c35710361adb_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第二十四条　宗教团体、宗教活动场所跨设区的市、跨县（市、区）举办大型宗教活动，应当在拟举办日三十日前，分别向省、设区的市宗教事务行政管理部门提出申请。宗教事务行政管理部门应当自收到申请之日起十五日内做出批准或者不予批准的决定。
大型宗教活动举办地的设区的市、县（市、区）人民政府及公安、消防、卫生防疫等有关部门和乡（镇）人民政府、街道办事处，应当依据各自职责实施必要的管理，保证大型宗教活动的安全。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_c35710361adb_24 := remaining .day 15
theorem rule_c35710361adb_24 (used : Nat) :
    (∃ r : Int, check_c35710361adb_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c35710361adb_24 .day 14, check_c35710361adb_24 .day 15, check_c35710361adb_24 .day 16, check_c35710361adb_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第四十六条　本条例自2008年10月1日起施行。
施行日 · 「本条例自2008年10月1日起施行。」
-/
def check_c35710361adb_46 := reached 20081001
theorem rule_c35710361adb_46 (d : Nat) (h : check_c35710361adb_46 d) (later : Nat) (le : d ≤ later) :
    check_c35710361adb_46 later := reached_later h le
example : ¬ check_c35710361adb_46 20080930 ∧ check_c35710361adb_46 20081001 := by
  unfold check_c35710361adb_46 reached
  decide

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文
第十八条　鼓励大型国有企业、政府采购平台、银行等机构接入人民银行应收帐款融资服务平台，减少确权时间，降低确权成本；鼓励核心企业开具商业汇票替代应付账款，为供应链上下游中小企业应收账款融资提供便利。
中小企业以应收账款申请担保融资的，机关、事业单位和大型企业应当自中小企业提出确权请求之日起三十日内确认债权债务关系，支持中小企业融资。
日数余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def check_4bdb5d66fb2b_18 := remaining .day 30
theorem rule_4bdb5d66fb2b_18 (used : Nat) :
    (∃ r : Int, check_4bdb5d66fb2b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4bdb5d66fb2b_18 .day 29, check_4bdb5d66fb2b_18 .day 30, check_4bdb5d66fb2b_18 .day 31, check_4bdb5d66fb2b_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第十一条　以家庭承包方式承包土地，承包期内，发包方不得收回承包地。
有下列情形之一的，发包方依法收回承包地：
（一）耕地、草地农村承包经营户内家庭成员全部死亡的；
（二）林地农村承包经营户内家庭成员全部死亡且无继承人的；
（三）农村承包经营户内家庭成员全部丧失中华人民共和国国籍的；
（四）农村承包经营户内家庭成员全部迁入其他集体经济组织并取得承包地的；
（五）农村承包经营户内家庭成员全部自愿放弃承包土地的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，发包方依法收回承包地：」
-/
def check_f9e96bf302b1_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9e96bf302b1_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9e96bf302b1_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9e96bf302b1_11, and_assoc]
example : (check_f9e96bf302b1_11 false false false false false false, check_f9e96bf302b1_11 false false false false false true, check_f9e96bf302b1_11 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第二十二条　县级以上人民政府应当建立工商企业等社会资本通过流转取得土地经营权的分级资格审查和项目审核制度。审查审核的一般程序如下：
（一）受让主体与承包方就流转面积、期限、价款等进行协商并签订流转意向协议书。涉及未承包到户集体土地等集体资源的，应当按照法定程序经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并与集体经济组织签订流转意向协议书；
（二）受让主体按照分级审查审核规定，分别向乡（镇）人民政府或者县级以上人民政府农村土地承包主管部门提出申请，并提交流转意向协议书、农业经营能力或者资质证明、流转项目规划等相关材料；
（三）乡（镇）人民政府或者县级以上人民政府应当依法组织相关职能部门、农村集体经济组织代表、农民代表、专家等就土地用途、经营项目是否符合粮食生产等产业规划以及受让主体农业经营能力等进行审查审核，并于受理之日起二十个工作日内作出审查审核意见；
（四）审查审核通过的，受让主体与承包方签订土地经营权流转合同。未按规定提交审查审核申请或者审查审核未通过的，不得开展土地经营权流转活动。
工作日数余量 · 「二十个工作日内」
-/
def check_f9e96bf302b1_22 := remaining .workday 20
theorem rule_f9e96bf302b1_22 (used : Nat) :
    (∃ r : Int, check_f9e96bf302b1_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_f9e96bf302b1_22 .workday 19, check_f9e96bf302b1_22 .workday 20, check_f9e96bf302b1_22 .workday 21, check_f9e96bf302b1_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第三十一条　本办法自2024年4月1日起施行。
施行日 · 「本办法自2024年4月1日起施行。」
-/
def check_f9e96bf302b1_31 := reached 20240401
theorem rule_f9e96bf302b1_31 (d : Nat) (h : check_f9e96bf302b1_31 d) (later : Nat) (le : d ≤ later) :
    check_f9e96bf302b1_31 later := reached_later h le
example : ¬ check_f9e96bf302b1_31 20240331 ∧ check_f9e96bf302b1_31 20240401 := by
  unfold check_f9e96bf302b1_31 reached
  decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文
第五十五条　违反本办法第十九条规定，屠宰、经营、运输动物或者生产、经营、加工、贮藏、运输动物产品的，由县级以上农业农村行政主管部门责令改正、采取补救措施，没收违法所得、动物和动物产品，并处同类检疫合格动物、动物产品货值金额十五倍以上三十倍以下罚款；同类检疫合格动物、动物产品货值金额不足一万元的，并处五万元以上十五万元以下罚款；其中依法应当检疫而未检疫的，由县级以上农业农村行政主管部门责令改正，处同类检疫合格动物、动物产品货值金额一倍以下罚款；对货主以外的承运人处运输费用三倍以上五倍以下罚款，情节严重的，处五倍以上十倍以下罚款。
前款规定的违法行为人及其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得从事相关活动；构成犯罪的，终身不得从事屠宰、经营、运输动物或者生产、经营、加工、贮藏、运输动物产品等相关活动。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_ea4629deffd2_55 := inBand 5000000 15000000
theorem rule_ea4629deffd2_55 (fen : Nat) :
    check_ea4629deffd2_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_ea4629deffd2_55 4999999, check_ea4629deffd2_55 5000000, check_ea4629deffd2_55 15000000, check_ea4629deffd2_55 15000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文
第六十条　本办法自2022年9月1日起施行。
施行日 · 「本办法自2022年9月1日起施行。」
-/
def check_ea4629deffd2_60 := reached 20220901
theorem rule_ea4629deffd2_60 (d : Nat) (h : check_ea4629deffd2_60 d) (later : Nat) (le : d ≤ later) :
    check_ea4629deffd2_60 later := reached_later h le
example : ¬ check_ea4629deffd2_60 20220831 ∧ check_ea4629deffd2_60 20220901 := by
  unfold check_ea4629deffd2_60 reached
  decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文
第十四条　常务委员会举行会议二十日前，人民政府、监察委员会、人民法院、人民检察院的办事机构应当将专项工作报告的征求意见稿送交有关专门委员会或者常务委员会工作机构。专门委员会或者常务委员会工作机构应当在五日内提出意见，并回复报告机关。
常务委员会举行会议十日前，人民政府、监察委员会、人民法院、人民检察院应当将专项工作报告提交常务委员会。
常务委员会举行会议七日前，常务委员会办事机构应当将专项工作报告发给常务委员会组成人员和受邀请列席常务委员会会议的人大代表。
常务委员会临时举行会议听取专项工作报告的，不适用前三款的时限规定。
日数余量 · 「五日内」
-/
def check_221747cf4789_14 := remaining .day 5
theorem rule_221747cf4789_14 (used : Nat) :
    (∃ r : Int, check_221747cf4789_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_221747cf4789_14 .day 4, check_221747cf4789_14 .day 5, check_221747cf4789_14 .day 6, check_221747cf4789_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文
第十七条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。
决算草案未通过的，人民政府应当在三十日内重新提出决算草案，提请常务委员会审查和批准。
日数余量 · 「三十日内」
-/
def check_221747cf4789_17 := remaining .day 30
theorem rule_221747cf4789_17 (used : Nat) :
    (∃ r : Int, check_221747cf4789_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_221747cf4789_17 .day 29, check_221747cf4789_17 .day 30, check_221747cf4789_17 .day 31, check_221747cf4789_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文
第六十二条　人民政府、监察委员会、人民法院、人民检察院对审议意见、执法检查报告研究处理情况和执行决议情况的报告由有关专门委员会、常务委员会工作机构审议审查并提出意见。经主任会议决定，可以将审议意见、执法检查报告研究处理情况和执行决议情况的报告印发常务委员会组成人员或者提请常务委员会审议，并可以根据需要开展满意度测评。
有关委员会审议审查后不满意的，经主任会议讨论同意，可以退回报告机关重新研究处理。重新研究处理的，应当在三十日内向常务委员会书面报告。
日数余量 · 「三十日内」
-/
def check_221747cf4789_62 := remaining .day 30
theorem rule_221747cf4789_62 (used : Nat) :
    (∃ r : Int, check_221747cf4789_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_221747cf4789_62 .day 29, check_221747cf4789_62 .day 30, check_221747cf4789_62 .day 31, check_221747cf4789_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第十九条　永久基本农田是保障粮食安全的重要物质基础，应当重点用于发展粮食生产。
本省依法实行永久基本农田保护制度。经依法划定的永久基本农田，任何单位和个人不得擅自占用或者改变用途。
县级以上人民政府及其农业农村等有关行政主管部门应当加强高标准农田建设。已经建成的高标准农田，应当划为永久基本农田，纳入永久基本农田数据库严格管理。
禁止占用永久基本农田从事下列行为：
（一）发展林果业和挖塘养鱼或者进行其他水产养殖设施建设；
（二）扩大自然保护地范围；
（三）种植苗木、草皮等用于绿化装饰以及其他破坏耕作层的植物；
（四）挖湖造景、建设绿化带；
（五）建设畜禽养殖设施和破坏耕作层的种植业设施；
（六）法律、法规规定的其他行为。
禁止行为 · 「禁止占用永久基本农田从事下列行为：」
-/
def check_1882bff3fd14_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1882bff3fd14_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1882bff3fd14_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1882bff3fd14_19, and_assoc]
example : (check_1882bff3fd14_19 false false false false false false, check_1882bff3fd14_19 false false false false false true, check_1882bff3fd14_19 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第三十七条　征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当自收到批准文件之日起十五个工作日内，在拟征收土地所在的乡（镇）和村、村民小组范围内的公共场所发布征收土地公告，公布征收范围、征收时间等具体工作安排并依法组织实施，公告期不得少于十个工作日，采取拍照、录像、公证等方式留存记录。
对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当作出征地补偿安置决定，依法送达被征收人并组织实施。
工作日数余量 · 「自收到批准文件之日起十五个工作日内」
-/
def check_1882bff3fd14_37 := remaining .workday 15
theorem rule_1882bff3fd14_37 (used : Nat) :
    (∃ r : Int, check_1882bff3fd14_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_1882bff3fd14_37 .workday 14, check_1882bff3fd14_37 .workday 15, check_1882bff3fd14_37 .workday 16, check_1882bff3fd14_37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第三十八条　设区的市、县（市、区）人民政府应当依法及时支付土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等征收土地补偿费用和被征地农民社会保障费用，并保证足额到位，专款专用。有关费用未足额到位的，不得批准征收土地。在征收土地批准文件公示届满后三十个工作日内，社会保障费用全额划拨到指定的财政专户。
被征地农民社会保障费用的筹集、管理和使用办法，由省人民政府制定。
工作日数余量 · 「三十个工作日内」
-/
def check_1882bff3fd14_38 := remaining .workday 30
theorem rule_1882bff3fd14_38 (used : Nat) :
    (∃ r : Int, check_1882bff3fd14_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_1882bff3fd14_38 .workday 29, check_1882bff3fd14_38 .workday 30, check_1882bff3fd14_38 .workday 31, check_1882bff3fd14_38 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第五十一条　农村集体土地所有权人出让、出租集体经营性建设用地使用权的，应当符合国家和本省有关规定，按照下列程序进行：
（一）农村集体土地所有权人拟出让、出租集体经营性建设用地，向设区的市、县（市）自然资源行政主管部门提出申请的，设区的市、县（市）自然资源行政主管部门应当根据国土空间规划在六十日内对拟出让、出租的集体经营性建设用地的规划条件提出意见，并会同同级发展改革、生态环境等有关行政主管部门一并提出产业准入和生态环境保护等要求，因补充资料、实地勘察或者情况复杂等原因需要延长提出意见时限的，可以适当延长；
（二）农村集体土地所有权人应当根据规划条件、产业准入和生态环境保护要求等，编制集体经营性建设用地出让、出租方案，并经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，形成书面意见，在出让、出租前不少于十个工作日报设区的市、县（市）人民政府；
（三）设区的市、县（市）人民政府应当及时组织自然资源、发展改革、生态环境等有关行政主管部门对方案进行研究，认为方案不符合规划条件或者产业准入和生态环境保护要求等的，应当在收到方案后五个工作日内提出修改意见，农村集体土地所有权人应当按照设区的市、县（市）人民政府的意见进行修改；
（四）农村集体土地所有权人应当依据集体经营性建设用地出让、出租方案，以招标、拍卖、挂牌或者协议等方式确定土地使用者，双方应当使用国家规定的合同文本签订书面合同，并报设区的市、县（市）自然资源行政主管部门备案；
（五）集体经营性建设用地出让、出租合同双方应当全面履行合同，按照合同约定交付土地和支付价款，并依法缴纳相关税费，持有效合同、价款支付凭证以及纳税证明等向集体经营性建设用地所在地的不动产登记机构依法申请办理不动产登记。
工作日数余量 · 「五个工作日内」
-/
def check_1882bff3fd14_51 := remaining .workday 5
theorem rule_1882bff3fd14_51 (used : Nat) :
    (∃ r : Int, check_1882bff3fd14_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1882bff3fd14_51 .workday 4, check_1882bff3fd14_51 .workday 5, check_1882bff3fd14_51 .workday 6, check_1882bff3fd14_51 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第六十四条　依照《中华人民共和国土地管理法》第七十四条、第七十七条的规定，县级以上自然资源行政主管部门没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当于九十日内交由本级人民政府或者其指定的部门依法管理和处置。本级人民政府或者其指定的部门应当接收并依法管理和处置。
日数余量 · 「九十日内」
-/
def check_1882bff3fd14_64 := remaining .day 90
theorem rule_1882bff3fd14_64 (used : Nat) :
    (∃ r : Int, check_1882bff3fd14_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_1882bff3fd14_64 .day 89, check_1882bff3fd14_64 .day 90, check_1882bff3fd14_64 .day 91, check_1882bff3fd14_64 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第六十五条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_1882bff3fd14_65 := reached 20221201
theorem rule_1882bff3fd14_65 (d : Nat) (h : check_1882bff3fd14_65 d) (later : Nat) (le : d ≤ later) :
    check_1882bff3fd14_65 later := reached_later h le
example : ¬ check_1882bff3fd14_65 20221130 ∧ check_1882bff3fd14_65 20221201 := by
  unfold check_1882bff3fd14_65 reached
  decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文
第四十五条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_14f4b20b85f3_45 := reached 20260101
theorem rule_14f4b20b85f3_45 (d : Nat) (h : check_14f4b20b85f3_45 d) (later : Nat) (le : d ≤ later) :
    check_14f4b20b85f3_45 later := reached_later h le
example : ¬ check_14f4b20b85f3_45 20251231 ∧ check_14f4b20b85f3_45 20260101 := by
  unfold check_14f4b20b85f3_45 reached
  decide

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文
第三十五条　本办法自2025年5月1日起施行。
施行日 · 「本办法自2025年5月1日起施行。」
-/
def check_46d9e6c60d7d_35 := reached 20250501
theorem rule_46d9e6c60d7d_35 (d : Nat) (h : check_46d9e6c60d7d_35 d) (later : Nat) (le : d ≤ later) :
    check_46d9e6c60d7d_35 later := reached_later h le
example : ¬ check_46d9e6c60d7d_35 20250430 ∧ check_46d9e6c60d7d_35 20250501 := by
  unfold check_46d9e6c60d7d_35 reached
  decide

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文
第五十三条　本办法自2025年7月1日起施行。
施行日 · 「本办法自2025年7月1日起施行。」
-/
def check_1e5dcf0eaa52_53 := reached 20250701
theorem rule_1e5dcf0eaa52_53 (d : Nat) (h : check_1e5dcf0eaa52_53 d) (later : Nat) (le : d ≤ later) :
    check_1e5dcf0eaa52_53 later := reached_later h le
example : ¬ check_1e5dcf0eaa52_53 20250630 ∧ check_1e5dcf0eaa52_53 20250701 := by
  unfold check_1e5dcf0eaa52_53 reached
  decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第二十条　慈善组织为应对重大自然灾害、事故灾难和公共卫生事件等突发事件，无法在开展公开募捐前办理募捐方案备案的，应当在募捐活动开始后十日内补办备案手续。
慈善组织通过举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐，涉及公共安全、公共秩序、消防等事项的，还应当按照有关法律、法规的规定办理审批手续。
日数余量 · 「十日内」
-/
def check_ede803ddb212_20 := remaining .day 10
theorem rule_ede803ddb212_20 (used : Nat) :
    (∃ r : Int, check_ede803ddb212_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ede803ddb212_20 .day 9, check_ede803ddb212_20 .day 10, check_ede803ddb212_20 .day 11, check_ede803ddb212_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第三十条　设立慈善信托、确定受托人和监察人，应当采取信托合同、遗嘱或者法律、行政法规规定的其他书面形式。
受托人应当在慈善信托文件签订之日起七日内，按照下列规定进行备案：
（一）慈善组织担任受托人的，向其登记的民政部门备案；
（二）信托公司担任受托人的，向其登记注册地的设区的市民政部门备案。
日数余量 · 「七日内」
-/
def check_ede803ddb212_30 := remaining .day 7
theorem rule_ede803ddb212_30 (used : Nat) :
    (∃ r : Int, check_ede803ddb212_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ede803ddb212_30 .day 6, check_ede803ddb212_30 .day 7, check_ede803ddb212_30 .day 8, check_ede803ddb212_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第三十三条　慈善信托终止的，受托人应当在三十日内作出处理慈善信托事务的清算报告，向备案的民政部门报告后，由受托人予以公告。
慈善信托设置信托监察人的，清算报告应事先经监察人认可。
日数余量 · 「三十日内」
-/
def check_ede803ddb212_33 := remaining .day 30
theorem rule_ede803ddb212_33 (used : Nat) :
    (∃ r : Int, check_ede803ddb212_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ede803ddb212_33 .day 29, check_ede803ddb212_33 .day 30, check_ede803ddb212_33 .day 31, check_ede803ddb212_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第五十六条　本办法自2019年9月1日起施行。
施行日 · 「本办法自2019年9月1日起施行。」
-/
def check_ede803ddb212_56 := reached 20190901
theorem rule_ede803ddb212_56 (d : Nat) (h : check_ede803ddb212_56 d) (later : Nat) (le : d ≤ later) :
    check_ede803ddb212_56 later := reached_later h le
example : ¬ check_ede803ddb212_56 20190831 ∧ check_ede803ddb212_56 20190901 := by
  unfold check_ede803ddb212_56 reached
  decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第十六条　招标项目有下列情形之一的，经项目审批部门批准，可以不进行招标：
（一）涉及国家安全、国家秘密及其他有保密要求不适宜招标的；
（二）利用扶贫资金实行以工代赈需要使用农民出工的；
（三）建设项目勘察、设计采用特定专利或者专有技术的，或者其建筑艺术造型有特殊要求的；
（四）施工企业自建自用的工程，且该施工企业资质等级符合工程要求的；
（五）在建工程追加的附属小型工程或者主体加层工程，原中标人仍具备承包能力的；
（六）属抢险救灾等应急工程的；
（七）法律、法规规定的其他情形。
任一情形 · 「招标项目有下列情形之一的，经项目审批部门批准，可以不进行招标：」
-/
def check_cea0dbc5abea_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cea0dbc5abea_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cea0dbc5abea_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cea0dbc5abea_16, and_assoc]
example : (check_cea0dbc5abea_16 false false false false false false false, check_cea0dbc5abea_16 false false false false false false true, check_cea0dbc5abea_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第十九条　招标项目应当具备下列条件：
（一）需要履行项目审批手续的，按照国家和本省有关规定已获得批准；
（二）具有相应资金或者资金来源已经落实；
（三）具备相应的设计文件、技术资料或者相关基础资料；
（四）法律、法规规定应当具备的其他条件。
全部条件 · 「招标项目应当具备下列条件：」
-/
def check_cea0dbc5abea_19 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_cea0dbc5abea_19 (x1 x2 x3 x4 : Bool) :
    check_cea0dbc5abea_19 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_cea0dbc5abea_19, and_assoc]
example : (check_cea0dbc5abea_19 true true true true, check_cea0dbc5abea_19 true true true false, check_cea0dbc5abea_19 false true true true) =
    (true, false, false) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第四十条　禁止下列串通投标的行为：
（一）投标人之间相互抬高或者压低投标报价；
（二）投标人之间相互约定，在招标项目中分别以高、中、低价位报价；
（三）投标人之间先进行内部竞价，内定中标人，然后再参加投标；
（四）招标人在开标前开启投标文件，并将投标情况告知其他投标人，或者协助投标人撤换投标文件，更改报价；
（五）招标人向投标人泄露标底；
（六）招标人与投标人商定，投标时压低或者抬高标价，中标后再给投标人或者招标人额外补偿；
（七）招标人与投标人串通预先内定中标人；
（八）其他串通投标行为。
禁止行为 · 「禁止下列串通投标的行为：」
-/
def check_cea0dbc5abea_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cea0dbc5abea_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cea0dbc5abea_40 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cea0dbc5abea_40, and_assoc]
example : (check_cea0dbc5abea_40 false false false false false false false false, check_cea0dbc5abea_40 false false false false false false false true, check_cea0dbc5abea_40 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第五十二条　招标人一般应当在评标委员会提交书面评标报告后十五日内确定中标人，但最长不得超过三十日。
日数余量 · 「十五日内」
-/
def check_cea0dbc5abea_52 := remaining .day 15
theorem rule_cea0dbc5abea_52 (used : Nat) :
    (∃ r : Int, check_cea0dbc5abea_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cea0dbc5abea_52 .day 14, check_cea0dbc5abea_52 .day 15, check_cea0dbc5abea_52 .day 16, check_cea0dbc5abea_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第五十四条　中标人确定后，招标人应当在七日内向中标人发出中标通知书，并将中标结果通知所有未中标的投标人。
中标通知书对招标人和中标人具有法律效力。中标通知书发出后，招标人改变中标结果或者中标人放弃中标项目的，应当依法承担法律责任。
招标人有权依法自主发出中标通知书，任何部门和单位不得干涉。
日数余量 · 「七日内」
-/
def check_cea0dbc5abea_54 := remaining .day 7
theorem rule_cea0dbc5abea_54 (used : Nat) :
    (∃ r : Int, check_cea0dbc5abea_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cea0dbc5abea_54 .day 6, check_cea0dbc5abea_54 .day 7, check_cea0dbc5abea_54 .day 8, check_cea0dbc5abea_54 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第五十七条　招标项目设有投标保证金的，招标人应当在与中标人签订合同后五日内，将投标保证金返还中标人和未中标的投标人。
日数余量 · 「五日内」
-/
def check_cea0dbc5abea_57 := remaining .day 5
theorem rule_cea0dbc5abea_57 (used : Nat) :
    (∃ r : Int, check_cea0dbc5abea_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_cea0dbc5abea_57 .day 4, check_cea0dbc5abea_57 .day 5, check_cea0dbc5abea_57 .day 6, check_cea0dbc5abea_57 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第六十三条　投标人、招标人和其他利害关系人认为招标投标活动违反法律、法规和规章规定的，有权依法向有关行政监督部门投诉。行政监督部门接到投诉后，应当按照法定程序在五日内决定是否受理，决定受理的应当在三十日内做出处理决定。
任何单位和个人认为招标投标活动违反法律、法规和规章规定的，有权依法向有关行政监督部门、行政监察部门举报。
日数余量 · 「三十日内」
-/
def check_cea0dbc5abea_63 := remaining .day 30
theorem rule_cea0dbc5abea_63 (used : Nat) :
    (∃ r : Int, check_cea0dbc5abea_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cea0dbc5abea_63 .day 29, check_cea0dbc5abea_63 .day 30, check_cea0dbc5abea_63 .day 31, check_cea0dbc5abea_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第六十六条　招标人有下列行为之一的，招标无效，由项目审批部门责令改正，并处五千元以上五万元以下罚款，造成投标人直接经济损失的，应当承担赔偿责任：
（一）不具备招标条件而招标的；
（二）应当公开招标而不公开招标的；
（三）应当公开招标的项目未经批准采用邀请招标的；
（四）招标人不具备自行招标条件而自行招标的；
（五）国家和省、设区的市重点建设项目，未经审核自行招标的；
（六）采用招标文件中没有规定的标准、原则和方法作为评标依据的；
（七）招标项目的投标人少于三个，或者开标后经评审合格的投标人少于三个，招标人应当重新招标而未进行的；
（八）投标人少于三个或者开标后经评审合格的投标人少于三个，招标项目连续两次招标失败的，必须招标的项目未经原审批部门批准，改变招标方式或者不再进行招标的；
（九）全部使用国有资金投资或者国有资金投资占控股或者主导地位的项目，应当采用无标底招标而未采用的。
任一情形 · 「招标人有下列行为之一的，招标无效，由项目审批部门责令改正，并处五千元以上五万元以下罚款，造成投标人直接经济损失的，应当承担赔偿责任：」
-/
def check_cea0dbc5abea_66 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cea0dbc5abea_66 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cea0dbc5abea_66 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cea0dbc5abea_66, and_assoc]
example : (check_cea0dbc5abea_66 false false false false false false false false false, check_cea0dbc5abea_66 false false false false false false false false true, check_cea0dbc5abea_66 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第六十七条　有下列行为之一的，由行政监督部门处三千元以上三万元以下罚款；影响中标结果的，中标结果无效：
（一）招标代理机构转让招标代理业务，或者从事所代理的招标项目的投标及投标咨询服务的；
（二）招标人在中标结果确定前泄露评标委员会组成人员名单的；
（三）全部使用国有资金投资或者国有资金投资占控股或者主导地位的项目，评标委员会专家未从国务院有关部门或者省级人民政府有关部门专家库中产生的；
（四）省、设区的市重点建设项目，评标委员会专家未从省重点项目评标专家库中产生的；
（五）招标人未将招标方案按规定报送项目审批部门核准，或者未按核准的招标方案编制招标文件的；
（六）招标文件降低国家规定的投标资格条件的；
（七）招标人在招标投标活动中违反法定时限的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_cea0dbc5abea_67 := inBand 300000 3000000
theorem rule_cea0dbc5abea_67 (fen : Nat) :
    check_cea0dbc5abea_67 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_cea0dbc5abea_67 299999, check_cea0dbc5abea_67 300000, check_cea0dbc5abea_67 3000000, check_cea0dbc5abea_67 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第六十八条　有下列行为之一的，由行政监督部门责令改正，可以处二千元以上二万元以下罚款；影响中标结果的，中标结果无效：
（一）公开招标的项目未在指定媒体发布招标公告的；
（二）招标人出售招标文件或者资格预审文件收取费用超过编制印刷成本的；
（三）招标人向中标候选人或者中标人提出压低报价、增加工作量、缩短工期或者其他违背中标人意愿的要求，以此作为发出中标通知书和签订合同的条件的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cea0dbc5abea_68 := inBand 200000 2000000
theorem rule_cea0dbc5abea_68 (fen : Nat) :
    check_cea0dbc5abea_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cea0dbc5abea_68 199999, check_cea0dbc5abea_68 200000, check_cea0dbc5abea_68 2000000, check_cea0dbc5abea_68 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文
第六十九条　本办法自2024年6月1日起施行。
施行日 · 「本办法自2024年6月1日起施行。」
-/
def check_22c5cd8c48b6_69 := reached 20240601
theorem rule_22c5cd8c48b6_69 (d : Nat) (h : check_22c5cd8c48b6_69 d) (later : Nat) (le : d ≤ later) :
    check_22c5cd8c48b6_69 later := reached_later h le
example : ¬ check_22c5cd8c48b6_69 20240531 ∧ check_22c5cd8c48b6_69 20240601 := by
  unfold check_22c5cd8c48b6_69 reached
  decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第十七条　新一届村民委员会产生后，应当在十五日内组织召开村民小组会议推选村民小组长。村民小组长任期与村民委员会相同，可以连选连任。
日数余量 · 「十五日内」
-/
def check_30bb1f1dd100_17 := remaining .day 15
theorem rule_30bb1f1dd100_17 (used : Nat) :
    (∃ r : Int, check_30bb1f1dd100_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30bb1f1dd100_17 .day 14, check_30bb1f1dd100_17 .day 15, check_30bb1f1dd100_17 .day 16, check_30bb1f1dd100_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第三十三条　村民委员会实行村务公开制度。村民委员会应当及时公开下列事项：
（一）本办法第二十条、第二十一条规定的由村民会议、村民代表会议讨论决定的事项及其实施情况；
（二）财务收支情况；
（三）水电费收缴情况；
（四）国家计划生育政策的落实方案；
（五）土地承包、租赁、补偿等收支情况；
（六）集体企业和财产的承包、租赁及收支情况；
（七）公共基建项目的投资方案和资金使用情况；
（八）救灾救济款物、扶贫资金、国家补贴村民资金和捐赠款物的发放使用情况；
（九）享受政府或者社会救助的人员名单；
（十）扶持农业开发等资金的使用情况；
（十一）村集体债权债务情况；
（十二）协助人民政府开展工作情况、年度计划执行情况；
（十三）涉及本村村民利益，村民普遍关心的其他事项。
前款规定事项中，一般事项或者村务管理活动中相对固定的事项至少每季度公布一次；集体财务往来较多的，收支情况应当每月公布一次；涉及村民利益并需行政机关批准的事项，应当自收到批复后五日内公布；村办集体经济项目、公益事业项目和时限较长的事项,应当及时公布决策、进展和完成情况。
村民委员会公布事项应当真实、全面、准确，接受村民的查询。
村民小组的组务公开，依照本条规定执行。
日数余量 · 「五日内」
-/
def check_30bb1f1dd100_33 := remaining .day 5
theorem rule_30bb1f1dd100_33 (used : Nat) :
    (∃ r : Int, check_30bb1f1dd100_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_30bb1f1dd100_33 .day 4, check_30bb1f1dd100_33 .day 5, check_30bb1f1dd100_33 .day 6, check_30bb1f1dd100_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第十四条　孕妇有下列情形之一的，医师应当对其进行产前诊断：
（一）羊水过多或者过少；
（二）胎儿发育异常或者胎儿可能有畸形；
（三）孕早期接触过可能导致胎儿先天缺陷的物质；
（四）有遗传病家族史或者曾经分娩过先天性严重缺陷的婴儿；
（五）年龄超过三十五周岁的初产妇；
（六）国家和本省规定的其他情形。
任一情形 · 「孕妇有下列情形之一的，医师应当对其进行产前诊断：」
-/
def check_9bcc500c60e1_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9bcc500c60e1_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9bcc500c60e1_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9bcc500c60e1_14, and_assoc]
example : (check_9bcc500c60e1_14 false false false false false false, check_9bcc500c60e1_14 false false false false false true, check_9bcc500c60e1_14 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第十五条　经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）孕妇患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：」
-/
def check_9bcc500c60e1_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9bcc500c60e1_15 (x1 x2 x3 : Bool) :
    check_9bcc500c60e1_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9bcc500c60e1_15, and_assoc]
example : (check_9bcc500c60e1_15 false false false, check_9bcc500c60e1_15 false false true, check_9bcc500c60e1_15 true false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第二十五条　新生儿出生之日起三十日内，其监护人应当到新生儿居住地的母婴保健服务机构进行登记，建立婴儿保健手册，接受婴儿系列保健服务。
日数余量 · 「三十日内」
-/
def check_9bcc500c60e1_25 := remaining .day 30
theorem rule_9bcc500c60e1_25 (used : Nat) :
    (∃ r : Int, check_9bcc500c60e1_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9bcc500c60e1_25 .day 29, check_9bcc500c60e1_25 .day 30, check_9bcc500c60e1_25 .day 31, check_9bcc500c60e1_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第二十八条　当事人对母婴保健服务机构出具的婚前医学检查、遗传病诊断、产前诊断结果持有异议的，可以在接到检查、诊断结果之日起十五日内，向当地同级母婴保健医学技术鉴定委员会提出书面的鉴定申请，并提交相关的资料。
日数余量 · 「十五日内」
-/
def check_9bcc500c60e1_28 := remaining .day 15
theorem rule_9bcc500c60e1_28 (used : Nat) :
    (∃ r : Int, check_9bcc500c60e1_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9bcc500c60e1_28 .day 14, check_9bcc500c60e1_28 .day 15, check_9bcc500c60e1_28 .day 16, check_9bcc500c60e1_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第二十九条　母婴保健医学技术鉴定委员会应当在收到鉴定申请之日起三十日内做出医学技术鉴定，出具医学鉴定结论；特殊情况，不得超过九十日，并应当及时通知当事人延期事由。
当事人对鉴定结论有异议的，可以在收到鉴定结论之日起十五日内，向上一级母婴保健医学技术鉴定委员会申请重新鉴定。
日数余量 · 「三十日内」
-/
def check_9bcc500c60e1_29 := remaining .day 30
theorem rule_9bcc500c60e1_29 (used : Nat) :
    (∃ r : Int, check_9bcc500c60e1_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9bcc500c60e1_29 .day 29, check_9bcc500c60e1_29 .day 30, check_9bcc500c60e1_29 .day 31, check_9bcc500c60e1_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第三十七条　母婴保健服务机构或者人员未取得母婴保健技术许可，擅自从事婚前医学检查、遗传病诊断、产前诊断、终止妊娠手术和医学技术鉴定或者出具有关医学证明的，由卫生健康主管部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_9bcc500c60e1_37 := inBand 500000 2000000
theorem rule_9bcc500c60e1_37 (fen : Nat) :
    check_9bcc500c60e1_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9bcc500c60e1_37 499999, check_9bcc500c60e1_37 500000, check_9bcc500c60e1_37 2000000, check_9bcc500c60e1_37 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第三十八条　违反本办法规定进行胎儿性别鉴定的，由卫生健康主管部门给予警告，责令停止违法行为；对母婴保健服务机构直接负责的主管人员和其他直接责任人员，依法给予处分。进行胎儿性别鉴定两次以上的或者以营利为目的进行胎儿性别鉴定的，并由原发证机关撤销相应的母婴保健技术执业资格或者医师执业证书。
从事母婴保健技术服务的人员出具虚假医学证明文件的，依法给予处分；有下列情形之一的，由原发证部门撤销相应的母婴保健技术执业资格或者医师执业证书：
（一）因延误诊治，造成严重后果的；
（二）给当事人身心健康造成严重后果的；
（三）造成其他严重后果的。
任一情形 · 「有下列情形之一的，由原发证部门撤销相应的母婴保健技术执业资格或者医师执业证书：」
-/
def check_9bcc500c60e1_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9bcc500c60e1_38 (x1 x2 x3 : Bool) :
    check_9bcc500c60e1_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9bcc500c60e1_38, and_assoc]
example : (check_9bcc500c60e1_38 false false false, check_9bcc500c60e1_38 false false true, check_9bcc500c60e1_38 true false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第四十七条　违反本办法第二十二条规定，未经批准擅自在江河、湖泊、水库、渠道上新设、改设或者扩大排污口的，由县级以上生态环境行政主管部门依据职权，责令停止违法行为，限期恢复原状；逾期不恢复原状的，依法实施代履行，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c8ac1cd755d4_47 := inBand 5000000 10000000
theorem rule_c8ac1cd755d4_47 (fen : Nat) :
    check_c8ac1cd755d4_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c8ac1cd755d4_47 4999999, check_c8ac1cd755d4_47 5000000, check_c8ac1cd755d4_47 10000000, check_c8ac1cd755d4_47 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第四十八条　违反本办法第三十条规定，取水单位和个人拒不接受监督检查或者不按规定提供有关取用水统计资料的，责令停止违法行为，限期改正；逾期不改正的，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c8ac1cd755d4_48 := inBand 500000 2000000
theorem rule_c8ac1cd755d4_48 (fen : Nat) :
    check_c8ac1cd755d4_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c8ac1cd755d4_48 499999, check_c8ac1cd755d4_48 500000, check_c8ac1cd755d4_48 2000000, check_c8ac1cd755d4_48 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第四十九条　违反本办法第三十六条第三款规定，从事车辆清洗经营的单位和个人未安装、使用循环水装置的，由县级以上人民政府有关部门责令供水单位停止供水，限期改正；逾期不改正的，处以二千元以上三万元以下罚款。
罚款区间 · 「二千元以上三万元以下罚款」
-/
def check_c8ac1cd755d4_49 := inBand 200000 3000000
theorem rule_c8ac1cd755d4_49 (fen : Nat) :
    check_c8ac1cd755d4_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_c8ac1cd755d4_49 199999, check_c8ac1cd755d4_49 200000, check_c8ac1cd755d4_49 3000000, check_c8ac1cd755d4_49 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第十条　申请养殖证应当具备下列条件：
（一）有固定的生产场地，水源充足；
（二）生产条件和设施符合渔业养殖技术规程的要求；
（三）有与渔业养殖相适应的专业技术人员。
全部条件 · 「申请养殖证应当具备下列条件：」
-/
def check_94e5dbdee1f6_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_94e5dbdee1f6_10 (x1 x2 x3 : Bool) :
    check_94e5dbdee1f6_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_94e5dbdee1f6_10, and_assoc]
example : (check_94e5dbdee1f6_10 true true true, check_94e5dbdee1f6_10 true true false, check_94e5dbdee1f6_10 false true true) =
    (true, false, false) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第二十条　从事捕捞业的单位和个人，应当向所在地县级以上渔业行政主管部门申请领取捕捞许可证；使用渔业船舶捕捞的，并应向所在地县级以上渔业、交通运输行政主管部门申请办理渔船登记和检验手续。
县级以上渔业行政主管部门应当自受理申请之日起二十日内，做出是否发放捕捞许可证的决定；二十日之内不能做出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由书面告知申请人。不予发放捕捞许可证的，应当将理由书面告知申请人。
捕捞许可证的内容应当包括捕捞的水域范围、种类、期限以及限额。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_94e5dbdee1f6_20 := remaining .day 20
theorem rule_94e5dbdee1f6_20 (used : Nat) :
    (∃ r : Int, check_94e5dbdee1f6_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_94e5dbdee1f6_20 .day 19, check_94e5dbdee1f6_20 .day 20, check_94e5dbdee1f6_20 .day 21, check_94e5dbdee1f6_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第二十八条　违反本办法第二十六条规定，在开放水域养殖、投放外来物种或者其他非本地物种种质资源的，由县级以上渔业行政主管部门责令限期捕回，处十万元以下罚款；造成严重后果的，处十万元以上一百万元以下罚款；逾期不捕回的，代为捕回或者采取降低负面影响的措施，所需费用由违法者承担。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_94e5dbdee1f6_28 := inBand 10000000 100000000
theorem rule_94e5dbdee1f6_28 (fen : Nat) :
    check_94e5dbdee1f6_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_94e5dbdee1f6_28 9999999, check_94e5dbdee1f6_28 10000000, check_94e5dbdee1f6_28 100000000, check_94e5dbdee1f6_28 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文
第二十条　地处边远地区的医疗机构，应急用血需要临时采集血液的，应当符合下列条件：
（一）危及患者生命，急需输血，且其他治疗措施不能替代的；
（二）具备交叉配血及快速诊断方法检验乙型肝炎病毒表面抗原、丙型肝炎病毒抗体、艾滋病病毒抗体的条件。
医疗机构应急采血应当经医疗机构负责人批准，由医护人员执行，严格遵守采血技术操作规程，确保用血安全，并保存献血者的有关资料。
医疗机构应急采血后，应当在十日内将采输血的情况向所在地的县级以上卫生行政部门报告。
日数余量 · 「十日内」
-/
def check_ab29e1352fde_20 := remaining .day 10
theorem rule_ab29e1352fde_20 (used : Nat) :
    (∃ r : Int, check_ab29e1352fde_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ab29e1352fde_20 .day 9, check_ab29e1352fde_20 .day 10, check_ab29e1352fde_20 .day 11, check_ab29e1352fde_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文
第三十条　县级以上人民政府、卫生行政部门或者红十字会对有下列情形之一的，给予表彰或者奖励：
（一）个人无偿献血量累计一千毫升以上的；
（二）单位在组织献血工作中成绩突出的；
（三）在医疗临床用血新技术的研究和推广工作中成绩突出的；
（四）在采血、供血或者用血管理工作中成绩突出的；
（五）在同血液违法犯罪行为斗争中表现突出的；
（六）开展无偿献血的社会公益性宣传成效显著的；
（七）为献血事业捐赠款物数额较大的；
（八）其他为献血事业做出特殊贡献的。
任一情形 · 「县级以上人民政府、卫生行政部门或者红十字会对有下列情形之一的，给予表彰或者奖励：」
-/
def check_ab29e1352fde_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ab29e1352fde_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ab29e1352fde_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ab29e1352fde_30, and_assoc]
example : (check_ab29e1352fde_30 false false false false false false false false, check_ab29e1352fde_30 false false false false false false false true, check_ab29e1352fde_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文
第三十一条　违反本办法第十一条第二款和第二十一条的规定，非法采集血液或者组织他人出卖血液的，由县级以上卫生行政部门予以取缔，没收违法所得，可以并处一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ab29e1352fde_31 := inBand 1000000 5000000
theorem rule_ab29e1352fde_31 (fen : Nat) :
    check_ab29e1352fde_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ab29e1352fde_31 999999, check_ab29e1352fde_31 1000000, check_ab29e1352fde_31 5000000, check_ab29e1352fde_31 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文
第三十三条　违反本办法第十七条第二款规定，雇用他人冒名献血的，由县级以上卫生行政部门对单位处以二千元以上一万元以下的罚款；对个人处以一千元以上五千元以下的罚款；对有关责任人员，依法给予行政处分。伪造、涂改、出租、买卖、转借《无偿献血证》的，由县级以上卫生行政部门予以收缴，没收违法所得，并处二百元以上一千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ab29e1352fde_33 := inBand 200000 1000000
theorem rule_ab29e1352fde_33 (fen : Nat) :
    check_ab29e1352fde_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ab29e1352fde_33 199999, check_ab29e1352fde_33 200000, check_ab29e1352fde_33 1000000, check_ab29e1352fde_33 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第五十四条　违反本办法第十八条规定，公共场所的经营者、管理者未公布举报电话、未开展禁毒宣传教育或者未建立巡查制度、未开展巡查的，由公安机关责令限期改正，并予以警告或者通报批评，逾期未改正的，处三千元以上一万元以下罚款；发现场所内有毒品违法犯罪活动未向公安机关报告的，由公安机关给予警告，并处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_22c99d627fbe_54 := inBand 300000 1000000
theorem rule_22c99d627fbe_54 (fen : Nat) :
    check_22c99d627fbe_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_22c99d627fbe_54 299999, check_22c99d627fbe_54 300000, check_22c99d627fbe_54 1000000, check_22c99d627fbe_54 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第五十五条　违反本办法第二十八条规定，交通运输企业及相关单位未落实驾驶人员吸毒筛查制度的，由公安机关责令限期改正，并予以警告或者通报批评，逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_22c99d627fbe_55 := inBand 500000 5000000
theorem rule_22c99d627fbe_55 (fen : Nat) :
    check_22c99d627fbe_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_22c99d627fbe_55 499999, check_22c99d627fbe_55 500000, check_22c99d627fbe_55 5000000, check_22c99d627fbe_55 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第五十七条　本办法自2023年1月1日起施行。
施行日 · 「本办法自2023年1月1日起施行。」
-/
def check_22c99d627fbe_57 := reached 20230101
theorem rule_22c99d627fbe_57 (d : Nat) (h : check_22c99d627fbe_57 d) (later : Nat) (le : d ≤ later) :
    check_22c99d627fbe_57 later := reached_later h le
example : ¬ check_22c99d627fbe_57 20221231 ∧ check_22c99d627fbe_57 20230101 := by
  unfold check_22c99d627fbe_57 reached
  decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文
第三十四条　违反本办法第二十一条、第二十二条规定，有下列行为之一的，由县级以上农业农村、林业行政主管部门责令停止违法行为，没收违法所得和种子，并处五万元以上二十万元以下的罚款：
（一）对应当审定未经审定的农作物品种进行推广、销售的；
（二）作为良种推广、销售，应当审定未经审定的林木品种的；
（三）推广、销售应当停止推广、销售的农作物品种或者林木良种的；
（四）对应当登记未经登记的农作物品种进行推广或者以登记品种的名义进行销售的；
（五）对已撤销登记的农作物品种进行推广或者以登记品种的名义进行销售的。
任一情形 · 「违反本办法第二十一条、第二十二条规定，有下列行为之一的，由县级以上农业农村、林业行政主管部门责令停止违法行为，没收违法所得和种子，并处五万元以上二十万元以下的罚款：」
-/
def check_ca61f025824a_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca61f025824a_34 (x1 x2 x3 x4 x5 : Bool) :
    check_ca61f025824a_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca61f025824a_34, and_assoc]
example : (check_ca61f025824a_34 false false false false false, check_ca61f025824a_34 false false false false true, check_ca61f025824a_34 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文
第五十七条　〔公职人员法律责任〕各级人民政府和县级以上有关部门违反本办法规定，不履行法定职责的，由其上级行政机关或者行政监察部门责令改正；有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按规定采取预防措施，导致发生突发事件，或者未采取必要的防范措施，导致发生次生、衍生事件的；
（二）迟报、谎报、瞒报、漏报有关突发事件的信息，或者通报、报送、公布虚假信息，造成后果的；
（三）未按规定及时发布突发事件警报、采取预警期的措施，导致损害发生的；
（四）未按规定及时采取措施处置突发事件或者处置不当，造成后果的；
（五）不服从上级人民政府对突发事件应急处置工作的统一领导、指挥和协调的；
（六）未及时组织开展生产自救、恢复重建等善后工作的；
（七）截留、挪用、私分或者变相私分应急救援资金、物资的；
（八）不及时归还征用的单位和个人的财产，或者对被征用财产的单位和个人不按规定给予补偿的。
任一情形 · 「有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_8aee92e0b832_57 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8aee92e0b832_57 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8aee92e0b832_57 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8aee92e0b832_57, and_assoc]
example : (check_8aee92e0b832_57 false false false false false false false false, check_8aee92e0b832_57 false false false false false false false true, check_8aee92e0b832_57 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文
第三十八条　本办法自2025年10月1日起施行。
施行日 · 「本办法自2025年10月1日起施行。」
-/
def check_835ba899f1a9_38 := reached 20251001
theorem rule_835ba899f1a9_38 (d : Nat) (h : check_835ba899f1a9_38 d) (later : Nat) (le : d ≤ later) :
    check_835ba899f1a9_38 later := reached_later h le
example : ¬ check_835ba899f1a9_38 20250930 ∧ check_835ba899f1a9_38 20251001 := by
  unfold check_835ba899f1a9_38 reached
  decide

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文
第五十二条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_16098ed68b90_52 := reached 20221201
theorem rule_16098ed68b90_52 (d : Nat) (h : check_16098ed68b90_52 d) (later : Nat) (le : d ≤ later) :
    check_16098ed68b90_52 later := reached_later h le
example : ¬ check_16098ed68b90_52 20221130 ∧ check_16098ed68b90_52 20221201 := by
  unfold check_16098ed68b90_52 reached
  decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第四十八条　违反本办法第二十三条规定，未经批准采集、采挖国家重点保护的天然草种质资源的，由县级以上人民政府农业、林业行政主管部门责令停止违法行为，没收草种和违法所得，并处五千元以上五万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f7d01ea47b07_48 := inBand 500000 5000000
theorem rule_f7d01ea47b07_48 (fen : Nat) :
    check_f7d01ea47b07_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f7d01ea47b07_48 499999, check_f7d01ea47b07_48 500000, check_f7d01ea47b07_48 5000000, check_f7d01ea47b07_48 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第五十条　违反本条例第四十一条规定，未经县级草原行政主管部门同意，擅自在草原上从事挖药材、搂发菜等活动的，责令停止违法行为，没收违法所得，处违法所得一倍以上五倍以下的罚款；没有违法所得的，处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_f7d01ea47b07_50 := inBand 20000 200000
theorem rule_f7d01ea47b07_50 (fen : Nat) :
    check_f7d01ea47b07_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f7d01ea47b07_50 19999, check_f7d01ea47b07_50 20000, check_f7d01ea47b07_50 200000, check_f7d01ea47b07_50 200001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第五十一条　违反本办法第四十二条规定，向草原倾倒垃圾、废渣或排放油、污水以及其他破坏草原植被的有害物质的，由县级草原行政主管部门责令限期清理和恢复草原植被，对单位处五千元以上五万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f7d01ea47b07_51 := inBand 500000 5000000
theorem rule_f7d01ea47b07_51 (fen : Nat) :
    check_f7d01ea47b07_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f7d01ea47b07_51 499999, check_f7d01ea47b07_51 500000, check_f7d01ea47b07_51 5000000, check_f7d01ea47b07_51 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第五十七条　在高速公路上进行施工、维修、养护等作业时，影响交通安全的，应当征求县级以上公安机关交通管理部门的意见，县级以上公安机关交通管理部门应当在五个工作日内作出决定。
高速公路路面施工时，应当按照批准的位置、面积和期限进行。按照国家《道路作业交通安全标志标准》和《公路养护安全作业规程》设置明显的作业标志和限速标志、窄路标志、锥形交通路标、夜间红色示警灯等交通标志和安全警示，并根据实际情况采取其他安全防护措施。
工作日数余量 · 「五个工作日内」
-/
def check_d4eb0b0ee6bd_57 := remaining .workday 5
theorem rule_d4eb0b0ee6bd_57 (used : Nat) :
    (∃ r : Int, check_d4eb0b0ee6bd_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d4eb0b0ee6bd_57 .workday 4, check_d4eb0b0ee6bd_57 .workday 5, check_d4eb0b0ee6bd_57 .workday 6, check_d4eb0b0ee6bd_57 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八十一条　行人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者二十元罚款：
（一）违反交通信号灯指示通行的；
（二）在施划有人行横道或者设有过街设施的道路，行人通过路口或者横过道路未走人行横道或者过街设施的；
（三）跨越、倚坐道路隔离设施的；
（四）在车行道内坐卧、停留、嬉闹不听劝阻或者兜售、发送物品的；
（五）在车行道上使用滑板、旱冰鞋等滑行工具的；
（六）在道路上进行追车、抛物击车等妨碍道路交通安全行为的。
任一情形 · 「行人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者二十元罚款：」
-/
def check_d4eb0b0ee6bd_81 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d4eb0b0ee6bd_81 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d4eb0b0ee6bd_81 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d4eb0b0ee6bd_81, and_assoc]
example : (check_d4eb0b0ee6bd_81 false false false false false false, check_d4eb0b0ee6bd_81 false false false false false true, check_d4eb0b0ee6bd_81 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八十四条　机动车驾驶人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者五十元罚款：
（一）驾驶车辆时，未携带驾驶证、行驶证的；
（二）未放置检验合格标志、保险标志的；
（三）驾驶人不按规定使用安全带的；
（四）行驶中接打手持电话的；
（五）摩托车驾驶人违反载人规定或者不戴安全头盔的；
（六）在同方向划有两条以上机动车道的道路上，摩托车不在最右侧车道行驶的；
（七）变更车道时严重影响相关车道内机动车正常行驶的。
任一情形 · 「机动车驾驶人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者五十元罚款：」
-/
def check_d4eb0b0ee6bd_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d4eb0b0ee6bd_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d4eb0b0ee6bd_84 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d4eb0b0ee6bd_84, and_assoc]
example : (check_d4eb0b0ee6bd_84 false false false false false false false, check_d4eb0b0ee6bd_84 false false false false false false true, check_d4eb0b0ee6bd_84 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八十五条　机动车驾驶人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处一百元罚款：
（一）不按规定车道行驶的；
（二）违反专用车道使用规定的；
（三）夜间不按规定使用灯光的；
（四）发生故障停车时，未按规定使用危险报警闪光灯和设置警告标志的；
（五）违反喇叭、警报器使用规定的；
（六）下陡坡时熄火或者空档滑行的；
（七）转弯的机动车对被放行的车辆、行人抢插抢行的；
（八）实习期内驾驶机动车在高速公路上行驶，没有按规定在副驾驶座位陪同的。
任一情形 · 「机动车驾驶人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处一百元罚款：」
-/
def check_d4eb0b0ee6bd_85 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d4eb0b0ee6bd_85 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d4eb0b0ee6bd_85 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d4eb0b0ee6bd_85, and_assoc]
example : (check_d4eb0b0ee6bd_85 false false false false false false false false, check_d4eb0b0ee6bd_85 false false false false false false false true, check_d4eb0b0ee6bd_85 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八十七条　机动车驾驶人在高速公路上违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处二百元罚款：
（一）倒车、逆行、穿越中央分隔带掉头或者在车道内停车的；
（二）在匝道、加速车道或者减速车道上超车的；
（三）骑、轧车行道分界线或者在路肩上行驶的；
（四）在应急车道行驶、非紧急情况时在应急车道内停车的；
（五）试车或者学习驾驶机动车的；
（六）发生故障停车时，未按规定使用危险报警闪光灯和设置警告标志的；
（七）低于规定时速占道影响后车行驶的。
任一情形 · 「机动车驾驶人在高速公路上违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处二百元罚款：」
-/
def check_d4eb0b0ee6bd_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d4eb0b0ee6bd_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d4eb0b0ee6bd_87 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d4eb0b0ee6bd_87, and_assoc]
example : (check_d4eb0b0ee6bd_87 false false false false false false false, check_d4eb0b0ee6bd_87 false false false false false false true, check_d4eb0b0ee6bd_87 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第九十一条　公路客运车辆载客超过额定乘员或者违反规定载货的，由县级以上公安机关交通管理部门对机动车驾驶人按下列规定处罚：
（一）超过额定乘员不足百分之二十的，处五百元罚款；
（二）超过额定乘员百分之二十以上不足百分之五十的，处一千元罚款；
（三）超过额定乘员百分之五十以上的，处二千元罚款；
（四）违反规定载货的，处一千元罚款。
有前款行为的，由公安机关交通管理部门扣留机动车至违法状态消除。
运输单位的车辆有本条第一款规定的情形，经处罚不改的，对直接负责的主管人员处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_d4eb0b0ee6bd_91 := inBand 200000 500000
theorem rule_d4eb0b0ee6bd_91 (fen : Nat) :
    check_d4eb0b0ee6bd_91 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d4eb0b0ee6bd_91 199999, check_d4eb0b0ee6bd_91 200000, check_d4eb0b0ee6bd_91 500000, check_d4eb0b0ee6bd_91 500001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第九十二条　货运机动车超过核定载质量或者违反规定载客的，由县级以上公安机关交通管理部门对机动车驾驶人按下列规定处罚：
（一）超过核定载质量不足百分之三十的，处三百元罚款；
（二）超过核定载质量百分之三十以上不足百分之百的，处一千元罚款；
（三）超过核定载质量百分之百以上的，处二千元罚款；
（四）违反规定载客不足三人的，处五百元罚款；
（五）违反规定载客三人以上五人以下的，处八百元罚款；
（六）违反规定载客五人以上的，处一千元罚款。
有前款行为的，由公安机关交通管理部门扣留机动车至违法状态消除。
运输单位的车辆有本条第一款规定的情形，经处罚不改的，对直接负责的主管人员处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_d4eb0b0ee6bd_92 := inBand 200000 500000
theorem rule_d4eb0b0ee6bd_92 (fen : Nat) :
    check_d4eb0b0ee6bd_92 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d4eb0b0ee6bd_92 199999, check_d4eb0b0ee6bd_92 200000, check_d4eb0b0ee6bd_92 500000, check_d4eb0b0ee6bd_92 500001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文
第二十八条　有下列情形之一的单位或者个人，由县级以上人民政府予以表彰奖励：
（一）承包沙化土地面积一千亩以上，治理效果显著的；
（二）从事防沙治沙科研和技术推广工作，有突出贡献的；
（三）从事防沙治沙工作十年以上，成绩显著的；
（四）贯彻执行防沙治沙有关法律、法规成绩显著的；
（五）其他在防沙治沙工作中做出突出贡献的。
任一情形 · 「有下列情形之一的单位或者个人，由县级以上人民政府予以表彰奖励：」
-/
def check_b330a62c6896_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b330a62c6896_28 (x1 x2 x3 x4 x5 : Bool) :
    check_b330a62c6896_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b330a62c6896_28, and_assoc]
example : (check_b330a62c6896_28 false false false false false, check_b330a62c6896_28 false false false false true, check_b330a62c6896_28 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文
第二十一条　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：
（一）未依法申请或者申请未获得许可的；
（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；
（三）在进行中出现其他危害公共安全或者严重破坏社会秩序情况的。
任一情形 · 「举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：」
-/
def check_a67d45cffd37_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a67d45cffd37_21 (x1 x2 x3 : Bool) :
    check_a67d45cffd37_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a67d45cffd37_21, and_assoc]
example : (check_a67d45cffd37_21 false false false, check_a67d45cffd37_21 false false true, check_a67d45cffd37_21 true false false) =
    (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文
第四十一条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_77f92a76a749_41 := reached 20260101
theorem rule_77f92a76a749_41 (d : Nat) (h : check_77f92a76a749_41 d) (later : Nat) (le : d ≤ later) :
    check_77f92a76a749_41 later := reached_later h le
example : ¬ check_77f92a76a749_41 20251231 ∧ check_77f92a76a749_41 20260101 := by
  unfold check_77f92a76a749_41 reached
  decide

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文
第十三条　本办法自2018年3月31日起施行。
施行日 · 「本办法自2018年3月31日起施行。」
-/
def check_53526cf54b87_13 := reached 20180331
theorem rule_53526cf54b87_13 (d : Nat) (h : check_53526cf54b87_13 d) (later : Nat) (le : d ≤ later) :
    check_53526cf54b87_13 later := reached_later h le
example : ¬ check_53526cf54b87_13 20180330 ∧ check_53526cf54b87_13 20180331 := by
  unfold check_53526cf54b87_13 reached
  decide

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文
第十一条　县级以上林业行政主管部门应当会同农业农村行政主管部门根据当地实际，确定封山禁牧区域的具体范围和期限，并制定工作方案，报本级人民政府批准后三十日内向社会公布。封山禁牧区域的主要出入口、人畜活动频繁区域应当设立界桩、围栏和标牌。
日数余量 · 「三十日内」
-/
def check_75cde207c4a6_11 := remaining .day 30
theorem rule_75cde207c4a6_11 (used : Nat) :
    (∃ r : Int, check_75cde207c4a6_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_75cde207c4a6_11 .day 29, check_75cde207c4a6_11 .day 30, check_75cde207c4a6_11 .day 31, check_75cde207c4a6_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文
第十二条　封山禁牧区域内禁止下列行为：
（一）放养牛、羊等食草牲畜；
（二）损坏、擅自移动界桩、围栏和标牌；
（三）法律、法规禁止的其他行为。
禁止行为 · 「封山禁牧区域内禁止下列行为：」
-/
def check_75cde207c4a6_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_75cde207c4a6_12 (x1 x2 x3 : Bool) :
    check_75cde207c4a6_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_75cde207c4a6_12, and_assoc]
example : (check_75cde207c4a6_12 false false false, check_75cde207c4a6_12 false false true, check_75cde207c4a6_12 true false false) =
    (false, true, true) := by decide

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文
第二十六条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_75cde207c4a6_26 := reached 20191201
theorem rule_75cde207c4a6_26 (d : Nat) (h : check_75cde207c4a6_26 d) (later : Nat) (le : d ≤ later) :
    check_75cde207c4a6_26 later := reached_later h le
example : ¬ check_75cde207c4a6_26 20191130 ∧ check_75cde207c4a6_26 20191201 := by
  unfold check_75cde207c4a6_26 reached
  decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文
第二十八条　设立人力资源中介服务机构应当具备下列条件：
（一）有明确的章程和管理制度；
（二）有开展业务必备的固定场所、办公设施和相应的开办资金；
（三）有三名以上具备相应职业资格的专职工作人员；
（四）法律、法规规定的其他条件。
全部条件 · 「设立人力资源中介服务机构应当具备下列条件：」
-/
def check_561be661a124_28 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_561be661a124_28 (x1 x2 x3 x4 : Bool) :
    check_561be661a124_28 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_561be661a124_28, and_assoc]
example : (check_561be661a124_28 true true true true, check_561be661a124_28 true true true false, check_561be661a124_28 false true true true) =
    (true, false, false) := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文
第三十条　人力资源中介服务机构不得有下列行为：
（一）提供虚假就业信息；
（二）伪造、涂改、转让、转借人力资源中介服务许可证；
（三）为无合法证照的用人单位提供人力资源中介服务；
（四）为无合法身份证明的劳动者提供人力资源中介服务；
（五）介绍未满十六周岁的未成年人就业；
（六）扣押劳动者的居民身份证和其他证件，或者向劳动者收取、变相收取押金；
（七）以暴力、胁迫、欺诈等方式进行人力资源中介服务活动；
（八）超出许可的业务范围经营；
（九）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源中介服务机构不得有下列行为：」
-/
def check_561be661a124_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_561be661a124_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_561be661a124_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_561be661a124_30, and_assoc]
example : (check_561be661a124_30 false false false false false false false false false, check_561be661a124_30 false false false false false false false false true, check_561be661a124_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文
第五十二条　法定劳动年龄内的家庭人员均处于失业状况的城市居民家庭，可以向住所地的街道、社区公共就业服务机构申请就业援助。街道、社区的公共就业服务机构经确认属实的，应当在三十日内为该家庭中至少一人提供适当的就业岗位。
日数余量 · 「三十日内」
-/
def check_561be661a124_52 := remaining .day 30
theorem rule_561be661a124_52 (used : Nat) :
    (∃ r : Int, check_561be661a124_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_561be661a124_52 .day 29, check_561be661a124_52 .day 30, check_561be661a124_52 .day 31, check_561be661a124_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文
第十九条　县级以上人力资源社会保障等相关部门收到《工会劳动法律监督建议书》，经审查符合立案条件的，按照有关规定予以处理。
县级以上人力资源社会保障等相关部门应当在结案后十个工作日内将调查情况和处理结果书面告知同级工会。
工作日数余量 · 「十个工作日内」
-/
def check_30978083a6d0_19 := remaining .workday 10
theorem rule_30978083a6d0_19 (used : Nat) :
    (∃ r : Int, check_30978083a6d0_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_30978083a6d0_19 .workday 9, check_30978083a6d0_19 .workday 10, check_30978083a6d0_19 .workday 11, check_30978083a6d0_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文
第二十四条　用人单位违反本条例规定，有下列行为之一的，县级以上总工会提请同级人民政府或者有关部门依法予以处理：
（一）拒绝或者阻挠工会劳动法律监督的；
（二）无正当理由拒绝向工会及其劳动法律监督委员会或者工会劳动法律监督员提供相关资料的；
（三）提供虚假资料或者隐匿、毁灭资料的；
（四）对依法履行职责的工会劳动法律监督员打击报复的。
任一情形 · 「用人单位违反本条例规定，有下列行为之一的，县级以上总工会提请同级人民政府或者有关部门依法予以处理：」
-/
def check_30978083a6d0_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_30978083a6d0_24 (x1 x2 x3 x4 : Bool) :
    check_30978083a6d0_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_30978083a6d0_24, and_assoc]
example : (check_30978083a6d0_24 false false false false, check_30978083a6d0_24 false false false true, check_30978083a6d0_24 true false false false) =
    (false, true, true) := by decide

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文
第二十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_30978083a6d0_27 := reached 20250101
theorem rule_30978083a6d0_27 (d : Nat) (h : check_30978083a6d0_27 d) (later : Nat) (le : d ≤ later) :
    check_30978083a6d0_27 later := reached_later h le
example : ¬ check_30978083a6d0_27 20241231 ∧ check_30978083a6d0_27 20250101 := by
  unfold check_30978083a6d0_27 reached
  decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文
第二十条　延安革命旧址保护范围内禁止下列行为：
（一）在本体和保护设施、标志、界碑上刻划、涂污、涂画、张贴；
（二）排放污水、挖砂取土取石、修建坟墓、倾倒垃圾及其他废弃物；
（三）生产、存储易燃易爆等危险物品；
（四）设置户外广告设施或者进行其他与革命旧址保护无关的工程；
（五）侵占革命旧址的土地和设施；
（六）其他对革命旧址构成破坏的活动。
禁止行为 · 「延安革命旧址保护范围内禁止下列行为：」
-/
def check_d3a5f625d69f_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d3a5f625d69f_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d3a5f625d69f_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d3a5f625d69f_20, and_assoc]
example : (check_d3a5f625d69f_20 false false false false false false, check_d3a5f625d69f_20 false false false false false true, check_d3a5f625d69f_20 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文
第四十条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_d3a5f625d69f_40 := reached 20200501
theorem rule_d3a5f625d69f_40 (d : Nat) (h : check_d3a5f625d69f_40 d) (later : Nat) (le : d ≤ later) :
    check_d3a5f625d69f_40 later := reached_later h le
example : ¬ check_d3a5f625d69f_40 20200430 ∧ check_d3a5f625d69f_40 20200501 := by
  unfold check_d3a5f625d69f_40 reached
  decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文
第三十条　违反本条例第十二条第三款规定，擅自设置、移动、涂改或者损毁重点保护建筑标志的，由设区的市、县（市）负责建筑保护的部门责令限期改正，恢复原状，对单位可以处一万元以上五万元以下罚款，对个人可以处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_08393770acca_30 := inBand 1000000 5000000
theorem rule_08393770acca_30 (fen : Nat) :
    check_08393770acca_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_08393770acca_30 999999, check_08393770acca_30 1000000, check_08393770acca_30 5000000, check_08393770acca_30 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文
第十七条　工程项目勘察、设计发包，应当具备下列条件：
（一）按照国家有关规定需要履行项目审批、核准或者备案手续的，已经审批、核准或者备案；
（二）持有工程项目管理资质证书或者与相应资质的监理单位签订的委托监理合同；
（三）建设用地和工程报建手续完备；
（四）具有地形图、水文和工程地质、地下管线等工程勘察、设计所需的基础资料。
全部条件 · 「工程项目勘察、设计发包，应当具备下列条件：」
-/
def check_7e62a9b07b49_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_7e62a9b07b49_17 (x1 x2 x3 x4 : Bool) :
    check_7e62a9b07b49_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_7e62a9b07b49_17, and_assoc]
example : (check_7e62a9b07b49_17 true true true true, check_7e62a9b07b49_17 true true true false, check_7e62a9b07b49_17 false true true true) =
    (true, false, false) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文
第十八条　工程项目施工发包，除应当符合第十七条规定外，还应当具备下列条件：
（一）有能够满足施工需要的施工图及有关技术资料；
（二）建设资金和主要设备来源已经落实，到位资金能够满足工程进度的要求；
（三）拆迁进度符合工程施工要求。
全部条件 · 「工程项目施工发包，除应当符合第十七条规定外，还应当具备下列条件：」
-/
def check_7e62a9b07b49_18 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_7e62a9b07b49_18 (x1 x2 x3 : Bool) :
    check_7e62a9b07b49_18 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_7e62a9b07b49_18, and_assoc]
example : (check_7e62a9b07b49_18 true true true, check_7e62a9b07b49_18 true true false, check_7e62a9b07b49_18 false true true) =
    (true, false, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第十五条　建设工程质量安全监督机构对建设工程质量和安全生产实施监督。投资额在一百万元以上或者建筑面积在五百平方米以上的建设工程，建设单位在开工前，应当到建设工程质量安全监督机构办理建设工程质量安全监督手续，工程质量监督手续可以与施工许可证或者开工报告合并办理。办理建设工程质量安全监督手续需提交下列材料：
（一）经规划部门审核的建设规划总平面图；
（二）施工图审查合格书；
（三）保证建设工程质量和施工安全措施的资料；
（四）与勘察、设计、施工、监理等单位签订的合同；
（五）勘察、设计、施工、监理等单位的资质证书；
（六）施工单位的中标通知书和安全生产许可证，项目经理的注册建造师证书和安全生产考核合格证书；
（七）监理单位的项目总监理工程师的注册监理工程师证书；
（八）危险性较大的分部分项工程清单和安全管理措施；
（九）国家和省规定的其他资料。
工程质量监督手续与施工许可证或者开工报告合并办理，应当整合申报资料，所需材料能通过数据共享的，不得要求申请人重复提交。建设工程质量安全监督机构应当自收到符合前款规定的材料之日起七日内办结建设工程质量安全监督手续。
日数余量 · 「自收到符合前款规定的材料之日起七日内」
-/
def check_942a65b11222_15 := remaining .day 7
theorem rule_942a65b11222_15 (used : Nat) :
    (∃ r : Int, check_942a65b11222_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_942a65b11222_15 .day 6, check_942a65b11222_15 .day 7, check_942a65b11222_15 .day 8, check_942a65b11222_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第四十三条　建筑起重机械的产权单位首次出租或者首次安装建筑起重机械前，应当到本单位市场主体登记所在地县级以上建设工程质量安全监督机构办理备案。
建筑起重机械的使用单位应当自建筑起重机械安装验收合格之日起三十日内，到建设工程所在地县级以上建设工程质量安全监督机构办理使用登记。
禁止出租或使用国家明令淘汰或者超过使用年限的建筑起重机械设备。
日数余量 · 「自建筑起重机械安装验收合格之日起三十日内」
-/
def check_942a65b11222_43 := remaining .day 30
theorem rule_942a65b11222_43 (used : Nat) :
    (∃ r : Int, check_942a65b11222_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_942a65b11222_43 .day 29, check_942a65b11222_43 .day 30, check_942a65b11222_43 .day 31, check_942a65b11222_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第六十三条　违反本条例第十五条规定，建设单位未按照规定办理工程质量安全监督手续的，由建设工程质量安全监督机构责令限期改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_942a65b11222_63 := inBand 20000000 50000000
theorem rule_942a65b11222_63 (fen : Nat) :
    check_942a65b11222_63 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_942a65b11222_63 19999999, check_942a65b11222_63 20000000, check_942a65b11222_63 50000000, check_942a65b11222_63 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第六十四条　违反本条例第十六条规定，建设单位委托不具有相应资质的工程质量检测单位进行建设工程质量检测的，检测报告无效，由建设工程质量安全监督机构责令建设单位改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_942a65b11222_64 := inBand 2000000 5000000
theorem rule_942a65b11222_64 (fen : Nat) :
    check_942a65b11222_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_942a65b11222_64 1999999, check_942a65b11222_64 2000000, check_942a65b11222_64 5000000, check_942a65b11222_64 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第六十五条　违反本条例第十七条第二款规定，建设单位明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备的，由建设工程质量安全监督机构责令限期改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_942a65b11222_65 := inBand 20000000 50000000
theorem rule_942a65b11222_65 (fen : Nat) :
    check_942a65b11222_65 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_942a65b11222_65 19999999, check_942a65b11222_65 20000000, check_942a65b11222_65 50000000, check_942a65b11222_65 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第六十七条　违反本条例第二十条第一款规定，建设单位未按规定办理竣工验收备案的，由备案受理单位责令改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_942a65b11222_67 := inBand 20000000 50000000
theorem rule_942a65b11222_67 (fen : Nat) :
    check_942a65b11222_67 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_942a65b11222_67 19999999, check_942a65b11222_67 20000000, check_942a65b11222_67 50000000, check_942a65b11222_67 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第六十八条　违反本条例第二十条第一款规定，建设单位采用虚假证明文件办理工程竣工验收备案的，工程竣工验收无效，由备案受理单位责令停止使用，重新组织竣工验收，处二十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_942a65b11222_68 := inBand 20000000 50000000
theorem rule_942a65b11222_68 (fen : Nat) :
    check_942a65b11222_68 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_942a65b11222_68 19999999, check_942a65b11222_68 20000000, check_942a65b11222_68 50000000, check_942a65b11222_68 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十条　违反本条例第二十二条规定，建设单位将建设工程的地基基础分部、主体结构分部和屋面工程分部发包给不同施工单位的，由建设工程质量安全监督机构责令改正，处工程合同价款百分之零点五以上百分之一以下罚款；对全部或者部分使用国有资金的项目，可以暂停项目执行或者暂停资金拨付。
建设单位将建设工程中的一项检测业务拆分委托不同检测单位的，由建设工程质量安全监督机构责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_942a65b11222_70 := inBand 1000000 3000000
theorem rule_942a65b11222_70 (fen : Nat) :
    check_942a65b11222_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_942a65b11222_70 999999, check_942a65b11222_70 1000000, check_942a65b11222_70 3000000, check_942a65b11222_70 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十一条　违反本条例第二十三条、第二十五条第一款和第三款、第二十七条规定，有下列情形之一的，由建设工程质量安全监督机构责令改正，处十万元以上三十万元以下罚款：
（一）勘察、设计单位未按工程建设强制性标准进行勘察、设计的；
（二）设计单位指定建筑材料、构配件和设备的生产厂、供应商的；
（三）施工图审查单位未按规定的审查内容进行审查或者出具虚假审查合格书的。
任一情形 · 「违反本条例第二十三条、第二十五条第一款和第三款、第二十七条规定，有下列情形之一的，由建设工程质量安全监督机构责令改正，处十万元以上三十万元以下罚款：」
-/
def check_942a65b11222_71 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_942a65b11222_71 (x1 x2 x3 : Bool) :
    check_942a65b11222_71 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_942a65b11222_71, and_assoc]
example : (check_942a65b11222_71 false false false, check_942a65b11222_71 false false true, check_942a65b11222_71 true false false) =
    (false, true, true) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十二条　违反本条例第二十五条第二款规定，采用新结构、新材料、新工艺的建设工程和特殊结构的建设工程，设计单位未在设计中提出保障工程质量和安全生产的措施建议的，由建设工程质量安全监督机构责令限期改正，处十万元以上三十万元以下的罚款；情节严重的，由省住房城乡建设行政主管部门责令停业整顿，降低资质等级，直至吊销资质证书；造成重大安全事故，构成犯罪的，对直接责任人员，依照刑法有关规定追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_942a65b11222_72 := inBand 10000000 30000000
theorem rule_942a65b11222_72 (fen : Nat) :
    check_942a65b11222_72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_942a65b11222_72 9999999, check_942a65b11222_72 10000000, check_942a65b11222_72 30000000, check_942a65b11222_72 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十五条　违反本条例第三十一条第一款和第三款、第三十七条规定，施工单位未按规定履行施工现场管理职责的，由建设工程质量安全监督机构责令限期改正，情节严重的停工整改；逾期未改正的，由省住房城乡建设行政主管部门责令停业整顿，并处五万元以上十万元以下罚款；造成重大安全事故，构成犯罪的，对直接责任人员依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_942a65b11222_75 := inBand 5000000 10000000
theorem rule_942a65b11222_75 (fen : Nat) :
    check_942a65b11222_75 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_942a65b11222_75 4999999, check_942a65b11222_75 5000000, check_942a65b11222_75 10000000, check_942a65b11222_75 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十七条　违反本条例第三十五条第二款规定，安全防护用具、机械设备、施工机具及配件在进入施工现场前未经查验或者查验不合格即投入使用的，由建设工程质量安全监督机构责令限期改正；逾期未改正的，由省住房城乡建设行政主管部门责令停业整顿，并处十万元以上三十万元以下的罚款；情节严重的，降低资质等级，直至吊销资质证书；造成重大安全事故，构成犯罪的，对直接责任人员，依照刑法有关规定追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_942a65b11222_77 := inBand 10000000 30000000
theorem rule_942a65b11222_77 (fen : Nat) :
    check_942a65b11222_77 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_942a65b11222_77 9999999, check_942a65b11222_77 10000000, check_942a65b11222_77 30000000, check_942a65b11222_77 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十九条　违反本条例第三十六条第一款规定，施工单位未对建筑材料、建筑构配件、设备和商品混凝土进行检验，或者未对涉及结构安全的试块、试件以及有关材料取样检测的，由建设工程质量安全监督机构责令改正，处十万元以上二十万元以下的罚款；情节严重的，由省住房城乡建设行政主管部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_942a65b11222_79 := inBand 10000000 20000000
theorem rule_942a65b11222_79 (fen : Nat) :
    check_942a65b11222_79 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_942a65b11222_79 9999999, check_942a65b11222_79 10000000, check_942a65b11222_79 20000000, check_942a65b11222_79 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十条　违反本条例第三十八条规定，施工单位未按规定编制安全技术措施、施工现场临时用电方案或者专项施工方案的，由建设工程质量安全监督机构责令限期改正；逾期未改正的，由省住房城乡建设行政主管部门责令停业整顿，并处十万元以上三十万元以下的罚款；情节严重的，降低资质等级，直至吊销资质证书；造成重大安全事故，构成犯罪的，对直接责任人员，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_942a65b11222_80 := inBand 10000000 30000000
theorem rule_942a65b11222_80 (fen : Nat) :
    check_942a65b11222_80 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_942a65b11222_80 9999999, check_942a65b11222_80 10000000, check_942a65b11222_80 30000000, check_942a65b11222_80 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十一条　违反本条例第四十二条规定有下列行为之一的，由建设工程质量安全监督机构责令限期改正，处五万元以上十万元以下的罚款；情节严重的，由省住房城乡建设行政主管部门责令停业整顿，降低资质等级，直至吊销资质证书；造成损失的，依法承担赔偿责任：
（一）未编制拆装方案、制定安全施工措施的；
（二）未由专业技术人员现场监督的；
（三）未出具自检合格证明或者出具虚假证明的；
（四）未向施工单位进行安全使用说明，办理移交手续的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_942a65b11222_81 := inBand 5000000 10000000
theorem rule_942a65b11222_81 (fen : Nat) :
    check_942a65b11222_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_942a65b11222_81 4999999, check_942a65b11222_81 5000000, check_942a65b11222_81 10000000, check_942a65b11222_81 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十二条　违反本条例第四十三条规定，建筑起重机械的产权单位、使用单位未按规定办理备案或者使用登记的，由建设工程质量安全监督机构责令改正，给予警告，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_942a65b11222_82 := inBand 500000 1000000
theorem rule_942a65b11222_82 (fen : Nat) :
    check_942a65b11222_82 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_942a65b11222_82 499999, check_942a65b11222_82 500000, check_942a65b11222_82 1000000, check_942a65b11222_82 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十三条　违反本条例第四十四条规定，工程监理单位违规承担建设工程监理业务的，由建设工程质量安全监督机构责令改正，处五万元以上十万元以下罚款；情节严重的，由省住房城乡建设行政主管部门降低资质等级或者吊销资质证书；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_942a65b11222_83 := inBand 5000000 10000000
theorem rule_942a65b11222_83 (fen : Nat) :
    check_942a65b11222_83 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_942a65b11222_83 4999999, check_942a65b11222_83 5000000, check_942a65b11222_83 10000000, check_942a65b11222_83 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十五条　违反本条例第四十七条规定，工程监理单位未按规定履行监理职责的，由建设工程质量安全监督机构责令限期改正；逾期未改正的，由省住房城乡建设行政主管部门责令停业整顿，并处十万元以上三十万元以下的罚款；情节严重的，降低资质等级，直至吊销资质证书；造成重大安全事故，构成犯罪的，对直接责任人员，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_942a65b11222_85 := inBand 10000000 30000000
theorem rule_942a65b11222_85 (fen : Nat) :
    check_942a65b11222_85 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_942a65b11222_85 9999999, check_942a65b11222_85 10000000, check_942a65b11222_85 30000000, check_942a65b11222_85 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十六条　违反本条例第四十九条、第五十条、第五十一条，工程质量检测单位违规检测的，由建设工程质量安全监督机构责令改正，处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_942a65b11222_86 := inBand 1000000 3000000
theorem rule_942a65b11222_86 (fen : Nat) :
    check_942a65b11222_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_942a65b11222_86 999999, check_942a65b11222_86 1000000, check_942a65b11222_86 3000000, check_942a65b11222_86 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十七条　违反本条例第五十二条规定，施工单位不向建设单位出具建设工程质量保修书，或者质量保修书中未明确建设工程的保修范围、保修期限和保修责任等的，由建设工程质量安全监督机构责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_942a65b11222_87 := inBand 1000000 3000000
theorem rule_942a65b11222_87 (fen : Nat) :
    check_942a65b11222_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_942a65b11222_87 999999, check_942a65b11222_87 1000000, check_942a65b11222_87 3000000, check_942a65b11222_87 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十八条　违反本条例第五十四条规定，施工单位不履行保修义务或者拖延履行保修义务的，由建设工程质量安全监督机构责令改正，处十万元以上二十万元以下的罚款。施工单位还应对在保修期内因工程质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_942a65b11222_88 := inBand 10000000 20000000
theorem rule_942a65b11222_88 (fen : Nat) :
    check_942a65b11222_88 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_942a65b11222_88 9999999, check_942a65b11222_88 10000000, check_942a65b11222_88 20000000, check_942a65b11222_88 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文
第四十条　有服兵役义务的公民拒绝、逃避兵役登记的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其参加兵役登记，并处以一千元以上一万元以下罚款。
应征公民拒绝、逃避征集服现役的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其履行兵役义务，并处以二千元以上二万元以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业组织工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bdb3d05b3392_40 := inBand 100000 1000000
theorem rule_bdb3d05b3392_40 (fen : Nat) :
    check_bdb3d05b3392_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bdb3d05b3392_40 99999, check_bdb3d05b3392_40 100000, check_bdb3d05b3392_40 1000000, check_bdb3d05b3392_40 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文
第四十一条　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队的，依法给予处分或者处罚。
有前款规定行为被军队除名、开除军籍，或者被依法追究刑事责任的，依照本条例第四十条第二款关于拒不改正的规定处罚；其中，被军队除名的，由县（市、区）人民政府并处以当地当年义务兵家庭优待金标准二倍以上五倍以下罚款。
明知是逃离部队的新兵而招录、聘用的，由县（市、区）人民政府责令改正，并处以二万元以上十万元以下罚款。
新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名、开除军籍或者被依法追究刑事责任的，由县（市、区）人民政府按照规定取消相关待遇。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_bdb3d05b3392_41 := inBand 2000000 10000000
theorem rule_bdb3d05b3392_41 (fen : Nat) :
    check_bdb3d05b3392_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bdb3d05b3392_41 1999999, check_bdb3d05b3392_41 2000000, check_bdb3d05b3392_41 10000000, check_bdb3d05b3392_41 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文
第四十七条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_bdb3d05b3392_47 := reached 20260801
theorem rule_bdb3d05b3392_47 (d : Nat) (h : check_bdb3d05b3392_47 d) (later : Nat) (le : d ≤ later) :
    check_bdb3d05b3392_47 later := reached_later h le
example : ¬ check_bdb3d05b3392_47 20260731 ∧ check_bdb3d05b3392_47 20260801 := by
  unfold check_bdb3d05b3392_47 reached
  decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第九条　申请律师执业，应当按照法律法规规定向设区的市司法行政部门提出申请并提交相关材料。
设区的市司法行政部门应当自受理之日起二十日内完成对申请材料的审查，并将审查意见和全部申请材料报送省司法行政部门。
省司法行政部门应当自收到报送材料之日起十日内予以审核，作出是否准予执业的决定。准予执业的，应当自决定之日起七日内向申请人颁发律师执业证书；不准予执业的，应当向申请人书面说明理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_90dd1051502b_9 := remaining .day 20
theorem rule_90dd1051502b_9 (used : Nat) :
    (∃ r : Int, check_90dd1051502b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_90dd1051502b_9 .day 19, check_90dd1051502b_9 .day 20, check_90dd1051502b_9 .day 21, check_90dd1051502b_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第十一条　有下列情形之一的，由省司法行政部门作出撤销准予执业的决定：
（一）申请人以欺诈、贿赂等不正当手段取得准予执业决定的；
（二）对不符合法定条件的申请人准予执业或者违反法定程序作出准予执业决定的。
任一情形 · 「有下列情形之一的，由省司法行政部门作出撤销准予执业的决定：」
-/
def check_90dd1051502b_11 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_90dd1051502b_11 (x1 x2 : Bool) :
    check_90dd1051502b_11 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_90dd1051502b_11]
example : (check_90dd1051502b_11 false false, check_90dd1051502b_11 false true, check_90dd1051502b_11 true false) =
    (false, true, true) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第十五条　申请设立律师事务所，应当按照法律法规规定向设区的市司法行政部门提出申请并提交相关材料。
设区的市司法行政部门应当自受理之日起二十日内完成对申请设立律师事务所材料的审查，并将审查意见和申请材料报送省司法行政部门。
省司法行政部门应当自收到报送材料之日起十日内予以审核，作出是否准予设立的决定。准予设立的，应当自决定之日起七日内向申请人颁发律师事务所执业许可证；不准予设立的，向申请人书面说明理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_90dd1051502b_15 := remaining .day 20
theorem rule_90dd1051502b_15 (used : Nat) :
    (∃ r : Int, check_90dd1051502b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_90dd1051502b_15 .day 19, check_90dd1051502b_15 .day 20, check_90dd1051502b_15 .day 21, check_90dd1051502b_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第十七条　律师事务所变更名称、负责人、章程、合伙协议的，应当经所在地设区的市司法行政部门审查后报省司法行政部门批准。
律师事务所变更住所、合伙人的，应当自变更之日起十五日内经所在地设区的市司法行政部门报省司法行政部门备案。
律师事务所跨县（市、区）变更住所，需要变更对其实施日常监督管理的司法行政部门的，应当在办理备案手续后，由其所在地设区的市司法行政部门将有关变更情况通知律师事务所迁入地的县（市、区）司法行政部门。
日数余量 · 「自变更之日起十五日内」
-/
def check_90dd1051502b_17 := remaining .day 15
theorem rule_90dd1051502b_17 (used : Nat) :
    (∃ r : Int, check_90dd1051502b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_90dd1051502b_17 .day 14, check_90dd1051502b_17 .day 15, check_90dd1051502b_17 .day 16, check_90dd1051502b_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第二十条　律师事务所自终止事由发生之日起，不得受理新的业务。
律师事务所终止的，应当向社会公告，并妥善处理受理的业务事项，依法清算债权债务。律师事务所应当在清算结束后十五日内向所在地设区的市司法行政部门提交终止的有关材料，由其出具审查意见后连同全部注销申请材料报省司法行政部门审核，办理注销手续。
日数余量 · 「十五日内」
-/
def check_90dd1051502b_20 := remaining .day 15
theorem rule_90dd1051502b_20 (used : Nat) :
    (∃ r : Int, check_90dd1051502b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_90dd1051502b_20 .day 14, check_90dd1051502b_20 .day 15, check_90dd1051502b_20 .day 16, check_90dd1051502b_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第四十五条　律师认为办案机关及其工作人员违反法律法规规定，侵犯律师执业权利的，可以向该办案机关或者其上一级机关投诉。
受理投诉的机关应当在受理后十日内进行审查，并将处理情况书面答复提出投诉的律师。情况属实的，应当予以纠正。
律师因依法执业受到侮辱、诽谤、威胁、报复、人身伤害的，有关机关应当立即制止并依法处理。
日数余量 · 「十日内」
-/
def check_90dd1051502b_45 := remaining .day 10
theorem rule_90dd1051502b_45 (used : Nat) :
    (∃ r : Int, check_90dd1051502b_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_90dd1051502b_45 .day 9, check_90dd1051502b_45 .day 10, check_90dd1051502b_45 .day 11, check_90dd1051502b_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第六十条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_90dd1051502b_60 := reached 20221101
theorem rule_90dd1051502b_60 (d : Nat) (h : check_90dd1051502b_60 d) (later : Nat) (le : d ≤ later) :
    check_90dd1051502b_60 later := reached_later h le
example : ¬ check_90dd1051502b_60 20221031 ∧ check_90dd1051502b_60 20221101 := by
  unfold check_90dd1051502b_60 reached
  decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第五十七条　生产、销售列入淘汰名录的产品、设备的，依照《中华人民共和国产品质量法》的规定处罚。
使用列入淘汰名录的技术、工艺、设备、材料的，由发展和改革行政主管部门责令停止使用，没收违法使用的设备、材料，并处五万元以上二十万元以下罚款；情节严重的，报请本级人民政府责令停业或者关闭。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3d8e0b707c23_57 := inBand 5000000 20000000
theorem rule_3d8e0b707c23_57 (fen : Nat) :
    check_3d8e0b707c23_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3d8e0b707c23_57 4999999, check_3d8e0b707c23_57 5000000, check_3d8e0b707c23_57 20000000, check_3d8e0b707c23_57 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第五十九条　违反本条例规定，矿山企业未达到经依法审查确定的开采回采率、采矿贫化率、选矿回收率、矿山水循环率和土地复垦率等指标的，由自然资源主管部门责令限期改正，并处五万元以上五十万元以下罚款；逾期不改正的，由采矿证许可机关依法吊销采矿许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3d8e0b707c23_59 := inBand 5000000 50000000
theorem rule_3d8e0b707c23_59 (fen : Nat) :
    check_3d8e0b707c23_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3d8e0b707c23_59 4999999, check_3d8e0b707c23_59 5000000, check_3d8e0b707c23_59 50000000, check_3d8e0b707c23_59 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第六十条　使用不符合国家规定的燃油发电机组或者燃油锅炉的，由发展和改革行政主管部门责令限期改正；逾期不改正的，责令拆除该燃油发电机组或者燃油锅炉，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3d8e0b707c23_60 := inBand 5000000 50000000
theorem rule_3d8e0b707c23_60 (fen : Nat) :
    check_3d8e0b707c23_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3d8e0b707c23_60 4999999, check_3d8e0b707c23_60 5000000, check_3d8e0b707c23_60 50000000, check_3d8e0b707c23_60 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第六十三条　违反本条例规定，在有条件使用中水的地区，使用自来水作为保洁、洗车、绿化和景观用水的，由供水行政主管部门责令改正，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_3d8e0b707c23_63 := inBand 300000 3000000
theorem rule_3d8e0b707c23_63 (fen : Nat) :
    check_3d8e0b707c23_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_3d8e0b707c23_63 299999, check_3d8e0b707c23_63 300000, check_3d8e0b707c23_63 3000000, check_3d8e0b707c23_63 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第六十四条　违反本条例规定，餐饮业经营者提供一次性筷子的，由市场监督管理部门责令限期改正，逾期不改正的，对餐饮企业处五百元以上二千元以下罚款；对餐饮个体经营者处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3d8e0b707c23_64 := inBand 50000 200000
theorem rule_3d8e0b707c23_64 (fen : Nat) :
    check_3d8e0b707c23_64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3d8e0b707c23_64 49999, check_3d8e0b707c23_64 50000, check_3d8e0b707c23_64 200000, check_3d8e0b707c23_64 200001) =
    (false, true, true, false) := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文
第二十条　志愿服务组织对符合招募条件的志愿者确定后，应当就志愿服务内容与志愿者、志愿服务对象协商一致。有下列情形之一的，应当签订书面志愿服务协议，明确各方的权利和义务：
（一）对人身安全、身心健康有较高风险的；
（二）连续三个月以上专职服务的；
（三）为应急救援、大型赛会、治安防范等提供志愿服务的；
（四）组织志愿者在省外、境外开展志愿服务活动的；
（五）境外人员参与志愿服务活动的。
任一情形 · 「有下列情形之一的，应当签订书面志愿服务协议，明确各方的权利和义务：」
-/
def check_9a8640773da2_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9a8640773da2_20 (x1 x2 x3 x4 x5 : Bool) :
    check_9a8640773da2_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9a8640773da2_20, and_assoc]
example : (check_9a8640773da2_20 false false false false false, check_9a8640773da2_20 false false false false true, check_9a8640773da2_20 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第十六条　销售或者转让放射性同位素、射线装置，应当在持有辐射安全许可证的单位之间进行。禁止向无辐射安全许可证或者超出许可证规定种类、范围的单位销售或者转让放射性同位素、射线装置。禁止在网络上销售放射性同位素和射线装置。
销售或者转让放射性同位素的，应当按照国家有关规定办理转让审批及备案手续。
销售或者转让射线装置的，购置或者转入单位应当在接收射线装置后二十日内，持相关资料向县级以上生态环境主管部门办理登记手续。
日数余量 · 「二十日内」
-/
def check_66410aa3f088_16 := remaining .day 20
theorem rule_66410aa3f088_16 (used : Nat) :
    (∃ r : Int, check_66410aa3f088_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_66410aa3f088_16 .day 19, check_66410aa3f088_16 .day 20, check_66410aa3f088_16 .day 21, check_66410aa3f088_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第十七条　跨省转移使用放射性同位素的单位，应当按照国家规定办理备案手续。
跨设区的市行政区转移使用放射性同位素和射线装置的单位，应当于活动实施前、结束后十日内，向转出地和转入地设区的市生态环境主管部门分别办理登记、注销手续。
转移使用放射性同位素和射线装置从事探伤、测井等作业的，在作业地应当具有符合国家相关标准规定的暂存场所或者设施。作业地生态环境主管部门应当对转入的放射源与射线装置进行现场监督管理。
日数余量 · 「十日内」
-/
def check_66410aa3f088_17 := remaining .day 10
theorem rule_66410aa3f088_17 (used : Nat) :
    (∃ r : Int, check_66410aa3f088_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_66410aa3f088_17 .day 9, check_66410aa3f088_17 .day 10, check_66410aa3f088_17 .day 11, check_66410aa3f088_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第三十九条　违反本条例第十六条第三款、第十七条第二款、第十八条规定的，未办理登记、注销或者备案手续的，由县级以上生态环境主管部门责令补办手续，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_66410aa3f088_39 := inBand 500000 2000000
theorem rule_66410aa3f088_39 (fen : Nat) :
    check_66410aa3f088_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_66410aa3f088_39 499999, check_66410aa3f088_39 500000, check_66410aa3f088_39 2000000, check_66410aa3f088_39 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第四十条　违反本条例第二十九条第二款、第三十四条第一款规定，未按规定报告的，由生态环境、卫生健康、应急管理或者其他主管部门按照职责处一万元以上五万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66410aa3f088_40 := inBand 1000000 5000000
theorem rule_66410aa3f088_40 (fen : Nat) :
    check_66410aa3f088_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66410aa3f088_40 999999, check_66410aa3f088_40 1000000, check_66410aa3f088_40 5000000, check_66410aa3f088_40 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第四十一条　违反本条例第二十二条规定，涉辐单位未实施退役的，由县级以上生态环境主管部门责令停止违法行为，限期改正，处五万元以上五十万元以下的罚款；逾期不改正的，由原发证机关指定有处理能力的单位代为处理或者实施退役，费用由涉辐单位承担。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_66410aa3f088_41 := inBand 5000000 50000000
theorem rule_66410aa3f088_41 (fen : Nat) :
    check_66410aa3f088_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_66410aa3f088_41 4999999, check_66410aa3f088_41 5000000, check_66410aa3f088_41 50000000, check_66410aa3f088_41 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文
第二十六条　违反本条例第二十条第一款规定，在禁止使用黏土实心砖的区域内，有下列情形之一的，由建设行政主管部门按照下列规定予以处罚：
（一）建设单位授意或者要求设计单位、施工单位使用黏土实心砖的，应予拆除；不能拆除的，按使用黏土实心砖量处以每立方米五十元罚款；
（二）设计单位在禁止使用黏土实心砖的建设项目中设计使用黏土实心砖的，处以十万元以上二十万元以下罚款；
（三）施工图审查单位违反禁止使用黏土实心砖的规定，审查通过施工图设计文件的，处以一万元以上三万元以下罚款；
（四）施工单位违反规定使用黏土实心砖进行施工的，应予拆除；不能拆除的，按使用黏土实心砖量处以每立方米五十元罚款；
（五）工程监理单位未根据禁止使用黏土实心砖规定实施监理的，处以十万元以上二十万元以下罚款。
违反本条例第二十条第二款规定的，由建设行政主管部门责令改正，对直接负责的主管人员和其他直接责任人员给予行政处分。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0dc05f45e9b9_26 := inBand 1000000 3000000
theorem rule_0dc05f45e9b9_26 (fen : Nat) :
    check_0dc05f45e9b9_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0dc05f45e9b9_26 999999, check_0dc05f45e9b9_26 1000000, check_0dc05f45e9b9_26 3000000, check_0dc05f45e9b9_26 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第三十七条　旅行社及其从业人员不得有下列行为：
（一）超越核定的经营范围从事旅游经营活动；
（二）出租、出借、转让或者变相转让旅行社业务经营许可证；
（三）未经游客同意转团并团；
（四）向旅游者提供虚假旅游信息、发布虚假广告、隐瞒真实情况或者提供质价不符的服务；
（五）诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目；
（六）向旅游者索取小费，向其他旅游经营者给予或者收受回扣；
（七）擅自变更旅游行程安排或者中止旅游服务，拒绝履行合同；
（八）从业人员私自承揽导游和领队业务；
（九）以低于成本的价格招徕、组织、接待旅游者；
（十）向旅游者介绍和提供含有损害国家利益、民族尊严，违反社会公德，以及民族、宗教歧视等内容的旅游项目；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「旅行社及其从业人员不得有下列行为：」
-/
def check_115f71d614de_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_115f71d614de_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_115f71d614de_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_115f71d614de_37, and_assoc]
example : (check_115f71d614de_37 false false false false false false false false false false false, check_115f71d614de_37 false false false false false false false false false false true, check_115f71d614de_37 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十条　县级以上人民政府应当指定或者设立统一的旅游投诉受理机构，公布投诉受理地点、电话、网络地址，受理来访或者通过电话、网络平台的投诉。
旅游投诉受理机构接到投诉，应当及时进行处理或者及时移交有关部门处理，并告知投诉者。旅游投诉受理机构移交有关部门处理的，受移交部门应当及时处理，不得再移交其他部门处理。受移交部门认为依法确属其他部门处理职责权限的，应当通过统一的旅游投诉受理机构移交，并跟踪负责投诉处理情况和答复投诉者。旅游投诉受理机构、受移交部门和其他有权处理部门之间不得相互推诿。
旅游投诉受理机构或者投诉受移交部门对事实清楚能够当场处理的投诉，应当当场处理；不能当场处理的，应当在三日内将有关处理情况告知投诉者。一般的投诉应当在七日内处理完毕，情况复杂的投诉应当在四十五日内处理完毕，并告知投诉者。确因其他特殊情况无法在上述期限内处理完毕的，经行政负责人批准，可以适当延长办理期限。法律、法规对处理期限另有规定的，从其规定。
日数余量 · 「三日内」
-/
def check_115f71d614de_70 := remaining .day 3
theorem rule_115f71d614de_70 (used : Nat) :
    (∃ r : Int, check_115f71d614de_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_115f71d614de_70 .day 2, check_115f71d614de_70 .day 3, check_115f71d614de_70 .day 4, check_115f71d614de_70 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十五条　违反本条例第十七条和第四十二条第一款规定，国家机关及其工作人员设置区域间旅游服务障碍的，由有关行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；其他单位和人员限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地合法旅游经营活动的，由县级以上旅游行政主管部门责令改正，对单位处五万元以上五十万元以下罚款，对个人处五千元以上五万元以下罚款；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_115f71d614de_75 := inBand 5000000 50000000
theorem rule_115f71d614de_75 (fen : Nat) :
    check_115f71d614de_75 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_115f71d614de_75 4999999, check_115f71d614de_75 5000000, check_115f71d614de_75 50000000, check_115f71d614de_75 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十六条　违反本条例第三十四条规定，擅自从事旅行社业务的，由县级以上旅游行政主管部门或者市场监督管理部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_115f71d614de_76 := inBand 1000000 10000000
theorem rule_115f71d614de_76 (fen : Nat) :
    check_115f71d614de_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_115f71d614de_76 999999, check_115f71d614de_76 1000000, check_115f71d614de_76 10000000, check_115f71d614de_76 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十七条　旅游经营者违反本条例第四十一条第二款规定，由县级以上旅游行政主管部门或者市场监督管理部门责令改正，未明码标价的，处五百元以上五千元以下罚款；使用欺骗性、误导性的语言、文字、图片、计量单位等方式，诱骗、强迫他人与其交易的，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处五万元以上五十万元以下罚款，对个体经营者，处一万元以上十万元以下罚款；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_115f71d614de_77 := inBand 50000 500000
theorem rule_115f71d614de_77 (fen : Nat) :
    check_115f71d614de_77 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_115f71d614de_77 49999, check_115f71d614de_77 50000, check_115f71d614de_77 500000, check_115f71d614de_77 500001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十九条　旅行社违反本条例第四十三条第一款规定，使用不符合规定的车辆、船舶承担旅游客运的，由旅游行政主管部门责令改正，处五千元以上五万元以下罚款；情节严重的责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_115f71d614de_79 := inBand 500000 5000000
theorem rule_115f71d614de_79 (fen : Nat) :
    check_115f71d614de_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_115f71d614de_79 499999, check_115f71d614de_79 500000, check_115f71d614de_79 5000000, check_115f71d614de_79 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第八十条　旅游景区经营者违反本条例第四十七条第一款规定，由县级以上旅游行政主管部门或者市场监督管理部门责令改正，未公开、明码标价的，处五百元以上五千元以下罚款；强行出售联票、套票的，没收违法所得，并处违法所得一倍以上五倍以下罚款，没有违法所得的，处一万元以上十万元以下罚款。
旅游景区经营者违反本条例第四十七条第二款规定的，由县级以上旅游行政主管部门或者价格部门责令改正，退还违法收取的费用，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_115f71d614de_80 := inBand 50000 500000
theorem rule_115f71d614de_80 (fen : Nat) :
    check_115f71d614de_80 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_115f71d614de_80 49999, check_115f71d614de_80 50000, check_115f71d614de_80 500000, check_115f71d614de_80 500001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第八十一条　乡村旅游经营者违反本条例第五十九条第二款规定的，由乡镇人民政府、街道办事处责令改正；拒不改正的，由县级以上旅游行政主管部门处二千元以上一万元以下罚款；情节严重造成严重后果的，由有关部门依法吊销其相关经营许可证。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_115f71d614de_81 := inBand 200000 1000000
theorem rule_115f71d614de_81 (fen : Nat) :
    check_115f71d614de_81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_115f71d614de_81 199999, check_115f71d614de_81 200000, check_115f71d614de_81 1000000, check_115f71d614de_81 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第八十二条　违反本条例第六十七条规定，组织开展健身探险旅游活动未依法备案的，由县级以上体育行政部门或者旅游行政主管部门责令停止违法活动，对组织者处五百元以上五千元以下罚款；情节严重造成严重后果的，处五千元以上二万元以下罚款；给参与者造成损害的，依法承担民事责任；明知组织者未依法备案参与健身探险旅游活动，造成严重后果的，对参与者可以处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_115f71d614de_82 := inBand 50000 500000
theorem rule_115f71d614de_82 (fen : Nat) :
    check_115f71d614de_82 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_115f71d614de_82 49999, check_115f71d614de_82 50000, check_115f71d614de_82 500000, check_115f71d614de_82 500001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第八十三条　各级人民政府和县级以上有关部门违反本条例规定，有下列行为之一的，由上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定执行旅游发展规划或者旅游专项规划，造成旅游资源和生态环境破坏的；
（二）不依法履行安全监管职责，造成重大旅游安全事故的；
（三）未指定或者设立统一的旅游投诉受理机构，或者未公布受理地点、电话、网络地址的；
（四）未按照规定时限受理和处理旅游投诉或者对投诉互相推诿不及时处理的；
（五）超越定价权限、范围或者违反法定程序，擅自提高景区门票和服务价格的；
（六）不依法履行旅游行政执法职责，不及时查处违法行为的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和县级以上有关部门违反本条例规定，有下列行为之一的，由上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_115f71d614de_83 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_115f71d614de_83 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_115f71d614de_83 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_115f71d614de_83, and_assoc]
example : (check_115f71d614de_83 false false false false false false false, check_115f71d614de_83 false false false false false false true, check_115f71d614de_83 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文
第二十三条　任何单位或者个人不得销售未按国家规定标注型号核准代码的无线电发射设备。
销售依法应当取得型号核准的无线电发射设备的，应当在开始销售之日起十个工作日内向省无线电主管部门或者其派出机构办理销售备案手续。
电子商务经营者销售依法取得型号核准的无线电发射设备的，鼓励其在产品信息页面的显著位置持续公示无线电发射设备型号核准代码；销售微功率短距离无线电发射设备的，鼓励其在产品信息页面的显著位置明确标注产品符合国家微功率短距离无线电发射设备目录和技术要求的具体类别和使用场景。
工作日数余量 · 「十个工作日内」
-/
def check_7b73e7fdc556_23 := remaining .workday 10
theorem rule_7b73e7fdc556_23 (used : Nat) :
    (∃ r : Int, check_7b73e7fdc556_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7b73e7fdc556_23 .workday 9, check_7b73e7fdc556_23 .workday 10, check_7b73e7fdc556_23 .workday 11, check_7b73e7fdc556_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文
第三十九条　违反本条例第二十七条第一款规定，对涉及人身安全的无线电频率产生有害干扰的，由省无线电主管部门或者其派出机构责令改正；拒不改正的，没收产生有害干扰的设备，吊销无线电台执照，并处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_7b73e7fdc556_39 := inBand 20000000 50000000
theorem rule_7b73e7fdc556_39 (fen : Nat) :
    check_7b73e7fdc556_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7b73e7fdc556_39 19999999, check_7b73e7fdc556_39 20000000, check_7b73e7fdc556_39 50000000, check_7b73e7fdc556_39 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文
第四十四条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_7b73e7fdc556_44 := reached 20260301
theorem rule_7b73e7fdc556_44 (d : Nat) (h : check_7b73e7fdc556_44 d) (later : Nat) (le : d ≤ later) :
    check_7b73e7fdc556_44 later := reached_later h le
example : ¬ check_7b73e7fdc556_44 20260228 ∧ check_7b73e7fdc556_44 20260301 := by
  unfold check_7b73e7fdc556_44 reached
  decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第二十九条　〔村委会成员暂缺〕经过两次投票选举，当选人数达到三人以上但仍不足应选名额时，不足名额可以暂缺。若主任暂缺，由得票多的副主任临时主持村民委员会工作；若主任、副主任都暂缺，由在选举中得票多的村民委员会委员临时主持村民委员会工作。所缺名额应当在两个月内按照本办法规定的程序进行选举。
当选人数不足三人的，应当在三十日内就不足名额另行选举。
日数余量 · 「三十日内」
-/
def check_9aa1d2537adf_29 := remaining .day 30
theorem rule_9aa1d2537adf_29 (used : Nat) :
    (∃ r : Int, check_9aa1d2537adf_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9aa1d2537adf_29 .day 29, check_9aa1d2537adf_29 .day 30, check_9aa1d2537adf_29 .day 31, check_9aa1d2537adf_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第三十二条　〔工作移交〕村民委员会应当在选举日将村民委员会印章移交乡镇村民委员会换届选举工作指导小组封存保管。新一届村民委员会产生当日，乡镇村民委员会换届选举工作指导小组将印章交付新一届村民委员会。
新一届村民委员会自产生之日起，原村民委员会成员应当在十日内完成办公设施、财务账目、债权债务、经营资产、资料档案等移交工作。移交工作由村民选举委员会主持，乡镇人民政府监督。
日数余量 · 「十日内」
-/
def check_9aa1d2537adf_32 := remaining .day 10
theorem rule_9aa1d2537adf_32 (used : Nat) :
    (∃ r : Int, check_9aa1d2537adf_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9aa1d2537adf_32 .day 9, check_9aa1d2537adf_32 .day 10, check_9aa1d2537adf_32 .day 11, check_9aa1d2537adf_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第三十三条　〔村民小组长推选〕新一届村民委员会产生后，应当在十五日内组织召开村民小组会议推选村民小组长。
推选村民小组长，由本村民小组有选举权的村民推荐候选人，本村民小组有选举权的村民过半数参加投票，候选人须获得参加投票的选民的过半数选票，始得当选。
日数余量 · 「十五日内」
-/
def check_9aa1d2537adf_33 := remaining .day 15
theorem rule_9aa1d2537adf_33 (used : Nat) :
    (∃ r : Int, check_9aa1d2537adf_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9aa1d2537adf_33 .day 14, check_9aa1d2537adf_33 .day 15, check_9aa1d2537adf_33 .day 16, check_9aa1d2537adf_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十条　违反本条例第十四条第三款规定，擅自向社会发布林业有害生物预警预报或者灾情信息的，由县级以上林业行政主管部门责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c71534bd0c83_50 := inBand 100000 500000
theorem rule_c71534bd0c83_50 (fen : Nat) :
    check_c71534bd0c83_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c71534bd0c83_50 99999, check_c71534bd0c83_50 100000, check_c71534bd0c83_50 500000, check_c71534bd0c83_50 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
