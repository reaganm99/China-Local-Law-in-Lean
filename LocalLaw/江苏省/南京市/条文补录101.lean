import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第十一条　城墙保护应当划定保护范围。
京城城墙按照南京城墙保护规划分为一般地段和特殊地段，一般地段城墙保护范围由墙基两侧各向外延伸不少于十五米，特殊地段城墙保护范围根据城墙保护规划确定。
宫城、皇城保护范围根据南京明故宫遗址保护总体规划确定。
外郭本体保护范围由墙基（体）两侧各划定三十至五十米。
数量下限 · 「不少于十五米」
-/
def check_36ace71d0dac_11 := floorMet 15
theorem rule_36ace71d0dac_11 (actual : Nat) : check_36ace71d0dac_11 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_36ace71d0dac_11 14, check_36ace71d0dac_11 15, check_36ace71d0dac_11 16) = (false, true, true) := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第十四条　城墙保护范围外划定建设控制地带。
建设控制地带由保护范围向外延伸不少于五十米。京城城墙特殊地段建设控制地带根据城墙保护规划确定。
宫城、皇城建设控制地带根据南京明故宫遗址保护总体规划确定。
在建设控制地带内建设建（构）筑物的，其高度不得超过所在地区城墙高度，其中遗址、遗迹段不超过十二米，建设控制地带以外至一百米范围内不超过十八米；体量、风格、色调、密度应当符合城墙保护规划要求，与周边环境风貌相协调，并依法办理相关审批手续。
因公共利益确需突破上述高度控制标准的，应当进行景观视线影响分析，向社会公示后，报市人民政府批准。
建设控制地带内不得建设工业项目和大型商业设施。
数量下限 · 「不少于五十米」
-/
def check_36ace71d0dac_14 := floorMet 50
theorem rule_36ace71d0dac_14 (actual : Nat) : check_36ace71d0dac_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_36ace71d0dac_14 49, check_36ace71d0dac_14 50, check_36ace71d0dac_14 51) = (false, true, true) := by decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文
第十二条　市人大常委会关于重大事项的决议、决定，由市人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e6828a162da1_12 := moreThanHalf
theorem rule_e6828a162da1_12 (total yes : Nat) :
    check_e6828a162da1_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e6828a162da1_12 6 3, check_e6828a162da1_12 6 4, check_e6828a162da1_12 5 3, check_e6828a162da1_12 5 6, check_e6828a162da1_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第七条　市人民代表大会会议有三分之二以上的市人民代表大会代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_7790d977aa8b_7 := fractionMin 2 3
theorem rule_7790d977aa8b_7 (total part : Nat) :
    check_7790d977aa8b_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7790d977aa8b_7 3 1, check_7790d977aa8b_7 3 2, check_7790d977aa8b_7 3 3, check_7790d977aa8b_7 0 0, check_7790d977aa8b_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第十三条　市人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和其他准备事项的决定。预备会议选举主席团和秘书长、通过有关事项的决定，由全体代表的过半数通过。
预备会议由市人民代表大会常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届市人民代表大会常务委员会主持。
过半数 · 「过半数」
-/
def check_7790d977aa8b_13 := moreThanHalf
theorem rule_7790d977aa8b_13 (total yes : Nat) :
    check_7790d977aa8b_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7790d977aa8b_13 6 3, check_7790d977aa8b_13 6 4, check_7790d977aa8b_13 5 3, check_7790d977aa8b_13 5 6, check_7790d977aa8b_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第十五条　主席团主持市人民代表大会会议。
主席团会议应当有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_7790d977aa8b_15 := moreThanHalf
theorem rule_7790d977aa8b_15 (total yes : Nat) :
    check_7790d977aa8b_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7790d977aa8b_15 6 3, check_7790d977aa8b_15 6 4, check_7790d977aa8b_15 5 3, check_7790d977aa8b_15 5 6, check_7790d977aa8b_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第三十二条　拟向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经常务委员会按照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见。向社会征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_7790d977aa8b_32 := floorMet 30
theorem rule_7790d977aa8b_32 (actual : Nat) : check_7790d977aa8b_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7790d977aa8b_32 29, check_7790d977aa8b_32 30, check_7790d977aa8b_32 31) = (false, true, true) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第三十六条　代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由秘书处或者市人民代表大会常务委员会代表工作机构交有关机关、组织研究办理，并负责在大会期间或者交办之日起三个月内，至迟不超过六个月予以答复。
代表对答复不满意的，可以提出意见，由秘书处或者市人民代表大会常务委员会代表工作机构交有关机关、组织或者其上级机关、组织再作研究办理，并督促重新答复代表。
数量上限 · 「不超过六个月」
-/
def check_7790d977aa8b_36 := ceilingMet 6
theorem rule_7790d977aa8b_36 (actual : Nat) : check_7790d977aa8b_36 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7790d977aa8b_36 5, check_7790d977aa8b_36 6, check_7790d977aa8b_36 7) = (true, true, false) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第四十五条　提名、推荐的候选人数符合规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，进行选举；超过规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，依照有关法律规定进行预选，确定正式候选人名单，进行选举。
市人民代表大会换届选举市级国家机关领导人员、选举本市出席省人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_7790d977aa8b_45 := floorMet 2
theorem rule_7790d977aa8b_45 (actual : Nat) : check_7790d977aa8b_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7790d977aa8b_45 1, check_7790d977aa8b_45 2, check_7790d977aa8b_45 3) = (false, true, true) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文
第六十四条　大会全体会议表决议案、决议、决定、办法，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_7790d977aa8b_64 := moreThanHalf
theorem rule_7790d977aa8b_64 (total yes : Nat) :
    check_7790d977aa8b_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7790d977aa8b_64 6 3, check_7790d977aa8b_64 6 4, check_7790d977aa8b_64 5 3, check_7790d977aa8b_64 5 6, check_7790d977aa8b_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文
