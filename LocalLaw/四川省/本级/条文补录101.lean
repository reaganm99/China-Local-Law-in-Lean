import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文
第三十七条　省人民政府财政部门负责制定政府采购面向中小企业采购品目指导目录并及时更新。
依法进行政府采购的国家机关、事业单位、团体组织向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十，但中小企业无法提供的商品和服务除外。
比例下限 · 「不低于百分之六十」
-/
def check_34ba5e16deec_37 := fractionMin 60 100
theorem rule_34ba5e16deec_37 (total part : Nat) :
    check_34ba5e16deec_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_34ba5e16deec_37 100 59, check_34ba5e16deec_37 100 60, check_34ba5e16deec_37 100 61, check_34ba5e16deec_37 0 0, check_34ba5e16deec_37 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文
第七条　凡年满六周岁的儿童,其父母或者其他法定监护人应当送其入学接受并完成义务教育。
条件不具备的地区的儿童,可以推迟到七周岁入学。
适龄儿童、少年因身体状况需要延缓入学或者休学的,其父母或者其他法定监护人应当持二级以上医疗机构出具的检查证明向学校提出申请,由学校报县级人民政府教育行政部门批准。延缓入学或者休学的期限一般不得超过一年。期满后仍不能就学的,应当重新提出申请。
禁止学校以任何名义收取与入学挂钩的费用。
年满周岁 · 「年满六周岁」
-/
def check_605d6b3b40ef_7 := floorMet 6
theorem rule_605d6b3b40ef_7 (actual : Nat) : check_605d6b3b40ef_7 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_605d6b3b40ef_7 5, check_605d6b3b40ef_7 6, check_605d6b3b40ef_7 7) = (false, true, true) := by decide

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文
第五十九条　学校违反本实施办法,有下列情形之一的,由县级以上地方人民政府教育行政部门责令限期改正;逾期不改正的,对直接负责的主管人员和其他直接责任人员依法给予处分;有违法所得的,没收违法所得:
（一）拒绝接受应当在本校接受义务教育的适龄儿童、少年就学的;
（二）义务教育学校跨招生范围组织招生的;
（三）举行选拔考试或者测试,或者将各种竞赛成绩和各类考试证书等作为入学条件和编班依据的;
（四）未采取有效措施防止学生辍学和动员辍学学生复课的;
（五）擅自将公办学校校舍、场地和教育教学设施设备转让、出租或者改变用途的;
（六）责令学生停课、转学、退学的;
（七）违反规定收取费用的;
（八）组织学生参加商业性演出、庆典等活动的;
（九）向教师下达升学指标或者规定考试成绩提高幅度,或者将学生学科考试成绩、升学情况作为评价、考核教师和学生的主要标准的;
（十）未按照课程设置规定开齐课程、开足课时的;
（十一）未按规定保证学生在校期间每天不少于一小时的体育锻炼和参加社会实践活动时间每学年少于十日和二十日的;
（十二）占用节假日和休息时间组织学生上课或者集体补课,组织学生参加学科竞赛的;
（十三）强制或者变相强制学生参加社会课业补习班或者订购、使用教学辅导资料及报刊杂志的;
（十四）未按照规定履行校园安全管理责任的。
数量下限 · 「不少于一小时」
-/
def check_605d6b3b40ef_59 := floorMet 1
theorem rule_605d6b3b40ef_59 (actual : Nat) : check_605d6b3b40ef_59 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_605d6b3b40ef_59 0, check_605d6b3b40ef_59 1, check_605d6b3b40ef_59 2) = (false, true, true) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文
第五十四条　选民或者选举单位有权依法罢免自己选出的代表。罢免代表职务应当遵守以下规定：
（一）县级以上的地方各级人民代表大会会议期间，主席团或者十分之一以上代表联名，可以提出对由该级选出的上一级人民代表大会代表的罢免案。在人民代表大会闭会期间，县级以上的地方各级人民代表大会常务委员会主任会议或者常务委员会五分之一以上组成人员联名，可以向常务委员会提出对由该级人民代表大会选出的上一级人民代表大会代表的罢免案；
（二）对由选民直接选出的代表，选民有权依法向县级人民代表大会常务委员会提出罢免案；
（三）罢免案应当写明罢免的对象和理由，并提供有关材料；
（四）被提出罢免的代表有权出席罢免该代表的会议提出申辩意见，或者书面提出申辩意见；
（五）罢免案采用无记名投票的方式表决；
（六）罢免由县级以上的地方各级人民代表大会选出的代表，须经该级人民代表大会全体代表的过半数通过；在人民代表大会闭会期间，须经该级人民代表大会常务委员会全体组成人员的过半数通过。罢免的决议，须报送上一级人民代表大会常务委员会备案、公告；
（七）罢免由选民直接选出的代表，经县级人民代表大会常务委员会对被罢免代表的问题核实后，提交原选区选民决定罢免。罢免须经原选区全体选民的过半数通过。
比例下限 · 「十分之一以上」
-/
def check_2b47bed82cb9_54 := fractionMin 1 10
theorem rule_2b47bed82cb9_54 (total part : Nat) :
    check_2b47bed82cb9_54 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_2b47bed82cb9_54 10 0, check_2b47bed82cb9_54 10 1, check_2b47bed82cb9_54 10 2, check_2b47bed82cb9_54 0 0, check_2b47bed82cb9_54 10 11) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第四条　中华人民共和国年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_9dd5f7b353fc_4 := floorMet 18
theorem rule_9dd5f7b353fc_4 (actual : Nat) : check_9dd5f7b353fc_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_9dd5f7b353fc_4 17, check_9dd5f7b353fc_4 18, check_9dd5f7b353fc_4 19) = (false, true, true) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第十四条　地方各级人民代表大会的代表名额，按照下列规定确定：
（一）省人民代表大会代表总名额不超过一千名；
（二）设区的市、自治州的代表名额基数为二百四十名，每二万五千人可以增加一名代表；人口超过一千万的，代表总名额不得超过六百五十名；
（三）县级人民代表大会代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；
（四）乡级人民代表大会代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的地方各级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为地方各级人民代表大会的代表总名额。
自治州、聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不超过一千名」
-/
def check_9dd5f7b353fc_14 := ceilingMet 1000
theorem rule_9dd5f7b353fc_14 (actual : Nat) : check_9dd5f7b353fc_14 actual = true ↔ actual - 1000 = 0 :=
  ceiling_excess 1000 actual
example : (check_9dd5f7b353fc_14 999, check_9dd5f7b353fc_14 1000, check_9dd5f7b353fc_14 1001) = (true, true, false) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第三十五条　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提代表候选人的人数符合本实施办法第三十三条规定的差额比例，直接进行投票选举。如果所提代表候选人的人数超过本实施办法第三十三条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据本实施办法确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
预选办法可以由本级人民代表大会主席团决定。
数量下限 · 「不得少于两天」
-/
def check_9dd5f7b353fc_35 := floorMet 2
theorem rule_9dd5f7b353fc_35 (actual : Nat) : check_9dd5f7b353fc_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9dd5f7b353fc_35 1, check_9dd5f7b353fc_35 2, check_9dd5f7b353fc_35 3) = (false, true, true) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第四十四条　选民如果在选举期间外出或者因其他特殊情况，不能参加投票的，经选举委员会或者选区选举工作领导小组同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_9dd5f7b353fc_44 := ceilingMet 3
theorem rule_9dd5f7b353fc_44 (actual : Nat) : check_9dd5f7b353fc_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9dd5f7b353fc_44 2, check_9dd5f7b353fc_44 3, check_9dd5f7b353fc_44 4) = (true, true, false) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第九条　农村土地承包方案应当由发包方依法组织拟定，并在本农村集体经济组织范围内公示，公示期不得少于十五日。对于因村民居住分散或者人户分离等原因无法集中公示的，发包方应当采取其他方式告知，保障有关人员的知情权。
承包方案应当依法经本农村集体经济组织成员大会全体成员三分之二以上同意。
农村集体经济组织成员大会讨论决定农村土地承包相关事项时，成员无法在现场参加会议的，可以通过即时通讯工具在线参加会议，或者书面委托本农村集体经济组织同一户内具有完全民事行为能力的其他家庭成员代为参加会议。
数量下限 · 「不得少于十五日」
-/
def check_80fe59cdfa5f_9 := floorMet 15
theorem rule_80fe59cdfa5f_9 (actual : Nat) : check_80fe59cdfa5f_9 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80fe59cdfa5f_9 14, check_80fe59cdfa5f_9 15, check_80fe59cdfa5f_9 16) = (false, true, true) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第十九条　调整承包地应当按照下列程序进行：
（一）发包方依据本实施办法第十七条、第十八条的规定对符合条件的农户范围、调整顺序、调整面积、地块位置等事项进行确认并拟订调整方案；
（二）公示调整方案，且公示期不得少于十五日；
（三）调整方案经本农村集体经济组织成员大会全体成员三分之二以上同意；
（四）调整方案通过之日起二十个工作日内，发包方应当将调整方案报乡镇人民政府和县（市、区）人民政府农业农村或者林业和草原主管部门批准；
（五）乡镇人民政府应当于二十个工作日内完成调整方案的审批，并报县（市、区）人民政府农业农村或者林业和草原主管部门；县（市、区）人民政府农业农村或者林业和草原主管部门应当于二十个工作日内完成调整方案的审批。乡镇人民政府、县（市、区）人民政府农业农村或者林业和草原主管部门对违反法律、法规规定的调整方案，应当及时通知发包方予以更正，并重新申请批准；
（六）发包方组织实施经批准后的调整方案；
（七）发包方与承包方签订或者变更承包合同。
数量下限 · 「不得少于十五日」
-/
def check_80fe59cdfa5f_19 := floorMet 15
theorem rule_80fe59cdfa5f_19 (actual : Nat) : check_80fe59cdfa5f_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80fe59cdfa5f_19 14, check_80fe59cdfa5f_19 15, check_80fe59cdfa5f_19 16) = (false, true, true) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第二十一条　承包方因年龄、身体、就业等原因无法耕种的，县（市、区）、乡镇人民政府和发包方应当引导、支持承包方通过农业生产托管、土地经营权依法流转、代耕等方式进行耕种。
承包方暂时不耕种又不愿意托管或者流转土地经营权的，应当委托他人代耕。超过一年不耕种且不委托他人代耕，经发包方书面催告后仍未恢复耕种的，发包方可以组织代耕。组织代耕前，发包方应当书面告知承包方，并在本集体经济组织公告，公告期不得少于十五日。
代耕期间，代耕者按照与发包方的约定享有代耕收益，同时履行承包方应当履行的法定义务。承包方要求恢复该土地经营的，应当提前通知发包方，发包方应当在当季作物收获后将土地交还承包方。
数量下限 · 「不得少于十五日」
-/
def check_80fe59cdfa5f_21 := floorMet 15
theorem rule_80fe59cdfa5f_21 (actual : Nat) : check_80fe59cdfa5f_21 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80fe59cdfa5f_21 14, check_80fe59cdfa5f_21 15, check_80fe59cdfa5f_21 16) = (false, true, true) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第二十七条　以其他方式承包农村土地的，发包方应当制定具体的承包方案。
承包方案应当包括下列内容：承包土地的名称、坐落、面积、用途、承包方式、承包主体范围、承包期限、双方权利义务、违约责任、承包费支付方式等。采取公开协商方式承包的，承包方案还应当包括承包底价。承包方案应当在本农村集体经济组织范围内公示，公示期不得少于十五日。
由本农村集体经济组织以外的单位或者个人承包的，应当依法经本农村集体经济组织成员大会全体成员三分之二以上同意，并报乡镇人民政府批准。
数量下限 · 「不得少于十五日」
-/
def check_80fe59cdfa5f_27 := floorMet 15
theorem rule_80fe59cdfa5f_27 (actual : Nat) : check_80fe59cdfa5f_27 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80fe59cdfa5f_27 14, check_80fe59cdfa5f_27 15, check_80fe59cdfa5f_27 16) = (false, true, true) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第二十八条　以招标、拍卖方式承包农村土地的，承包费通过公开竞标、竞价确定。以公开协商方式承包农村土地的，承包费由发包方与承包方共同议定。承包费纳入本农村集体经济组织收入，按规定统一管理。
招标、拍卖、公开协商等结果应当在本农村集体经济组织范围内公示，公示期不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_80fe59cdfa5f_28 := floorMet 15
theorem rule_80fe59cdfa5f_28 (actual : Nat) : check_80fe59cdfa5f_28 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80fe59cdfa5f_28 14, check_80fe59cdfa5f_28 15, check_80fe59cdfa5f_28 16) = (false, true, true) := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文
第三十六条　遗（丢）弃本实施办法第十五条所列动物或者动物产品的,由动物卫生监督机构责令无害化处理,所需处理费用由违法行为人承担,可处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_971ca9ff90e5_36 := ceilingMet 300000
theorem rule_971ca9ff90e5_36 (actual : Nat) : check_971ca9ff90e5_36 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_971ca9ff90e5_36 299999, check_971ca9ff90e5_36 300000, check_971ca9ff90e5_36 300001) = (true, true, false) := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第二十二条　共享汽车、汽车租赁经营者，应当具备完善的客户身份实名查验、登记制度，对身份不明或者拒绝查验有效身份证件的，不得提供服务。
网络预约出租车经营者、服务提供者应当配合交通运输主管部门和公安机关对网络预约出租车驾驶员进行背景核查、资格认定和安全监管工作。
共享汽车、汽车租赁经营者、网络预约出租车经营者、服务提供者的网络服务平台的数据库应当接入主管部门监管平台，相关信息的保存期限不少于二十四个月。
数量下限 · 「不少于二十四个月」
-/
def check_2734ba00ba2a_22 := floorMet 24
theorem rule_2734ba00ba2a_22 (actual : Nat) : check_2734ba00ba2a_22 actual = true ↔ 24 - actual = 0 :=
  floor_gap 24 actual
