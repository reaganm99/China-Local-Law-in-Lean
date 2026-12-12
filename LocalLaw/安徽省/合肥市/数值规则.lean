import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文
第二十七条　违反本条例第十六条第二款、第三款车辆行驶及停放的有关规定的，由三河镇人民政府对责任人给予警告，责令改正，并可处以50元以上200元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def fine_4028abcc61277793016127dda0a41c69 := inBand 5000 20000
theorem rule_4028abcc61277793016127dda0a41c69 (fen : Nat) :
    fine_4028abcc61277793016127dda0a41c69 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127dda0a41c69 4999, fine_4028abcc61277793016127dda0a41c69 5000, fine_4028abcc61277793016127dda0a41c69 20000, fine_4028abcc61277793016127dda0a41c69 20001) =
    (false, true, true, false) := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第二十三条　学校应当自学生人身伤害事故处理结束之日起十五日内将事故处理结果书面报告教育行政主管部门。重大伤害事故的处理结果，教育行政主管部门应当自事故处理结束之日起十五日内书面报告同级人民政府和上一级教育行政主管部门。
期限余量 · 「自事故处理结束之日起十五日内」
-/
def left_ff8080816ecb2302016ecfef18f71bb1 := remaining .day 15
theorem rule_ff8080816ecb2302016ecfef18f71bb1 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ecfef18f71bb1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ecb2302016ecfef18f71bb1 .day 14, left_ff8080816ecb2302016ecfef18f71bb1 .day 15, left_ff8080816ecb2302016ecfef18f71bb1 .day 16, left_ff8080816ecb2302016ecfef18f71bb1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第二十六条　市、县（市）区人民政府有关部门对于由一个部门审批的项目，除需现场勘验、专家论证、上报省和国家等事项外，应当即时办理；对由两个以上部门审批的项目，应当确定一个牵头单位并由牵头单位负责，实行联合办理和参与单位缺席、超时、不作为默认制。
行政机关应当自受理之日起三个工作日内将初步审查意见和全部申请材料报送上一级行政机关；上一级行政机关不得要求申请人重复提供申请材料。
新建、改建、扩建的建设工程应当实行竣工联合验收，验收的时间自受理之日起一般不得超过一个月。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_4028abcc61277793016128440aec0381 := remaining .workday 3
theorem rule_4028abcc61277793016128440aec0381 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128440aec0381 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016128440aec0381 .workday 2, left_4028abcc61277793016128440aec0381 .workday 3, left_4028abcc61277793016128440aec0381 .workday 4, left_4028abcc61277793016128440aec0381 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文
第九条　市、县（市）区人民政府及其有关部门应当按照国家有关规定简化企业开办手续。企业申请设立应当实行一窗受理、一网通办，有关事项应当在一个工作日内完成。
企业可以通过政务服务平台，一次办结企业登记、员工参保登记、住房公积金企业缴存登记、银行预约开户和公章、发票、税控设备免费申领等事项。
依托互联网和自助终端设备，推进企业设立智能审批，提升审批效率。
期限余量 · 「一个工作日内」
-/
def left_ff8081818c24da9e018c8a1f5ad167e9 := remaining .workday 1
theorem rule_ff8081818c24da9e018c8a1f5ad167e9 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c8a1f5ad167e9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818c24da9e018c8a1f5ad167e9 .workday 0, left_ff8081818c24da9e018c8a1f5ad167e9 .workday 1, left_ff8081818c24da9e018c8a1f5ad167e9 .workday 2, left_ff8081818c24da9e018c8a1f5ad167e9 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第四十九条　物业服务企业有下列行为之一的，由县（市）区物业管理部门或者有关部门予以处罚：
（一）违反本条例第二十一条第一款，未及时将物业承接查验档案资料复制报送街道办事处、乡镇人民政府的，由物业管理部门责令限期改正；
（二）违反本条例第二十六条第一款第（四）项规定，采取改换门禁、设置道闸限制业主进入小区等方式催交物业服务费的，由物业管理部门责令限期改正；逾期未改正的，处以五千元以上二万元以下的罚款；
（三）违反本条例第二十七条第一款第（三）项规定，未按照规定公开物业服务内容和标准、收费项目和标准的，由价格管理部门责令限期改正，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff80818187c296200187efd450eb73ff := inBand 100000 500000
theorem rule_ff80818187c296200187efd450eb73ff (fen : Nat) :
    fine_ff80818187c296200187efd450eb73ff fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818187c296200187efd450eb73ff 99999, fine_ff80818187c296200187efd450eb73ff 100000, fine_ff80818187c296200187efd450eb73ff 500000, fine_ff80818187c296200187efd450eb73ff 500001) =
    (false, true, true, false) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第三十二条　公共资源交易行政主管部门或者有关部门应当根据调查和取证情况，对投诉事项进行审查。投诉属实且交易活动存在违法行为的，应当依法处理。