第十三条　国有及国有控股企业主要负责人实行任中审计和离任审计制度，其任期内审计不少于一次，离任应当按照相关规定进行离任审计。
数量下限 · 「不少于一次」
-/
def check_7eb19cb50f17_13 := floorMet 1
theorem rule_7eb19cb50f17_13 (actual : Nat) : check_7eb19cb50f17_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7eb19cb50f17_13 0, check_7eb19cb50f17_13 1, check_7eb19cb50f17_13 2) = (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十八条　物业管理委员会由街道办事处（镇人民政府）组织成立，由业主成员以及街道办事处（镇人民政府）、公安机关、居（村）民委员会、建设单位等派员组成。
物业管理委员会人数应当为九至十三人的单数，其中业主成员应当不少于百分之六十，由街道办事处（镇人民政府）在业主中推荐产生。物业管理委员会中的业主成员资格应当符合本条例第二十一条的规定。
物业管理委员会应当将成员名单在物业管理区域内显著位置公示。业主对物业管理委员会成员有异议的，由街道办事处（镇人民政府）协调解决。
比例下限 · 「不少于百分之六十」
-/
def check_0d36b2fd5de1_28 := fractionMin 60 100
theorem rule_0d36b2fd5de1_28 (total part : Nat) :
    check_0d36b2fd5de1_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_0d36b2fd5de1_28 100 59, check_0d36b2fd5de1_28 100 60, check_0d36b2fd5de1_28 100 61, check_0d36b2fd5de1_28 0 0, check_0d36b2fd5de1_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第四十条　普通住宅前期物业服务收费实行政府指导价。需要对前期物业服务收费标准进行调整的，应当遵循下列程序：
（一）物业服务企业委托会计师事务所对上一年度物业项目经营情况进行审计，审计报告在物业管理区域内显著位置公示三十日；
（二）物业服务企业将拟调整的收费标准、服务内容和服务标准在物业管理区域内显著位置公示三十日，并书面告知街道办事处（镇人民政府）、居（村）民委员会、区、江北新区物业管理行政主管部门；
（三）调价方案应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，决定结果应当在物业管理区域内显著位置公示，公示时间不得少于七日。
业主认为物业服务收费标准调整违反前款程序的，可以向街道办事处（镇人民政府）投诉。
数量下限 · 「不得少于七日」
-/
def check_0d36b2fd5de1_40 := floorMet 7
theorem rule_0d36b2fd5de1_40 (actual : Nat) : check_0d36b2fd5de1_40 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_0d36b2fd5de1_40 6, check_0d36b2fd5de1_40 7, check_0d36b2fd5de1_40 8) = (false, true, true) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第四十一条　建设单位与物业买受人签订的商品房销售合同应当约定其所交付物业的共用部位、共用设施设备的配置和建设标准。
物业服务企业承接物业前，应当与建设单位按照合同约定共同对住宅物业管理区域内的物业共用部位、共用设施设备、人防设施设备进行检查和验收，并邀请物业所在地的区、江北新区物业管理行政主管部门、街道办事处（镇人民政府）参加。建设单位应当在现场查验二十日前向物业服务企业移交下列资料：
（一）规划、竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）共用设施设备、人防设施设备、生活垃圾分类投放和收集设施的清单及安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业服务所必需的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的详细清单，并书面承诺补交的具体期限，最长不超过十日。
承接查验后，建设单位应当与物业服务企业签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。
物业承接查验协议作为前期物业服务合同的补充协议，与前期物业服务合同具有同等法律效力。
数量上限 · 「不超过十日」
-/
def check_0d36b2fd5de1_41 := ceilingMet 10
theorem rule_0d36b2fd5de1_41 (actual : Nat) : check_0d36b2fd5de1_41 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_0d36b2fd5de1_41 9, check_0d36b2fd5de1_41 10, check_0d36b2fd5de1_41 11) = (true, true, false) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第八十六条　本条例规定应当向全体业主公布、公示、公告的事项，应当在物业管理区域内显著位置公开张贴，并同时在物业管理信息平台发布。除已有规定的以外，在物业管理区域内显著位置公布、公示、公告时间不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_0d36b2fd5de1_86 := floorMet 7
theorem rule_0d36b2fd5de1_86 (actual : Nat) : check_0d36b2fd5de1_86 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_0d36b2fd5de1_86 6, check_0d36b2fd5de1_86 7, check_0d36b2fd5de1_86 8) = (false, true, true) := by decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文
第五十八条　技术转移服务机构及其工作人员提供虚假技术或者技术信息，欺骗委托人的，或者与当事人一方串通欺骗另一方当事人的，由科学技术行政部门和有关行政部门没收违法所得，并处违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_69fd8b4c0f87_58 := scaledBand 1 5
theorem rule_69fd8b4c0f87_58 (base paid : Nat) :
    check_69fd8b4c0f87_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_69fd8b4c0f87_58 101 100, check_69fd8b4c0f87_58 101 101, check_69fd8b4c0f87_58 101 505, check_69fd8b4c0f87_58 101 506, check_69fd8b4c0f87_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第二十一条　公共客运经营实行许可制度。从事公共客运经营，应当向交通运输行政主管部门申请取得公共客运经营权。
公共客运经营权包括公共汽车线路经营权和出租汽车经营权，经营权有效期限最长不超过八年。
交通运输行政主管部门应当采取招标方式确定公共客运经营权。
数量上限 · 「不超过八年」
-/
def check_ea838167428b_21 := ceilingMet 8
theorem rule_ea838167428b_21 (actual : Nat) : check_ea838167428b_21 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_ea838167428b_21 7, check_ea838167428b_21 8, check_ea838167428b_21 9) = (true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第三十二条　公共汽车经营者在经营期限内，不得转让公共汽车线路经营权**，**不得擅自变更运营方案、暂停或者终止运营。
公共汽车经营者确需变更运营方案、暂停或者终止运营的，应当提前三个月向交通运输行政主管部门提出申请。
公共汽车经营者因解散、破产等原因在线路经营权期限内需要终止运营的，交通运输行政主管部门应当在其终止运营前确定新的经营者。
提前量 · 「提前三个月」
-/
def check_ea838167428b_32 := leadDifference 3
theorem rule_ea838167428b_32 (actual : Nat) : check_ea838167428b_32 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_ea838167428b_32 2, check_ea838167428b_32 3, check_ea838167428b_32 4) = (-1, 0, 1) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第二十一条　公路两侧坡顶截水沟（公路边沟）或者坡脚护坡道外缘以外的下列范围为建筑控制区：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米。
数量下限 · 「不少于二十米」
-/
def check_62b28c224f87_21 := floorMet 20
theorem rule_62b28c224f87_21 (actual : Nat) : check_62b28c224f87_21 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_62b28c224f87_21 19, check_62b28c224f87_21 20, check_62b28c224f87_21 21) = (false, true, true) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第二十四条　公路弯道内侧、平面交叉道口以及城市出入口路段两侧建筑控制区以外的下列范围内不得修建永久性建筑物、构造物：
（一）国道不少于三十米；
（二）省道不少于二十五米；
（三）县道不少于二十米；
（四）乡道不少于十米。
前款所列范围，由交通部门按照规定设置相应的标志。
数量下限 · 「不少于三十米」
-/
def check_62b28c224f87_24 := floorMet 30
theorem rule_62b28c224f87_24 (actual : Nat) : check_62b28c224f87_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_62b28c224f87_24 29, check_62b28c224f87_24 30, check_62b28c224f87_24 31) = (false, true, true) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第二十九条　违反本条例规定，有下列第一项行为的，由交通部门责令其限期改正，并可以处以一千元以下的罚款；有第二项、第三项、第四项行为的，由交通部门责令其限期改正，并可以处以五千元以下的罚款：
（一）因管线突发性故障进行抢修，先行挖掘或者占用公路、公路用地，修剪行道树，但未按照规定补办有关手续的；
（二）本条例第十六条规定的禁止行为；
（三）毁坏、乱砍滥伐公路花草林木，或者未经批准砍伐行道树的；
（四）本条例第二十五条第一款规定的禁止行为。
罚款上限 · 「一千元以下的罚款」
-/
def check_62b28c224f87_29 := ceilingMet 100000
theorem rule_62b28c224f87_29 (actual : Nat) : check_62b28c224f87_29 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_62b28c224f87_29 99999, check_62b28c224f87_29 100000, check_62b28c224f87_29 100001) = (true, true, false) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第二十四条　市、区人民政府和江北新区管理机构向具有本市户籍并居住在本市的老年人按照下列规定提供养老服务：
（一）已参加基本医疗保险的六十周岁以上老年人享有定期免费体检；
（二）六十周岁以上老年人享有政府提供的意外伤害保险；
（三）八十周岁以上老年人享有高龄津贴；
（四）八十周岁以上老年人，每户每月享受一定时间的免费生活照料服务；
（五）属于政府养老扶助对象的老年人，半失能的每户每月享受不少于三十六小时，失智、失能的每户每月享受不少于四十八小时免费生活照料服务；
（六）国家、省和市规定的其他养老服务。
具体办法由市民政行政主管部门会同市财政行政主管部门另行制定并公布。
数量下限 · 「不少于三十六小时」
-/
def check_bec7f38206cb_24 := floorMet 36
theorem rule_bec7f38206cb_24 (actual : Nat) : check_bec7f38206cb_24 actual = true ↔ 36 - actual = 0 :=
  floor_gap 36 actual
