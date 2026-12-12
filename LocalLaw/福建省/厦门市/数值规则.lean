import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文
第十八条　在市人民代表大会会议期间受理的代表建议、批评和意见，应当自大会闭会之日起十五个工作日内交办。
在市人民代表大会闭会期间受理的代表建议、批评和意见，应当自收到之日起五个工作日内交办。
期限余量 · 「自大会闭会之日起十五个工作日内」
-/
def left_ff80818198a7eafa0198dfd4d1650350 := remaining .workday 15
theorem rule_ff80818198a7eafa0198dfd4d1650350 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198dfd4d1650350 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818198a7eafa0198dfd4d1650350 .workday 14, left_ff80818198a7eafa0198dfd4d1650350 .workday 15, left_ff80818198a7eafa0198dfd4d1650350 .workday 16, left_ff80818198a7eafa0198dfd4d1650350 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第四十二条　用人单位有下列情形之一的，由劳动和社会保障行政部门视其情节轻重，处以二千元以上二万元以下的罚款：
（一）阻挠、抗拒劳动和社会保障行政部门进行工资支付情况监督检查的；
（二）在劳动和社会保障行政部门监督检查工资支付情况时出具虚假资料或者隐匿、毁灭相关资料的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016128037d53452f := inBand 200000 2000000
theorem rule_4028abcc61277793016128037d53452f (fen : Nat) :
    fine_4028abcc61277793016128037d53452f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016128037d53452f 199999, fine_4028abcc61277793016128037d53452f 200000, fine_4028abcc61277793016128037d53452f 2000000, fine_4028abcc61277793016128037d53452f 2000001) =
    (false, true, true, false) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第十七条　对农业行政主管部门做出的审计建议书，有关部门、单位应当自收到审计建议书之日起六十日内作出处理，并将处理结果书面反馈农业行政主管部门，农业行政主管部门应当及时将处理结果向被审计单位的村民公布。
期限余量 · 「自收到审计建议书之日起六十日内」
-/
def left_ff8081818e750883018f0a54a7dc4f80 := remaining .day 60
theorem rule_ff8081818e750883018f0a54a7dc4f80 (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018f0a54a7dc4f80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818e750883018f0a54a7dc4f80 .day 59, left_ff8081818e750883018f0a54a7dc4f80 .day 60, left_ff8081818e750883018f0a54a7dc4f80 .day 61, left_ff8081818e750883018f0a54a7dc4f80 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文
第八条　捐赠人有权直接或委托有关单位和个人，对其捐赠款物的使用和兴办公益事业项目的建设进行监督。
对违反捐赠人意愿的行为，捐赠人有权向侨务行政主管部门或者受赠单位主管部门投诉，侨务行政主管部门或者受赠单位主管部门应当在接到投诉之日起三十日内调查处理，并将调查处理结果书面答复捐赠人。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612802eeba4490 := remaining .day 30
theorem rule_4028abcc6127779301612802eeba4490 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802eeba4490 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612802eeba4490 .day 29, left_4028abcc6127779301612802eeba4490 .day 30, left_4028abcc6127779301612802eeba4490 .day 31, left_4028abcc6127779301612802eeba4490 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十条　建设单位或者个人应当依法向市城乡规划主管部门申请建设工程规划许可证，市城乡规划主管部门应当自受理申请之日起二十日内作出决定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_2c90e5b96a292396016ab05d199d0d07 := remaining .day 20
theorem rule_2c90e5b96a292396016ab05d199d0d07 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016ab05d199d0d07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96a292396016ab05d199d0d07 .day 19, left_2c90e5b96a292396016ab05d199d0d07 .day 20, left_2c90e5b96a292396016ab05d199d0d07 .day 21, left_2c90e5b96a292396016ab05d199d0d07 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文
第五十二条　违反本条例第二十二条规定影响市容环境卫生的，责令改正；拒不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a1440cda01a181b45e6720d3 := inBand 100000 500000
theorem rule_ff808181a1440cda01a181b45e6720d3 (fen : Nat) :
    fine_ff808181a1440cda01a181b45e6720d3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440cda01a181b45e6720d3 99999, fine_ff808181a1440cda01a181b45e6720d3 100000, fine_ff808181a1440cda01a181b45e6720d3 500000, fine_ff808181a1440cda01a181b45e6720d3 500001) =
    (false, true, true, false) := by decide

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文
第十六条　违反本办法规定，在无居民海岛上有下列行为之一的，由市海洋与渔业行政主管部门按照下列规定予以处理：
（一）采石、挖砂、采伐林木的，责令停止违法行为，没收违法所得，可以并处二万元以下的罚款；
（二）进行生产、建设活动或者组织开展旅游活动的，责令停止违法行为，没收违法所得，并处二万元以上二十万元以下的罚款，责令限期自行拆除违法建（构）筑物和设施，逾期拒不拆除的，依法申请人民法院强制执行；
（三）进行严重改变无居民海岛地形、地貌等影响自然生态的活动的，责令停止违法行为，限期整治，依法赔偿损失，没收违法所得，并处五万元以上五十万元以下的罚款。逾期未整治的，依法由市海洋与渔业行政主管部门负责组织整治，整治费用由利用者承担。
违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebfec4acf6338 := inBand 2000000 20000000
theorem rule_ff8080816eb1afb8016ebfec4acf6338 (fen : Nat) :
    fine_ff8080816eb1afb8016ebfec4acf6338 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebfec4acf6338 1999999, fine_ff8080816eb1afb8016ebfec4acf6338 2000000, fine_ff8080816eb1afb8016ebfec4acf6338 20000000, fine_ff8080816eb1afb8016ebfec4acf6338 20000001) =
    (false, true, true, false) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第二十二条　保障对象享受最低生活保障待遇期间家庭收入、家庭财产或者家庭人口发生变化的，应当按照本办法规定的审批程序办理增发、减发或者停发最低生活保障补助金手续。
