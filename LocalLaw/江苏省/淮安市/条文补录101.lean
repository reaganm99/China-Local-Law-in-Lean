import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文
第二十条　因自然灾害、事故灾难、公共卫生事件等原因造成经营困难的，市场主体可以自主决定歇业，歇业的期限最长不得超过三年。
市场主体应当在歇业前向登记机关备案，在歇业期间开展经营活动的，视为恢复经营，市场主体应当通过国家企业信用信息公示系统向社会公示；决定不再经营的，应当依法办理注销登记。
数量上限 · 「最长不得超过三年」
-/
def check_86e46b5115c1_20 := ceilingMet 3
theorem rule_86e46b5115c1_20 (actual : Nat) : check_86e46b5115c1_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_86e46b5115c1_20 2, check_86e46b5115c1_20 3, check_86e46b5115c1_20 4) = (true, true, false) := by decide

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文
第二十三条　制定规章、规范性文件或者其他政策措施，除依法需要保密的外，应当依法公开征求市场主体、行业协会商会、社会公众等方面的意见建议，建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
涉及市场主体经济活动的规章、规范性文件或者其他政策措施出台后，除依法需要保密的外，应当及时向社会公布，并同步进行宣传解读。
数量下限 · 「不少于三十日」
-/
def check_86e46b5115c1_23 := floorMet 30
theorem rule_86e46b5115c1_23 (actual : Nat) : check_86e46b5115c1_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_86e46b5115c1_23 29, check_86e46b5115c1_23 30, check_86e46b5115c1_23 31) = (false, true, true) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二十八条　业主户数超过三百户的，可以成立业主代表大会，履行业主大会职责。一个住宅物业管理区域的业主代表一般不少于三十人，一名业主代表所代表的业主户数一般不超过三十户。业主代表由业主小组推荐产生，业主小组可以按幢、单元、楼层或者结合实际情况组成。一个业主小组推选一名业主代表，代表本小组的业主出席业主代表大会会议，表达本小组业主的意愿。业主代表推选办法应当在业主大会议事规则中规定。
业主代表履行下列职责：
（一）在业主代表大会会议召开前，就会议议题征集本小组业主意见；涉及事项需要业主书面投票表决的，应当征得业主本人对表决意见的签字确认；
（二）主持业主小组会议，开展议事活动；
（三）向业主委员会反映本小组业主的意见和建议；
（四）建立本小组工作档案；
（五）业主大会议事规则规定的其他职责。
业主代表出席业主代表大会会议不得委托他人；业主代表因故不能参加业主代表大会会议的，其所代表的业主可以另行推选临时业主代表参加。
业主代表大会通过的决定与业主大会的决定具有同等效力，对全体业主具有法律约束力。
数量下限 · 「不少于三十人」
-/
def check_103ab5ba880e_28 := floorMet 30
theorem rule_103ab5ba880e_28 (actual : Nat) : check_103ab5ba880e_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_103ab5ba880e_28 29, check_103ab5ba880e_28 30, check_103ab5ba880e_28 31) = (false, true, true) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第四十五条　建设单位应当在现场查验物业二十日前，向物业服务企业移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、综合管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）共用设施设备清单；
（五）业主名册；
（六）房屋勘测成果报告；
（七）物业管理所需要的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的详细清单，并书面承诺补交的具体期限，最长不超过二十日。
数量上限 · 「不超过二十日」
-/
def check_103ab5ba880e_45 := ceilingMet 20
theorem rule_103ab5ba880e_45 (actual : Nat) : check_103ab5ba880e_45 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_103ab5ba880e_45 19, check_103ab5ba880e_45 20, check_103ab5ba880e_45 21) = (true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第五十四条　物业服务合同期限届满后，建设单位、业主大会未续聘或者未另聘物业服务企业，原物业服务企业继续提供服务的，原物业服务合同继续有效，但是服务期限为不定期。
当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知另一方当事人；同时书面告知物业所在地的县（区）物业管理主管部门、街道办事处（镇人民政府），并在住宅物业管理区域显著位置公告。
前期物业服务合同期限未满，但是业主委员会与物业服务企业签订的物业服务合同生效的，前期物业服务合同终止。
提前量 · 「提前六十日」
-/
def check_103ab5ba880e_54 := leadDifference 60
theorem rule_103ab5ba880e_54 (actual : Nat) : check_103ab5ba880e_54 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_103ab5ba880e_54 59, check_103ab5ba880e_54 60, check_103ab5ba880e_54 61) = (-1, 0, 1) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第五十八条　物业服务企业可以根据物业服务合同的约定预收物业费，预收物业费的期限最长不超过一年。
建设单位在销售物业时，作出物业费减免承诺或者约定减免的，应当向物业服务企业全额支付减免的物业费。
已竣工但尚未售出或者尚未交付物业买受人的物业，物业费由建设单位全额承担。
数量上限 · 「不超过一年」
-/
def check_103ab5ba880e_58 := ceilingMet 1
theorem rule_103ab5ba880e_58 (actual : Nat) : check_103ab5ba880e_58 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_103ab5ba880e_58 0, check_103ab5ba880e_58 1, check_103ab5ba880e_58 2) = (true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第六十一条　利用业主的共有部分产生的收入，在扣除合理成本之后的收益为公共收益，属于业主共有，由业主委员会或者物业服务企业负责管理，单独建账、独立核算。
业主大会成立前，物业服务企业应当将业主共有的汽车停放费单独列账，所得收益的百分之七十纳入住宅专项维修资金，其余部分可以用于补贴物业费。
公共收益的收支情况应当至少每半年在住宅物业管理区域内显著位置向业主公示一次，公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_103ab5ba880e_61 := floorMet 15
theorem rule_103ab5ba880e_61 (actual : Nat) : check_103ab5ba880e_61 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_103ab5ba880e_61 14, check_103ab5ba880e_61 15, check_103ab5ba880e_61 16) = (false, true, true) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第六十三条　住宅物业管理区域内规划用于停放汽车的车位、车库，应当首先满足本区域内业主的停车需要，当事人可以通过出售、附赠或者出租等方式约定归属。拟出售车位、车库数量少于本区域要求购买车位、车库业主的房屋套数时，应当通过抽签等公平方式确定，每户业主只能购买一个车位或者车库。建设单位未出售或者未附赠的车位、车库，应当优先出租给本区域内业主，租金按照价格主管部门核定的标准执行；业主要求承租车位、车库的，建设单位不得只售不租。
尚有空余车位、车库的，可以临时出租给住宅物业管理区域以外的单位、个人，租赁期限不得超过六个月。
建设单位应当在住宅物业管理区域内显著位置公告车位、车库的平面图，并在图中实时标注出售、附赠、出租等情况。
数量上限 · 「不得超过六个月」
-/
def check_103ab5ba880e_63 := ceilingMet 6
theorem rule_103ab5ba880e_63 (actual : Nat) : check_103ab5ba880e_63 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_103ab5ba880e_63 5, check_103ab5ba880e_63 6, check_103ab5ba880e_63 7) = (true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第六十四条　住宅物业管理区域内依法配建的人民防空工程，建设单位、物业服务企业或者实际管理人应当按照设计文件在实地标注。
人民防空工程平时用作停车位的，应当向业主开放，出租的租赁期限不得超过三年，不得将停车位出售、附赠。
人民防空工程出租给本住宅物业管理区域以外的单位和个人，承租人应当服从本住宅物业管理区域的物业服务企业管理。
数量上限 · 「不得超过三年」
-/
def check_103ab5ba880e_64 := ceilingMet 3
theorem rule_103ab5ba880e_64 (actual : Nat) : check_103ab5ba880e_64 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_103ab5ba880e_64 2, check_103ab5ba880e_64 3, check_103ab5ba880e_64 4) = (true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第七十一条　物业共用部分、共用设施设备发生下列危及房屋安全和人身财产安全紧急情形之一的，应当实施应急维修、更新和改造：
（一）外墙、屋面渗漏的；
（二）电梯发生故障的；
（三）公共护（围）栏破损严重的；
（四）楼顶、楼体单侧外立面有脱落危险的；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（六）二次供水水泵运行中断的（专业经营单位负责二次供水水泵设备维修、养护的除外）；
（七）消防设施出现功能障碍，存在重大火灾隐患的；
（八）需要实施应急维修、更新和改造的其他情形。
前款所列情形需要立即进行应急维修、更新和改造的，业主大会或者业主委员会可以依法申请使用住宅专项维修资金，提出应急处置方案，经住宅专项维修资金代管部门复核后进行应急处置。
住宅专项维修资金代管部门在列支费用前，应当将应急维修费用总额及业主分摊情况在住宅物业管理区域内显著位置公示，公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_103ab5ba880e_71 := floorMet 15
theorem rule_103ab5ba880e_71 (actual : Nat) : check_103ab5ba880e_71 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_103ab5ba880e_71 14, check_103ab5ba880e_71 15, check_103ab5ba880e_71 16) = (false, true, true) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十一条　有下列情形之一，住宅电梯使用单位可以委托电梯检验检测机构进行电梯安全风险评估：
（一）主要零部件达到设计使用年限或者次数的；
（二）故障频率高，影响正常使用的；
（三）曾遭受水浸、火灾、雷击、地震等灾害影响的；
（四）其他需要进行安全风险评估的情形。
住宅电梯经安全风险评估，电梯检验检测机构应当出具继续使用或者修理、改造、更新的评估意见。
住宅电梯使用单位应当将评估意见在该电梯显著位置公示不少于五日。
数量下限 · 「不少于五日」
-/
def check_ff2e9311b668_31 := floorMet 5
theorem rule_ff2e9311b668_31 (actual : Nat) : check_ff2e9311b668_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ff2e9311b668_31 4, check_ff2e9311b668_31 5, check_ff2e9311b668_31 6) = (false, true, true) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第十七条　场内经营者应当遵守农贸市场的食品安全、安全生产、环境卫生、经营秩序等管理制度，履行下列义务：
（一）依法办理相关证件，亮证经营，明码标价，使用合格的计量器具；
（二）建立进货查验记录制度，如实记录产品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关记录和凭证不得少于六个月；
（三）从事动物、动物产品经营或者提供加工服务的，应当符合动物疫病防控以及环境保护的相关要求；
（四）销售直接入口食品、熟食制品的，应当配备防尘、防蝇、防鼠、防虫设施设备，穿戴符合规定的工作衣、帽、口罩，持有效健康证等；
（五）保持经营区域整洁卫生、通道畅通，无乱挂乱吊，无乱堆乱放，无积水外溢，无垃圾散落，无超商位范围经营，无车辆乱停；
（六）法律、法规规定的其他义务。
数量下限 · 「不得少于六个月」
-/
def check_be9b66173cfc_17 := floorMet 6
theorem rule_be9b66173cfc_17 (actual : Nat) : check_be9b66173cfc_17 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_be9b66173cfc_17 5, check_be9b66173cfc_17 6, check_be9b66173cfc_17 7) = (false, true, true) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第二十五条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_979ba8366144_25 := moreThanHalf
theorem rule_979ba8366144_25 (total yes : Nat) :
    check_979ba8366144_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_979ba8366144_25 6 3, check_979ba8366144_25 6 4, check_979ba8366144_25 5 3, check_979ba8366144_25 5 6, check_979ba8366144_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第四十三条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_979ba8366144_43 := moreThanHalf