公共资源交易行政主管部门或者有关部门处理投诉时，有权查阅、复制有关文件、资料，调查有关情况，有关单位和人员应当予以配合；必要时，可以责令暂停有关的公共资源交易活动，但暂停时间最长不得超过三十日。
公共资源交易行政主管部门或者有关部门应当自受理投诉之日起三十个工作日内作出书面处理决定；需要进行检验、检测、鉴定、专家评审的，所需时间不计算在内。
期限余量 · 「自受理投诉之日起三十个工作日内」
-/
def left_2c90e5b96e213d25016e24d29280002b := remaining .workday 30
theorem rule_2c90e5b96e213d25016e24d29280002b (used : Nat) :
    (∃ r : Int, left_2c90e5b96e213d25016e24d29280002b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_2c90e5b96e213d25016e24d29280002b .workday 29, left_2c90e5b96e213d25016e24d29280002b .workday 30, left_2c90e5b96e213d25016e24d29280002b .workday 31, left_2c90e5b96e213d25016e24d29280002b .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第十六条　申请养犬的个人、单位，应当按照要求提供相关资料。
公安机关应当自收到养犬申请之日起三个工作日内，对符合条件的予以登记并发放养犬登记证和标识；不符合条件的，不予以登记，并告知申请人十日内将犬只自行处理或者送交犬只收容场所。
公安机关应当制作统一的标识，注明养犬人和犬只的有关信息。
期限余量 · 「自收到养犬申请之日起三个工作日内」
-/
def left_ff808181844232f701844f8965713559 := remaining .workday 3
theorem rule_ff808181844232f701844f8965713559 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701844f8965713559 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181844232f701844f8965713559 .workday 2, left_ff808181844232f701844f8965713559 .workday 3, left_ff808181844232f701844f8965713559 .workday 4, left_ff808181844232f701844f8965713559 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文
第二十六条　违反本条例第十七条规定，餐饮经营者设置最低消费，或者以包间费、开瓶费等方式变相设置最低消费的，由市场监督管理部门责令改正，有违法所得的，可以处以违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a084f9de4436bd := inBand 100000 500000
theorem rule_ff8081819ff541ea01a084f9de4436bd (fen : Nat) :
    fine_ff8081819ff541ea01a084f9de4436bd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a084f9de4436bd 99999, fine_ff8081819ff541ea01a084f9de4436bd 100000, fine_ff8081819ff541ea01a084f9de4436bd 500000, fine_ff8081819ff541ea01a084f9de4436bd 500001) =
    (false, true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十一条　违反本条例第七条规定，未取得人力资源服务许可证从事职业中介活动的，由劳动行政主管部门依法予以取缔；有违法所得的，没收违法所得，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816ecb2302016ecfd6273012e5 := inBand 1000000 5000000
theorem rule_ff8080816ecb2302016ecfd6273012e5 (fen : Nat) :
    fine_ff8080816ecb2302016ecfd6273012e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016ecfd6273012e5 999999, fine_ff8080816ecb2302016ecfd6273012e5 1000000, fine_ff8080816ecb2302016ecfd6273012e5 5000000, fine_ff8080816ecb2302016ecfd6273012e5 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第二十三条　地下管线工程竣工后十五日内，地下管线建设单位应当持地下管线测量成果等资料向规划管理部门申请规划核实，规划管理部门应当自收到申请之日起三十日内予以核实；依附于道路建设的，由道路建设单位统一申请规划核实。未经核实或者经核实不符合规划审批要求的，不得组织竣工验收。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_2c90e5b967fb05d301681bb4aa100293 := remaining .day 30
theorem rule_2c90e5b967fb05d301681bb4aa100293 (used : Nat) :
    (∃ r : Int, left_2c90e5b967fb05d301681bb4aa100293 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b967fb05d301681bb4aa100293 .day 29, left_2c90e5b967fb05d301681bb4aa100293 .day 30, left_2c90e5b967fb05d301681bb4aa100293 .day 31, left_2c90e5b967fb05d301681bb4aa100293 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第二十七条　违反本条例第十条第二款规定，入廊管线单位在已建设地下综合管廊区域的管线需要更新但未按照规划入廊的，由城乡建设行政主管部门责令改正；逾期未改正的，由城市管理部门或者其他负有监督管理职责的部门处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818b6b8423018b847d11b2529c := inBand 1000000 5000000
theorem rule_ff8081818b6b8423018b847d11b2529c (fen : Nat) :
    fine_ff8081818b6b8423018b847d11b2529c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b6b8423018b847d11b2529c 999999, fine_ff8081818b6b8423018b847d11b2529c 1000000, fine_ff8081818b6b8423018b847d11b2529c 5000000, fine_ff8081818b6b8423018b847d11b2529c 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第四十七条　建设单位应当在建设工程竣工验收后六个月内向城乡规划主管部门报送竣工验收资料。
对报送资料齐全的建设工程，城乡规划主管部门应当自受理之日起十个工作日内完成对建设工程竣工验收资料的查验，查验合格的，应当出具查验合格证明文件。
未取得查验合格证明文件的建设工程，不得交付使用，房屋登记部门不予办理房屋登记。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_4028abcc612777930161283e68517de5 := remaining .workday 10
theorem rule_4028abcc612777930161283e68517de5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283e68517de5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161283e68517de5 .workday 9, left_4028abcc612777930161283e68517de5 .workday 10, left_4028abcc612777930161283e68517de5 .workday 11, left_4028abcc612777930161283e68517de5 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第三十五条　用户应当按照规定支付水费，自合同约定的支付水费之日起三十日内未支付水费的，城市供水单位应当予以催告。
用户经催告逾期三十日未支付水费的，城市供水单位可以按照合同约定收取违约金，对经催告在合理期限内仍不支付水费和违约金的用户，可以按照国家规定的程序停止供水。
被停止供水的用户按照规定支付全部拖欠水费及违约金后，城市供水单位应当及时恢复供水。
期限余量 · 「自合同约定的支付水费之日起三十日内」
-/
def left_ff808181971b89730197521e9dd929e4 := remaining .day 30
theorem rule_ff808181971b89730197521e9dd929e4 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197521e9dd929e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b89730197521e9dd929e4 .day 29, left_ff808181971b89730197521e9dd929e4 .day 30, left_ff808181971b89730197521e9dd929e4 .day 31, left_ff808181971b89730197521e9dd929e4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第四十九条　被扣押的物品属于非法的，应当移送有关部门处理。
被扣押的物品易腐烂、变质的，有关行政主管部门应当及时通知当事人在二日内到指定地点接受处理；逾期不接受处理的，可以在登记后依法拍卖或者变卖。
解除扣押后，有关行政主管部门应当及时通知当事人认领。当事人逾期不认领或者难以查明的，有关行政主管部门应当及时通过其部门政务网站等公开的媒体发布认领公告，自公告发布之日起六十日内无人认领的，有关行政主管部门应当依法予以处置。
期限余量 · 「自公告发布之日起六十日内」
-/
def left_4028abcc61277793016127d962071847 := remaining .day 60
theorem rule_4028abcc61277793016127d962071847 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d962071847 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127d962071847 .day 59, left_4028abcc61277793016127d962071847 .day 60, left_4028abcc61277793016127d962071847 .day 61, left_4028abcc61277793016127d962071847 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第三十七条　有下列行为之一的，由绿化行政主管部门予以处罚：
（一）违反本条例第十三条规定，建设项目竣工后未达到规定的绿地率标准的，责令限期改正；逾期不改正的，依法予以处罚。
（二）违反本条例第二十二条第二款规定，工程建设项目的配套绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
（三）违反本条例第二十八条规定，养护单位未按照养护技术标准进行养护的，责令限期改正，逾期不改正的，处以二千元以上一万元以下的罚款。
（四）违反本条例第二十九条规定，擅自占用城市绿化用地的，责令限期退还、恢复原状，可以并处所占绿地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当负赔偿责任。
（五）违反本条例第三十二条第一款规定，擅自砍伐、移植树木的，责令停止违法行为，按照规定补植树木或者采取其他补救措施，并处以每棵两千元以上一万元以下的罚款；造成其他损失的，应当承担赔偿责任。
（六）违反本条例第三十三条第二款规定，损害古树名木正常生长的，处以一千元以上五千元以下罚款；擅自移植、砍伐古树名木，或者致使古树名木枯死的，处以古树名木价值一倍以上五倍以下的罚款；造成其他损失的，应当承担赔偿责任。
（七）违反本条例第三十五条规定，损坏城市绿化及其设施的，责令限期改正，赔偿损失，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080816ecb2302016ecfa64f6410ed := inBand 100000 500000
theorem rule_ff8080816ecb2302016ecfa64f6410ed (fen : Nat) :
    fine_ff8080816ecb2302016ecfa64f6410ed fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816ecb2302016ecfa64f6410ed 99999, fine_ff8080816ecb2302016ecfa64f6410ed 100000, fine_ff8080816ecb2302016ecfa64f6410ed 500000, fine_ff8080816ecb2302016ecfa64f6410ed 500001) =
    (false, true, true, false) := by decide

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文
第二十三条　违反本条例第十八条规定，有下列行为之一的，由市城乡建设行政主管部门责令改正，并处以罚款：
（一）新建、改建、扩建工程未按照规定配套建设相应的节约用水设施的；
（二）节约用水设施投入使用后，未加强维护管理，造成节约用水设施不能正常运行的。
有前款第一项行为的，处以五万元以上十万元以下的罚款；有前款第二项行为的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817a9a3557017aa28f39f927a2 := inBand 1000000 3000000
theorem rule_ff8081817a9a3557017aa28f39f927a2 (fen : Nat) :
    fine_ff8081817a9a3557017aa28f39f927a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817a9a3557017aa28f39f927a2 999999, fine_ff8081817a9a3557017aa28f39f927a2 1000000, fine_ff8081817a9a3557017aa28f39f927a2 3000000, fine_ff8081817a9a3557017aa28f39f927a2 3000001) =
    (false, true, true, false) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第二十九条　市交通运输行政主管部门和城市轨道交通建设运营单位应当分别公布投诉电话，接受乘客投诉，并自受理投诉之日起十五个工作日内将处理结果告知乘客。