example : (check_2734ba00ba2a_22 23, check_2734ba00ba2a_22 24, check_2734ba00ba2a_22 25) = (false, true, true) := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第二十六条　铁路、公路、水上、航空的货运和邮政、快递等物流运营单位应当实行安全查验制度，履行下列职责：
（一）按照相关规定配备安全检查员和符合国家标准或者行业标准的安全检查设备；
（二）在业务操作场所建立视频图像监控和存储系统，收寄区域视频保存期限不少于九十日；
（三）对客户身份和运输、寄递物品等进行查验并登记，登记信息的保存期限不少于十二个月；
（四）对运输、寄递物品进行安全检查或者开封验视，对可疑物品或者客户拒绝查验的物品，不得运输、寄递；对运输、寄递中存在依法应当没收、销毁或者可能涉及违法犯罪的物品，应当立即向公安机关和有关部门报告并配合调查处理。
数量下限 · 「不少于九十日」
-/
def check_2734ba00ba2a_26 := floorMet 90
theorem rule_2734ba00ba2a_26 (actual : Nat) : check_2734ba00ba2a_26 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_2734ba00ba2a_26 89, check_2734ba00ba2a_26 90, check_2734ba00ba2a_26 91) = (false, true, true) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第七十九条　常务委员会会议对组织特定问题调查委员会的提议进行审议后，主任会议根据常务委员会组成人员的意见，提出关于组织特定问题调查委员会的决定草案以及调查委员会的组成人员名单，提请常务委员会会议表决。
表决采用无记名投票方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c8f68368cb0a_79 := moreThanHalf
theorem rule_c8f68368cb0a_79 (total yes : Nat) :
    check_c8f68368cb0a_79 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c8f68368cb0a_79 6 3, check_c8f68368cb0a_79 6 4, check_c8f68368cb0a_79 5 3, check_c8f68368cb0a_79 5 6, check_c8f68368cb0a_79 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第八十九条　常务委员会会议审议撤职案时，有关机关的负责人应当到会听取审议情况，回答询问或者作补充说明。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见；或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c8f68368cb0a_89 := moreThanHalf
theorem rule_c8f68368cb0a_89 (total yes : Nat) :
    check_c8f68368cb0a_89 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c8f68368cb0a_89 6 3, check_c8f68368cb0a_89 6 4, check_c8f68368cb0a_89 5 3, check_c8f68368cb0a_89 5 6, check_c8f68368cb0a_89 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第三十三条　因公共利益需要依法对农民集体所有土地实施征收的，市（州）、县（市、区）人民政府应当发布征收土地预公告。征收土地预公告内容包括征收范围、征收目的、开展土地现状调查的安排等。
征收土地预公告应当采用多种有利于社会公众知晓的方式，在政府门户网站和拟征收土地所在的乡镇、村、村民小组范围内发布，预公告时间不少于十个工作日。
自征收土地预公告发布之日起，任何单位和个人不得在拟征地范围内抢栽抢建；对违反规定抢栽抢建部分，不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_151546df6503_33 := floorMet 10
theorem rule_151546df6503_33 (actual : Nat) : check_151546df6503_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_151546df6503_33 9, check_151546df6503_33 10, check_151546df6503_33 11) = (false, true, true) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第三十五条　市（州）、县（市、区）人民政府应当依据社会稳定风险评估结果，综合土地现状调查情况，组织自然资源、财政、农业农村、林草、人力资源和社会保障等部门拟定征地补偿安置方案。方案内容应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式和社会保障等内容。
征地补偿安置方案拟定后，市（州）、县（市、区）人民政府应当在政府门户网站和拟征收土地所在的乡镇、村、村民小组范围内公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见，公告时间不少于三十日。公告应当载明办理补偿登记的方式、期限，异议反馈的渠道、期限等事项。
数量下限 · 「不少于三十日」
-/
def check_151546df6503_35 := floorMet 30
theorem rule_151546df6503_35 (actual : Nat) : check_151546df6503_35 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_151546df6503_35 29, check_151546df6503_35 30, check_151546df6503_35 31) = (false, true, true) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第三十六条　拟征收土地的所有权人、使用权人应当在征地补偿安置方案公告规定期限内，持不动产权属证明材料办理补偿登记。拟征收土地的所有权人、使用权人未在规定期限内办理补偿登记的，相关信息按照土地现状调查确认结果确定。
超过二分之一的被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定，市（州）、县（市、区）人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改征地补偿安置方案。
征地补偿安置方案修改后，市（州）、县（市、区）人民政府应当按照原途径予以公告，时间不少于十日。
数量下限 · 「不少于十日」
-/
def check_151546df6503_36 := floorMet 10
theorem rule_151546df6503_36 (actual : Nat) : check_151546df6503_36 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_151546df6503_36 9, check_151546df6503_36 10, check_151546df6503_36 11) = (false, true, true) := by decide

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文
第九条　居民委员会决定问题时，采取少数服从多数的原则，由全体成员的过半数通过方能有效。
过半数 · 「过半数」
-/
def check_28a1b24ab163_9 := moreThanHalf
theorem rule_28a1b24ab163_9 (total yes : Nat) :
    check_28a1b24ab163_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_28a1b24ab163_9 6 3, check_28a1b24ab163_9 6 4, check_28a1b24ab163_9 5 3, check_28a1b24ab163_9 5 6, check_28a1b24ab163_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文
第二十二条　任何单位在录用职工时，除国家规定的不适合妇女的特殊工种和岗位外，不得以性别为由拒绝录用、聘用妇女或者对妇女提高录用、聘用标准。禁止任何单位和个人招收、雇
（聘）用未满十六周岁的女性未成年人务工、经商。
未满周岁 · 「未满十六周岁」
-/
def check_b7a8eaecd83d_22 := younger 16
theorem rule_b7a8eaecd83d_22 (actual : Nat) : check_b7a8eaecd83d_22 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_b7a8eaecd83d_22 15, check_b7a8eaecd83d_22 16, check_b7a8eaecd83d_22 17) = (true, false, false) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文
第十四条　工会主席、副主席和经费审查委员会主任、副主任，依照《中国工会章程》民主选举产生。
工会主席、副主席和经费审查委员会主任、副主任在任期内一般不得调动其工作，确需变动的，必须征得本级工会委员会和上一级工会同意。罢免工会主席、副主席和经费审查委员会主任、副主任必须召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免；经会员大会或者会员代表大会通过后，必须报经上级工会同意。
工会主席、副主席和经费审查委员会主任、副主任缺额时，应当及时补选，空缺时间一般不得超过三个月。
企业、事业单位工会主席按本单位副职配置。
工会主席、副主席在任期内享有国家规定的政治、经济待遇。
数量上限 · 「不得超过三个月」
-/
def check_77dc3832dd4d_14 := ceilingMet 3
theorem rule_77dc3832dd4d_14 (actual : Nat) : check_77dc3832dd4d_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_77dc3832dd4d_14 2, check_77dc3832dd4d_14 3, check_77dc3832dd4d_14 4) = (true, true, false) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文
第三十二条　违反本实施办法第十五条第二款规定，擅自移动、损毁标识的，由文物所在单位要求其恢复原状、赔偿损失；公安机关给予警告，可以并处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_3c5f79f45f1b_32 := ceilingMet 20000
theorem rule_3c5f79f45f1b_32 (actual : Nat) : check_3c5f79f45f1b_32 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_3c5f79f45f1b_32 19999, check_3c5f79f45f1b_32 20000, check_3c5f79f45f1b_32 20001) = (true, true, false) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第十条　村民委员会会议由主任召集，主任因故不能参加会议的，可以委托副主任或者其他成员召集，村务监督机构成员应当列席村民委员会会议。村民委员会讨论决定事项，应当经村民委员会组成人员过半数同意。
过半数 · 「过半数」
-/
def check_e485c6895669_10 := moreThanHalf
theorem rule_e485c6895669_10 (total yes : Nat) :
    check_e485c6895669_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e485c6895669_10 6 3, check_e485c6895669_10 6 4, check_e485c6895669_10 5 3, check_e485c6895669_10 5 6, check_e485c6895669_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第十二条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集，每半年举行一次。因特殊情况需要或有十分之一以上有选举权的村民或有三分之一以上的村民代表提议，应当召集村民会议。召开村民会议，应当有本村十八周岁以上村民的过半数，或者有本村三分之二以上的户的代表参加；村民会议所作决定，应当经到会人员的过半数通过。召开村民会议时，可以邀请驻本村的企业、事业单位和群众组织派代表列席会议。
比例下限 · 「十分之一以上」
-/
def check_e485c6895669_12 := fractionMin 1 10
theorem rule_e485c6895669_12 (total part : Nat) :
    check_e485c6895669_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_e485c6895669_12 10 0, check_e485c6895669_12 10 1, check_e485c6895669_12 10 2, check_e485c6895669_12 0 0, check_e485c6895669_12 10 11) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第十六条　村民代表会议由村民委员会召集，应当每三个月召开一次，并于召开前三日向村民代表公告。遇有救灾应急等特殊情况或有五分之一以上村民代表提议，应当召开村民代表会议。
村务监督机构成员、村民小组组长和居住在本村的各级人大代表以及与讨论事项有关的驻村单位代表列席村民代表会议。
召开村民代表会议必须有三分之二以上的组成人员参加，所作决定，应当经到会人员的过半数同意。村民代表会议的决定不得与村民会议的决定、决议相抵触。
过半数 · 「过半数」
-/
def check_e485c6895669_16 := moreThanHalf
theorem rule_e485c6895669_16 (total yes : Nat) :
    check_e485c6895669_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e485c6895669_16 6 3, check_e485c6895669_16 6 4, check_e485c6895669_16 5 3, check_e485c6895669_16 5 6, check_e485c6895669_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第十八条　村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人，总数由村民委员会确定，但是不得少于二十人，村民代表名单应予公示。
村民代表由原推选的户或者村民小组负责更换，其他任何组织和个人不得指定、委派或者更换村民代表。
村民代表的任期与村民委员会任期相同，可连选连任。上一届的村民代表在新一届村民代表产生后，其职务自行终止。
数量下限 · 「不得少于二十人」
-/
def check_e485c6895669_18 := floorMet 20
theorem rule_e485c6895669_18 (actual : Nat) : check_e485c6895669_18 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e485c6895669_18 19, check_e485c6895669_18 20, check_e485c6895669_18 21) = (false, true, true) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第二十一条　村民小组召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_e485c6895669_21 := moreThanHalf
theorem rule_e485c6895669_21 (total yes : Nat) :
    check_e485c6895669_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e485c6895669_21 6 3, check_e485c6895669_21 6 4, check_e485c6895669_21 5 3, check_e485c6895669_21 5 6, check_e485c6895669_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文
第三十八条　违反本实施办法第三十一条规定，生产建设单位或者水土保持监测机构从事水土保持监测活动违反国家有关技术标准、规范和规程，提供虚假监测结论的，由所在地县级以上地方人民政府水行政主管部门责令改正，给予警告，有违法所得的，可处以违法所得三倍以下且不超过三万元的罚款，没有违法所得的，可处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_6442fbee8fb4_38 := ceilingMet 1000000
theorem rule_6442fbee8fb4_38 (actual : Nat) : check_6442fbee8fb4_38 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6442fbee8fb4_38 999999, check_6442fbee8fb4_38 1000000, check_6442fbee8fb4_38 1000001) = (true, true, false) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第二十六条　天然水域的禁渔期，为每年的3月l日至6月30日。甘孜州、阿坝州、凉山州、雅安市渔业行政主管部门可以根据本地气候、水温等情况适当调整禁渔期，但每年不得少于4个月。
县级以上渔业行政主管部门可以在鱼类重要的产卵场、越冬场、索饵场、洄游通道，规定禁渔区或划段实行常年禁渔区，并设置禁渔标志。
在禁渔期和禁渔区内，禁止捕捞作业、游钓和水禽放养，禁止扎巢取卵、挖沙采石，禁止销售、收购在禁渔期和禁渔区内捕捞的渔获物。
数量下限 · 「不得少于4个月」
-/
def check_9fa4ccb2e777_26 := floorMet 4
theorem rule_9fa4ccb2e777_26 (actual : Nat) : check_9fa4ccb2e777_26 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_9fa4ccb2e777_26 3, check_9fa4ccb2e777_26 4, check_9fa4ccb2e777_26 5) = (false, true, true) := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文
第二十九条　违反本办法第二十条规定，未取得矿井建设安全资格证的单位从事矿山井下工程施工活动的，由县级以上劳动行政部门责令停止施工，没收违法所得，可并处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_c96271d04ce1_29 := ceilingMet 5000000
theorem rule_c96271d04ce1_29 (actual : Nat) : check_c96271d04ce1_29 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c96271d04ce1_29 4999999, check_c96271d04ce1_29 5000000, check_c96271d04ce1_29 5000001) = (true, true, false) := by decide

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文
第十七条　因生产经营需要临时占用草原的，应当经县级人民政府林业草原主管部门审核同意。临时占用者应当向草原承包方进行补偿。
临时占用草原的期限不得超过二年，并不得在临时占用的草原上修建永久性建筑物、构筑物；占用期满，用地单位必须恢复草原植被并及时退还。
数量上限 · 「不得超过二年」
-/
def check_ab01a316147c_17 := ceilingMet 2
theorem rule_ab01a316147c_17 (actual : Nat) : check_ab01a316147c_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ab01a316147c_17 1, check_ab01a316147c_17 2, check_ab01a316147c_17 3) = (true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第二十七条　道路交通信号应当按照国家相关规定设置，便于准确与快速识别。
道路交通安全设施主管部门根据通行需要增设、调换、更新限制性或者禁止性道路交通信号的，应当提前五日向社会公告。
设有交通信号灯的交叉路口应当同时安装信号灯计时装置。
提前量 · 「提前五日」
-/
def check_89eb25c392be_27 := leadDifference 5
theorem rule_89eb25c392be_27 (actual : Nat) : check_89eb25c392be_27 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_89eb25c392be_27 4, check_89eb25c392be_27 5, check_89eb25c392be_27 6) = (-1, 0, 1) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第三十六条　机动车驾驶人连续驾驶4小时的，必须停车休息。
长途客运汽车驾驶人24小时内累计驾驶时间不超过8小时；日间连续驾驶4小时、夜间连续驾驶2小时的，必须停车休息，休息时间不少于20分钟。
数量上限 · 「不超过8小时」
-/
def check_89eb25c392be_36 := ceilingMet 8
theorem rule_89eb25c392be_36 (actual : Nat) : check_89eb25c392be_36 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_89eb25c392be_36 7, check_89eb25c392be_36 8, check_89eb25c392be_36 9) = (true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第四十二条　乘车人应当遵守下列规定：
（一）乘坐公路、公交客运车辆，在站点或者指定地点依次候车，车停稳后先下后上，不得在站外强行要求停车；
（二）按规定使用安全带；机动车前排不得乘坐未满十二周岁的未成年人，后排搭载学龄前儿童的，按规定使用专用座椅；
（三）不得违反规定搭乘人力货运三轮车、摩托车和自行车、电动自行车；残疾人机动轮椅车可以搭乘一名陪护人员；
（四）依法搭乘载货汽车时不得在货载车厢内站立或者坐于车厢栏板。
未满周岁 · 「未满十二周岁」
-/
def check_89eb25c392be_42 := younger 12
theorem rule_89eb25c392be_42 (actual : Nat) : check_89eb25c392be_42 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_89eb25c392be_42 11, check_89eb25c392be_42 12, check_89eb25c392be_42 13) = (true, false, false) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文
第四十一条　违反本实施办法第二十八条第一款、第二款规定，无合法来源证明或者专用标识的，由县级以上地方人民政府野生动物保护主管部门和市场监督管理部门按照职责分工没收野生动物，并处野生动物价值二倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_03e2e02345c9_41 := scaledBand 2 10
theorem rule_03e2e02345c9_41 (base paid : Nat) :
    check_03e2e02345c9_41 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_03e2e02345c9_41 101 201, check_03e2e02345c9_41 101 202, check_03e2e02345c9_41 101 1010, check_03e2e02345c9_41 101 1011, check_03e2e02345c9_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文