theorem rule_979ba8366144_43 (total yes : Nat) :
    check_979ba8366144_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_979ba8366144_43 6 3, check_979ba8366144_43 6 4, check_979ba8366144_43 5 3, check_979ba8366144_43 5 6, check_979ba8366144_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第五十二条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和专门委员会、常务委员会工作机构以及各县区人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会审议，由法制委员会根据常务委员会会议的审议意见进行修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_979ba8366144_52 := moreThanHalf
theorem rule_979ba8366144_52 (total yes : Nat) :
    check_979ba8366144_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_979ba8366144_52 6 3, check_979ba8366144_52 6 4, check_979ba8366144_52 5 3, check_979ba8366144_52 5 6, check_979ba8366144_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第五十四条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期和批准机关、批准日期。
地方性法规应当明确规定施行日期，除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_979ba8366144_54 := floorMet 30
theorem rule_979ba8366144_54 (actual : Nat) : check_979ba8366144_54 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_979ba8366144_54 29, check_979ba8366144_54 30, check_979ba8366144_54 31) = (false, true, true) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第十七条　因建设或者其他特殊原因确需临时占用永久性绿地的，占用单位应当制定保护方案。
占用期限不足六个月的，由市、县主管城市绿化的部门负责审批；占用期限六个月以上的，由市、县人民政府审批，报同级人民代表大会常务委员会备案。临时占用永久性绿地的，占用期限一般不得超过两年。
占用期满后，由占用单位在规定期限内恢复原状。
数量上限 · 「不得超过两年」
-/
def check_9fdb08eda5ed_17 := ceilingMet 2
theorem rule_9fdb08eda5ed_17 (actual : Nat) : check_9fdb08eda5ed_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9fdb08eda5ed_17 1, check_9fdb08eda5ed_17 2, check_9fdb08eda5ed_17 3) = (true, true, false) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第二十三条　违反本条例规定，在永久性绿地范围内损坏绿地设施的，由市、县（区）主管城市绿化的部门责令停止侵害，造成损失的，应当赔偿损失，可以处损失额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9fdb08eda5ed_23 := scaledBand 1 5
theorem rule_9fdb08eda5ed_23 (base paid : Nat) :
    check_9fdb08eda5ed_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9fdb08eda5ed_23 101 100, check_9fdb08eda5ed_23 101 101, check_9fdb08eda5ed_23 101 505, check_9fdb08eda5ed_23 101 506, check_9fdb08eda5ed_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第二十六条　违反本条例规定，在永久性绿地范围内擅自设置各类标牌、户外广告设施的，由市、县（区）主管城市绿化的部门责令停止违法行为，恢复原状，造成损失的，应当赔偿损失，可以处损失额一倍以上五倍以下的罚款。法律、法规另有规定的，依照有关法律、法规予以处罚。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9fdb08eda5ed_26 := scaledBand 1 5
