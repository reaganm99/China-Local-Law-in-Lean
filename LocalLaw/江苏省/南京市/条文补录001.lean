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

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第十二条　城墙及保护范围内禁止下列行为：
（一）建设与城墙保护或者合理利用无关的建（构）筑物以及户外广告设施；
（二）从事可能影响城墙安全的施工、爆破、钻探、挖掘、堆载作业；
（三）在城墙和城墙保护标志上刻划、涂画、张贴；
（四）倾倒垃圾，丢弃危害城墙安全的废弃物；
（五）架设、安装与城墙保护或者合理利用无关的设备、装置；
（六）拆城墙取砖、采石或者取土、种植作物；
（七）擅自在墙体上打桩、挂线、凿孔、砌浆；
（八）存储易燃易爆物品；
（九）从事造成城墙潮湿、高温、放射、振动等危害城墙安全的活动；
（十）法律、法规规定的其他禁止行为。
禁止行为 · 「城墙及保护范围内禁止下列行为：」
-/
def check_36ace71d0dac_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_36ace71d0dac_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_36ace71d0dac_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_36ace71d0dac_12, and_assoc]
example : (check_36ace71d0dac_12 false false false false false false false false false false, check_36ace71d0dac_12 false false false false false false false false false true, check_36ace71d0dac_12 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第三十四条　违反本条例第十二条第五项、第六项、第七项规定的，由文化遗产保护行政主管部门责令改正，并处一万元以上三万元以下罚款。
违反本条例第十二条第八项、第九项规定的，由文化遗产保护行政主管部门责令改正，给予警告，情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_36ace71d0dac_34 := inBand 1000000 3000000
theorem rule_36ace71d0dac_34 (fen : Nat) :
    check_36ace71d0dac_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_36ace71d0dac_34 999999, check_36ace71d0dac_34 1000000, check_36ace71d0dac_34 3000000, check_36ace71d0dac_34 3000001) =
    (false, true, true, false) := by decide

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文
第二十五条　风景区管理机构应当加强风景区的治安、安全工作，采取必要的安全保障措施，在危险地带设置警示标志，制定旅游高峰期间安全疏导游客等应急预案，建立和维护良好的公共秩序，保障游客安全和景物完好。
风景区管理机构接到有关投诉、举报后应当在十五日内处理完毕；情况复杂需要调查的，经批准可以延长至三十日；应当由其他有关部门处理的，应当在五日内转交有关部门处理，并告知投诉人、举报人。
日数余量 · 「十五日内」
-/
def check_df2e58e35d50_25 := remaining .day 15
theorem rule_df2e58e35d50_25 (used : Nat) :
    (∃ r : Int, check_df2e58e35d50_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_df2e58e35d50_25 .day 14, check_df2e58e35d50_25 .day 15, check_df2e58e35d50_25 .day 16, check_df2e58e35d50_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文
第二十六条　违反本条例规定，有下列行为之一的，由风景区管理机构责令其改正，并可以视情节轻重予以相应处罚:
（一）攀折、刻划林木、采摘花卉、挖掘草药，经劝阻拒不改正的，处以五十元罚款；
（二）在禁火区内吸烟的，处以一百元罚款；动用明火以及燃烧树叶、荒草、垃圾的，对个人处以二百元以上二千元以下罚款，对单位处以一万元以上五万元以下罚款；造成损失的，应当予以赔偿，并依法承担相应责任；
（三）未按照登山道示意图标明的线路登山，经劝阻拒不改正的，处以五十元罚款；
（四）擅自砍伐、移植以及其他损害林木的，按照规定标准赔偿，并处以损害林木价值一至五倍罚款；
（五）擅自摆摊设点和兜售物品的，处以一百元以上二千元以下罚款；
（六）捕猎野生动物的，没收捕猎工具；没有猎获物的，处以一千元以上二千元以下罚款；有猎获物的，没收猎获物，并处以二千元以上五千元以下罚款；
（七）在风景区内进行毁林开垦、建坟立碑、擅自采砂取土等活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以一千元以上一万元以下罚款；
（八）未经批准或者不按照批准要求在风景区内从事建设活动的，责令停止建设、限期拆除，对个人处以二万元以上五万元以下罚款，对单位处以二十万元以上五十万元以下罚款；
（九）排放未经处理或者处理后未达标污水的，责令停止违法行为，处以一万元以上三万元以下罚款；导致水资源、水环境自然状态发生改变的，责令限期恢复原状或者采取其他补救措施，同时承担治理责任，并处以五万元以上十万元以下罚款；情节严重的，并处以十万元以上二十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_df2e58e35d50_26 := inBand 20000 200000
theorem rule_df2e58e35d50_26 (fen : Nat) :
    check_df2e58e35d50_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_df2e58e35d50_26 19999, check_df2e58e35d50_26 20000, check_df2e58e35d50_26 200000, check_df2e58e35d50_26 200001) =
    (false, true, true, false) := by decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文