第二十三条　违反本实施办法第二十条规定，不按照治理方案进行治理的，由县级以上地方人民政府林业草原主管部门责令停止违法行为，限期改正，可并处相当于治理方案确定的治理费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5b0557a60770_23 := scaledBand 1 3
theorem rule_5b0557a60770_23 (base paid : Nat) :
    check_5b0557a60770_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5b0557a60770_23 101 100, check_5b0557a60770_23 101 101, check_5b0557a60770_23 101 303, check_5b0557a60770_23 101 304, check_5b0557a60770_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第十五条　被授予专利权的企业事业单位和其他组织对职务发明创造的发明人或者设计人的奖励及报酬，单位与其有约定的，从其约定;没有约定的，按照下列规定执行:
（一）专利实施取得经济效益后，应当在专利权有效期内，每年从实施该发明专利或者实用新型专利的营业利润中提取不低于百分之五或者从实施该外观设计专利的营业利润中提取不低于千分之五的比例，作为报酬支付给发明人或者设计人;
（二）许可他人实施专利的，应当在取得专利许可使用费后三个月内从专利许可使用费中提取不低于百分之二十的比例，作为报酬支付给发明人或者设计人;
（三）专利权转让的，应当在取得专利权转让费后三个月内从专利权转让费中提取不低于百分之二十的比例，作为报酬支付给发明人或者设计人;
（四）因维权获得专利损失赔偿金的，应当在取得赔偿金后三个月内从专利损失赔偿金中提取不低于百分之二十的比例，作为报酬支付给发明人或者设计人;
（五）采用股份形式以专利技术入股实施转化的，发明人、设计人可以获得不低于该专利技术入股时作价金额百分之二十的股份或者报酬。
奖励和报酬可以采取定额方式或者其他形式一次性给付，标准应当不低于国家有关规定。
国有企业对专利的奖励和报酬在工资总额基数之外单列。
比例下限 · 「不低于百分之五」
-/
def check_f1f6318e690d_15 := fractionMin 5 100
theorem rule_f1f6318e690d_15 (total part : Nat) :
    check_f1f6318e690d_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_f1f6318e690d_15 100 4, check_f1f6318e690d_15 100 5, check_f1f6318e690d_15 100 6, check_f1f6318e690d_15 0 0, check_f1f6318e690d_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第五十条　在专利执法过程中，有关当事人拒不提供或者隐瞒、转移、销毁与案件有关的合同、帐册、图纸资料的，或者擅自启封、转移、处理被查封、扣押物品的，由管理专利工作的部门对其处以1000元以上3万元以下或者违法所得1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_f1f6318e690d_50 := scaledBand 1 3
theorem rule_f1f6318e690d_50 (base paid : Nat) :
    check_f1f6318e690d_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f1f6318e690d_50 101 100, check_f1f6318e690d_50 101 101, check_f1f6318e690d_50 101 303, check_f1f6318e690d_50 101 304, check_f1f6318e690d_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文
第九条　中医医疗机构的中医药人员占医药人员总数的比例不低于百分之六十，主要提供中医药服务。
社区卫生服务中心、乡镇卫生院、社区卫生服务站以及有条件的村卫生室应当合理配备中医药专业技术人员，并运用和推广中医药适宜技术。
比例下限 · 「不低于百分之六十」
-/
def check_269e820c5cf3_9 := fractionMin 60 100
theorem rule_269e820c5cf3_9 (total part : Nat) :
    check_269e820c5cf3_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_269e820c5cf3_9 100 59, check_269e820c5cf3_9 100 60, check_269e820c5cf3_9 100 61, check_269e820c5cf3_9 0 0, check_269e820c5cf3_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文
第三条　乡、民族乡、镇人民代表大会主席团由每届人民代表大会第一次会议在本级代表中选举产生，本届内可以不再重新选举。主席团成员变动的，可以依法补选。
乡、民族乡、镇人民代表大会主席团由五人至十一人组成，人口特别多的乡、民族乡、镇不超过十三人。
乡、民族乡、镇人民代表大会主席团成员不得担任国家行政机关的职务；如果担任国家行政机关的职务，应当向乡、民族乡、镇人民代表大会辞去主席团成员职务。
数量上限 · 「不超过十三人」
-/
def check_f551fca05c1d_3 := ceilingMet 13
theorem rule_f551fca05c1d_3 (actual : Nat) : check_f551fca05c1d_3 actual = true ↔ actual - 13 = 0 :=
  ceiling_excess 13 actual
example : (check_f551fca05c1d_3 12, check_f551fca05c1d_3 13, check_f551fca05c1d_3 14) = (true, true, false) := by decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文
第三十六条　违反本条例第十条规定，未经考核合格或者未经省产品质量监督部门授权、委托，向社会提供检验数据和结论的，责令其停止检验工作，没收检验收入，可以并处检验收入1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_cbb4cd943c9c_36 := scaledBand 1 3
theorem rule_cbb4cd943c9c_36 (base paid : Nat) :
    check_cbb4cd943c9c_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cbb4cd943c9c_36 101 100, check_cbb4cd943c9c_36 101 101, check_cbb4cd943c9c_36 101 303, check_cbb4cd943c9c_36 101 304, check_cbb4cd943c9c_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文
第十一条　代表建议、批评和意见可以由代表一人提出或者由代表联名提出，也可以由代表团提出。联名提出的，应当主要基于代表共同调查研究，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使参加联名的代表了解建议、批评和意见的内容；参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。代表团提出建议、批评和意见，应当经代表团全体代表的过半数同意通过。
过半数 · 「过半数」
-/
def check_fd90b509d8b8_11 := moreThanHalf
theorem rule_fd90b509d8b8_11 (total yes : Nat) :
    check_fd90b509d8b8_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd90b509d8b8_11 6 3, check_fd90b509d8b8_11 6 4, check_fd90b509d8b8_11 5 3, check_fd90b509d8b8_11 5 6, check_fd90b509d8b8_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1760ab9b4aa8_32 := moreThanHalf
theorem rule_1760ab9b4aa8_32 (total yes : Nat) :
    check_1760ab9b4aa8_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1760ab9b4aa8_32 6 3, check_1760ab9b4aa8_32 6 4, check_1760ab9b4aa8_32 5 3, check_1760ab9b4aa8_32 5 6, check_1760ab9b4aa8_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_1760ab9b4aa8_49 := floorMet 30
theorem rule_1760ab9b4aa8_49 (actual : Nat) : check_1760ab9b4aa8_49 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1760ab9b4aa8_49 29, check_1760ab9b4aa8_49 30, check_1760ab9b4aa8_49 31) = (false, true, true) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文
第五十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_1760ab9b4aa8_54 := moreThanHalf
theorem rule_1760ab9b4aa8_54 (total yes : Nat) :
    check_1760ab9b4aa8_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1760ab9b4aa8_54 6 3, check_1760ab9b4aa8_54 6 4, check_1760ab9b4aa8_54 5 3, check_1760ab9b4aa8_54 5 6, check_1760ab9b4aa8_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文
第十九条　省人民代表大会常务委员会通过任免案时，一般采取逐人表决的方式。省人民代表大会常务委员会主任会议提请任免省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员，省高级人民法院院长提请任免审判委员会委员、庭长、副庭长、审判员等，省人民检察院检察长提请任免检察委员会委员、检察员等以及提请批准任免设区的市、自治州人民检察院检察长，在审议时意见一致的，可以采取合并表决的方式。
国家机关同一职务人员的任、免，应当先表决免职，再表决任职。
任免案采用电子表决器或者其他无记名投票方式表决，以省人民代表大会常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_18882679a19f_19 := moreThanHalf
theorem rule_18882679a19f_19 (total yes : Nat) :
    check_18882679a19f_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18882679a19f_19 6 3, check_18882679a19f_19 6 4, check_18882679a19f_19 5 3, check_18882679a19f_19 5 6, check_18882679a19f_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文
第二十二条　在省人民代表大会闭会期间，省长、副省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长、省人民代表大会常务委员会组成人员、省人民代表大会专门委员会成员可以向省人民代表大会常务委员会提出辞职，由省人民代表大会常务委员会决定是否接受辞职，在决定接受辞职后，报省人民代表大会备案。辞职请求应当书面提出。
省人民代表大会常务委员会接受辞职，采用电子表决器或者其他无记名投票的方式，由省人民代表大会常务委员会全体组成人员的过半数通过。
接受省人民检察院检察长的辞职后，由省人民检察院报经最高人民检察院检察长提请全国人大常委会批准。
省人民代表大会常务委员会可以接受由省人民代表大会常务委员会决定任命、任命的国家机关工作人员的辞职。其辞职请求由提请任命人提请省人民代表大会常务委员会决定，未决定前，辞职人不得先行离职。
根据省人民检察院检察长的提请，省人民代表大会常务委员会批准设区的市、自治州人民检察院检察长的辞职。
过半数 · 「过半数」
-/
def check_18882679a19f_22 := moreThanHalf
theorem rule_18882679a19f_22 (total yes : Nat) :
    check_18882679a19f_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18882679a19f_22 6 3, check_18882679a19f_22 6 4, check_18882679a19f_22 5 3, check_18882679a19f_22 5 6, check_18882679a19f_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文
第二十八条　撤职案应当写明撤职的对象和理由，并提供有关材料。
撤职案在提请表决前，被提出撤职的人员有权在省人民代表大会常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发省人民代表大会常务委员会会议。未提出申辩意见的，视为放弃申辩。
撤职案的表决采用电子表决器或者其他无记名投票的方式，由省人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_18882679a19f_28 := moreThanHalf
theorem rule_18882679a19f_28 (total yes : Nat) :
    check_18882679a19f_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_18882679a19f_28 6 3, check_18882679a19f_28 6 4, check_18882679a19f_28 5 3, check_18882679a19f_28 5 6, check_18882679a19f_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_ccd1be703674_7 := moreThanHalf
theorem rule_ccd1be703674_7 (total yes : Nat) :
    check_ccd1be703674_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ccd1be703674_7 6 3, check_ccd1be703674_7 6 4, check_ccd1be703674_7 5 3, check_ccd1be703674_7 5 6, check_ccd1be703674_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文
第二十四条　省人民政府、省监察委员会、省高级人民法院和省人民检察院依法可以向常务委员会提出撤职案。
主任会议依法可以向常务委员会提出撤职案。
常务委员会组成人员五分之一以上书面联名依法可以向常务委员会提出撤职案，由主任会议决定是否提请常务委员会会议审议；或者由主任会议提议，经全体会议决定，组织调查委员会，由以后的常务委员会会议根据调查委员会的报告审议决定。
撤职案应当写明撤职的对象和理由，并提供有关的材料。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ccd1be703674_24 := moreThanHalf
theorem rule_ccd1be703674_24 (total yes : Nat) :
    check_ccd1be703674_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ccd1be703674_24 6 3, check_ccd1be703674_24 6 4, check_ccd1be703674_24 5 3, check_ccd1be703674_24 5 6, check_ccd1be703674_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文
第四十七条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_ccd1be703674_47 := moreThanHalf
theorem rule_ccd1be703674_47 (total yes : Nat) :
    check_ccd1be703674_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ccd1be703674_47 6 3, check_ccd1be703674_47 6 4, check_ccd1be703674_47 5 3, check_ccd1be703674_47 5 6, check_ccd1be703674_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第五条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_9e9f764b8b56_5 := fractionMin 2 3
theorem rule_9e9f764b8b56_5 (total part : Nat) :
    check_9e9f764b8b56_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_9e9f764b8b56_5 3 1, check_9e9f764b8b56_5 3 2, check_9e9f764b8b56_5 3 3, check_9e9f764b8b56_5 0 0, check_9e9f764b8b56_5 3 4) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第九条　代表团对列入会议议程的各项议案进行审议，并可以由代表团团长或者由代表团推选的代表在主席团会议或者大会全体会议上代表本代表团对会议审议的议案发表意见。
以代表团名义提出的议案、质询案、罢免案，由代表团全体代表的过半数通过，并由代表团团长签署。
过半数 · 「过半数」
-/
def check_9e9f764b8b56_9 := moreThanHalf
theorem rule_9e9f764b8b56_9 (total yes : Nat) :
    check_9e9f764b8b56_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9e9f764b8b56_9 6 3, check_9e9f764b8b56_9 6 4, check_9e9f764b8b56_9 5 3, check_9e9f764b8b56_9 5 6, check_9e9f764b8b56_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第十条　省人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和关于会议其他准备事项的决定。
