import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第十八条　业主委员会是业主大会的执行机构，除履行法律法规规定的职责外，应当履行下列职责：
（一）按照规定组织召开业主大会，执行业主大会会议的决定；定期向业主大会报告年度物业管理的实施情况、业主委员会履职情况。
（二）制订重大维修工程方案和紧急维修方案，并监督方案的实施；协调、处理涉及物业管理的共同事务。
（三）监督物业管理区域内物业共用部位、共用设施设备的经营管理和使用；
（四）督促物业服务人制定并实施突发公共卫生事件等突发事件应急预案；
（五）督促业主配合或者执行政府依法实施的应急处置措施和其他管理措施；
（六）依法维护业主合法权益；
（七）依照管理规约或者业主大会的决定对公共收益的收支情况进行管理，以业主大会或者业主委员会名义依照有关规定开立银行账户；
（八）定期接待和听取业主对物业服务、业主委员会的意见和建议，接受业主的咨询、投诉和监督，调解处理物业管理活动中的相关问题；
（九）每年开展不少于一次的业主满意度测评工作；
（十）法律法规规定或者业主大会赋予的其他职责。
数量下限 · 「不少于一次」
-/
def check_d79d5dd38fd4_18 := floorMet 1
theorem rule_d79d5dd38fd4_18 (actual : Nat) : check_d79d5dd38fd4_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d79d5dd38fd4_18 0, check_d79d5dd38fd4_18 1, check_d79d5dd38fd4_18 2) = (false, true, true) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十三条　物业服务人被解聘、不再续聘或者退出物业管理区域的，业主委员会、物业管理委员会应当及时告知居民委员会、村民委员会、街道办事处、镇人民政府以及所在区人民政府住房城乡建设主管部门，可以委托居民委员会、村民委员会或者其他专业服务单位提供卫生保洁、垃圾清运、秩序维护等基本物业服务，也可以在物业服务人应急备选库中委托其他物业服务人提供临时物业服务，签订不超过一年的临时物业服务合同；并在一年内依法召开业主大会，选聘物业服务人。
未选举产生业主委员会的，居民委员会、村民委员会应当协助全体业主做好前款工作。
数量上限 · 「不超过一年」
-/
def check_d79d5dd38fd4_43 := ceilingMet 1
theorem rule_d79d5dd38fd4_43 (actual : Nat) : check_d79d5dd38fd4_43 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d79d5dd38fd4_43 0, check_d79d5dd38fd4_43 1, check_d79d5dd38fd4_43 2) = (true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第五十六条　采取应急维修的，应急维修工程竣工验收后，应当将住宅专项维修资金使用情况以及业主分摊情况在物业管理区域内显著位置和信息化系统公示，公示期不少于十五日。
任何单位、组织和个人不得在应急维修过程中骗取、套取住宅专项维修资金。
数量下限 · 「不少于十五日」
-/
def check_d79d5dd38fd4_56 := floorMet 15
theorem rule_d79d5dd38fd4_56 (actual : Nat) : check_d79d5dd38fd4_56 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d79d5dd38fd4_56 14, check_d79d5dd38fd4_56 15, check_d79d5dd38fd4_56 16) = (false, true, true) := by decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文
第六十五条　市、区人民政府应当将本级留成用于社会福利的福利彩票公益金按照不低于百分之六十的比例集中用于养老服务，并随老年人口的变化进行相应调整。依法集中用于养老服务的福利彩票公益金不得占用、挪用或者统筹使用。
区级财政按照不低于市确定的资助标准扶持养老服务组织。
推动有条件的农村集体经济组织将经营收入、土地流转、集体经营性建设用地出租出让等集体经济收益，经法定程序按照一定比例用于解决本村老年人的养老服务需求。
推动自然人、法人和其他组织通过慈善捐赠等方式支持养老服务。
比例下限 · 「不低于百分之六十」
-/
def check_cb2e96c044b7_65 := fractionMin 60 100
theorem rule_cb2e96c044b7_65 (total part : Nat) :
    check_cb2e96c044b7_65 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_cb2e96c044b7_65 100 59, check_cb2e96c044b7_65 100 60, check_cb2e96c044b7_65 100 61, check_cb2e96c044b7_65 0 0, check_cb2e96c044b7_65 100 101) =
    (false, true, true, false, false) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文
第二十八条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2dca31dee04a_28 := moreThanHalf
theorem rule_2dca31dee04a_28 (total yes : Nat) :
    check_2dca31dee04a_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2dca31dee04a_28 6 3, check_2dca31dee04a_28 6 4, check_2dca31dee04a_28 5 3, check_2dca31dee04a_28 5 6, check_2dca31dee04a_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文