第十四条　市人大常委会关于重大事项的决议、决定，有关国家机关应当执行，并在决议、决定规定的时间内报告贯彻实施情况；没有规定报告期限的，应当在决议、决定生效后九十日内向市人大常委会报告执行情况；需要较长时间完成的，经主任会议同意可以分阶段报告。
市人大常委会审议重大事项报告，不作决议、决定的，市人大常委会办公厅应当在闭会后十日内将审议意见转送报告机关。报告机关应当按照市人大常委会审议意见办理的相关规定报告办理情况。
日数余量 · 「九十日内」
-/
def check_e6828a162da1_14 := remaining .day 90
theorem rule_e6828a162da1_14 (used : Nat) :
    (∃ r : Int, check_e6828a162da1_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e6828a162da1_14 .day 89, check_e6828a162da1_14 .day 90, check_e6828a162da1_14 .day 91, check_e6828a162da1_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第十二条　符合业主大会成立条件的，街道办事处（镇人民政府）应当在收到建设单位或者十人以上的业主联名提出筹备业主大会书面申请后六十日内，组织成立业主大会筹备组。
筹备组人数应当为五至十一人的单数。筹备组可以由业主成员以及街道办事处（镇人民政府）、建设单位、居（村）民委员会等派员组成。筹备组组长由街道办事处（镇人民政府）指定人员担任。业主成员由业主自荐或者联名推荐、社区（村）党组织推荐、居（村）民委员会推荐等方式产生，业主成员不少于筹备组成员的百分之六十。
筹备组中业主成员的推荐办法由街道办事处（镇人民政府）确定，并事先告知全体业主。筹备组应当自成立之日起七日内，将成员名单在物业管理区域内显著位置公示。业主对筹备组成员有异议的，由街道办事处（镇人民政府）协调解决。
筹备组正式开展筹备工作前，物业管理行政主管部门、街道办事处（镇人民政府）应当对筹备组成员进行物业管理相关知识的培训。
日数余量 · 「六十日内」
-/
def check_0d36b2fd5de1_12 := remaining .day 60
theorem rule_0d36b2fd5de1_12 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0d36b2fd5de1_12 .day 59, check_0d36b2fd5de1_12 .day 60, check_0d36b2fd5de1_12 .day 61, check_0d36b2fd5de1_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第十四条　筹备组应当自成立之日起九十日内完成下列筹备工作，并召开首次业主大会会议：
（一）确定首次业主大会会议召开的时间、地点、内容和形式；
（二）拟订管理规约和业主大会议事规则草案，其中议事规则草案中可以约定是否设立业主代表、业主监事会，拟订业主小组划分方案草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）拟定首届业主委员会成员候选人条件、名单和选举办法；
（五）确定首次业主大会会议的召开方案、表决议案；
（六）召开首次业主大会会议的其他筹备工作。
前款内容应当在首次业主大会会议召开十五日前在物业管理区域内显著位置公告，公告时间不少于七日。业主对公告内容有异议的，应当在公告期间以书面形式向筹备组提出意见，筹备组应当自收到书面意见之日起七日内集体讨论决定是否采纳并书面答复。
筹备组未在九十日内完成前款所述筹备工作的，由街道办事处（镇人民政府）书面公告筹备组解散。筹备阶段发生诉讼、复议，或者对筹备组成员有异议的，诉讼、复议和异议处理期间不包含在筹备期限内。
业主大会会议召开后，筹备组应当将会议表决统计结果、表决清单在物业管理区域内显著位置向全体业主公示，公示时间不少于七日。表决清单内容应当包括参加表决的业主具体房号、表决票权数和具体表决意见。业主大会依法成立后，筹备组自动解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_0d36b2fd5de1_14 := remaining .day 90
theorem rule_0d36b2fd5de1_14 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_0d36b2fd5de1_14 .day 89, check_0d36b2fd5de1_14 .day 90, check_0d36b2fd5de1_14 .day 91, check_0d36b2fd5de1_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第十七条　业主小组范围内的全体业主推选本小组出席业主大会会议的业主代表。业主小组议事由该小组推选产生的业主代表主持，共同讨论决定本小组范围内共用部位、共用设施设备的维修、养护、更新和改造等事项。
业主小组作出的决定应当符合管理规约、业主大会议事规则的规定，不得违反业主大会或者业主大会授权的业主委员会作出的决定，并在作出决定后七日内告知业主委员会。
日数余量 · 「七日内」
-/
def check_0d36b2fd5de1_17 := remaining .day 7
theorem rule_0d36b2fd5de1_17 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0d36b2fd5de1_17 .day 6, check_0d36b2fd5de1_17 .day 7, check_0d36b2fd5de1_17 .day 8, check_0d36b2fd5de1_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十条　业主委员会由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督。
业主人数较少，经全体业主一致同意决定不选举产生业主委员会的，由全体业主共同履行业主委员会的职责。
业主委员会应当自选举产生之日起三十日内依法向街道办事处（镇人民政府）备案；不选举产生业主委员会的，由业主大会向街道办事处（镇人民政府）备案。
备案材料齐全的，街道办事处（镇人民政府）应当在五个工作日内出具书面备案证明，并在备案后七个工作日内将备案材料抄送区、江北新区物业管理行政主管部门及公安机关、居（村）民委员会；备案材料不齐全的，街道办事处（镇人民政府）不予备案，并书面告知须补齐的材料。
管理规约、业主大会议事规则修改，或者业主委员会成员更换的，业主委员会应当自变更之日起十五日内向原备案机关办理变更备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_0d36b2fd5de1_20 := remaining .day 30
theorem rule_0d36b2fd5de1_20 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d36b2fd5de1_20 .day 29, check_0d36b2fd5de1_20 .day 30, check_0d36b2fd5de1_20 .day 31, check_0d36b2fd5de1_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十三条　业主委员会成员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权，或者拒绝执行业主大会决定；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）未经业主依法共同决定，与物业服务企业签订或者解除物业服务合同；
（七）挪用或者侵占住宅专项维修资金、公共收益等业主共有财产；
（八）索取、非法收受建设单位、物业服务企业或者有利害关系的单位、个人提供的利益或者报酬；
（九）利用职务之便要求物业服务企业减免物业费；
（十）违反法律、法规规定或者超越业主大会赋予的职权，侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会成员不得有下列行为：」
-/
def check_0d36b2fd5de1_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0d36b2fd5de1_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0d36b2fd5de1_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0d36b2fd5de1_23, and_assoc]
example : (check_0d36b2fd5de1_23 false false false false false false false false false false, check_0d36b2fd5de1_23 false false false false false false false false false true, check_0d36b2fd5de1_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十九条　物业管理委员会应当依法履行职责，依照法律、法规的规定，就住宅小区共同管理事项征求全体业主意见，形成业主共同决定。
物业管理委员会自业主委员会成立之日起停止履行职责，并在七日内与业主委员会办理移交手续后解散。
日数余量 · 「七日内」
-/
def check_0d36b2fd5de1_29 := remaining .day 7
theorem rule_0d36b2fd5de1_29 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0d36b2fd5de1_29 .day 6, check_0d36b2fd5de1_29 .day 7, check_0d36b2fd5de1_29 .day 8, check_0d36b2fd5de1_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第三十三条　业主委员会成员、物业管理委员会中的业主成员、业主代表有下列情形之一的，其职务自行终止，并应当自终止之日起七日内移交其使用、保管的文书、印章以及其他属于全体业主所有的财物：
（一）不再具有本物业管理区域业主身份的；
（二）以书面形式提出辞职的；
（三）符合管理规约、业主大会议事规则约定的其他情形的。
业主委员会成员有下列情形之一的，由业主委员会决定暂停执行职务，并提请下次业主大会会议决定罢免或者恢复执行职务：
（一）拒不履行业主义务且拒不改正的；
（二）不履行业主委员会成员职责和义务的；
（三）其他不宜担任业主委员会成员的情形。
业主委员会成员、物业管理委员会中的业主成员、业主代表职务自行终止、暂停执行、被罢免或者恢复执行的，业主委员会、物业管理委员会、业主小组应当在物业管理区域内显著位置公示，公示时间不得少于七日。
日数余量 · 「自终止之日起七日内」
-/
def check_0d36b2fd5de1_33 := remaining .day 7
theorem rule_0d36b2fd5de1_33 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0d36b2fd5de1_33 .day 6, check_0d36b2fd5de1_33 .day 7, check_0d36b2fd5de1_33 .day 8, check_0d36b2fd5de1_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第三十四条　业主认为业主大会、业主委员会作出的决定违反法律、法规规定的，可以向区、江北新区物业管理行政主管部门或者街道办事处（镇人民政府）书面提出撤销申请；认为物业管理委员会作出的决定违反法律、法规规定的，可以向区、江北新区物业管理行政主管部门书面提出撤销申请。
区、江北新区物业管理行政主管部门、街道办事处（镇人民政府）应当在十五个工作日内将审查结果书面告知申请人；业主大会、业主委员会、物业管理委员会作出的决定违反法律、法规的，应当责令其限期改正或者撤销其决定并通告全体业主。
工作日数余量 · 「十五个工作日内」
-/
def check_0d36b2fd5de1_34 := remaining .workday 15
theorem rule_0d36b2fd5de1_34 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0d36b2fd5de1_34 .workday 14, check_0d36b2fd5de1_34 .workday 15, check_0d36b2fd5de1_34 .workday 16, check_0d36b2fd5de1_34 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第三十八条　物业服务企业应当设立业主共有资金专用账户。物业服务企业应当按照合同约定公布业主共有资金专用账户收支情况，每年不得少于一次。业主大会或者业主委员会设立业主共有资金基本账户后十五日内，物业服务企业撤销业主共有资金专用账户，并将属于业主共有的资金转入业主共有资金基本账户。
日数余量 · 「十五日内」
-/
def check_0d36b2fd5de1_38 := remaining .day 15
theorem rule_0d36b2fd5de1_38 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d36b2fd5de1_38 .day 14, check_0d36b2fd5de1_38 .day 15, check_0d36b2fd5de1_38 .day 16, check_0d36b2fd5de1_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第四十五条　物业服务企业应当将下列信息在物业管理区域内显著位置公示：
（一）物业服务企业的基本信息、项目负责人的基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式，以及物业费、公共收益收支情况、公共水电分摊费情况；
（三）电梯、消防、监控等专项设施设备的日常维修保养单位的名称、资质、联系方式和应急处置方案等；
（四）住宅专项维修资金使用情况；
（五）房屋装饰装修及使用过程中的结构变动等安全事项；
（六）其他应当公示的信息。
前款第一项至第四项应当长期公开。上述信息有变更的，物业服务企业应当自信息变更之日起七日内重新公开。业主对公示内容有异议的，物业服务企业应当予以答复。
日数余量 · 「自信息变更之日起七日内」
-/
def check_0d36b2fd5de1_45 := remaining .day 7
theorem rule_0d36b2fd5de1_45 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0d36b2fd5de1_45 .day 6, check_0d36b2fd5de1_45 .day 7, check_0d36b2fd5de1_45 .day 8, check_0d36b2fd5de1_45 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第四十六条　物业服务企业应当严格遵守法律、法规和物业服务合同的约定，提供相应的服务，并不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准；
（二）未经业主大会同意提高物业服务收费标准；
（三）未经业主大会同意或者物业服务合同中无相关约定，处分属于业主共有的财产；
（四）未经业主大会同意将物业费、公共水电分摊费、汽车停放费等捆绑收费；
（五）挪用住宅专项维修资金、公共收益等业主共有财产；
（六）未履行生活垃圾分类投放管理责任，或者未按照规定建立并落实生活垃圾分类投放日常管理制度；
（七）其他违反法律、法规规定的行为。
禁止行为 · 「物业服务企业应当严格遵守法律、法规和物业服务合同的约定，提供相应的服务，并不得有下列行为：」
-/
def check_0d36b2fd5de1_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0d36b2fd5de1_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0d36b2fd5de1_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0d36b2fd5de1_46, and_assoc]
example : (check_0d36b2fd5de1_46 false false false false false false false, check_0d36b2fd5de1_46 false false false false false false true, check_0d36b2fd5de1_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第五十三条　物业费可以采取酬金制或者包干制等方式，具体收费方式由物业服务合同约定。物业服务资金管理应当坚持公开、透明、质价相符的原则。
物业费实行酬金制的，预收的物业服务支出费用属于代管性质，为所交纳的业主所有。除了合同约定的物业服务企业收取的酬金，物业服务企业不得将其用于物业服务合同约定以外的支出。
物业费实行酬金制的，物业服务企业应当每年向业主大会或者全体业主公布物业服务资金年度预决算，每季度公布物业服务资金的收支情况。业主、业主大会或者业主委员会对公布的物业服务资金年度预决算和物业服务资金的收支情况提出质询的，物业服务企业应当自收到书面质询之日起七日内书面答复。
日数余量 · 「自收到书面质询之日起七日内」
-/
def check_0d36b2fd5de1_53 := remaining .day 7
theorem rule_0d36b2fd5de1_53 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0d36b2fd5de1_53 .day 6, check_0d36b2fd5de1_53 .day 7, check_0d36b2fd5de1_53 .day 8, check_0d36b2fd5de1_53 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第五十六条　禁止下列影响物业管理区域公共安全的行为：
（一）损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品；
（二）违反安全标准存放易燃、易爆、剧毒、放射性等危险性物品；
（三）损坏或者擅自停用公共消防设施和器材，妨碍疏散通道、安全出口、消防车通道畅通；
（四）擅自架设电线、电缆等；
（五）擅自占用通风采光井、电缆井、管道井等竖向管井以及楼道等业主共有区域堆放物品；
（六）携带电动自行车或者其蓄电池进入住宅电梯或者户内；
（七）违反用电安全要求私拉电线和插座为电动自行车充电；
（八）在住宅公共门厅、疏散通道、楼梯间、安全出口、不符合消防安全要求的架空层、消防车通道及其两侧影响通行的区域停放电动自行车或者为电动自行车充电；
（九）从建筑物中抛掷物品；
（十）法律、法规、临时管理规约和管理规约禁止的其他行为。
禁止行为 · 「禁止下列影响物业管理区域公共安全的行为：」
-/
def check_0d36b2fd5de1_56 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0d36b2fd5de1_56 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0d36b2fd5de1_56 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0d36b2fd5de1_56, and_assoc]
example : (check_0d36b2fd5de1_56 false false false false false false false false false false, check_0d36b2fd5de1_56 false false false false false false false false false true, check_0d36b2fd5de1_56 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第五十七条　禁止下列影响物业管理秩序的行为：
（一）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的厨房、卧室、起居室、书房的上方；
（二）违反市人民政府有关房屋出租规定；
（三）违法建设建筑物、构筑物，或者破坏、擅自改变房屋外貌、车位用途；
（四）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（五）损毁树木、绿地；
（六）未按照规定分类投放垃圾，或者随意排放污水、弃置杂物、露天焚烧杂物；
（七）制造超过规定标准的噪声、振动；
（八）在规定区域外停放车辆；
（九）擅自在建筑物、构筑物上悬挂、张贴、涂写、刻画；
（十）违反规定饲养动物；
（十一）法律、法规、临时管理规约和管理规约禁止的其他行为。
禁止行为 · 「禁止下列影响物业管理秩序的行为：」
-/
def check_0d36b2fd5de1_57 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0d36b2fd5de1_57 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0d36b2fd5de1_57 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0d36b2fd5de1_57, and_assoc]
example : (check_0d36b2fd5de1_57 false false false false false false false false false false false, check_0d36b2fd5de1_57 false false false false false false false false false false true, check_0d36b2fd5de1_57 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第五十九条　业主转让或者出租物业专有部分、设立居住权或者依法改变共有部分用途的，应当及时告知物业服务企业，将临时管理规约、管理规约、物业服务收费标准等事项告知受让人或者承租人，并对物业费的结算作出明确约定。受让人应当在办理产权交易手续之日起三十日内，将物业产权转移情况、业主姓名、联系方式等告知物业服务企业和业主委员会。
业主在处分本物业管理区域内不动产时，应当向物业买受人出具交纳物业费的证明。
日数余量 · 「三十日内」
-/
def check_0d36b2fd5de1_59 := remaining .day 30
theorem rule_0d36b2fd5de1_59 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d36b2fd5de1_59 .day 29, check_0d36b2fd5de1_59 .day 30, check_0d36b2fd5de1_59 .day 31, check_0d36b2fd5de1_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第六十五条　发生下列危及房屋安全和人身财产安全的紧急情况，需要立即进行维修、更新和改造的，业主大会、业主委员会、物业管理委员会可以向区、江北新区物业管理行政主管部门提出资金使用申请：
（一）电梯故障；
（二）消防设施存在重大火灾隐患；
（三）屋面、外墙渗漏，严重影响房屋使用；
（四）二次供水水泵运行中断，但专业经营单位负责二次供水水泵设备维修、养护的除外；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍；
（六）楼顶、楼体外立面存在脱落危险；
（七）其他危及房屋安全和人身财产安全的紧急情况。
区、江北新区物业管理行政主管部门应当自收到应急维修资金使用书面申请之日起二个工作日内完成审核。应急维修工程竣工验收后，应当将使用维修资金总额及业主分摊情况在物业管理区域内显著位置公示。
区、江北新区物业管理行政主管部门应当方便快捷地处理应急维修事项，并加强监督管理，保障资金安全，对维修项目的方案制定、预算编制、工程实施、竣工验收、决算造价审核等环节实施全过程监管。前述事项可以委托第三方评估机构开展评估。
对本条第一款规定的应急维修情形相关主体未及时提出申请的，区、江北新区物业管理行政主管部门和街道办事处（镇人民政府）应当督促业主和业主委员会或者相关责任人限期维修，也可以组织代为维修。代为维修费用经审核后，向业主公示并依法列支。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起二个工作日内」
-/
def check_0d36b2fd5de1_65 := remaining .workday 2
theorem rule_0d36b2fd5de1_65 (used : Nat) :
    (∃ r : Int, check_0d36b2fd5de1_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_0d36b2fd5de1_65 .workday 1, check_0d36b2fd5de1_65 .workday 2, check_0d36b2fd5de1_65 .workday 3, check_0d36b2fd5de1_65 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第七十六条　物业服务第三方评估机构违反本条例规定，出具的评估报告具有虚假内容、误导性陈述、重大遗漏的，由市物业管理行政主管部门责令限期改正，没收违法所得，处三万元以上五万元以下罚款，并予以公示；造成当事人损失的，应当承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0d36b2fd5de1_76 := inBand 3000000 5000000
theorem rule_0d36b2fd5de1_76 (fen : Nat) :
    check_0d36b2fd5de1_76 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0d36b2fd5de1_76 2999999, check_0d36b2fd5de1_76 3000000, check_0d36b2fd5de1_76 5000000, check_0d36b2fd5de1_76 5000001) =
    (false, true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第七十七条　业主委员会成员违反本条例第二十三条规定，有下列行为之一的，由区、江北新区物业管理行政主管部门按照下列规定进行处罚：
（一）违反第一项规定，阻挠、妨碍业主大会行使职权，或者拒绝执行业主大会决定的，责令限期改正。
（二）违反第二项、第六项规定，弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料，或者未经业主依法共同决定，与物业服务企业签订或者解除物业服务合同的，责令限期改正；逾期不改正的，给予警告或者通报批评，可以并处一千元以上三千元以下罚款。
（三）违反第七项规定，挪用或者侵占住宅专项维修资金、公共收益等业主共有财产的，责令退还，给予警告，没收违法所得，可以并处挪用、侵占金额二倍以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0d36b2fd5de1_77 := inBand 100000 300000
theorem rule_0d36b2fd5de1_77 (fen : Nat) :
    check_0d36b2fd5de1_77 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0d36b2fd5de1_77 99999, check_0d36b2fd5de1_77 100000, check_0d36b2fd5de1_77 300000, check_0d36b2fd5de1_77 300001) =
    (false, true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第七十八条　业主委员会成员、物业管理委员会中的业主成员、业主代表资格终止后，违反本条例第三十三条规定，拒不移交其所使用、保管的文书、财务、印章等档案、资料的，由区、江北新区物业管理行政主管部门责令限期改正；逾期不改正的，给予警告或者通报批评，可以并处一千元以上三千元以下罚款；造成其他业主损失的，依法承担民事责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0d36b2fd5de1_78 := inBand 100000 300000
theorem rule_0d36b2fd5de1_78 (fen : Nat) :
    check_0d36b2fd5de1_78 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0d36b2fd5de1_78 99999, check_0d36b2fd5de1_78 100000, check_0d36b2fd5de1_78 300000, check_0d36b2fd5de1_78 300001) =
    (false, true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第七十九条　建设单位违反本条例规定，有下列情形之一的，由区、江北新区物业管理行政主管部门责令限期改正；逾期不改正的，予以通报，并按照下列规定进行处罚：
（一）违反本条例第十一条第一款、第四十一条规定，未按照要求报送筹备首次业主大会会议所需的文件资料或者未移交物业服务相关资料的，处一万元以上十万元以下罚款；
（二）违反本条例第十一条第二款规定，未按照要求交纳首次业主大会会议筹备经费的，处五万元以上十万元以下罚款；
（三）违反本条例第三十九条规定，未按照要求委托物业服务第三方评估机构对物业服务企业履行合同约定的服务标准进行评估的，处五万元以上十万元以下罚款；
（四）违反本条例第六十二条规定，未按照要求交纳住宅专项维修资金的，处应交纳资金百分之十以上百分之三十以下的罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0d36b2fd5de1_79 := inBand 1000000 10000000
theorem rule_0d36b2fd5de1_79 (fen : Nat) :
    check_0d36b2fd5de1_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0d36b2fd5de1_79 999999, check_0d36b2fd5de1_79 1000000, check_0d36b2fd5de1_79 10000000, check_0d36b2fd5de1_79 10000001) =
    (false, true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第八十条　物业服务企业违反本条例规定，有下列行为之一的，由区、江北新区物业管理行政主管部门按照下列规定进行处罚：
（一）违反第四十五条第一款第一项、第三项、第四项、第五项规定，未按照要求公示相关信息的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（二）违反第四十六条第二项、第四项规定，擅自提高物业服务收费标准或者将物业费、公共水电分摊费、汽车停放费等捆绑收费的，责令限期改正，给予警告，可以并处一万元以上十万元以下罚款。
（三）违反第四十六条第五项规定，挪用住宅专项维修资金、公共收益等业主共有财产的，责令退还，给予警告，没收违法所得，可以并处挪用金额二倍以下罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0d36b2fd5de1_80 := inBand 1000000 5000000
theorem rule_0d36b2fd5de1_80 (fen : Nat) :
    check_0d36b2fd5de1_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0d36b2fd5de1_80 999999, check_0d36b2fd5de1_80 1000000, check_0d36b2fd5de1_80 5000000, check_0d36b2fd5de1_80 5000001) =
    (false, true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第八十二条　违反本条例第五十六条规定，有下列影响物业管理区域公共安全行为之一，拒不听从劝阻、制止的，由消防救援机构或者其委托的符合法定条件的组织按照下列规定进行处罚；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任：
（一）违反第六项规定，携带电动自行车或者其蓄电池进入住宅电梯的，处二百元以上一千元以下罚款；
（二）违反第七项规定，未按照用电安全要求私拉电线和插座为电动自行车充电的，责令改正，处警告或者五百元以下罚款；
（三）违反第八项规定，在禁止区域停放电动自行车或者为电动自行车充电的，责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0d36b2fd5de1_82 := inBand 20000 100000
theorem rule_0d36b2fd5de1_82 (fen : Nat) :
    check_0d36b2fd5de1_82 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0d36b2fd5de1_82 19999, check_0d36b2fd5de1_82 20000, check_0d36b2fd5de1_82 100000, check_0d36b2fd5de1_82 100001) =
    (false, true, true, false) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第七条　单位应当自设立之日起三十日内，持单位营业执照或者设立单位的批准文件、组织机构代码证、基本存款账户开户许可证、经办人身份证到管理中心办理住房公积金缴存登记，并自登记之日起二十日内持管理中心的审核文件，到受委托银行办理职工住房公积金账户设立手续。
日数余量 · 「自设立之日起三十日内」
-/
def check_3bb4f3e4859a_7 := remaining .day 30
theorem rule_3bb4f3e4859a_7 (used : Nat) :
    (∃ r : Int, check_3bb4f3e4859a_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bb4f3e4859a_7 .day 29, check_3bb4f3e4859a_7 .day 30, check_3bb4f3e4859a_7 .day 31, check_3bb4f3e4859a_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第八条　单位录用职工的，应当自录用之日起三十日内，持录用职工的证明文件、职工身份证和经办人身份证到管理中心办理住房公积金缴存登记，并自登记之日起二十日内持管理中心的审核文件，到受委托银行办理职工住房公积金账户设立或者转移手续。
职工与原单位终止劳动关系的，原单位应当自劳动关系终止之日起三十日内到管理中心办理变更登记，并自办妥变更登记之日起二十日内持管理中心的审核文件，到受委托银行办理职工住房公积金账户封存或者转移手续。
日数余量 · 「自录用之日起三十日内」
-/
def check_3bb4f3e4859a_8 := remaining .day 30
theorem rule_3bb4f3e4859a_8 (used : Nat) :
    (∃ r : Int, check_3bb4f3e4859a_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bb4f3e4859a_8 .day 29, check_3bb4f3e4859a_8 .day 30, check_3bb4f3e4859a_8 .day 31, check_3bb4f3e4859a_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第十一条　单位需要提高住房公积金缴存比例，或者确有困难需要降低缴存比例、缓缴住房公积金的，应当经本单位职工代表大会或者工会讨论通过，并经管理中心审核，报管委会批准后，自接到批准文件之日起十五日内到管理中心办理变更手续。
单位降低缴存比例或者缓缴住房公积金的期限不得超过一年，超过一年需要继续降低缴存比例或者缓缴的，应当在期满之日前三十日内按前款规定重新办理变更手续。
经批准降低缴存比例或者缓缴住房公积金的单位，经济效益好转后，应当提高缴存比例或者补缴缓缴款。
本条所称确有困难，是指单位具有下列情形之一：
（一）发生严重亏损或者处于停产、半停产状态的；
（二）经依法批准缓缴养老和失业保险金的；
（三）其他确有困难的情形。
任一情形 · 「本条所称确有困难，是指单位具有下列情形之一：」
-/
def check_3bb4f3e4859a_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3bb4f3e4859a_11 (x1 x2 x3 : Bool) :
    check_3bb4f3e4859a_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3bb4f3e4859a_11, and_assoc]
example : (check_3bb4f3e4859a_11 false false false, check_3bb4f3e4859a_11 false false true, check_3bb4f3e4859a_11 true false false) =
    (false, true, true) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第十六条　有下列情形之一的，可以申请提取本人住房公积金，用于支付房租、物业专项维修资金、物业服务费等费用：
（一）享受城乡居民最低生活保障的；
（二）本人、配偶及子女因重大疾病造成家庭生活特别困难的；
（三）连续失业两年以上，且男职工年满四十五周岁、女职工年满四十周岁，家庭生活特别困难的；
（四）遇到其他突发事件造成家庭生活特别困难的。
任一情形 · 「有下列情形之一的，可以申请提取本人住房公积金，用于支付房租、物业专项维修资金、物业服务费等费用：」
-/
def check_3bb4f3e4859a_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3bb4f3e4859a_16 (x1 x2 x3 x4 : Bool) :
    check_3bb4f3e4859a_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3bb4f3e4859a_16, and_assoc]
example : (check_3bb4f3e4859a_16 false false false false, check_3bb4f3e4859a_16 false false false true, check_3bb4f3e4859a_16 true false false false) =
    (false, true, true) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第十七条　职工申请提取住房公积金，应当向管理中心提供本人身份证、所在单位出具的提取证明和其他相关证明材料。
管理中心应当自受理申请之日起三日内作出准予提取或者不准提取的决定，并通知申请人。准予提取的，由受委托银行办理支付手续。
日数余量 · 「自受理申请之日起三日内」
-/
def check_3bb4f3e4859a_17 := remaining .day 3
theorem rule_3bb4f3e4859a_17 (used : Nat) :
    (∃ r : Int, check_3bb4f3e4859a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3bb4f3e4859a_17 .day 2, check_3bb4f3e4859a_17 .day 3, check_3bb4f3e4859a_17 .day 4, check_3bb4f3e4859a_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第二十三条　申请住房公积金贷款的职工，应当向管理中心提交贷款申请书。
管理中心自受理贷款申请之日起十五日内作出准予贷款或者不准贷款的决定，并书面通知申请人。不准贷款的，管理中心应当说明理由。
日数余量 · 「自受理贷款申请之日起十五日内」
-/
def check_3bb4f3e4859a_23 := remaining .day 15
theorem rule_3bb4f3e4859a_23 (used : Nat) :
    (∃ r : Int, check_3bb4f3e4859a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3bb4f3e4859a_23 .day 14, check_3bb4f3e4859a_23 .day 15, check_3bb4f3e4859a_23 .day 16, check_3bb4f3e4859a_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第三十五条　管理中心不得有下列行为：
（一）向他人提供担保；
（二）在证券交易所债券市场购买国债；
（三）购买企业债券；
（四）进行任何方式的委托理财。
禁止行为 · 「管理中心不得有下列行为：」
-/
def check_3bb4f3e4859a_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3bb4f3e4859a_35 (x1 x2 x3 x4 : Bool) :
    check_3bb4f3e4859a_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3bb4f3e4859a_35, and_assoc]
example : (check_3bb4f3e4859a_35 false false false false, check_3bb4f3e4859a_35 false false false true, check_3bb4f3e4859a_35 true false false false) =
    (false, true, true) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第四十一条　对违反住房公积金管理规定的行为，单位和个人可以向管理中心投诉、举报。管理中心应当自接到投诉、举报之日起三十日内提出处理意见，并告知投诉、举报人。
管理中心违反住房公积金管理规定的，单位和个人可以向其上级主管部门或者财政、审计、监察部门投诉、举报，有关部门应当依法处理。
日数余量 · 「自接到投诉、举报之日起三十日内」
-/
def check_3bb4f3e4859a_41 := remaining .day 30
theorem rule_3bb4f3e4859a_41 (used : Nat) :
    (∃ r : Int, check_3bb4f3e4859a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bb4f3e4859a_41 .day 29, check_3bb4f3e4859a_41 .day 30, check_3bb4f3e4859a_41 .day 31, check_3bb4f3e4859a_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第四十四条　单位有下列情形之一的，由管理中心责令其限期整改；逾期不整改的，可以对单位处三千元以上三万元以下罚款，对负有直接责任的主管人员处二百元以上二千元以下罚款：
（一）未按时办理住房公积金的转移、封存、变更登记、注销登记手续的；
（二）不按规定出具提取证明的；
（三）拒绝管理中心检查、不如实提供与住房公积金管理有关资料的；
（四）阻挠符合住房公积金贷款条件的职工申请住房公积金贷款的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_3bb4f3e4859a_44 := inBand 300000 3000000
theorem rule_3bb4f3e4859a_44 (fen : Nat) :
    check_3bb4f3e4859a_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_3bb4f3e4859a_44 299999, check_3bb4f3e4859a_44 300000, check_3bb4f3e4859a_44 3000000, check_3bb4f3e4859a_44 3000001) =
    (false, true, true, false) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第四十六条　以欺骗手段违法获得住房公积金贷款的，管理中心应当责令借款人限期退回违法所贷款额，并可以取消其一年至五年的住房公积金贷款资格，或者处违法所贷款额百分之五以上百分之三十以下的罚款；构成犯罪的，依法追究刑事责任。
单位出具虚假证明资料使职工违法获得贷款的，管理中心除责令借款人限期退回违法所贷款额外，并可以对单位处以三千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_3bb4f3e4859a_46 := inBand 300000 3000000
theorem rule_3bb4f3e4859a_46 (fen : Nat) :
    check_3bb4f3e4859a_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_3bb4f3e4859a_46 299999, check_3bb4f3e4859a_46 300000, check_3bb4f3e4859a_46 3000000, check_3bb4f3e4859a_46 3000001) =
    (false, true, true, false) := by decide

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文
第八条　从事体育经营活动应当具备下列条件：
（一）有符合安全、消防、卫生、环境保护规定的体育经营活动场所；
（二）有符合国家标准的体育设施和器材；
（三）有与经营项目相适应的专业技术人员；
（四）有必要的安全保障制度和措施，配备必要的救护设施；
（五）法律、法规规定的其他条件。
全部条件 · 「从事体育经营活动应当具备下列条件：」
-/
def check_74cb355ed501_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_74cb355ed501_8 (x1 x2 x3 x4 x5 : Bool) :
    check_74cb355ed501_8 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_74cb355ed501_8, and_assoc]