预备会议决定事项，以全体代表过半数通过。
预备会议由省人民代表大会常务委员会主持，每届省人民代表大会第一次会议的预备会议由上届省人民代表大会常务委员会主持。
过半数 · 「过半数」
-/
def check_9e9f764b8b56_10 := moreThanHalf
theorem rule_9e9f764b8b56_10 (total yes : Nat) :
    check_9e9f764b8b56_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9e9f764b8b56_10 6 3, check_9e9f764b8b56_10 6 4, check_9e9f764b8b56_10 5 3, check_9e9f764b8b56_10 5 6, check_9e9f764b8b56_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第十三条　主席团第一次会议推选常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席。
主席团决定问题，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_9e9f764b8b56_13 := moreThanHalf
theorem rule_9e9f764b8b56_13 (total yes : Nat) :
    check_9e9f764b8b56_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9e9f764b8b56_13 6 3, check_9e9f764b8b56_13 6 4, check_9e9f764b8b56_13 5 3, check_9e9f764b8b56_13 5 6, check_9e9f764b8b56_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第三十一条　省人民代表大会常务委员会对准备提请省人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_9e9f764b8b56_31 := floorMet 30
theorem rule_9e9f764b8b56_31 (actual : Nat) : check_9e9f764b8b56_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9e9f764b8b56_31 29, check_9e9f764b8b56_31 30, check_9e9f764b8b56_31 31) = (false, true, true) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文
第六十九条　大会全体会议表决议案由全体代表的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_9e9f764b8b56_69 := moreThanHalf
theorem rule_9e9f764b8b56_69 (total yes : Nat) :
    check_9e9f764b8b56_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9e9f764b8b56_69 6 3, check_9e9f764b8b56_69 6 4, check_9e9f764b8b56_69 5 3, check_9e9f764b8b56_69 5 6, check_9e9f764b8b56_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文
第三十七条　对违反本条例第九条（二）项规定，不执行政府定价、政府指导价的单位和个人，应责令其改正，没收违法所得，可处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_b18bf3acba7a_37 := scaledBand 1 3
theorem rule_b18bf3acba7a_37 (base paid : Nat) :
    check_b18bf3acba7a_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b18bf3acba7a_37 101 100, check_b18bf3acba7a_37 101 101, check_b18bf3acba7a_37 101 303, check_b18bf3acba7a_37 101 304, check_b18bf3acba7a_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文
第三十八条　违反本条例第九条（三）项规定，不执行明码标价制度的，责令限期改正，没收违法所得；逾期不改正的，根据情节，可并处5000元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_b18bf3acba7a_38 := ceilingMet 500000
theorem rule_b18bf3acba7a_38 (actual : Nat) : check_b18bf3acba7a_38 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_b18bf3acba7a_38 499999, check_b18bf3acba7a_38 500000, check_b18bf3acba7a_38 500001) = (true, true, false) := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文
第四十条　违反本条例第十一条所列行为之一的，责令其改正、没收违法所得，可以并处违法所得5倍以下的罚款；没有违法所得的，予以警告，可处以5000元以下罚款；情节严重的，责令停业整顿。
罚款上限 · 「5000元以下罚款」
-/
def check_b18bf3acba7a_40 := ceilingMet 500000
theorem rule_b18bf3acba7a_40 (actual : Nat) : check_b18bf3acba7a_40 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_b18bf3acba7a_40 499999, check_b18bf3acba7a_40 500000, check_b18bf3acba7a_40 500001) = (true, true, false) := by decide

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文
第十二条　供销合作社社员（代表）大会选举或者作出决议，应当由全体社员（代表）过半数通过。
基层供销合作社章程应当由设立时的全体社员一致通过。
供销合作社章程对表决权数有较高规定的，按其规定。
过半数 · 「过半数」
-/
def check_cb02cc99a150_12 := moreThanHalf
theorem rule_cb02cc99a150_12 (total yes : Nat) :
    check_cb02cc99a150_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cb02cc99a150_12 6 3, check_cb02cc99a150_12 6 4, check_cb02cc99a150_12 5 3, check_cb02cc99a150_12 5 6, check_cb02cc99a150_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第二十二条　利用本省财政资金设立的研究开发机构、高等院校应当制定科技成果转化管理制度，明确科技成果登记备案、转化实施、收益分配、科技成果完成人权利义务、组织保障、异议处理等内容。
制定科技成果转化管理制度应当充分听取本单位职工意见，并在单位内公示，公示期不得少于十五日。公示期满后按照本单位重大决策事项的相关规定审议通过。
数量下限 · 「不得少于十五日」
-/
def check_f0cd6d75015f_22 := floorMet 15
theorem rule_f0cd6d75015f_22 (actual : Nat) : check_f0cd6d75015f_22 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f0cd6d75015f_22 14, check_f0cd6d75015f_22 15, check_f0cd6d75015f_22 16) = (false, true, true) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第二十四条　利用本省财政资金设立的研究开发机构、高等院校自主决定实施、转让、许可或者作价投资等事项，应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定价格。
通过协议定价的，应当及时在本单位公示科技成果名称、拟交易价格、异议处理程序和办法等内容，公示期不得少于十五日。以持有科技成果作价投资的，应当通过发起人协议、投资协议或者公司章程等形式，明确约定科技成果的权属、作价、折股数量、出资比例以及无形资产退出方式等事项。
数量下限 · 「不得少于十五日」
-/
def check_f0cd6d75015f_24 := floorMet 15
theorem rule_f0cd6d75015f_24 (actual : Nat) : check_f0cd6d75015f_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f0cd6d75015f_24 14, check_f0cd6d75015f_24 15, check_f0cd6d75015f_24 16) = (false, true, true) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第三十七条　利用本省财政资金设立的研究开发机构、高等院校为科技成果转化而离岗创业的科技人员，可以向单位申请保留人事关系，对其申请，单位应当同意。
保留人事关系期限不得超过三年，有特殊情况需要延长的，经所在单位同意，可以再延长一次。
科技人员在离岗创业期间所承担的国家科技计划和基金项目不得中止，确需中止的按照有关管理办法执行。
数量上限 · 「不得超过三年」
-/
def check_f0cd6d75015f_37 := ceilingMet 3
theorem rule_f0cd6d75015f_37 (actual : Nat) : check_f0cd6d75015f_37 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f0cd6d75015f_37 2, check_f0cd6d75015f_37 3, check_f0cd6d75015f_37 4) = (true, true, false) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第六十三条　利用本省财政资金设立的研究开发机构、高等院校组织实施科技成果转化时，应当保障科技成果完成人的知情权，充分听取科技成果完成人对科技成果转化的意见；科技成果转让时，应当提前十五日通知科技成果完成人，科技成果完成人在同等条件下享有优先受让权。
提前量 · 「提前十五日」
-/
def check_f0cd6d75015f_63 := leadDifference 15
theorem rule_f0cd6d75015f_63 (actual : Nat) : check_f0cd6d75015f_63 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_f0cd6d75015f_63 14, check_f0cd6d75015f_63 15, check_f0cd6d75015f_63 16) = (-1, 0, 1) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第六十五条　利用本省财政资金设立的研究开发机构、高等院校依照本条例规定对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬的支出，由主管部门专项据实核增，计入当年单位绩效工资总额，不作为单位绩效工资总额基数。奖励和报酬情况应当在所在单位公示，公示期不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_f0cd6d75015f_65 := floorMet 15
theorem rule_f0cd6d75015f_65 (actual : Nat) : check_f0cd6d75015f_65 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f0cd6d75015f_65 14, check_f0cd6d75015f_65 15, check_f0cd6d75015f_65 16) = (false, true, true) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第六十六条　科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例。
比例下限 · 「不低于百分之五」
-/
def check_f0cd6d75015f_66 := fractionMin 5 100
theorem rule_f0cd6d75015f_66 (total part : Nat) :
    check_f0cd6d75015f_66 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_f0cd6d75015f_66 100 4, check_f0cd6d75015f_66 100 5, check_f0cd6d75015f_66 100 6, check_f0cd6d75015f_66 0 0, check_f0cd6d75015f_66 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文
第十一条　学校按照国家规定实施学生体质健康标准，加强对学生的体质监测;将体育课列为考核学生学业成绩的科目，保证体育课时间;开展多种形式的课外体育活动，保证学生在校期间每天不少于一小时的体育活动。
学校每年至少举行一次全校性体育运动会。
数量下限 · 「不少于一小时」
-/
def check_b9927828a38e_11 := floorMet 1
theorem rule_b9927828a38e_11 (actual : Nat) : check_b9927828a38e_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b9927828a38e_11 0, check_b9927828a38e_11 1, check_b9927828a38e_11 2) = (false, true, true) := by decide

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文
第二十七条　公共体育设施管理单位不得将设施的主体部分用于非体育活动，但因举办公益性活动或者大型文化活动等特殊情况需要临时出租的除外。临时出租时间一般不得超过10日;租用期满，租用人应当负责恢复原状，不得影响该设施的功能、用途。
数量上限 · 「不得超过10日」
-/
def check_b9927828a38e_27 := ceilingMet 10
theorem rule_b9927828a38e_27 (actual : Nat) : check_b9927828a38e_27 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_b9927828a38e_27 9, check_b9927828a38e_27 10, check_b9927828a38e_27 11) = (true, true, false) := by decide

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文
第三十条　公共法律服务实体平台包括省、市（州）、县（市、区）三级公共法律服务中心，乡镇（街道）公共法律服务工作站，村（社区）公共法律服务室及其他公共法律服务场所。
公共法律服务实体平台的设置应当符合科学实用、交通方便、临街落地、标识统一等标准化建设要求。公共法律服务中心（站）应当配备必要的智能服务设施。公共法律服务工作站应当依托司法所或者当地政务服务平台设立，或者独立设置，并配置必要的法律服务人员。公共法律服务室应当配备不少于1名法律顾问。
数量下限 · 「不少于1名」
-/
def check_711c07427cd1_30 := floorMet 1
theorem rule_711c07427cd1_30 (actual : Nat) : check_711c07427cd1_30 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_711c07427cd1_30 0, check_711c07427cd1_30 1, check_711c07427cd1_30 2) = (false, true, true) := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文
第九条　乡（镇）人民政府、街道办事处应当将保护公共消防设施纳入消防安全网格化管理内容，健全网格员培训机制。对本辖区内公共消防设施的规划建设和维护管理情况实施定期排查，每半年不少于一次，排查清单应当及时报告县级消防救援机构。发现公共消防设施损坏的，应当及时通知维护管理单位维修，并向县级人民政府相关行政主管部门报告。
村(居)民委员会协助各级人民政府和有关部门做好公共消防设施网格化管理，鼓励在村规民约、居民公约等制度中纳入公共消防设施保护相关内容，引导村(居)民自觉遵守。
数量下限 · 「不少于一次」
-/
def check_bb0f49ef4a59_9 := floorMet 1
theorem rule_bb0f49ef4a59_9 (actual : Nat) : check_bb0f49ef4a59_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bb0f49ef4a59_9 0, check_bb0f49ef4a59_9 1, check_bb0f49ef4a59_9 2) = (false, true, true) := by decide

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文
第二十条　违反本条例第七条、第十条、第十一条规定的，由县（市、区）以上民政部门会同城乡规划、土地行政管理等有关部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_1c5f20a953df_20 := scaledBand 1 3
theorem rule_1c5f20a953df_20 (base paid : Nat) :
    check_1c5f20a953df_20 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1c5f20a953df_20 101 100, check_1c5f20a953df_20 101 101, check_1c5f20a953df_20 101 303, check_1c5f20a953df_20 101 304, check_1c5f20a953df_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文
第二十一条　违反本条例第十二条规定的，由县级以上民政部门责令限期改正，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_1c5f20a953df_21 := scaledBand 1 3
theorem rule_1c5f20a953df_21 (base paid : Nat) :
    check_1c5f20a953df_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1c5f20a953df_21 101 100, check_1c5f20a953df_21 101 101, check_1c5f20a953df_21 101 303, check_1c5f20a953df_21 101 304, check_1c5f20a953df_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文
第二十四条　违反本条例第十八条规定的，由县（市、区）民政部门会同物价等有关部门没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_1c5f20a953df_24 := scaledBand 1 3
theorem rule_1c5f20a953df_24 (base paid : Nat) :
    check_1c5f20a953df_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1c5f20a953df_24 101 100, check_1c5f20a953df_24 101 101, check_1c5f20a953df_24 101 303, check_1c5f20a953df_24 101 304, check_1c5f20a953df_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文