乘客对城市轨道交通建设运营单位处理结果有异议的，可以向市交通运输行政主管部门投诉。市交通运输行政主管部门应当自受理乘客投诉之日起十五个工作日内作出答复。
期限余量 · 「自受理乘客投诉之日起十五个工作日内」
-/
def left_ff8080816fbc57c1016fcae0912d173f := remaining .workday 15
theorem rule_ff8080816fbc57c1016fcae0912d173f (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcae0912d173f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816fbc57c1016fcae0912d173f .workday 14, left_ff8080816fbc57c1016fcae0912d173f .workday 15, left_ff8080816fbc57c1016fcae0912d173f .workday 16, left_ff8080816fbc57c1016fcae0912d173f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第四十条　违反本条例第二十一条规定，因重大设备事故不能正常供热时，供热企业未立即组织抢修或者未及时通知受到影响用户的，由城乡建设行政主管部门责令限期改正；逾期未改正的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff80808176f4df3701773d7cbfb15dc2 := inBand 500000 2000000
theorem rule_ff80808176f4df3701773d7cbfb15dc2 (fen : Nat) :
    fine_ff80808176f4df3701773d7cbfb15dc2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808176f4df3701773d7cbfb15dc2 499999, fine_ff80808176f4df3701773d7cbfb15dc2 500000, fine_ff80808176f4df3701773d7cbfb15dc2 2000000, fine_ff80808176f4df3701773d7cbfb15dc2 2000001) =
    (false, true, true, false) := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文