example : (check_74cb355ed501_8 true true true true true, check_74cb355ed501_8 true true true true false, check_74cb355ed501_8 false true true true true) =
    (true, false, false) := by decide

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文
第二十条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_74cb355ed501_20 := reached 20260101
theorem rule_74cb355ed501_20 (d : Nat) (h : check_74cb355ed501_20 d) (later : Nat) (le : d ≤ later) :
    check_74cb355ed501_20 later := reached_later h le
example : ¬ check_74cb355ed501_20 20251231 ∧ check_74cb355ed501_20 20260101 := by
  unfold check_74cb355ed501_20 reached
  decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第二十八条　非居民用户具有下列情形之一的，不得增加定额或者计划用水量：
（一）未按照有关规定开展水平衡测试或者接受用水审计的；
（二）未及时对内部管网漏损采取有效措施的；
（三）用水单耗、重复利用率等主要用水指标未达到行业标准的；
（四）使用国家明令淘汰的工艺、设备和器具的；
（五）拖欠超定额超计划累进加价水费的；
（六）法律、法规规定的其他情形。
任一情形 · 「非居民用户具有下列情形之一的，不得增加定额或者计划用水量：」
-/
def check_489c86034bc0_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_489c86034bc0_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_489c86034bc0_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_489c86034bc0_28, and_assoc]
example : (check_489c86034bc0_28 false false false false false false, check_489c86034bc0_28 false false false false false true, check_489c86034bc0_28 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第五十一条　违反本条例第十八条第十项规定，供水单位未按照规定报送非居民用户用水量数据的，由供节水行政主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_489c86034bc0_51 := inBand 200000 1000000
theorem rule_489c86034bc0_51 (fen : Nat) :
    check_489c86034bc0_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_489c86034bc0_51 199999, check_489c86034bc0_51 200000, check_489c86034bc0_51 1000000, check_489c86034bc0_51 1000001) =
    (false, true, true, false) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第五十二条　违反本条例第三十七条规定，擅自启闭供水设施或者拆改保护标志，损坏供水设施，或者将避雷装置和接地线连接在供水设施上的，由供节水行政主管部门责令改正，对个人处以一千元以上五千元以下罚款，对单位处以一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_489c86034bc0_52 := inBand 100000 500000
theorem rule_489c86034bc0_52 (fen : Nat) :
    check_489c86034bc0_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_489c86034bc0_52 99999, check_489c86034bc0_52 100000, check_489c86034bc0_52 500000, check_489c86034bc0_52 500001) =
    (false, true, true, false) := by decide

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文
第四十七条　本条例自2023年11月16日起施行。
施行日 · 「本条例自2023年11月16日起施行。」
-/
def check_afaf7c9fd468_47 := reached 20231116
theorem rule_afaf7c9fd468_47 (d : Nat) (h : check_afaf7c9fd468_47 d) (later : Nat) (le : d ≤ later) :
    check_afaf7c9fd468_47 later := reached_later h le
example : ¬ check_afaf7c9fd468_47 20231115 ∧ check_afaf7c9fd468_47 20231116 := by
  unfold check_afaf7c9fd468_47 reached
  decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第二十五条　交通运输行政主管部门应当按照《中华人民共和国招标投标法》的有关规定确定中标人，并向中标人发出中标通知书。自中标通知书发出之日起十五日内，交通运输行政主管部门应当向中标人颁发公共客运经营权证。
公共汽车线路经营权招标不成的，交通运输行政主管部门可以依照有关程序确定经营者。
日数余量 · 「自中标通知书发出之日起十五日内」
-/
def check_ea838167428b_25 := remaining .day 15
theorem rule_ea838167428b_25 (used : Nat) :
    (∃ r : Int, check_ea838167428b_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ea838167428b_25 .day 14, check_ea838167428b_25 .day 15, check_ea838167428b_25 .day 16, check_ea838167428b_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第二十七条　公共汽车线路经营权期限届满六个月前，公共汽车经营者需要延续经营权的，应当向交通运输行政主管部门提出申请。交通运输行政主管部门应当自受理申请之日起三十日内对申请人的经营条件进行审查，符合条件的，准予延续；不予延续的，应当书面说明理由。
公共汽车经营者未按时申请延续或者申请延续未获批准的，交通运输行政主管部门应当按照本条例第二十三条至第二十六条的规定，确定新的公共汽车经营者。
公共汽车线路经营权期限届满，尚未确定新的公共汽车经营者的，交通运输行政主管部门因社会公共利益需要，报经市、区、县人民政府同意，可以指令公共汽车经营者继续运营，指令运营期间应当根据运营情况给予经营者相应补偿。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_ea838167428b_27 := remaining .day 30
theorem rule_ea838167428b_27 (used : Nat) :
    (∃ r : Int, check_ea838167428b_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ea838167428b_27 .day 29, check_ea838167428b_27 .day 30, check_ea838167428b_27 .day 31, check_ea838167428b_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第四十三条　乘客应当支付乘坐出租汽车的车费以及过路、过桥、过渡、过隧道费用。
出租汽车驾驶员有下列行为之一的，乘客可以拒绝支付车费：
（一）未使用计价器的；
（二）未出具合法有效的车费票据的；
（三）在起步费里程内车辆发生故障，无法完成运送任务的；
（四）无正当理由中断服务的；
（五）拒绝乘客刷卡付费的。
任一情形 · 「出租汽车驾驶员有下列行为之一的，乘客可以拒绝支付车费：」
-/
def check_ea838167428b_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ea838167428b_43 (x1 x2 x3 x4 x5 : Bool) :
    check_ea838167428b_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ea838167428b_43, and_assoc]
example : (check_ea838167428b_43 false false false false false, check_ea838167428b_43 false false false false true, check_ea838167428b_43 true false false false false) =
    (false, true, true) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第四十四条　有下列行为之一的，出租汽车驾驶员可以拒绝提供运营服务：
（一）在禁停路段或者遇红灯停驶时拦车的；
（二）携带的物品超大、超重或者可能污损车辆的，或者属于易燃、易爆、有毒等危险物品的；
（三）携带犬、猫等动物的；
（四）精神病患者无人监护、酗酒者丧失自控能力无人陪同、行为不能自理者无人看护的；
（五）向出租汽车驾驶员提出其他违法违规要求的。
任一情形 · 「有下列行为之一的，出租汽车驾驶员可以拒绝提供运营服务：」
-/
def check_ea838167428b_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ea838167428b_44 (x1 x2 x3 x4 x5 : Bool) :
    check_ea838167428b_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ea838167428b_44, and_assoc]
example : (check_ea838167428b_44 false false false false false, check_ea838167428b_44 false false false false true, check_ea838167428b_44 true false false false false) =
    (false, true, true) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第五十八条　运输管理机构和公共客运经营者，应当建立举报、投诉处理制度，在公共客运设施和运营车辆的醒目位置公开投诉电话及其他联系方式，接受社会监督和乘客投诉。
运输管理机构和公共客运经营者接到举报、投诉后，应当及时核实，并于投诉之日起十五日内答复举报人、投诉人。
日数余量 · 「十五日内」
-/
def check_ea838167428b_58 := remaining .day 15
theorem rule_ea838167428b_58 (used : Nat) :
    (∃ r : Int, check_ea838167428b_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ea838167428b_58 .day 14, check_ea838167428b_58 .day 15, check_ea838167428b_58 .day 16, check_ea838167428b_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第五十九条　运输管理机构实施监督检查活动，不得妨碍公共客运经营者的正常经营。
公共客运经营者以及从业人员合法权益受到侵害的，可以向交通运输行政主管部门反映和投诉，交通运输行政主管部门对反映和投诉应当于七日内处理完毕。
日数余量 · 「七日内」
-/
def check_ea838167428b_59 := remaining .day 7
theorem rule_ea838167428b_59 (used : Nat) :
    (∃ r : Int, check_ea838167428b_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ea838167428b_59 .day 6, check_ea838167428b_59 .day 7, check_ea838167428b_59 .day 8, check_ea838167428b_59 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十条　违反本条例规定，有下列情形之一的，由运输管理机构责令停止违法行为，处以五千元以上五万元以下罚款，有违法所得的没收违法所得：
（一）未取得公共客运经营权从事运营的；
（二）将没有公共客运营运证的车辆投入运营的；
（三）擅自变更运营方案、暂停或者终止运营的。
任一情形 · 「违反本条例规定，有下列情形之一的，由运输管理机构责令停止违法行为，处以五千元以上五万元以下罚款，有违法所得的没收违法所得：」
-/
def check_ea838167428b_60 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ea838167428b_60 (x1 x2 x3 : Bool) :
    check_ea838167428b_60 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ea838167428b_60, and_assoc]
example : (check_ea838167428b_60 false false false, check_ea838167428b_60 false false true, check_ea838167428b_60 true false false) =
    (false, true, true) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十一条　出租汽车经营者有下列情形之一的，由运输管理机构责令限期改正，逾期不改正的，可以吊销出租汽车经营权证：
（一）擅自转让出租汽车经营权的；
（二）不按照规定参加年度审验的；
（三）年度审验不合格的。
任一情形 · 「出租汽车经营者有下列情形之一的，由运输管理机构责令限期改正，逾期不改正的，可以吊销出租汽车经营权证：」
-/
def check_ea838167428b_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ea838167428b_61 (x1 x2 x3 : Bool) :
    check_ea838167428b_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ea838167428b_61, and_assoc]
example : (check_ea838167428b_61 false false false, check_ea838167428b_61 false false true, check_ea838167428b_61 true false false) =
    (false, true, true) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十二条　公共汽车经营者未对驾驶员进行培训，或者出租汽车驾驶员未取得服务资格证从事公共客运驾驶的，由运输管理机构责令改正，并对经营者处以一千元以上五千元以下罚款，对出租汽车驾驶员处以二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ea838167428b_62 := inBand 100000 500000
theorem rule_ea838167428b_62 (fen : Nat) :
    check_ea838167428b_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ea838167428b_62 99999, check_ea838167428b_62 100000, check_ea838167428b_62 500000, check_ea838167428b_62 500001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十三条　公共客运设施日常养护单位违反本条例第十七条规定的，由运输管理机构责令限期改正，逾期不改正的，可处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ea838167428b_63 := inBand 200000 2000000
theorem rule_ea838167428b_63 (fen : Nat) :
    check_ea838167428b_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ea838167428b_63 199999, check_ea838167428b_63 200000, check_ea838167428b_63 2000000, check_ea838167428b_63 2000001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十四条　违反本条例规定的，由运输管理机构按照下列规定给予处罚：
（一）公共汽车经营者违反第三十五条规定的，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款；
（二）公共汽车驾驶员违反第三十六条规定的，给予警告，可处以五十元以上二百元以下罚款；\
（三）出租汽车经营者违反第三十九条规定的，责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款；
（四）出租汽车驾驶员违反第四十条规定的，可处以一百元以上一千元以下罚款；
（五）出租汽车驾驶员违反第四十二条规定的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ea838167428b_64 := inBand 100000 500000
theorem rule_ea838167428b_64 (fen : Nat) :
    check_ea838167428b_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ea838167428b_64 99999, check_ea838167428b_64 100000, check_ea838167428b_64 500000, check_ea838167428b_64 500001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十五条　利用摩托车从事公共客运经营的，由公安机关交通管理部门扣押车辆，没收违法所得，可处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_ea838167428b_65 := inBand 100000 300000
theorem rule_ea838167428b_65 (fen : Nat) :
    check_ea838167428b_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ea838167428b_65 99999, check_ea838167428b_65 100000, check_ea838167428b_65 300000, check_ea838167428b_65 300001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十六条　出租汽车驶离本市，驾驶员不到警务查报站登记的，由公安机关处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ea838167428b_66 := inBand 10000 50000
theorem rule_ea838167428b_66 (fen : Nat) :
    check_ea838167428b_66 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ea838167428b_66 9999, check_ea838167428b_66 10000, check_ea838167428b_66 50000, check_ea838167428b_66 50001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十七条　违反本条例第三十一条第一款规定的，由运输管理机构责令改正，可处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ea838167428b_67 := inBand 200000 1000000
theorem rule_ea838167428b_67 (fen : Nat) :
    check_ea838167428b_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ea838167428b_67 199999, check_ea838167428b_67 200000, check_ea838167428b_67 1000000, check_ea838167428b_67 1000001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第六十八条　公共客运经营者违反本条例第四十七条规定的，由运输管理机构按照下列规定给予处罚：
（一）未制定生产安全规章制度、生产安全事故应急预案的，责令限期改正，可处以二千元以上五千元以下罚款；
（二）未定期检查维护运营车辆及安全设施并保持其技术状态良好的，责令限期改正，可处以三千元以上五千元以下罚款。
违反前款规定，造成生产安全责任事故、发生安全事故未按照规定报告的，由安全生产监督管理部门依法处理。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_ea838167428b_68 := inBand 200000 500000
theorem rule_ea838167428b_68 (fen : Nat) :
    check_ea838167428b_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ea838167428b_68 199999, check_ea838167428b_68 200000, check_ea838167428b_68 500000, check_ea838167428b_68 500001) =
    (false, true, true, false) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第二十七条　违反本条例，有下列行为之一的，由交通部门责令其限期改正，暂扣从事违法活动的工具，限期拆除，并可以处以五千元以下的罚款：
（一）本条例第六条规定的禁止行为；
（二）未经批准挖掘或者占用公路、公路用地的；
（三）在公路上设置非交通标志、标识的；
（四）在公路两侧建筑控制区范围内修建永久性建筑物、构造物，倾倒垃圾、废土，排放污水的，或者未经批准修建临时性工程设施的；
（五）在本条例第二十四条规定范围内修建永久性建筑物、构造物的。
任一情形 · 「违反本条例，有下列行为之一的，由交通部门责令其限期改正，暂扣从事违法活动的工具，限期拆除，并可以处以五千元以下的罚款：」
-/
def check_62b28c224f87_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_62b28c224f87_27 (x1 x2 x3 x4 x5 : Bool) :
    check_62b28c224f87_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_62b28c224f87_27, and_assoc]
example : (check_62b28c224f87_27 false false false false false, check_62b28c224f87_27 false false false false true, check_62b28c224f87_27 true false false false false) =
    (false, true, true) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第三十一条　违反本条例规定，有下列行为之一的，交通部门可以责令车辆暂停行驶，就近指定安全地点停放，查验交通部门核发的证照，并依法处理：
