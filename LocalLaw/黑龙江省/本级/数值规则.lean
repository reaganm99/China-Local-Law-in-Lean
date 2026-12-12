import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第三十条　为侵犯专利权、假冒他人专利、冒充专利提供便利条件并造成严重后果的，由专利管理部门处以二千元以上一万元以下的罚款。有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127f018652fe2 := inBand 200000 1000000
theorem rule_4028abcc61277793016127f018652fe2 (fen : Nat) :
    fine_4028abcc61277793016127f018652fe2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f018652fe2 199999, fine_4028abcc61277793016127f018652fe2 200000, fine_4028abcc61277793016127f018652fe2 1000000, fine_4028abcc61277793016127f018652fe2 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文
第三十六条　违反本条例第八条规定，在地质公园进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由管委会没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对地质公园造成破坏的，可以处以三百元以上一万元以下的罚款。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf89b036558c := inBand 30000 1000000
theorem rule_ff8080816eb1afb8016ebf89b036558c (fen : Nat) :
    fine_ff8080816eb1afb8016ebf89b036558c fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf89b036558c 29999, fine_ff8080816eb1afb8016ebf89b036558c 30000, fine_ff8080816eb1afb8016ebf89b036558c 1000000, fine_ff8080816eb1afb8016ebf89b036558c 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文