第二十八条　违反本条例第七条第二款规定，向大气排放污染物的浓度超过规定排放标准的，由市、县（市）区人民政府生态环境主管部门责令停止排污或者限制生产、停业整治，处以二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff54a6401a084f91b561006 := inBand 20000000 100000000
theorem rule_ff8081819ff54a6401a084f91b561006 (fen : Nat) :
    fine_ff8081819ff54a6401a084f91b561006 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a084f91b561006 19999999, fine_ff8081819ff54a6401a084f91b561006 20000000, fine_ff8081819ff54a6401a084f91b561006 100000000, fine_ff8081819ff54a6401a084f91b561006 100000001) =
    (false, true, true, false) := by decide

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文
第四十二条　违反本条例第二十三条第二款规定，未经依法批准改变居家养老服务设施用途的，由市、县（市）区民政行政主管部门责令限期改正，给予警告；有违法所得的，没收违法所得；逾期不改正的，责令其退还补贴资金及有关费用；情节严重的，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081818b6b8423018b84788b41526c := inBand 500000 3000000
theorem rule_ff8081818b6b8423018b84788b41526c (fen : Nat) :
    fine_ff8081818b6b8423018b84788b41526c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818b6b8423018b84788b41526c 499999, fine_ff8081818b6b8423018b84788b41526c 500000, fine_ff8081818b6b8423018b84788b41526c 3000000, fine_ff8081818b6b8423018b84788b41526c 3000001) =
    (false, true, true, false) := by decide

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文
第十八条　工会实施劳动法律监督应当遵循下列程序：
（一）立案。对举报或者投诉即时进行登记并审查，符合条件的，自登记之日起3个工作日内立案。
（二）调查。对已经立案的，应当及时进行调查，听取用人单位的陈述，查阅、收集有关资料，应当在15个工作日内提出书面调查意见。
（三）处理。经调查核实，用人单位有违反劳动法律、法规行为的，工会可以发出《工会劳动法律监督意见书》，用人单位应当在15个工作日内进行处理，并将处理情况书面告知工会。
用人单位拒不改正或者不答复的，市、县区、开发区工会应当向有关行政部门发出《工会劳动法律监督建议书》，有关行政部门在收到监督建议书后，应当在15个工作日内进行处理，并将处理情况书面告知工会。
（四）督促。工会发出《工会劳动法律监督建议书》、《工会劳动法律监督意见书》后，应当及时了解有关情况，督促有关行政部门和用人单位依法处理。
（五）结案。对举报或者投诉的案件，用人单位已经改正或者有关行政部门已经作出处理的，应当在3个工作日内将办理结果告知举报人或者投诉人。
期限余量 · 「自登记之日起3个工作日内」
-/
def left_4028abcc61277793016127deee671dc0 := remaining .workday 3
theorem rule_4028abcc61277793016127deee671dc0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127deee671dc0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127deee671dc0 .workday 2, left_4028abcc61277793016127deee671dc0 .workday 3, left_4028abcc61277793016127deee671dc0 .workday 4, left_4028abcc61277793016127deee671dc0 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第五十六条　违反本条例第五十条第一款规定，损坏各类环境卫生设施及其附属设施的，由城市管理部门责令恢复原状，并可以处以五百元以上一千元以下的罚款；擅自拆除环境卫生设施或者未按照批准的拆迁方案进行拆迁的，由城市管理部门责令停止违法行为，限期清理或者采取其他补救措施，并可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a084f95c802a38 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a084f95c802a38 (fen : Nat) :
    fine_ff8081819ff54ab801a084f95c802a38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a084f95c802a38 99999, fine_ff8081819ff54ab801a084f95c802a38 100000, fine_ff8081819ff54ab801a084f95c802a38 500000, fine_ff8081819ff54ab801a084f95c802a38 500001) =
    (false, true, true, false) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文