example : (check_bec7f38206cb_24 35, check_bec7f38206cb_24 36, check_bec7f38206cb_24 37) = (false, true, true) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第三十六条　政府投资举办的养老机构床位费和护理费，由发展和改革、医疗保障行政主管部门会同民政行政主管部门按照职责依法核定；政府投资建设由社会力量运营的养老机构服务收费项目和标准，由运营方依据委托协议合理确定。
社会力量设立的养老机构服务收费项目和标准，由经营者自主确定。收费标准应当保持相对稳定，调价周期不得少于一年，并于调整前四十五日告知收住老年人及其代理人。发展和改革、民政行政主管部门应当依法合理引导、规范经营者自主定价。
养老机构收费项目和标准应当向社会公布并接受监督。
数量下限 · 「不得少于一年」
-/
def check_bec7f38206cb_36 := floorMet 1
theorem rule_bec7f38206cb_36 (actual : Nat) : check_bec7f38206cb_36 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bec7f38206cb_36 0, check_bec7f38206cb_36 1, check_bec7f38206cb_36 2) = (false, true, true) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第四十四条　市、区人民政府和江北新区管理机构应当加大对养老服务的财政投入，市、区两级用于社会福利事业的彩票公益金应当按照不低于百分之五十五的比例用于支持发展养老服务。
比例下限 · 「不低于百分之五十五」
-/
def check_bec7f38206cb_44 := fractionMin 55 100
theorem rule_bec7f38206cb_44 (total part : Nat) :
    check_bec7f38206cb_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_bec7f38206cb_44 100 54, check_bec7f38206cb_44 100 55, check_bec7f38206cb_44 100 56, check_bec7f38206cb_44 0 0, check_bec7f38206cb_44 100 101) =
    (false, true, true, false, false) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第七十三条　本条例下列用语的含义：
（一）政府养老扶助对象，包括特困老年人，最低生活保障家庭以及最低生活保障边缘家庭中的老年人，经济困难的失智、失能、半失能老年人，计划生育特殊家庭老年人，百岁老人等市人民政府规定扶助的老年人；
（二）重点独居老年人，包括最低生活保障家庭中不满八十周岁的失智、失能独居老年人，以及八十周岁以上独居老年人；
（三）家庭照护床位，是指按照养老机构的服务标准，由养老服务组织在失智、失能、半失能老年人家中设置的养老照护床位。
未满周岁 · 「不满八十周岁」
-/
def check_bec7f38206cb_73 := younger 80
theorem rule_bec7f38206cb_73 (actual : Nat) : check_bec7f38206cb_73 actual = true ↔ 0 < 80 - actual :=
  younger_gap 80 actual
example : (check_bec7f38206cb_73 79, check_bec7f38206cb_73 80, check_bec7f38206cb_73 81) = (true, false, false) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第十八条　农村公路养护作业应当采取相应的安全防护措施，设置明显的作业标志，保障养护作业路段通行安全。
农村公路因大修、改建需要全封闭施工的，经批准后施工单位应当提前十五日发布公告，并在主要绕行路口设置标志。
提前量 · 「提前十五日」
-/
def check_a7603b28a18e_18 := leadDifference 15
theorem rule_a7603b28a18e_18 (actual : Nat) : check_a7603b28a18e_18 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_a7603b28a18e_18 14, check_a7603b28a18e_18 15, check_a7603b28a18e_18 16) = (-1, 0, 1) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第二十四条　农村公路建筑控制区从农村公路两侧边沟（没有边沟的，从公路坡脚线）外缘起，县道不少于十米，乡道不少于五米，村道不少于三米。
农村公路建筑控制区由县（区）人民政府按照前款规定范围划定并公告。
数量下限 · 「不少于十米」
-/
def check_a7603b28a18e_24 := floorMet 10
theorem rule_a7603b28a18e_24 (actual : Nat) : check_a7603b28a18e_24 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a7603b28a18e_24 9, check_a7603b28a18e_24 10, check_a7603b28a18e_24 11) = (false, true, true) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第二十七条　农村公路以及公路用地范围内禁止下列行为：
（一）在农村公路桥梁桥孔内堆放易燃易爆物品、明火作业、搭建各类设施；
（二）倾倒渣土、垃圾，焚烧物品；
（三）摆摊设点、堆放物品、打谷晒场；
（四）其他危及农村公路安全或者影响道路畅通的行为。
县道、乡道公路用地为公路两侧边沟（没有边沟的，从公路坡脚线）外缘起四米范围内的土地。
村道公路用地为公路两侧边沟（没有边沟的，从公路坡脚线）外缘起不少于一米的土地，具体范围由县（区）人民政府确定。
数量下限 · 「不少于一米」
-/
def check_a7603b28a18e_27 := floorMet 1
theorem rule_a7603b28a18e_27 (actual : Nat) : check_a7603b28a18e_27 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a7603b28a18e_27 0, check_a7603b28a18e_27 1, check_a7603b28a18e_27 2) = (false, true, true) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第二十六条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_6e31a4b6b7a9_26 := floorMet 30
theorem rule_6e31a4b6b7a9_26 (actual : Nat) : check_6e31a4b6b7a9_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e31a4b6b7a9_26 29, check_6e31a4b6b7a9_26 30, check_6e31a4b6b7a9_26 31) = (false, true, true) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第三十五条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6e31a4b6b7a9_35 := moreThanHalf
theorem rule_6e31a4b6b7a9_35 (total yes : Nat) :
    check_6e31a4b6b7a9_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e31a4b6b7a9_35 6 3, check_6e31a4b6b7a9_35 6 4, check_6e31a4b6b7a9_35 5 3, check_6e31a4b6b7a9_35 5 6, check_6e31a4b6b7a9_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第五十一条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其起草、修改的说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法制工作委员会应当将法规草案及有关资料报送省人民代表大会常务委员会，发送相关领域的市人民代表大会代表、区人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等征求意见。
法制工作委员会将收集的各方面意见整理后，送法制委员会和有关专门委员会或者常务委员会有关工作机构，并根据需要印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_6e31a4b6b7a9_51 := floorMet 30
theorem rule_6e31a4b6b7a9_51 (actual : Nat) : check_6e31a4b6b7a9_51 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e31a4b6b7a9_51 29, check_6e31a4b6b7a9_51 30, check_6e31a4b6b7a9_51 31) = (false, true, true) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第五十五条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6e31a4b6b7a9_55 := moreThanHalf
theorem rule_6e31a4b6b7a9_55 (total yes : Nat) :
    check_6e31a4b6b7a9_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e31a4b6b7a9_55 6 3, check_6e31a4b6b7a9_55 6 4, check_6e31a4b6b7a9_55 5 3, check_6e31a4b6b7a9_55 5 6, check_6e31a4b6b7a9_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第七十条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关、批准日期。经过修改的法规，应当依次载明修改机关、修改日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_6e31a4b6b7a9_70 := floorMet 30