（一）机动车辆在路肩上行驶或者超过核定载质量标准的机动车辆上路行驶的；
（二）未经批准行驶超限车辆的；
（三）未按照国家、省规定缴纳公路路产损失赔（补）偿费用的；
（四）未缴纳车辆通行费，强行通过收费站点的。
任一情形 · 「违反本条例规定，有下列行为之一的，交通部门可以责令车辆暂停行驶，就近指定安全地点停放，查验交通部门核发的证照，并依法处理：」
-/
def check_62b28c224f87_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_62b28c224f87_31 (x1 x2 x3 x4 : Bool) :
    check_62b28c224f87_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_62b28c224f87_31, and_assoc]
example : (check_62b28c224f87_31 false false false false, check_62b28c224f87_31 false false false true, check_62b28c224f87_31 true false false false) =
    (false, true, true) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第十条　重点管理区内个人申请养犬应当具备下列条件：
（一）具有本市常住户口或者暂住本市的合法证明；
（二）具有完全民事行为能力；
（三）有固定住所；
（四）犬只符合规定的种类和数量；
（五）取得合法有效的犬只免疫证明。
全部条件 · 「重点管理区内个人申请养犬应当具备下列条件：」
-/
def check_7856588b0f28_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7856588b0f28_10 (x1 x2 x3 x4 x5 : Bool) :
    check_7856588b0f28_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7856588b0f28_10, and_assoc]
example : (check_7856588b0f28_10 true true true true true, check_7856588b0f28_10 true true true true false, check_7856588b0f28_10 false true true true true) =
    (true, false, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第十一条　重点管理区内单位申请养犬应当具备下列条件：
（一）用于重点仓储、施工场地、财务室的看护；
（二）专人负责管理，管理人员应当经过专业培训，犬只应当经过训练；
（三）有犬笼、犬舍、围墙等圈养设施和封闭条件；
（四）取得合法有效的犬只免疫证明。
全部条件 · 「重点管理区内单位申请养犬应当具备下列条件：」
-/
def check_7856588b0f28_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_7856588b0f28_11 (x1 x2 x3 x4 : Bool) :
    check_7856588b0f28_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_7856588b0f28_11, and_assoc]
example : (check_7856588b0f28_11 true true true true, check_7856588b0f28_11 true true true false, check_7856588b0f28_11 false true true true) =
    (true, false, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第十七条　重点管理区养犬人有下列情形之一的，应当持养犬登记证到居住地公安部门办理变更、注销、备案和补办手续：
（一）地址变更的，应当自变更之日起三十日内办理变更登记；
（二）转让犬只的，应当自转让之日起十五日内与受让人共同办理变更登记；
（三）放弃养犬的，应当转让犬只或者将犬只送交犬只留检、收留场所，并到居住地公安部门办理注销登记；
（四）犬只死亡的，应当自死亡之日起十五日内办理注销登部门备案；
（六）遗失养犬登记证的，应当及时到居住地公安部门申请补办。
日数余量 · 「自变更之日起三十日内」
-/
def check_7856588b0f28_17 := remaining .day 30
theorem rule_7856588b0f28_17 (used : Nat) :
    (∃ r : Int, check_7856588b0f28_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7856588b0f28_17 .day 29, check_7856588b0f28_17 .day 30, check_7856588b0f28_17 .day 31, check_7856588b0f28_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第二十五条　重点管理区提倡饲养绝育犬。
重点管理区犬只产幼犬的，养犬人应当向居住地公安派出所备案，并自幼犬出生之日起九十日内，将超过限养数量的犬只转让他人或者送交犬只留检、收留场所。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_7856588b0f28_25 := remaining .day 90
theorem rule_7856588b0f28_25 (used : Nat) :
    (∃ r : Int, check_7856588b0f28_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_7856588b0f28_25 .day 89, check_7856588b0f28_25 .day 90, check_7856588b0f28_25 .day 91, check_7856588b0f28_25 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第三十三条　公安部门设立犬只留检所，负责收留流浪、被放弃饲养和违反本条例规定被没收的犬只。
鼓励有条件的民间动物保护组织和个人依法设立犬只收留场所，收留流浪、被放弃饲养的犬只。具体管理办法由市公安部门会同市畜牧兽医、民政等部门另行制定。
犬只已办理登记的，犬只留检、收留场所应当自接收之日起五日内通知养犬人认领，养犬人应当在接到通知之日起十五日内认领；养犬人逾期不认领的视为无主犬，可以被他人领养。无人领养的犬只，可以由犬只留检、收留场所处理。
犬只留检、收留场所应当符合国家规定的防疫条件。依法需要进行无害化处理的，按照国家有关规定处理。
日数余量 · 「自接收之日起五日内」
-/
def check_7856588b0f28_33 := remaining .day 5
theorem rule_7856588b0f28_33 (used : Nat) :
    (∃ r : Int, check_7856588b0f28_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7856588b0f28_33 .day 4, check_7856588b0f28_33 .day 5, check_7856588b0f28_33 .day 6, check_7856588b0f28_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十二条　违反本条例第九条规定，在重点管理区未经登记养犬的，由公安部门责令限期办理登记手续；逾期不办理的，没收犬只，对个人可以并处三百元以上一千元以下的罚款，对单位可以并处五百元以上二千元以下的罚款。
罚款区间 · 「三百元以上一千元以下的罚款」
-/
def check_7856588b0f28_42 := inBand 30000 100000
theorem rule_7856588b0f28_42 (fen : Nat) :
    check_7856588b0f28_42 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_7856588b0f28_42 29999, check_7856588b0f28_42 30000, check_7856588b0f28_42 100000, check_7856588b0f28_42 100001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十三条　违反本条例第十六条、第十七条规定，逾期不办理养犬登记证延续、变更、注销手续或者遗失养犬登记证不及时申请补办的，由公安部门责令限期改正，对个人处五十元以上二百元以下的罚款，对单位处二百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_7856588b0f28_43 := inBand 5000 20000
theorem rule_7856588b0f28_43 (fen : Nat) :
    check_7856588b0f28_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7856588b0f28_43 4999, check_7856588b0f28_43 5000, check_7856588b0f28_43 20000, check_7856588b0f28_43 20001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十五条　违反本条例第二十一条第一款、第二十二条、第二十三条规定，有下列行为之一的，由公安部门、园林部门或者其他主管部门按照各自职责予以批评教育，对个人处二十元以上二百元以下的罚款，对单位处五十元以上五百元以下的罚款。情节严重的，对个人处二百元以上一千元以下的罚款，对单位处五百元以上三千元以下的罚款；对重点管理区养犬人，由公安部门没收犬只，吊销养犬登记证，对个人可以并处二百元以上一千元以下的罚款，对单位可以并处五百元以上三千元以下的罚款：
（一）虐待、遗弃所养犬只的；
（二）携犬进入机关、医院、学校、幼儿园、疗养院、少年儿童活动场所、体育场馆、博物馆、图书馆、影剧院、宾馆、饭店、商场、室内农贸市场、金融经营场所，以及设有犬只禁入标识的公园、风景名胜区等公共场所的；
（三）携犬乘坐除小型出租汽车以外的公共交通工具的。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_7856588b0f28_45 := inBand 2000 20000
theorem rule_7856588b0f28_45 (fen : Nat) :
    check_7856588b0f28_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7856588b0f28_45 1999, check_7856588b0f28_45 2000, check_7856588b0f28_45 20000, check_7856588b0f28_45 20001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十六条　违反本条例第二十四条第（一）项规定，个人饲养烈性犬、大型犬的，由公安部门予以批评教育，并责令限期改正；逾期不改的，没收犬只，可以并处五百元以上二千元以下的罚款。
违反本条例第二十四条第（一）项规定，个人养犬每户超过一只的，由公安部门予以批评教育，并责令限期改正；逾期不改的，没收其超出限养数量的犬只。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_7856588b0f28_46 := inBand 50000 200000
theorem rule_7856588b0f28_46 (fen : Nat) :
    check_7856588b0f28_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7856588b0f28_46 49999, check_7856588b0f28_46 50000, check_7856588b0f28_46 200000, check_7856588b0f28_46 200001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十七条　违反本条例第二十四条第（二）项、第（五）项至第（七）项规定，在重点管理区有下列行为之一的，由公安部门予以批评教育，对个人处二十元以上二百元以下的罚款，对单位处五十元以上五百元以下的罚款。情节严重的，没收犬只，吊销养犬登记证，对个人可以并处二百元以上一千元以下的罚款，对单位可以并处五百元以上三千元以下的罚款：
（一）在市和区、县人民政府规定的禁止遛犬的区域或者时间内遛犬的；
（二）携犬乘坐电梯或者上下楼梯，未对犬只采取本条例规定的约束措施的；
（三）携犬出户未挂犬牌或者未束犬链的；
（四）单位未按规定拴养或者圈养犬只，携犬外出未对犬只采取本条例规定的约束措施的。
违反本条例第二十四条第（六）项规定，携犬出户不遵守交通法规致使犬只伤亡的，由养犬人承担犬只伤亡责任。
被吊销养犬登记证的，自吊销之日起二年内不予办理养犬登记。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_7856588b0f28_47 := inBand 2000 20000
theorem rule_7856588b0f28_47 (fen : Nat) :
    check_7856588b0f28_47 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7856588b0f28_47 1999, check_7856588b0f28_47 2000, check_7856588b0f28_47 20000, check_7856588b0f28_47 20001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第四十九条　违反本条例第三十条第（二）项规定，从事犬只养殖、交易、培训等经营活动的人员将犬只带出规定场所的，由公安部门予以批评教育，处二十元以上二百元以下的罚款；情节严重的，没收犬只，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_7856588b0f28_49 := inBand 2000 20000
theorem rule_7856588b0f28_49 (fen : Nat) :
    check_7856588b0f28_49 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7856588b0f28_49 1999, check_7856588b0f28_49 2000, check_7856588b0f28_49 20000, check_7856588b0f28_49 20001) =
    (false, true, true, false) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第三十八条　养老机构暂停或者终止服务的，应当提前六十日书面告知收住老年人及其代理人，向社会公告，并向所在地民政行政主管部门提交老年人安置方案，经批准后方可实施。民政行政主管部门应当在接到安置方案之日起二十日内作出是否批准的决定。
养老机构所在地民政行政主管部门应当督促养老机构实施安置方案，妥善安置收住老年人。
日数余量 · 「二十日内」
-/
def check_bec7f38206cb_38 := remaining .day 20
theorem rule_bec7f38206cb_38 (used : Nat) :
    (∃ r : Int, check_bec7f38206cb_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bec7f38206cb_38 .day 19, check_bec7f38206cb_38 .day 20, check_bec7f38206cb_38 .day 21, check_bec7f38206cb_38 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第六十八条　民政行政主管部门应当建立健全养老服务投诉举报机制，受理养老服务投诉举报。接到投诉举报后，民政行政主管部门应当在七日内核实处理，并将结果告知投诉人、举报人。
日数余量 · 「七日内」
-/
def check_bec7f38206cb_68 := remaining .day 7
theorem rule_bec7f38206cb_68 (used : Nat) :
    (∃ r : Int, check_bec7f38206cb_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bec7f38206cb_68 .day 6, check_bec7f38206cb_68 .day 7, check_bec7f38206cb_68 .day 8, check_bec7f38206cb_68 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第七十一条　违反本条例第十九条第一款规定，按照下列规定予以处罚：
（一）未经法定程序擅自改变养老服务设施建设用地用途的，由规划和自然资源行政主管部门责令限期改正，并处非法占用土地每平方米十元以上三十元以下罚款；
（二）未经法定程序擅自改变养老服务设施用途的，由民政行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；
（三）未经法定程序擅自拆除养老服务设施的，由民政行政主管部门责令限期改正；逾期不改正的，责令退还建设补贴和有关费用，并处五万元以上五十万元以下罚款，情节严重的处五十万元以上一百万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_bec7f38206cb_71 := inBand 1000 3000
theorem rule_bec7f38206cb_71 (fen : Nat) :
    check_bec7f38206cb_71 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_bec7f38206cb_71 999, check_bec7f38206cb_71 1000, check_bec7f38206cb_71 3000, check_bec7f38206cb_71 3001) =
    (false, true, true, false) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第三十四条　交通主管部门、公路管理机构及其工作人员应当自觉接受社会监督，秉公执法、文明执法。
交通主管部门、公路管理机构应当加强对农村公路监督检查人员的管理和培训，对其执法行为加强监督检查，及时纠正违法行政行为。
交通主管部门、公路管理机构应当向社会公布投诉举报电话，接到有关投诉举报后应当在十五日内处理完毕；情况复杂需要调查的，经批准可以适当延长处理期限，但是最长不得超过三十日，并应当告知投诉举报人延期理由。
日数余量 · 「十五日内」
-/
def check_a7603b28a18e_34 := remaining .day 15
theorem rule_a7603b28a18e_34 (used : Nat) :
    (∃ r : Int, check_a7603b28a18e_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7603b28a18e_34 .day 14, check_a7603b28a18e_34 .day 15, check_a7603b28a18e_34 .day 16, check_a7603b28a18e_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第三十六条　违反本条例第二十五条规定，在农村公路建筑控制区内修建建筑物、构筑物的，由县（区）公路管理机构责令限期拆除，并可以处五千元以上五万元以下罚款。造成农村公路损坏的，应当依法予以赔偿。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a7603b28a18e_36 := inBand 500000 5000000
theorem rule_a7603b28a18e_36 (fen : Nat) :
    check_a7603b28a18e_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a7603b28a18e_36 499999, check_a7603b28a18e_36 500000, check_a7603b28a18e_36 5000000, check_a7603b28a18e_36 5000001) =
    (false, true, true, false) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第三十七条　违反本条例第二十六条规定，未经批准擅自占用、挖掘农村公路的，由县（区）公路管理机构责令停止违法行为，限期恢复原状；拒不停止违法行为或者逾期未恢复原状的，可以处三千元以上三万元以下罚款。造成农村公路损坏的，应当依法予以赔偿。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a7603b28a18e_37 := inBand 300000 3000000
theorem rule_a7603b28a18e_37 (fen : Nat) :
    check_a7603b28a18e_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a7603b28a18e_37 299999, check_a7603b28a18e_37 300000, check_a7603b28a18e_37 3000000, check_a7603b28a18e_37 3000001) =
    (false, true, true, false) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第三十八条　违反本条例第二十七条第一款第一项规定，危及农村公路安全的，由县（区）公路管理机构责令停止违法行为，并可以处三千元以上三万元以下罚款。
违反本条例第二十七条第一款第二项、第三项规定，造成农村公路路面损坏、路面污染或者影响道路畅通的，由县（区）公路管理机构责令停止违法行为，限期恢复原状；拒不停止违法行为或者逾期未恢复原状的，可以处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a7603b28a18e_38 := inBand 300000 3000000
theorem rule_a7603b28a18e_38 (fen : Nat) :
    check_a7603b28a18e_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a7603b28a18e_38 299999, check_a7603b28a18e_38 300000, check_a7603b28a18e_38 3000000, check_a7603b28a18e_38 3000001) =
    (false, true, true, false) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第五十九条　地方性法规通过之日起十五日内，常务委员会应当将报请批准地方性法规的书面报告、地方性法规文本及其说明和有关资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_6e31a4b6b7a9_59 := remaining .day 15
theorem rule_6e31a4b6b7a9_59 (used : Nat) :
    (∃ r : Int, check_6e31a4b6b7a9_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6e31a4b6b7a9_59 .day 14, check_6e31a4b6b7a9_59 .day 15, check_6e31a4b6b7a9_59 .day 16, check_6e31a4b6b7a9_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第六十三条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及区人民代表大会常务委员会，可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，经征求省人民代表大会常务委员会法制工作委员会和有关方面的意见后，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，文本由常务委员会发布公告予以公布，并及时在《南京市人民代表大会常务委员会公报》、南京人大网和《南京日报》上刊载。
地方性法规的解释，应当在公布后十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_6e31a4b6b7a9_63 := remaining .day 15
theorem rule_6e31a4b6b7a9_63 (used : Nat) :
    (∃ r : Int, check_6e31a4b6b7a9_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6e31a4b6b7a9_63 .day 14, check_6e31a4b6b7a9_63 .day 15, check_6e31a4b6b7a9_63 .day 16, check_6e31a4b6b7a9_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文
第九条　应当强制免疫的动物出生或者补栏后十日内，动物饲养者应当向基层兽医机构或者村级防疫员报告饲养信息。基层兽医机构应当及时汇总动物饲养信息，按照动物种类分类登记。
基层兽医机构应当建立动物饲养信息巡查制度，组织村级防疫员主动搜集饲养信息，及时掌握辖区内动物饲养信息的动态变化。
日数余量 · 「十日内」
-/
def check_7d869faea8dd_9 := remaining .day 10
theorem rule_7d869faea8dd_9 (used : Nat) :
    (∃ r : Int, check_7d869faea8dd_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7d869faea8dd_9 .day 9, check_7d869faea8dd_9 .day 10, check_7d869faea8dd_9 .day 11, check_7d869faea8dd_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文
第二十四条　本条例自2015年7月1日起施行。
施行日 · 「本条例自2015年7月1日起施行。」
-/
def check_1e1b99f27bb0_24 := reached 20150701
theorem rule_1e1b99f27bb0_24 (d : Nat) (h : check_1e1b99f27bb0_24 d) (later : Nat) (le : d ≤ later) :
    check_1e1b99f27bb0_24 later := reached_later h le
example : ¬ check_1e1b99f27bb0_24 20150630 ∧ check_1e1b99f27bb0_24 20150701 := by
  unfold check_1e1b99f27bb0_24 reached
  decide

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文
第十三条　南朝陵墓石刻建设控制地带内禁止下列行为：
（一）未经批准进行建设工程或者爆破、挖掘等作业；
（二）建设污染南朝陵墓石刻及其环境的设施；
（三）违法排放废气、废水、废渣等污染物；
（四）其他损害南朝陵墓石刻安全、破坏周边环境或者历史风貌的行为。
禁止行为 · 「南朝陵墓石刻建设控制地带内禁止下列行为：」
-/
def check_d871679cdd1c_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d871679cdd1c_13 (x1 x2 x3 x4 : Bool) :
    check_d871679cdd1c_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d871679cdd1c_13, and_assoc]
example : (check_d871679cdd1c_13 false false false false, check_d871679cdd1c_13 false false false true, check_d871679cdd1c_13 true false false false) =
    (false, true, true) := by decide

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文
第二十四条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_d871679cdd1c_24 := reached 20260301
theorem rule_d871679cdd1c_24 (d : Nat) (h : check_d871679cdd1c_24 d) (later : Nat) (le : d ≤ later) :
    check_d871679cdd1c_24 later := reached_later h le
example : ¬ check_d871679cdd1c_24 20260228 ∧ check_d871679cdd1c_24 20260301 := by
  unfold check_d871679cdd1c_24 reached
  decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第十一条　开办市场应当具备下列条件：
（一）符合城市商业网点规划；
（二）有符合市场基础设施建设标准的场所、设施；
（三）名称和应有的章程符合规定；
（四）符合治安、道路通行、消防、环保、环境卫生等要求；
（五）法律、法规规定的其他条件。
全部条件 · 「开办市场应当具备下列条件：」
-/
def check_6b0c94a089c5_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_6b0c94a089c5_11 (x1 x2 x3 x4 x5 : Bool) :
    check_6b0c94a089c5_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_6b0c94a089c5_11, and_assoc]
example : (check_6b0c94a089c5_11 true true true true true, check_6b0c94a089c5_11 true true true true false, check_6b0c94a089c5_11 false true true true true) =
    (true, false, false) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第十七条　市场经营者不得有下列行为：
（一）向场内经营者强行收取合同约定以外的费用；
（二）采取非法手段和不正当竞争方式招商；
（三）为从事非法交易的场内经营者提供商位、仓储、运输、保管等条件和票证；
（四）法律、法规禁止的其他行为。
禁止行为 · 「市场经营者不得有下列行为：」
-/
def check_6b0c94a089c5_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6b0c94a089c5_17 (x1 x2 x3 x4 : Bool) :
    check_6b0c94a089c5_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6b0c94a089c5_17, and_assoc]
example : (check_6b0c94a089c5_17 false false false false, check_6b0c94a089c5_17 false false false true, check_6b0c94a089c5_17 true false false false) =
    (false, true, true) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第三十二条　农副产品交易禁止下列行为：
（一）欺行霸市、强买强卖、短斤缺两；
（二）垄断货源、哄抬物价或者串通操纵价格；
（三）掺杂掺假、以假充真、以次充好；
（四）以虚假广告等欺诈方式销售农副产品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「农副产品交易禁止下列行为：」
-/
def check_6b0c94a089c5_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b0c94a089c5_32 (x1 x2 x3 x4 x5 : Bool) :
    check_6b0c94a089c5_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b0c94a089c5_32, and_assoc]
example : (check_6b0c94a089c5_32 false false false false false, check_6b0c94a089c5_32 false false false false true, check_6b0c94a089c5_32 true false false false false) =
    (false, true, true) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第四十三条　违反本条例第十六条第二项、第三项规定，市场经营者不履行规定义务的，由市场监管行政主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6b0c94a089c5_43 := inBand 200000 1000000
theorem rule_6b0c94a089c5_43 (fen : Nat) :
    check_6b0c94a089c5_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6b0c94a089c5_43 199999, check_6b0c94a089c5_43 200000, check_6b0c94a089c5_43 1000000, check_6b0c94a089c5_43 1000001) =
    (false, true, true, false) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第四十五条　违反本条例第三十四条规定，农副产品市场经营者未保持场内及市容环卫责任区容貌整洁，或者不及时清运处置市场产生的废弃物的，由城市管理行政主管部门责令限期改正；逾期未改正的，处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_6b0c94a089c5_45 := inBand 10000 100000