第四十四条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_2dca31dee04a_44 := moreThanHalf
theorem rule_2dca31dee04a_44 (total yes : Nat) :
    check_2dca31dee04a_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2dca31dee04a_44 6 3, check_2dca31dee04a_44 6 4, check_2dca31dee04a_44 5 3, check_2dca31dee04a_44 5 6, check_2dca31dee04a_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第十七条　预先保护对象符合文物、历史文化街区或历史建筑标准的，由文物主管部门或者建设主管部门按照相关规定进行申报。
任何单位和个人不得损坏、拆除预先保护对象。预先保护对象存在损毁危险的，参照本条例第四十一条的规定执行。因预先保护对有关单位或者个人的合法权益造成损害的，区人民政府应当给予补偿。
预先保护期限为区人民政府发出预先保护通知之日起最长不超过十二个月，逾期则预先保护自行失效。
数量上限 · 「不超过十二个月」
-/
def check_998ca2410280_17 := ceilingMet 12
theorem rule_998ca2410280_17 (actual : Nat) : check_998ca2410280_17 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_998ca2410280_17 11, check_998ca2410280_17 12, check_998ca2410280_17 13) = (true, true, false) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第二十一条　市自然资源主管部门会同市建设主管部门、文物主管部门组织编制历史文化街区保护规划，由市人民政府批准公布后，报省建设主管部门、文物主管部门备案。
保护规划报送审批前，组织编制机关应当将保护规划草案予以公示，并采取论证会、听证会或者其他方式征求有关部门、历史文化保护专家委员会、社会公众的意见。公示期不少于三十日。
保护规划应当达到详细规划深度，并作为控制性详细规划。保护规划未经批准的，不得进行与保护无关的开发经营活动。历史文化街区保护规划需与街区内不可移动文物的保护规划相衔接或者同步编制。
保护规划经依法批准后不得擅自修改。依法确需修改保护规划的，市自然资源主管部门应当向市人民政府提出申请，获得批准后，按照保护规划编制和审批的程序执行。
历史文化街区内有全国重点或省级文物保护单位的，其保护规划须征得省文物主管部门同意；有市、县级文物保护单位的，其保护规划须征得同级文物主管部门同意。
数量下限 · 「不少于三十日」
-/
def check_998ca2410280_21 := floorMet 30
theorem rule_998ca2410280_21 (actual : Nat) : check_998ca2410280_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_998ca2410280_21 29, check_998ca2410280_21 30, check_998ca2410280_21 31) = (false, true, true) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文
第二十六条　本市制定涉及服务市场主体的地方性法规、规章、行政规范性文件应当符合下列要求：
（一）进行科学性、合理性以及协调性评估；
（二）进行公平竞争审查；
（三）充分听取市场主体以及行业协会商会、产业园区的意见；
（四）设置合理过渡期，为市场主体留出必要的适应调整期；
（五）明确配套规定制定时限，时限最长不得超过一年；
（六）法律法规规定的其他要求。
涉及服务市场主体的本市地方性法规、规章、行政规范性文件设置过渡期的，负责政策实施的主管部门应当做好实施前准备工作，并指导有需要的市场主体制定科学整改方案，帮助市场主体在调整期届满前符合政策要求。
数量上限 · 「最长不得超过一年」
-/
def check_72e00d8bb50e_26 := ceilingMet 1
theorem rule_72e00d8bb50e_26 (actual : Nat) : check_72e00d8bb50e_26 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_72e00d8bb50e_26 0, check_72e00d8bb50e_26 1, check_72e00d8bb50e_26 2) = (true, true, false) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第三十七条　排水单位和个人、维护运营单位违反本条例第二十条规定，排水设施养护责任主体或者受委托的维护运营单位违反本条例第三十条规定，未按规定采取相应措施处理或者采取相应措施处理不及时的，由排水主管部门责令限期改正，逾期不改正的，处五万元以下罚款；导致发生严重突发事件、突发事件危害扩大或者突发事件发生后不及时组织开展应急救援工作造成严重后果的，按照有关法律、法规规定处理。
罚款上限 · 「五万元以下罚款」
-/
def check_a285240b510d_37 := ceilingMet 5000000
theorem rule_a285240b510d_37 (actual : Nat) : check_a285240b510d_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a285240b510d_37 4999999, check_a285240b510d_37 5000000, check_a285240b510d_37 5000001) = (true, true, false) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文
第八条　市、区人民政府应当将残疾人事业所需经费列入财政预算，建立稳定的经费保障机制，并根据残疾人年度事业发展目标、上一年预算执行情况和当地社会经济发展水平予以相应调整。
市、区社会福利彩票公益金应当按照当年本级福利彩票收入不低于百分之二十的比例划转用于发展残疾人事业，并按照省的有关规定执行。
比例下限 · 「不低于百分之二十」
-/
def check_ad368ed28607_8 := fractionMin 20 100
theorem rule_ad368ed28607_8 (total part : Nat) :
    check_ad368ed28607_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_ad368ed28607_8 100 19, check_ad368ed28607_8 100 20, check_ad368ed28607_8 100 21, check_ad368ed28607_8 0 0, check_ad368ed28607_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文