第二条　年满十八周岁的中华人民共和国公民，可以依法申请旁听省人民代表大会会议和省人民代表大会常务委员会会议，但是依法被限制人身自由或者被剥夺政治权利的除外。
年满周岁 · 「年满十八周岁」
-/
def check_b5e5433c1ca5_2 := floorMet 18
theorem rule_b5e5433c1ca5_2 (actual : Nat) : check_b5e5433c1ca5_2 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b5e5433c1ca5_2 17, check_b5e5433c1ca5_2 18, check_b5e5433c1ca5_2 19) = (false, true, true) := by decide

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文
第四条　每次省人民代表大会会议旁听公民人数一般不超过15名；每次省人民代表大会常务委员会会议旁听公民人数一般不超过10名。
数量上限 · 「不超过15名」
-/
def check_b5e5433c1ca5_4 := ceilingMet 15
theorem rule_b5e5433c1ca5_4 (actual : Nat) : check_b5e5433c1ca5_4 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_b5e5433c1ca5_4 14, check_b5e5433c1ca5_4 15, check_b5e5433c1ca5_4 16) = (true, true, false) := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文
第二十三条　有下列行为之一的，由县以上卫生行政部门予以取缔，没收违法所得，可以并处十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）医疗机构使用非法定采供血机构提供的血液的；
（三）非法组织他人出卖血液的。
罚款上限 · 「十万元以下的罚款」
-/
def check_ca6aba71fa52_23 := ceilingMet 10000000
theorem rule_ca6aba71fa52_23 (actual : Nat) : check_ca6aba71fa52_23 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ca6aba71fa52_23 9999999, check_ca6aba71fa52_23 10000000, check_ca6aba71fa52_23 10000001) = (true, true, false) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第三十一条　农村公路用地为公路两侧自边沟（截水沟、坡脚护坡道）外缘起不少于一米的区域；已建成的农村公路用地范围不足一米的，应当逐步完善。
县（市、区）人民政府应当自公路用地外缘起，按照县道不少于十米、乡道不少于五米、村道不少于三米的标准划定公路建筑控制区，并依法向社会公告。
受地形、地质等条件限制的村道局部路段，建筑控制区范围不能符合本条第二款规定标准的，可以由乡（镇）人民政府提出划定方案，经县（市、区）人民政府同意后向社会公告。
数量下限 · 「不少于一米」
-/
def check_a98e25c936a4_31 := floorMet 1
theorem rule_a98e25c936a4_31 (actual : Nat) : check_a98e25c936a4_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a98e25c936a4_31 0, check_a98e25c936a4_31 1, check_a98e25c936a4_31 2) = (false, true, true) := by decide

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文
第三十八条　违反本条例的规定，有下列行为之一的，由县级以上人民政府农业机械主管部门责令停止或者纠正;拒不停止或者纠正的，可并处2000元以下的罚款:
（一）堆放妨碍提灌站正常作业和安全生产物品的;
（二）兴建妨碍提灌站安全生产建筑物的;
（三）种植植物的生长高度影响输电线安全运行的;
（四）扰乱农村机电提灌站正常的生产秩序的;
（五）堵塞提灌设施进出水管的;
（六）擅自在提灌站专用输变电线路上搭线接电，影响输电线路和变压器安全的。
罚款上限 · 「2000元以下的罚款」
-/
def check_b6471b7a2ca4_38 := ceilingMet 200000
theorem rule_b6471b7a2ca4_38 (actual : Nat) : check_b6471b7a2ca4_38 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_b6471b7a2ca4_38 199999, check_b6471b7a2ca4_38 200000, check_b6471b7a2ca4_38 200001) = (true, true, false) := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第十六条　农村集体经济组织成员大会每年应当至少召开一次。召开成员大会应当有三分之二以上具有表决权的成员参加。成员大会成员在召开成员大会期间不能直接参会的，可以书面委托本集体经济组织有表决权的其他成员代为表决，受委托人接受的委托不得超过三人，并应当按照委托人的意愿进行表决。
农村集体经济组织成员大会对本条例第十五条第一项、第三项、第八项、第十项作出决议，应当由具有表决权的成员总数三分之二以上通过；表决其他事项由组织章程规定。
农村集体经济组织章程可以对成员大会召开形式、投票方式等事项作出具体规定。
数量上限 · 「不得超过三人」
-/
def check_54a20cbc41e7_16 := ceilingMet 3
theorem rule_54a20cbc41e7_16 (actual : Nat) : check_54a20cbc41e7_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_54a20cbc41e7_16 2, check_54a20cbc41e7_16 3, check_54a20cbc41e7_16 4) = (true, true, false) := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第十七条　农村集体经济组织可以在组织章程中规定成立成员代表大会。成员代表大会按照组织章程规定可以行使成员大会的部分职权，但本条例第十五条第一项、第三项、第十项成员大会职权除外。
召开成员代表大会应当有三分之二以上的成员代表参加。
比例下限 · 「三分之二以上」
-/
def check_54a20cbc41e7_17 := fractionMin 2 3
theorem rule_54a20cbc41e7_17 (total part : Nat) :
    check_54a20cbc41e7_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_54a20cbc41e7_17 3 1, check_54a20cbc41e7_17 3 2, check_54a20cbc41e7_17 3 3, check_54a20cbc41e7_17 0 0, check_54a20cbc41e7_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第十八条　农村集体经济组织成员大会或者成员代表大会表决通过的事项应当形成大会决议并公示，公示期不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_54a20cbc41e7_18 := floorMet 7
theorem rule_54a20cbc41e7_18 (actual : Nat) : check_54a20cbc41e7_18 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_54a20cbc41e7_18 6, check_54a20cbc41e7_18 7, check_54a20cbc41e7_18 8) = (false, true, true) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第二十八条　医疗机构停业，应当经登记机关批准或者向原备案机关备案。除改建、扩建、迁建等原因，停业不得超过一年，超过一年的视为歇业。
医疗机构歇业的，应当向原登记机关办理注销登记或者向原备案机关备案。未申请办理注销登记的，由原登记机关依法按照程序注销医疗机构执业许可证。
数量上限 · 「不得超过一年」
-/
def check_c250768a7f1e_28 := ceilingMet 1
theorem rule_c250768a7f1e_28 (actual : Nat) : check_c250768a7f1e_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c250768a7f1e_28 0, check_c250768a7f1e_28 1, check_c250768a7f1e_28 2) = (true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十条　违反本条例第二十九条第一款规定，未取得医疗机构执业许可证擅自执业的，由县级以上地方人民政府卫生健康主管部门责令停止执业活动，没收违法所得和药品、医疗器械，并处违法所得五倍以上二十倍以下的罚款，违法所得不足一万元的，按一万元计算。
诊所未经备案执业的，由县级以上地方人民政府卫生健康主管部门责令改正，没收违法所得，并处三万元以下罚款；拒不改正的，责令停止执业活动。
倍数罚款 · 「五倍以上二十倍以下的罚款」
-/
def check_c250768a7f1e_70 := scaledBand 5 20
theorem rule_c250768a7f1e_70 (base paid : Nat) :
    check_c250768a7f1e_70 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 15 * base :=
  scaled_offset 5 20 base paid (by decide)
example : (check_c250768a7f1e_70 101 504, check_c250768a7f1e_70 101 505, check_c250768a7f1e_70 101 2020, check_c250768a7f1e_70 101 2021, check_c250768a7f1e_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十二条　违反本条例第二十九条第三款规定，伪造、变造、买卖、出租、出借医疗机构执业许可证的，由县级以上地方人民政府卫生健康主管部门责令改正，没收违法所得，并处违法所得五倍以上十五倍以下的罚款，违法所得不足一万元的，按一万元计算；情节严重的，吊销医疗机构执业许可证。
倍数罚款 · 「五倍以上十五倍以下的罚款」
-/
def check_c250768a7f1e_72 := scaledBand 5 15
theorem rule_c250768a7f1e_72 (base paid : Nat) :
    check_c250768a7f1e_72 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 10 * base :=
  scaled_offset 5 15 base paid (by decide)
example : (check_c250768a7f1e_72 101 504, check_c250768a7f1e_72 101 505, check_c250768a7f1e_72 101 1515, check_c250768a7f1e_72 101 1516, check_c250768a7f1e_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十五条　对违反本条例第四十二条第三款规定，买卖或者出借有本医疗机构标识的病历、处方、检查报告单和票据的，责令限期改正，没收非法所得，并可以分别处三千元以下的罚款；情节严重的，吊销相应诊疗科目或者医疗机构执业许可证。
罚款上限 · 「三千元以下的罚款」
-/
def check_c250768a7f1e_75 := ceilingMet 300000
theorem rule_c250768a7f1e_75 (actual : Nat) : check_c250768a7f1e_75 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_c250768a7f1e_75 299999, check_c250768a7f1e_75 300000, check_c250768a7f1e_75 300001) = (true, true, false) := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文
第二十八条　在本省居住的年满六十周岁的华侨近亲属，依照老年人权益保障法律、法规的规定，享有从国家和社会获得物质帮助、享受社会服务和社会优待、参与社会发展和共享发展成果的权利。
年满周岁 · 「年满六十周岁」
-/
def check_3b792411e3e0_28 := floorMet 60
theorem rule_3b792411e3e0_28 (actual : Nat) : check_3b792411e3e0_28 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_3b792411e3e0_28 59, check_3b792411e3e0_28 60, check_3b792411e3e0_28 61) = (false, true, true) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第四十八条　未经依法登记从事本条例第三条规定的司法鉴定业务的，由省或者市（州）司法行政部门责令停止司法鉴定活动，没收违法所得，并处以违法所得一倍以上三倍以下的罚款，罚款总额最高不得超过三万元。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_7268988f6dfc_48 := scaledBand 1 3
theorem rule_7268988f6dfc_48 (base paid : Nat) :
    check_7268988f6dfc_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7268988f6dfc_48 101 100, check_7268988f6dfc_48 101 101, check_7268988f6dfc_48 101 303, check_7268988f6dfc_48 101 304, check_7268988f6dfc_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十三条　除因不可抗力外，招标人在发布招标公告、发出投标邀请书或者招标文件后终止招标的，给予警告，根据情节可处3万元以下的罚款，并赔偿潜在投标人或者投标人的直接损失。
罚款上限 · 「3万元以下的罚款」
-/
def check_14484e8f536d_43 := ceilingMet 3000000
theorem rule_14484e8f536d_43 (actual : Nat) : check_14484e8f536d_43 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_14484e8f536d_43 2999999, check_14484e8f536d_43 3000000, check_14484e8f536d_43 3000001) = (true, true, false) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第十三条　房屋征收范围确定后，市、县级人民政府应当组织城乡规划、住房城乡建设、国土资源等相关部门依法对房屋征收范围内未经登记的建筑进行调查、认定和处理。对认定为合法建筑和未超过批准期限的临时建筑的，应当给予补偿；对认定为违法建筑和超过批准期限的临时建筑的，不予补偿。
市、县级人民政府应当将未经登记的建筑认定和处理结果在房屋征收范围内公示，公示期不得少于七日。
当事人对认定和处理结果有异议的，应当在公示期内提出，做出认定和处理的部门应当进行核实并作出处理决定。
数量下限 · 「不得少于七日」
-/
def check_22082081f069_13 := floorMet 7
theorem rule_22082081f069_13 (actual : Nat) : check_22082081f069_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_22082081f069_13 6, check_22082081f069_13 7, check_22082081f069_13 8) = (false, true, true) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第十六条　房屋征收部门拟定征收补偿方案，报市、县级人民政府。房屋征收补偿方案应当包括以下内容：
（一）房屋征收目的；
（二）房屋征收范围和被征收房屋的基本情况；
（三）补偿方式和补偿标准；
（四）用于产权调换房屋的基本情况和交付时间；
（五）停产停业损失补偿标准；
（六）征收补偿协议的签订期限；
（七）搬迁期限和搬迁过渡方式、过渡期限；
（八）补助和奖励标准；
（九）其他事项。
市、县级人民政府应当组织有关部门对征收补偿方案进行审核论证，并在房屋征收范围内予以公布，征求公众意见。征求意见期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_22082081f069_16 := floorMet 30
theorem rule_22082081f069_16 (actual : Nat) : check_22082081f069_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_22082081f069_16 29, check_22082081f069_16 30, check_22082081f069_16 31) = (false, true, true) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第二十一条　实施旧城区改建的，房屋征收部门应当组织被征收人根据补偿方案，签订附生效条件的补偿协议。在签约期限内，签订附生效条件的补偿协议的户数达到规定比例的，由市、县级人民政府作出征收决定；未达到规定比例的，终止征收程序。签订附生效条件的补偿协议的户数比例由市、县级人民政府确定，但不得低于百分之九十。
比例下限 · 「不得低于百分之九十」
-/
def check_22082081f069_21 := fractionMin 90 100
theorem rule_22082081f069_21 (total part : Nat) :
    check_22082081f069_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_22082081f069_21 100 89, check_22082081f069_21 100 90, check_22082081f069_21 100 91, check_22082081f069_21 0 0, check_22082081f069_21 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文
第十六条　承办人在调查取证时，不得少于2人，并应佩带统一的土地监察标志，出示土地监察证件或者行政执法证件。
数量下限 · 「不得少于2人」
-/
def check_adafe324f6f5_16 := floorMet 2
theorem rule_adafe324f6f5_16 (actual : Nat) : check_adafe324f6f5_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_adafe324f6f5_16 1, check_adafe324f6f5_16 2, check_adafe324f6f5_16 3) = (false, true, true) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第三十二条　省人民政府地方金融主管部门和市（州）、县（市、区）人民政府确定的负责地方金融工作的机构在履行监督管理职责中可以采取下列措施:
（一）询问地方金融组织的工作人员，要求其对有关检查事项作出说明；
（二）查阅、复制与检查事项有关的文件、资料，对可能被转移、隐匿或者毁损的文件、资料、电子设备等先行登记保存；
（三）检查地方金融组织的计算机信息管理系统；
（四）对地方金融组织的董事、监事、高级管理人员等进行约谈和风险提示；
（五）法律、行政法规规定的其他措施。
进行现场检查，检查人员不得少于两人，并应当出示合法证件和检查通知书。检查结束后应当依法形成检查记录并存档。
地方金融组织及其工作人员应当予以配合，不得拒绝、阻碍现场检查和调查取证。
数量下限 · 「不得少于两人」
-/
def check_11fdf6b33132_32 := floorMet 2
theorem rule_11fdf6b33132_32 (actual : Nat) : check_11fdf6b33132_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_11fdf6b33132_32 1, check_11fdf6b33132_32 2, check_11fdf6b33132_32 3) = (false, true, true) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第二十六条　城乡规划和重大专业、专项规划在报送审批前，组织编制机关应当依法公告城乡规划和专业、专项规划草案，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_8797dac80494_26 := floorMet 30
theorem rule_8797dac80494_26 (actual : Nat) : check_8797dac80494_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8797dac80494_26 29, check_8797dac80494_26 30, check_8797dac80494_26 31) = (false, true, true) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第六十二条　临时建设为商品房售楼屋或者工地建筑工棚的，使用期限不得超过该建设项目工期；其他临时建设的使用期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_8797dac80494_62 := ceilingMet 1
theorem rule_8797dac80494_62 (actual : Nat) : check_8797dac80494_62 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8797dac80494_62 0, check_8797dac80494_62 1, check_8797dac80494_62 2) = (true, true, false) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第八十一条　城乡规划编制单位超越资质等级许可范围和未取得资质承揽城乡规划编制任务或者违反国家、省有关标准编制城乡规划，勘测单位、设计单位违反城乡规划和国家、省有关标准进行勘测、设计的，由所在地城市、县人民政府城乡规划主管部门责令限期改正，处合同约定的规划编制费或勘测、设计费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8797dac80494_81 := scaledBand 1 2
theorem rule_8797dac80494_81 (base paid : Nat) :
    check_8797dac80494_81 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8797dac80494_81 101 100, check_8797dac80494_81 101 101, check_8797dac80494_81 101 202, check_8797dac80494_81 101 203, check_8797dac80494_81 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第三十四条　城市公共供水设施发生故障或者管道爆裂，供水企业应当立即组织抢修，并同时通知用户。