第四十一条　城市照明设施与附近树木的距离不得小于1米。因自然生长而不符合安全距离或影响照明效果的树木，由市政管理部门与园林管理部门协商后修剪。
因不可抗力致使树木危及城市照明设施安全的，市政管理部门可以先行修剪，并在10日内到园林管理部门补办手续。
期限余量 · 「10日内」
-/
def left_4028abcc612777930161283f6f0c7eea := remaining .day 10
theorem rule_4028abcc612777930161283f6f0c7eea (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283f6f0c7eea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161283f6f0c7eea .day 9, left_4028abcc612777930161283f6f0c7eea .day 10, left_4028abcc612777930161283f6f0c7eea .day 11, left_4028abcc612777930161283f6f0c7eea .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第三十三条　违反本条例第十一条第一款规定，工程施工单位未按照规定处理建筑垃圾的，由城市管理主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819dba131e019dd81aa4f0678f := inBand 10000000 100000000
theorem rule_ff8081819dba131e019dd81aa4f0678f (fen : Nat) :
    fine_ff8081819dba131e019dd81aa4f0678f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819dba131e019dd81aa4f0678f 9999999, fine_ff8081819dba131e019dd81aa4f0678f 10000000, fine_ff8081819dba131e019dd81aa4f0678f 100000000, fine_ff8081819dba131e019dd81aa4f0678f 100000001) =
    (false, true, true, false) := by decide

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文
第三十四条　违反本条例第十五条第五项规定，驾驶巡游出租汽车拒载的，由交通运输管理部门责令改正，并处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff541ea01a084f999fb36b3 := inBand 10000 50000
theorem rule_ff8081819ff541ea01a084f999fb36b3 (fen : Nat) :
    fine_ff8081819ff541ea01a084f999fb36b3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a084f999fb36b3 9999, fine_ff8081819ff541ea01a084f999fb36b3 10000, fine_ff8081819ff541ea01a084f999fb36b3 50000, fine_ff8081819ff541ea01a084f999fb36b3 50001) =
    (false, true, true, false) := by decide

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文
第二十二条　任何单位、个人在生产、建设中发现文物，不得藏匿、损毁、哄抢、私分，应当立即停工并保护好现场，同时向当地文物行政主管部门或者公安机关报告，文物行政主管部门或者公安机关应当在二十四小时以内前往处理，文物行政主管部门应当在五个工作日内提出处理意见。
期限余量 · 「五个工作日内」
-/
def left_4028abcc612777930161288ae68e419c := remaining .workday 5
theorem rule_4028abcc612777930161288ae68e419c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288ae68e419c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161288ae68e419c .workday 4, left_4028abcc612777930161288ae68e419c .workday 5, left_4028abcc612777930161288ae68e419c .workday 6, left_4028abcc612777930161288ae68e419c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文
第三十条　违反本条例第十四条第二款规定，擅自设置或者撤除机动车路内停车泊位的，由公安机关交通管理部门责令限期改正，并处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181927f12760196616e7b7744f9 := inBand 20000 100000
theorem rule_ff808181927f12760196616e7b7744f9 (fen : Nat) :
    fine_ff808181927f12760196616e7b7744f9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f12760196616e7b7744f9 19999, fine_ff808181927f12760196616e7b7744f9 20000, fine_ff808181927f12760196616e7b7744f9 100000, fine_ff808181927f12760196616e7b7744f9 100001) =
    (false, true, true, false) := by decide

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文
第九条　市生态环境行政主管部门应当会同有关部门建立机动车和非道路移动机械排放污染投诉举报制度，并公布举报电话、电子邮箱等。
对涉及机动车和非道路移动机械排放污染的投诉举报，生态环境行政主管部门应当在七日内依法予以处理，公安、交通运输等部门应当予以配合。
举报事项经查证属实的，有关部门应当按照规定对举报人给予奖励。
期限余量 · 「七日内」
-/
def left_ff8081819ff54a6401a084f8bb591004 := remaining .day 7
theorem rule_ff8081819ff54a6401a084f8bb591004 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a084f8bb591004 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff54a6401a084f8bb591004 .day 6, left_ff8081819ff54a6401a084f8bb591004 .day 7, left_ff8081819ff54a6401a084f8bb591004 .day 8, left_ff8081819ff54a6401a084f8bb591004 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文
第二十六条　违反本条例第十一条第二项、第三项、第四项规定的，责令其停止违法行为，限期采取补救措施，并处以五万元以下的罚款，有违法所得的,没收违法所得;
造成损失的,依法承担赔偿责任。
违反第十一条第五项、第七项规定的,责令停止违法行为,采取其他补救措施,并处以一万元以上五万元以下的罚款;应当给予治安管理处罚的,由公安机关依照治安管理处罚法的规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161283fb11b7f2d := inBand 1000000 5000000
theorem rule_4028abcc612777930161283fb11b7f2d (fen : Nat) :
    fine_4028abcc612777930161283fb11b7f2d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161283fb11b7f2d 999999, fine_4028abcc612777930161283fb11b7f2d 1000000, fine_4028abcc612777930161283fb11b7f2d 5000000, fine_4028abcc612777930161283fb11b7f2d 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第八条　排放水污染物应当符合国家或者地方规定的水污染物排放标准，符合重点水污染物排放总量控制指标。