theorem rule_6e31a4b6b7a9_70 (actual : Nat) : check_6e31a4b6b7a9_70 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e31a4b6b7a9_70 29, check_6e31a4b6b7a9_70 30, check_6e31a4b6b7a9_70 31) = (false, true, true) := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文
第三十五条　违反本条例规定，饲养者拒绝对饲养的动物实施强制免疫注射的，由动物卫生监督机构责令改正，给予警告；仍不注射的，由动物卫生监督机构实施处理，所需处理费用由违法行为人承担，并可处以一千元以下罚款。
拒绝强制免疫造成动物疫情，给他人人身、财产造成损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一千元以下罚款」
-/
def check_7d869faea8dd_35 := ceilingMet 100000
theorem rule_7d869faea8dd_35 (actual : Nat) : check_7d869faea8dd_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7d869faea8dd_35 99999, check_7d869faea8dd_35 100000, check_7d869faea8dd_35 100001) = (true, true, false) := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文
第三十六条　违反本条例规定，销售、收购依法应当加施标识而没有标识的动物的，由兽医主管部门或者工商行政管理部门责令改正，可处以两千元以下罚款。
罚款上限 · 「两千元以下罚款」
-/
def check_7d869faea8dd_36 := ceilingMet 200000
theorem rule_7d869faea8dd_36 (actual : Nat) : check_7d869faea8dd_36 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_7d869faea8dd_36 199999, check_7d869faea8dd_36 200000, check_7d869faea8dd_36 200001) = (true, true, false) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第五十条　国土空间规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者网络平台等方式征求专家和公众意见，公告时间不得少于三十日。法律、法规规定不得公开的内容除外。编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
经批准的国土空间规划，组织编制机关应当依法向社会公布，方便公众查询。
规划和自然资源行政主管部门在办理建设项目规划许可前，应当对用途、位置、形体、性质敏感和可能对相邻权益造成影响的建设项目，依法进行公示，必要时可以采取听证会、座谈会等方式，听取利害关系人意见。
建设单位或者个人应当在施工现场醒目位置设置公示牌，标明建设项目基本情况和建设工程规划许可情况，接受公众监督。法律、法规规定不得公开的内容除外。
数量下限 · 「不得少于三十日」
-/
def check_569a40208a01_50 := floorMet 30
theorem rule_569a40208a01_50 (actual : Nat) : check_569a40208a01_50 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_569a40208a01_50 29, check_569a40208a01_50 30, check_569a40208a01_50 31) = (false, true, true) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第六十二条　国土空间规划编制单位有下列行为之一的，由规划和自然资源行政主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）超越资质等级许可的范围承揽国土空间规划编制工作的；
（二）违反国家有关标准编制国土空间规划的。
未依法取得资质证书承揽国土空间规划编制工作的，由规划和自然资源行政主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_569a40208a01_62 := scaledBand 1 2
theorem rule_569a40208a01_62 (base paid : Nat) :
    check_569a40208a01_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_569a40208a01_62 101 100, check_569a40208a01_62 101 101, check_569a40208a01_62 101 202, check_569a40208a01_62 101 203, check_569a40208a01_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文
第三十二条　单位和组织为申请人申请最低生活保障待遇出具虚假证明的，对直接负责的主管人员和其他直接责任人员，应当依法追究责任；民政部门可以对单位和组织处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_70a9780dd790_32 := ceilingMet 100000
theorem rule_70a9780dd790_32 (actual : Nat) : check_70a9780dd790_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_70a9780dd790_32 99999, check_70a9780dd790_32 100000, check_70a9780dd790_32 100001) = (true, true, false) := by decide

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文
第三十三条　违反本条例第二十三条第二款、第二十五条规定的，由民政部门给予批评教育或者警告，停发或者追回其冒领的最低生活保障金；情节严重的，处以冒领金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_70a9780dd790_33 := scaledBand 1 3
theorem rule_70a9780dd790_33 (base paid : Nat) :
    check_70a9780dd790_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_70a9780dd790_33 101 100, check_70a9780dd790_33 101 101, check_70a9780dd790_33 101 303, check_70a9780dd790_33 101 304, check_70a9780dd790_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第十条　城市治理委员会由市人民政府及其城市管理相关部门负责人，专家、市民代表、社会组织等公众委员共同组成，其中公众委员的比例不低于百分之五十。城市治理委员会主任由市长担任。
城市治理委员会会议每季度召开一次，特殊情况可以临时或者延期召开。
公众委员应当通过公开公正的方式产生。具体产生办法以及城市治理委员会的议事规则，由市人民政府另行规定，并报市人民代表大会常务委员会备案。
比例下限 · 「不低于百分之五十」
-/
def check_d8a6dd6de064_10 := fractionMin 50 100
theorem rule_d8a6dd6de064_10 (total part : Nat) :
    check_d8a6dd6de064_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_d8a6dd6de064_10 100 49, check_d8a6dd6de064_10 100 50, check_d8a6dd6de064_10 100 51, check_d8a6dd6de064_10 0 0, check_d8a6dd6de064_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第十一条　建设工程项目应当安排附属绿化用地，其绿地率应当符合下列规定:
（一）城市新建居住区不得低于百分之三十；
（二）改建的居住区不得低于百分之二十五；改建前比率超过百分之二十五的，改建时不得低于原有标准；
（三）学校、医院、休（疗）养院（所）、机关、团体、公共文化等单位，不得低于百分之三十五；
（四）公园不得低于百分之七十；
（五）主干道不得低于百分之二十，次干道不得低于百分之十五；
（六）工业企业、交通枢纽、仓储、商业中心等不得低于百分之二十；
（七）经环境保护部门认定的产生有害气体及有污染排放的企业不得低于百分之三十，并根据国家标准设立防护林带；
（八）其他工程建设项目或者单位附属绿地不得低于百分之三十。
属于旧城改造的，前款规定的比率可以降低百分之五。
在历史文化街区、历史风貌区和历史街巷内进行建设活动，不得减少原有的绿地面积。
比例下限 · 「不得低于百分之二十五」
-/
def check_6b6011b9f5ed_11 := fractionMin 25 100
theorem rule_6b6011b9f5ed_11 (total part : Nat) :
    check_6b6011b9f5ed_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_6b6011b9f5ed_11 100 24, check_6b6011b9f5ed_11 100 25, check_6b6011b9f5ed_11 100 26, check_6b6011b9f5ed_11 0 0, check_6b6011b9f5ed_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十三条　违反本条例规定，建设单位经批准占用城市绿地，具备补建同等面积绿地条件但未补建的，由绿化行政主管部门责令限期改正；逾期不改正的，按照同等面积处以所在区域当年基准地价的一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_6b6011b9f5ed_53 := scaledBand 1 2
theorem rule_6b6011b9f5ed_53 (base paid : Nat) :
    check_6b6011b9f5ed_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_6b6011b9f5ed_53 101 100, check_6b6011b9f5ed_53 101 101, check_6b6011b9f5ed_53 101 202, check_6b6011b9f5ed_53 101 203, check_6b6011b9f5ed_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第五十五条　违反本条例规定，砍伐、擅自移植以及其他行为导致古树名木损坏或者死亡的，由绿化行政主管部门责令停止侵害，按照规定的标准赔偿，并处以损失费一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_6b6011b9f5ed_55 := scaledBand 1 5