供水企业应当按照计划更换设备或者检修，确需暂停供水或者降低供水压力的，应报经当地城市供水行政主管部门批准，并提前二十四小时通知用户。
通知用户方式应当采取书面通知或者其他易于用户知晓的方式。
提前量 · 「提前二十四小时」
-/
def check_c9d1e62c7bd2_34 := leadDifference 24
theorem rule_c9d1e62c7bd2_34 (actual : Nat) : check_c9d1e62c7bd2_34 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_c9d1e62c7bd2_34 23, check_c9d1e62c7bd2_34 24, check_c9d1e62c7bd2_34 25) = (-1, 0, 1) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第三十七条　城市供水特许经营者确定后，应当通过政府门户网站以及当地主要新闻媒体等方式对城市供水特许经营者的基本情况进行公示，接受社会监督；公示时间不少于三十日。
公示期满后，由实施机关与城市供水特许经营者签订城市供水特许经营协议。
县级以上地方人民政府城市供水行政主管部门应当定期对城市供水企业进行评估考核，城市供水企业经考核合格后，方可运营。
数量下限 · 「不少于三十日」
-/
def check_c9d1e62c7bd2_37 := floorMet 30
theorem rule_c9d1e62c7bd2_37 (actual : Nat) : check_c9d1e62c7bd2_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c9d1e62c7bd2_37 29, check_c9d1e62c7bd2_37 30, check_c9d1e62c7bd2_37 31) = (false, true, true) := by decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文
第十三条　城市绿化用地面积占新建、改建、扩建用地总面积的规划指标为：
（一）旧城改造区、城市主干道以及城市产业区内的大中型商业和服务设施不低于百分之二十；
（二）工矿区企业不低于百分之二十五；
（三）新开发建设区、大专院校、科研机构和宾馆、饭店、体育场馆大型公共建筑不低于百分之三十，其中，新开发建设区内的居住小区人均公共绿地面积不得低于一平方米；
（四）医院、疗养院不低于百分之三十五；
（五）污染严重的企业、事业单位不低于百分之四十；
（六）城市规划区内的公路、铁路、道路应当按规划和技术规范进行绿化。
除前款各项规定外，其它建设工程，地处城市建成区内的不低于百分之二十五，城市建成区以外的，不低于百分之三十。
比例下限 · 「不低于百分之三十五」
-/
def check_69c6da57150c_13 := fractionMin 35 100
theorem rule_69c6da57150c_13 (total part : Nat) :
    check_69c6da57150c_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_69c6da57150c_13 100 34, check_69c6da57150c_13 100 35, check_69c6da57150c_13 100 36, check_69c6da57150c_13 0 0, check_69c6da57150c_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文
第四十二条　砍伐、擅自迁移古树名木或者因养护不善，致使古树名木受到损伤或者死亡的，由城市园林绿化行政主管部门或其授权单位责令停止侵害，赔偿损失，追缴非法所得，对直接责任人处以每株树木一千元以下罚款，对直接责任单位处以每株树木五万元以下罚款；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一千元以下罚款」
-/
def check_69c6da57150c_42 := ceilingMet 100000
theorem rule_69c6da57150c_42 (actual : Nat) : check_69c6da57150c_42 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_69c6da57150c_42 99999, check_69c6da57150c_42 100000, check_69c6da57150c_42 100001) = (true, true, false) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第六条　居民委员会每届任期五年，届满应当及时举行换届选举。居民委员会成员可以连选连任。
居民委员会因特殊情况需要提前或者延期换届的，经居民会议或者居民代表会议讨论同意后，由街道办事处报县级人民政府批准，并由县级人民政府报同级人民代表大会常务委员会备案。提前或者延期换届选举一般不超过一年。
提前或者延期换届选举超过一年的，由街道办事处负责召集居民会议或者居民代表会议，推选居民选举委员会，依法举行换届选举。
数量上限 · 「不超过一年」
-/
def check_460ad363fe79_6 := ceilingMet 1
theorem rule_460ad363fe79_6 (actual : Nat) : check_460ad363fe79_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_460ad363fe79_6 0, check_460ad363fe79_6 1, check_460ad363fe79_6 2) = (true, true, false) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第十五条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
参加选举的居民的年龄计算以选举日为截止日期。
年满周岁 · 「年满十八周岁」
-/
def check_460ad363fe79_15 := floorMet 18
theorem rule_460ad363fe79_15 (actual : Nat) : check_460ad363fe79_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_460ad363fe79_15 17, check_460ad363fe79_15 18, check_460ad363fe79_15 19) = (false, true, true) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第二十八条　登记参加选举的居民凭本人有效证件领取选票。
选举采取无记名投票方式。选举会场和投票站应当设立秘密写票处和代书处。文盲或者因其他原因不能填写选票的，可以委托他人代写，代写人不得违背委托人的意愿。
登记参加选举的居民在选举期间不能直接投票的，可以书面委托本社区其他选民代为投票。每一选民接受委托不得超过三人，并应当按照委托人的意愿代为投票。受委托人不得再委托他人。候选人不得接受委托投票。居民选举委员会应当在选举前审核委托书，确认委托是否有效，并公布委托人和受委托人的名单。采取居民代表选举方式的，不实行委托投票。
参加投票的居民对候选人可以投赞成票、反对票或者弃权票，也可以另选本社区其他居民。
数量上限 · 「不得超过三人」
-/
def check_460ad363fe79_28 := ceilingMet 3
theorem rule_460ad363fe79_28 (actual : Nat) : check_460ad363fe79_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_460ad363fe79_28 2, check_460ad363fe79_28 3, check_460ad363fe79_28 4) = (true, true, false) := by decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文
第二十三条　污水处理设施因检修、大修等，需部分或全部停运的，应当提前九十个工作日，向城镇排水主管部门、生态环境主管部门报告。
城镇排水主管部门或者生态环境主管部门接到报告后，应当及时核查处理。
提前量 · 「提前九十个工作日」
-/
def check_54a1352e089c_23 := leadDifference 90
theorem rule_54a1352e089c_23 (actual : Nat) : check_54a1352e089c_23 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_54a1352e089c_23 89, check_54a1352e089c_23 90, check_54a1352e089c_23 91) = (-1, 0, 1) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第三十六条　没有取得基层法律服务工作者执业证的人员以基层法律服务工作者名义从事法律服务业务，或者未取得基层法律服务所执业许可的组织以基层法律服务所名义开展法律服务活动的，由县（市、区）人民政府司法行政部门责令停止非法执业，没收违法所得，并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_fa60f12b1b44_36 := scaledBand 1 5
theorem rule_fa60f12b1b44_36 (base paid : Nat) :
    check_fa60f12b1b44_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_fa60f12b1b44_36 101 100, check_fa60f12b1b44_36 101 101, check_fa60f12b1b44_36 101 505, check_fa60f12b1b44_36 101 506, check_fa60f12b1b44_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文
第十三条　停建通告发布后，项目法人或者项目主管部门应当会同工程占地和淹没区的县（市、区）人民政府开展实物调查工作。
规划设计单位受项目法人或者项目主管部门委托参与实物调查工作，并在调查工作完成后编制调查汇总成果。
调查者和权属人应当在实物调查结果文件上签字确认。县（市、区）人民政府应当在工程占地和淹没区的企事业单位、社区、农村集体经济组织的显著位置公示实物调查结果。公示期限不得少于七天。
市（州）人民政府移民管理机构、县（市、区）人民政府、项目法人或者项目主管部门、规划设计单位等参与实物调查的各方应当在调查汇总成果文件上签章确认，作为确定工程建设征地移民安置任务的依据。县（市、区）人民政府移民管理机构依据实物调查成果组织建档建卡。
数量下限 · 「不得少于七天」
-/
def check_eec87d4dc73c_13 := floorMet 7
theorem rule_eec87d4dc73c_13 (actual : Nat) : check_eec87d4dc73c_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_eec87d4dc73c_13 6, check_eec87d4dc73c_13 7, check_eec87d4dc73c_13 8) = (false, true, true) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第十五条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者，应当按照国家有关规定和监测规范设置监测点位和采样监测平台，进行自行监测或者委托具有相应资质的单位进行监测。原始监测记录保存期限不得少于五年。
地方人民政府生态环境主管部门应当依法采取动态抽查等形式对前款规定情形进行监督管理。
数量下限 · 「不得少于五年」
-/
def check_f8489137bad8_15 := floorMet 5
theorem rule_f8489137bad8_15 (actual : Nat) : check_f8489137bad8_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f8489137bad8_15 4, check_f8489137bad8_15 5, check_f8489137bad8_15 6) = (false, true, true) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第四十条　石化、有机化工、电子、装备制造、工业涂装、包装印刷、家具制造等产生含有挥发性有机物废气的企业，应当使用低挥发性有机物含量的原辅材料，并建立台账，记录生产原辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_f8489137bad8_40 := floorMet 5
theorem rule_f8489137bad8_40 (actual : Nat) : check_f8489137bad8_40 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f8489137bad8_40 4, check_f8489137bad8_40 5, check_f8489137bad8_40 6) = (false, true, true) := by decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文
第三十三条　违反本条例规定，盗伐天然林林木的，依法赔偿损失;责令补种盗伐株数10倍的树木，没收盗伐的树木或者变卖所得，并处盗伐树木价值5倍以上10倍以下的罚款。
滥伐天然林林木的，责令补种滥伐株数5倍的树木，并处滥伐树木价值3倍以上5倍以下的罚款。
倍数罚款 · 「5倍以上10倍以下的罚款」
-/
def check_0b15e21c1158_33 := scaledBand 5 10
theorem rule_0b15e21c1158_33 (base paid : Nat) :
    check_0b15e21c1158_33 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_0b15e21c1158_33 101 504, check_0b15e21c1158_33 101 505, check_0b15e21c1158_33 101 1010, check_0b15e21c1158_33 101 1011, check_0b15e21c1158_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文
第三十五条　违反本条例规定，开垦、采石、采砂、采土和从事种植、养殖、森林旅游等活动，致使天然林受到损坏的，依法赔偿损失；责令停止违法行为，补种毁坏株数1倍以上3倍以下的树木，可处毁坏树木价值3倍以上5倍以下的罚款。
倍数罚款 · 「3倍以上5倍以下的罚款」
-/
def check_0b15e21c1158_35 := scaledBand 3 5
theorem rule_0b15e21c1158_35 (base paid : Nat) :
    check_0b15e21c1158_35 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_0b15e21c1158_35 101 302, check_0b15e21c1158_35 101 303, check_0b15e21c1158_35 101 505, check_0b15e21c1158_35 101 506, check_0b15e21c1158_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文
第三十九条　违反本条例第二十八条规定的，责令停止生产，没收木材及其制品、加工设备和违法所得；可并处2万元以下的罚款。
罚款上限 · 「2万元以下的罚款」
-/
def check_0b15e21c1158_39 := ceilingMet 2000000
theorem rule_0b15e21c1158_39 (actual : Nat) : check_0b15e21c1158_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0b15e21c1158_39 1999999, check_0b15e21c1158_39 2000000, check_0b15e21c1158_39 2000001) = (true, true, false) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第二十八条　单位招用的农民合同制工人连续工作满1年、本单位已连续足额缴纳失业保险费1年以上、劳动合同期满未续订或者提前解除劳动合同的，由失业保险经办机构根据其工作时间长短，发给一次性生活补助费。计算补助费的期限，为在该单位累计缴费时间内每满1年工龄发给1个月补助费，但最长不得超过12个月。月补助费标准按照失业保险金标准的65%执行。
数量上限 · 「最长不得超过12个月」
-/
def check_de1a15ab58c6_28 := ceilingMet 12
theorem rule_de1a15ab58c6_28 (actual : Nat) : check_de1a15ab58c6_28 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_de1a15ab58c6_28 11, check_de1a15ab58c6_28 12, check_de1a15ab58c6_28 13) = (true, true, false) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第三十七条　不符合享受失业保险待遇条件，骗取失业保险金和其他失业保险待遇的，由失业保险经办机构责令其退还；情节严重的，由县级以上劳动保障行政部门处以骗取金额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_de1a15ab58c6_37 := scaledBand 1 3
theorem rule_de1a15ab58c6_37 (base paid : Nat) :
    check_de1a15ab58c6_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_de1a15ab58c6_37 101 100, check_de1a15ab58c6_37 101 101, check_de1a15ab58c6_37 101 303, check_de1a15ab58c6_37 101 304, check_de1a15ab58c6_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十一条　生产经营单位特种作业人员未按规定取得特种作业操作资格证书或者未持证上岗作业的，责令限期改正，可并处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_57de30009e03_71 := ceilingMet 20000