违反前款规定的，由市、县（市）区人民政府生态环境主管部门责令改正，处以十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
供水、供电、供气等有关单位应当依法予以配合，并落实相应措施。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a084f8273c0ffa := inBand 10000000 100000000
theorem rule_ff8081819ff54a6401a084f8273c0ffa (fen : Nat) :
    fine_ff8081819ff54a6401a084f8273c0ffa fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a084f8273c0ffa 9999999, fine_ff8081819ff54a6401a084f8273c0ffa 10000000, fine_ff8081819ff54a6401a084f8273c0ffa 100000000, fine_ff8081819ff54a6401a084f8273c0ffa 100000001) =
    (false, true, true, false) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文
第二十四条　取水单位或者个人应当自接到水行政主管部门的缴费通知书之日起七日内缴纳水资源费。因特殊原因不能按期缴纳的，可以自收到缴费通知书起七日内向水行政主管部门申请缓缴；水行政主管部门应当自收到缓缴申请之日起五个工作日内作出书面决定并通知申请人；期满未作出决定的，视为同意，但缓缴最长期限不得超过九十日。
水资源费及滞纳金由水行政主管部门统一征收，纳入同级财政预算管理，专户储存，专项用于水资源的开发、利用、节约、保护和管理等，不得挪作他用。
期限余量 · 「自接到水行政主管部门的缴费通知书之日起七日内」
-/
def left_ff8080816ecb2302016ecfe7cf471553 := remaining .day 7
theorem rule_ff8080816ecb2302016ecfe7cf471553 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ecfe7cf471553 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816ecb2302016ecfe7cf471553 .day 6, left_ff8080816ecb2302016ecfe7cf471553 .day 7, left_ff8080816ecb2302016ecfe7cf471553 .day 8, left_ff8080816ecb2302016ecfe7cf471553 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文
第三十七条　违反本条例第二十条第一款规定，填堵河道的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808175265dd401761ced99bd4024 := inBand 1000000 5000000
theorem rule_ff80808175265dd401761ced99bd4024 (fen : Nat) :
    fine_ff80808175265dd401761ced99bd4024 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd401761ced99bd4024 999999, fine_ff80808175265dd401761ced99bd4024 1000000, fine_ff80808175265dd401761ced99bd4024 5000000, fine_ff80808175265dd401761ced99bd4024 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第五十四条　违反本条例第二十七条规定，施工单位未设置符合规定的消防车通道、临时消防给水设施，或者未保持消防车通道畅通、配备必要的灭火器材，或者施工现场搭建临时建筑物、构筑物不符合消防技术标准，存在火灾隐患的，由消防救援机构责令限期改正；逾期不改正的，处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff80818185c453880185c78a0e0306d9 := inBand 500000 5000000