theorem rule_6b0c94a089c5_45 (fen : Nat) :
    check_6b0c94a089c5_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6b0c94a089c5_45 9999, check_6b0c94a089c5_45 10000, check_6b0c94a089c5_45 100000, check_6b0c94a089c5_45 100001) =
    (false, true, true, false) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文
第六十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_121b064c85d5_61 := reached 20231001
theorem rule_121b064c85d5_61 (d : Nat) (h : check_121b064c85d5_61 d) (later : Nat) (le : d ≤ later) :
    check_121b064c85d5_61 later := reached_later h le
example : ¬ check_121b064c85d5_61 20230930 ∧ check_121b064c85d5_61 20231001 := by
  unfold check_121b064c85d5_61 reached
  decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第六十条　建设单位或者个人有下列行为之一的，由规划和自然资源行政主管部门责令停止违法行为，限期拆除，可以并处临时建设工程造价一倍以下罚款：
（一）未取得临时建设工程规划许可的；
（二）未按照批准内容进行临时建设的；
（三）临时建设工程规划许可证有效期届满未自行拆除临时建设工程的。
任一情形 · 「建设单位或者个人有下列行为之一的，由规划和自然资源行政主管部门责令停止违法行为，限期拆除，可以并处临时建设工程造价一倍以下罚款：」
-/
def check_569a40208a01_60 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_569a40208a01_60 (x1 x2 x3 : Bool) :
    check_569a40208a01_60 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_569a40208a01_60, and_assoc]
example : (check_569a40208a01_60 false false false, check_569a40208a01_60 false false true, check_569a40208a01_60 true false false) =
    (false, true, true) := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文
第二十一条　国家公祭场所管理区应当保持庄严肃穆、环境整洁，并禁止实施下列行为：
（一）开设娱乐场所；
（二）设置与悼念主题明显不相适应的门牌店招、标识标志、广告等；
（三）擅自摆摊设点，进行销售、游艺、表演、乞讨等；
（四）其他有损国家公祭场所环境与氛围、违反公序良俗的行为。
禁止行为 · 「国家公祭场所管理区应当保持庄严肃穆、环境整洁，并禁止实施下列行为：」
-/
def check_b818cb4a569f_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b818cb4a569f_21 (x1 x2 x3 x4 : Bool) :
    check_b818cb4a569f_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b818cb4a569f_21, and_assoc]
example : (check_b818cb4a569f_21 false false false false, check_b818cb4a569f_21 false false false true, check_b818cb4a569f_21 true false false false) =
    (false, true, true) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第十九条　除雨雪、冰冻等特殊情况外，考古发掘单位自进场之日起，用地面积在五万平方米以内的，应当在三十日内完成考古调查、勘探工作；用地面积超过五万平方米、不超过十五万平方米的，应当在六十日内完成考古调查、勘探工作；用地面积超过十五万平方米的，按照国家有关规定相应延长调查、勘探期限。