theorem rule_57de30009e03_71 (actual : Nat) : check_57de30009e03_71 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_57de30009e03_71 19999, check_57de30009e03_71 20000, check_57de30009e03_71 20001) = (true, true, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第二十二条　筹备设立宗教活动场所按照国家有关规定执行。
宗教活动场所的筹备设立申请获得批准后，方可开始该宗教活动场所的筹建事项。筹备期限由批准机关根据申请的类别确定，寺观教堂一般不超过五年，其他固定宗教活动处所一般不超过三年。
筹备设立申请获得批准后，未在规定期限内完成筹建的，由原审批机关检查评估后作出继续筹备设立或者终止筹备设立决定。
筹备设立的宗教活动场所在完成登记前不得开展宗教活动。
数量上限 · 「不超过五年」
-/
def check_41b71eea06fb_22 := ceilingMet 5
theorem rule_41b71eea06fb_22 (actual : Nat) : check_41b71eea06fb_22 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_41b71eea06fb_22 4, check_41b71eea06fb_22 5, check_41b71eea06fb_22 6) = (true, true, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第三十二条　宗教活动场所应当设立管理组织，实行民主管理。宗教活动场所管理组织的成员应当经民主协商推选，由宗教教职人员或者符合本宗教规定的主持宗教活动的其他人员、所在地信教公民代表等组成。管理组织的组成人员应当报县级人民政府宗教事务部门备案。宗教活动场所管理组织每届任期不超过五年。
数量上限 · 「不超过五年」
-/
def check_41b71eea06fb_32 := ceilingMet 5
theorem rule_41b71eea06fb_32 (actual : Nat) : check_41b71eea06fb_32 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_41b71eea06fb_32 4, check_41b71eea06fb_32 5, check_41b71eea06fb_32 6) = (true, true, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第七十五条　违反本条例规定，有下列情形之一的，由县级以上地方人民政府宗教事务部门会同有关部门依法予以取缔，有违法所得、非法财物的，没收违法所得和非法财物；违法所得无法确定的，处五万元以下的罚款；有违法房屋、构筑物的，由自然资源、住房城乡建设、文物等主管部门依法处理；有违反治安管理行为的，依法给予治安管理处罚：
（一）擅自设立宗教活动场所、宗教院校和宗教临时活动地点的；
（二）擅自异地重建、扩建宗教活动场所，或者在宗教活动场所内改建、新建建筑物的；
（三）擅自在寺观教堂外利用投影、灯光或者其他手段营造大型露天宗教影像、图像的。
罚款上限 · 「五万元以下的罚款」
-/
def check_41b71eea06fb_75 := ceilingMet 5000000
theorem rule_41b71eea06fb_75 (actual : Nat) : check_41b71eea06fb_75 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_41b71eea06fb_75 4999999, check_41b71eea06fb_75 5000000, check_41b71eea06fb_75 5000001) = (true, true, false) := by decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文
第五十三条　法定劳动年龄内的城市居民家庭成员均处于失业状态的，县级公共就业创业服务管理机构应当按照规定提供就业援助服务，确保该家庭至少一人实现就业。
数量下限 · 「至少一人」
-/
def check_d6911ad3f3a7_53 := floorMet 1
theorem rule_d6911ad3f3a7_53 (actual : Nat) : check_d6911ad3f3a7_53 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d6911ad3f3a7_53 0, check_d6911ad3f3a7_53 1, check_d6911ad3f3a7_53 2) = (false, true, true) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第四十条　用人单位按照规定应当参加工伤保险而未参加的，由社会保险行政部门责令限期参加并依法处理。用人单位未按时足额缴纳保险费的，由社会保险费征收机构责令其限期缴纳或者补足，并依法缴纳滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0b3ea3538ae3_40 := scaledBand 1 3
theorem rule_0b3ea3538ae3_40 (base paid : Nat) :
    check_0b3ea3538ae3_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0b3ea3538ae3_40 101 100, check_0b3ea3538ae3_40 101 101, check_0b3ea3538ae3_40 101 303, check_0b3ea3538ae3_40 101 304, check_0b3ea3538ae3_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第四十五条　以下人员可以参照本条例参加工伤保险，具体办法由省人民政府社会保险行政部门会同有关部门制定：
（一）已经达到或者超过法定退休年龄且未依法享受职工基本养老保险待遇的人员；
（二）由学校统一组织、实习单位按规定支付劳动报酬的年满十六周岁的参加实习工作的在校学生；
（三）在毕业实习期间的医学生和在住院医师等规范化培训期间的医学在读研究生；
（四）参加住院医师等规范化培训的社会学员；
（五）其他可以参照本条例参加工伤保险的人员。
年满周岁 · 「年满十六周岁」
-/
def check_0b3ea3538ae3_45 := floorMet 16
theorem rule_0b3ea3538ae3_45 (actual : Nat) : check_0b3ea3538ae3_45 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0b3ea3538ae3_45 15, check_0b3ea3538ae3_45 16, check_0b3ea3538ae3_45 17) = (false, true, true) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文
第三十三条　违反本条例第十二条规定，破坏广播电视设施，危害广播电台、电视台、有线广播电视台安全播出的，县级以上人民政府广播电视行政部门责令其停止违法活动，并处2万元以下的罚款；造成损害的，侵害人应当赔偿损失。
罚款上限 · 「2万元以下的罚款」
-/
def check_e334d9eded5e_33 := ceilingMet 2000000
theorem rule_e334d9eded5e_33 (actual : Nat) : check_e334d9eded5e_33 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e334d9eded5e_33 1999999, check_e334d9eded5e_33 2000000, check_e334d9eded5e_33 2000001) = (true, true, false) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文
第三十四条　违反本条例第十五条第二款、第十九条规定，未经批准擅自施工、安装广播电视传输覆盖网或擅自安装卫星电视地面接收设施的，县级以上人民政府广播电视行政部门可没收
其从事违法活动的工具、设备，责令其停止违法活动，对个人并处5000元以下，对单位并处2万元以下的罚款。
罚款上限 · 「2万元以下的罚款」
-/
def check_e334d9eded5e_34 := ceilingMet 2000000
theorem rule_e334d9eded5e_34 (actual : Nat) : check_e334d9eded5e_34 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e334d9eded5e_34 1999999, check_e334d9eded5e_34 2000000, check_e334d9eded5e_34 2000001) = (true, true, false) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文
第三十六条　违反本条例第十四条第四款、第二十三条规定的，县级以上人民政府广播电视行政部门可没收违法所得，对个人处1000元以下罚款，对单位处2万元以下罚款；对窃取有线广播电视信号的，并可没收接收装置。
罚款上限 · 「1000元以下罚款」
-/
def check_e334d9eded5e_36 := ceilingMet 100000
theorem rule_e334d9eded5e_36 (actual : Nat) : check_e334d9eded5e_36 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e334d9eded5e_36 99999, check_e334d9eded5e_36 100000, check_e334d9eded5e_36 100001) = (true, true, false) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文
第三十七条　违反本条例第二十五条规定的，由县级以上人民政府广播电视行政部门依法给子行政处分，并处2万元以下罚款；情节严重的，由原批准机关吊销许可证；违反治安管理规定的，由公安机关依法给子治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「2万元以下罚款」
-/
def check_e334d9eded5e_37 := ceilingMet 2000000
theorem rule_e334d9eded5e_37 (actual : Nat) : check_e334d9eded5e_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e334d9eded5e_37 1999999, check_e334d9eded5e_37 2000000, check_e334d9eded5e_37 2000001) = (true, true, false) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文
第二十六条　县级以上地方人民政府征兵办公室应当组织召开会议集体审定新兵，按照国家有关规定择优确定拟批准服现役的应征公民，并合理分配入伍去向。
县（市、区）人民政府征兵办公室应当按照国家有关规定及时向社会公示拟批准服现役的应征公民名单，公示期不少于五个工作日。
对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_426e0aff018a_26 := floorMet 5
theorem rule_426e0aff018a_26 (actual : Nat) : check_426e0aff018a_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_426e0aff018a_26 4, check_426e0aff018a_26 5, check_426e0aff018a_26 6) = (false, true, true) := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文
第二十三条　经常性督导可以采取随机听课、查阅资料、列席会议、座谈走访、问卷调查、校园巡视等方式进行，不得影响学校的正常教学秩序。对责任区内的学校实施经常性督导每学期不得少于两次。
经常性督导结束时，督学应当向被督导学校反馈情况并向教育督导机构提交教育督导报告；如需下达整改通知的，应当向教育督导机构提交书面建议，由教育督导机构下达整改通知书；发现违法违规办学行为、侵犯师生合法权益、危及师生生命安全隐患等情况应当及时督促学校和相关部门处理。
数量下限 · 「不得少于两次」
-/
def check_caffaa55116a_23 := floorMet 2
theorem rule_caffaa55116a_23 (actual : Nat) : check_caffaa55116a_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_caffaa55116a_23 1, check_caffaa55116a_23 2, check_caffaa55116a_23 3) = (false, true, true) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第二条　四川省行政区域内未成年人的保护，适用本条例。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_fc14fff78fca_2 := younger 18
theorem rule_fc14fff78fca_2 (actual : Nat) : check_fc14fff78fca_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_fc14fff78fca_2 17, check_fc14fff78fca_2 18, check_fc14fff78fca_2 19) = (true, false, false) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第十八条　未成年人的父母或者其他监护人不得使未满八周岁或者由于生理、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；不得使未满十六周岁的未成年人脱离监护单独生活。
未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的，应当委托具有照护能力的完全民事行为能力人代为照护，并通过电话、视频等方式与被委托人、未成年人至少每周联系交流一次，了解、关心未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任；无正当理由的，不得委托他人代为照护。
未满周岁 · 「未满八周岁」
-/
def check_fc14fff78fca_18 := younger 8
theorem rule_fc14fff78fca_18 (actual : Nat) : check_fc14fff78fca_18 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_fc14fff78fca_18 7, check_fc14fff78fca_18 8, check_fc14fff78fca_18 9) = (true, false, false) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第二十条　未成年人的父母或者其他监护人应当关注未成年人的生理、心理健康状况和未成年人情感需求、思想状况，及时沟通并给予正确指导，教导其珍爱生命、尊重生命；对有严重生理、心理问题的，应当及时求助专业机构和人员。
未成年人的父母或者其他监护人应当帮助未成年人树立正确的成才观，引导其培养广泛兴趣爱好、健康审美追求，保障未成年人休息、娱乐和体育锻炼的时间，每天校外体育活动时间不少于一小时。
数量下限 · 「不少于一小时」
-/
def check_fc14fff78fca_20 := floorMet 1
theorem rule_fc14fff78fca_20 (actual : Nat) : check_fc14fff78fca_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fc14fff78fca_20 0, check_fc14fff78fca_20 1, check_fc14fff78fca_20 2) = (false, true, true) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第四十条　学校、幼儿园应当制定完善应对自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件和意外伤害的预案，配备必要的应急救援设施设备，进行应急知识教育，定期开展应急演练提高未成年人的安全意识和自我保护能力。演练每学期不少于一次，确保未成年人掌握避险逃生的基本技能。
数量下限 · 「不少于一次」
-/
def check_fc14fff78fca_40 := floorMet 1
theorem rule_fc14fff78fca_40 (actual : Nat) : check_fc14fff78fca_40 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fc14fff78fca_40 0, check_fc14fff78fca_40 1, check_fc14fff78fca_40 2) = (false, true, true) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第五十条　任何组织或者个人不得招用未满十六周岁的未成年人，国家另有规定的除外。
营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所不得招用已满十六周岁的未成年人。
任何组织或者个人按照国家有关规定招用已满十六周岁的未成年人，应当严格执行国家在工种、劳动时间、劳动强度和保护措施等方面的规定。
未满周岁 · 「未满十六周岁」
-/
def check_fc14fff78fca_50 := younger 16
theorem rule_fc14fff78fca_50 (actual : Nat) : check_fc14fff78fca_50 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_fc14fff78fca_50 15, check_fc14fff78fca_50 16, check_fc14fff78fca_50 17) = (true, false, false) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第六十七条　信息处理者通过网络处理未成年人个人信息的，应当遵循合法、正当和必要的原则。处理不满十四周岁未成年人信息的，应当征得未成年人的父母或者其他监护人同意，但法律、行政法规另有规定的除外。
未经未成年人本人及其监护人同意，信息处理者不得向他人非法提供未成年人的个人信息。
信息处理者应当确保其掌握的未成年人个人信息安全，对知悉的未成年人隐私和个人信息应当予以保密。
未满周岁 · 「不满十四周岁」
-/
def check_fc14fff78fca_67 := younger 14
theorem rule_fc14fff78fca_67 (actual : Nat) : check_fc14fff78fca_67 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_fc14fff78fca_67 13, check_fc14fff78fca_67 14, check_fc14fff78fca_67 15) = (true, false, false) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第九十二条　依法履行临时监护职责的居民委员会、村民委员会或者民政部门，对临时监护的未成年人，可以采取委托亲属抚养、家庭寄养等临时生活照料方式，也可以按照程序交由未成年人救助保护机构或者儿童福利机构收留、抚养。
承担临时监护职责的机构和个人应当按照有关规定，做好未成年人生活照料、医疗救治和预防接种、教育、心理辅导、情感抚慰等工作，保护未成年人人身安全；必要时，可以要求公安机关出具告诫书或者依法向人民法院申请人身安全保护令。
需要公安机关查找未成年人父母或者其他监护人的，公安机关应当立即查找；六个月内查找不到的，应当向居民委员会、村民委员会或者民政部门提供最终查找结论，并协同开展后续处置工作。
临时监护的期限一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_fc14fff78fca_92 := ceilingMet 1
theorem rule_fc14fff78fca_92 (actual : Nat) : check_fc14fff78fca_92 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_fc14fff78fca_92 0, check_fc14fff78fca_92 1, check_fc14fff78fca_92 2) = (true, true, false) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第一百零五条　对本行政区域内未满十八周岁的外国人、无国籍人，依照《中华人民共和国未成年人保护法》和本条例有关规定予以保护。
未满周岁 · 「未满十八周岁」
-/
def check_fc14fff78fca_105 := younger 18
theorem rule_fc14fff78fca_105 (actual : Nat) : check_fc14fff78fca_105 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_fc14fff78fca_105 17, check_fc14fff78fca_105 18, check_fc14fff78fca_105 19) = (true, false, false) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第六条　村民委员会每届任期五年，届满应当及时举行换届选举。村民委员会成员可以连选连任。
村民委员会因特殊情况需要提前或者延期换届的，经村民会议或者村民代表会议讨论同意后，由乡、民族乡、镇人民政府报县级人民政府批准，并由县级人民政府报同级人民代表大会常务委员会备案。提前或者延期换届选举一般不超过一年。
提前或者延期换届选举超过一年的，由乡、民族乡、镇人民政府负责召集村民会议、村民代表会议或者各村民小组会议，推选村民选举委员会，依法举行换届选举。
数量上限 · 「不超过一年」
-/
def check_68b2532774be_6 := ceilingMet 1
theorem rule_68b2532774be_6 (actual : Nat) : check_68b2532774be_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_68b2532774be_6 0, check_68b2532774be_6 1, check_68b2532774be_6 2) = (true, true, false) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第十五条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
参加选举的村民的年龄计算以选举日为截止日期。
年满周岁 · 「年满十八周岁」
-/
def check_68b2532774be_15 := floorMet 18
theorem rule_68b2532774be_15 (actual : Nat) : check_68b2532774be_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_68b2532774be_15 17, check_68b2532774be_15 18, check_68b2532774be_15 19) = (false, true, true) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第二十四条　提名推荐为村民委员会成员候选人的人数符合规定差额数的，被提名推荐的候选人即为候选人。
提名推荐为村民委员会成员候选人的人数超过规定差额数的，村民选举委员会应当组织过半数登记参加选举的村民进行预选。预选以无记名投票、公开计票方式进行，按得票多少确定候选人名单。
村民委员会成员候选人名单应当在选举日的五日前按照主任、副主任、委员的职位张榜公布。经过预选的，同一职位的候选人按得票数由高到低排序；没有经过预选的，同一职位的候选人按姓氏笔画排序。
过半数 · 「过半数」
-/
def check_68b2532774be_24 := moreThanHalf
theorem rule_68b2532774be_24 (total yes : Nat) :
    check_68b2532774be_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_68b2532774be_24 6 3, check_68b2532774be_24 6 4, check_68b2532774be_24 5 3, check_68b2532774be_24 5 6, check_68b2532774be_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第三十条　登记参加选举的村民凭本人有效证件领取选票。