户籍在本市内迁移的保障对象，应当自迁移之日起三十日内办理最低生活保障迁移手续。
区民政部门以及镇(街道)应当及时办理增发、减发、停发以及迁移最低生活保障补助金手续。
期限余量 · 「自迁移之日起三十日内」
-/
def left_4028abcc612777930161285da3df1cdc := remaining .day 30
theorem rule_4028abcc612777930161285da3df1cdc (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285da3df1cdc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285da3df1cdc .day 29, left_4028abcc612777930161285da3df1cdc .day 30, left_4028abcc612777930161285da3df1cdc .day 31, left_4028abcc612777930161285da3df1cdc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文
第五十六条　违反本条例第五十一条规定，休闲旅游船舶未遵守航行、停泊规定的，由海事机构对船舶经营人或者所有人处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161282d9e4b70e6 := inBand 200000 500000
theorem rule_4028abcc612777930161282d9e4b70e6 (fen : Nat) :
    fine_4028abcc612777930161282d9e4b70e6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161282d9e4b70e6 199999, fine_4028abcc612777930161282d9e4b70e6 200000, fine_4028abcc612777930161282d9e4b70e6 500000, fine_4028abcc612777930161282d9e4b70e6 500001) =
    (false, true, true, false) := by decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文
第十条　市海洋行政主管部门在接到海域使用申请的全部材料之后，提出初审意见，报市人民政府批准。对海域使用申请应自接到全部申请材料之日起三十日内作出批准或者不批准的决定。
对批准有偿使用海域的，依法申领不动产权属证书，确定海域使用权，由市海洋行政主管部门向海域使用者收取海域使用金。
对不同意使用海域的，由市海洋行政主管部门向申请人书面说明理由。
按照国家规定的审批权限，对需上报审批的用海项目按照国家有关规定办理。
期限余量 · 「自接到全部申请材料之日起三十日内」
-/
def left_ff8080816eb1afb8016ebfe6fb2661db := remaining .day 30
theorem rule_ff8080816eb1afb8016ebfe6fb2661db (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfe6fb2661db .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebfe6fb2661db .day 29, left_ff8080816eb1afb8016ebfe6fb2661db .day 30, left_ff8080816eb1afb8016ebfe6fb2661db .day 31, left_ff8080816eb1afb8016ebfe6fb2661db .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第二十二条　物业服务企业应当自物业服务合同签订之日起三十日内将物业服务合同向物业所在区建设行政主管部门备案。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff8081817e008c43017e08c59c561c61 := remaining .day 30
theorem rule_ff8081817e008c43017e08c59c561c61 (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e08c59c561c61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008c43017e08c59c561c61 .day 29, left_ff8081817e008c43017e08c59c561c61 .day 30, left_ff8081817e008c43017e08c59c561c61 .day 31, left_ff8081817e008c43017e08c59c561c61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第六十一条　违反本条例第三十六条第五款规定，从事可能产生粉尘污染的运输过程未采取有效防护措施的，由交通运输、城市管理行政执法部门按照职责分工责令改正，处二千元以上二万元以下的罚款，拒不改正的，车辆不得上道路行驶；从事可能产生粉尘污染的装卸、室外加工未采取有效防护措施的，由城市管理行政执法部门责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1440cda01a181b2b38720be := inBand 1000000 10000000
theorem rule_ff808181a1440cda01a181b2b38720be (fen : Nat) :
    fine_ff808181a1440cda01a181b2b38720be fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1440cda01a181b2b38720be 999999, fine_ff808181a1440cda01a181b2b38720be 1000000, fine_ff808181a1440cda01a181b2b38720be 10000000, fine_ff808181a1440cda01a181b2b38720be 10000001) =
    (false, true, true, false) := by decide

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文
第十六条　违反本规定，有下列行为之一的，分别承担法律责任：
（一）无证开采砂、石、土资源的，由城市管理行政执法部门责令限期治理、赔偿损失，没收违法所得，并处以每立方米一百元以上二百元以下的罚款；
（二）越界开采的，由城市管理行政执法部门责令退回界内开采、限期治理、赔偿损失，没收违法所得，并可处以越界开采的砂、石、土每立方米一百元以上二百元以下罚款，拒不改正的，由市资源规划管理部门吊销采矿许可证；
（三）不严格按照开采方案进行开采，使砂、石、土资源遭到严重破坏的，由资源规划管理部门责令限期治理、赔偿损失，并处以二千元以上三万元以下的罚款，情节严重的，由市资源规划管理部门吊销采矿许可证；
（四）不治理或者不按照治理方案进行治理的，依职责分工由各行政管理部门责令限期治理、赔偿损失，并可处以二千元以上三万元以下的罚款，情节严重的，由市资源规划管理部门吊销采矿许可证；
（五）贩卖、承运无证开采砂、石、土的，由城市管理行政执法部门处以每立方米一百元罚款；
（六）在规定的期限内不缴纳或者未足额缴纳资源补偿费、采矿权出让收益的，由市资源规划管理部门责令限期缴纳，并从滞纳之日起按日加收滞纳金额千分之二的滞纳金；在限期内仍不缴纳、缴足资源补偿费、采矿权出让收益和滞纳金的，处以滞纳金额三倍以下的罚款，情节严重的，吊销采矿许可证。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff808081752b7d4301757337d966447e := inBand 10000 20000
theorem rule_ff808081752b7d4301757337d966447e (fen : Nat) :
    fine_ff808081752b7d4301757337d966447e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff808081752b7d4301757337d966447e 9999, fine_ff808081752b7d4301757337d966447e 10000, fine_ff808081752b7d4301757337d966447e 20000, fine_ff808081752b7d4301757337d966447e 20001) =
    (false, true, true, false) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第四十一条　违反本条例规定，申请社会保障性住房时不如实申报家庭人口、户籍、收入（资产）、住房等情况及其变化的，责令改正，可处一千元以上五千元以下罚款；不符合申请条件的，取消其轮候资格。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612867b857266f := inBand 100000 500000