考古调查工作结束后十个工作日内，考古发掘单位应当将文物调查工作报告提交批准考古调查的文物行政主管部门。考古勘探工作结束后十五个工作日内，考古发掘单位应当将考古勘探工作报告提交批准考古勘探的文物行政主管部门。文物行政主管部门收到文物调查、考古勘探工作报告后五个工作日内出具考古调查、勘探意见书。
日数余量 · 「三十日内」
-/
def check_e5fb432bb24b_19 := remaining .day 30
theorem rule_e5fb432bb24b_19 (used : Nat) :
    (∃ r : Int, check_e5fb432bb24b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5fb432bb24b_19 .day 29, check_e5fb432bb24b_19 .day 30, check_e5fb432bb24b_19 .day 31, check_e5fb432bb24b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第二十二条　任何单位和个人在建设工程或者生产活动中发现地下文物的，应当立即停止施工，采取有效措施保护现场，并及时向所在地文物行政主管部门报告。
文物行政主管部门接到报告后，应当在二十四小时内赶到现场，并在七日内提出处理意见。文物行政主管部门提出需要进行考古发掘的，在考古发掘结束前，不得擅自在考古发掘区域内继续施工或者进行生产活动。施工单位或者生产单位应当指定专人保护现场，建设单位应当予以支持配合。所在地公安机关应当协助做好现场的安全保卫工作。
任何单位和个人不得阻挠文物行政主管部门和考古发掘单位进行考古调查、勘探和发掘。
日数余量 · 「七日内」
-/
def check_e5fb432bb24b_22 := remaining .day 7
theorem rule_e5fb432bb24b_22 (used : Nat) :
    (∃ r : Int, check_e5fb432bb24b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e5fb432bb24b_22 .day 6, check_e5fb432bb24b_22 .day 7, check_e5fb432bb24b_22 .day 8, check_e5fb432bb24b_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第二十五条　考古发掘单位应当在考古发掘工作结束后七个工作日内，向相关文物行政主管部门提请验收。考古发掘单位应当在通过验收后十五个工作日内，向组织验收的文物行政主管部门提交考古发掘工作报告。文物行政主管部门在收到考古发掘工作报告后五个工作日内，出具考古发掘意见书。
工作日数余量 · 「七个工作日内」
-/
def check_e5fb432bb24b_25 := remaining .workday 7
theorem rule_e5fb432bb24b_25 (used : Nat) :
    (∃ r : Int, check_e5fb432bb24b_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e5fb432bb24b_25 .workday 6, check_e5fb432bb24b_25 .workday 7, check_e5fb432bb24b_25 .workday 8, check_e5fb432bb24b_25 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第三十二条　地下文物属于国家所有。任何单位和个人都有保护地下文物的义务，并有权制止和举报破坏地下文物的行为。
对在地下文物保护工作中有下列情形之一的单位或者个人，应当给予表彰或者奖励：
（一）及时报告并提供地下文物线索，并经相关文物行政主管部门核查属实的；
（二）制止破坏地下文物行为的；
（三）在地下文物考古发掘工作中做出突出成绩的；
（四）协助追缴流失的出土文物，成绩显著的；
（五）其他为保护地下文物做出重要贡献的情形。
任一情形 · 「对在地下文物保护工作中有下列情形之一的单位或者个人，应当给予表彰或者奖励：」
-/
def check_e5fb432bb24b_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5fb432bb24b_32 (x1 x2 x3 x4 x5 : Bool) :
    check_e5fb432bb24b_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5fb432bb24b_32, and_assoc]
example : (check_e5fb432bb24b_32 false false false false false, check_e5fb432bb24b_32 false false false false true, check_e5fb432bb24b_32 true false false false false) =
    (false, true, true) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第三十四条　违反本条例第二十二条第一款、第二款规定，发现地下文物仍继续施工，不保护现场，或者在考古发掘结束前擅自在考古发掘区域继续施工、进行生产活动的，文物行政主管部门应当予以制止，限期采取补救措施；造成严重后果的，处以五万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_e5fb432bb24b_34 := inBand 5000000 50000000
theorem rule_e5fb432bb24b_34 (fen : Nat) :
    check_e5fb432bb24b_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e5fb432bb24b_34 4999999, check_e5fb432bb24b_34 5000000, check_e5fb432bb24b_34 50000000, check_e5fb432bb24b_34 50000001) =
    (false, true, true, false) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第十一条　地名命名，应当按照下列程序办理：
（一）本条例第四条第（一）、（七）项所列名称，除依法应由国务院、省政府审批的以外，由有关主管部门向市、县人民政府提出申请，经市、县地名主管部门审核后，市、县人民政府审批；涉及两个县、区以上的，由市有关主管部门向市人民政府提出申请，经市地名主管部门审核后，市人民政府审批。
（二）本条例第四条第（二）、（八）项所列名称，按照国务院和省、市人民政府规定的程序办理。
（三）本条例第四条第（三）、（五）项所列名称，市区范围内的，由区人民政府向市人民政府提出申请，经市地名主管部门审核后，市人民政府审批；县范围内的，由镇人民政府或者街道办事处向县人民政府提出申请，经县地名主管部门审核后，县人民政府审批。涉及两个县、区以上的，由市有关主管部门向市人民政府提出申请，经市地名主管部门审核后，市人民政府审批。
（四）本条例第四条第（四）项所列名称，由建设单位或者自建房屋产权人向所在地公安派出所提出申请，派出所拟定门牌编号方案，县、区公安机关确认后，报地名主管部门备案。
（五）本条例第四条第（六）项所指名称，市区范围内的，由建设单位在办理建设工程规划许可证前向区人民政府提出申请，市人民政府审批；县范围内的，由建设单位办理建设工程规划许可证前向县人民政府申请审批。
前款规定中县人民政府负责审批的地名，应当自批准之日起十日内报市地名主管部门备案。
日数余量 · 「自批准之日起十日内」
-/
def check_607306b04582_11 := remaining .day 10
theorem rule_607306b04582_11 (used : Nat) :
    (∃ r : Int, check_607306b04582_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_607306b04582_11 .day 9, check_607306b04582_11 .day 10, check_607306b04582_11 .day 11, check_607306b04582_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第十二条　市、县人民政府对申请地名命名、更名的，应当自受理之日起三十日内作出书面决定。需要组织专家论证的，应当在六十日内作出书面决定。
审批机关对于符合本条例第十条规定的名称，应当予以批准。未予批准的，应当在书面决定中说明理由。
经依法批准的居民住宅区名称，由市、县地名主管部门发放标准地名使用证。
审批地名不得收取费用。
日数余量 · 「自受理之日起三十日内」
-/
def check_607306b04582_12 := remaining .day 30
theorem rule_607306b04582_12 (used : Nat) :
    (∃ r : Int, check_607306b04582_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_607306b04582_12 .day 29, check_607306b04582_12 .day 30, check_607306b04582_12 .day 31, check_607306b04582_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第十四条　门牌号由公安机关统一编制。门牌号的编排不得无序跳号、同号。
建设单位或者自建房屋产权人申请门牌号编号的，公安机关应当自受理之日起二十日内完成编号工作。
日数余量 · 「自受理之日起二十日内」
-/
def check_607306b04582_14 := remaining .day 20
theorem rule_607306b04582_14 (used : Nat) :
    (∃ r : Int, check_607306b04582_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_607306b04582_14 .day 19, check_607306b04582_14 .day 20, check_607306b04582_14 .day 21, check_607306b04582_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第二十五条　新建的道路、桥梁、隧道、街、巷、居民住宅区和广场的地名标志应当在工程竣工时设置完成。
其他地名标志应当自地名公布之日起九十日内设置完成。
地名标志的设置应当列入工程项目竣工综合验收。
日数余量 · 「自地名公布之日起九十日内」
-/
def check_607306b04582_25 := remaining .day 90
theorem rule_607306b04582_25 (used : Nat) :
    (∃ r : Int, check_607306b04582_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_607306b04582_25 .day 89, check_607306b04582_25 .day 90, check_607306b04582_25 .day 91, check_607306b04582_25 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第二十八条　地名主管部门应当会同有关部门对地名标志设置进行监督检查，发现有下列情形之一的，应当通知设置单位在三十日内进行维护或者更换：
（一）地名标志未使用标准名称或者样式不符合国家标准的；
（二）已更名的地名，地名标志未改变的；
（三）地名标志破损、字迹不清或者残缺不全的；
（四）设置位置不当的。
任一情形 · 「地名主管部门应当会同有关部门对地名标志设置进行监督检查，发现有下列情形之一的，应当通知设置单位在三十日内进行维护或者更换：」
-/
def check_607306b04582_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_607306b04582_28 (x1 x2 x3 x4 : Bool) :
    check_607306b04582_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_607306b04582_28, and_assoc]
example : (check_607306b04582_28 false false false false, check_607306b04582_28 false false false true, check_607306b04582_28 true false false false) =
    (false, true, true) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第四十条　擅自对居民住宅区命名、更名的，由地名主管部门责令限期改正；逾期不改的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_607306b04582_40 := inBand 200000 2000000
theorem rule_607306b04582_40 (fen : Nat) :
    check_607306b04582_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_607306b04582_40 199999, check_607306b04582_40 200000, check_607306b04582_40 2000000, check_607306b04582_40 2000001) =
    (false, true, true, false) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第四十三条　设置擅自编排的门牌标志的，由公安机关责令限期改正；逾期不改的，处以五百元以上三千元以下罚款。
建设单位制作的门牌标志不符合规定的，不得安装使用，由公安机关责令限期改正。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_607306b04582_43 := inBand 50000 300000
theorem rule_607306b04582_43 (fen : Nat) :
    check_607306b04582_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_607306b04582_43 49999, check_607306b04582_43 50000, check_607306b04582_43 300000, check_607306b04582_43 300001) =
    (false, true, true, false) := by decide

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文
第二十七条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_b209d5eb9e30_27 := reached 20250501
theorem rule_b209d5eb9e30_27 (d : Nat) (h : check_b209d5eb9e30_27 d) (later : Nat) (le : d ≤ later) :
    check_b209d5eb9e30_27 later := reached_later h le
example : ¬ check_b209d5eb9e30_27 20250430 ∧ check_b209d5eb9e30_27 20250501 := by
  unfold check_b209d5eb9e30_27 reached
  decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第二十九条　建筑垃圾运输企业有下列情形之一的，由城市管理行政主管部门吊销其建筑垃圾处置核准：
（一）运输车辆严重违法，交通肇事致人死亡的；
（二）伪造或者涂改建筑垃圾处置核准证件的；
（三）将建筑垃圾承运证件出借他人或者允许他人以自己名义参与招投标，而不实际从事处置活动的；
（四）承接未办理建筑垃圾处置核准手续的项目，擅自运输建筑垃圾的；
（五）将建筑垃圾倾倒在规定场地之外的；
（六）在运输中不配合执法人员的检查和管理，有暴力抗法行为，情节严重的。
任一情形 · 「建筑垃圾运输企业有下列情形之一的，由城市管理行政主管部门吊销其建筑垃圾处置核准：」
-/
def check_d8a6dd6de064_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d8a6dd6de064_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d8a6dd6de064_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d8a6dd6de064_29, and_assoc]
example : (check_d8a6dd6de064_29 false false false false false false, check_d8a6dd6de064_29 false false false false false true, check_d8a6dd6de064_29 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第三十一条　禁止下列建筑垃圾处置行为：
（一）未经许可处置建筑垃圾；
（二）未经申报登记回填建筑垃圾或者回填、处置量与申报不符；
（三）未经批准擅自设置建筑垃圾弃置场地；
（四）使用不符合规定的车辆运输建筑垃圾；
（五）未随车携带核准证件运输建筑垃圾。
违反前款规定，由城市管理行政执法部门进行查处。违反第一项规定的，责令补缴建筑垃圾处置费，并可以处三万元以上三十万元以下罚款。违反第二项规定的，处以五千元以上三万元以下罚款。违反第三项规定的，处以十万元以上五十万元以下罚款。违反第四项规定的，每车处以一千元以上五千元以下罚款。违反第五项规定的，对车辆驾驶人员处以二百元罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_d8a6dd6de064_31 := inBand 3000000 30000000
theorem rule_d8a6dd6de064_31 (fen : Nat) :
    check_d8a6dd6de064_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_d8a6dd6de064_31 2999999, check_d8a6dd6de064_31 3000000, check_d8a6dd6de064_31 30000000, check_d8a6dd6de064_31 30000001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第三十九条　禁止下列破坏城市市政设施的行为：
（一）移动、损毁路牌和城市桥涵设施；
（二）在桥涵范围内进行明火作业，利用桥涵设施进行牵拉、吊装；
（三）在路灯照明设施杆塔基础或者地下管线安全地带堆放物品、挖掘取土、倾倒腐蚀性废液（渣）；
（四）违法堵塞、占压、拆卸、移动、挖掘城市排水设施。
违反前款规定，由城市管理行政执法部门进行查处。违反第一项规定的，责令限期改正，并可以处二千元以上二万元以下罚款。违反第二项规定，在桥涵范围内进行明火作业的，责令限期改正，并可以处一千元以上一万元以下罚款；利用桥涵设施进行牵拉、吊装的，处以一万元以上十万元以下罚款。违反第三项规定，在路灯照明设施杆塔基础或者地下管线安全地带堆放物品的，处以五百元以上二千元以下罚款；挖掘取土、倾倒腐蚀性废液（渣）的，处以二千元以上二万元以下罚款。违反第四项规定的，处以二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d8a6dd6de064_39 := inBand 100000 1000000
theorem rule_d8a6dd6de064_39 (fen : Nat) :
    check_d8a6dd6de064_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d8a6dd6de064_39 99999, check_d8a6dd6de064_39 100000, check_d8a6dd6de064_39 1000000, check_d8a6dd6de064_39 1000001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第四十二条　禁止下列影响城市道路交通的行为：
（一）未经许可占用、挖掘城市道路；
（二）在店铺门窗垂直投影之外进行经营、作业或者展示商品等活动；
（三）在城市道路、公共场地清洗机动车辆；
（四）机动车辆清洗场（站）清洗后的废水未经过沉淀，排入排水管道。
违反前款规定，由城市管理行政执法部门进行查处。违反第一项规定，未经许可占用城市道路的，处以一千元以上一万元以下罚款；未经许可挖掘城市道路的，责令停止挖掘，恢复原状，并处以五千元以上二万元以下罚款。其中，在长江桥梁隧道安全保护区内挖掘道路，危及长江桥梁隧道安全的，由市交通运输行政主管部门按照《南京市长江桥梁隧道条例》的规定进行查处。违反第二项规定的，责令限期改正，并可以处一百元以上五百元以下罚款。违反第三项规定的，处以二百元以上五百元以下罚款。违反第四项规定的，责令限期改正，并可以处一千元以上五千元以下罚款；情节严重、社会影响恶劣的，城市管理行政执法部门应当书面告知工商行政主管部门记入其社会信用档案，并向社会公示。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d8a6dd6de064_42 := inBand 100000 1000000
theorem rule_d8a6dd6de064_42 (fen : Nat) :
    check_d8a6dd6de064_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d8a6dd6de064_42 99999, check_d8a6dd6de064_42 100000, check_d8a6dd6de064_42 1000000, check_d8a6dd6de064_42 1000001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第四十七条　禁止下列违反停车设施管理规定的行为：
（一）擅自将批准建成或者投入使用的停车场挪作他用；
（二）公共停车场停车信息不纳入城市公共停车信息系统。
违反前款规定，由城市管理行政执法部门进行查处。违反第一项规定的，责令限期改正，并可以处五万元以上二十万元以下罚款。违反第二项规定的，责令限期改正；拒不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d8a6dd6de064_47 := inBand 5000000 20000000
theorem rule_d8a6dd6de064_47 (fen : Nat) :
    check_d8a6dd6de064_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d8a6dd6de064_47 4999999, check_d8a6dd6de064_47 5000000, check_d8a6dd6de064_47 20000000, check_d8a6dd6de064_47 20000001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第四十九条　有下列情形之一的，不得设置户外广告设施：
（一）利用纪念性建筑、重要近现代建筑和市以上人民政府确定的标志性建筑，或者在上述建筑的控制地带内的；
（二）利用城市桥梁和立交桥的；
（三）利用行道树、绿化带的；
（四）绕城公路围合范围内利用高立柱方式的；
（五）利用住宅建筑（含商住混合类建筑的住宅部分）的；
（六）利用交通安全设施、交通标志、永久性测量标志的；
（七）法律、法规、户外广告设施设置规划规定的其他禁止情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_d8a6dd6de064_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d8a6dd6de064_49 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d8a6dd6de064_49 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d8a6dd6de064_49, and_assoc]
example : (check_d8a6dd6de064_49 false false false false false false false, check_d8a6dd6de064_49 false false false false false false true, check_d8a6dd6de064_49 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第五十三条　禁止下列设置户外广告设施、招牌的行为：
（一）未经许可设置户外广告设施；
（二）伪造、涂改、出租、出借、倒卖或者以其他形式非法转让户外广告设施设置许可证件；
（三）未采取招投标、拍卖等方式利用公益性户外广告设施发布商业性广告；
（四）未按照规定进行户外广告设施安全检测或者未履行安全防范义务；
（五）未按照规定设置门头店招、标识标志；
（六）在公共场所散发、张贴小广告传单。
违反前款规定，由城市管理行政执法部门进行查处。违反第一项规定的，责令限期改正，其中未经许可设置大型户外广告设施的，处以二万元以上十万元以下罚款；未经许可设置其他户外广告设施的，处以五千元以上二万元以下罚款。违反第二项规定的，处以一万元以上五万元以下罚款。违反第三项规定的，处以一万元以上三万元以下罚款。违反第四项规定的，责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款。违反第五项规定的，责令限期改正；拒不改正的，处以五百元以上五千元以下罚款。违反第六项规定的，责令限期改正，清除广告传单，并可以对广告宣传单位或者散发人处以二百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d8a6dd6de064_53 := inBand 2000000 10000000
theorem rule_d8a6dd6de064_53 (fen : Nat) :
    check_d8a6dd6de064_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d8a6dd6de064_53 1999999, check_d8a6dd6de064_53 2000000, check_d8a6dd6de064_53 10000000, check_d8a6dd6de064_53 10000001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第五十八条　施工现场应当按照规定硬化进出口道路，设置围挡、车辆冲洗设施和临时厕所、垃圾收集容器等临时环卫设施。
施工期间应当及时清运建筑垃圾，采取措施防止扬尘和污水污染周围环境。不能及时清运的，应当在施工场地内实施覆盖或者采取其他有效措施。驶出施工场地的车辆应当按照规定进行冲洗保洁、洒水喷淋压尘。施工车辆未经冲洗离开工地的，由住房和城乡建设行政主管部门责令限期改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_d8a6dd6de064_58 := inBand 100000 300000
theorem rule_d8a6dd6de064_58 (fen : Nat) :
    check_d8a6dd6de064_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d8a6dd6de064_58 99999, check_d8a6dd6de064_58 100000, check_d8a6dd6de064_58 300000, check_d8a6dd6de064_58 300001) =
    (false, true, true, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第六十六条　城市管理相关部门应当建立举报投诉制度，向社会公布统一受理举报投诉的电话、信箱和电子邮箱，对收到的举报、投诉应当登记并在五个工作日内将处理情况告知当事人；案情特别重大或者复杂的，经批准可以延长处理期限，但最长不得超过十五日。对于不属于本部门职责范围的，城市管理相关部门应当向当事人说明情况，并在二个工作日内移送责任部门处理。
举报、投诉事项涉及多个部门管理职责的，接到举报、投诉的部门应当在其职责范围内先予处理或者制止，并及时通知其他责任部门依法予以处理。
工作日数余量 · 「五个工作日内」
-/
def check_d8a6dd6de064_66 := remaining .workday 5
theorem rule_d8a6dd6de064_66 (used : Nat) :
    (∃ r : Int, check_d8a6dd6de064_66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d8a6dd6de064_66 .workday 4, check_d8a6dd6de064_66 .workday 5, check_d8a6dd6de064_66 .workday 6, check_d8a6dd6de064_66 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第七十四条　城市管理相关部门实施扣押后，对于经调查核实没有违法行为或者不再需要扣押的，应当解除扣押，返还物品。
当事人逾期不认领或者当事人难以查明的，城市管理相关部门应当及时发布认领公告，自公告发布之日起六十日内无人认领的，城市管理相关部门可以采取拍卖、变卖等方式妥善处置，拍卖、变卖所得款项应当按照规定上缴国库。
城市管理相关部门作出查封施工现场决定后，当事人不予执行、继续实施违法行为或者破坏查封现场的，由公安机关按照《中华人民共和国治安管理处罚法》相关规定进行处罚。
日数余量 · 「自公告发布之日起六十日内」
-/
def check_d8a6dd6de064_74 := remaining .day 60
theorem rule_d8a6dd6de064_74 (used : Nat) :
    (∃ r : Int, check_d8a6dd6de064_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d8a6dd6de064_74 .day 59, check_d8a6dd6de064_74 .day 60, check_d8a6dd6de064_74 .day 61, check_d8a6dd6de064_74 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第二十六条　因城市建设需要临时占用绿地的，建设单位应当征求所有权人意见，并经绿化行政主管部门批准，按照有关规定办理临时用地手续；临时占用城市绿地需要移植树木的，应当一并申请。
申请临时占用城市绿地，应当提交下列材料:
（一）申请书、拟恢复的效果图及承诺书；
（二）占用绿地的位置、面积、附着物等现实情况；
（三）项目立项以及用地、规划等证明文件；
（四）绿地所有权人书面意见或者双方签订的协议书；
（五）法律、法规规定应当提交的其他资料。
绿化行政主管部门应当自受理申请之日起十五日内作出是否许可的决定；不予许可的，应当书面说明理由。
因抢险救灾确需临时占用绿地的，可以先行占用，抢险救灾后应当恢复原状并交还原土地使用者。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_6b6011b9f5ed_26 := remaining .day 15
theorem rule_6b6011b9f5ed_26 (used : Nat) :
    (∃ r : Int, check_6b6011b9f5ed_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b6011b9f5ed_26 .day 14, check_6b6011b9f5ed_26 .day 15, check_6b6011b9f5ed_26 .day 16, check_6b6011b9f5ed_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第二十七条　临时占用城市绿地期限一般不超过一年，确因建设需要延长的，应当办理延期手续，延期最长不超过一年。临时占用城市绿地不得超出批准的面积范围。
经批准临时占用绿地的，建设单位应当对绿地所有权人进行补偿，并在临时占用期满之日起十日内开展绿地恢复工作。
日数余量 · 「十日内」
-/
def check_6b6011b9f5ed_27 := remaining .day 10
theorem rule_6b6011b9f5ed_27 (used : Nat) :
    (∃ r : Int, check_6b6011b9f5ed_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6b6011b9f5ed_27 .day 9, check_6b6011b9f5ed_27 .day 10, check_6b6011b9f5ed_27 .day 11, check_6b6011b9f5ed_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第三十三条　移植或者砍伐树木，按照下列权限审批:
（一）城市窗口地区、重点路段等涉及城市重大公共利益以及主干道行道大树数量较多的，由市绿化行政主管部门提出审核意见，报市人民政府批准；
（二）前项规定以外的主干道树木，由市绿化行政主管部门批准，报市人民政府备案；
（三）次干道、支路、街坊路的树木，由所在地区绿化行政主管部门提出审核意见，报市绿化行政主管部门批准；
（四）公园绿地的树木，由市绿化行政主管部门批准；
（五）机关、团体、企事业单位和居住区的树木，由所在地区绿化行政主管部门提出审核意见，报市绿化行政主管部门批准。
大修剪树木的，由所在地区绿化行政主管部门提出审核意见，报市绿化行政主管部门批准。
因抢险救灾确需大修剪、移植或者砍伐城市树木的，可以先行实施移植、砍伐或者大修剪，并及时报告绿化行政主管部门和树木所有权人，在险情排除后五日内补办审批手续。
上述审批事项，经市人民政府批准后，可由所在区绿化行政主管部门审批。
日数余量 · 「五日内」
-/
def check_6b6011b9f5ed_33 := remaining .day 5
theorem rule_6b6011b9f5ed_33 (used : Nat) :
    (∃ r : Int, check_6b6011b9f5ed_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6b6011b9f5ed_33 .day 4, check_6b6011b9f5ed_33 .day 5, check_6b6011b9f5ed_33 .day 6, check_6b6011b9f5ed_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第四十六条　违反本条例规定，建设单位委托不具备相应资质的单位进行建设工程项目附属绿化工程设计的，由绿化行政主管部门责令限期改正，并处以五万元以上二十万元以下罚款。
不具备相应资质从事城市建设工程项目附属绿化工程设计的，由绿化行政主管部门责令停止违法行为，没收违法所得，并对设计单位处以违法所得一倍以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6b6011b9f5ed_46 := inBand 5000000 20000000
theorem rule_6b6011b9f5ed_46 (fen : Nat) :
    check_6b6011b9f5ed_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6b6011b9f5ed_46 4999999, check_6b6011b9f5ed_46 5000000, check_6b6011b9f5ed_46 20000000, check_6b6011b9f5ed_46 20000001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第四十七条　违反本条例规定，建设工程项目附属绿化工程设计方案未经批准施工或者未按照批准的设计方案施工，由绿化行政主管部门责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款。
未达到本条例第十一条规定绿化用地标准的，按照面积差处以所在区域当年基准地价的一倍以上二倍以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6b6011b9f5ed_47 := inBand 500000 5000000
theorem rule_6b6011b9f5ed_47 (fen : Nat) :
    check_6b6011b9f5ed_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6b6011b9f5ed_47 499999, check_6b6011b9f5ed_47 500000, check_6b6011b9f5ed_47 5000000, check_6b6011b9f5ed_47 5000001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第四十八条　违反本条例规定，有下列行为之一的，由绿化行政主管部门责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款:
（一）城市绿化工程和建设工程项目附属绿化工程竣工验收后，建设单位未将竣工验收资料报绿化行政主管部门备案的；
（二）施工单位未按照规定在绿化现场设置公示牌的；
（三）居住区建设单位未按照要求公示绿地平面图的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6b6011b9f5ed_48 := inBand 200000 2000000
theorem rule_6b6011b9f5ed_48 (fen : Nat) :
    check_6b6011b9f5ed_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6b6011b9f5ed_48 199999, check_6b6011b9f5ed_48 200000, check_6b6011b9f5ed_48 2000000, check_6b6011b9f5ed_48 2000001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第四十九条　违反本条例规定，具备绿化条件的半年内未开工建设的建设项目用地未简易绿化的，由绿化行政主管部门责令限期改正；逾期不改正的，按照未简易绿化面积处以每平方米二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_6b6011b9f5ed_49 := inBand 20000 50000
theorem rule_6b6011b9f5ed_49 (fen : Nat) :
    check_6b6011b9f5ed_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_6b6011b9f5ed_49 19999, check_6b6011b9f5ed_49 20000, check_6b6011b9f5ed_49 50000, check_6b6011b9f5ed_49 50001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十条　违反本条例规定，保护管理责任人未按照绿化养护技术规范实施保护管理的，由绿化行政主管部门责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6b6011b9f5ed_50 := inBand 200000 2000000
theorem rule_6b6011b9f5ed_50 (fen : Nat) :
    check_6b6011b9f5ed_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6b6011b9f5ed_50 199999, check_6b6011b9f5ed_50 200000, check_6b6011b9f5ed_50 2000000, check_6b6011b9f5ed_50 2000001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十一条　违反本条例第二十五条第一、二项规定的，由绿化行政主管部门责令停止侵害，恢复原状，赔偿损失，并处以五十元以上二百元以下罚款。
违反本条例第二十五条第三项至第八项规定的，由绿化行政主管部门责令停止侵害，恢复原状，赔偿损失，并处以五百元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。
违反本条例第二十五条第九、十项规定的，由绿化行政主管部门按照同等面积处以每平方米五百元以上一千元以下罚款；导致不能恢复绿化用地，按照同等面积处以所在区域当年基准地价一倍罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6b6011b9f5ed_51 := inBand 5000 20000
theorem rule_6b6011b9f5ed_51 (fen : Nat) :
    check_6b6011b9f5ed_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6b6011b9f5ed_51 4999, check_6b6011b9f5ed_51 5000, check_6b6011b9f5ed_51 20000, check_6b6011b9f5ed_51 20001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十二条　违反本条例规定，临时占用城市绿地超过批准期限、面积，或者期满后未恢复原状的，由绿化行政主管部门责令限期退还、恢复原状，可以并处所占绿化用地每平方米五百元以上一千元以下罚款；造成损失的，承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6b6011b9f5ed_52 := inBand 50000 100000
theorem rule_6b6011b9f5ed_52 (fen : Nat) :
    check_6b6011b9f5ed_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6b6011b9f5ed_52 49999, check_6b6011b9f5ed_52 50000, check_6b6011b9f5ed_52 100000, check_6b6011b9f5ed_52 100001) =
    (false, true, true, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十四条　违反本条例规定，擅自移植树木的，或者经批准砍伐但未按照规定补植的，由绿化行政主管部门责令限期改正，处以每棵二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6b6011b9f5ed_54 := inBand 200000 2000000
theorem rule_6b6011b9f5ed_54 (fen : Nat) :
    check_6b6011b9f5ed_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6b6011b9f5ed_54 199999, check_6b6011b9f5ed_54 200000, check_6b6011b9f5ed_54 2000000, check_6b6011b9f5ed_54 2000001) =
    (false, true, true, false) := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第二十条　经批准的挖掘工程不得阻塞交通，并应当遵守下列规定：
（一）铺设地下管线应当顶管施工，不能顶管施工的，必须分段开挖；
（二）挖掘施工现场应当设置安全标志和防护围挡设施，保持现场整洁；
（三）挖掘施工与地下其他设施发生冲突时，应当立即停止施工，并报有关部门处理；
（四）回填土方应当按照规定夯实，主、次干道和横穿道路挖掘沟槽，必须用细石料回填，保证质量；
（五）水泥混凝土路面和主、次干道的沥青混凝土路面的挖掘，应当用机具切割沟槽边线；
（六）主干道路面的挖掘修复工程应当在五日内完成，其他路面的修复工程应当在七日内完成。
日数余量 · 「五日内」
-/
def check_bb4c8abab332_20 := remaining .day 5
theorem rule_bb4c8abab332_20 (used : Nat) :
    (∃ r : Int, check_bb4c8abab332_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_bb4c8abab332_20 .day 4, check_bb4c8abab332_20 .day 5, check_bb4c8abab332_20 .day 6, check_bb4c8abab332_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第二十八条　违反本条例第七条、第八条、第九条、第十一条第二款、第十二条、第二十三条第（四）项规定的，责令限期改正，并可以对单位处以五百元以上三千元以下的罚款，对个人处以二百元以上一千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_bb4c8abab332_28 := inBand 50000 300000
theorem rule_bb4c8abab332_28 (fen : Nat) :
    check_bb4c8abab332_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_bb4c8abab332_28 49999, check_bb4c8abab332_28 50000, check_bb4c8abab332_28 300000, check_bb4c8abab332_28 300001) =
    (false, true, true, false) := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第三十一条　违反本条例第十九条、第二十条第（一）项、第（三）项、第（四）项、第（五）项、第二十一条规定的，责令限期改正，并可以对单位处以一千元以上五千元以下的罚款，对个人处以五百元以上二千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_bb4c8abab332_31 := inBand 100000 500000
theorem rule_bb4c8abab332_31 (fen : Nat) :
    check_bb4c8abab332_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bb4c8abab332_31 99999, check_bb4c8abab332_31 100000, check_bb4c8abab332_31 500000, check_bb4c8abab332_31 500001) =
    (false, true, true, false) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第二十六条　禁止下列造成能源污染的行为：
（一）进口、销售和燃用超过规定硫分、灰分限值等不符合质量标准的煤炭；
（二）进口、销售和燃用不符合质量标准的石油焦；
（三）法律、法规规定的其他行为。
禁止行为 · 「禁止下列造成能源污染的行为：」
-/
def check_7be9f2a3a457_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7be9f2a3a457_26 (x1 x2 x3 : Bool) :
    check_7be9f2a3a457_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7be9f2a3a457_26, and_assoc]
example : (check_7be9f2a3a457_26 false false false, check_7be9f2a3a457_26 false false true, check_7be9f2a3a457_26 true false false) =
    (false, true, true) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第五十四条　违反本条例第二十一条规定，以间歇性排放方式向大气排放恶臭气体或者可视大气污染物，未向生态环境主管部门报告，或者未按照规定排放的，由生态环境主管部门责令改正或者限制生产、停产整治，处二万元以上二十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_7be9f2a3a457_54 := inBand 2000000 20000000
theorem rule_7be9f2a3a457_54 (fen : Nat) :
    check_7be9f2a3a457_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7be9f2a3a457_54 1999999, check_7be9f2a3a457_54 2000000, check_7be9f2a3a457_54 20000000, check_7be9f2a3a457_54 20000001) =
    (false, true, true, false) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第五十六条　违反本条例第二十九条第二款规定，有下列行为之一的，由生态环境主管部门责令改正，处以罚款；拒不改正的，责令停产整治：
（一）原油成品油加工企业未配备油气回收装置并保持正常使用，或者未进行定期检测的，处二万元以上二十万元以下罚款；
（二）储油库、加油站和油罐车所配备的油气回收装置未进行定期检测的，对储油库、加油站所有者或者经营者处二万元以上十万元以下罚款，对油罐车所有者或者经营者处二万元以上五万元以下罚款。
违反本条例规定，原油成品油码头、原油成品油运输船舶、铁路罐车未按照国家规定安装并正常使用油气回收装置的，依照《中华人民共和国生态环境法典》相关规定处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_7be9f2a3a457_56 := inBand 2000000 20000000
theorem rule_7be9f2a3a457_56 (fen : Nat) :
    check_7be9f2a3a457_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7be9f2a3a457_56 1999999, check_7be9f2a3a457_56 2000000, check_7be9f2a3a457_56 20000000, check_7be9f2a3a457_56 20000001) =
    (false, true, true, false) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第五十七条　违反本条例第五十三条第二款规定，企业事业单位和其他生产经营者未执行管控方案的，由生态环境主管部门责令改正；拒不改正的，责令限制生产、停产整治，并处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_7be9f2a3a457_57 := inBand 10000000 100000000
theorem rule_7be9f2a3a457_57 (fen : Nat) :
    check_7be9f2a3a457_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7be9f2a3a457_57 9999999, check_7be9f2a3a457_57 10000000, check_7be9f2a3a457_57 100000000, check_7be9f2a3a457_57 100000001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五十二条　风景名胜区内禁止下列影响市容和环境卫生的行为：
（一）擅自在店铺门窗垂直投影线之外进行经营、作业或者展示商品等活动；
（二）在建（构）筑物、公共设施或者树木上涂写、刻画，未经许可设置、张贴商业广告；
（三）吐痰，乱扔烟蒂、果皮、包装袋等废弃物；
（四）向路面、雨水篦子倾倒污水，车辆运输遗洒、飘散载运物；
（五）随地躺卧、露宿或者乞讨；
（六）临街阳台、窗外吊挂、晾晒物品；
（七）其他违反市容和环境卫生管理规定的行为。
禁止行为 · 「风景名胜区内禁止下列影响市容和环境卫生的行为：」
-/
def check_76c6519fcf02_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_76c6519fcf02_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_76c6519fcf02_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_76c6519fcf02_52, and_assoc]
example : (check_76c6519fcf02_52 false false false false false false false, check_76c6519fcf02_52 false false false false false false true, check_76c6519fcf02_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五十四条　风景名胜区内禁止下列影响公共秩序和市场秩序的行为：
（一）无证照经营、欺诈经营、强买强卖；
（二）在经营活动中使用高音喇叭或者以其他方式产生严重干扰他人的噪声；
（三）传播非法出版物或者其他违禁品；
（四）设局诱赌、酗酒滋事；
（五）打卦、测字、算命等封建迷信活动；
（六）携宠物、轮滑滑板进入禁入区域；
（七）擅自升放无人机、航空模具、孔明灯等；
（八）法律、法规禁止的其他行为。
禁止行为 · 「风景名胜区内禁止下列影响公共秩序和市场秩序的行为：」
-/
def check_76c6519fcf02_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_76c6519fcf02_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_76c6519fcf02_54 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_76c6519fcf02_54, and_assoc]
example : (check_76c6519fcf02_54 false false false false false false false false, check_76c6519fcf02_54 false false false false false false false true, check_76c6519fcf02_54 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五十七条　违反本条例第二十二条第二款规定，保护责任人未按照风景名胜区相关规划或者维护、修缮要求对历史建筑、规划控制建筑及其他风貌建筑进行维护、修缮的，由风景名胜区管理机构责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_76c6519fcf02_57 := inBand 500000 5000000
theorem rule_76c6519fcf02_57 (fen : Nat) :
    check_76c6519fcf02_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_76c6519fcf02_57 499999, check_76c6519fcf02_57 500000, check_76c6519fcf02_57 5000000, check_76c6519fcf02_57 5000001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五十八条　个人有下列行为之一的，由风景名胜区管理机构责令改正；拒不改正的，处以五十元以上二百元以下罚款：
（一）在禁止垂钓的水域范围内垂钓的；
（二）未经风景名胜区管理机构同意，驾驶车辆进入步行区域的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76c6519fcf02_58 := inBand 5000 20000
theorem rule_76c6519fcf02_58 (fen : Nat) :
    check_76c6519fcf02_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76c6519fcf02_58 4999, check_76c6519fcf02_58 5000, check_76c6519fcf02_58 20000, check_76c6519fcf02_58 20001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五十九条　违反本条例第四十二条第一款第一项规定，在风景名胜区内新建、改建、扩建建设项目，未经风景名胜区管理机构审核的，由风景名胜区管理机构责令停止建设、限期拆除，对个人处以二万元以上五万元以下罚款，对单位处以二十万元以上五十万元以下罚款。
违反本条例第四十二条第一款第二项、第三项规定，未经风景名胜区管理机构审核，擅自挖掘、占用道路、河道或者举办商业展销活动的，由风景名胜区管理机构责令停止，限期改正；逾期不改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_76c6519fcf02_59 := inBand 2000000 5000000
theorem rule_76c6519fcf02_59 (fen : Nat) :
    check_76c6519fcf02_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_76c6519fcf02_59 1999999, check_76c6519fcf02_59 2000000, check_76c6519fcf02_59 5000000, check_76c6519fcf02_59 5000001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第六十条　违反本条例第四十八条第一款规定，风景名胜区内的夜景灯光照明、店招标牌设置和店面装饰，不符合风景名胜区容貌标准的，由风景名胜区管理机构责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_76c6519fcf02_60 := inBand 100000 1000000
theorem rule_76c6519fcf02_60 (fen : Nat) :
    check_76c6519fcf02_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_76c6519fcf02_60 99999, check_76c6519fcf02_60 100000, check_76c6519fcf02_60 1000000, check_76c6519fcf02_60 1000001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第六十二条　在风景名胜区禁烟区域吸烟的，由风景名胜区管理机构责令改正，并处以二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_76c6519fcf02_62 := inBand 2000 5000
theorem rule_76c6519fcf02_62 (fen : Nat) :
    check_76c6519fcf02_62 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_76c6519fcf02_62 1999, check_76c6519fcf02_62 2000, check_76c6519fcf02_62 5000, check_76c6519fcf02_62 5001) =
    (false, true, true, false) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文
第十二条　符合本条例规定，有下列行为之一的，可以确认为见义勇为：
（一）同危害国家安全、公共安全或者妨害社会管理秩序等违法犯罪行为作斗争的；
（二）同侵害国家、集体财产或者他人人身、财产安全等违法犯罪行为作斗争的；
（三）协助追捕犯罪嫌疑人或者提供重要线索，侦破重大刑事案件的；
（四）抢险、救灾、救人的；
（五）其他见义勇为事迹突出的。
任一情形 · 「符合本条例规定，有下列行为之一的，可以确认为见义勇为：」
-/
def check_7f7dfbdd987e_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7f7dfbdd987e_12 (x1 x2 x3 x4 x5 : Bool) :
    check_7f7dfbdd987e_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7f7dfbdd987e_12, and_assoc]