theorem rule_6b6011b9f5ed_55 (base paid : Nat) :
    check_6b6011b9f5ed_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6b6011b9f5ed_55 101 100, check_6b6011b9f5ed_55 101 101, check_6b6011b9f5ed_55 101 505, check_6b6011b9f5ed_55 101 506, check_6b6011b9f5ed_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第三十二条　违反本条例第二十三条第一款第（一）项、第（二）项、第（三）项、第二十四条规定的，处以五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_bb4c8abab332_32 := ceilingMet 50000
theorem rule_bb4c8abab332_32 (actual : Nat) : check_bb4c8abab332_32 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_bb4c8abab332_32 49999, check_bb4c8abab332_32 50000, check_bb4c8abab332_32 50001) = (true, true, false) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第四十一条　新建房屋白蚁预防包治期限不低于十五年，自预防工程交付使用之日起计算；已使用房屋白蚁灭治包治期限为二年。合同另有约定的，从其约定，但不得低于前述包治期限。在包治期限内发生白蚁危害的，应当免费灭治。
建设单位在进行房屋销（预）售时，应当向买受人出具房屋白蚁预防的证明文件，提供的住宅质量保证书中应当包括白蚁预防质量保证的内容。
数量下限 · 「不低于十五年」
-/
def check_6d2f56e34b06_41 := floorMet 15
theorem rule_6d2f56e34b06_41 (actual : Nat) : check_6d2f56e34b06_41 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_6d2f56e34b06_41 14, check_6d2f56e34b06_41 15, check_6d2f56e34b06_41 16) = (false, true, true) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第四十三条　建筑幕墙工程保修期不低于三年。建筑幕墙保修期内，建设单位依法承担保修责任。
建筑幕墙所有权人承担幕墙的安全维护责任。建筑物为多人共有的，所有权人均为建筑幕墙安全维护人。建筑幕墙的日常维护、检修可以委托物业服务企业或者其他专门从事建筑幕墙维护的单位进行。
数量下限 · 「不低于三年」
-/
def check_6d2f56e34b06_43 := floorMet 3
theorem rule_6d2f56e34b06_43 (actual : Nat) : check_6d2f56e34b06_43 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_6d2f56e34b06_43 2, check_6d2f56e34b06_43 3, check_6d2f56e34b06_43 4) = (false, true, true) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第四十五条　本市将排水管理检查事项纳入随机抽查事项清单，将排水管理检查对象和执法检查人员纳入检查对象名录库和执法检查人员名录库，明确抽查的相关内容，随机抽查处理结果向社会公开。在一年内对同一检查对象的抽查一般不超过二次，对投诉举报多、列入经营异常名录、有失信行为、有严重违法违规记录等情况的检查对象，应当增加抽查频次。
数量上限 · 「不超过二次」
-/
def check_6c0d80ebec7c_45 := ceilingMet 2
theorem rule_6c0d80ebec7c_45 (actual : Nat) : check_6c0d80ebec7c_45 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6c0d80ebec7c_45 1, check_6c0d80ebec7c_45 2, check_6c0d80ebec7c_45 3) = (true, true, false) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文
第二十条　本市建立责任督学挂牌督导制度。教育督导机构根据区域内中小学校和幼儿园的布局、规模划定责任区，为责任区内每所中小学校和幼儿园配备不少于二名督学作为责任督学进行经常性督导。
责任督学的姓名、照片、联系方式和督导事项，应当在校门显著位置予以公布。
数量下限 · 「不少于二名」
-/
def check_b2eec7f81bf0_20 := floorMet 2
theorem rule_b2eec7f81bf0_20 (actual : Nat) : check_b2eec7f81bf0_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b2eec7f81bf0_20 1, check_b2eec7f81bf0_20 2, check_b2eec7f81bf0_20 3) = (false, true, true) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文
第二十一条　教育督导机构对本级人民政府的有关部门、下级人民政府及其有关部门每五年至少实施一次综合督导或者专项督导。
教育督导机构对所辖学校每三至五年实施一次综合督导，并根据年度工作计划开展专项督导。
责任督学对其挂牌督导的学校实施经常性督导，每月不少于一次。
对办学不规范、受到举报并查证属实的学校，应当增加专项督导或者经常性督导的次数。
数量下限 · 「不少于一次」
-/
def check_b2eec7f81bf0_21 := floorMet 1
theorem rule_b2eec7f81bf0_21 (actual : Nat) : check_b2eec7f81bf0_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b2eec7f81bf0_21 0, check_b2eec7f81bf0_21 1, check_b2eec7f81bf0_21 2) = (false, true, true) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第三十五条　高风险旅游项目经营者提供的服务、产品和设施应当符合国家强制性标准。高风险旅游项目的设施设备，应当按照国家有关安全标准和规定的程序认定后方可投入使用。
高风险旅游项目经营者应当配备专业救援人员，并在客运索道、大型游乐设施等安装、使用视频监控设备，实时监控人员和设备安全。采集的视频图像信息保存期限不得少于九十日。
数量下限 · 「不得少于九十日」
-/
def check_f4392cc579cb_35 := floorMet 90
theorem rule_f4392cc579cb_35 (actual : Nat) : check_f4392cc579cb_35 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_f4392cc579cb_35 89, check_f4392cc579cb_35 90, check_f4392cc579cb_35 91) = (false, true, true) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第二条　本市行政区域内未满十八周岁公民的保护，适用本条例。
未满周岁 · 「未满十八周岁」
-/
def check_5e2eff7eb2ce_2 := younger 18
theorem rule_5e2eff7eb2ce_2 (actual : Nat) : check_5e2eff7eb2ce_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_5e2eff7eb2ce_2 17, check_5e2eff7eb2ce_2 18, check_5e2eff7eb2ce_2 19) = (true, false, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第二十条　父母或者其他监护人不得以下列方式对待被监护的未成年人：
（一）以暴力等方式侵害未成年人身体；
（二）以饥饿、侮辱性语言等虐待方式惩罚未成年人，使其身心发育受到不利影响；
（三）让未满六周岁或者基于生理原因需要特别照顾的未成年人单独留在家中、车内及其他可能造成危害的场所，以及将其交由无民事行为能力、限制民事行为能力或者患有法定传染性疾病的人员代为照顾；
（四）组织、胁迫、诱骗、利用未成年人流浪乞讨，以及以伤害未成年人身心健康的方式获取利益；
（五）法律、法规规定的其他侵害被监护未成年人合法权益的行为。
未满周岁 · 「未满六周岁」
-/
def check_5e2eff7eb2ce_20 := younger 6
theorem rule_5e2eff7eb2ce_20 (actual : Nat) : check_5e2eff7eb2ce_20 actual = true ↔ 0 < 6 - actual :=
  younger_gap 6 actual
example : (check_5e2eff7eb2ce_20 5, check_5e2eff7eb2ce_20 6, check_5e2eff7eb2ce_20 7) = (true, false, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第二十四条　父母或者其他监护人以及其他成年人携带未满十二周岁未成年人乘车的，应当安排其在后排座位就坐；携带未满四周岁的未成年人乘坐家庭用车的，应当配备并正确使用儿童安全座椅。
未满周岁 · 「未满十二周岁」
-/
def check_5e2eff7eb2ce_24 := younger 12
theorem rule_5e2eff7eb2ce_24 (actual : Nat) : check_5e2eff7eb2ce_24 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_5e2eff7eb2ce_24 11, check_5e2eff7eb2ce_24 12, check_5e2eff7eb2ce_24 13) = (true, false, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第五十五条　任何单位和个人发现未满十六周岁的留守未成年人单独居住的，或者受托监护人因年老等原因疏于监护导致未成年人生活无着的，应当报告公安机关或者综合服务平台。
综合服务平台接到报告后应当立即通知公安机关。
未满周岁 · 「未满十六周岁」
-/
def check_5e2eff7eb2ce_55 := younger 16
theorem rule_5e2eff7eb2ce_55 (actual : Nat) : check_5e2eff7eb2ce_55 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_5e2eff7eb2ce_55 15, check_5e2eff7eb2ce_55 16, check_5e2eff7eb2ce_55 17) = (true, false, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第五十七条　单独居住的未满十六周岁留守未成年人的父母拒绝履行监护义务六个月以上，导致未成年人生活无着的，未成年人的其他监护人、具有民事行为能力的亲属、共青团、妇联、关工委、未成年人住所地的社区居（村）民委员会、未成年人父母所在单位、学校等可以向人民法院申请撤销其监护人资格。
在上述单位和个人都没有提出申请的情况下，民政行政主管部门应当履行政府救助责任，向人民法院提出申请。
未满周岁 · 「未满十六周岁」
-/
def check_5e2eff7eb2ce_57 := younger 16
theorem rule_5e2eff7eb2ce_57 (actual : Nat) : check_5e2eff7eb2ce_57 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_5e2eff7eb2ce_57 15, check_5e2eff7eb2ce_57 16, check_5e2eff7eb2ce_57 17) = (true, false, false) := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文
第十五条　市、区人民政府和江北新区管理机构应当完善未成年残疾人康复救助制度，除基本医疗保险支付外，对不满十八周岁符合条件的残疾人的基本康复费用，按照有关规定给予补助。
严重精神障碍患者的医疗费用，通过基本医疗保险、大病保险和医疗救助支付后的不足部分，由财政保障。
未满周岁 · 「不满十八周岁」
-/
def check_b6dd69a2af10_15 := younger 18
theorem rule_b6dd69a2af10_15 (actual : Nat) : check_b6dd69a2af10_15 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_b6dd69a2af10_15 17, check_b6dd69a2af10_15 18, check_b6dd69a2af10_15 19) = (true, false, false) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第三十九条　负有生态环境保护监督管理职责的部门有权依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查，被检查者应当如实反映情况，提供必要的资料。实施现场检查的部门及其工作人员应当为被检查者保守商业秘密、个人隐私和个人信息。
生态环境主管部门进行水环境行政执法时，执法人员不得少于两人，并可以根据工作需要依法采取下列措施：
（一）进入有关场所检查、勘查、录音、拍照、录像、取样或者监测；
（二）要求当事人和有关人员对相关事项作出说明；
（三）查阅、复制生产记录、排污记录、监测报告和其他有关资料；
（四）对有关设施、设备和物品予以登记保存；
（五）依法采取的其他措施。
检查发现企业事业单位和其他生产经营者有违法排污行为的，生态环境主管部门应当下达限期改正决定，企业事业单位和其他生产经营者应当在期限内改正，并报告改正情况。
数量下限 · 「不得少于两人」
-/
def check_ef787242ea2c_39 := floorMet 2
theorem rule_ef787242ea2c_39 (actual : Nat) : check_ef787242ea2c_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ef787242ea2c_39 1, check_ef787242ea2c_39 2, check_ef787242ea2c_39 3) = (false, true, true) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第四十二条　违反本条例规定，致使林木受到毁坏的，依法赔偿损失，由林业行政主管部门责令停止违法行为，补种毁坏林木数量一倍以上三倍以下的林木，可以处毁坏林木价值一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_4e05b612cca1_42 := scaledBand 1 5
theorem rule_4e05b612cca1_42 (base paid : Nat) :
    check_4e05b612cca1_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4e05b612cca1_42 101 100, check_4e05b612cca1_42 101 101, check_4e05b612cca1_42 101 505, check_4e05b612cca1_42 101 506, check_4e05b612cca1_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文