theorem rule_ff80818185c453880185c78a0e0306d9 (fen : Nat) :
    fine_ff80818185c453880185c78a0e0306d9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818185c453880185c78a0e0306d9 499999, fine_ff80818185c453880185c78a0e0306d9 500000, fine_ff80818185c453880185c78a0e0306d9 5000000, fine_ff80818185c453880185c78a0e0306d9 5000001) =
    (false, true, true, false) := by decide

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文
第十五条　违反本规定第五条第三款规定，物业服务企业、宾馆、酒店等单位，对服务区域违反规定燃放烟花爆竹行为不劝阻、不举报的，由公安机关处以一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_4028abcc612777930161288ae2344198 := inBand 100000 200000
theorem rule_4028abcc612777930161288ae2344198 (fen : Nat) :
    fine_4028abcc612777930161288ae2344198 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc612777930161288ae2344198 99999, fine_4028abcc612777930161288ae2344198 100000, fine_4028abcc612777930161288ae2344198 200000, fine_4028abcc612777930161288ae2344198 200001) =
    (false, true, true, false) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文
第三十九条　违反本条例第二十条第（四）项规定，瓶装液化石油气经营企业的配送车辆未悬挂或者喷涂警示标志，或者悬挂喷涂的警示标志不符合国家标准要求的，由城市管理部门责令改正，逾期不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081818073c85f0180747d968d124d := inBand 100000 500000
theorem rule_ff8081818073c85f0180747d968d124d (fen : Nat) :
    fine_ff8081818073c85f0180747d968d124d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818073c85f0180747d968d124d 99999, fine_ff8081818073c85f0180747d968d124d 100000, fine_ff8081818073c85f0180747d968d124d 500000, fine_ff8081818073c85f0180747d968d124d 500001) =
    (false, true, true, false) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文
第三十二条　违反本办法第二十五条规定，在规定的营业地点、区域外揽客、兜售商品或者在景物周围圈占摄影位置的，由城市管理行政执法部门责令改正，并处50元以上200元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def fine_4028abcc612777930161283e4e757dca := inBand 5000 20000
theorem rule_4028abcc612777930161283e4e757dca (fen : Nat) :
    fine_4028abcc612777930161283e4e757dca fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161283e4e757dca 4999, fine_4028abcc612777930161283e4e757dca 5000, fine_4028abcc612777930161283e4e757dca 20000, fine_4028abcc612777930161283e4e757dca 20001) =
    (false, true, true, false) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文