example : (check_7f7dfbdd987e_12 false false false false false, check_7f7dfbdd987e_12 false false false false true, check_7f7dfbdd987e_12 true false false false false) =
    (false, true, true) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文
第十三条　经区公安机关评审，对事实清楚、证明材料真实，符合见义勇为条件的，应当确认为见义勇为人员；对不符合见义勇为条件的，应当作出不予确认决定，并书面告知举荐人、申报人。
确认结果应当在受理见义勇为举荐、申报之日起三十日内作出；情况复杂的，可以延长至六十日。
日数余量 · 「三十日内」
-/
def check_7f7dfbdd987e_13 := remaining .day 30
theorem rule_7f7dfbdd987e_13 (used : Nat) :
    (∃ r : Int, check_7f7dfbdd987e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7f7dfbdd987e_13 .day 29, check_7f7dfbdd987e_13 .day 30, check_7f7dfbdd987e_13 .day 31, check_7f7dfbdd987e_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文
第五十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_b4f23f7b5c93_55 := reached 20250101
theorem rule_b4f23f7b5c93_55 (d : Nat) (h : check_b4f23f7b5c93_55 d) (later : Nat) (le : d ≤ later) :
    check_b4f23f7b5c93_55 later := reached_later h le
example : ¬ check_b4f23f7b5c93_55 20241231 ∧ check_b4f23f7b5c93_55 20250101 := by
  unfold check_b4f23f7b5c93_55 reached
  decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第五十四条　未造成人员伤亡且直接经济损失不足三百万元的一般生产安全事故，由生产经营单位组织调查。生产经营单位应当自事故调查处理完成后十个工作日内，将事故调查报告、调查处理意见和整改措施落实情况等报送所在区人民政府、江北新区管理机构及负有安全生产监督管理职责的部门。
下列一般生产安全事故由所在区人民政府授权或者委托区应急管理行政主管部门会同有关部门组织事故调查组进行调查：
（一）一次死亡不足三人的生产安全事故；
（二）一次重伤（含急性工业中毒）不足十人的生产安全事故；
（三）直接经济损失三百万元以上不足一千万元的生产安全事故。
下列生产安全事故由市人民政府授权或者委托市应急管理行政主管部门会同有关部门组织事故调查组进行调查：
（一）较大生产安全事故；
（二）由市级行政管理部门办理施工许可的建设工程发生的一般生产安全事故；
（三）本市行政区域内发生的具有较大影响的一般生产安全事故。
工作日数余量 · 「十个工作日内」
-/
def check_6ccc1caf355f_54 := remaining .workday 10
theorem rule_6ccc1caf355f_54 (used : Nat) :
    (∃ r : Int, check_6ccc1caf355f_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6ccc1caf355f_54 .workday 9, check_6ccc1caf355f_54 .workday 10, check_6ccc1caf355f_54 .workday 11, check_6ccc1caf355f_54 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第五十七条　生产经营单位违反本条例第十四条、第十五条规定，未按照要求设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的，由负有安全生产监督管理职责的部门责令限期改正，处一万元以上十万元以下罚款；逾期未改正的，责令停产停业，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6ccc1caf355f_57 := inBand 1000000 10000000
theorem rule_6ccc1caf355f_57 (fen : Nat) :
    check_6ccc1caf355f_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6ccc1caf355f_57 999999, check_6ccc1caf355f_57 1000000, check_6ccc1caf355f_57 10000000, check_6ccc1caf355f_57 10000001) =
    (false, true, true, false) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第五十八条　生产经营单位违反本条例第二十一条第二款规定，未按照要求报送相关安全生产数据的，由负有安全生产监督管理职责的部门责令改正，处一万元以上五万元以下罚款，对其直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6ccc1caf355f_58 := inBand 1000000 5000000
theorem rule_6ccc1caf355f_58 (fen : Nat) :
    check_6ccc1caf355f_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6ccc1caf355f_58 999999, check_6ccc1caf355f_58 1000000, check_6ccc1caf355f_58 5000000, check_6ccc1caf355f_58 5000001) =
    (false, true, true, false) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第五十九条　安全生产技术服务机构违反本条例第二十四条第二款规定，未按照相关程序进行安全评价、认证、检测、检验的，由负有安全生产监督管理职责的部门责令限期改正，给予警告，可以并处二千元以上一万元以下罚款；逾期未改正的，处一万元以上三万元以下罚款，对相关责任人处一千元以上五千元以下罚款；情节严重的，处一万元以上三万元以下罚款，对相关责任人处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6ccc1caf355f_59 := inBand 200000 1000000