第三十五条　违反本条例第二十七条规定，在水产养殖禁养区建设养殖设施从事水产养殖业的，法律、法规已有处罚规定的，从其规定；法律、法规没有处罚规定的，由农业农村主管部门责令停止违法行为，拒不停止违法行为的，处一万元以下的罚款，并报区人民政府责令拆除或者关闭。
罚款上限 · 「一万元以下的罚款」
-/
def check_a0cb29cc9591_35 := ceilingMet 1000000
theorem rule_a0cb29cc9591_35 (actual : Nat) : check_a0cb29cc9591_35 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_a0cb29cc9591_35 999999, check_a0cb29cc9591_35 1000000, check_a0cb29cc9591_35 1000001) = (true, true, false) := by decide

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文
第九条　市、区人民政府应当按照全市治超系统前端设备布局规划，在辖区内货物运输主通道、重要桥梁入口处等路网的重要路段和节点，设置治超系统前端设备。市、区人民政府设置的治超系统前端设备，称重检测不得收费。
市、区人民政府应当在治超系统前端设备投入使用的三十日前向社会公告，并在前端设备检测路段安装标识牌。
公安机关根据道路和交通流量的具体情况，在设置治超系统前端设备的路段和节点，依法采取客货分离等交通管制措施的，应当在显著位置设置标志标牌，并提前三十日向社会公告。
提前量 · 「提前三十日」
-/
def check_55ea5c3b1fac_9 := leadDifference 30
theorem rule_55ea5c3b1fac_9 (actual : Nat) : check_55ea5c3b1fac_9 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_55ea5c3b1fac_9 29, check_55ea5c3b1fac_9 30, check_55ea5c3b1fac_9 31) = (-1, 0, 1) := by decide

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文
第二十六条　高速公路运营单位违反本条例第十一条规定，未将高速公路出入口技术监控设备采集的涉嫌超限超载车辆的相关信息数据实时传输至治超系统的，由交通运输主管部门责令改正，逾期不改正的，处两万元以下罚款。
罚款上限 · 「两万元以下罚款」
-/
def check_55ea5c3b1fac_26 := ceilingMet 2000000
theorem rule_55ea5c3b1fac_26 (actual : Nat) : check_55ea5c3b1fac_26 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_55ea5c3b1fac_26 1999999, check_55ea5c3b1fac_26 2000000, check_55ea5c3b1fac_26 2000001) = (true, true, false) := by decide

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文
第二十八条　货物运输车辆驾驶人违反本条例第十五条规定，扰乱检测秩序或逃避检测的，由交通运输主管部门强制拖离或者扣留车辆，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_55ea5c3b1fac_28 := ceilingMet 3000000
theorem rule_55ea5c3b1fac_28 (actual : Nat) : check_55ea5c3b1fac_28 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_55ea5c3b1fac_28 2999999, check_55ea5c3b1fac_28 3000000, check_55ea5c3b1fac_28 3000001) = (true, true, false) := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十七条　违反本条例第八条规定，未按要求对窨井盖进行设计、安装、施工的，城市管理和综合执法部门根据相关行业主管部门出具的处理意见，责令停止设计、安装、施工，限期改正，可以并处三万元以下罚款；已经取得设计、施工资格证书，情节严重的，提请原发证机关吊销设计、施工资格证书。
罚款上限 · 「三万元以下罚款」
-/
def check_180ad57e456b_17 := ceilingMet 3000000
theorem rule_180ad57e456b_17 (actual : Nat) : check_180ad57e456b_17 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_180ad57e456b_17 2999999, check_180ad57e456b_17 3000000, check_180ad57e456b_17 3000001) = (true, true, false) := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十八条　窨井盖安全管理责任人违反本条例第十二条第一款（一）、（三）、（五）、（六）、（八）项或者违反本条例第十四条规定，未按要求履行相关职责的，《城镇排水与污水处理条例》和《城市道路管理条例》等法律法规另有规定的，从其规定；没有规定的，由城市管理和综合执法部门责令限期改正，逾期不改正的，给予警告并处二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_180ad57e456b_18 := ceilingMet 2000000
theorem rule_180ad57e456b_18 (actual : Nat) : check_180ad57e456b_18 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_180ad57e456b_18 1999999, check_180ad57e456b_18 2000000, check_180ad57e456b_18 2000001) = (true, true, false) := by decide

end LocalLaw.Supplement