theorem rule_4028abcc6127779301612867b857266f (fen : Nat) :
    fine_4028abcc6127779301612867b857266f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612867b857266f 99999, fine_4028abcc6127779301612867b857266f 100000, fine_4028abcc6127779301612867b857266f 500000, fine_4028abcc6127779301612867b857266f 500001) =
    (false, true, true, false) := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文
第三十八条　违反本条例第十八条规定，市级重点用能单位无正当理由拒不落实整改要求或者整改没有达到要求的，由市节能行政主管部门处以二十万元以上三十万元以下罚款。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebfcc73d45afc := inBand 20000000 30000000
theorem rule_ff8080816eb1afb8016ebfcc73d45afc (fen : Nat) :
    fine_ff8080816eb1afb8016ebfcc73d45afc fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebfcc73d45afc 19999999, fine_ff8080816eb1afb8016ebfcc73d45afc 20000000, fine_ff8080816eb1afb8016ebfcc73d45afc 30000000, fine_ff8080816eb1afb8016ebfcc73d45afc 30000001) =
    (false, true, true, false) := by decide

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文
第二十六条　有下列行为之一的，由城市管理综合行政执法部门按照下列规定予以处罚：
（一）违反第十一条第一项规定的，责令退还所占风景名胜资源，并可处五千元以上五万元以下罚款；
（二）违反第十一条第二项规定的，责令限期拆除，恢复原状，并处以工程造价百分之三至百分之五的罚款；
（三）违反第十一条第三项规定的，责令改正，恢复原貌，并可处五百元以上三千元以下罚款；
（四）违反第十一条第六项规定的，责令改正，并可处一百元以上一千元以下罚款；
（五）违反第十三条规定的，责令改正，恢复原状，没收违法所得，并可处二千元以上一万元以下罚款；
（六）违反第二十二条规定的，在施工中未采取保护措施，造成污染和破坏景观的，责令改正，处以一千元以上五千元以下罚款；
（七）违反第二十五条规定的，责令改正，退还或者没收向游客收取的费用，并可处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebff5234a64e8 := inBand 100000 500000
theorem rule_ff8080816eb1afb8016ebff5234a64e8 (fen : Nat) :
    fine_ff8080816eb1afb8016ebff5234a64e8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebff5234a64e8 99999, fine_ff8080816eb1afb8016ebff5234a64e8 100000, fine_ff8080816eb1afb8016ebff5234a64e8 500000, fine_ff8080816eb1afb8016ebff5234a64e8 500001) =
    (false, true, true, false) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文
第二十八条　违反本办法，擅自使用与"厦门老字号"相同或者近似的字样、标志或者其组合的，由市场监督管理部门责令限期改正；拒不改正的，处以违法所得一倍以上五倍以下的罚款，没有违法所得的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612802b5104454 := inBand 200000 1000000
theorem rule_4028abcc6127779301612802b5104454 (fen : Nat) :
    fine_4028abcc6127779301612802b5104454 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612802b5104454 199999, fine_4028abcc6127779301612802b5104454 200000, fine_4028abcc6127779301612802b5104454 1000000, fine_4028abcc6127779301612802b5104454 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