theorem rule_6ccc1caf355f_59 (fen : Nat) :
    check_6ccc1caf355f_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6ccc1caf355f_59 199999, check_6ccc1caf355f_59 200000, check_6ccc1caf355f_59 1000000, check_6ccc1caf355f_59 1000001) =
    (false, true, true, false) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第六十条　生产经营单位违反本条例第三十四条第一款第一项至第五项、第七项规定，未履行危险作业安全管理相关职责的，由负有安全生产监督管理职责的部门责令限期改正，处二万元以上十万元以下罚款；逾期未改正的，责令停产停业，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_6ccc1caf355f_60 := inBand 2000000 10000000
theorem rule_6ccc1caf355f_60 (fen : Nat) :
    check_6ccc1caf355f_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_6ccc1caf355f_60 1999999, check_6ccc1caf355f_60 2000000, check_6ccc1caf355f_60 10000000, check_6ccc1caf355f_60 10000001) =
    (false, true, true, false) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第六十二条　各级人民政府和有关部门工作人员有下列情形之一的，依法给予处分：
（一）不履行安全生产监督管理责任，造成不良后果或者影响的；
（二）在监督检查中发现重大事故隐患，不依法及时处理的；
（三）发生生产安全事故，未按照规定组织救援或者玩忽职守致使人员伤亡或者财产损失扩大的；
（四）对生产安全事故隐瞒不报、谎报、迟报的；
（五）阻挠、干涉生产安全事故调查处理或者生产安全事故责任追究的。
任一情形 · 「各级人民政府和有关部门工作人员有下列情形之一的，依法给予处分：」
-/
def check_6ccc1caf355f_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ccc1caf355f_62 (x1 x2 x3 x4 x5 : Bool) :
    check_6ccc1caf355f_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ccc1caf355f_62, and_assoc]
example : (check_6ccc1caf355f_62 false false false false false, check_6ccc1caf355f_62 false false false false true, check_6ccc1caf355f_62 true false false false false) =
    (false, true, true) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第六十四条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_6ccc1caf355f_64 := reached 20230901
theorem rule_6ccc1caf355f_64 (d : Nat) (h : check_6ccc1caf355f_64 d) (later : Nat) (le : d ≤ later) :
    check_6ccc1caf355f_64 later := reached_later h le
example : ¬ check_6ccc1caf355f_64 20230831 ∧ check_6ccc1caf355f_64 20230901 := by
  unfold check_6ccc1caf355f_64 reached
  decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第十一条　家政服务机构不得有下列行为：
（一）发布虚假广告、虚假家政服务信息或者隐瞒真实信息误导消费者；
（二）克扣、拖欠家政服务人员工资或者违规收取费用；
（三）扣留家政服务人员身份证件、技能证明等原件资料；
（四）泄露或者向他人非法提供消费者、家政服务人员的隐私、个人信息；
（五）指派或者介绍未持有有效身份证件的家政服务人员从事家政服务；
（六）为未持有有效身份证件的消费者指派或者介绍家政服务人员；
（七）指派或者介绍未按照规定参加体检或者体检不合格的家政服务人员从事家政服务；
（八）其他违反法律、法规的行为。
禁止行为 · 「家政服务机构不得有下列行为：」
-/
def check_592ed8f3fb06_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_592ed8f3fb06_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_592ed8f3fb06_11 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_592ed8f3fb06_11, and_assoc]
example : (check_592ed8f3fb06_11 false false false false false false false false, check_592ed8f3fb06_11 false false false false false false false true, check_592ed8f3fb06_11 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第十六条　家政服务人员不得有下列行为：
（一）歧视、谩骂、侮辱、诽谤、恐吓、虐待、殴打消费者；
（二）盗窃、侵占、骗取、擅自处置或者故意毁损消费者的财物，索取或者变相索取额外财物；
（三）泄露或者向他人非法提供消费者的隐私、个人信息；
（四）隐瞒对其所提供家政服务有重大影响的背景情况和健康状况；
（五）向消费者重复收费、编造服务项目收费、虚构家用设施物品故障或者谎报用工用料；
（六）其他违反法律、法规或者违背公序良俗、职业道德的行为。
禁止行为 · 「家政服务人员不得有下列行为：」
-/
def check_592ed8f3fb06_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_592ed8f3fb06_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_592ed8f3fb06_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_592ed8f3fb06_16, and_assoc]
example : (check_592ed8f3fb06_16 false false false false false false, check_592ed8f3fb06_16 false false false false false true, check_592ed8f3fb06_16 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第十九条　消费者不得有下列行为：
（一）歧视、谩骂、侮辱、诽谤、恐吓、虐待、殴打家政服务人员；
（二）强迫家政服务人员提供合同约定以外的或者可能造成人身安全、财产安全损害的服务；
（三）扣留家政服务人员身份证件、技能证明等原件资料；
（四）拒绝支付、拖欠、克扣家政服务人员报酬；
（五）泄露或者向他人非法提供家政服务人员的隐私、个人信息；
（六）其他违反法律、法规或者违背公序良俗的行为。
禁止行为 · 「消费者不得有下列行为：」
-/
def check_592ed8f3fb06_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_592ed8f3fb06_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_592ed8f3fb06_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_592ed8f3fb06_19, and_assoc]
example : (check_592ed8f3fb06_19 false false false false false false, check_592ed8f3fb06_19 false false false false false true, check_592ed8f3fb06_19 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文
第四十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_b837f99564d0_47 := reached 20241201
theorem rule_b837f99564d0_47 (d : Nat) (h : check_b837f99564d0_47 d) (later : Nat) (le : d ≤ later) :
    check_b837f99564d0_47 later := reached_later h le
example : ¬ check_b837f99564d0_47 20241130 ∧ check_b837f99564d0_47 20241201 := by
  unfold check_b837f99564d0_47 reached
  decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第十五条　申请材料不符合规定的，区房屋安全行政主管部门应当一次性告知申请人需要补正的全部内容；申请材料符合规定，或者申请人按照要求提交全部补正申请材料的，应当受理许可申请。
区房屋安全行政主管部门受理申请后，应当及时组织审查，并于十个工作日内作出是否准予许可的决定。符合条件的，核发房屋结构变动安全许可书；不符合条件的，作出不予许可决定书，并说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_6d2f56e34b06_15 := remaining .workday 10
theorem rule_6d2f56e34b06_15 (used : Nat) :
    (∃ r : Int, check_6d2f56e34b06_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6d2f56e34b06_15 .workday 9, check_6d2f56e34b06_15 .workday 10, check_6d2f56e34b06_15 .workday 11, check_6d2f56e34b06_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第二十五条　房屋安全鉴定单位应当在合同约定的时间内出具鉴定报告。没有约定或者约定不明确的，应当在接受委托之日起二十日内出具鉴定报告。
日数余量 · 「二十日内」
-/
def check_6d2f56e34b06_25 := remaining .day 20
theorem rule_6d2f56e34b06_25 (used : Nat) :
    (∃ r : Int, check_6d2f56e34b06_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6d2f56e34b06_25 .day 19, check_6d2f56e34b06_25 .day 20, check_6d2f56e34b06_25 .day 21, check_6d2f56e34b06_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十条　房屋使用安全责任人违反本条例第十一条第一项、第二项规定，装饰装修拆改房屋主要承重构件、抗震措施，或者超过设计标准增大荷载的，由区房屋安全行政主管部门责令限期改正，恢复原状，并可处以一万元以上五万元以下罚款；情节严重的，可处以五万元以上十万元以下罚款。逾期不改正的，由区房屋安全行政主管部门依法申请人民法院强制执行。
房屋使用安全责任人违反本条例第十一条第一项规定，装饰装修拆改房屋防火措施的，由相关行政主管部门依法予以处罚。
施工单位违反本条例第十一条第三项规定，未采取安全保障措施，紧邻或者穿越房屋基础进行深基坑、地下工程等施工的，由相关行政主管部门依法予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6d2f56e34b06_60 := inBand 1000000 5000000
theorem rule_6d2f56e34b06_60 (fen : Nat) :
    check_6d2f56e34b06_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6d2f56e34b06_60 999999, check_6d2f56e34b06_60 1000000, check_6d2f56e34b06_60 5000000, check_6d2f56e34b06_60 5000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十一条　房屋使用安全责任人违反本条例第十二条、第十六条规定，未经许可或者未按照许可的方案施工的，由区房屋安全行政主管部门责令限期改正；逾期不改正的，可处以五千元以上三万元以下罚款；情节严重的，可处以三万元以上五万元以下罚款；造成经济损失的，房屋使用安全责任人依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6d2f56e34b06_61 := inBand 500000 3000000
theorem rule_6d2f56e34b06_61 (fen : Nat) :
    check_6d2f56e34b06_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6d2f56e34b06_61 499999, check_6d2f56e34b06_61 500000, check_6d2f56e34b06_61 3000000, check_6d2f56e34b06_61 3000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十二条　建设单位违反本条例第十八条第一款规定，未将房屋的结构型式、设计使用年限、楼（屋）面设计荷载或者白蚁防治等使用注意事项书面告知买受人的，由房屋安全行政主管部门责令限期改正，并可处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6d2f56e34b06_62 := inBand 500000 3000000
theorem rule_6d2f56e34b06_62 (fen : Nat) :
    check_6d2f56e34b06_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6d2f56e34b06_62 499999, check_6d2f56e34b06_62 500000, check_6d2f56e34b06_62 3000000, check_6d2f56e34b06_62 3000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十三条　房屋安全鉴定单位违反本条例第十九条第二款规定，提供虚假鉴定报告的，由市房屋安全行政主管部门没收违法所得，并可处以五万元以上十万元以下罚款；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6d2f56e34b06_63 := inBand 5000000 10000000
theorem rule_6d2f56e34b06_63 (fen : Nat) :
    check_6d2f56e34b06_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6d2f56e34b06_63 4999999, check_6d2f56e34b06_63 5000000, check_6d2f56e34b06_63 10000000, check_6d2f56e34b06_63 10000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十四条　房屋使用安全责任人违反本条例第二十条规定、建设单位违反本条例第二十一条第一款规定、建筑幕墙安全维护人违反本条例第四十五条规定，拒不委托鉴定可能危害公共安全的，由房屋安全行政主管部门责令限期改正；逾期仍不委托鉴定的，可对个人处以二千元以上一万元以下罚款，对单位处以一万元以上五万元以下罚款；因拒不委托鉴定造成后果的，可对个人处以一万元以上五万元以下罚款，对单位处以五万元以上二十万元以下罚款。
建设单位违反本条例第二十一条第二款规定，未采取相应治理措施的，由区房屋安全行政主管部门责令限期改正，并可处以五万元以上二十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6d2f56e34b06_64 := inBand 200000 1000000
theorem rule_6d2f56e34b06_64 (fen : Nat) :
    check_6d2f56e34b06_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6d2f56e34b06_64 199999, check_6d2f56e34b06_64 200000, check_6d2f56e34b06_64 1000000, check_6d2f56e34b06_64 1000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十六条　建设单位违反本条例第三十六条规定，未向白蚁防治管理机构申请办理白蚁预防服务的，由房屋安全行政主管部门责令停止施工，采取补救措施，并可处以一万元以上五万元以下罚款；情节严重的，可处以五万元以上二十万元以下罚款。
建设单位违反本条例第四十条规定，办理房屋所有权首次登记时，未向不动产登记行政主管部门出具房屋白蚁预防证明文件的，由房屋安全行政主管部门责令限期改正，并可处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6d2f56e34b06_66 := inBand 1000000 5000000
theorem rule_6d2f56e34b06_66 (fen : Nat) :
    check_6d2f56e34b06_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6d2f56e34b06_66 999999, check_6d2f56e34b06_66 1000000, check_6d2f56e34b06_66 5000000, check_6d2f56e34b06_66 5000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十七条　白蚁防治单位违反本条例第三十八条规定，未使用国家规定的药物或者未按照规定程序进行防治的，由房屋安全行政主管部门处以五千元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6d2f56e34b06_67 := inBand 500000 3000000
theorem rule_6d2f56e34b06_67 (fen : Nat) :
    check_6d2f56e34b06_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6d2f56e34b06_67 499999, check_6d2f56e34b06_67 500000, check_6d2f56e34b06_67 3000000, check_6d2f56e34b06_67 3000001) =
    (false, true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第六十八条　建设单位违反本条例第四十六条规定，未向买受人提供建筑幕墙使用维护说明书的，由房屋安全行政主管部门责令限期改正，并可处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_6d2f56e34b06_68 := inBand 3000000 5000000
theorem rule_6d2f56e34b06_68 (fen : Nat) :
    check_6d2f56e34b06_68 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_6d2f56e34b06_68 2999999, check_6d2f56e34b06_68 3000000, check_6d2f56e34b06_68 5000000, check_6d2f56e34b06_68 5000001) =
    (false, true, true, false) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第八条　技术交易活动中，禁止下列行为：
（一）侵犯他人知识产权的；
（二）以欺诈或者胁迫的手段从事技术交易的；
（三）提供虚假技术信息、检测结果、评估报告的；
（四）制作、代理和发布内容不实、证明文件不全的技术广告的；
（五）其他违反法律、法规以及损害国家利益和社会公共利益的行为。
禁止行为 · 「技术交易活动中，禁止下列行为：」
-/
def check_6746d94ace10_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6746d94ace10_8 (x1 x2 x3 x4 x5 : Bool) :
    check_6746d94ace10_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6746d94ace10_8, and_assoc]
example : (check_6746d94ace10_8 false false false false false, check_6746d94ace10_8 false false false false true, check_6746d94ace10_8 true false false false false) =
    (false, true, true) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第十三条　技术交易服务机构应当在依法设立后二十日内持营业执照或者其他机构设立登记等有关材料到市技术市场管理机构办理备案手续。
技术交易服务机构应当在其服务场所明示该机构的登记证照、服务项目、服务规范等。
技术交易服务机构变更名称、经营场所、法定代表人（负责人）、经营范围等事项，或者歇业的，在依法办理相关手续后十五日内到市技术市场管理机构办理备案手续。
日数余量 · 「二十日内」
-/
def check_6746d94ace10_13 := remaining .day 20
theorem rule_6746d94ace10_13 (used : Nat) :
    (∃ r : Int, check_6746d94ace10_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6746d94ace10_13 .day 19, check_6746d94ace10_13 .day 20, check_6746d94ace10_13 .day 21, check_6746d94ace10_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第二十二条　技术合同登记机构接到申请后，应当按照规定，对申请登记的合同文本和有关资料进行审查和认定，根据下列情况分别作出处理：
（一）申请材料不齐全或者不符合法定形式的，应当在五日内一次性告知申请人需要补正的全部内容；
（二）认定为非技术合同或者不符合登记条件的，应当书面告知申请人，并在合同上签注；
（三）对符合登记条件的技术合同，应当在十五日内完成认定登记，发放技术合同认定登记证明，并载明经核定的技术性收入。
日数余量 · 「十五日内」
-/
def check_6746d94ace10_22 := remaining .day 15
theorem rule_6746d94ace10_22 (used : Nat) :
    (∃ r : Int, check_6746d94ace10_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6746d94ace10_22 .day 14, check_6746d94ace10_22 .day 15, check_6746d94ace10_22 .day 16, check_6746d94ace10_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第三十三条　违反本条例，采取欺骗等手段取得技术合同认定登记的，由市科学技术行政部门撤销登记证明，并可以对当事人处二千元以上一万元以下的罚款；已经享受税收或者其他优惠的，由有关部门依法予以处理。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6746d94ace10_33 := inBand 200000 1000000
theorem rule_6746d94ace10_33 (fen : Nat) :
    check_6746d94ace10_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6746d94ace10_33 199999, check_6746d94ace10_33 200000, check_6746d94ace10_33 1000000, check_6746d94ace10_33 1000001) =
    (false, true, true, false) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第二十二条　建设单位应当在办理公共排水设施竣工验收备案后十五个工作日内，按照本市市政设施移交管理的相关规定办理移交手续。
排水行政主管部门应当采取政府购买服务方式确定公共排水设施维护运营单位、污泥处理处置单位，签订维护运营合同，明确双方权利义务。
公共排水设施维护运营单位应当依照法律、法规的规定和维护运营合同的约定对设施进行维护运营，定期向社会公开有关维护运营信息，接受相关部门和社会公众的监督。
工作日数余量 · 「十五个工作日内」
-/
def check_6c0d80ebec7c_22 := remaining .workday 15
theorem rule_6c0d80ebec7c_22 (used : Nat) :
    (∃ r : Int, check_6c0d80ebec7c_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_6c0d80ebec7c_22 .workday 14, check_6c0d80ebec7c_22 .workday 15, check_6c0d80ebec7c_22 .workday 16, check_6c0d80ebec7c_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第二十三条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向公共排水设施排放污水的，应当按照国家规定的条件向排水行政主管部门提出申请，领取污水排入排水管网许可证（以下称排水许可证）后，方可向公共排水设施排放污水。
排水行政主管部门应当自收到申请之日起二十日内作出决定。符合条件的，核发排水许可证；不符合条件的，不予核发排水许可证并书面说明理由。
排水许可证不得出租、出借、转让。
污水排入排水管网许可的具体实施办法，由市人民政府根据国家规定另行制定。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_6c0d80ebec7c_23 := remaining .day 20
theorem rule_6c0d80ebec7c_23 (used : Nat) :
    (∃ r : Int, check_6c0d80ebec7c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6c0d80ebec7c_23 .day 19, check_6c0d80ebec7c_23 .day 20, check_6c0d80ebec7c_23 .day 21, check_6c0d80ebec7c_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