第三十六条　违反本条例第十三条第一项规定，非法捕、杀国家和省重点保护的水生野生动物的，由渔业行政主管部门没收实物和违法所得，并处相当于实物价值二倍以上十倍以下的罚款。
违反本条例第十三条第五项规定，在禁渔区、禁渔期销售非法捕捞的渔获物的，由渔业、市场监管等行政主管部门按照职责分工依法查处。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_1e05d82c6c55_36 := scaledBand 2 10
theorem rule_1e05d82c6c55_36 (base paid : Nat) :
    check_1e05d82c6c55_36 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_1e05d82c6c55_36 101 201, check_1e05d82c6c55_36 101 202, check_1e05d82c6c55_36 101 1010, check_1e05d82c6c55_36 101 1011, check_1e05d82c6c55_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第二十二条　建设项目确需临时占用湿地，或者因抢险救灾、防洪等紧急情形需要临时占用湿地的，依照有关法律法规规定执行。
经有关部门批准临时占用湿地的，不得修建永久性建筑物、构筑物。临时占用湿地的期限一般不得超过二年。临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
审批部门应当对临时占用湿地的用地单位或者个人恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_917950f65257_22 := ceilingMet 2
theorem rule_917950f65257_22 (actual : Nat) : check_917950f65257_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_917950f65257_22 1, check_917950f65257_22 2, check_917950f65257_22 3) = (true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第十三条　经批准的燃气工程建设，应当提前四十八小时公告作业时间和影响区域，任何单位和个人不得违法阻挠。
经批准的居民住宅区燃气管道工程，相关住户不得违法阻挠管道通过。工程结束后，建设单位应当及时对建筑物的损坏部分进行修复，达到原建筑物的质量要求。
提前量 · 「提前四十八小时」
-/
def check_13a148e8e314_13 := leadDifference 48
theorem rule_13a148e8e314_13 (actual : Nat) : check_13a148e8e314_13 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_13a148e8e314_13 47, check_13a148e8e314_13 48, check_13a148e8e314_13 49) = (-1, 0, 1) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第十五条　管道燃气经营者应当遵守下列规定：
（一）按照燃气发展规划和用户需求，制定中长期发展计划，每年向燃气主管部门报告发展计划和实施情况；
（二）公布管道燃气报装、改装条件，不得拒绝燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请；
（三）不得拒绝向经验收合格的燃气管道设施供气；
（四）因施工、检修等原因确需暂停供气的，应当将停气起止时间和影响范围提前四十八小时通知燃气用户并公告，停气时间一般不得超过二十四小时。恢复供气前应当通知用户，但不得在二十二时至次日六时之间向居民用户恢复供气；
（五）在燃气管道和其他重要燃气设施上设置明显的安全警示标志，并定期巡查、维护、更新，发现安全隐患及时处置；
（六）建立燃气管网地理信息系统，向燃气主管部门报送燃气管网设施现状图；
（七）按照规定定期对燃气管网进行安全评估，及时对存在安全隐患的管网进行更新改造；
（八）法律、法规的其他规定。
数量上限 · 「不得超过二十四小时」
-/
def check_13a148e8e314_15 := ceilingMet 24
theorem rule_13a148e8e314_15 (actual : Nat) : check_13a148e8e314_15 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_13a148e8e314_15 23, check_13a148e8e314_15 24, check_13a148e8e314_15 25) = (true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第四十七条　违反本条例第二十二条第一款第六项、第七项、第八项规定，燃气用户有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）在同一室内同时使用两种以上燃气气源的；
（二）安装、使用不符合气源或者安全要求的燃气燃烧器具的；
（三）使用未取得燃气经营许可证的单位或者个人提供的燃气的。
罚款上限 · 「十万元以下罚款」
-/
def check_13a148e8e314_47 := ceilingMet 10000000
theorem rule_13a148e8e314_47 (actual : Nat) : check_13a148e8e314_47 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_13a148e8e314_47 9999999, check_13a148e8e314_47 10000000, check_13a148e8e314_47 10000001) = (true, true, false) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第三十七条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备相应的收集、运输设备以及作业人员；
（二）作业车辆车身和车内存放容器的主色调与收运的生活垃圾类型颜色标识相一致，并保持功能完好、外观整洁；
（三）按照确定的生活垃圾收集、运输作业时间和运输路线，将生活垃圾分类收集、分类密闭运输至规定的转运站或者处置场所，不得混装混运或者随意倾倒、丢弃、遗撒、堆放，并避免噪音扰民；
（四）需要经过转运站转运的生活垃圾，在转运站密闭分类存放，存放时间不得超过二十四小时；
（五）收集、运输生活垃圾后，清扫作业场地；
（六）设置车载在线监测系统，并保持正常运行；
（七）建立台账，记录生活垃圾来源、种类、数量、去向、分类质量等信息，并实时上传至生活垃圾管理信息系统；
（八）制定生活垃圾收集运输应急方案，报区、江北新区城市管理行政主管部门备案；
（九）法律、法规规定的其他要求。
数量上限 · 「不得超过二十四小时」
-/
def check_ed9d801dc2e4_37 := ceilingMet 24
theorem rule_ed9d801dc2e4_37 (actual : Nat) : check_ed9d801dc2e4_37 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_ed9d801dc2e4_37 23, check_ed9d801dc2e4_37 24, check_ed9d801dc2e4_37 25) = (true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第三十五条　电梯维护保养单位对其维护保养电梯的安全性能负责，按照维护保养规定和合同约定对电梯进行维护保养，并履行下列电梯安全义务：
建立二十四小时值班制度，设立值班电话并保持畅通；
每六个月至少对电梯进行一次自行检查，向使用单位出具检查报告，消防员电梯的功能验证纳入自行检查范围；
在维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
对施工作业人员进行安全教育和培训并建立档案，保存期限不得少于两年；
发现事故隐患及时告知使用单位；
建立维护保养、自行检查和故障处置档案，保存期限不得少于四年；
不得使用质量不合格的电梯零部件；
不得设置技术障碍影响电梯正常运行；
不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包；
法律、法规和安全技术规范规定的其他义务。
数量下限 · 「不得少于两年」
-/
def check_f55a0c3ff2b0_35 := floorMet 2
theorem rule_f55a0c3ff2b0_35 (actual : Nat) : check_f55a0c3ff2b0_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f55a0c3ff2b0_35 1, check_f55a0c3ff2b0_35 2, check_f55a0c3ff2b0_35 3) = (false, true, true) := by decide

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文
第十九条　市、区人民政府和江北新区管理机构应当完善知识产权转化激励政策，支持高等学校、科研机构、医疗卫生机构等按照国家有关规定，探索赋予科技人员职务科技成果所有权或者长期使用权。
鼓励企业事业单位建立并完善知识产权转化的分类评价机制，按照有关规定参与知识产权归属和权益分配制度改革，依法对职务科技成果完成人和为科技成果转化作出重要贡献的人员给予奖励和报酬。
高等学校、科研机构等单位可以将利用财政性资金或者接受企业、其他组织委托项目形成的职务科技成果所有权，通过签订成果权属共享协议的方式赋予成果完成人（团队）。单位与成果完成人（团队）为共同所有权人的，原则上成果完成人（团队）的所有权比例应当大于单位的比例。鼓励单位将所持成果份额全部转让给成果完成人（团队）。
高等学校、科研机构等单位可以按照国家有关规定采取普通许可、独占许可、排他许可等方式，赋予成果完成人（团队）不低于十年的职务科技成果长期使用权。
数量下限 · 「不低于十年」
-/
def check_719bc0378481_19 := floorMet 10
theorem rule_719bc0378481_19 (actual : Nat) : check_719bc0378481_19 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_719bc0378481_19 9, check_719bc0378481_19 10, check_719bc0378481_19 11) = (false, true, true) := by decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文
第二十八条　政府投资建设的科技馆、青少年科技活动中心等科普场馆，应当常年向公众开放，每周不少于五天，每天不少于八小时；对未成年人、老年人、残疾人、现役军人按照有关规定予以免费或者优惠；全国科技活动周、全国科普日和市科普宣传周期间，应当免费向公众开放，并适当延长开放时间。
数量下限 · 「不少于五天」
-/
def check_f49981c16bb1_28 := floorMet 5
theorem rule_f49981c16bb1_28 (actual : Nat) : check_f49981c16bb1_28 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f49981c16bb1_28 4, check_f49981c16bb1_28 5, check_f49981c16bb1_28 6) = (false, true, true) := by decide

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文
第十八条　市、区人民政府和江北新区管理机构应当完善科技成果转化激励政策，鼓励企业事业单位建立并完善科技成果转化的考核机制和奖励机制。
利用财政性资金设立的科学技术研究开发机构、高等学校等，按照有关规定转化职务科技成果获得的收益用于奖励研发团队和为科技成果转化做出重要贡献的人员的比例不低于百分之八十。
科技成果完成单位对完成、转化该项科技成果做出重要贡献人员给予的现金奖励，计入所在单位绩效工资总量，不受核定的绩效工资总量限制，不计入人力资源和社会保障、财政行政主管部门核定单位绩效工资总量的基数，不计入社会保险缴费基数，并按照规定享受税收优惠政策。
比例下限 · 「不低于百分之八十」
-/
def check_3287e27298cb_18 := fractionMin 80 100
theorem rule_3287e27298cb_18 (total part : Nat) :
    check_3287e27298cb_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_3287e27298cb_18 100 79, check_3287e27298cb_18 100 80, check_3287e27298cb_18 100 81, check_3287e27298cb_18 0 0, check_3287e27298cb_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第二十七条　在航道保护范围内，除必要的水利设施和航道建设、养护设施外，禁止新建永久性建筑物。
