import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文
第五十一条　违反本条例规定，有下列行为之一的，由风景区管委会或者依法设立的综合执法机构按照下列规定予以处理：
（一）违反第三十三条第十项规定，个人在水体及其沿岸清洗车辆、洗刷器具和衣物的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（二）违反第三十七条规定，擅自从事经营活动的，依照国务院《无证无照经营查处办法》的有关规定予以处罚；
（三）违反第三十八条第一项、第二项规定，散发商业传单、围追兜售的，责令改正；拒不改正的，处二百元以上一千元以下罚款；
（四）违反第三十八条第三项规定，擅自搭棚、设摊、设点、扩面经营、出店经营的，责令改正；拒不改正的，处五百元以上五千元以下罚款；
（五）违反第四十条第二款规定，风景区内用于观光游览服务的车辆、船舶未按照指定的路线行驶或者未在规定的地点停放的，责令改正；拒不改正的，处二百元以上一千元以下罚款；
（六）违反第四十三条规定，在禁止露营、野炊、垂钓、游泳、轮滑、安装吊床、搭建帐篷的区域，从事相关活动的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（七）违反第四十六条规定，擅自停放、行驶电动自行车的，责令改正；拒不改正的，处警告或者五十元罚款。
违反第四十三条规定，在禁止遛犬的区域遛犬的，由公安机关责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a0478eb3c2077c := inBand 50000 500000
theorem rule_ff8081819ff541ea01a0478eb3c2077c (fen : Nat) :
    fine_ff8081819ff541ea01a0478eb3c2077c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0478eb3c2077c 49999, fine_ff8081819ff541ea01a0478eb3c2077c 50000, fine_ff8081819ff541ea01a0478eb3c2077c 500000, fine_ff8081819ff541ea01a0478eb3c2077c 500001) =
    (false, true, true, false) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第十八条　申请住房公积金贷款的职工，应当持本人身份证、户口、购房合同以及符合贷款条件的证明材料，向公积金管理中心提出申请。公积金管理中心应当自受理申请之日起十个工作日内作出准予贷款或者不准予贷款的决定，并通知申请人。不予批准的，应当说明理由。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff80808177e75f880178621986b30712 := remaining .workday 10