选举采取无记名投票方式。选举会场和投票站应当设立秘密写票处和代书处。文盲或者因其他原因不能填写选票的，可以委托他人代写，代写人不得违背委托人的意愿。
登记参加选举的村民在选举期间不能直接投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。每一村民接受委托不得超过三人，并应当按照委托人的意愿代为投票。受委托人不得再委托他人。候选人不得接受委托投票。村民选举委员会应当在选举前审核委托书，确认委托是否有效，并公布委托人和受委托人的名单。
参加投票的村民对候选人可以投赞成票、反对票或者弃权票，也可以另选本村其他村民。
数量上限 · 「不得超过三人」
-/
def check_68b2532774be_30 := ceilingMet 3
theorem rule_68b2532774be_30 (actual : Nat) : check_68b2532774be_30 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_68b2532774be_30 2, check_68b2532774be_30 3, check_68b2532774be_30 4) = (true, true, false) := by decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文
第二十一条　单位或个人在村镇规划区内和道路、河道两旁进行临时建设，应经乡级人民政府同意，并依法申请办理临时用地手续后，方可进行临时建设。
临时建筑物、构筑物的使用期限不得超过2年。确需延期的应重新报批。在批准的使用期满时，必须无条件自行拆除。在使用期限内，因国家建设需要拆除的，必须在规定期限内无条件自行拆除。
经批准临时使用的土地，不得建设永久性建筑物、构筑物或其他设施。
数量上限 · 「不得超过2年」
-/
def check_2ae89507143a_21 := ceilingMet 2
theorem rule_2ae89507143a_21 (actual : Nat) : check_2ae89507143a_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2ae89507143a_21 1, check_2ae89507143a_21 2, check_2ae89507143a_21 3) = (true, true, false) := by decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文
第四十四条　未按村镇规划审批程序或者未按批准的村镇选址建设意见书进行建设，尚能采取改正措施的，由县级人民政府建设行政主管部门责令限期改正，并对违法单位处5000元以下罚款，对主要责任人处
500元以下罚款；严重影响村镇规划的，责令停止建设，限期拆除或者没收违法建筑物、构筑物和其他设施。
村民未经批准或者违反村镇规划修建住宅的，由乡级人民政府责令其停止建设或者限期拆除；尚可采取措施的，责令其限期改正，并可对责任人处以500元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_2ae89507143a_44 := ceilingMet 500000
theorem rule_2ae89507143a_44 (actual : Nat) : check_2ae89507143a_44 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_2ae89507143a_44 499999, check_2ae89507143a_44 500000, check_2ae89507143a_44 500001) = (true, true, false) := by decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文
第四十五条　擅自在村镇规划区内广场、市场和车站等场所以及道路两旁修建临时建筑物、构筑物和其他设施的，由乡级人民政府责令限期拆除，并可处以500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_2ae89507143a_45 := ceilingMet 50000
theorem rule_2ae89507143a_45 (actual : Nat) : check_2ae89507143a_45 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_2ae89507143a_45 49999, check_2ae89507143a_45 50000, check_2ae89507143a_45 50001) = (true, true, false) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第十三条　地方标准实施后，其标准制定者应当根据科学技术的发展和市场需要适时进行复审，地方标准复审周期不超过5年；地方标准复审后，应当按规定重新公布并向国务院标准化行政主管部门备案。
企业标准实施后，其标准制定者应当根据科学技术的发展和市场需要每3年复审一次；当相关国家标准、行业标准、地方标准发布或调整后，企业产品标准应当及时进行复审，企业产品标准复审或者修订后应当重新备案。
数量上限 · 「不超过5年」
-/
def check_69bcf05b0150_13 := ceilingMet 5
theorem rule_69bcf05b0150_13 (actual : Nat) : check_69bcf05b0150_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_69bcf05b0150_13 4, check_69bcf05b0150_13 5, check_69bcf05b0150_13 6) = (true, true, false) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文
第二十七条　植物检疫证书，由省植物检疫机构按国务院农业农村主管部门、林业草原主管部门制定的格式统一印制。
植物检疫证书由专职植物检疫员签发，证书有效期不得超过30天。禁止伪造、涂改、买卖、转让植物检疫单证、印章、标志、封识。
数量上限 · 「不得超过30天」
-/
def check_e3255757ff90_27 := ceilingMet 30
theorem rule_e3255757ff90_27 (actual : Nat) : check_e3255757ff90_27 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_e3255757ff90_27 29, check_e3255757ff90_27 30, check_e3255757ff90_27 31) = (true, true, false) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文
第十三条　正常死亡者的遗体在殡仪馆或火葬场的保存期限，不得超过5日。逾期应经殡葬管理机构批准。
数量上限 · 「不得超过5日」
-/
def check_9ebfc8ee6000_13 := ceilingMet 5
theorem rule_9ebfc8ee6000_13 (actual : Nat) : check_9ebfc8ee6000_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_9ebfc8ee6000_13 4, check_9ebfc8ee6000_13 5, check_9ebfc8ee6000_13 6) = (true, true, false) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文
第三十条　违反本条例第十条规定的，由县（市、区）以上民政部门予以取缔，没收违法所得，并处1000元至5000元罚款。
违反本条例第二十五条规定的，由县级以上民政部门会同建设、土地行政管理部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_9ebfc8ee6000_30 := scaledBand 1 3
theorem rule_9ebfc8ee6000_30 (base paid : Nat) :
    check_9ebfc8ee6000_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9ebfc8ee6000_30 101 100, check_9ebfc8ee6000_30 101 101, check_9ebfc8ee6000_30 101 303, check_9ebfc8ee6000_30 101 304, check_9ebfc8ee6000_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文
第三十一条　违反本条例第二十二条第一款规定的，由县级以上民政部门会同工商行政管理部门予以没收，可以并处生产、销售金额1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_9ebfc8ee6000_31 := scaledBand 1 3
theorem rule_9ebfc8ee6000_31 (base paid : Nat) :
    check_9ebfc8ee6000_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9ebfc8ee6000_31 101 100, check_9ebfc8ee6000_31 101 101, check_9ebfc8ee6000_31 101 303, check_9ebfc8ee6000_31 101 304, check_9ebfc8ee6000_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文
第三十四条　违反本条例第二十六条规定的，由县级以上民政部门责令限期改正，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
违反本条例第十九条、第二十条、第二十一条规定的，由有关行政主管部门依法处理。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_9ebfc8ee6000_34 := scaledBand 1 3
theorem rule_9ebfc8ee6000_34 (base paid : Nat) :
    check_9ebfc8ee6000_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9ebfc8ee6000_34 101 100, check_9ebfc8ee6000_34 101 101, check_9ebfc8ee6000_34 101 303, check_9ebfc8ee6000_34 101 304, check_9ebfc8ee6000_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文
第十一条　报请批准的自治条例和单行条例，由省人民代表大会民族宗教委员会根据第九条第一款的规定和省人民代表大会常务委员会组成人员的审议意见，向常务委员会主任会议提出审查结果的报告和批准决定的草案，经常务委员会主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
省人民代表大会常务委员会会议审议中，对自治条例和单行条例有重要修改意见时，省人民代表大会民族宗教委员会应当会同省人民代表大会有关专门委员会根据这些重要修改意见与报请批准的民族自治地方人民代表大会常务委员会协商，在审查结果的报告中提出修改建议并予以说明。
过半数 · 「过半数」
-/
def check_b079fe003397_11 := moreThanHalf
theorem rule_b079fe003397_11 (total yes : Nat) :
    check_b079fe003397_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b079fe003397_11 6 3, check_b079fe003397_11 6 4, check_b079fe003397_11 5 3, check_b079fe003397_11 5 6, check_b079fe003397_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第十六条　自用船舶准载人数不得超过3人，并应当在船舶明显处设置全省统一制式的船铭牌。船铭牌应当与该自用船舶登记证书所登载的船舶所有人、驾船人员、限定的航行区域、准载
人数和准载货物重量一致。
数量上限 · 「不得超过3人」
-/
def check_034771c40f9d_16 := ceilingMet 3
theorem rule_034771c40f9d_16 (actual : Nat) : check_034771c40f9d_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_034771c40f9d_16 2, check_034771c40f9d_16 3, check_034771c40f9d_16 4) = (true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第四十一条　禁止在航道、港口水域内散漂竹、木或者其他物体。
在航道、港口水域内拖放竹、木排筏等物体，应当提前24小时报经航务海事管理机构批准，按照核定的时间、路线拖放，并采取必要的安全措施保障拖放安全。
提前量 · 「提前24小时」
-/
def check_034771c40f9d_41 := leadDifference 24
theorem rule_034771c40f9d_41 (actual : Nat) : check_034771c40f9d_41 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_034771c40f9d_41 23, check_034771c40f9d_41 24, check_034771c40f9d_41 25) = (-1, 0, 1) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第十六条　县级以上地方人民政府出让河道采砂权应当采用招标、拍卖、挂牌等公开出让方式，并采取措施防止形成砂石市场价格垄断。法律、法规另有规定的除外。
县级以上地方人民政府水行政主管部门组织实施河道采砂权出让时，应当根据河道采砂规划及年度实施方案编制出让方案，并报同级人民政府同意。
河道采砂权出让期限不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_eed328498255_16 := ceilingMet 3
theorem rule_eed328498255_16 (actual : Nat) : check_eed328498255_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_eed328498255_16 2, check_eed328498255_16 3, check_eed328498255_16 4) = (true, true, false) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第二十二条　河道采砂许可证的有效期限不得超过一年。河道采砂许可证有效期届满，可以按照本条例规定继续申请办理河道采砂许可证。
河道采砂许可证有效期届满或者累计采砂量达到河道采砂许可证规定的总量时，应当停止采砂作业，发证机关应当收回或者注销河道采砂许可证。
数量上限 · 「不得超过一年」
-/
def check_eed328498255_22 := ceilingMet 1
theorem rule_eed328498255_22 (actual : Nat) : check_eed328498255_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_eed328498255_22 0, check_eed328498255_22 1, check_eed328498255_22 2) = (true, true, false) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第三十四条　违反本条例第二十一条规定，不在采砂现场或者采砂机具上指定位置悬挂河道采砂许可证正本的，由县级以上地方人民政府水行政主管部门责令限期改正；拒不改正的，可处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_eed328498255_34 := ceilingMet 100000
theorem rule_eed328498255_34 (actual : Nat) : check_eed328498255_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_eed328498255_34 99999, check_eed328498255_34 100000, check_eed328498255_34 100001) = (true, true, false) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第三十六条　违反本条例第二十五条规定，不依法缴纳河道砂石资源费的，由县级以上地方人民政府水行政主管部门责令限期缴纳；逾期不缴纳的，处以河道砂石资源费金额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_eed328498255_36 := scaledBand 2 5
theorem rule_eed328498255_36 (base paid : Nat) :
    check_eed328498255_36 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_eed328498255_36 101 201, check_eed328498255_36 101 202, check_eed328498255_36 101 505, check_eed328498255_36 101 506, check_eed328498255_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文
第十九条　基础测绘成果应当定期更新，省级基础测绘成果更新周期不超过五年，市（州）、县（市、区）基础测绘成果更新周期不超过三年。
经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新。
数量上限 · 「不超过五年」
-/
def check_1e26ca2df728_19 := ceilingMet 5
theorem rule_1e26ca2df728_19 (actual : Nat) : check_1e26ca2df728_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_1e26ca2df728_19 4, check_1e26ca2df728_19 5, check_1e26ca2df728_19 6) = (true, true, false) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文
第四十七条　违反本条例第十四条第一款规定，侵占、损毁、拆除或者擅自移动相关基础测绘设施，或者从事危害基础测绘设施安全和使用效能活动的，由县级以上地方人民政府测绘地理信息主管部门责令限期改正，给予警告，可以并处二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二十万元以下的罚款」
-/
def check_1e26ca2df728_47 := ceilingMet 20000000
theorem rule_1e26ca2df728_47 (actual : Nat) : check_1e26ca2df728_47 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_1e26ca2df728_47 19999999, check_1e26ca2df728_47 20000000, check_1e26ca2df728_47 20000001) = (true, true, false) := by decide

end LocalLaw.Supplement