确需占用通航水域、驳岸、护坡、航道工程建设用地修建临时建筑物的，应当经航道管理机构批准，明确其通航标准和技术规范、使用期限、恢复保证措施以及相应的责任。涉及其他部门的，应当依法办理相关手续。临时建筑物的期限不得超过两年。期限届满的，建设单位应当及时拆除。
数量上限 · 「不得超过两年」
-/
def check_24d951f38b16_27 := ceilingMet 2
theorem rule_24d951f38b16_27 (actual : Nat) : check_24d951f38b16_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_24d951f38b16_27 1, check_24d951f38b16_27 2, check_24d951f38b16_27 3) = (true, true, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第三十四条　道路养护单位进行日常道路维修、养护等作业的，应当错开交通高峰时段，并遵守下列规定：
（一）作业车辆开启黄色标志灯或者危险报警闪光灯；
（二）在车行道停车作业时，应当划出作业区并设置围挡，在距来车方向白天不少于三十米、夜间不少于五十米的地点设置反光的警示标志；
（三）作业人员按照规定穿着反光服饰或者佩戴发光器具。
道路养护单位执行特殊或者紧急维修、养护作业的，按照国家、省有关规定执行。
数量下限 · 「不少于三十米」
-/
def check_e3b6f3942ad4_34 := floorMet 30
theorem rule_e3b6f3942ad4_34 (actual : Nat) : check_e3b6f3942ad4_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e3b6f3942ad4_34 29, check_e3b6f3942ad4_34 30, check_e3b6f3942ad4_34 31) = (false, true, true) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文
第三十三条　违反本条例规定，买卖捐献的遗体的，由市卫生计生行政主管部门没收违法所得，并处交易额八倍以上十倍以下罚款；对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
买卖捐献的器官的，按照国务院《人体器官移植条例》规定给予处罚。
倍数罚款 · 「八倍以上十倍以下罚款」
-/
def check_54df3155a453_33 := scaledBand 8 10
theorem rule_54df3155a453_33 (base paid : Nat) :
    check_54df3155a453_33 base paid = true ↔ 0 < base ∧ 8 * base ≤ paid ∧
      paid - 8 * base ≤ 2 * base :=
  scaled_offset 8 10 base paid (by decide)