theorem rule_ff80808177e75f880178621986b30712 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178621986b30712 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808177e75f880178621986b30712 .workday 9, left_ff80808177e75f880178621986b30712 .workday 10, left_ff80808177e75f880178621986b30712 .workday 11, left_ff80808177e75f880178621986b30712 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文
第二十四条　  违反本条例，有下列情形之一，由市管理专利工作的部门予以处罚：
（一）违反本条例第十九条、第二十条规定，擅自发布专利信息或者从事专利服务业务的，没收违法所得，并处以违法所得一至二倍罚款，没有违法所得的，处以二千元以上二万元以下罚款；
（二）从事专利服务的机构违反本条例第二十一条规定的，没收违法所得，并处以违法所得一至二倍罚款，没有违法所得的，处以二千元以上三万元以下罚款。
违反本条例，有关法律、法规已有处罚规定的，从其规定。
罚款区间 · 「二千元以上三万元以下罚款」
-/
def fine_ff80808177e75f8801785e71ac6902cd := inBand 200000 3000000
theorem rule_ff80808177e75f8801785e71ac6902cd (fen : Nat) :
    fine_ff80808177e75f8801785e71ac6902cd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (fine_ff80808177e75f8801785e71ac6902cd 199999, fine_ff80808177e75f8801785e71ac6902cd 200000, fine_ff80808177e75f8801785e71ac6902cd 3000000, fine_ff80808177e75f8801785e71ac6902cd 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文
第四十二条　学校、学生的监护人自愿申请调解的，学校主管部门、其他有关部门或者人民调解委员会应当受理，并自受理之日起三十日内完成调解工作；必要时可适当延长期限，但最长不得超过六十日。法律、法规另有规定的，从其规定。
期限余量 · 「自受理之日起三十日内」
-/
def left_4028abcc6127779301612804992c4638 := remaining .day 30
theorem rule_4028abcc6127779301612804992c4638 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804992c4638 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612804992c4638 .day 29, left_4028abcc6127779301612804992c4638 .day 30, left_4028abcc6127779301612804992c4638 .day 31, left_4028abcc6127779301612804992c4638 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文
第二十四条　经营性人力资源服务机构开展人力资源供求信息收集发布、就业创业指导、人力资源管理咨询、人力资源测评、人力资源培训、人力资源服务外包等业务的，应当自开展业务之日起十五日内向住所地的区人力资源主管部门备案。
期限余量 · 「自开展业务之日起十五日内」
-/
def left_ff8081818f19d3bc018f93eb3f147161 := remaining .day 15
theorem rule_ff8081818f19d3bc018f93eb3f147161 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f93eb3f147161 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d3bc018f93eb3f147161 .day 14, left_ff8081818f19d3bc018f93eb3f147161 .day 15, left_ff8081818f19d3bc018f93eb3f147161 .day 16, left_ff8081818f19d3bc018f93eb3f147161 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文
第三十四条　代表在收到承办单位的书面答复后，应当填写《市人民代表大会代表建议办理情况征询意见反馈表》，并于十日内寄送市人民代表大会常务委员会代表工作机构。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161281256d952e8 := remaining .day 10
theorem rule_4028abcc612777930161281256d952e8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281256d952e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161281256d952e8 .day 9, left_4028abcc612777930161281256d952e8 .day 10, left_4028abcc612777930161281256d952e8 .day 11, left_4028abcc612777930161281256d952e8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第二十九条　房地产经纪机构应当自促成住房租赁合同订立之日起三十日内，通过房地产经纪服务平台办理住房租赁合同登记备案。办理住房租赁合同登记备案，不得提交虚假材料。
期限余量 · 「自促成住房租赁合同订立之日起三十日内」
-/
def left_ff80818190734f1d019095876f1f1ebf := remaining .day 30
theorem rule_ff80818190734f1d019095876f1f1ebf (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d019095876f1f1ebf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818190734f1d019095876f1f1ebf .day 29, left_ff80818190734f1d019095876f1f1ebf .day 30, left_ff80818190734f1d019095876f1f1ebf .day 31, left_ff80818190734f1d019095876f1f1ebf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第五十一条　建设单位应当就住宅项目配套建设的二次供水设施的技术设计方案征求所在区域供水单位的意见。供水单位应当自收到征求意见材料之日起十个工作日内提出审查意见。工程竣工后，须经供水单位和水行政、卫生健康主管部门参与验收。
未经验收或者验收不合格的，不得擅自将二次供水设施与公共供水管网连接使用。
期限余量 · 「自收到征求意见材料之日起十个工作日内」
-/
def left_ff8081817c26c8b2017c5ec67acc4e46 := remaining .workday 10
theorem rule_ff8081817c26c8b2017c5ec67acc4e46 (used : Nat) :
    (∃ r : Int, left_ff8081817c26c8b2017c5ec67acc4e46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817c26c8b2017c5ec67acc4e46 .workday 9, left_ff8081817c26c8b2017c5ec67acc4e46 .workday 10, left_ff8081817c26c8b2017c5ec67acc4e46 .workday 11, left_ff8081817c26c8b2017c5ec67acc4e46 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文
第三十条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由相关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181821b2dcc01822384657f2eb9 := inBand 2000000 10000000
theorem rule_ff808181821b2dcc01822384657f2eb9 (fen : Nat) :
    fine_ff808181821b2dcc01822384657f2eb9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181821b2dcc01822384657f2eb9 1999999, fine_ff808181821b2dcc01822384657f2eb9 2000000, fine_ff808181821b2dcc01822384657f2eb9 10000000, fine_ff808181821b2dcc01822384657f2eb9 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文
第三十五条　公共体育场馆、设施未依照本条例规定开放的，由体育主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分，或者对管理单位处二百元以上一千元以下罚款。企业、事业单位或者其他组织接受市、区人民政府的资助但不开放其所属体育场地设施的，由有关部门责令改正；拒不改正的，追回相应的资助资金。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181981cf0ec01982fffc181531a := inBand 20000 100000
theorem rule_ff808181981cf0ec01982fffc181531a (fen : Nat) :
    fine_ff808181981cf0ec01982fffc181531a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181981cf0ec01982fffc181531a 19999, fine_ff808181981cf0ec01982fffc181531a 20000, fine_ff808181981cf0ec01982fffc181531a 100000, fine_ff808181981cf0ec01982fffc181531a 100001) =
    (false, true, true, false) := by decide

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文
第十六条　违反本规定第六条和第七条第一款规定，不符合治安安全条件又不采取补救措施的，由公安机关责令停办，没收违法所得，并对主管人员或直接责任人处五百元以上二千元以下罚款。
违反本规定第五条第二款规定的，由公安机关责令限期改正；逾期不改正的，责令停业整顿一个月至三个月。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181821b2dcc0182236b2b51265e := inBand 50000 200000
theorem rule_ff808181821b2dcc0182236b2b51265e (fen : Nat) :
    fine_ff808181821b2dcc0182236b2b51265e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181821b2dcc0182236b2b51265e 49999, fine_ff808181821b2dcc0182236b2b51265e 50000, fine_ff808181821b2dcc0182236b2b51265e 200000, fine_ff808181821b2dcc0182236b2b51265e 200001) =
    (false, true, true, false) := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第二十三条　携带外地犬只进入本市的，所携犬只应当符合本条例有关规定，并持有狂犬病免疫证明；在本市逗留时间拟超过九十日的，应当自进入本市之日起十日内办理养犬登记。
期限余量 · 「自进入本市之日起十日内」
-/
def left_ff8081819a7c996b019ab8fe1750623d := remaining .day 10
theorem rule_ff8081819a7c996b019ab8fe1750623d (used : Nat) :
    (∃ r : Int, left_ff8081819a7c996b019ab8fe1750623d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819a7c996b019ab8fe1750623d .day 9, left_ff8081819a7c996b019ab8fe1750623d .day 10, left_ff8081819a7c996b019ab8fe1750623d .day 11, left_ff8081819a7c996b019ab8fe1750623d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第六十八条　对已备案的养老机构，民政主管部门应当自备案之日起二十个工作日内进行现场检查，并核实备案信息。对未备案的养老机构，民政主管部门应当自发现其提供服务或者收住老年人之日起二十个工作日内进行现场检查，并督促其及时备案。
民政主管部门应当每年对养老机构的服务安全和质量进行不少于一次的现场检查。
期限余量 · 「自发现其提供服务或者收住老年人之日起二十个工作日内」
-/
def left_ff80818197f7595f0198166da34e5c9b := remaining .workday 20
theorem rule_ff80818197f7595f0198166da34e5c9b (used : Nat) :
    (∃ r : Int, left_ff80818197f7595f0198166da34e5c9b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818197f7595f0198166da34e5c9b .workday 19, left_ff80818197f7595f0198166da34e5c9b .workday 20, left_ff80818197f7595f0198166da34e5c9b .workday 21, left_ff80818197f7595f0198166da34e5c9b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文
第八条　从事再生资源回收经营的企业和个体工商户（以下统称再生资源回收经营者）开展再生资源回收经营活动，应当符合市场主体登记条件，市场主体登记后，方可从事经营活动。从事生产性废旧金属回收的企业，市场监督管理部门应当在核发的营业执照中予以注明。
从事生产性废旧金属和非生产性废旧金属回收的再生资源回收经营者，应当自取得营业执照之日起十五日内向所在区公安机关备案。
期限余量 · 「自取得营业执照之日起十五日内」
-/
def left_ff808181821b1afc018223759d0823d2 := remaining .day 15
theorem rule_ff808181821b1afc018223759d0823d2 (used : Nat) :
    (∃ r : Int, left_ff808181821b1afc018223759d0823d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181821b1afc018223759d0823d2 .day 14, left_ff808181821b1afc018223759d0823d2 .day 15, left_ff808181821b1afc018223759d0823d2 .day 16, left_ff808181821b1afc018223759d0823d2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第十四条　从事农业机械维修服务，应当向区农业机械化主管部门申领相应等级的农业机械维修技术合格证书，并到工商行政管理部门办理工商注册登记手续。
农业机械化主管部门应当自受理申请之日起二十个工作日内完成申请事项审查工作，对符合国家规定条件的，予以发证；对不符合国家规定条件的，向申请人说明不予发证的理由。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_4028abcc612777930161286afdcc2981 := remaining .workday 20
theorem rule_4028abcc612777930161286afdcc2981 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286afdcc2981 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161286afdcc2981 .workday 19, left_4028abcc612777930161286afdcc2981 .workday 20, left_4028abcc612777930161286afdcc2981 .workday 21, left_4028abcc612777930161286afdcc2981 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第四十四条　对优秀历史建筑应当实施原址保护。任何单位或者个人不得擅自拆除、迁移优秀历史建筑。
因国家重点工程、重大市政基础设施建设或者面临严重损毁危险等情况，对优秀历史建筑无法实施原址保护，必须迁移或者拆除的，由所在地区人民政府提出方案，经市房屋主管部门会同市规划、文物主管部门审查，专家委员会评审后予以公示，报市人民政府批准。
经批准迁移或者拆除的优秀历史建筑，建设单位在实施迁移或者拆除前应当委托有资质的专业单位做好建筑的详细测绘、信息记录和档案资料保存工作，并自批准之日起三十个工作日内，将符合要求的优秀历史建筑测绘、图像等资料报送市房屋主管部门。
期限余量 · 「自批准之日起三十个工作日内」
-/
def left_4028abcc61277793016128087ce44a75 := remaining .workday 30
theorem rule_4028abcc61277793016128087ce44a75 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128087ce44a75 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc61277793016128087ce44a75 .workday 29, left_4028abcc61277793016128087ce44a75 .workday 30, left_4028abcc61277793016128087ce44a75 .workday 31, left_4028abcc61277793016128087ce44a75 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文
第二十四条　有下列行为之一的，由古树名木行政主管部门没收违法所得，并按照下列规定予以处罚：
（一）砍伐一级保护古树、名木的，按每株十万元以上三十万元以下的标准处以罚款；砍伐二级保护古树、名木的，按每株五万元以上二十万元以下的标准处以罚款；砍伐古树后续资源的，按每株三万元以上十万元以下的标准处以罚款；
（二）擅自移植古树和一级保护名木的，以砍伐论处；擅自移植二级保护名木或者古树后续资源的，按每株五千元以上五万元以下的标准处以罚款，造成树木死亡的，以砍伐论处；
（三）未经核实注销擅自处理死亡的古树、名木或者古树后续资源的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612866eb0b25af := inBand 100000 1000000
theorem rule_4028abcc6127779301612866eb0b25af (fen : Nat) :
    fine_4028abcc6127779301612866eb0b25af fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612866eb0b25af 99999, fine_4028abcc6127779301612866eb0b25af 100000, fine_4028abcc6127779301612866eb0b25af 1000000, fine_4028abcc6127779301612866eb0b25af 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第五十条　违反本条例第四十二条第二款规定，擅自设置、移动、涂改或者损毁地质遗迹保护标志的，由自然资源主管部门责令限期改正或者恢复原状；逾期不改正或者不恢复原状的，处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def fine_ff8081819ff54a6401a0478dcd023883 := inBand 30000 300000
theorem rule_ff8081819ff54a6401a0478dcd023883 (fen : Nat) :
    fine_ff8081819ff54a6401a0478dcd023883 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_ff8081819ff54a6401a0478dcd023883 29999, fine_ff8081819ff54a6401a0478dcd023883 30000, fine_ff8081819ff54a6401a0478dcd023883 300000, fine_ff8081819ff54a6401a0478dcd023883 300001) =
    (false, true, true, false) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第五十一条　在建设工程竣工验收前，建设单位或者个人应当向城乡规划主管部门申请进行规划条件核实。城乡规划主管部门应当自受理申请之日起十五日内发放规划条件核实证明或者不予通过的通知；不予通过的通知应当载明不予通过的理由。
建设单位确需分期办理规划条件核实的，应当符合分期办理的申报条件，并按照规定的程序报核发建设工程规划许可证的部门批准。
分期办理规划条件核实的具体办法，由市城乡规划主管部门另行制定。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff8080816eb1afb8016ebbdf2c3b2cf3 := remaining .day 15
theorem rule_ff8080816eb1afb8016ebbdf2c3b2cf3 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbdf2c3b2cf3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebbdf2c3b2cf3 .day 14, left_ff8080816eb1afb8016ebbdf2c3b2cf3 .day 15, left_ff8080816eb1afb8016ebbdf2c3b2cf3 .day 16, left_ff8080816eb1afb8016ebbdf2c3b2cf3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十条　申请或者投标从事线路经营的，必须向市城市公共客运交通管理机构提交以下资料：
（一）书面申请；
（二）经营方案。
市城市公共客运交通管理机构应当自受理申请之日起二十日内作出决定。对符合条件的，应当作出准予参加招标的书面决定；对不符合条件的，应当书面告知理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8080816eb1afb8016ebbcf2bda277a := remaining .day 20
theorem rule_ff8080816eb1afb8016ebbcf2bda277a (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbcf2bda277a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebbcf2bda277a .day 19, left_ff8080816eb1afb8016ebbcf2bda277a .day 20, left_ff8080816eb1afb8016ebbcf2bda277a .day 21, left_ff8080816eb1afb8016ebbcf2bda277a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文
第三十八条　有下列行为之一的，由城市管理执法部门责令停止违法行为，并予以处罚：
（一）新建的公园绿化用地面积未达到国家规定标准的，按差额标准面积处绿化补偿费二至三倍罚款；
（二）未经园林主管部门批准，在公园内举办大型活动的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a0478f141a0780 := inBand 500000 1000000
theorem rule_ff8081819ff541ea01a0478f141a0780 (fen : Nat) :
    fine_ff8081819ff541ea01a0478f141a0780 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0478f141a0780 499999, fine_ff8081819ff541ea01a0478f141a0780 500000, fine_ff8081819ff541ea01a0478f141a0780 1000000, fine_ff8081819ff541ea01a0478f141a0780 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文
第十三条　城市桥梁、隧道工程按照国家有关规定实行工程质量保修制度。
建设单位应当自城市桥梁、隧道交付使用之日起三十日内，书面通知城市管理执法部门。城市管理执法部门应当自收到书面通知之日起，依法履行该城市桥梁、隧道的路政管理职责。
期限余量 · 「自城市桥梁、隧道交付使用之日起三十日内」
-/
def left_ff808181981b4d9801982ffe728b655d := remaining .day 30
theorem rule_ff808181981b4d9801982ffe728b655d (used : Nat) :
    (∃ r : Int, left_ff808181981b4d9801982ffe728b655d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181981b4d9801982ffe728b655d .day 29, left_ff808181981b4d9801982ffe728b655d .day 30, left_ff808181981b4d9801982ffe728b655d .day 31, left_ff808181981b4d9801982ffe728b655d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第四十九条　市、区城市综合管理各部门应当建立举报投诉制度，向社会公布统一受理举报投诉的电话、信箱、电子邮箱，对收到的举报、投诉应当登记后及时核实处理，并自接到举报、投诉之日起七个工作日内将处理结果反馈举报、投诉人。
城市综合管理各部门对不属于本部门职责范围的举报、投诉事项，应当及时移送有权查处的部门处理，并将移送情况告知举报、投诉人。
举报、投诉事项涉及多个部门管理职责的，接到举报、投诉的部门应当在其职责范围内先予处置或者制止，并及时通知其他相关责任部门依法处理。
期限余量 · 「自接到举报、投诉之日起七个工作日内」
-/
def left_ff8081819ff54ab801a0478c62817937 := remaining .workday 7
theorem rule_ff8081819ff54ab801a0478c62817937 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0478c62817937 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819ff54ab801a0478c62817937 .workday 6, left_ff8081819ff54ab801a0478c62817937 .workday 7, left_ff8081819ff54ab801a0478c62817937 .workday 8, left_ff8081819ff54ab801a0478c62817937 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第五十四条　任何单位和个人有权劝阻或者向绿化、城市管理执法等部门举报违反本条例的行为。绿化、城市管理执法等部门应当公布举报电话，按照各自职责及时查处违法行为，并自接到举报之日起七日内反馈处理情况。对举报有功的人员，市、区人民政府应当给予奖励。
期限余量 · 「自接到举报之日起七日内」
-/
def left_ff8081819ff541ea01a0478e4d140779 := remaining .day 7
theorem rule_ff8081819ff541ea01a0478e4d140779 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0478e4d140779 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff541ea01a0478e4d140779 .day 6, left_ff8081819ff541ea01a0478e4d140779 .day 7, left_ff8081819ff541ea01a0478e4d140779 .day 8, left_ff8081819ff541ea01a0478e4d140779 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第十五条　因建筑施工等需要临时用水的，建设单位应当持施工设计图向节水监管机构申请用水计划，节水监管机构应当自受理申请之日起十日内作出决定。逾期未作出决定的，视为同意。
期限余量 · 「自受理申请之日起十日内」
-/
def left_ff8081819ff54ab801a0478e0a2479a5 := remaining .day 10
theorem rule_ff8081819ff54ab801a0478e0a2479a5 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0478e0a2479a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54ab801a0478e0a2479a5 .day 9, left_ff8081819ff54ab801a0478e0a2479a5 .day 10, left_ff8081819ff54ab801a0478e0a2479a5 .day 11, left_ff8081819ff54ab801a0478e0a2479a5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文
第十三条　基本生态控制线按照下列程序划定：
（一）市城乡规划主管部门组织编制基本生态控制线划定方案；
（二）划定方案应当征求市人民政府相关部门和各区人民政府意见，采取论证会、听证会或者其他方式征求专家和公众的意见，并向社会公示，公示时间不少于三十日；
（三）划定方案由市城乡规划主管部门根据有关意见修改完善后，经市规划委员会审议通过，报市人民政府批准；
（四）经批准的基本生态控制线，报市人民代表大会常务委员会备案，并自批准之日起十五日内，在本市主要新闻媒体和政府网站上公布。
期限余量 · 「自批准之日起十五日内」
-/
def left_4028abcc612777930161280a5c6e4bb4 := remaining .day 15
theorem rule_4028abcc612777930161280a5c6e4bb4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280a5c6e4bb4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280a5c6e4bb4 .day 14, left_4028abcc612777930161280a5c6e4bb4 .day 15, left_4028abcc612777930161280a5c6e4bb4 .day 16, left_4028abcc612777930161280a5c6e4bb4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第二十一条　宗教教职人员由宗教团体按照本宗教有关规定认定。宗教团体应当自认定教职人员之日起二十日内按照国家有关规定报人民政府宗教事务部门或者管委会备案。
经认定并备案的宗教教职人员可以依照本教规定的职责，主持宗教活动、举行宗教仪式、从事宗教典籍整理、进行宗教文化研究等活动。
期限余量 · 「自认定教职人员之日起二十日内」
-/
def left_4028abcc612777930161286af805297c := remaining .day 20
theorem rule_4028abcc612777930161286af805297c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286af805297c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161286af805297c .day 19, left_4028abcc612777930161286af805297c .day 20, left_4028abcc612777930161286af805297c .day 21, left_4028abcc612777930161286af805297c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文
第五十三条　违反本办法第二十七条第一款规定，未遵守限制商品过度包装的强制性标准的，由市场监督管理部门责令改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a0478cd57a7948 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0478cd57a7948 (fen : Nat) :
    fine_ff8081819ff54ab801a0478cd57a7948 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0478cd57a7948 1999999, fine_ff8081819ff54ab801a0478cd57a7948 2000000, fine_ff8081819ff54ab801a0478cd57a7948 10000000, fine_ff8081819ff54ab801a0478cd57a7948 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十八条　驾驶电动自行车、残疾人机动轮椅车、人力三轮车从事营运的，由公安交管部门扣留车辆，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181821b1afc0182236f8de42379 := inBand 100000 300000
theorem rule_ff808181821b1afc0182236f8de42379 (fen : Nat) :
    fine_ff808181821b1afc0182236f8de42379 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181821b1afc0182236f8de42379 99999, fine_ff808181821b1afc0182236f8de42379 100000, fine_ff808181821b1afc0182236f8de42379 300000, fine_ff808181821b1afc0182236f8de42379 300001) =
    (false, true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第四十七条　巡游车经营者、网约车平台公司及驾驶员有违反本条例规定的行为，在监督检查过程中被发现，或者被乘客投诉的，应当自接到通知之日起三日内接受调查；逾期不接受调查的，由交通运输主管部门在服务质量信誉考核中作出相应处理。
期限余量 · 「自接到通知之日起三日内」
-/
def left_ff808181981cf0ec01982fff3b1a5090 := remaining .day 3
theorem rule_ff808181981cf0ec01982fff3b1a5090 (used : Nat) :
    (∃ r : Int, left_ff808181981cf0ec01982fff3b1a5090 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181981cf0ec01982fff3b1a5090 .day 2, left_ff808181981cf0ec01982fff3b1a5090 .day 3, left_ff808181981cf0ec01982fff3b1a5090 .day 4, left_ff808181981cf0ec01982fff3b1a5090 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文
第三十二条　违反本条例，有下列情形之一的，由民族事务行政主管部门责令停止违法行为，并予以处罚：
（一）擅自转让、出租、买卖、借用清真专用标牌，经营非清真食品使用清真标牌的，收回专用标牌，并处以200元以上2000元以下罚款；
（二）对清真食品运输车辆、计量器具、储藏容器和加工、销售场地等未实行专用的，责令改正；情节严重的，处以1000元以上10000元以下罚款。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def fine_4028abcc6127779301612810460650a1 := inBand 100000 1000000
theorem rule_4028abcc6127779301612810460650a1 (fen : Nat) :
    fine_4028abcc6127779301612810460650a1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612810460650a1 99999, fine_4028abcc6127779301612810460650a1 100000, fine_4028abcc6127779301612810460650a1 1000000, fine_4028abcc6127779301612810460650a1 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第三十九条　被审计单位或者相关责任人员对工会经审会作出的审计决定不服的，自收到审计决定之日起六十日内，可以向出具审计决定的经审会的上一级经审会书面申请复审。收到复审申请的经审会自收到书面复审申请之日起六十日内，应当作出复审决定。复审期间执行原审计决定。
期限余量 · 「自收到书面复审申请之日起六十日内」
-/
def left_4028abcc6127779301612804f0f04699 := remaining .day 60
theorem rule_4028abcc6127779301612804f0f04699 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804f0f04699 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612804f0f04699 .day 59, left_4028abcc6127779301612804f0f04699 .day 60, left_4028abcc6127779301612804f0f04699 .day 61, left_4028abcc6127779301612804f0f04699 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文
第二十五条　工会应当监督企业对工伤人员的赔偿和补偿。
工会对本单位未在职工工伤事故发生之日或者职工被诊断鉴定为职业病之日起三十日内提出工伤认定申请的，工会可以代表职工直接向本单位所在地的劳动保障部门提出工伤认定申请，所需费用由该单位承担。劳动保障部门应当予以支持。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161280fb00b501e := remaining .day 30
theorem rule_4028abcc612777930161280fb00b501e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280fb00b501e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280fb00b501e .day 29, left_4028abcc612777930161280fb00b501e .day 30, left_4028abcc612777930161280fb00b501e .day 31, left_4028abcc612777930161280fb00b501e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第四十六条　环境卫生设施的管理和使用单位，应当加强对环境卫生设施的管理，定期进行保养、维修，保持环境卫生设施的整洁、完好。违反规定的，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819ff54ab801a0478c9fde7946 := inBand 100000 300000
theorem rule_ff8081819ff54ab801a0478c9fde7946 (fen : Nat) :
    fine_ff8081819ff54ab801a0478c9fde7946 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a0478c9fde7946 99999, fine_ff8081819ff54ab801a0478c9fde7946 100000, fine_ff8081819ff54ab801a0478c9fde7946 300000, fine_ff8081819ff54ab801a0478c9fde7946 300001) =
    (false, true, true, false) := by decide

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文
第四十八条　违反本条例第二十三条第四款规定，在河道内清洗机动车的，由生态环境主管部门责令停止违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f127601941bfd1dbb7ffa := inBand 5000 20000
theorem rule_ff808181927f127601941bfd1dbb7ffa (fen : Nat) :
    fine_ff808181927f127601941bfd1dbb7ffa fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f127601941bfd1dbb7ffa 4999, fine_ff808181927f127601941bfd1dbb7ffa 5000, fine_ff808181927f127601941bfd1dbb7ffa 20000, fine_ff808181927f127601941bfd1dbb7ffa 20001) =
    (false, true, true, false) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第五十四条　违反本条例第十七条、第二十条规定，既有建筑幕墙安全责任人未按照规定履行定期检查、维修或者安全性鉴定等义务的，由建设主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161280abda64bf2 := inBand 1000000 3000000
theorem rule_4028abcc612777930161280abda64bf2 (fen : Nat) :
    fine_4028abcc612777930161280abda64bf2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161280abda64bf2 999999, fine_4028abcc612777930161280abda64bf2 1000000, fine_4028abcc612777930161280abda64bf2 3000000, fine_4028abcc612777930161280abda64bf2 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文
第四十四条　托育服务组织终止托育服务，未提前告知婴幼儿父母或者其他监护人，未及时报告相关部门，造成危害后果的，由相关部门处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff80818191d62db00191e96a31df4e95 := inBand 500000 1000000
theorem rule_ff80818191d62db00191e96a31df4e95 (fen : Nat) :
    fine_ff80818191d62db00191e96a31df4e95 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818191d62db00191e96a31df4e95 499999, fine_ff80818191d62db00191e96a31df4e95 500000, fine_ff80818191d62db00191e96a31df4e95 1000000, fine_ff80818191d62db00191e96a31df4e95 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文
第三十条　自然人、法人和非法人组织对违反本条例的行为，有权向科学技术行政部门举报或者投诉。
科学技术行政部门应当自收到举报或者投诉之日起15日内将调查结果回复举报人或者投诉人；情况复杂的，时间可以延长至30日。依法由其他部门调查处理的，应当自收到举报或者投诉之日起5日内移送，并回告举报人或者投诉人。
期限余量 · 「自收到举报或者投诉之日起15日内」
-/
def left_ff808181821b2dcc0182236e6f8926a6 := remaining .day 15
theorem rule_ff808181821b2dcc0182236e6f8926a6 (used : Nat) :
    (∃ r : Int, left_ff808181821b2dcc0182236e6f8926a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181821b2dcc0182236e6f8926a6 .day 14, left_ff808181821b2dcc0182236e6f8926a6 .day 15, left_ff808181821b2dcc0182236e6f8926a6 .day 16, left_ff808181821b2dcc0182236e6f8926a6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第三十二条　违反本条例第十四条第一款规定的，依照《湖北省实施〈中华人民共和国未成年人保护法〉办法》的规定处罚。
烟草制品经营者违反本条例第十四条第二款规定的，由市场监督管理部门予以警告，并责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8080816f21a161016f2283f98a06e1 := inBand 200000 500000
theorem rule_ff8080816f21a161016f2283f98a06e1 (fen : Nat) :
    fine_ff8080816f21a161016f2283f98a06e1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8080816f21a161016f2283f98a06e1 199999, fine_ff8080816f21a161016f2283f98a06e1 200000, fine_ff8080816f21a161016f2283f98a06e1 500000, fine_ff8080816f21a161016f2283f98a06e1 500001) =
    (false, true, true, false) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第二十九条　物业服务企业违反本条例第十一条规定，拒不配合执法机关调查取证、执法的，由执法机关责令改正，造成严重后果的，可以并处二千元以上一万元以下罚款，并建议有关部门纳入物业服务企业和项目经理信用信息系统。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817c26c588017c5ebd8ad24aaf := inBand 200000 1000000
theorem rule_ff8081817c26c588017c5ebd8ad24aaf (fen : Nat) :
    fine_ff8081817c26c588017c5ebd8ad24aaf fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817c26c588017c5ebd8ad24aaf 199999, fine_ff8081817c26c588017c5ebd8ad24aaf 200000, fine_ff8081817c26c588017c5ebd8ad24aaf 1000000, fine_ff8081817c26c588017c5ebd8ad24aaf 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文
第十九条　被审计单位应当执行审计决定，需要有关部门协助执行的，有关部门应当予以协助。被审计单位或者协助执行的有关主管部门应当自审计决定生效之日起九十日内，将审计决定执行情况书面报告审计机关。
审计机关应当在自审计决定生效之日起的九十日内，检查审计决定的执行情况。
期限余量 · 「自审计决定生效之日起九十日内」
-/
def left_2c90e5bb65c68cfd0167af956eba24a5 := remaining .day 90
theorem rule_2c90e5bb65c68cfd0167af956eba24a5 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167af956eba24a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_2c90e5bb65c68cfd0167af956eba24a5 .day 89, left_2c90e5bb65c68cfd0167af956eba24a5 .day 90, left_2c90e5bb65c68cfd0167af956eba24a5 .day 91, left_2c90e5bb65c68cfd0167af956eba24a5 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文
第二十八条　对违反本办法规定从事文化经营活动的单位，除处罚单位外，还应对单位负责人、直接责任人和发包方负责人处以五十元以上二百元以下罚款，法律另有规定的，按该规定处罚，并由所在单位或上级主管部门、监察部门给予处分。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181821b262901822373bbf223d3 := inBand 5000 20000
theorem rule_ff808181821b262901822373bbf223d3 (fen : Nat) :
    fine_ff808181821b262901822373bbf223d3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181821b262901822373bbf223d3 4999, fine_ff808181821b262901822373bbf223d3 5000, fine_ff808181821b262901822373bbf223d3 20000, fine_ff808181821b262901822373bbf223d3 20001) =
    (false, true, true, false) := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文
第二十二条　违反本规定，有下列情形之一的，由文物行政主管部门或者管委会予以处理：
（一）违反第九条第（一）、（二）项规定，刻划、涂污或者损坏不可移动文物，或者在文物保护单位的保护范围内损毁或者擅自移动文物保护设施、文物保护单位标志，尚未构成治安处罚的，予以警告，并可处二百元以下罚款；
（二）违反第十条规定，在古文化遗址内实施本规定禁止的行为的，责令停止违法行为，尚未造成严重后果的，处五千元以上五万元以下罚款；造成严重后果的，处五万元以上二十万元以下罚款；后果特别严重的，处二十万元以上五十万元以下罚款；
（三）违反第十三条第三款规定，建设单位在规定区域内未办理考古调查、勘探手续或者发现文物未采取保护措施而进行工程建设的，责令停止施工，并限期办理考古调查、勘探手续或者采取保护措施；逾期不办理手续或者不采取保护措施，尚未造成严重后果的，处一万元以上五万元以下罚款；造成严重后果的，处五万元以上二十万元以下罚款；后果特别严重的，处二十万元以上五十万元以下罚款。
违反本规定第十七条规定，擅自或者不按照保护方案在文物保护单位保护范围内进行影视拍摄或者大型实景演艺活动的，由文物行政主管部门或者管委会收缴违法录制品或者违法所得，并可处五千元以上五万元以下罚款；其中，文物保护单位同时为宗教活动场所的，由宗教事务行政主管部门按照上述规定处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612867ce302685 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612867ce302685 (fen : Nat) :
    fine_4028abcc6127779301612867ce302685 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612867ce302685 999999, fine_4028abcc6127779301612867ce302685 1000000, fine_4028abcc6127779301612867ce302685 5000000, fine_4028abcc6127779301612867ce302685 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文
第五十三条　旅游主管部门和有关部门应当建立旅游投诉网络，在主要交通枢纽站点、旅游景区（点）、旅游饭店、旅游购物场所等公共场所公布旅游投诉途径。
旅游主管部门可以委托旅游质量监督管理机构或者其他符合法定条件的组织负责受理旅游服务质量投诉及旅游市场监管。
旅游主管部门或者旅游质量监督管理机构在接到投诉后，对属于本部门职责范围的，应当及时受理，并自收到投诉之日起五个工作日内答复投诉人；对属于其他部门职责范围的，应当在二个工作日内移交有关部门处理并告知投诉人；有关部门应当在接到投诉后按照相关规定处理后答复投诉人，并将处理结果反馈给旅游主管部门。
期限余量 · 「自收到投诉之日起五个工作日内」
-/
def left_4028abcc612777930161280a42834ba5 := remaining .workday 5
theorem rule_4028abcc612777930161280a42834ba5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280a42834ba5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161280a42834ba5 .workday 4, left_4028abcc612777930161280a42834ba5 .workday 5, left_4028abcc612777930161280a42834ba5 .workday 6, left_4028abcc612777930161280a42834ba5 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第六十六条　互联网上网服务营业场所经营单位违反本条 例第四十七条
第二款规定，接纳未成年人的，由文化部门依法责令改正，并可处五百元以上二千元以下罚款；拒不改正的，处二千元以上一万五千元以下罚款；情节严重的，责令停业整顿，直至吊销经营许可证。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_2c90e5bb61557842016156912bd4022e := inBand 50000 200000
theorem rule_2c90e5bb61557842016156912bd4022e (fen : Nat) :
    fine_2c90e5bb61557842016156912bd4022e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_2c90e5bb61557842016156912bd4022e 49999, fine_2c90e5bb61557842016156912bd4022e 50000, fine_2c90e5bb61557842016156912bd4022e 200000, fine_2c90e5bb61557842016156912bd4022e 200001) =
    (false, true, true, false) := by decide

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文
第十八条　单位发生刑事案件、治安灾害事故，隐瞒不报、弄虚作假的，由公安机关对单位治安保卫工作责任人和其他责任人处以警告或者通报批评，可以并处五百元以上五千元以下罚款；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181821b1afc0182236de6f52370 := inBand 50000 500000
theorem rule_ff808181821b1afc0182236de6f52370 (fen : Nat) :
    fine_ff808181821b1afc0182236de6f52370 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181821b1afc0182236de6f52370 49999, fine_ff808181821b1afc0182236de6f52370 50000, fine_ff808181821b1afc0182236de6f52370 500000, fine_ff808181821b1afc0182236de6f52370 500001) =
    (false, true, true, false) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第二十二条　机动车所有人或者使用人对检验机构的排放复检结果有异议的，可以在收到复检结果之日起十五个工作日内，向生态环境主管部门申请复核；生态环境主管部门应当自受理申请之日起十五个工作日内作出复核结论。
期限余量 · 「自受理申请之日起十五个工作日内」
-/
def left_ff8081819ff54ab801a0478c26177929 := remaining .workday 15
theorem rule_ff8081819ff54ab801a0478c26177929 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0478c26177929 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54ab801a0478c26177929 .workday 14, left_ff8081819ff54ab801a0478c26177929 .workday 15, left_ff8081819ff54ab801a0478c26177929 .workday 16, left_ff8081819ff54ab801a0478c26177929 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文
第三十六条　违反本条例规定，应当进行气候可行性论证的建设项目，项目建设单位未进行气候可行性论证且擅自开工建设的，由气象主管机构责令改正，给予警告，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181981cf0ec01982fff8f345317 := inBand 1000000 5000000
theorem rule_ff808181981cf0ec01982fff8f345317 (fen : Nat) :
    fine_ff808181981cf0ec01982fff8f345317 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181981cf0ec01982fff8f345317 999999, fine_ff808181981cf0ec01982fff8f345317 1000000, fine_ff808181981cf0ec01982fff8f345317 5000000, fine_ff808181981cf0ec01982fff8f345317 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第六条　本市籍船舶应当到公安机关申请办理船舶户籍登记，领取船舶户籍簿及船舶户牌，公安机关应当自收到申请之日起七日内审查完毕，符合条件的，发给船舶户籍簿及船舶户牌。
公安机关对本市籍船舶户牌实行年度检验。
本市籍船舶转让、报废，当事人应当在报经有关主管部门批准之日起十日内向公安机关备案。
非本市籍船舶(固定航班船舶除外)在本市停留二十四小时以上的，应当到公安机关办理登记手续。
期限余量 · 「自收到申请之日起七日内」
-/
def left_ff808181821b2629018223720ce823c5 := remaining .day 7
theorem rule_ff808181821b2629018223720ce823c5 (used : Nat) :
    (∃ r : Int, left_ff808181821b2629018223720ce823c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181821b2629018223720ce823c5 .day 6, left_ff808181821b2629018223720ce823c5 .day 7, left_ff808181821b2629018223720ce823c5 .day 8, left_ff808181821b2629018223720ce823c5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文
第二十七条　水土保持方案未经批准擅自动工的，由区级以上人民政府水行政部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181821b26290182237298e623c8 := inBand 5000000 50000000
theorem rule_ff808181821b26290182237298e623c8 (fen : Nat) :
    fine_ff808181821b26290182237298e623c8 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181821b26290182237298e623c8 4999999, fine_ff808181821b26290182237298e623c8 5000000, fine_ff808181821b26290182237298e623c8 50000000, fine_ff808181821b26290182237298e623c8 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第五十二条　违反本条例规定，有下列行为之一的，由水行政主管部门给予警告，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款：
（一）拒绝执行或者任意改变调蓄计划、调度计划的；
（二）擅自填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊的。
有前款第二项行为，拒不改正的，由水行政主管部门代为执行，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a0478d26080744 := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a0478d26080744 (fen : Nat) :
    fine_ff8081819ff541ea01a0478d26080744 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0478d26080744 999999, fine_ff8081819ff541ea01a0478d26080744 1000000, fine_ff8081819ff541ea01a0478d26080744 5000000, fine_ff8081819ff541ea01a0478d26080744 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文
第三十四条　违反本条例，冒用汉剧代表性传承人名义开展活动的，由文化主管部门责令限期改正；逾期不改正的，给予警告；以营利为目的开展活动的，没收违法所得，对单位处以二万元以上五万元以下罚款，对个人处以二千元以上一万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819dfcb526019e1b116ff51bf0 := inBand 2000000 5000000
theorem rule_ff8081819dfcb526019e1b116ff51bf0 (fen : Nat) :
    fine_ff8081819dfcb526019e1b116ff51bf0 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819dfcb526019e1b116ff51bf0 1999999, fine_ff8081819dfcb526019e1b116ff51bf0 2000000, fine_ff8081819dfcb526019e1b116ff51bf0 5000000, fine_ff8081819dfcb526019e1b116ff51bf0 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十四条　对通知辩护或者代理的案件，法律援助机构应当自收到通知辩护公函、通知代理公函之日起3日内，确定承办律师并函告公安机关、人民检察院、人民法院。
期限余量 · 「自收到通知辩护公函、通知代理公函之日起3日内」
-/
def left_ff80808177e75f88017862232d850811 := remaining .day 3
theorem rule_ff80808177e75f88017862232d850811 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017862232d850811 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808177e75f88017862232d850811 .day 2, left_ff80808177e75f88017862232d850811 .day 3, left_ff80808177e75f88017862232d850811 .day 4, left_ff80808177e75f88017862232d850811 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文
第三十五条　需要使用属于国家秘密的本市基础测绘成果的单位，应当向市测绘主管部门提出申请，并说明使用的目的和范围。市测绘主管部门应当自受理申请之日起三个工作日内作出是否准予提供使用的决定。准予提供使用的，应当书面告知测绘成果的秘密等级、保密要求以及相关知识产权保护要求，使用单位应当在批准的范围内使用测绘成果。不予提供使用的，应当书面告知，并说明理由。
需要提交的材料、申请书示范文本和办理程序，市测绘主管部门应当在办理场所和政府网站上予以公示。
期限余量 · 「自受理申请之日起三个工作日内」
-/
def left_ff808181821b1afc018223679d972326 := remaining .workday 3
theorem rule_ff808181821b1afc018223679d972326 (used : Nat) :
    (∃ r : Int, left_ff808181821b1afc018223679d972326 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181821b1afc018223679d972326 .workday 2, left_ff808181821b1afc018223679d972326 .workday 3, left_ff808181821b1afc018223679d972326 .workday 4, left_ff808181821b1afc018223679d972326 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文
第三十二条　违反本条例第十六条第二款的规定，在湖泊水域范围内使用汽油、柴油等污染水体的燃料的，由生态环境主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a0478d5bf03878 := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a0478d5bf03878 (fen : Nat) :
    fine_ff8081819ff54a6401a0478d5bf03878 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0478d5bf03878 199999, fine_ff8081819ff54a6401a0478d5bf03878 200000, fine_ff8081819ff54a6401a0478d5bf03878 1000000, fine_ff8081819ff54a6401a0478d5bf03878 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文
第八条　在禁止燃放烟花爆竹的区域或者时间内燃放烟花爆竹的，由公安机关处一百元以上五百元以下罚款。
携带、燃放的烟花爆竹不符合本市公布的品种和规格的，由公安机关予以没收。
违反规定运输烟花爆竹的，由公安机关依照国务院《烟花爆竹安全管理条例》的规定予以处理。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc612777930161286ab125293b := inBand 10000 50000
theorem rule_4028abcc612777930161286ab125293b (fen : Nat) :
    fine_4028abcc612777930161286ab125293b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161286ab125293b 9999, fine_4028abcc612777930161286ab125293b 10000, fine_4028abcc612777930161286ab125293b 50000, fine_4028abcc612777930161286ab125293b 50001) =
    (false, true, true, false) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第十一条　新（改、扩）建燃气工程开工前，建设单位应当依法向燃气主管部门申请燃气工程施工许可，并提供相应的资料和证明文件。燃气主管部门应当自受理之日起十个工作日内作出是否准予许可的书面决定。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_4028abcc6127779301612806a4ea485e := remaining .workday 10
theorem rule_4028abcc6127779301612806a4ea485e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612806a4ea485e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612806a4ea485e .workday 9, left_4028abcc6127779301612806a4ea485e .workday 10, left_4028abcc6127779301612806a4ea485e .workday 11, left_4028abcc6127779301612806a4ea485e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第十一条　已投入使用但尚未划分物业管理区域，人数占比百分之二十以上的业主申请划分的，区房屋主管部门应当自收到申请之日起三十日内，征求区规划主管部门、街道办事处、乡镇人民政府、居（村）民委员会以及相关业主意见，确定物业管理区域，并向全体业主公告。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081819a7c97b2019ab8f8b3204d61 := remaining .day 30
theorem rule_ff8081819a7c97b2019ab8f8b3204d61 (used : Nat) :
    (∃ r : Int, left_ff8081819a7c97b2019ab8f8b3204d61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819a7c97b2019ab8f8b3204d61 .day 29, left_ff8081819a7c97b2019ab8f8b3204d61 .day 30, left_ff8081819a7c97b2019ab8f8b3204d61 .day 31, left_ff8081819a7c97b2019ab8f8b3204d61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文
第十四条　违反本规定，工业企业在生产中使用含磷洗涤用品的，由环境保护部门予以警告，责令其停止使用，并处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb6155784201615685f4410217 := inBand 1000000 3000000
theorem rule_2c90e5bb6155784201615685f4410217 (fen : Nat) :
    fine_2c90e5bb6155784201615685f4410217 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb6155784201615685f4410217 999999, fine_2c90e5bb6155784201615685f4410217 1000000, fine_2c90e5bb6155784201615685f4410217 3000000, fine_2c90e5bb6155784201615685f4410217 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第四十一条　被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议，并再次吸食、注射毒品被决定强制隔离戒毒的，强制隔离戒毒不得提前解除。
社区康复人员自收到责令社区康复决定书之日起十五日内，无故未到户籍所在地或者现居住地街道办事处、乡（镇）人民政府签订社区康复协议的，属于拒绝接受社区康复。
社区康复人员在社区康复期间，有下列情形之一的，属于严重违反社区康复协议：
（一）逃避或者拒绝接受检测三次以上；
（二）擅自离开社区康复执行地所在区三次以上或者累计超过三十日的。
期限余量 · 「自收到责令社区康复决定书之日起十五日内」
-/
def left_2c90e5ba6a291d8f016b69c11ab6219a := remaining .day 15
theorem rule_2c90e5ba6a291d8f016b69c11ab6219a (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016b69c11ab6219a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6a291d8f016b69c11ab6219a .day 14, left_2c90e5ba6a291d8f016b69c11ab6219a .day 15, left_2c90e5ba6a291d8f016b69c11ab6219a .day 16, left_2c90e5ba6a291d8f016b69c11ab6219a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文
第四十七条　医疗机构违反本条例规定，有下列情形之一的，由卫生行政部门责令改正，并处三千元以上一万元以下罚款；造成精神障碍者人身损害、财产损失的，依法承担民事责任；构成犯罪的，依法追究相关责任人的刑事责任：
（一）不按照第二十七条规定进行精神障碍诊断或者诊断复核的；
（二）违反第四十一条规定，利用保护性约束措施惩罚精神障碍者，或者不按照操作规范采取保护性约束措施，或者不按照规定解除保护性约束措施的；
（三）违反第四十三条规定，擅自安排精神障碍者参与医学科研或接受新药、新治疗方式临床试用的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161286fed922e0c := inBand 300000 1000000
theorem rule_4028abcc612777930161286fed922e0c (fen : Nat) :
    fine_4028abcc612777930161286fed922e0c fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc612777930161286fed922e0c 299999, fine_4028abcc612777930161286fed922e0c 300000, fine_4028abcc612777930161286fed922e0c 1000000, fine_4028abcc612777930161286fed922e0c 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文
第十四条　农业行政主管部门可以依法对抽检不合格的蔬菜予以查封、扣押。
蔬菜生产单位、经营单位对抽检结果有异议的，可以自收到检测结果之日起五日内，向组织实施抽检的农业行政主管部门或者上级农业行政主管部门申请复检。
因抽检结果错误给被抽检人造成损失的，依法承担赔偿责任。
期限余量 · 「自收到检测结果之日起五日内」
-/
def left_ff80808177e75f88017862415bec09f6 := remaining .day 5
theorem rule_ff80808177e75f88017862415bec09f6 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017862415bec09f6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808177e75f88017862415bec09f6 .day 4, left_ff80808177e75f88017862415bec09f6 .day 5, left_ff80808177e75f88017862415bec09f6 .day 6, left_ff80808177e75f88017862415bec09f6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第十条　见义勇为社会组织应当自收到申请、举荐材料之日起五日内决定是否受理；材料不符合要求的，可以要求申请人、举荐人补齐；必要时可以组织有关部门调查核实，收集证明材料。见义勇为社会组织应当自决定受理之日起三日内提出意见报送同级平安建设主管机关。平安建设主管机关应当组织民政、公安、人力资源、社会保障、财政、教育、卫生健康等部门人员、见义勇为社会组织、群团组织人员和相关专业人员对见义勇为行为进行评审，对符合条件的，应当在三十日内作出拟确认的意见；情况复杂的，可以延长至六十日。
平安建设主管机关在见义勇为确认中发现拟确认的见义勇为人员可能符合烈士评定条件的，应当及时告知申请人、举荐人，并按规定将相关材料移交同级退役军人事务部门。
期限余量 · 「自决定受理之日起三日内」
-/
def left_ff808181981cf0ec01982fff174d5082 := remaining .day 3
theorem rule_ff808181981cf0ec01982fff174d5082 (used : Nat) :
    (∃ r : Int, left_ff808181981cf0ec01982fff174d5082 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181981cf0ec01982fff174d5082 .day 2, left_ff808181981cf0ec01982fff174d5082 .day 3, left_ff808181981cf0ec01982fff174d5082 .day 4, left_ff808181981cf0ec01982fff174d5082 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第四十二条　市交通运输主管部门和轨道交通运营单位应当建立投诉受理制度，受理乘客的投诉。
轨道交通运营单位应当自受理投诉之日起七个工作日内作出答复。乘客对答复有异议的，可以向市交通运输主管部门投诉，市交通运输主管部门应当自受理乘客投诉之日起十个工作日内作出答复。
期限余量 · 「自受理乘客投诉之日起十个工作日内」
-/
def left_ff808181981cf0ec01982ffee9b7507a := remaining .workday 10
theorem rule_ff808181981cf0ec01982ffee9b7507a (used : Nat) :
    (∃ r : Int, left_ff808181981cf0ec01982ffee9b7507a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181981cf0ec01982ffee9b7507a .workday 9, left_ff808181981cf0ec01982ffee9b7507a .workday 10, left_ff808181981cf0ec01982ffee9b7507a .workday 11, left_ff808181981cf0ec01982ffee9b7507a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文
第十九条　有下列行为之一的，由市卫生主管部门予以处罚：
（一）违反本条例第十三条第二款规定，未经市卫生主管部门批准，擅自利用捐献的遗体的，责令其停止违法行为，并处以五千元以上二万元以下罚款；
（二）利用单位违背捐献人或者登记人意愿利用遗体的，责令限期改正；逾期仍不改正，情节严重的，取消其遗体利用资格；
（三）利用单位买卖或者变相买卖捐献的遗体、遗体器官或者组织的，没收违法所得，处以交易额八倍以上十倍以下罚款，取消其遗体利用资格，并对其直接负责的主管人员和其他直接责任人员处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff808181821b1afc018223752d4e23cd := inBand 1000000 2000000
theorem rule_ff808181821b1afc018223752d4e23cd (fen : Nat) :
    fine_ff808181821b1afc018223752d4e23cd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181821b1afc018223752d4e23cd 999999, fine_ff808181821b1afc018223752d4e23cd 1000000, fine_ff808181821b1afc018223752d4e23cd 2000000, fine_ff808181821b1afc018223752d4e23cd 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文
第二十二条　违反本规定，有下列行为之一的，由市、区水行政主管部门予以处罚：
（一）因生产、生活需要使用起防洪作用的自然高地，不采取保护措施，影响防洪安全的，责令停止违法行为、恢复原状或者采取其他补救措施，可以处以一万元以上五万元以下罚款；
（二）违反规定堆放黄砂等物料的，责令限期清除，情节严重的，可以处以一万元以上三万元以下罚款；
（三）建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，建设单位未按照有关保护河道、堤防的技术规范进行施工的，责令限期改正，情节严重的，可以处以一万元以上五万元以下罚款；
（四）在防洪工程设施保护范围内进行爆破、挖塘、打井、钻探、采石、取土等危害防洪工程设施安全的活动，尚未造成危害后果的，责令停止违法行为，采取补救措施，可以处以一万元以上五万元以下罚款；
（五）未经同意，车辆通过与堤防道路相连的排水和引水涵闸，超过规定荷载损坏涵闸的，除负责赔偿外，处以一万元以上五万元以下罚款。
违反本规定的其他行为，依照《中华人民共和国防洪法》、《湖北省实施〈中华人民共和国防洪法〉办法》及有关法律、法规予以处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016eb60fab1935a2 := inBand 1000000 3000000
theorem rule_ff8080816eb1afb8016eb60fab1935a2 (fen : Nat) :
    fine_ff8080816eb1afb8016eb60fab1935a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb60fab1935a2 999999, fine_ff8080816eb1afb8016eb60fab1935a2 1000000, fine_ff8080816eb1afb8016eb60fab1935a2 3000000, fine_ff8080816eb1afb8016eb60fab1935a2 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文
第三十四条　违反本条例规定，冒用急救中心、急救站或者"120"专用呼叫号码的名称、标志的，由卫生主管部门责令改正，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161280ab3de4bed := inBand 1000000 3000000
theorem rule_4028abcc612777930161280ab3de4bed (fen : Nat) :
    fine_4028abcc612777930161280ab3de4bed fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161280ab3de4bed 999999, fine_4028abcc612777930161280ab3de4bed 1000000, fine_4028abcc612777930161280ab3de4bed 3000000, fine_4028abcc612777930161280ab3de4bed 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文
第三十八条　冒用非物质文化遗产代表性项目的代表性传承人或者保护单位的名义开展活动的，由文化主管部门责令限期改正；逾期不改正的，给予警告；以营利为目的开展活动的，对单位处以二万元以上五万元以下罚款，对个人处以二千元以上一万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161280a55644baf := inBand 2000000 5000000
theorem rule_4028abcc612777930161280a55644baf (fen : Nat) :
    fine_4028abcc612777930161280a55644baf fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161280a55644baf 1999999, fine_4028abcc612777930161280a55644baf 2000000, fine_4028abcc612777930161280a55644baf 5000000, fine_4028abcc612777930161280a55644baf 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第三十七条　市财政部门应当在市本级决算批准后二十日内批复市级各部门决算，并抄送财政经济委员会、预算工作委员会。
期限余量 · 「二十日内」
-/
def left_ff808181809e22720180a8118a4e5120 := remaining .day 20
theorem rule_ff808181809e22720180a8118a4e5120 (used : Nat) :
    (∃ r : Int, left_ff808181809e22720180a8118a4e5120 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181809e22720180a8118a4e5120 .day 19, left_ff808181809e22720180a8118a4e5120 .day 20, left_ff808181809e22720180a8118a4e5120 .day 21, left_ff808181809e22720180a8118a4e5120 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文
第九条　工商行政管理部门应当自核发工商营业执照之日起三十日内，将登记情况告知同级台湾事务办事机构。
期限余量 · 「自核发工商营业执照之日起三十日内」
-/
def left_4028abcc6127779301612804915c4630 := remaining .day 30
theorem rule_4028abcc6127779301612804915c4630 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804915c4630 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612804915c4630 .day 29, left_4028abcc6127779301612804915c4630 .day 30, left_4028abcc6127779301612804915c4630 .day 31, left_4028abcc6127779301612804915c4630 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