第三十条　违反本条例第十六条规定，未将生活垃圾投放至规定收集容器的，由城市管理行政主管部门责令改正；情节严重的，对个人处以二百元以下的罚款，对单位处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808081752b7d4301754a31cacc1ad4 := inBand 5000000 50000000
theorem rule_ff808081752b7d4301754a31cacc1ad4 (fen : Nat) :
    fine_ff808081752b7d4301754a31cacc1ad4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808081752b7d4301754a31cacc1ad4 4999999, fine_ff808081752b7d4301754a31cacc1ad4 5000000, fine_ff808081752b7d4301754a31cacc1ad4 50000000, fine_ff808081752b7d4301754a31cacc1ad4 50000001) =
    (false, true, true, false) := by decide

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文
第十九条　统计行政主管部门负责审定、公布、出版本地区的基本统计资料，并及时发布统计公报以及其他各类统计资料。
市、县（市）区人民政府各部门公开发布本部门、本系统的统计资料，应当与统计行政主管部门认可的有关资料相一致，并自公布之日起十日内报统计行政主管部门备案。
宣传和新闻、出版单位需要发表尚未公布的国民经济和社会发展基本统计资料，应当经同级统计行政主管部门核准，所发表的统计资料应当注明提供单位。
期限余量 · 「自公布之日起十日内」
-/
def left_ff8080816ecb2302016ecfebca2316ea := remaining .day 10
theorem rule_ff8080816ecb2302016ecfebca2316ea (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ecfebca2316ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816ecb2302016ecfebca2316ea .day 9, left_ff8080816ecb2302016ecfebca2316ea .day 10, left_ff8080816ecb2302016ecfebca2316ea .day 11, left_ff8080816ecb2302016ecfebca2316ea .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第十二条　市、县（市）、区人民政府规划主管部门对民用建筑项目进行规划审查时，应当就建设工程设计方案是否符合绿色建筑等级和技术指标同步征求城乡建设行政主管部门的意见；城乡建设行政主管部门应当自收到征求意见材料之日起十个工作日内提出意见。
应当执行绿色建筑标准的项目，不能满足绿色建筑强制性标准的，不得核发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起十个工作日内」
-/
def left_4028abcc612777930161281e18f65f65 := remaining .workday 10
theorem rule_4028abcc612777930161281e18f65f65 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281e18f65f65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161281e18f65f65 .workday 9, left_4028abcc612777930161281e18f65f65 .workday 10, left_4028abcc612777930161281e18f65f65 .workday 11, left_4028abcc612777930161281e18f65f65 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第五十五条　违反本条例第二十二条、第二十三条规定，影响道路交通安全，有下列情形之一的，由公安机关交通管理部门责令行为人停止违法行为；有第一项、第五项行为的，可以并处二百元以上一千元以下罚款：
（一）未征得公安机关交通管理部门的同意，占用、挖掘道路的;
（二）施工单位未在施工路段两端设置明显的安全警示标志和安全防护措施或者未在绕行处设置标志的；
（三）道路作业单位在道路上进行维修、养护、清扫、绿化等作业时，未采取必要的交通安全防护措施，未使用喷涂或者粘贴有醒目反光材料车辆的；
（四）施工完毕后，未经道路主管部门和公安机关交通管理部门验收合格，即恢复通行的；
（五）道路作业单位在高架道路、立交桥、下穿道路等特殊路段进行作业，未征得公安机关交通管理部门同意的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc612777930161284603bd0539 := inBand 20000 100000
theorem rule_4028abcc612777930161284603bd0539 (fen : Nat) :
    fine_4028abcc612777930161284603bd0539 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161284603bd0539 19999, fine_4028abcc612777930161284603bd0539 20000, fine_4028abcc612777930161284603bd0539 100000, fine_4028abcc612777930161284603bd0539 100001) =
    (false, true, true, false) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第二十四条　互联网租赁非机动车运营企业应当遵循总量调控和动态管理机制要求，有序投放和回收车辆。
新增车辆的，互联网租赁非机动车运营企业应当在投放运营前三十日，向交通运输部门报送车辆投放方案。
回收车辆的，互联网租赁非机动车运营企业应当自收到交通运输部门通知之日起三十日内，完成相关车辆回收工作。
期限余量 · 「自收到交通运输部门通知之日起三十日内」
-/
def left_ff808181844230ec01844f848b5e305f := remaining .day 30
theorem rule_ff808181844230ec01844f848b5e305f (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01844f848b5e305f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec01844f848b5e305f .day 29, left_ff808181844230ec01844f848b5e305f .day 30, left_ff808181844230ec01844f848b5e305f .day 31, left_ff808181844230ec01844f848b5e305f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文
第二十九条　  
市、县（区）人民政府提出的财政决算草案报告经本级人大常委会批准后，本级人民政府财政部门应当自批准之日起20日内向各部门批复决算，并及时将批复汇总表报本级人大常委会备案。
期限余量 · 「自批准之日起20日内」
-/
def left_4028abcc612777930161283825ae779e := remaining .day 20
theorem rule_4028abcc612777930161283825ae779e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283825ae779e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161283825ae779e .day 19, left_4028abcc612777930161283825ae779e .day 20, left_4028abcc612777930161283825ae779e .day 21, left_4028abcc612777930161283825ae779e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