theorem rule_9fdb08eda5ed_26 (base paid : Nat) :
    check_9fdb08eda5ed_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9fdb08eda5ed_26 101 100, check_9fdb08eda5ed_26 101 101, check_9fdb08eda5ed_26 101 505, check_9fdb08eda5ed_26 101 506, check_9fdb08eda5ed_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第十二条　餐厨垃圾收集、运输服务企业应当遵守下列规定：
（一）提供符合标准、不同规格的专用收集容器供产生餐厨垃圾的单位和个人选择使用；
（二）每日至少一次上门收集餐厨垃圾；
（三）有偿回收单独存放的废弃食用油脂；
（四）餐厨垃圾收集、运输专用车辆应当密闭、整洁，喷涂统一标识，安装使用监控设备；
（五）运输餐厨垃圾应当保持密闭存储，无裸露，无抛洒滴漏；
（六）向城市管理部门报送收集、运输餐厨垃圾的来源、种类、数量、去向等信息；
（七）法律、法规的其他规定。
数量下限 · 「至少一次」
-/
def check_98ee892d7c26_12 := floorMet 1
theorem rule_98ee892d7c26_12 (actual : Nat) : check_98ee892d7c26_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_98ee892d7c26_12 0, check_98ee892d7c26_12 1, check_98ee892d7c26_12 2) = (false, true, true) := by decide

end LocalLaw.Supplement