example : (check_54df3155a453_33 101 807, check_54df3155a453_33 101 808, check_54df3155a453_33 101 1010, check_54df3155a453_33 101 1011, check_54df3155a453_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第十五条　邮政企业提供邮政普遍服务的营业场所服务设施应当符合国家和省有关规定。
邮政营业网点调整营业时间的，应当提前七日在营业场所公示或者以其他方式发布公告。
提前量 · 「提前七日」
-/
def check_263f170233a2_15 := leadDifference 7
theorem rule_263f170233a2_15 (actual : Nat) : check_263f170233a2_15 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_263f170233a2_15 6, check_263f170233a2_15 7, check_263f170233a2_15 8) = (-1, 0, 1) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第二十九条　经营快递业务的企业暂停经营快递业务的，应当提前七日书面报告市邮政管理部门。对尚未投递的快件，应当按照服务承诺妥善处理。
经营快递业务的企业停止经营快递业务的，应当提前十日书面报告市邮政管理部门，依法交回快递经营许可证，妥善处理尚未投递的快件。
暂停或者停止经营快递业务的，经营快递业务的企业应当通过企业营业场所、企业网站、新闻媒体等途径提前向社会公告，市邮政管理部门应当公布暂停或者停止营业的相关信息。
提前量 · 「提前七日」
-/
def check_263f170233a2_29 := leadDifference 7
theorem rule_263f170233a2_29 (actual : Nat) : check_263f170233a2_29 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_263f170233a2_29 6, check_263f170233a2_29 7, check_263f170233a2_29 8) = (-1, 0, 1) := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文
第二十七条　违反本条例规定，有下列行为之一的，由市、区水行政主管部门责令其停止违法行为，采取补救措施，可以并处罚款：
（一）违反第十三条、第十四条第（一）项、第（二）项、第（三）项、第二十一条、第二十二条规定的，处以五万元以下罚款；
（二）违反第十四条第（四）项、第十五条规定的，处以一万元以下罚款；
（三）违反第十四条第（五）项、第二十四条第二款规定的，处以三千元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_4a06e3ccb353_27 := ceilingMet 5000000
theorem rule_4a06e3ccb353_27 (actual : Nat) : check_4a06e3ccb353_27 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_4a06e3ccb353_27 4999999, check_4a06e3ccb353_27 5000000, check_4a06e3ccb353_27 5000001) = (true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十一条　违反本条例第十四条第三款规定，急救网络医院对急救站（点）采取个人承包或者变相承包形式运营的，由卫生健康行政主管部门责令改正，没收违法所得，并处违法所得二倍以上十倍以下罚款，违法所得不足一万元的，按一万元计算；对直接负责的主管人员和其他直接责任人员依法给予处分。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_fffddb5d76b9_41 := scaledBand 2 10
theorem rule_fffddb5d76b9_41 (base paid : Nat) :
    check_fffddb5d76b9_41 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_fffddb5d76b9_41 101 201, check_fffddb5d76b9_41 101 202, check_fffddb5d76b9_41 101 1010, check_fffddb5d76b9_41 101 1011, check_fffddb5d76b9_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文
第十八条　台湾同胞投资者从其投资企业取得的利润，直接再投资于该企业增加注册资本，或者作为资本投资举办其他企业，经营期不少于5年的，经有权税务部门批准，退还其再投资部分已缴纳企业所得税的40％税款；再投资举办、扩建先进技术企业和产品出口企业的，全部退还其再投资部分已缴纳企业所得税的税款；再投资不满5年撤出的，应当缴回已退还的企业所得税税款。
数量下限 · 「不少于5年」
-/
def check_d2c817345546_18 := floorMet 5
theorem rule_d2c817345546_18 (actual : Nat) : check_d2c817345546_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d2c817345546_18 4, check_d2c817345546_18 5, check_d2c817345546_18 6) = (false, true, true) := by decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文
第十九条　台湾同胞投资企业和台湾同胞投资者设立的从事生产、经营的机构或者场所发生年度亏损，可以用下一纳税年度的所得弥补，下一纳税年度的所得不足弥补的，可以逐年延续弥补，但最长不得超过5年。
数量上限 · 「最长不得超过5年」
-/
def check_d2c817345546_19 := ceilingMet 5
theorem rule_d2c817345546_19 (actual : Nat) : check_d2c817345546_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d2c817345546_19 4, check_d2c817345546_19 5, check_d2c817345546_19 6) = (true, true, false) := by decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文
第二十二条　台湾同胞投资企业的经营期限，应当与该企业的土地使用期限相一致。
台湾同胞投资企业缴纳土地使用费，可以享受下列优惠:
（一）属于下列情况之一的，自取得土地使用权起10年内免缴土地使用费:
（1）农、林、牧、渔业开发性的项目；
（2）与乡镇企业合资经营、合作经营的项目；
（3）交通、能源、基础设施的项目；
（4）开发利用滩涂的项目。
（二）举办不以营利为目的的教育、文化、科技、卫生和其他社会公益事业，经市人民政府批准，免缴土地使用费，同时可以减免土地开发费。
（三）先进技术企业和产品出口企业的土地使用费，自取得使用权起5年内免缴，第6年至第10年按照规定标准的50％缴纳。
（四）台湾同胞投资者投资的其他企业的土地使用费，自取得土地使用权起5年内按照规定标准的50％缴纳，第6年至第10年按照规定标准的70％缴纳，其中在建设期间按照规定标准的25％缴纳。建设期限由市、县建设主管部门会同土地管理部门核定，一般不超过3年。
（五）因不可抗力或者其他特殊情况确实无力缴纳土地使用费的企业，经市人民政府批准，可以缓缴或者减免当年土地使用费。
数量上限 · 「不超过3年」
-/
def check_d2c817345546_22 := ceilingMet 3
theorem rule_d2c817345546_22 (actual : Nat) : check_d2c817345546_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d2c817345546_22 2, check_d2c817345546_22 3, check_d2c817345546_22 4) = (true, true, false) := by decide

end LocalLaw.Supplement