第七条　监督检查检验结果应当告知被检查者。被检查者对检验结果有异议的，可以自收到检验结果之日起15日内向实施监督检查的产品质量监督部门或者其上一级产品质量监督部门提出书面复检申请，产品质量监督部门应当在10日内作出复检结论；复检时间需要延长的特定产品目录，由省产品质量监督部门制定。\
在申请复检期间，有异议的产品不得出厂或者销售，经复检无误的，申请复检者应当缴
纳复检费用。经复检属原检验失误的，由原承检单位承担复检费用并赔偿经济损失。
期限余量 · 「自收到检验结果之日起15日内」
-/
def left_ff8080816ecb2302016ed48812873cdf := remaining .day 15
theorem rule_ff8080816ecb2302016ed48812873cdf (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed48812873cdf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ecb2302016ed48812873cdf .day 14, left_ff8080816ecb2302016ed48812873cdf .day 15, left_ff8080816ecb2302016ed48812873cdf .day 16, left_ff8080816ecb2302016ed48812873cdf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文
第十四条　承办单位应当确定专人负责代表建议、批评和意见办理工作。对属于本部门职权范围内的代表建议、批评和意见，应当及时签收并研究办理；对不属于本部门职权范围内的代表建议、批评和意见，应当在五日内退回交办单位并说明原因。对被退回的代表建议、批评和意见，交办单位应当认真分析原因，重新确定承办单位。原承办单位不得自行转办。
期限余量 · 「五日内」
-/
def left_4028abcc612777930161283b842b7af0 := remaining .day 5
theorem rule_4028abcc612777930161283b842b7af0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283b842b7af0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161283b842b7af0 .day 4, left_4028abcc612777930161283b842b7af0 .day 5, left_4028abcc612777930161283b842b7af0 .day 6, left_4028abcc612777930161283b842b7af0 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第七十六条　常务委员会制定的地方性法规由常务委员会发布公告予以公布。
地方性法规公布后，法规文本以及草案的说明、修改情况的汇报、审议结果的报告等，应当及时在常务委员会公报、黑龙江省人大常委会网站上全文刊载，并上传至省法规规章规范性文件数据库。法规文本应当自通过之日起10个工作日内在黑龙江省人民政府网站、《黑龙江日报》等媒体上刊载。
法规规定的生效日期与公布日期的间隔至少为30日，但特殊情况除外。在常务委员会公报上刊登的文本为地方性法规的标准文本。
期限余量 · 「自通过之日起10个工作日内」
-/
def left_ff8081818d736e08018dc95363b940f6 := remaining .workday 10
theorem rule_ff8081818d736e08018dc95363b940f6 (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018dc95363b940f6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736e08018dc95363b940f6 .workday 9, left_ff8081818d736e08018dc95363b940f6 .workday 10, left_ff8081818d736e08018dc95363b940f6 .workday 11, left_ff8081818d736e08018dc95363b940f6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文
第三十六条　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当在常务委员会举行会议的十五日前，将专项工作报告送交有关专门委员会或者常务委员会工作部门征求意见；有关专门委员会或者常务委员会工作部门应当于五日内反馈意见。省人民政府、省监察委员会、省高级人民法院、省人民检察院对专项工作报告修改后，在常务委员会举行会议的五日前送交常务委员会办公厅。
期限余量 · 「五日内」
-/
def left_ff80818188c8b06b01894937b9952116 := remaining .day 5
theorem rule_ff80818188c8b06b01894937b9952116 (used : Nat) :
    (∃ r : Int, left_ff80818188c8b06b01894937b9952116 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818188c8b06b01894937b9952116 .day 4, left_ff80818188c8b06b01894937b9952116 .day 5, left_ff80818188c8b06b01894937b9952116 .day 6, left_ff80818188c8b06b01894937b9952116 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文
第三十一条　企业、事业单位有下列行为之一的，企业由县级以上人民政府劳动和社会保障行政部门警告并责令改正，拒不改正的对主要责任人处1000元以上5000元以下的罚款；事业单位由上级主管部门警告并责令改正，拒不改正的，对主要责任人给予行政处分：
（一）阻挠建立职工代表大会制度或者召开职工代表大会会议的；
（二）应当提交职工代表大会的事项而不提交的；
（三）以其他形式取代职工代表大会的；
（四）拒不执行职工代表大会通过的决议、决定的。
发生上述行为的，取消单位以及法定代表人或者主要负责人评选先进集体或者先进个人等荣誉称号的资格。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc61277793016127dfd6b21eba := inBand 100000 500000
theorem rule_4028abcc61277793016127dfd6b21eba (fen : Nat) :
    fine_4028abcc61277793016127dfd6b21eba fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127dfd6b21eba 99999, fine_4028abcc61277793016127dfd6b21eba 100000, fine_4028abcc61277793016127dfd6b21eba 500000, fine_4028abcc61277793016127dfd6b21eba 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第五十九条　县级以上人民政府应当在法定权限内制定招商引资政策。招商引资政策应当在本级人民政府网站公开。
设区的市、县级人民政府和有关部门应当自与市场主体签订招商引资合同之日起十五日内报本级和上一级商务主管部门或者同级人民政府确定的部门备案。招商引资项目备案后，县级以上商务主管部门或者同级人民政府确定的部门应当组织、协调、督促有关部门开展项目落地保障工作，并对履行职责情况进行监督。
期限余量 · 「自与市场主体签订招商引资合同之日起十五日内」
-/
def left_ff8081819bdff392019be99be9a64c11 := remaining .day 15
theorem rule_ff8081819bdff392019be99be9a64c11 (used : Nat) :
    (∃ r : Int, left_ff8081819bdff392019be99be9a64c11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819bdff392019be99be9a64c11 .day 14, left_ff8081819bdff392019be99be9a64c11 .day 15, left_ff8081819bdff392019be99be9a64c11 .day 16, left_ff8081819bdff392019be99be9a64c11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第三十七条　物业承接现场查验二十日前，建设单位应当向物业服务人移交相关资料，并将复印件或者电子文档交所在地县级物业行政主管部门存档。
物业服务人应当自物业交接之日起三十日内，向物业所在地县级物业行政主管部门备案，并提供下列资料：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料以及清单；
（五）查验记录和承接查验影像资料；
（六）交接记录；
（七）其他承接查验有关的资料。
县级物业行政主管部门应当将备案情况及时告知街道办事处或者乡镇人民政府。
期限余量 · 「自物业交接之日起三十日内」
-/
def left_ff8081818f19d612018f6058cada21ac := remaining .day 30
theorem rule_ff8081818f19d612018f6058cada21ac (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f6058cada21ac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d612018f6058cada21ac .day 29, left_ff8081818f19d612018f6058cada21ac .day 30, left_ff8081818f19d612018f6058cada21ac .day 31, left_ff8081818f19d612018f6058cada21ac .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文
第四十条　违反本条例，有下列行为之一的，由县级以上体育行政部门给予直接责任人员处以1万元以上5万元以下罚款，有违法所得的，没收违法所得；是国家工作人员的，对直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）在竞技体育中弄虚作假和行贿受贿的。（二）在体育活动中使用禁用药物和方法的。（三）违反运动员注册管理规定和人员交流规定的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff808081736bb19d01737a618b480b70 := inBand 1000000 5000000
theorem rule_ff808081736bb19d01737a618b480b70 (fen : Nat) :
    fine_ff808081736bb19d01737a618b480b70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736bb19d01737a618b480b70 999999, fine_ff808081736bb19d01737a618b480b70 1000000, fine_ff808081736bb19d01737a618b480b70 5000000, fine_ff808081736bb19d01737a618b480b70 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十八条　违反本条例第二十七条规定的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb0edfa476be := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016ebb0edfa476be (fen : Nat) :
    fine_ff8080816eb1afb8016ebb0edfa476be fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb0edfa476be 4999999, fine_ff8080816eb1afb8016ebb0edfa476be 5000000, fine_ff8080816eb1afb8016ebb0edfa476be 10000000, fine_ff8080816eb1afb8016ebb0edfa476be 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文
第五十五条　"12345政务服务便民热线"应当接受旅游投诉，在接受当日将旅游投诉案件转交同级旅游主管部门。
县级以上人民政府旅游主管部门收到旅游者投诉后，应当在五个工作日内告知"已受理、谁办理"，在三十个工作日内告知办理过程或者处理结果。
有条件的县级以上人民政府可以建立先行赔付制度，设立旅游专项理赔金，并指定旅游专项理赔金管理机构。对旅游投诉调解不能达成一致，投诉受理机构认定旅游者权益受到侵犯应当给予赔付的情形，由专项理赔金先行赔付。
期限余量 · 「五个工作日内」
-/
def left_ff8081817e008c43017e33430d2b01ce := remaining .workday 5
theorem rule_ff8081817e008c43017e33430d2b01ce (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e33430d2b01ce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817e008c43017e33430d2b01ce .workday 4, left_ff8081817e008c43017e33430d2b01ce .workday 5, left_ff8081817e008c43017e33430d2b01ce .workday 6, left_ff8081817e008c43017e33430d2b01ce .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第四十二条　废旧金属收购业收购公安机关通报协查的赃物以及国家禁止收购的其他物品的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff80818180e0a4410180f3d925902813 := inBand 50000 100000
theorem rule_ff80818180e0a4410180f3d925902813 (fen : Nat) :
    fine_ff80818180e0a4410180f3d925902813 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818180e0a4410180f3d925902813 49999, fine_ff80818180e0a4410180f3d925902813 50000, fine_ff80818180e0a4410180f3d925902813 100000, fine_ff80818180e0a4410180f3d925902813 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第三十六条　违反本条例第十八条、第十九条规定，给予警告，责令限期改正；逾期不改正或者造成损失的，对直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc612777930161284993200888 := inBand 100000 300000
theorem rule_4028abcc612777930161284993200888 (fen : Nat) :
    fine_4028abcc612777930161284993200888 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc612777930161284993200888 99999, fine_4028abcc612777930161284993200888 100000, fine_4028abcc612777930161284993200888 300000, fine_4028abcc612777930161284993200888 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文
第三十九条　违反本条例规定，有下列行为之一的，由公路管理机构责令停止违法行为，限期改正，并给予下列处罚：
（一）公路养护作业单位未按照国务院交通主管部门规定的技术规范和操作规程进行公路养护作业的，由公路管理机构责令改正，处一万元以上五万元以下的罚款；拒不改正的，吊销其资质证书；
（二）在公路建筑控制区内修建建筑物或地面构筑物的，责令限期拆除，可处五万元以下罚款，逾期不拆除的，由公路管理机构拆除，有关费用由建筑或构筑者承担；
（三）擅自在公路用地范围内设置标牌、广告牌、宣传标语、匾幌等非公路标志的，可处二万元以下的罚款，逾期不拆除的，由公路管理机构拆除，有关费用由设置者承担；
（四）违反本条例规定，从事采矿、采石、挖砂、取土、倾倒废弃物、爆破作业等危及公路、公路桥梁、公路隧道、公路渡口安全活动的，可处三万元以下的罚款；
（五）违反本条例规定，造成公路路面损坏、污染或影响公路畅通的，或将公路作为试车场地的，可处五千元以下的罚款；
（六）未经批准在公路上增设或改造平面交叉道口的，由交通主管部门责令恢复原状，处五万元以下的罚款；
（七）拒交、逃交、少交通行费的车辆和假冒鲜活农产品运输蓄意逃交通行费的车辆，应补交通行费，并加付五倍的应交票款。逃交车辆通行费无法确定收费里程的，应按照待交收费站与高速公路网内最远站点收费里程补交并加付车辆通行费；
（八）在高速公路或公路封闭路段上停车乘降旅客的，处以车辆定员全程往返票价总金额的罚款；非机动车、行人和牲畜进入高速公路和公路封闭路段的，对非机动车当事人、行人和牲畜物主处以五十元以上一百元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081736bb19d01737a5bed310b65 := inBand 1000000 5000000
theorem rule_ff808081736bb19d01737a5bed310b65 (fen : Nat) :
    fine_ff808081736bb19d01737a5bed310b65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736bb19d01737a5bed310b65 999999, fine_ff808081736bb19d01737a5bed310b65 1000000, fine_ff808081736bb19d01737a5bed310b65 5000000, fine_ff808081736bb19d01737a5bed310b65 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文
第三十条　被审计单位或者人员对审计报告或者审计决定有异议的，可以在十五日内向单位负责人或者其上级内部审计机构提出意见，单位负责人或者上级内部审计机构应当在十日内予以答复，并根据单位内部管理制度予以处理。
期限余量 · 「十日内」
-/
def left_4028abcc6127779301612852b3e91261 := remaining .day 10
theorem rule_4028abcc6127779301612852b3e91261 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612852b3e91261 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612852b3e91261 .day 9, left_4028abcc6127779301612852b3e91261 .day 10, left_4028abcc6127779301612852b3e91261 .day 11, left_4028abcc6127779301612852b3e91261 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第三十三条　在村道上进行下列行为，应当经县级农村公路管理机构批准：
（一）占用、挖掘村道或者使村道改线；
（二）设置公路标志以外的其他标志;
（三）在村道上增设平面交叉道口。
前款事项应当向县级农村公路管理机构申请，并提交申请书、设计图纸、协议书。县级农村公路管理机构应当自受理申请之日起十五日内作出决定，并书面通知申请人。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff8080816eb1afb8016ebb2b00a47bd7 := remaining .day 15
theorem rule_ff8080816eb1afb8016ebb2b00a47bd7 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb2b00a47bd7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebb2b00a47bd7 .day 14, left_ff8080816eb1afb8016ebb2b00a47bd7 .day 15, left_ff8080816eb1afb8016ebb2b00a47bd7 .day 16, left_ff8080816eb1afb8016ebb2b00a47bd7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文
第四十条　违反本条例第三十一条规定，兴建农村可再生能源开发利用工程项目未经技术审核或者备案的，由农业行政主管部门责令限期改正；逾期不改正的，对未经审核的处以一千元以上三千元以下的罚款，对未备案的处以一千元的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8080816ecb2302016ed4bc6cad414a := inBand 100000 300000
theorem rule_ff8080816ecb2302016ed4bc6cad414a (fen : Nat) :
    fine_ff8080816ecb2302016ed4bc6cad414a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8080816ecb2302016ed4bc6cad414a 99999, fine_ff8080816ecb2302016ed4bc6cad414a 100000, fine_ff8080816ecb2302016ed4bc6cad414a 300000, fine_ff8080816ecb2302016ed4bc6cad414a 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文
第十四条　省扶贫开发、财政等主管部门应当依据扶贫开发工作目标、贫困人口数量、减贫任务、扶贫工作成效和绩效评价等因素，将资金分配拨付到县。
省财政主管部门应当加大扶贫资金、行业资金、相关涉农资金的整合，将整合资金划拨到贫困县。逐步给予贫困县相应的资金整合使用自主权。贫困县的公益性建设项目不得要求县级配套。
县级人民政府应当依据贫困人口规模、贫困程度、减贫任务、资源条件等因素，在资金拨付到县后30日内将资金落实到具体项目,报省扶贫开发、财政主管部门备案，同时抄送市（地）扶贫开发、财政主管部门。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127c3bbe704a1 := remaining .day 30
theorem rule_4028abcc61277793016127c3bbe704a1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c3bbe704a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c3bbe704a1 .day 29, left_4028abcc61277793016127c3bbe704a1 .day 30, left_4028abcc61277793016127c3bbe704a1 .day 31, left_4028abcc61277793016127c3bbe704a1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第三十二条　农村集体经济组织所签订的合同应当自签订之日起十五日内登记存档。
集体资产的发包、出租、入股、联营等经济活动，应当执行成员大会或者成员代表大会确定的方案，经理事会通过，由理事长或者其书面授权的受委托人与对方签订书面合同。合同签订后需要变更的，应当经理事会通过，与对方签订补充合同。合同期满需要续约的，应当重新签订合同。
期限余量 · 「自签订之日起十五日内」
-/
def left_ff80808174a08f0e0174b9d25b050c17 := remaining .day 15
theorem rule_ff80808174a08f0e0174b9d25b050c17 (used : Nat) :
    (∃ r : Int, left_ff80808174a08f0e0174b9d25b050c17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808174a08f0e0174b9d25b050c17 .day 14, left_ff80808174a08f0e0174b9d25b050c17 .day 15, left_ff80808174a08f0e0174b9d25b050c17 .day 16, left_ff80808174a08f0e0174b9d25b050c17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文
第四十条　经批准占用农业灌溉水源、灌排工程，但未按照本条例规定采取补救措施或者进行补偿的，由县以上水行政主管部门责令限期采取补救措施或者补偿相应费用，并处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebaca2e5a6abb := inBand 500000 2000000
theorem rule_ff8080816eb1afb8016ebaca2e5a6abb (fen : Nat) :
    fine_ff8080816eb1afb8016ebaca2e5a6abb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebaca2e5a6abb 499999, fine_ff8080816eb1afb8016ebaca2e5a6abb 500000, fine_ff8080816eb1afb8016ebaca2e5a6abb 2000000, fine_ff8080816eb1afb8016ebaca2e5a6abb 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文
第三十八条　违反本条例规定，无害化处理场所未按照规定建立无害化处理台账的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081817d0ea7a5017d12ef33b909bb := inBand 100000 300000
theorem rule_ff8081817d0ea7a5017d12ef33b909bb (fen : Nat) :
    fine_ff8081817d0ea7a5017d12ef33b909bb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081817d0ea7a5017d12ef33b909bb 99999, fine_ff8081817d0ea7a5017d12ef33b909bb 100000, fine_ff8081817d0ea7a5017d12ef33b909bb 300000, fine_ff8081817d0ea7a5017d12ef33b909bb 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第十八条　人力资源和社会保障行政部门受理举报、投诉，应当自接到举报、投诉之日起五个工作日内依法作出是否受理决定。
期限余量 · 「自接到举报、投诉之日起五个工作日内」
-/
def left_ff8080816ecb2302016ed4c397b24226 := remaining .workday 5
theorem rule_ff8080816ecb2302016ed4c397b24226 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed4c397b24226 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816ecb2302016ed4c397b24226 .workday 4, left_ff8080816ecb2302016ed4c397b24226 .workday 5, left_ff8080816ecb2302016ed4c397b24226 .workday 6, left_ff8080816ecb2302016ed4c397b24226 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第十九条　用人单位招用人员，应当自招用之日起 30 日内到人力资源和社会保障行政部门办理招用备案手续和就业登记，人力资源和社会保障行政部门应当在３个工作日内予以办理。
期限余量 · 「自招用之日起30日内」
-/
def left_ff8080816ecb2302016ed48cc64a3d61 := remaining .day 30
theorem rule_ff8080816ecb2302016ed48cc64a3d61 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed48cc64a3d61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816ecb2302016ed48cc64a3d61 .day 29, left_ff8080816ecb2302016ed48cc64a3d61 .day 30, left_ff8080816ecb2302016ed48cc64a3d61 .day 31, left_ff8080816ecb2302016ed48cc64a3d61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第六十二条　违反本条例规定，定点医药机构未核验参保人员医疗保障凭证，或者未如实出具费用单据和相关资料，或者将应当由医疗保障基金支付的费用转由参保人员承担的，由县级以上人民政府医疗保障行政部门责令改正；拒不改正的，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808181857bca5e018584f835e313e4 := inBand 300000 1000000
theorem rule_ff808181857bca5e018584f835e313e4 (fen : Nat) :
    fine_ff808181857bca5e018584f835e313e4 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808181857bca5e018584f835e313e4 299999, fine_ff808181857bca5e018584f835e313e4 300000, fine_ff808181857bca5e018584f835e313e4 1000000, fine_ff808181857bca5e018584f835e313e4 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第十四条　城市、县人民政府应当自历史建筑名录公布之日起六十日内，在历史建筑显著位置设置保护标志。任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
期限余量 · 「自历史建筑名录公布之日起六十日内」
-/
def left_4028abcc612777930161280819484a05 := remaining .day 60
theorem rule_4028abcc612777930161280819484a05 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280819484a05 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161280819484a05 .day 59, left_4028abcc612777930161280819484a05 .day 60, left_4028abcc612777930161280819484a05 .day 61, left_4028abcc612777930161280819484a05 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文
第二十条　县、乡两级人民代表大会的代表总名额确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会代表的总名额，依法重新确定。
依照前款规定重新确定代表名额的，应当在三十日内逐级将重新确定代表名额的情况报全国人民代表大会常委会备案。
期限余量 · 「三十日内」
-/
def left_ff80808176f4df37017704d3a4801b2e := remaining .day 30
theorem rule_ff80808176f4df37017704d3a4801b2e (used : Nat) :
    (∃ r : Int, left_ff80808176f4df37017704d3a4801b2e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808176f4df37017704d3a4801b2e .day 29, left_ff80808176f4df37017704d3a4801b2e .day 30, left_ff80808176f4df37017704d3a4801b2e .day 31, left_ff80808176f4df37017704d3a4801b2e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第三十二条　违反本条例规定，从事有奖销售的，工商行政管理部门应当责令其停止违法行为，可以对情节较轻的，处以1万元以上5万元以下罚款;情节较重的，处以5万元以上10万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec057117778aa := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ec057117778aa (fen : Nat) :
    fine_ff8080816eb1afb8016ec057117778aa fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec057117778aa 999999, fine_ff8080816eb1afb8016ec057117778aa 1000000, fine_ff8080816eb1afb8016ec057117778aa 5000000, fine_ff8080816eb1afb8016ec057117778aa 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十条　公安机关对移送案件决定不予立案的，电力行政管理部门自接到不立案通知之日起三日内，可以向作出不立案决定的公安机关提请复议，也可以建议人民检察院依法立案监督。
期限余量 · 「自接到不立案通知之日起三日内」
-/
def left_ff8080816ecb2302016ed4ad43883efa := remaining .day 3
theorem rule_ff8080816ecb2302016ed4ad43883efa (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed4ad43883efa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816ecb2302016ed4ad43883efa .day 2, left_ff8080816ecb2302016ed4ad43883efa .day 3, left_ff8080816ecb2302016ed4ad43883efa .day 4, left_ff8080816ecb2302016ed4ad43883efa .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第三十八条　司法鉴定利害关系人认为司法鉴定机构、司法鉴定人在执业活动中有违法违规行为，有权向司法鉴定机构或者司法鉴定人执业机构所在地县级以上司法行政部门投诉。
司法行政部门应当自收到投诉材料之日起七个工作日内，作出是否受理的决定，并书面告知投诉人，不受理的还应当书面告知投诉人理由。投诉材料不齐全的，应当及时告知投诉人补充，所需时间不计算在规定期限内。
司法行政部门受理投诉的，应当自受理之日起六十日内办结；情况复杂，不能在规定期限内办结的，经本部门负责人批准，可以适当延长办理期限，但延长期限不得超过三十日，并应当将延长的理由告知投诉人。
司法行政部门应当将查处结果书面告知投诉人和被投诉人。
期限余量 · 「自受理之日起六十日内」
-/
def left_ff808081736ba742017370700aa705b2 := remaining .day 60
theorem rule_ff808081736ba742017370700aa705b2 (used : Nat) :
    (∃ r : Int, left_ff808081736ba742017370700aa705b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808081736ba742017370700aa705b2 .day 59, left_ff808081736ba742017370700aa705b2 .day 60, left_ff808081736ba742017370700aa705b2 .day 61, left_ff808081736ba742017370700aa705b2 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第三十五条　制定机关按照书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起15日内向常务委员会书面报告有关情况，并将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定报送备案。
期限余量 · 「自规范性文件修改或者废止之日起15日内」
-/
def left_ff808181927f0931019467ad3ee906b7 := remaining .day 15
theorem rule_ff808181927f0931019467ad3ee906b7 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019467ad3ee906b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0931019467ad3ee906b7 .day 14, left_ff808181927f0931019467ad3ee906b7 .day 15, left_ff808181927f0931019467ad3ee906b7 .day 16, left_ff808181927f0931019467ad3ee906b7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第十四条　工商行政管理部门组织听证时，可以邀请消费者协会、有关行政主管部门、行业组织和专家学者、法律工作者以及消费者代表参加。
工商行政管理部门应当自听证结束之日起七日内作出书面答复。
期限余量 · 「自听证结束之日起七日内」
-/
def left_4028abcc612777930161284da3ee0c5d := remaining .day 7
theorem rule_4028abcc612777930161284da3ee0c5d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284da3ee0c5d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161284da3ee0c5d .day 6, left_4028abcc612777930161284da3ee0c5d .day 7, left_4028abcc612777930161284da3ee0c5d .day 8, left_4028abcc612777930161284da3ee0c5d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第三十四条　城市、县城乡规划主管部门在受理规划许可前，应当将办理要件、办理程序和办理期限等一次性告知申请人，并应当自受理之日起二十日内作出行政许可决定；二十日内不能作出决定的，经城市、县城乡规划主管部门负责人批准，可以延长十日。对符合条件的核发行政许可，对不符合条件的，应当书面告知并说明理由。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff8080816ecb2302016ed52a38d5546d := remaining .day 20
theorem rule_ff8080816ecb2302016ed52a38d5546d (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed52a38d5546d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816ecb2302016ed52a38d5546d .day 19, left_ff8080816ecb2302016ed52a38d5546d .day 20, left_ff8080816ecb2302016ed52a38d5546d .day 21, left_ff8080816ecb2302016ed52a38d5546d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第五十九条　违反本条例第四十七条、第四十八规定，由供热主管部门责令停止违法行为，限期采取改正、补救措施；逾期未改正、补救的，依据《中华人民共和国行政强制法》和《中华人民共和国城乡规划法》拆除违法建筑物、构筑物，对个人处以5百元以上2千元以下罚款，对单位处以2万元以上5万元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_ff8081817d0ea7a5017d11b2048103e7 := inBand 2000000 5000000
theorem rule_ff8081817d0ea7a5017d11b2048103e7 (fen : Nat) :
    fine_ff8081817d0ea7a5017d11b2048103e7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817d0ea7a5017d11b2048103e7 1999999, fine_ff8081817d0ea7a5017d11b2048103e7 2000000, fine_ff8081817d0ea7a5017d11b2048103e7 5000000, fine_ff8081817d0ea7a5017d11b2048103e7 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文
第四十条　市容环境卫生责任人未按要求履行义务的，由城市市容环境卫生行政主管部门责令限期履行，并可建议其上级机关对直接负责的主管人员给予处分。逾期未履行市容环境卫生责任的，处以 200 元以上 1000 元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff8080816ecb2302016ed4b9d51f40fb := inBand 20000 100000
theorem rule_ff8080816ecb2302016ed4b9d51f40fb (fen : Nat) :
    fine_ff8080816ecb2302016ed4b9d51f40fb fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080816ecb2302016ed4b9d51f40fb 19999, fine_ff8080816ecb2302016ed4b9d51f40fb 20000, fine_ff8080816ecb2302016ed4b9d51f40fb 100000, fine_ff8080816ecb2302016ed4b9d51f40fb 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文
第二十六条　违反本条例规定，开发项目必须实行工程监理而未实行工程监理的，由县级以上人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff808181971b897301979a5e501c559d := inBand 20000000 50000000
theorem rule_ff808181971b897301979a5e501c559d (fen : Nat) :
    fine_ff808181971b897301979a5e501c559d fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808181971b897301979a5e501c559d 19999999, fine_ff808181971b897301979a5e501c559d 20000000, fine_ff808181971b897301979a5e501c559d 50000000, fine_ff808181971b897301979a5e501c559d 50000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文
第十一条　城市快速路、主次干路的冰雪，应当及时清除，保持道路畅通。
城市快速路、主次干路（含其桥梁、坡路车行道）的冰雪清扫，属于小雪、中雪量级的，应当在降雪停止后24小时以内完成；属于大雪量级的，应当在降雪停止后48小时以内完成。城市其他道路和区域的冰雪清扫，按照小雪、中雪、大雪的量级，应当分别在降雪停止后24小时、48小时和72小时以内完成。
城市快速路、主次干路（含其桥梁、坡路车行道）的冰雪外运，应当在同量级降雪清扫时限后的12小时以内完成；其他道路和区域的冰雪需要外运的，应当在同量级降雪清扫时限后的24小时以内完成。
鼓励即下即清，连续降雪超过12小时的，清雪责任单位应当进行清雪。
暴雪（灾害性降雪）的清扫和外运时限，由城市人民政府规定。
供排水、供热等管线渗漏形成的道路积冰，应当在管线渗漏修复后3日内，完成清除和外运。
期限余量 · 「3日内」
-/
def left_ff8080816eb1afb8016ebb6ee53f0dab := remaining .day 3
theorem rule_ff8080816eb1afb8016ebb6ee53f0dab (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb6ee53f0dab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816eb1afb8016ebb6ee53f0dab .day 2, left_ff8080816eb1afb8016ebb6ee53f0dab .day 3, left_ff8080816eb1afb8016ebb6ee53f0dab .day 4, left_ff8080816eb1afb8016ebb6ee53f0dab .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文
第三十六条　违反本条例第十七条规定，由房产主管部门责令限期改正和恢复，并给予下列处罚:
（一）擅自改修、改建、增添、拆除与主体结构相连接的设施设备的，处以1000元以上1万元以下的罚款;
（二）装饰装修、改修、改建擅自改变房屋主体结构和承重结构的，处以5万元以上10万元以下罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc612777930161283d8c0f7d08 := inBand 100000 1000000
theorem rule_4028abcc612777930161283d8c0f7d08 (fen : Nat) :
    fine_4028abcc612777930161283d8c0f7d08 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161283d8c0f7d08 99999, fine_4028abcc612777930161283d8c0f7d08 100000, fine_4028abcc612777930161283d8c0f7d08 1000000, fine_4028abcc612777930161283d8c0f7d08 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二十六条　管道燃气用户应当按照供用气合同的约定交纳燃气费；逾期不交纳的，管道燃气经营企业可以催告燃气用户交纳，燃气用户自收到催交通知书之日起十日内仍不交纳的，管道燃气经营企业在不损害其他燃气用户用气权益的情况下，可以对其中止供气。
因欠费被中止供气的，管道燃气经营企业应当自燃气费结清后二十四小时内恢复供气。恢复供气前，应当通知用户。
期限余量 · 「自收到催交通知书之日起十日内」
-/
def left_ff8080816eb1afb8016ebb4f56930495 := remaining .day 10
theorem rule_ff8080816eb1afb8016ebb4f56930495 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb4f56930495 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebb4f56930495 .day 9, left_ff8080816eb1afb8016ebb4f56930495 .day 10, left_ff8080816eb1afb8016ebb4f56930495 .day 11, left_ff8080816eb1afb8016ebb4f56930495 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文
第六十七条　违反本条例规定，驶出施工现场的车辆污染道路的，由县级以上市容环境卫生行政主管部门责令恢复原状，并按每辆车处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a03cab51ef35c7 := inBand 50000 100000
theorem rule_ff8081819ff54ab801a03cab51ef35c7 (fen : Nat) :
    fine_ff8081819ff54ab801a03cab51ef35c7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a03cab51ef35c7 49999, fine_ff8081819ff54ab801a03cab51ef35c7 50000, fine_ff8081819ff54ab801a03cab51ef35c7 100000, fine_ff8081819ff54ab801a03cab51ef35c7 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第二十四条　用人单位违反本条例第七条第二项、第三项规定的，县级以上人民政府人力资源和社会保障部门责令改正，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817bdd7fb7017be2f051fe3879 := inBand 100000 500000
theorem rule_ff8081817bdd7fb7017be2f051fe3879 (fen : Nat) :
    fine_ff8081817bdd7fb7017be2f051fe3879 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817bdd7fb7017be2f051fe3879 99999, fine_ff8081817bdd7fb7017be2f051fe3879 100000, fine_ff8081817bdd7fb7017be2f051fe3879 500000, fine_ff8081817bdd7fb7017be2f051fe3879 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第十六条　宗教团体应当按照全国性宗教团体制定的宗教教职人员认定办法认定宗教教职人员，并自认定之日起二十日内，按照有关规定报宗教事务部门备案。
宗教团体在宗教教职人员备案后，向其颁发宗教教职人员证书，并以适当的方式公告。
禁止冒用宗教教职人员身份进行宗教活动。
期限余量 · 「自认定之日起二十日内」
-/
def left_ff8081818beaa195018bf0c1d00b1d46 := remaining .day 20
theorem rule_ff8081818beaa195018bf0c1d00b1d46 (used : Nat) :
    (∃ r : Int, left_ff8081818beaa195018bf0c1d00b1d46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818beaa195018bf0c1d00b1d46 .day 19, left_ff8081818beaa195018bf0c1d00b1d46 .day 20, left_ff8081818beaa195018bf0c1d00b1d46 .day 21, left_ff8081818beaa195018bf0c1d00b1d46 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第二十二条　常务委员会听取和审议的专项工作报告及审议意见，在常务委员会会议结束后五个工作日内，向本级人民代表大会代表通报并向社会公布。
人民政府、监察委员会、人民法院或者人民检察院对审议意见的研究处理情况或者执行决议情况的报告向本级人民代表大会代表通报并向社会公布。
期限余量 · 「五个工作日内」
-/
def left_ff80818198a7ecd40198df521bc81acf := remaining .workday 5
theorem rule_ff80818198a7ecd40198df521bc81acf (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198df521bc81acf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818198a7ecd40198df521bc81acf .workday 4, left_ff80818198a7ecd40198df521bc81acf .workday 5, left_ff80818198a7ecd40198df521bc81acf .workday 6, left_ff80818198a7ecd40198df521bc81acf .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文
第三十九条　违反本办法第十六条规定，以性别为由拒绝录用妇女或者提高妇女的录用标准和在与妇女签订劳动（聘用）合同或者服务协议中限制女职工结婚、生育的，由单位的主管部门或者上级机关责令改正。直接负责的主管人员和其他直接责任人员属于国家工作人员的,由其所在单位或者上级机关予以行政处分;属于企业事业单位、民办非企业单位、个体经济组织的,由劳动和社会保障行政部门处以1000元以上
5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc61277793016127e90a41285c := inBand 100000 500000
theorem rule_4028abcc61277793016127e90a41285c (fen : Nat) :
    fine_4028abcc61277793016127e90a41285c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127e90a41285c 99999, fine_4028abcc61277793016127e90a41285c 100000, fine_4028abcc61277793016127e90a41285c 500000, fine_4028abcc61277793016127e90a41285c 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文
第二十条　归侨、侨眷因私申请出境，所在单位或街道办事处应当及时提出意见；其户口所在地的市、县公安机关应当自收到出境申请之日起30日（地处偏僻、交通不便的地区在60日）内，做出批准或者不批准的决定，通知申请人。
申请人在规定期限内未收到审批结果通知的，有权查询，受理部门应当及时作出答复；申请人认为不批准其出境不符合有关法律、法规规定的，有权向上一级公安机关提出申诉，受理机关应当自收到申诉之日起十日内作出处理和答复。
归侨、侨眷确因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境时，公安机关应当根据申请人提供的有效证明优先办理。
归侨、侨眷申请出境，有关单位和有关部门不得因其正常出境作出损害其权益的规定。
期限余量 · 「自收到申诉之日起十日内」
-/
def left_4028abcc612777930161283ca5467c1a := remaining .day 10
theorem rule_4028abcc612777930161283ca5467c1a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283ca5467c1a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161283ca5467c1a .day 9, left_4028abcc612777930161283ca5467c1a .day 10, left_4028abcc612777930161283ca5467c1a .day 11, left_4028abcc612777930161283ca5467c1a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文
第四条　上级国家机关的决议、决定、命令和指示，应当适合民族自治地方的实际情况，有利于民族自治地方经济和社会发展。如有不适合民族自治地方实际情况的，民族自治地方的自治机关可以报经该上级国家机关批准，变通执行或停止执行；该上级国家机关应当在收到报告之日起六十日内给予答复。
期限余量 · 「六十日内」
-/
def left_4028abcc61277793016127f2f88532df := remaining .day 60
theorem rule_4028abcc61277793016127f2f88532df (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f2f88532df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127f2f88532df .day 59, left_4028abcc61277793016127f2f88532df .day 60, left_4028abcc61277793016127f2f88532df .day 61, left_4028abcc61277793016127f2f88532df .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文
第二十九条　违反本办法规定，有下列行为之一的，由县级以上气象主管机构或者法律、法规规定的其他有关部门责令改正，有违法所得的，没收违法所得，可以并处一万元以上三万元以下的罚款；情节严重的，吊销资质等级证书；给他人造成人身伤害或者财产损失的，依法承担赔偿责任。
（一）安装防雷电装置不合格导致雷击安全事故的；
（二）没有资质或者超越资质等级范围从事防雷电装置检测的；
（三）转让、伪造防雷电装置检测资质等级证书的；
（四）出具虚假防雷电装置检测报告的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb73cd0e0f53 := inBand 1000000 3000000
theorem rule_ff8080816eb1afb8016ebb73cd0e0f53 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb73cd0e0f53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb73cd0e0f53 999999, fine_ff8080816eb1afb8016ebb73cd0e0f53 1000000, fine_ff8080816eb1afb8016ebb73cd0e0f53 3000000, fine_ff8080816eb1afb8016ebb73cd0e0f53 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第四十六条　违反本条例规定，经营高耗水服务业未采取节水工艺和安装节水设施、器具的，由县级以上水行政主管部门责令限期改正；逾期未改正的，处一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec02de5517006 := inBand 1000000 2000000
theorem rule_ff8080816eb1afb8016ec02de5517006 (fen : Nat) :
    fine_ff8080816eb1afb8016ec02de5517006 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec02de5517006 999999, fine_ff8080816eb1afb8016ec02de5517006 1000000, fine_ff8080816eb1afb8016ec02de5517006 2000000, fine_ff8080816eb1afb8016ec02de5517006 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文
第三十一条　违反本条例规定，种子生产经营者有下列行为之一的，由县级以上种子管理部门责令改正，并按照下列规定处罚：
（一）更改种质资源国家统一编号或者名称的，处一万元以上二万元以下罚款；
（二）未按规定开具销售凭证或者开具凭证不符合要求的，处五百元以上一千元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_2c90e5b9681cdbbd0168272a61800145 := inBand 1000000 2000000
theorem rule_2c90e5b9681cdbbd0168272a61800145 (fen : Nat) :
    fine_2c90e5b9681cdbbd0168272a61800145 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_2c90e5b9681cdbbd0168272a61800145 999999, fine_2c90e5b9681cdbbd0168272a61800145 1000000, fine_2c90e5b9681cdbbd0168272a61800145 2000000, fine_2c90e5b9681cdbbd0168272a61800145 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文
第四十一条　违反本条例第十四、第三十条规定的，由县级以上人民政府水行政主管部门处以1万元以上10万元以下罚款。对逾期不拆除或者改建的，由县级以上人民政府防汛指挥机构依法组织强行拆除，所需费用由设障者承担。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8080816ecb2302016ed42e3bdb3b6d := inBand 1000000 10000000
theorem rule_ff8080816ecb2302016ed42e3bdb3b6d (fen : Nat) :
    fine_ff8080816ecb2302016ed42e3bdb3b6d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed42e3bdb3b6d 999999, fine_ff8080816ecb2302016ed42e3bdb3b6d 1000000, fine_ff8080816ecb2302016ed42e3bdb3b6d 10000000, fine_ff8080816ecb2302016ed42e3bdb3b6d 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第十四条　市级科学技术行政部门受理实验动物许可申请，应当自受理申请之日起二十日内作出实验动物许可决定。依法作出不予许可的书面决定的，应当说明理由。
实验动物许可证的有效期五年。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161284ab4eb0992 := remaining .day 20
theorem rule_4028abcc612777930161284ab4eb0992 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284ab4eb0992 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161284ab4eb0992 .day 19, left_4028abcc612777930161284ab4eb0992 .day 20, left_4028abcc612777930161284ab4eb0992 .day 21, left_4028abcc612777930161284ab4eb0992 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文
第四十四条　违反本条例规定，擅自改变养老服务设施专项规划、居家和社区养老服务设施用途，侵占城镇住宅区居家和社区养老服务设施的，县级以上人民政府民政、自然资源等有关部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处以五万元以上十万元以下罚款；情节严重的，处以十万元以上三十万元以下罚款。
违反本条例规定，未设置紧急呼叫装置的，县级以上人民政府民政部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818fe2c823018fe6368b4b0a77 := inBand 1000000 5000000
theorem rule_ff8081818fe2c823018fe6368b4b0a77 (fen : Nat) :
    fine_ff8081818fe2c823018fe6368b4b0a77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818fe2c823018fe6368b4b0a77 999999, fine_ff8081818fe2c823018fe6368b4b0a77 1000000, fine_ff8081818fe2c823018fe6368b4b0a77 5000000, fine_ff8081818fe2c823018fe6368b4b0a77 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文
第十五条　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。企业、事业单位、社会组织应当于收到工会意见之日起五个工作日内书面答复工会。
用人单位单方面解除职工劳动合同时，应当提前五个工作日将理由通知本单位工会；没有建立工会组织的，应当通知本单位所在地基层工会。工会认为用人单位违反法律、法规和有关合同，要求重新研究处理的，用人单位应当研究工会的意见，并于收到工会意见之日起十五个工作日内书面通知工会处理结果。
期限余量 · 「十五个工作日内」
-/
def left_ff808181927f0931019467958af20449 := remaining .workday 15
theorem rule_ff808181927f0931019467958af20449 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019467958af20449 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f0931019467958af20449 .workday 14, left_ff808181927f0931019467958af20449 .workday 15, left_ff808181927f0931019467958af20449 .workday 16, left_ff808181927f0931019467958af20449 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第五十六条　违反本条例规定，建筑市场主体未通过建筑市场监管服务平台录入相关信息的，由工程所在地市、县级人民政府住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181842c261c0184ac7ad15f7e8b := inBand 1000000 3000000
theorem rule_ff808181842c261c0184ac7ad15f7e8b (fen : Nat) :
    fine_ff808181842c261c0184ac7ad15f7e8b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181842c261c0184ac7ad15f7e8b 999999, fine_ff808181842c261c0184ac7ad15f7e8b 1000000, fine_ff808181842c261c0184ac7ad15f7e8b 3000000, fine_ff808181842c261c0184ac7ad15f7e8b 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第三十九条　  建设单位违反本条例规定，有下列行为之一的，由县以上建设行政主管部门责令停止违法行为，限期改正，并给予下列处罚：
（一）未按照规定期限办理勘察、设计合同登记备案手续的，处以五千元以上一万元以下罚款；
（二）对民用住宅建设项目中的专业设计分别发包的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816ecb2302016ed409af4f380c := inBand 1000000 3000000
theorem rule_ff8080816ecb2302016ed409af4f380c (fen : Nat) :
    fine_ff8080816ecb2302016ed409af4f380c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed409af4f380c 999999, fine_ff8080816ecb2302016ed409af4f380c 1000000, fine_ff8080816ecb2302016ed409af4f380c 3000000, fine_ff8080816ecb2302016ed409af4f380c 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第三十四条　工程质量监督机构应当自受理建设工程质量调解纠纷之日起十个工作日内作出调解意见。
期限余量 · 「自受理建设工程质量调解纠纷之日起十个工作日内」
-/
def left_ff8080816eea6bee016eed5a1a660099 := remaining .workday 10
theorem rule_ff8080816eea6bee016eed5a1a660099 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016eed5a1a660099 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816eea6bee016eed5a1a660099 .workday 9, left_ff8080816eea6bee016eed5a1a660099 .workday 10, left_ff8080816eea6bee016eed5a1a660099 .workday 11, left_ff8080816eea6bee016eed5a1a660099 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文
第十一条　公民、法人和其他组织设立技术贸易机构，应在领取《企业法人营业执照》或《营业执照》之日起二十日内到所在地技术市场管理机构备案。\
设立技术贸易机构，应有明确的专业技术领域；有与经营的技术领域和业务范围相适应的专业技术人员；有必要的资金、经营场地和技术设施条件。
期限余量 · 「二十日内」
-/
def left_ff8080816eb1afb8016ec03d47bd73d9 := remaining .day 20
theorem rule_ff8080816eb1afb8016ec03d47bd73d9 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec03d47bd73d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ec03d47bd73d9 .day 19, left_ff8080816eb1afb8016ec03d47bd73d9 .day 20, left_ff8080816eb1afb8016ec03d47bd73d9 .day 21, left_ff8080816eb1afb8016ec03d47bd73d9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文
第十九条　执收单位应当按照预算级次或者财务隶属关系，向本级人民政府财政部门申请领取政府非税收入票据。
执收单位发现政府非税收入票据遗失、灭失的，应当于三个工作日内向原发放票据的财政部门书面报告，并在财政部门所在地主要公共媒体上公告作废。
期限余量 · 「三个工作日内」
-/
def left_4028abcc61277793016128296d376c43 := remaining .workday 3
theorem rule_4028abcc61277793016128296d376c43 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128296d376c43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016128296d376c43 .workday 2, left_4028abcc61277793016128296d376c43 .workday 3, left_4028abcc61277793016128296d376c43 .workday 4, left_4028abcc61277793016128296d376c43 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第三十条　专项督导、综合督导按照下列程序实施：
（一）确定督导事项。成立由三名以上督学组成的督导组；
（二）提前10个工作日向被督导单位发出书面督导通知，要求被督导单位自评的，被督导单位应当在规定时间内提交自评报告和相关材料。督学实施经常性督导，可以事先不通知被督导单位；
（三）审核被督导单位的自评报告和相关材料，确定督导重点，实施现场督导；
（四）听取学生及其家长、教师和社会公众的意见；
（五）督导组进行评议，形成初步督导意见，向被督导单位反馈。被督导单位有申辩意见的，应当自收到初步督导意见之日起10个工作日内提交县级以上教育督导机构；
（六）县级以上教育督导机构根据督导组的初步督导意见，综合分析被督导单位的申辩意见，自反馈初步督导意见之日起20个工作日内向被督导单位发出督导意见书，对存在的问题提出限期整改要求和建议；
（七）被督导单位对督导意见书有异议的，应当自收到督导意见书之日起10个工作日内向上一级教育督导机构申请复核，上一级教育督导机构应当自收到复核申请之日起10个工作日内作出答复。
期限余量 · 「自反馈初步督导意见之日起20个工作日内」
-/
def left_ff8081818beaa195018bf08ae0281a54 := remaining .workday 20
theorem rule_ff8081818beaa195018bf08ae0281a54 (used : Nat) :
    (∃ r : Int, left_ff8081818beaa195018bf08ae0281a54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818beaa195018bf08ae0281a54 .workday 19, left_ff8081818beaa195018bf08ae0281a54 .workday 20, left_ff8081818beaa195018bf08ae0281a54 .workday 21, left_ff8081818beaa195018bf08ae0281a54 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文
第十八条　县级以上精神文明建设指导委员会办公室应当坚持公平公开公正原则，对本级拟命名的文明单位，按照文明单位测评体系要求，对照本条例第二章规定的条件认真组织量化打分测评和实地考察。
测评后符合标准的，应当征求纪检监察、政法综治、法院、信访、应急管理、营商环境监督、生态环境、公安等相关部门的意见，查询该单位是否具有不符合文明单位条件的情形。
初步确定候选名单后，应当在新闻媒体进行公示，设立举报电话，接受社会各界监督；主动征求该单位上级主管部门、下级或者下属单位、单位职工和与其经常发生联系的公民、法人和其他组织的意见。公示期限为五个工作日。
征集意见结束后，由精神文明建设办公室提交精神文明建设指导委员会审议。
精神文明建设指导委员会应当严格把关，确保质量，在审议通过之日起三十日内由同级人民政府命名。
期限余量 · 「三十日内」
-/
def left_ff8080816e7327db016e7d668ee8101e := remaining .day 30
theorem rule_ff8080816e7327db016e7d668ee8101e (used : Nat) :
    (∃ r : Int, left_ff8080816e7327db016e7d668ee8101e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816e7327db016e7d668ee8101e .day 29, left_ff8080816e7327db016e7d668ee8101e .day 30, left_ff8080816e7327db016e7d668ee8101e .day 31, left_ff8080816e7327db016e7d668ee8101e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文
第十五条　省建设行政管理部门和省文物管理机构应选择有重要历史价值和革命意义的城市，报省人民政府核定公布为省级历史文化名城，并选择其中有重大价值的，报国家建设行政管理部门和国家文化行政管理部门，推荐为国家历史文化名城。\
国家级和省级历史文化名城所在地的人民政府应将保护辖区内的文物及反映地方特色和传统风格的主要街区列入城乡建设的总体规划。在国家级和省级历史文化名城中，应由文物管理机构划定保护区，如在保护区范围内进行工程建设，各级城乡建设、土地、规划等部门应事先征求同级文物管理机构或文化行政管理部门的意见。文物管理机构或文化行政管理部门应在十日内签署意见。
期限余量 · 「十日内」
-/
def left_ff8080816eb1afb8016ec0b4bd310b09 := remaining .day 10
theorem rule_ff8080816eb1afb8016ec0b4bd310b09 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0b4bd310b09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ec0b4bd310b09 .day 9, left_ff8080816eb1afb8016ec0b4bd310b09 .day 10, left_ff8080816eb1afb8016ec0b4bd310b09 .day 11, left_ff8080816eb1afb8016ec0b4bd310b09 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文
第四十三条　违反本条例规定，在森林高火险期内拒不执行县级以上人民政府发布的命令，在森林高火险区野外用火的，由县级以上林业主管部门责令停止违法行为，对个人处一千元以上三千元以下罚款，对单位处二万元以上五万元以下罚款。
造成森林火灾，尚未构成犯罪的，除依法追究法律责任外，县级以上林业主管部门可以责令责任人限期补种树木。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb46c0010216 := inBand 100000 300000
theorem rule_ff8080816eb1afb8016ebb46c0010216 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb46c0010216 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb46c0010216 99999, fine_ff8080816eb1afb8016ebb46c0010216 100000, fine_ff8080816eb1afb8016ebb46c0010216 300000, fine_ff8080816eb1afb8016ebb46c0010216 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文
第五十三条　公民、法人和其他组织有权对侵犯残疾人合法权益的行为向有关部门或者残疾人联合会举报或者投诉。
有关部门或者残疾人联合会应当自受理举报或者投诉之日起十五日内予以答复。
期限余量 · 「自受理举报或者投诉之日起十五日内」
-/
def left_4028abcc61277793016127eb7c992b1e := remaining .day 15
theorem rule_4028abcc61277793016127eb7c992b1e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb7c992b1e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127eb7c992b1e .day 14, left_4028abcc61277793016127eb7c992b1e .day 15, left_4028abcc61277793016127eb7c992b1e .day 16, left_4028abcc61277793016127eb7c992b1e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文
第五十三条　未取得卫生保健合格证书而开办托儿所、幼儿园的，由市级、县级卫生和计划生育行政部门责令其限期补办卫生保健合格证书，并处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff8080816ecb2302016ed43105473bd0 := inBand 200000 1000000
theorem rule_ff8080816ecb2302016ed43105473bd0 (fen : Nat) :
    fine_ff8080816ecb2302016ed43105473bd0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed43105473bd0 199999, fine_ff8080816ecb2302016ed43105473bd0 200000, fine_ff8080816ecb2302016ed43105473bd0 1000000, fine_ff8080816ecb2302016ed43105473bd0 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文
第十五条　民办学校应当在取得审批机关批准文件后三十日内到登记机关办理登记。登记机关应当简化登记手续，自收到申请材料之日起五个工作日内完成登记。
期限余量 · 「自收到申请材料之日起五个工作日内」
-/
def left_ff8080816eb1afb8016ebf94aaf9569d := remaining .workday 5
theorem rule_ff8080816eb1afb8016ebf94aaf9569d (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf94aaf9569d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816eb1afb8016ebf94aaf9569d .workday 4, left_ff8080816eb1afb8016ebf94aaf9569d .workday 5, left_ff8080816eb1afb8016ebf94aaf9569d .workday 6, left_ff8080816eb1afb8016ebf94aaf9569d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文
第四十八条　银行业金融机构等依据法律法规，接受符合贷款业务需要的担保方式，并为民营经济组织提供应收账款、仓单、股权、知识产权等权利质押贷款。
各级人民政府及其有关部门应当为动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利。
民营经济组织以应收账款申请担保融资的，可以要求应收账款的付款方确认债权债务关系。机关、事业单位、大型企业为付款方的，应当自民营经济组织提出确权请求之日起三十日内确认债权债务关系，支持民营经济组织融资。
期限余量 · 「自民营经济组织提出确权请求之日起三十日内」
-/
def left_ff8081819cf9f6cf019d85a9cb0d785f := remaining .day 30
theorem rule_ff8081819cf9f6cf019d85a9cb0d785f (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019d85a9cb0d785f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f6cf019d85a9cb0d785f .day 29, left_ff8081819cf9f6cf019d85a9cb0d785f .day 30, left_ff8081819cf9f6cf019d85a9cb0d785f .day 31, left_ff8081819cf9f6cf019d85a9cb0d785f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文
第十八条　从事气候资源探测的单位未按照本条例规定汇交气候资源探测资料的，由县以上气象主管机构责令改正，逾期未改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016128519ef41159 := inBand 3000000 5000000
theorem rule_4028abcc61277793016128519ef41159 (fen : Nat) :
    fine_4028abcc61277793016128519ef41159 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128519ef41159 2999999, fine_4028abcc61277793016128519ef41159 3000000, fine_4028abcc61277793016128519ef41159 5000000, fine_4028abcc61277793016128519ef41159 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文
第三十一条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令停止违法行为，给予警告；有违法所得的，没收违法所得；情节严重的，可以并处1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任：
（一）非法发布公众气象预报、灾害性天气警报和气象灾害预警信号的；
（二）伪造、冒用气象信息传播信用标识的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161282d642870a3 := inBand 1000000 5000000
theorem rule_4028abcc612777930161282d642870a3 (fen : Nat) :
    fine_4028abcc612777930161282d642870a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282d642870a3 999999, fine_4028abcc612777930161282d642870a3 1000000, fine_4028abcc612777930161282d642870a3 5000000, fine_4028abcc612777930161282d642870a3 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文
第五十条　违反本条例规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上水行政主管部门责令停止违法行为，限期清理，按照下列标准处以罚款：
（一） 倾倒数量三十立方米以下的，处每立方米十元以上十五元以下罚款；
（二） 倾倒数量超过三十立方米的，处每立方米十五元以上二十元以下罚款。
逾期仍不清理的，县级以上水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「十五元以上二十元以下罚款」
-/
def fine_4028abcc6127779301612828da4c6ba7 := inBand 1500 2000
theorem rule_4028abcc6127779301612828da4c6ba7 (fen : Nat) :
    fine_4028abcc6127779301612828da4c6ba7 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 500 :=
  offset_iff 1500 2000 fen (by decide)
example : (fine_4028abcc6127779301612828da4c6ba7 1499, fine_4028abcc6127779301612828da4c6ba7 1500, fine_4028abcc6127779301612828da4c6ba7 2000, fine_4028abcc6127779301612828da4c6ba7 2001) =
    (false, true, true, false) := by decide

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文
第四十二条　违反本条例规定，畜禽散养密集区内的畜禽养殖户在集中处理设施外倾倒、排放畜禽粪污，污染水体的，由乡镇人民政府、街道办事处责令改正，处一千元以上三千元以下的罚款。属于初次违法且危害后果轻微并及时改正的，可以不予处罚。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8081819ff54ab801a03cacbbdc35d5 := inBand 100000 300000
theorem rule_ff8081819ff54ab801a03cacbbdc35d5 (fen : Nat) :
    fine_ff8081819ff54ab801a03cacbbdc35d5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a03cacbbdc35d5 99999, fine_ff8081819ff54ab801a03cacbbdc35d5 100000, fine_ff8081819ff54ab801a03cacbbdc35d5 300000, fine_ff8081819ff54ab801a03cacbbdc35d5 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第三十条　法律援助机构应当自收到人民法院、人民检察院、公安机关要求指派律师的通知或者作出给予法律援助决定之日起三日内，指派法律援助人员为受援人提供法律援助。
法律援助案件具体指派办法由省人民政府司法行政部门制定。
期限余量 · 「自收到人民法院、人民检察院、公安机关要求指派律师的通知或者作出给予法律援助决定之日起三日内」
-/
def left_ff8081819cf9f6cf019d859a22587725 := remaining .day 3
theorem rule_ff8081819cf9f6cf019d859a22587725 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019d859a22587725 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819cf9f6cf019d859a22587725 .day 2, left_ff8081819cf9f6cf019d859a22587725 .day 3, left_ff8081819cf9f6cf019d859a22587725 .day 4, left_ff8081819cf9f6cf019d859a22587725 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第六十条　消费者协会应当自接到消费者投诉之日起七个工作日内，告知消费者是否受理。
消费者协会受理投诉后，对事实清楚，争议双方没有异议的，应当在七个工作日内完成调解；对事实复杂或者争议双方意见分歧较大的，应当在三十日内完成调解。逾期未达成调解协议的，经争议双方同意，调解期限可以延长三十日。
达成调解协议的，应当制作调解书；经争议双方同意，调解协议可以采取口头形式，消费者协会调解人员应当予以记录备查；未能达成调解协议的，终止调解，消费者协会应当书面告知其他解决途径。
期限余量 · 「自接到消费者投诉之日起七个工作日内」
-/
def left_4028abcc612777930161280618e747c6 := remaining .workday 7
theorem rule_4028abcc612777930161280618e747c6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280618e747c6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161280618e747c6 .workday 6, left_4028abcc612777930161280618e747c6 .workday 7, left_4028abcc612777930161280618e747c6 .workday 8, left_4028abcc612777930161280618e747c6 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第十六条　消防安全重点单位除应当履行本条例第十五条规定的职责外，还应当履行下列消防安全职责：
（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；
（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；
（三）实行每日防火巡查，并建立巡查记录；
（四）对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练。
消防安全重点单位应当自确定或者变更消防安全管理人之日起五个工作日内，向当地消防救援机构备案。
期限余量 · 「自确定或者变更消防安全管理人之日起五个工作日内」
-/
def left_ff808181927f12760196a31fbebe031b := remaining .workday 5
theorem rule_ff808181927f12760196a31fbebe031b (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196a31fbebe031b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f12760196a31fbebe031b .workday 4, left_ff808181927f12760196a31fbebe031b .workday 5, left_ff808181927f12760196a31fbebe031b .workday 6, left_ff808181927f12760196a31fbebe031b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文
第二十五条　当事人对价格鉴证、补充鉴证或者重新鉴证结论有异议的，应当依法向办案机构提出，办案机构认为当事人异议成立或者本机构对鉴证结论有异议的，可以在收到价格鉴证结论书之日起十五日内，向省或者国务院价格主管部门设立的价格鉴证机构申请复核裁定。
期限余量 · 「十五日内」
-/
def left_ff8080816ecb2302016ed499ebb83e34 := remaining .day 15
theorem rule_ff8080816ecb2302016ed499ebb83e34 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed499ebb83e34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ecb2302016ed499ebb83e34 .day 14, left_ff8080816ecb2302016ed499ebb83e34 .day 15, left_ff8080816ecb2302016ed499ebb83e34 .day 16, left_ff8080816ecb2302016ed499ebb83e34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文
第十条　违反本条例第八条规定，生产、经营清真食品的从业人员将清真饮食习俗禁忌的食品、原料带入清真食品生产、经营场所的，由县级以上民族事务行政主管部门对当事人处以两百元以上五百元以下的罚款。
罚款区间 · 「两百元以上五百元以下的罚款」
-/
def fine_ff808181971b83ab01979a5f81056285 := inBand 20000 50000
theorem rule_ff808181971b83ab01979a5f81056285 (fen : Nat) :
    fine_ff808181971b83ab01979a5f81056285 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181971b83ab01979a5f81056285 19999, fine_ff808181971b83ab01979a5f81056285 20000, fine_ff808181971b83ab01979a5f81056285 50000, fine_ff808181971b83ab01979a5f81056285 50001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第四十一条　违反本条例规定，电信设施产权人未定期维护检修电信设施的，由省电信管理机构责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127fada6a3bb7 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127fada6a3bb7 (fen : Nat) :
    fine_4028abcc61277793016127fada6a3bb7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127fada6a3bb7 999999, fine_4028abcc61277793016127fada6a3bb7 1000000, fine_4028abcc61277793016127fada6a3bb7 5000000, fine_4028abcc61277793016127fada6a3bb7 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第三十一条　任何单位和个人经市、县级电力行政主管部门批准并采取安全措施后，方可实施下列行为：
（一）在架空电力线路保护区内进行农田水利基本建设工程及打桩、钻探、挖掘等作业；
（二）起重机械的任何部位进入架空电力线路保护区施工；
（三）高度与架空电力线路的导线之间不符合垂直安全距离规定的车辆及其运载物体或者其他物体，穿越架空电力线路保护区；
（四）在电力电缆线路保护区内作业。
市、县级电力行政主管部门受理申请后，应当进行审查，并征求有关电力设施所有人或者其委托的管理人的意见，自受理申请之日起二十日内作出是否批准的书面决定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8080816ecb2302016ed4d260c94293 := remaining .day 20
theorem rule_ff8080816ecb2302016ed4d260c94293 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed4d260c94293 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816ecb2302016ed4d260c94293 .day 19, left_ff8080816ecb2302016ed4d260c94293 .day 20, left_ff8080816ecb2302016ed4d260c94293 .day 21, left_ff8080816ecb2302016ed4d260c94293 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文
第二十七条　违反本条例第二十条第一款规定，由消防救援机构责令改正，拒不改正的，对高层民用建筑内经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款；对其他民用建筑内单位和个人处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181857bc62f018584fbf411112b := inBand 200000 1000000
theorem rule_ff808181857bc62f018584fbf411112b (fen : Nat) :
    fine_ff808181857bc62f018584fbf411112b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181857bc62f018584fbf411112b 199999, fine_ff808181857bc62f018584fbf411112b 200000, fine_ff808181857bc62f018584fbf411112b 1000000, fine_ff808181857bc62f018584fbf411112b 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第四十三条　电梯生产单位违反本条例规定，设置影响电梯使用、维护保养等涉及电梯安全运行的技术障碍的，由负责特种设备安全监督管理的部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167e997b2de4802 := inBand 1000000 10000000
theorem rule_2c90e5ba65c68cf70167e997b2de4802 (fen : Nat) :
    fine_2c90e5ba65c68cf70167e997b2de4802 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167e997b2de4802 999999, fine_2c90e5ba65c68cf70167e997b2de4802 1000000, fine_2c90e5ba65c68cf70167e997b2de4802 10000000, fine_2c90e5ba65c68cf70167e997b2de4802 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第十六条　畜禽定点屠宰厂（场）歇业、停业预计超过三十日的，应当自歇业、停业之日起十日内向所在县级人民政府农业农村主管部门报告。
畜禽定点屠宰厂（场）歇业、停业超过一百八十日的，县级人民政府农业农村主管部门应当报市（地）人民政府（行署）农业农村主管部门对其是否符合本条例规定的条件进行审查。
期限余量 · 「自歇业、停业之日起十日内」
-/
def left_ff8081817e00906b017e334c83f7058f := remaining .day 10
theorem rule_ff8081817e00906b017e334c83f7058f (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e334c83f7058f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e00906b017e334c83f7058f .day 9, left_ff8081817e00906b017e334c83f7058f .day 10, left_ff8081817e00906b017e334c83f7058f .day 11, left_ff8081817e00906b017e334c83f7058f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第三十九条　违反本条例第二十条规定，由环保部门责令停止违法行为，限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec04755a07600 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ec04755a07600 (fen : Nat) :
    fine_ff8080816eb1afb8016ec04755a07600 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec04755a07600 999999, fine_ff8080816eb1afb8016ec04755a07600 1000000, fine_ff8080816eb1afb8016ec04755a07600 10000000, fine_ff8080816eb1afb8016ec04755a07600 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第二十三条　社区居民委员会、村民委员会对本社区或者本村（屯）内发生的违反本条例规定的违法犯罪行为隐瞒不报，由县级以上人民政府公安部门对社区居民委员会、村民委员会给予通报批评，并对有关负责人员处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080816ecb2302016ed518c1644a6f := inBand 50000 200000
theorem rule_ff8080816ecb2302016ed518c1644a6f (fen : Nat) :
    fine_ff8080816ecb2302016ed518c1644a6f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816ecb2302016ed518c1644a6f 49999, fine_ff8080816ecb2302016ed518c1644a6f 50000, fine_ff8080816ecb2302016ed518c1644a6f 200000, fine_ff8080816ecb2302016ed518c1644a6f 200001) =
    (false, true, true, false) := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文
第二十三条　地质矿产主管部门应当自收到采矿权申请之日起28日内作出准予登记或者不予登记的决定，并书面通知申请人。
采矿权申请人应当自收到准予登记通知之日起３０日内，到地质矿产主管部门按规定缴纳采矿权使用费和国家出资勘查形成的采矿权价款，办理登记手续，领取采矿许可证，成为采矿权人。
不予登记的，地质矿产主管部门应当向采矿权申请人说明理由。
采矿许可证有效期按矿山建设规模确定：大型以上矿山不超过３０年，中型矿山不超过２０年，小型矿山不超过１０年。
期限余量 · 「自收到采矿权申请之日起28日内」
-/
def left_ff8080816eb1afb8016ec0540767780a := remaining .day 28
theorem rule_ff8080816eb1afb8016ec0540767780a (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0540767780a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .day 28 used
example : (left_ff8080816eb1afb8016ec0540767780a .day 27, left_ff8080816eb1afb8016ec0540767780a .day 28, left_ff8080816eb1afb8016ec0540767780a .day 29, left_ff8080816eb1afb8016ec0540767780a .workday 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第四十一条　信用主体认为公共信用信息的采集、归集、共享、开放、应用等相关活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
信用主体认为非公共信用信息采集单位的行为侵犯其合法权益的，可以向市级或者县级人民政府社会信用主管部门投诉。受理投诉的社会信用主管部门应当及时核查、处理，并自受理之日起二十个工作日内书面答复投诉人。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_ff80818180e0a5d00180f3ca6d312754 := remaining .workday 20
theorem rule_ff80818180e0a5d00180f3ca6d312754 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a5d00180f3ca6d312754 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818180e0a5d00180f3ca6d312754 .workday 19, left_ff80818180e0a5d00180f3ca6d312754 .workday 20, left_ff80818180e0a5d00180f3ca6d312754 .workday 21, left_ff80818180e0a5d00180f3ca6d312754 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文
第四十八条　行政机关对当事人提出的属于其职权范围内的行政调解申请，应当在收到申请之日起五个工作日内征求对方当事人意见并决定是否受理，出具书面凭证；法律关系复杂的，或者涉及多个部门的，应当在收到申请之日起十个工作日内作出决定。
期限余量 · 「五个工作日内」
-/
def left_4028abcc612777930161282d6107709f := remaining .workday 5
theorem rule_4028abcc612777930161282d6107709f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282d6107709f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161282d6107709f .workday 4, left_4028abcc612777930161282d6107709f .workday 5, left_4028abcc612777930161282d6107709f .workday 6, left_4028abcc612777930161282d6107709f .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第三十八条　强制隔离戒毒场所应当在强制隔离戒毒人员解除强制隔离戒毒三个工作日前通知强制隔离戒毒决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、现居住地公安派出所或者户籍所在地公安派出所。
对依法可以提前解除强制隔离戒毒或者需要延长强制隔离戒毒期限的，由强制隔离戒毒场所提出意见，报强制隔离戒毒的决定机关批准。强制隔离戒毒的决定机关应当自接到报告之日起七个工作日内作出是否批准的决定；作出不批准决定的，应当书面说明原因。戒毒人员有异议的，可以依法提起行政复议或者行政诉讼。
期限余量 · 「自接到报告之日起七个工作日内」
-/
def left_4028abcc6127779301612826a944693d := remaining .workday 7
theorem rule_4028abcc6127779301612826a944693d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612826a944693d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc6127779301612826a944693d .workday 6, left_4028abcc6127779301612826a944693d .workday 7, left_4028abcc6127779301612826a944693d .workday 8, left_4028abcc6127779301612826a944693d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文
第三十二条　鼓励企业增加研究开发和技术创新投入。高新技术企业应当按照国家有关规定，提取当年销售收入一定比例的资金，用于研究开发和技术创新。
企业开发新技术、新产品、新工艺发生的研究开发费用，可以按照国家有关规定税前列支并加计扣除。税务机关对企业申报的研究开发项目有异议的，可以要求企业提供科学技术行政部门的意见书，同级科学技术行政部门应当在五个工作日内出具。企业用于科学技术研究开发的固定资产可以按照国家有关规定，加速折旧。
期限余量 · 「五个工作日内」
-/
def left_ff8080816ecb2302016ed02de42d2ef2 := remaining .workday 5
theorem rule_ff8080816ecb2302016ed02de42d2ef2 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed02de42d2ef2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816ecb2302016ed02de42d2ef2 .workday 4, left_ff8080816ecb2302016ed02de42d2ef2 .workday 5, left_ff8080816ecb2302016ed02de42d2ef2 .workday 6, left_ff8080816ecb2302016ed02de42d2ef2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文
第五十五条　违反本条例规定，侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，或者擅自改变其用途的，由县级以上人民政府有关部门依照职责责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状、不采取其他补救措施的，对单位处五万元以上五十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808181927f093101936664039c44de := inBand 5000000 50000000
theorem rule_ff808181927f093101936664039c44de (fen : Nat) :
    fine_ff808181927f093101936664039c44de fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181927f093101936664039c44de 4999999, fine_ff808181927f093101936664039c44de 5000000, fine_ff808181927f093101936664039c44de 50000000, fine_ff808181927f093101936664039c44de 50000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文
第二十七条　违反本条例规定，擅自在航道内进行测量、疏浚、打捞、钻探、打桩、爆破以及其他水上水下施工作业的，由航务管理机构责令停止违法行为，限期改正，并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec04f94b176e4 := inBand 200000 500000
theorem rule_ff8080816eb1afb8016ec04f94b176e4 (fen : Nat) :
    fine_ff8080816eb1afb8016ec04f94b176e4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec04f94b176e4 199999, fine_ff8080816eb1afb8016ec04f94b176e4 200000, fine_ff8080816eb1afb8016ec04f94b176e4 500000, fine_ff8080816eb1afb8016ec04f94b176e4 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第四十三条　违反本条例规定，取用水单位擅自停止使用节水设施的，由市、县级水行政主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167e9995339472b := inBand 1000000 3000000
theorem rule_2c90e5bb65c68cfd0167e9995339472b (fen : Nat) :
    fine_2c90e5bb65c68cfd0167e9995339472b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167e9995339472b 999999, fine_2c90e5bb65c68cfd0167e9995339472b 1000000, fine_2c90e5bb65c68cfd0167e9995339472b 3000000, fine_2c90e5bb65c68cfd0167e9995339472b 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文
第六十五条　用能单位未按照规定配备、使用能源计量器具的，由产品质量监督部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816ecb2302016ed4c114bd41e0 := inBand 1000000 5000000
theorem rule_ff8080816ecb2302016ed4c114bd41e0 (fen : Nat) :
    fine_ff8080816ecb2302016ed4c114bd41e0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed4c114bd41e0 999999, fine_ff8080816ecb2302016ed4c114bd41e0 1000000, fine_ff8080816ecb2302016ed4c114bd41e0 5000000, fine_ff8080816ecb2302016ed4c114bd41e0 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文
第十八条　行政执法机关依照法律、法规规定对行政相对人的营业执照、房屋产权证、会计档案等财物采取查封、扣押、冻结等行政强制措施的，应当向行政相对人出具法定文书，开具法定票据、清单，妥善保管扣留财物，并按规定时限作出处理决定，不得违反法律、法规规定擅自使用或者处分查封、扣押、冻结的财物。
行政强制措施时限和解除条件没有法律、法规规定的，行政执法机关应当在十五个工作日内作出处理决定。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016127fb847c3c75 := remaining .workday 15
theorem rule_4028abcc61277793016127fb847c3c75 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fb847c3c75 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127fb847c3c75 .workday 14, left_4028abcc61277793016127fb847c3c75 .workday 15, left_4028abcc61277793016127fb847c3c75 .workday 16, left_4028abcc61277793016127fb847c3c75 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第四十六条　对设定依据已废止或者修改的，或者上级机关决定取消或者调整行政许可的，行政许可实施部门应当自相关依据公布之日起十日内，将取消或者调整意见报本级人民政府负责行政许可清理工作的部门。
行政许可实施部门因其他原因拟取消或者调整行政许可的，应当将取消或者调整的依据及可行性论证材料报本级人民政府负责行政许可清理工作的部门。
取消或者调整意见应当按照法定程序经有权机关批准后决定。
期限余量 · 「自相关依据公布之日起十日内」
-/
def left_4028abcc61277793016127eb636e2b00 := remaining .day 10
theorem rule_4028abcc61277793016127eb636e2b00 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb636e2b00 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127eb636e2b00 .day 9, left_4028abcc61277793016127eb636e2b00 .day 10, left_4028abcc61277793016127eb636e2b00 .day 11, left_4028abcc61277793016127eb636e2b00 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第四十五条　调解组织收到当事人调解申请后，应当予以登记，并征求其他当事人的意见，自收到调解申请之日起三个工作日内作出是否受理的决定。不予受理的，应当通知当事人并说明理由。
期限余量 · 「自收到调解申请之日起三个工作日内」
-/
def left_ff8081818beaa195018bf082fa6b1a1a := remaining .workday 3
theorem rule_ff8081818beaa195018bf082fa6b1a1a (used : Nat) :
    (∃ r : Int, left_ff8081818beaa195018bf082fa6b1a1a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818beaa195018bf082fa6b1a1a .workday 2, left_ff8081818beaa195018bf082fa6b1a1a .workday 3, left_ff8081818beaa195018bf082fa6b1a1a .workday 4, left_ff8081818beaa195018bf082fa6b1a1a .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第三十八条　违反本条例规定，变卖、藏匿、使役、宰杀或者以其他非法方式处置越界进入我国境内牲畜家禽的，由公安机关责令停止违法行为，没收违法所得；情节严重的，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081818c24e05b018d0ac1e01f38cd := inBand 50000 100000
theorem rule_ff8081818c24e05b018d0ac1e01f38cd (fen : Nat) :
    fine_ff8081818c24e05b018d0ac1e01f38cd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818c24e05b018d0ac1e01f38cd 49999, fine_ff8081818c24e05b018d0ac1e01f38cd 50000, fine_ff8081818c24e05b018d0ac1e01f38cd 100000, fine_ff8081818c24e05b018d0ac1e01f38cd 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第三十九条　非机动车号牌、行驶证丢失或者损毁的，所有人应当携带本人身份证明到原登记部门申请补领。
公安机关交通管理部门应当自受理补领申请之日起五日内补发号牌、行驶证。
期限余量 · 「自受理补领申请之日起五日内」
-/
def left_ff8080816eb1afb8016ec011e7fc6a83 := remaining .day 5
theorem rule_ff8080816eb1afb8016ec011e7fc6a83 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec011e7fc6a83 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816eb1afb8016ec011e7fc6a83 .day 4, left_ff8080816eb1afb8016ec011e7fc6a83 .day 5, left_ff8080816eb1afb8016ec011e7fc6a83 .day 6, left_ff8080816eb1afb8016ec011e7fc6a83 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第七十四条　公共汽（电）车客运驾驶员违反本条例第二十三条规定的，由县级以上道路运输管理机构责令改正，处以警告或者二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff808081736ba74201737a4bd2ca0b12 := inBand 2000 20000
theorem rule_ff808081736ba74201737a4bd2ca0b12 (fen : Nat) :
    fine_ff808081736ba74201737a4bd2ca0b12 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff808081736ba74201737a4bd2ca0b12 1999, fine_ff808081736ba74201737a4bd2ca0b12 2000, fine_ff808081736ba74201737a4bd2ca0b12 20000, fine_ff808081736ba74201737a4bd2ca0b12 20001) =
    (false, true, true, false) := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文
第十五条　捐献人办理遗体或者眼角膜捐献登记手续后，改变捐献意愿的，可以按照本条例第十一条规定的方式变更登记内容或者撤销登记。登记机构应当按照捐献人改变后的意愿及时变更或者撤销登记，并在三个工作日内告知接受机构。
期限余量 · 「三个工作日内」
-/
def left_4028abcc61277793016127f2a21a3280 := remaining .workday 3
theorem rule_4028abcc61277793016127f2a21a3280 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f2a21a3280 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127f2a21a3280 .workday 2, left_4028abcc61277793016127f2a21a3280 .workday 3, left_4028abcc61277793016127f2a21a3280 .workday 4, left_4028abcc61277793016127f2a21a3280 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第二十八条　邮政企业应当向社会公布用户投诉电话，配备受理用户投诉的人员，及时妥善处理用户的投诉，应当在接到邮政普遍服务投诉之日起七日内答复用户办理情况。对邮政管理机构转办的用户申诉，应当自接到申诉之日起十五日内做出答复。
期限余量 · 「自接到申诉之日起十五日内」
-/
def left_ff8081817bdd7f8c017be2ecdad33205 := remaining .day 15
theorem rule_ff8081817bdd7f8c017be2ecdad33205 (used : Nat) :
    (∃ r : Int, left_ff8081817bdd7f8c017be2ecdad33205 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817bdd7f8c017be2ecdad33205 .day 14, left_ff8081817bdd7f8c017be2ecdad33205 .day 15, left_ff8081817bdd7f8c017be2ecdad33205 .day 16, left_ff8081817bdd7f8c017be2ecdad33205 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文
第二十五条　违反本条例规定，以野生动物为主要内容的旅游、观赏、摄影、摄像等活动中的组织者、参与者干扰野生动物生息繁衍或者破坏野生动物栖息地的，由县级以上野生动物保护主管部门或者自然保护区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a03caceac735dd := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a03caceac735dd (fen : Nat) :
    fine_ff8081819ff54ab801a03caceac735dd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03caceac735dd 199999, fine_ff8081819ff54ab801a03caceac735dd 200000, fine_ff8081819ff54ab801a03caceac735dd 1000000, fine_ff8081819ff54ab801a03caceac735dd 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文
第二十七条　 
使用严重破坏野生药材资源的工具和方法采集、猎捕国家和省重点保护野生药材物种的，县级以上负责野生药材资源保护工作的部门应当没收其工具，责令其恢复植被，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb8831041732 := inBand 50000 200000
theorem rule_ff8080816eb1afb8016ebb8831041732 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb8831041732 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb8831041732 49999, fine_ff8080816eb1afb8016ebb8831041732 50000, fine_ff8080816eb1afb8016ebb8831041732 200000, fine_ff8080816eb1afb8016ebb8831041732 200001) =
    (false, true, true, false) := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第四十九条　违反本条例规定，未按照要求增建抗干扰设施或者新建地震监测设施的，由县级以上地震工作管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb36ba7b7f03 := inBand 2000000 10000000
theorem rule_ff8080816eb1afb8016ebb36ba7b7f03 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb36ba7b7f03 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb36ba7b7f03 1999999, fine_ff8080816eb1afb8016ebb36ba7b7f03 2000000, fine_ff8080816eb1afb8016ebb36ba7b7f03 10000000, fine_ff8080816eb1afb8016ebb36ba7b7f03 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第三十七条　用人单位应当自变更或者解除集体合同之日起十五日内报县级以上人力资源和社会保障行政部门备案。
期限余量 · 「自变更或者解除集体合同之日起十五日内」
-/
def left_ff8081817c79349c017c9284c22344a8 := remaining .day 15
theorem rule_ff8081817c79349c017c9284c22344a8 (used : Nat) :
    (∃ r : Int, left_ff8081817c79349c017c9284c22344a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817c79349c017c9284c22344a8 .day 14, left_ff8081817c79349c017c9284c22344a8 .day 15, left_ff8081817c79349c017c9284c22344a8 .day 16, left_ff8081817c79349c017c9284c22344a8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第十五条　县级以上人民政府文化主管部门应当将拟列入本级代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织提出异议的，县级以上人民政府文化主管部门应当进行核查。认为异议不成立的，应当自收到异议之日起二十日内书面告知异议人并说明理由；认为异议成立的，应当重新组织评审。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_4028abcc6127779301612806dc9e4899 := remaining .day 20
theorem rule_4028abcc6127779301612806dc9e4899 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612806dc9e4899 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612806dc9e4899 .day 19, left_4028abcc6127779301612806dc9e4899 .day 20, left_4028abcc6127779301612806dc9e4899 .day 21, left_4028abcc6127779301612806dc9e4899 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第五十条　网络食品交易第三方平台提供者设立或者委托实际运营机构（包括分支机构、办事处、第三方机构等）从事网络销售食品安全管理的，应当自设立或者委托之日起三十个工作日内，向实际运营机构所在地省级市场监督管理部门报告。
期限余量 · 「自设立或者委托之日起三十个工作日内」
-/
def left_ff8081819cf9f588019d85adac981ca0 := remaining .workday 30
theorem rule_ff8081819cf9f588019d85adac981ca0 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d85adac981ca0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819cf9f588019d85adac981ca0 .workday 29, left_ff8081819cf9f588019d85adac981ca0 .workday 30, left_ff8081819cf9f588019d85adac981ca0 .workday 31, left_ff8081819cf9f588019d85adac981ca0 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第四十四条　高速公路经营企业未按照国家技术规范和操作规程进行高速公路养护，未按照规定清理积冰、积雪，未修复高速公路坍塌、坑槽、隆起等损毁的，由高速公路管理机构责令改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8080816ecb2302016ed02ad2502e99 := inBand 5000000 10000000
theorem rule_ff8080816ecb2302016ed02ad2502e99 (fen : Nat) :
    fine_ff8080816ecb2302016ed02ad2502e99 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed02ad2502e99 4999999, fine_ff8080816ecb2302016ed02ad2502e99 5000000, fine_ff8080816ecb2302016ed02ad2502e99 10000000, fine_ff8080816ecb2302016ed02ad2502e99 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第七十二条　拒绝、阻碍对黑土地保护情况依法进行监督检查的，由县级以上人民政府有关部门责令改正；拒不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081818cfd7b15018d0a9e81422514 := inBand 200000 2000000
theorem rule_ff8081818cfd7b15018d0a9e81422514 (fen : Nat) :
    fine_ff8081818cfd7b15018d0a9e81422514 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818cfd7b15018d0a9e81422514 199999, fine_ff8081818cfd7b15018d0a9e81422514 200000, fine_ff8081818cfd7b15018d0a9e81422514 2000000, fine_ff8081818cfd7b15018d0a9e81422514 2000001) =
    (false, true, true, false) := by decide

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文
第十三条　违反本条例规定，有下列行为之一的，由本底站责令停止违法行为，对经营性单位处以1万元以上3万元以下罚款，对个人处以100元以上1000元以下罚款：
（一）擅自进入观测场周边水平距离100米范围内的；
（二）在观测场周边水平距离1000米范围内燃放烟花爆竹、点燃篝火或者火把、采石、挖沙、取土、钻探、垦荒、放牧的；
（三）在观测场周边水平距离3000米范围内爆破、烧荒、烧山、焚烧秸秆的；
（四）擅自涂改、移动、破坏、损毁保护标志的。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_4028abcc6127779301612804b1234651 := inBand 10000 100000
theorem rule_4028abcc6127779301612804b1234651 (fen : Nat) :
    fine_4028abcc6127779301612804b1234651 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc6127779301612804b1234651 9999, fine_4028abcc6127779301612804b1234651 10000, fine_4028abcc6127779301612804b1234651 100000, fine_4028abcc6127779301612804b1234651 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
