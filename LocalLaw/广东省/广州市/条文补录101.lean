import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文
第十三条　中小学生的父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，树立正确的家庭教育理念，自觉学习家庭教育知识，承担家庭教育的主体责任。
家长学校或者社区家庭教育指导服务站点应当制定、公布、宣传家庭教育指导活动年度计划，并按照计划开展心理健康等主题的讲座和实践活动，每年组织不少于两次心理健康讲座、亲子活动、综合实践等主题活动，引导中小学生的父母或者其他监护人积极参加网络及线下家长学校活动。
数量下限 · 「不少于两次」
-/
def check_bdab1d75184a_13 := floorMet 2
theorem rule_bdab1d75184a_13 (actual : Nat) : check_bdab1d75184a_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bdab1d75184a_13 1, check_bdab1d75184a_13 2, check_bdab1d75184a_13 3) = (false, true, true) := by decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文
第三十条　在知识城设立企业，按照下列规定办理：
（一）符合企业设立条件，但经营范围中有需要前置审批的项目，企业申请工商登记的，工商行政管理部门可以直接办理筹建登记，先行确认企业法人主体资格，期限为一年，可以续期一次，续期不得超过一年。在此期间，企业可以开展与筹建有关的活动，但不得开展经营活动，经营项目经批准并取得经营资格后，企业方可开展经营活动；
（二）处于初创期的企业在孵化器等集中办公区内办公的，可以用统一地址申请工商登记的住所；
（三）知识城企业申请跨类经营的，工商行政管理部门应当予以核定，但申请的经营范围中有需要前置审批的项目除外；
（四）以知识产权和其他可以用货币估价并可以依法转让的科技成果或者股权、债权作价出资占企业注册资本的比例，可以由出资各方依法协商约定。以国有资产出资的，应当符合有关国有资产的管理规定；
（五）以货币作为首次出资或者增资的，可以以银行出具的企业交存入资资金凭证或者依法设立的验资机构出具的验资证明作为验资凭证；以非货币作价出资的，可以以依法设立的评估机构出具的评估报告或者依法设立的验资机构出具的验资证明作为验资凭证；
（六）工商行政管理部门对在知识城设立的企业的章程、合伙协议实行备案制。
数量上限 · 「不得超过一年」
-/
def check_49c462488d24_30 := ceilingMet 1
theorem rule_49c462488d24_30 (actual : Nat) : check_49c462488d24_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_49c462488d24_30 0, check_49c462488d24_30 1, check_49c462488d24_30 2) = (true, true, false) := by decide

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文
第十条　议案审查委员会在接到大会秘书处议案工作机构报送的代表议案后，应当召开会议，研究议案处理的具体建议，向主席团提出代表议案的处理意见报告。有关委员会负责人列席会议。
议案审查委员会举行会议时，可以邀请市人民政府及其与代表议案内容相关的部门、市中级人民法院和市人民检察院的有关负责人列席会议。必要时，也可以邀请代表议案的领衔代表到会说明情况。
议案审查委员会对代表议案的处理意见报告，应当由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9fcdfb0695fa_10 := moreThanHalf
theorem rule_9fcdfb0695fa_10 (total yes : Nat) :
    check_9fcdfb0695fa_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9fcdfb0695fa_10 6 3, check_9fcdfb0695fa_10 6 4, check_9fcdfb0695fa_10 5 3, check_9fcdfb0695fa_10 5 6, check_9fcdfb0695fa_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文
第十四条　主席团通过的关于代表议案的决议、决定草案经各代表团审议后，由议案审查委员会根据各代表团的审议意见进行修改，提出关于代表议案的决议、决定草案表决稿，由主席团提请代表大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9fcdfb0695fa_14 := moreThanHalf
theorem rule_9fcdfb0695fa_14 (total yes : Nat) :
    check_9fcdfb0695fa_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9fcdfb0695fa_14 6 3, check_9fcdfb0695fa_14 6 4, check_9fcdfb0695fa_14 5 3, check_9fcdfb0695fa_14 5 6, check_9fcdfb0695fa_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文
第十七条　主席团决定交有关委员会在代表大会闭会期间审议或者审查的代表议案，有关委员会应当在闭会之日起二个月内，最长不超过四个月，提出关于代表议案处理的审议结果报告或者审查意见报告，提请常务委员会审议。
关于代表议案处理的审议结果报告或者审查意见报告应当包括代表议案的主要内容，听取和采纳有关机关、组织和提案代表意见的情况，以及对代表议案的处理意见。
对代表议案应当分别提出以下处理意见：
（一）认为应当由代表大会审议作出决议、决定的，建议列入代表大会下次会议的议程；
（二）认为可以由常务委员会审议作出决议、决定的，建议列入常务委员会会议议程；
（三）认为不宜列入代表大会或者常务委员会会议议程的，可以建议列入常务委员会立法规划或者相关工作计划。
数量上限 · 「不超过四个月」
-/
def check_9fcdfb0695fa_17 := ceilingMet 4
theorem rule_9fcdfb0695fa_17 (actual : Nat) : check_9fcdfb0695fa_17 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_9fcdfb0695fa_17 3, check_9fcdfb0695fa_17 4, check_9fcdfb0695fa_17 5) = (true, true, false) := by decide

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文
第二十条　常务委员会审议市人民代表大会授权审议或者根据常务委员会决定列入会议议程审议的代表议案，在全体会议上听取有关委员会作关于代表议案审议结果的报告或者审查意见的报告，由分组会议对代表议案以及有关委员会提出的关于代表议案的决议、决定草案进行审议。
关于代表议案的决议、决定草案经分组会议审议后，由有关委员会根据常务委员会组成人员的审议意见提出关于代表议案的决议、决定草案表决稿，由主任会议提请常务委员会表决，以常务委员会全体组成人员的过半数通过。
代表议案经常务委员会审议后仍有重大问题需要进一步研究的，由主任会议提出，可以暂不交付表决，交有关委员会研究后再由主任会议提请常务委员会会议审议。
常务委员会审议代表议案，应当邀请提案代表列席；还可以邀请市人民政府及其与代表议案内容相关的部门、市中级人民法院和市人民检察院的有关负责人列席会议。
过半数 · 「过半数」
-/
def check_9fcdfb0695fa_20 := moreThanHalf
theorem rule_9fcdfb0695fa_20 (total yes : Nat) :
    check_9fcdfb0695fa_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9fcdfb0695fa_20 6 3, check_9fcdfb0695fa_20 6 4, check_9fcdfb0695fa_20 5 3, check_9fcdfb0695fa_20 5 6, check_9fcdfb0695fa_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第二十四条　本市低压非居民用户（含社会投资简易低风险项目）电力外线工程依法免予办理相关行政许可，20千伏及以下高压电力外线工程、供水和中低压天然气外线工程项目在工程建设项目联合审批平台统一收件、统一出件、资料共享、并联审批，审批办理时限不超过五日。
供水、排水、供电、供气、通信网络等公用企事业单位应当在经营场所的显著位置和官方网站公开服务范围、标准、收费、流程、完成时限等信息。鼓励公用企事业单位全面实施网上办理、移动支付等便利业务，优化流程、减少申报材料和压缩办理时限。
对市场主体投资的建设项目需要附属接入市政公用设施的小型工程项目，由供水、排水、低压供电等公用企事业单位直接上门提供免费服务。
供水、供电、供气、通信网络等公用企事业单位应当加强对市场主体服务的质量保障，不得违法拒绝或者中断服务。相关部门应当建立水电气以及通信网络供应可靠性的管制和保障措施。
数量上限 · 「不超过五日」
-/
def check_0b518ae15e59_24 := ceilingMet 5
theorem rule_0b518ae15e59_24 (actual : Nat) : check_0b518ae15e59_24 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_0b518ae15e59_24 4, check_0b518ae15e59_24 5, check_0b518ae15e59_24 6) = (true, true, false) := by decide

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文
第十三条　本市通过以下措施支持和鼓励传统风貌建筑开展多种形式的合理利用：
（一）鼓励原住居民依据保护要求在原址居住，延续传承原有生产生活方式，从事当地特色产业的生产经营等相关活动。
（二）在符合结构、消防等专业管理要求和保护图则要求的前提下，不改变权属登记的房屋使用用途的，可以对传统风貌建筑开展多功能使用，鼓励用于公共服务设施以及科技孵化、文化创意、非物质文化遗产保护、老字号经营、岭南民间工艺传承等业态。
（三）在保持建筑外观风貌及保证安全的基础上，可以通过加建、改建、添加设施等方式适应现代生产生活需求。
（四）所有权人、管理人或者使用人可以采取功能置换、兼容使用、经营权转让、合作入股等多种形式对传统风貌建筑进行利用。
（五）采取出租方式对国有传统风貌建筑进行利用的，租赁期限最长为二十年。给予租金减免的，按规定报市或者区人民政府审定后执行。
（六）采取征收、收购、产权置换等方式对非国有传统风貌建筑进行利用，征收补偿或者收购价格可以高于地块内类似房屋的市场价格。
（七）在国有建设用地出让或者划拨时，保留保护的传统风貌建筑需要变更权利人的，按照本市不动产登记有关规定办理首次登记并进行利用。
（八）区人民政府可以结合老旧小区改造、乡村振兴等工作推进传统风貌建筑的保护利用。
（九）市、区人民政府可以通过建立奖励补助制度等方式统筹保障传统风貌建筑的保护利用。
（十）引导社会力量以投资、租赁、捐赠、资助、提供技术服务、志愿服务等方式，参与传统风貌建筑的保护利用。
（十一）鼓励金融机构和地方金融组织创新金融服务和产品，为传统风貌建筑保护利用提供融资、保险、担保等服务。
（十二）其他有利于传统风貌建筑保护的利用方式。
数量上限 · 「最长为二十年」
-/
def check_c6754fa86e76_13 := ceilingMet 20
theorem rule_c6754fa86e76_13 (actual : Nat) : check_c6754fa86e76_13 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_c6754fa86e76_13 19, check_c6754fa86e76_13 20, check_c6754fa86e76_13 21) = (true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第三十四条　供水单位、负责管理维护住宅项目配建的户外供水设施的单位或者个人不得擅自中断、停止所服务区域或者所负责区域内的居民用水。
因工程施工、设备维修等原因停止供水或者限制用水的，供水单位、负责管理维护住宅项目配建的户外供水设施的单位或者个人应当提前二十四小时向用户公告停止供水或者限制用水的原因、持续时间、影响范围等；停水超过二十四小时的，应当采取应急供水措施，为居民生活提供用水。
因水质受污染或者供水设施发生水管爆裂、折断等紧急原因不能提前通知的，供水单位应当在抢修、恢复水质的同时，采取应急供水措施，并立即通知用户、报告所在地的区供水行政主管部门。
提前量 · 「提前二十四小时」
-/
def check_4e2181b9fd90_34 := leadDifference 24
theorem rule_4e2181b9fd90_34 (actual : Nat) : check_4e2181b9fd90_34 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_4e2181b9fd90_34 23, check_4e2181b9fd90_34 24, check_4e2181b9fd90_34 25) = (-1, 0, 1) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第七十三条　违反本条例第四十四条第一款规定的，由供水行政主管部门责令其补缴水费，并处应补缴水费三倍以上五倍以下罚款，最高不超过十万元；违反本条例第四十四条第一款第一项、第四项、第五项、第六项、第七项规定，情节严重的，依照《城市供水条例》的有关规定，经区人民政府批准，可以在一定时间内停止供水。构成治安违法行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_4e2181b9fd90_73 := scaledBand 3 5
theorem rule_4e2181b9fd90_73 (base paid : Nat) :
    check_4e2181b9fd90_73 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_4e2181b9fd90_73 101 302, check_4e2181b9fd90_73 101 303, check_4e2181b9fd90_73 101 505, check_4e2181b9fd90_73 101 506, check_4e2181b9fd90_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第二十二条　除涉及依法不予公开的重大行政决策事项外，重大行政决策起草部门应当通过政府网站、互联网政务媒体以及报刊、广播、电视等便于社会公众知晓的途径公开下列事项：
（一）决策草案全文或者公众获得草案全文的途径；
（二）关于决策草案的说明；
（三）决策草案涉及的主要问题；
（四）公众提交意见的方式、途径、起止时间；
（五）重大行政决策起草部门认为需要说明的其他事项。
公开征求意见的期限一般不少于三十日；因情况紧急等原因需要缩短期限的，公开征求意见时应当予以说明。
数量下限 · 「不少于三十日」
-/
def check_d6ee9170b8fc_22 := floorMet 30
theorem rule_d6ee9170b8fc_22 (actual : Nat) : check_d6ee9170b8fc_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d6ee9170b8fc_22 29, check_d6ee9170b8fc_22 30, check_d6ee9170b8fc_22 31) = (false, true, true) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第二十七条　市、区人民政府应当建立和完善重大行政决策合法性审查机制，未经合法性审查或者经审查不合法的决策草案，不得提交市、区人民政府集体讨论决定。
重大行政决策起草部门应当在提请集体讨论决定之前，将重大行政决策草案以及有关法律、法规、规章等依据和履行决策法定程序的说明等相关材料报送同级司法行政部门进行合法性审查，不得以征求意见、会签等方式代替合法性审查。送请合法性审查，应当保证必要的审查时间，一般不少于七个工作日。
数量下限 · 「不少于七个工作日」
-/
def check_d6ee9170b8fc_27 := floorMet 7
theorem rule_d6ee9170b8fc_27 (actual : Nat) : check_d6ee9170b8fc_27 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_d6ee9170b8fc_27 6, check_d6ee9170b8fc_27 7, check_d6ee9170b8fc_27 8) = (false, true, true) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第三十四条　行政规范性文件应当在出台前按照审核权限由市、区司法行政部门对其进行合法性审查，任何单位和个人不得对市、区司法行政部门提出审查的倾向性意见要求。
行政规范性文件应当统一编号，未经合法性审查并统一编号的不得公布实施。行政规范性文件有效期一般不得超过五年，暂行或者试行的行政规范性文件有效期一般不得超过三年。
行政规范性文件应当通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及报刊、广播、电视等途径向社会公布。未在规定载体统一发布的行政规范性文件不得作为行政管理的依据。市、区人民政府规范性文件公布后应当依照有关规定报送上一级人民政府、本级人民代表大会常务委员会备案。
市司法行政部门应当在政府网站建立全市行政规范性文件数据库，确保数据内容准确完整、更新及时和查询便利。
数量上限 · 「不得超过五年」
-/
def check_d6ee9170b8fc_34 := ceilingMet 5
theorem rule_d6ee9170b8fc_34 (actual : Nat) : check_d6ee9170b8fc_34 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d6ee9170b8fc_34 4, check_d6ee9170b8fc_34 5, check_d6ee9170b8fc_34 6) = (true, true, false) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第五十九条　市、区人民政府常务会议应当每年不少于两次听取依法行政工作汇报，及时研究解决本行政区域内依法行政工作中存在的重大问题。
数量下限 · 「不少于两次」
-/
def check_d6ee9170b8fc_59 := floorMet 2
theorem rule_d6ee9170b8fc_59 (actual : Nat) : check_d6ee9170b8fc_59 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d6ee9170b8fc_59 1, check_d6ee9170b8fc_59 2, check_d6ee9170b8fc_59 3) = (false, true, true) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文
第二十五条　公共体育设施应当全年向公众开放，但因维修、保养、训练、举办赛事或者季节因素关闭的除外。
公共体育设施每天开放时间应当不低于十二小时，但因气候以及安全因素关闭的除外。
法定节假日和学校寒暑假期间，公共体育设施应当适当延长每天开放时间。
公共体育设施管理人应当向公众公告其服务内容和开放时间。需要临时调整开放时间的，应当提前向公众公告。
数量下限 · 「不低于十二小时」
-/
def check_f8e710213dd4_25 := floorMet 12
theorem rule_f8e710213dd4_25 (actual : Nat) : check_f8e710213dd4_25 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_f8e710213dd4_25 11, check_f8e710213dd4_25 12, check_f8e710213dd4_25 13) = (false, true, true) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文
第三十二条　各级体育彩票公益金用于全民健身工作的比例应当不低于百分之六十。体育彩票公益金的使用和管理等应当符合国家有关规定，依法接受财政、审计等政府有关部门和社会的监督，收支情况应当每年向社会公开。
比例下限 · 「不低于百分之六十」
-/
def check_f8e710213dd4_32 := fractionMin 60 100
theorem rule_f8e710213dd4_32 (total part : Nat) :
    check_f8e710213dd4_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_f8e710213dd4_32 100 59, check_f8e710213dd4_32 100 60, check_f8e710213dd4_32 100 61, check_f8e710213dd4_32 0 0, check_f8e710213dd4_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第四十二条　中心馆每周的开放时间不少于七十小时，区域总馆每周的开放时间不少于六十三小时，镇、街道分馆每周的开放时间不少于四十小时。
少年儿童图书馆每周的开放时间不少于四十八小时，在学校寒暑假期间，每天开放时间应当适当延长。
在国家法定节假日，公共图书馆可以根据实际情况调整开放时间。
数量下限 · 「不少于七十小时」
-/
def check_c0555304d246_42 := floorMet 70
theorem rule_c0555304d246_42 (actual : Nat) : check_c0555304d246_42 actual = true ↔ 70 - actual = 0 :=
  floor_gap 70 actual
example : (check_c0555304d246_42 69, check_c0555304d246_42 70, check_c0555304d246_42 71) = (false, true, true) := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第四十三条　公共图书馆应当将本馆的服务范围、服务指南、开放时间、收费项目及标准等事项在图书馆入口处、馆内显著位置公示，中心馆、区域总馆还应当在其网站上公示。
因故变更开放时间或者闭馆的，除遇不可抗力和意外事件外，应当提前七日公示。
提前量 · 「提前七日」
-/
def check_c0555304d246_43 := leadDifference 7
theorem rule_c0555304d246_43 (actual : Nat) : check_c0555304d246_43 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_c0555304d246_43 6, check_c0555304d246_43 7, check_c0555304d246_43 8) = (-1, 0, 1) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第八条　市交通行政主管部门在制定公共汽车电车专项规划草案和公共汽车电车客运服务设施建设计划草案的过程中，应当采取论证会、听证会或者其他方式征求专家和公众的意见。形成草案后，应当将草案向社会公示，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_ac70a1a9a5c4_8 := floorMet 30
theorem rule_ac70a1a9a5c4_8 (actual : Nat) : check_ac70a1a9a5c4_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ac70a1a9a5c4_8 29, check_ac70a1a9a5c4_8 30, check_ac70a1a9a5c4_8 31) = (false, true, true) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第十七条　交通行政主管部门应当将公共汽车电车线路设置、调整计划草案向社会公示，听取公众意见，公示时间不得少于三十日，并在组织实施二十日前向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_ac70a1a9a5c4_17 := floorMet 30
theorem rule_ac70a1a9a5c4_17 (actual : Nat) : check_ac70a1a9a5c4_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ac70a1a9a5c4_17 29, check_ac70a1a9a5c4_17 30, check_ac70a1a9a5c4_17 31) = (false, true, true) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十一条　交通行政主管部门在实施监督检查等行政执法时，执法人员不得少于两人。
交通行政主管部门的执法人员在执行职务时，应当使用文明用语，出示交通行政执法证件，不得侵害当事人的合法权益、辱骂或者威胁当事人、违法损毁当事人的证件或者物品。
数量下限 · 「不得少于两人」
-/
def check_ac70a1a9a5c4_51 := floorMet 2
theorem rule_ac70a1a9a5c4_51 (actual : Nat) : check_ac70a1a9a5c4_51 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ac70a1a9a5c4_51 1, check_ac70a1a9a5c4_51 2, check_ac70a1a9a5c4_51 3) = (false, true, true) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第十一条　市园林行政主管部门组织制定公园建设与保护专项规划时，应当通过座谈会、论证会、听证会等方式征求专家和公众的意见，专项规划草案公示的时间不得少于三十日。市园林行政主管部门应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_7f49e8eb3eca_11 := floorMet 30
theorem rule_7f49e8eb3eca_11 (actual : Nat) : check_7f49e8eb3eca_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7f49e8eb3eca_11 29, check_7f49e8eb3eca_11 30, check_7f49e8eb3eca_11 31) = (false, true, true) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第二十二条　确需临时占用公园用地或者砍伐、迁移、修剪公园树木的，应当按照《广州市绿化条例》有关规定办理审批手续。
临时占用公园用地或者砍伐、迁移、修剪公园树木的，施工单位应当提前三日在施工现场的显著位置设立告示牌，施工结束后应当及时取消告示牌。
提前量 · 「提前三日」
-/
def check_7f49e8eb3eca_22 := leadDifference 3
theorem rule_7f49e8eb3eca_22 (actual : Nat) : check_7f49e8eb3eca_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7f49e8eb3eca_22 2, check_7f49e8eb3eca_22 3, check_7f49e8eb3eca_22 4) = (-1, 0, 1) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第三十条　公园内进行喷药、高空绿化修剪等养护作业时应当避开游人集中的时间和区域，公园管理机构应当提前一天在作业场所设置告示牌，并采取设置围栏、警示标志等有效的安全防范措施。
提前量 · 「提前一天」
-/
def check_7f49e8eb3eca_30 := leadDifference 1
theorem rule_7f49e8eb3eca_30 (actual : Nat) : check_7f49e8eb3eca_30 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_7f49e8eb3eca_30 0, check_7f49e8eb3eca_30 1, check_7f49e8eb3eca_30 2) = (-1, 0, 1) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第三十三条　利用公园场地或者设施临时举办展览、宣传、演出、影视剧拍摄、商业摄影等活动的，应当符合安全管理许可等有关规定，并与公园管理机构签订协议，在指定范围和时间内进行，不得破坏公园设施和景观，不得影响正常游园秩序。举办活动的时间一般不得超过三十日。公园管理机构应当在公园内显著位置公告举办活动的性质、时间和范围。
禁止租用政府管理的公园场地或者设施开展营利性活动。
数量上限 · 「不得超过三十日」
-/
def check_7f49e8eb3eca_33 := ceilingMet 30
theorem rule_7f49e8eb3eca_33 (actual : Nat) : check_7f49e8eb3eca_33 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_7f49e8eb3eca_33 29, check_7f49e8eb3eca_33 30, check_7f49e8eb3eca_33 31) = (true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第三十八条　实行封闭管理的公园应当每日定时开放，每日开放时间一般不得少于十小时，具体开放时间由公园管理机构按季节确定，报园林行政主管部门备案，并在公园入口的显著位置设置告示牌。
因施工作业等特殊情况需要闭园超过二十四小时的，公园管理机构应当在闭园前三日报告园林行政主管部门并通过新闻媒体向社会公告、在公园入口的显著位置设置告示牌；因抢险救灾等紧急情况闭园的，应当在闭园后两小时内报告园林行政主管部门，并在公园入口的显著位置设置告示牌。
数量下限 · 「不得少于十小时」
-/
def check_7f49e8eb3eca_38 := floorMet 10
theorem rule_7f49e8eb3eca_38 (actual : Nat) : check_7f49e8eb3eca_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_7f49e8eb3eca_38 9, check_7f49e8eb3eca_38 10, check_7f49e8eb3eca_38 11) = (false, true, true) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第五十七条　市、区人民政府应当加大对养老服务的财政投入，将养老服务资金纳入年度预算，市、区两级用于社会福利事业的彩票公益金应当按照不低于百分之六十的比例用于支持发展养老服务，并随老年人口的变化进行相应调整。
区级财政按照不低于市确定的资助标准保障养老服务组织正常运作经费。
比例下限 · 「不低于百分之六十」
-/
def check_9082bdd79955_57 := fractionMin 60 100
theorem rule_9082bdd79955_57 (total part : Nat) :
    check_9082bdd79955_57 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9082bdd79955_57 100 59, check_9082bdd79955_57 100 60, check_9082bdd79955_57 100 61, check_9082bdd79955_57 0 0, check_9082bdd79955_57 100 101) =
    (false, true, true, false, false) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第六十四条　市、区人民政府应当每月为本市户籍年满七十周岁的老年人发放长寿保健金。
年满周岁 · 「年满七十周岁」
-/
def check_9082bdd79955_64 := floorMet 70
theorem rule_9082bdd79955_64 (actual : Nat) : check_9082bdd79955_64 actual = true ↔ 70 - actual = 0 :=
  floor_gap 70 actual
example : (check_9082bdd79955_64 69, check_9082bdd79955_64 70, check_9082bdd79955_64 71) = (false, true, true) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第七十一条　养老服务组织在申请资助、接受核查时，应当提供真实、有效、完备的数据、资料和凭证，如有弄虚作假、骗取资助的行为，由有关部门取消其已受资助，向社会公布，五年内本市财政资金不得对其进行同类资助，对已经拨付的资助资金予以追缴，并可以处以骗取补贴、补助、奖励金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_9082bdd79955_71 := scaledBand 1 3
theorem rule_9082bdd79955_71 (base paid : Nat) :
    check_9082bdd79955_71 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9082bdd79955_71 101 100, check_9082bdd79955_71 101 101, check_9082bdd79955_71 101 303, check_9082bdd79955_71 101 304, check_9082bdd79955_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第七十二条　养老服务组织挪用资助资金，以及不符合国家、省、市有关要求或者违反资助协议规定使用资助资金的，由有关部门取消其已受资助，向社会公布，五年内本市财政资金不得对其进行同类资助，对已经拨付的资助资金予以追缴，并可以处以补贴、补助、奖励金额一倍以上三倍以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_9082bdd79955_72 := scaledBand 1 3
theorem rule_9082bdd79955_72 (base paid : Nat) :
    check_9082bdd79955_72 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9082bdd79955_72 101 100, check_9082bdd79955_72 101 101, check_9082bdd79955_72 101 303, check_9082bdd79955_72 101 304, check_9082bdd79955_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第十条　定期会议召开前，三方协商会议办公室应当组织三方成员议定会议议题，并在会议召开的十五日前将会议议题和相关材料印发与会人员。在定期会议上，各方还应当通报履行本规定第八条规定职责的情况。
临时会议召开前，三方协商会议办公室应当将会议议题和相关材料提前三日印发与会人员。
三方协商会议办公室应当在会议召开前将会议议题在劳动行政主管部门网站上公布。
提前量 · 「提前三日」
-/
def check_a711f98c7327_10 := leadDifference 3
theorem rule_a711f98c7327_10 (actual : Nat) : check_a711f98c7327_10 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_a711f98c7327_10 2, check_a711f98c7327_10 3, check_a711f98c7327_10 4) = (-1, 0, 1) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第三十五条　博物馆举办陈列展览，应当坚持公益性的原则，突出科学性和知识性，增强观赏性和互动性，注重挖掘藏品文化内涵，提高陈列展览的服务水平。
博物馆举办陈列展览应当提供准确、规范的文字说明。
博物馆应当定期举办临时展览，其中利用或者主要利用市级财政性资金设立的博物馆每年举办的临时展览不少于四次，利用或者主要利用区级财政性资金设立的博物馆每年举办的临时展览不少于两次。
数量下限 · 「不少于四次」
-/
def check_a7d4bffbd845_35 := floorMet 4
theorem rule_a7d4bffbd845_35 (actual : Nat) : check_a7d4bffbd845_35 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_a7d4bffbd845_35 3, check_a7d4bffbd845_35 4, check_a7d4bffbd845_35 5) = (false, true, true) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第三十八条　利用或者主要利用市、区级财政性资金设立的博物馆应当免费开放，但因保护文物建筑、遗址等的除外。
博物馆未实行免费开放的，应当按照国家有关规定对特殊群体实行免费或者其他优惠。
国有博物馆全年向社会开放时间不得少于十个月，且每周开放时间不得少于四十八小时，但因不可抗力的除外。非国有博物馆开放时间按照国家和省的有关规定执行。
数量下限 · 「不得少于十个月」
-/
def check_a7d4bffbd845_38 := floorMet 10
theorem rule_a7d4bffbd845_38 (actual : Nat) : check_a7d4bffbd845_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a7d4bffbd845_38 9, check_a7d4bffbd845_38 10, check_a7d4bffbd845_38 11) = (false, true, true) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第三十九条　博物馆应当将本馆的服务指南、开放时间、义务讲解时间、收费项目和标准、参观人员须知等事项在博物馆入口处、馆内显著位置和本馆网站上进行公布。
博物馆变更开放时间的，应当提前七日公示，但因不可抗力的除外。
提前量 · 「提前七日」
-/
def check_a7d4bffbd845_39 := leadDifference 7
theorem rule_a7d4bffbd845_39 (actual : Nat) : check_a7d4bffbd845_39 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_a7d4bffbd845_39 6, check_a7d4bffbd845_39 7, check_a7d4bffbd845_39 8) = (-1, 0, 1) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第六条　市人民政府建立市规划委员会制度。市、区人民政府和市人民政府派出机构进行国土空间规划决策时，应当将市规划委员会的审议意见作为首要参考。当决策意见与审议意见不一致时，市、区人民政府或者市人民政府派出机构应当暂缓决策，在进一步组织论证后方可决策。
市规划委员会由市人民政府及其职能部门代表、专家、人大代表、政协委员和公众代表组成。其中，专家、人大代表、政协委员和公众代表委员人数应当超过委员总数的二分之一。
市规划委员会会议有三分之二以上的委员出席，始得举行。出席会议的专家、人大代表、政协委员和公众代表委员人数不得少于参会委员的二分之一。会议议题须有市规划委员会应到会委员的二分之一以上赞成方可通过。与会人员的意见应当如实记录，不同意见一并上报。
市规划委员会的产生、任期和议事规则由市人民政府另行制定，并报省人民政府备案。市规划委员会日常工作由市规划和自然资源行政主管部门承担。
比例下限 · 「三分之二以上」
-/
def check_394abda6a156_6 := fractionMin 2 3
theorem rule_394abda6a156_6 (total part : Nat) :
    check_394abda6a156_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_394abda6a156_6 3 1, check_394abda6a156_6 3 2, check_394abda6a156_6 3 3, check_394abda6a156_6 0 0, check_394abda6a156_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第十条　国土空间规划报送审批前，组织编制机关应当采取座谈会、论证会、听证会或者其他方式征求专家和公众意见，依法发布公告公开征求社会意见，公告时间不得少于三十日，但法律、法规规定不得公开的内容除外。组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及其理由。
国土空间规划获批准后，组织编制机关应当依法向社会公布，方便公众查询，强化社会监督，但法律、行政法规规定不得公开的内容除外。
组织编制机关按照本条第一款、第二款规定公开征求社会意见和公布规划时，应当同步编制和发布便于公众理解的规划版本。
数量下限 · 「不得少于三十日」
-/
def check_394abda6a156_10 := floorMet 30
theorem rule_394abda6a156_10 (actual : Nat) : check_394abda6a156_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_394abda6a156_10 29, check_394abda6a156_10 30, check_394abda6a156_10 31) = (false, true, true) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第十八条　控制性详细规划由市规划和自然资源行政主管部门组织编制，经市规划委员会审议，报市人民政府批准后公布实施，报本级人民代表大会常务委员会和上一级人民政府备案。
特殊类型详细规划由市规划和自然资源行政主管部门会同相关部门组织编制，经市规划委员会审议，报市人民政府批准后公布实施。国家和省对特殊类型详细规划编制、审批另有规定的，从其规定。
根据国家、省、市要求，编制控制性详细规划和特殊类型详细规划需要开展环境影响评价、社会稳定风险评估等专项评估的，应当在规划提交市规划委员会审议前组织开展。
村庄规划根据需要统筹编制。编制村庄规划应当在村内公示不少于三十日，经村民会议或者村民代表会议讨论通过后报区人民政府批准。
数量下限 · 「不少于三十日」
-/
def check_394abda6a156_18 := floorMet 30
theorem rule_394abda6a156_18 (actual : Nat) : check_394abda6a156_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_394abda6a156_18 29, check_394abda6a156_18 30, check_394abda6a156_18 31) = (false, true, true) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第四十八条　审批机关在受理规划许可申请后，应当将有关申请在政府信息网站予以公开。
许可事项涉及他人重大利益的，审批机关应当在作出决定前将许可内容、申请人和利害关系人享有的权利等事项，书面告知申请人，并通过在审批机关门户网站、建设项目现场和建设项目所在地的村民委员会、居民委员会公示的方式告知利害关系人，公示时间不得少于十日，法律、法规另有规定的除外。
公示期间申请人、利害关系人等对许可内容提出异议的，审批机关应当及时采取座谈会、论证会或者听证会等方式听取各方意见，属于直接关系他人重大利益的，应当告知许可申请人和利害关系人享有要求听证的权利。属于依法应当听证的许可事项，审批机关应当向社会公告并按照规定举行听证。
公开举行听证的，审批机关应当邀请属地司法行政部门、行业主管部门、人大代表、政协委员、专家、有关社会团体或者其他具备专业技术水平的第三方机构参加听证、担任听证员或者主持听证会，与许可事项存在利害关系应当回避的除外。
数量下限 · 「不得少于十日」
-/
def check_394abda6a156_48 := floorMet 10
theorem rule_394abda6a156_48 (actual : Nat) : check_394abda6a156_48 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_394abda6a156_48 9, check_394abda6a156_48 10, check_394abda6a156_48 11) = (false, true, true) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第二十七条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体市人大代表的过半数通过。
过半数 · 「过半数」
-/
def check_c864b564e634_27 := moreThanHalf
theorem rule_c864b564e634_27 (total yes : Nat) :
    check_c864b564e634_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c864b564e634_27 6 3, check_c864b564e634_27 6 4, check_c864b564e634_27 5 3, check_c864b564e634_27 5 6, check_c864b564e634_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第四十一条　征求意见可以采取召开座谈会、论证会、听证会，实地调研，委托社情民意调查机构调查以及在本行政区域发行的报纸或者互联网上公布征求意见等多种形式。召开座谈会、论证会或者进行实地调研等，常务委员会有关工作委员会可以根据情况向新闻媒体和公众开放。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
常务委员会有关工作委员会应当将收集的各方面对法规草案的意见整理后印发常务委员会会议。其中，常务委员会立法顾问的意见单独印发会议，其他各方面意见可以综合整理印发会议。
数量下限 · 「不少于三十日」
-/
def check_c864b564e634_41 := floorMet 30
theorem rule_c864b564e634_41 (actual : Nat) : check_c864b564e634_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c864b564e634_41 29, check_c864b564e634_41 30, check_c864b564e634_41 31) = (false, true, true) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第五十一条　地方性法规草案表决稿、废止或者修改决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c864b564e634_51 := moreThanHalf
theorem rule_c864b564e634_51 (total yes : Nat) :
    check_c864b564e634_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c864b564e634_51 6 3, check_c864b564e634_51 6 4, check_c864b564e634_51 5 3, check_c864b564e634_51 5 6, check_c864b564e634_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第五十六条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_c864b564e634_56 := moreThanHalf
theorem rule_c864b564e634_56 (total yes : Nat) :
    check_c864b564e634_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c864b564e634_56 6 3, check_c864b564e634_56 6 4, check_c864b564e634_56 5 3, check_c864b564e634_56 5 6, check_c864b564e634_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文
第二十一条　城中村改造项目涉及土地征收的，区人民政府应当对土地的位置、权属、地类、面积以及村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况按规定进行土地现状调查，调查结果应当由拟征收的土地所有权人、使用权人签字确认。
个别土地所有权人、使用权人因客观原因无法确认或者拒不确认的，区人民政府应当在调查结果中注明原因，申请公证机构对调查行为和调查结果进行证据保全，并在拟征收土地所在的镇街和村、村民小组范围内公示，时间不少于十个工作日。公示期间有异议的，应当及时核查处理。
数量下限 · 「不少于十个工作日」
-/
def check_b0f3d1000090_21 := floorMet 10
theorem rule_b0f3d1000090_21 (actual : Nat) : check_b0f3d1000090_21 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b0f3d1000090_21 9, check_b0f3d1000090_21 10, check_b0f3d1000090_21 11) = (false, true, true) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第十五条　城市管理综合执法人员在调查、检查、收集证据和实施行政强制时不得少于两人，并向当事人或者有关人员出示行政执法证件。
数量下限 · 「不得少于两人」
-/
def check_cc21165aaf13_15 := floorMet 2
theorem rule_cc21165aaf13_15 (actual : Nat) : check_cc21165aaf13_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cc21165aaf13_15 1, check_cc21165aaf13_15 2, check_cc21165aaf13_15 3) = (false, true, true) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十五条　城市管理综合执法机关实施查封、扣押的期限不得超过三十日；情况复杂的，经机关负责人批准，可以延长三十日。城市管理综合执法机关在法定期限内未作出处理决定的，查封、扣押措施自动解除。
违法行为不成立或者不再需要采取查封、扣押措施的，城市管理综合执法机关应当立即解除查封、扣押措施。
对违法事实清楚，依法应当没收的工具和其他物品，予以没收；法律、行政法规规定应当销毁的，依法销毁。
数量上限 · 「不得超过三十日」
-/
def check_cc21165aaf13_25 := ceilingMet 30
theorem rule_cc21165aaf13_25 (actual : Nat) : check_cc21165aaf13_25 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_cc21165aaf13_25 29, check_cc21165aaf13_25 30, check_cc21165aaf13_25 31) = (true, true, false) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第十六条　配备校车的学校和校车服务提供者应当按照国家、省、市的有关规定建立健全校车安全管理制度，配备安全管理人员，加强校车安全维护，每学期对校车驾驶人进行安全教育，组织校车驾驶人学习道路交通安全法律法规以及安全防范、应急处置和应急救援知识，保障学生乘坐校车安全。
校车应当统一安装实时监控车辆机械性能、电气性能、行驶路线、行驶速度以及车载人员等的装置，并与全市统一的校车动态信息监管平台互联互通，实现车况、偏航实时预警。监控记录保存时限不少于三十日；涉及安全事故的，监控记录保存时限不少于三年。
学校应当将校车驾驶人、随车照管人员的姓名、联系方式等信息，以及校车的发车和到达各接送站点的运行信息告知学生监护人。
校车应当按照许可的路线、停靠站点等事项运营，确需变更许可事项的，应当按照规定程序办理。
禁止使用未取得校车标牌的车辆提供校车服务。禁止借用、冒用、盗用和伪造、变造校车标牌。
数量下限 · 「不少于三十日」
-/
def check_ae4730b3c2da_16 := floorMet 30
theorem rule_ae4730b3c2da_16 (actual : Nat) : check_ae4730b3c2da_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ae4730b3c2da_16 29, check_ae4730b3c2da_16 30, check_ae4730b3c2da_16 31) = (false, true, true) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第十三条　生产经营单位主要负责人应当依法履行安全生产管理职责，定期研究解决安全生产重大问题，每年至少一次向职工代表大会或者职工大会报告安全生产情况。
数量下限 · 「至少一次」
-/
def check_bf01e52da037_13 := floorMet 1
theorem rule_bf01e52da037_13 (actual : Nat) : check_bf01e52da037_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bf01e52da037_13 0, check_bf01e52da037_13 1, check_bf01e52da037_13 2) = (false, true, true) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第十一条　用人单位职工大会应当有全体职工三分之二以上参加方可召开。职工代表大会应当有全体职工代表三分之二以上参加方可召开，其中女职工代表的比例应当与本单位女职工占职工总数的比例相适应。
职工大会或者职工代表大会进行选举和依照法律、法规规定审议通过重大事项，应当采用无记名投票方式进行表决，经全体职工或者全体职工代表过半数通过。
规模较大、人数众多、工作地点分散、工作时间不一致、职工代表难以集中的用人单位，不涉及无记名投票的事项，可以通过电视电话会议、网络视频会议等方式召开会议，可以通过网络进行表决。
过半数 · 「过半数」
-/
def check_74b8b6e1b7e0_11 := moreThanHalf
theorem rule_74b8b6e1b7e0_11 (total yes : Nat) :
    check_74b8b6e1b7e0_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_74b8b6e1b7e0_11 6 3, check_74b8b6e1b7e0_11 6 4, check_74b8b6e1b7e0_11 5 3, check_74b8b6e1b7e0_11 5 6, check_74b8b6e1b7e0_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第十三条　基层工会委员会任期届满前一个月内应当完成换届选举。因特殊情况需要提前或者延期换届选举的，应当报上级工会批准。延期换届选举的期限一般不超过六个月。
企业改制、转制的，企业工会应当自企业改制、转制完成之日起六个月内选举产生新的工会委员会。
工会委员会成员、经费审查委员会成员缺位时应当自缺位之日起三个月内完成补选。
数量上限 · 「不超过六个月」
-/
def check_74b8b6e1b7e0_13 := ceilingMet 6
theorem rule_74b8b6e1b7e0_13 (actual : Nat) : check_74b8b6e1b7e0_13 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_74b8b6e1b7e0_13 5, check_74b8b6e1b7e0_13 6, check_74b8b6e1b7e0_13 7) = (true, true, false) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十一条　巡游出租汽车运力指标根据全市巡游出租汽车运力指标计划，通过服务质量招标等公开、公平的方式无偿投放。运营区域为全市范围的巡游出租汽车运力指标，由市交通行政主管部门负责投放；运营区域为花都区、番禺区、南沙区、从化区、增城区的巡游出租汽车运力指标，由所在区的交通行政主管部门经本级人民政府批准后投放，并报市交通行政主管部门备案。
通过服务质量招标方式投放的，投标者应当具备本市巡游出租汽车《道路运输经营许可证》；尚未具备本市巡游出租汽车《道路运输经营许可证》的，应当有三十辆以上可以用于巡游出租汽车客运的车辆或者相应的车辆购置金。
巡游出租汽车运力指标的期限不超过五年。
数量上限 · 「不超过五年」
-/
def check_78c65d315673_11 := ceilingMet 5
theorem rule_78c65d315673_11 (actual : Nat) : check_78c65d315673_11 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_78c65d315673_11 4, check_78c65d315673_11 5, check_78c65d315673_11 6) = (true, true, false) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第二十条　取得《巡游出租汽车驾驶员证》，应当具备下列条件：
（一）年龄未满六十五周岁；
（二）自申请之日起前三年内无被吊销《巡游出租汽车驾驶员证》的记录；
（三）具有本市公安机关核发的机动车相应准驾车型的驾驶证和三年以上驾驶经历；
（四）经市交通行政主管部门考试合格；
（五）无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（六）无暴力犯罪记录；
（七）法律、法规规定的其他条件。
取得《巡游出租汽车驾驶员证》的驾驶员，应当按照规定办理注册后，方可从事巡游出租汽车客运服务。
未满周岁 · 「未满六十五周岁」
-/
def check_78c65d315673_20 := younger 65
theorem rule_78c65d315673_20 (actual : Nat) : check_78c65d315673_20 actual = true ↔ 0 < 65 - actual :=
  younger_gap 65 actual
example : (check_78c65d315673_20 64, check_78c65d315673_20 65, check_78c65d315673_20 66) = (true, false, false) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文
第六十一条　幼儿园招收不满三周岁幼儿的保育教育，参照适用本条例有关幼儿保育教育的规定。
幼儿园以外的其他幼儿教育机构开展婴幼儿托育服务和早期教育，按照国家、省和市有关规定执行。
按照外籍人员子女学校相关规定举办的幼儿园从其规定执行。
未满周岁 · 「不满三周岁」
-/
def check_9d783a2744d0_61 := younger 3
theorem rule_9d783a2744d0_61 (actual : Nat) : check_9d783a2744d0_61 actual = true ↔ 0 < 3 - actual :=
  younger_gap 3 actual
example : (check_9d783a2744d0_61 2, check_9d783a2744d0_61 3, check_9d783a2744d0_61 4) = (true, false, false) := by decide

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文
第七条　从事房地产中介服务业务，应当设立相应的中介服务机构。
设立房地产中介服务机构应当具备以下条件：
（一）有自己的名称和组织机构；
（二）有不少于十五平方米的固定服务场所；
（三）注册资金不少于三十万元，仅从事咨询业务的，注册资金不少于十万元；
（四）有房地产中介服务相应职业资格证书的人员不少于三人，其中从事房地产经纪业务的，还应当有持有《中华人民共和国房地产经纪人执业资格证书》的人员。
数量下限 · 「不少于三人」
-/
def check_b8ecd6139c28_7 := floorMet 3
theorem rule_b8ecd6139c28_7 (actual : Nat) : check_b8ecd6139c28_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b8ecd6139c28_7 2, check_b8ecd6139c28_7 3, check_b8ecd6139c28_7 4) = (false, true, true) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文
第十八条　新建、改建、扩建的房屋建筑工程及相关装饰装修工程，由建设单位按照规定实施白蚁预防处理。
建设单位在工程开工前应当与白蚁防治单位签订白蚁预防合同。白蚁预防包治期限不得低于十五年，自房屋建筑工程竣工联合验收通过之日起计算；超出包治期限发生蚁害的，由房屋使用安全责任人承担白蚁防治责任。
区住房城乡建设行政主管部门应当对自建房白蚁预防提供技术支持和指导。
数量下限 · 「不得低于十五年」
-/
def check_f9097eda5949_18 := floorMet 15
theorem rule_f9097eda5949_18 (actual : Nat) : check_f9097eda5949_18 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f9097eda5949_18 14, check_f9097eda5949_18 15, check_f9097eda5949_18 16) = (false, true, true) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文
第三十四条　城市危险房屋存在下列情形之一，区住房城乡建设行政主管部门应当及时实施代管并进行治理：
（一）房屋权属不明晰，无法确定房屋使用安全责任人的；
（二）所有权人死亡且无法确定继承人作为房屋使用安全责任人的；
（三）所有权人下落不明且无合法财产代管人履行房屋使用安全责任的。
区住房城乡建设行政主管部门实施代管前应当发布公告，公告期限不得少于三十日。在公告期限内收到异议的，应当予以复核；公告期间内没有收到异议或者经复核异议不成立的，作出代管决定。公告期间和异议复核期间房屋出现危险情形需要立即治理的，可以同时进行治理。
农村危险房屋无法确定房屋使用安全责任人的，区人民政府应当及时采取必要的安全防护措施；可能危及公共安全的，应当组织开展危险房屋治理。
数量下限 · 「不得少于三十日」
-/
def check_f9097eda5949_34 := floorMet 30
theorem rule_f9097eda5949_34 (actual : Nat) : check_f9097eda5949_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f9097eda5949_34 29, check_f9097eda5949_34 30, check_f9097eda5949_34 31) = (false, true, true) := by decide

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文
第八条　进驻政务服务中心的相关单位，应当选派熟悉业务、经验丰富、胜任其职的人员进驻政务服务中心工作。派驻人员数量应当与政务服务工作量相匹配，出现业务量临时性激增时应当及时增加派驻人员。派驻人员接受同级政务服务管理部门和派出单位的双重管理。政务服务管理部门负责派驻人员的日常管理、服务规范，并对其年度考核等次提出建议。
政务服务管理部门对不符合前款规定的派驻人员可以要求派出单位更换，派出单位应当按照要求予以更换。派驻人员在政务服务中心工作时间一般不少于两年。
进驻政务服务中心的相关单位应当在派驻人员中指定首席事务代表，代表本单位履行审批、督办政务服务事项，组织、协调政务服务事项联合办理，管理派驻人员等职责。
政务服务管理部门应当全时段关注办理事项等候时间，当办理事项超过合理时间或者排队人数过多时，应当及时查明原因，督促改进。
数量下限 · 「不少于两年」
-/
def check_8965c6c24b5d_8 := floorMet 2
theorem rule_8965c6c24b5d_8 (actual : Nat) : check_8965c6c24b5d_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8965c6c24b5d_8 1, check_8965c6c24b5d_8 2, check_8965c6c24b5d_8 3) = (false, true, true) := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文
第五十九条　违反本条例第四十条第二款规定，旅游经营者未取得服务质量资质等级标志而擅自使用资质等级标志、称谓进行广告宣传或者经营活动的，由旅游行政主管部门责令限期改正，没收违法所得，并处违法所得一倍以上五倍以下的罚款；逾期不改正的，责令停业整顿。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_f7b9a5611aae_59 := scaledBand 1 5
theorem rule_f7b9a5611aae_59 (base paid : Nat) :
    check_f7b9a5611aae_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f7b9a5611aae_59 101 100, check_f7b9a5611aae_59 101 101, check_f7b9a5611aae_59 101 505, check_f7b9a5611aae_59 101 506, check_f7b9a5611aae_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文
第二十五条　开展智能网联汽车创新应用活动的企业，应当保证汽车车载设备按照规定连续、完整记录和存储汽车事故或者故障发生前后有关位置、运行状态、驾驶模式、车内外视频等数据，数据存储期不少于三十日。
开展智能网联汽车创新应用活动的企业应当在工业和信息化、交通运输等有关部门全程参与下，对责任事故过程进行技术分析，形成事故分析报告，及时报送公安机关交通管理部门，并保存不少于一年。
数量下限 · 「不少于三十日」
-/
def check_892ede9c75cb_25 := floorMet 30
theorem rule_892ede9c75cb_25 (actual : Nat) : check_892ede9c75cb_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_892ede9c75cb_25 29, check_892ede9c75cb_25 30, check_892ede9c75cb_25 31) = (false, true, true) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第二十六条　学校、幼儿园在开展体育锻炼和户外活动时，应当对患有心脏病、哮喘、癫痫等特定疾病或者有过敏等特异体质的未成年学生给予特别关注和照顾。
学校应当保证未成年学生在校期间每天参加不少于一小时的户外体育锻炼，因天气、突发事件等原因不适宜进行户外体育锻炼的除外。
数量下限 · 「不少于一小时」
-/
def check_d166b0c88325_26 := floorMet 1
theorem rule_d166b0c88325_26 (actual : Nat) : check_d166b0c88325_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d166b0c88325_26 0, check_d166b0c88325_26 1, check_d166b0c88325_26 2) = (false, true, true) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第三十七条　任何单位和个人发现有下列情形之一的，有权予以劝阻、制止或者向相关管理部门报告：
（一）发现未成年人流浪街头的，向民政或者公安行政管理部门报告；
（二）发现用人单位非法招用未满十六周岁的未成年人的，向人力资源和社会保障管理部门报告；
（三）发现适龄未成年人未接受义务教育的，向教育管理部门报告；
（四）发现校车存在超载等不符合安全标准情形的，向教育或者公安管理部门报告；
（五）发现本规定第三十八条规定情形的，向公安机关报告；
（六）发现其他侵害未成年人合法权益行为的，向相关管理部门报告。
发现前款规定情形的，也可以通过未成年人保护综合服务平台向未成年人保护委员会反映或者举报。
未满周岁 · 「未满十六周岁」
-/
def check_d166b0c88325_37 := younger 16
theorem rule_d166b0c88325_37 (actual : Nat) : check_d166b0c88325_37 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_d166b0c88325_37 15, check_d166b0c88325_37 16, check_d166b0c88325_37 17) = (true, false, false) := by decide

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文
第六条　森林公园应当具备以下条件：
（一）符合森林公园建设与发展规划；
（二）面积不少于一百公顷、森林覆盖率不低于百分之七十，但是城区和有特殊保护、开发价值的地域除外；
（三）森林、林木、林地权属清楚、界线明确；
（四）风景资源质量等级达到国家规定的森林公园风景资源质量等级评定三级标准以上；
（五）可行性报告获得论证通过；
（六）有相应的管理组织和技术、管理人员；
（七）法律、法规规定的其他条件。
比例下限 · 「不低于百分之七十」
-/
def check_0b64f3448075_6 := fractionMin 70 100
theorem rule_0b64f3448075_6 (total part : Nat) :
    check_0b64f3448075_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_0b64f3448075_6 100 69, check_0b64f3448075_6 100 70, check_0b64f3448075_6 100 71, check_0b64f3448075_6 0 0, check_0b64f3448075_6 100 101) =
    (false, true, true, false, false) := by decide

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文
第十四条　大型商业综合体的所有人、使用人或者管理人应当履行下列消防安全职责：
（一）组建消防安全专业管理团队，并及时向所在地消防救援机构备案，消防安全专业管理团队应当配备注册消防工程师；
（二）每季度至少组织一次全面的防火安全检查，排查消防安全风险隐患并组织整改；
（三）每半年至少组织员工、商户开展一次火灾扑救、应急疏散演练等消防安全培训；
（四）建筑面积二十万平方米以上不足五十万平方米的，应当至少设置两个微型消防站，微型消防站每班灭火处置人员安排不少于六人；建筑面积五十万平方米以上的，应当建立单位专职消防队；
（五）法律、法规规定的其他消防安全职责。
数量下限 · 「不少于六人」
-/
def check_6ed59a425910_14 := floorMet 6
theorem rule_6ed59a425910_14 (actual : Nat) : check_6ed59a425910_14 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_6ed59a425910_14 5, check_6ed59a425910_14 6, check_6ed59a425910_14 7) = (false, true, true) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第二十一条　设立市级、区级湿地公园的，应当分别向市、区林业行政主管部门提交下列材料：
（一）拟建湿地公园的总体规划；
（二）湿地资源的图表、影像等资料；
（三）妥善处理相关权利人合法权益的方案；
（四）土地权属清晰、相关权利人无争议的证明材料；
（五）拟建湿地公园的管理机构及技术、人员配置情况等说明材料。
市、区林业行政主管部门收到材料后，应当征求同级规划和自然资源、生态环境、水务、城乡建设等部门的意见，听取湿地保护专家委员会的意见，并在湿地所在地的村（居）民委员会进行公示，公示期不少于十五日。对符合条件的，市、区林业行政主管部门应当依法提请本级人民政府批准设立。
市级或者区级湿地公园的撤销及其性质、范围、界线的调整或者改变，应当报原批准的人民政府批准。
数量下限 · 「不少于十五日」
-/
def check_67d15eb20b3b_21 := floorMet 15
theorem rule_67d15eb20b3b_21 (actual : Nat) : check_67d15eb20b3b_21 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_67d15eb20b3b_21 14, check_67d15eb20b3b_21 15, check_67d15eb20b3b_21 16) = (false, true, true) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第四十七条　海珠湿地建设控制区内的建设项目应当符合海珠湿地控制性详细规划，与海珠湿地景观和生态环境相协调，建筑整体呈前低后高空间布局，并按照规划建设相应的城市风廊、绿廊。禁止建设破坏景观、污染环境、阻塞交通、破坏生态环境和危及防火安全的工程项目。
建设控制区内新建的建筑物、构筑物，临湿地界面一线建筑高度不超过十五米，二线建筑高度不超过一百米，但因城市标志性建筑建设需要或者海珠湿地控制性详细规划另有规定的除外。
前款所称一线建筑，是指海珠湿地保护范围以外三十米范围内的建筑，二线建筑是指建设控制区内除一线建筑外的其他建筑。
数量上限 · 「不超过十五米」
-/
def check_67d15eb20b3b_47 := ceilingMet 15
theorem rule_67d15eb20b3b_47 (actual : Nat) : check_67d15eb20b3b_47 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_67d15eb20b3b_47 14, check_67d15eb20b3b_47 15, check_67d15eb20b3b_47 16) = (true, true, false) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文
第四十二条　违反本条例规定，用户有下列行为之一的，由燃气管理部门责令限期改正；逾期未改正的，对单位处十万元以下的罚款，对个人处一千元以下的罚款：
（一）违反本条例第二十四条第一款规定，在地下或者半地下建筑物、高层建筑内存储燃气气瓶；
（二）违反本条例第二十四条第三款规定，未将在用气瓶和备用气瓶分开存放，或者未设置符合国家、省要求的专用气瓶间，或者在公共用餐区域、大中型商店建筑内的厨房放置燃气气瓶；
（三）违反本条例第三十三条规定，未按照规定对重大安全隐患进行整改。
罚款上限 · 「十万元以下的罚款」
-/
def check_bec106dd19b2_42 := ceilingMet 10000000
theorem rule_bec106dd19b2_42 (actual : Nat) : check_bec106dd19b2_42 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_bec106dd19b2_42 9999999, check_bec106dd19b2_42 10000000, check_bec106dd19b2_42 10000001) = (true, true, false) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第五十条　镇人民政府、街道办事处应当将物业管理委员会成员的名单、简历等基本情况向全体业主公示，公示期不少于十五日。
公示期间业主对名单有异议的，应当以书面形式实名向镇人民政府、街道办事处提出。经核实异议成立的，镇人民政府、街道办事处应当更换物业管理委员会成员人选并重新公示。公示期满无异议或者异议不成立的，物业管理委员会成立。镇人民政府、街道办事处应当将物业管理委员会成员名单告知全体业主。
物业管理委员会可以持镇人民政府、街道办事处出具的成立证明，向公安机关申请刻制物业管理委员会印章。
数量下限 · 「不少于十五日」
-/
def check_0297df22a88d_50 := floorMet 15
theorem rule_0297df22a88d_50 (actual : Nat) : check_0297df22a88d_50 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_0297df22a88d_50 14, check_0297df22a88d_50 15, check_0297df22a88d_50 16) = (false, true, true) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第八十条　前期物业服务合同或者物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付该期间的物业服务费。
业主大会决定拒绝原物业服务人继续提供服务，或者原物业服务人无法再提供服务的，镇人民政府、街道办事处应当会同区房屋行政主管部门确定临时物业服务人，由临时物业服务人提供保安、保洁、共用设施设备运行等基本物业服务。
提供临时物业服务的，镇人民政府、街道办事处应当将服务内容、服务期限、服务费用等相关内容在物业服务区域内显著位置公示。临时物业服务期限一般不超过六个月，费用由全体业主承担。
临时物业服务期间，居民委员会应当组织业主共同决定后续的物业管理方式。
数量上限 · 「不超过六个月」
-/
def check_0297df22a88d_80 := ceilingMet 6
theorem rule_0297df22a88d_80 (actual : Nat) : check_0297df22a88d_80 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0297df22a88d_80 5, check_0297df22a88d_80 6, check_0297df22a88d_80 7) = (true, true, false) := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第十条　市林业行政主管部门组织编制生态公益林规划时，应当公示规划草案，并采取座谈会、论证会、听证会等形式征求有关部门、基层政府、专家和公众的意见，规划草案公示的时间不得少于十五个工作日。市林业行政主管部门应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于十五个工作日」
-/
def check_94541b94951b_10 := floorMet 15
theorem rule_94541b94951b_10 (actual : Nat) : check_94541b94951b_10 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_94541b94951b_10 14, check_94541b94951b_10 15, check_94541b94951b_10 16) = (false, true, true) := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第十一条　区林业行政主管部门根据生态公益林规划以及有关技术标准和规范，组织界定本行政区域内生态公益林的区划，并报送市林业行政主管部门审核；市属国有林场生态公益林的区划由市林业行政主管部门组织界定。生态公益林的区划界定应当落实到地籍小班。
市、区林业行政主管部门在组织界定生态公益林区划时，应当征得林地所有者和承包者的同意，并在林地所在自然村和村（居）民委员会所在地公示，公示期不得少于十五个工作日。经公示无异议的，应当与林地所有者和承包者签订生态公益林界定书。
生态公益林界定书应当包括经划定的生态公益林的地点、四至、面积、补偿对象、所有者和承包者的权利和义务等内容。
森林、林木、林地经营权已经依法流转的，林地所有者和承包者在签订生态公益林界定书前应当征得经营者的同意。
数量下限 · 「不得少于十五个工作日」
-/
def check_94541b94951b_11 := floorMet 15
theorem rule_94541b94951b_11 (actual : Nat) : check_94541b94951b_11 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_94541b94951b_11 14, check_94541b94951b_11 15, check_94541b94951b_11 16) = (false, true, true) := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第二十七条　生态公益林经济补偿资金用于补偿生态公益林的所有者、承包者或者经营者：
（一）生态公益林未发包和流转的，补偿对象是农村集体经济组织或者国有、集体林（农）场；
（二）依据《中华人民共和国农村土地承包法》承包生态公益林林地的，补偿对象是承包者；
（三）依据合同流转生态公益林经营权的，按照合同约定确定补偿对象；合同未约定的，应当按照公平、合理的原则，由合同当事人协商确定。
补偿对象确定后，区林业行政主管部门应当将补偿对象名单在生态公益林所在自然村和村（居）民委员会所在地公示，公示期不得少于十五个工作日。经公示无异议的，林业行政主管部门、财政部门应当按照有关规定发放生态公益林经济补偿资金。
数量下限 · 「不得少于十五个工作日」
-/
def check_94541b94951b_27 := floorMet 15
theorem rule_94541b94951b_27 (actual : Nat) : check_94541b94951b_27 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_94541b94951b_27 14, check_94541b94951b_27 15, check_94541b94951b_27 16) = (false, true, true) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第二十五条　从事生活垃圾分类收集、运输的单位，应当执行行业规范和操作规程，并遵守下列规定：
（一）根据服务区域内各责任区投放生活垃圾的类别、数量、作业时间等要求，配备相应的收集、运输设备和作业人员，把生活垃圾收集点的垃圾收集、运输至符合规定的生活垃圾转运站、贮存点或者处置场所；
（二）运输车辆应当实行密闭化运输，并在车身清晰地标示所运输生活垃圾的类别标识；
（三）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，不得沿途丢弃、遗撒生活垃圾或者滴漏污水；
（四）转运站的生活垃圾应当密闭存放，存放时间不得超过十二小时；
（五）建立污染物排放监测制度和措施，按照工程技术规范、操作规程处理废水、废气、废渣、噪声等，保持收集、运输设施和周边环境整洁。
数量上限 · 「不得超过十二小时」
-/
def check_b0306e9adc9d_25 := ceilingMet 12
theorem rule_b0306e9adc9d_25 (actual : Nat) : check_b0306e9adc9d_25 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_b0306e9adc9d_25 11, check_b0306e9adc9d_25 12, check_b0306e9adc9d_25 13) = (true, true, false) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第三十六条　违反本条例第十三条第二款规定，屠宰厂（场）无正当理由拒绝屠宰的，由生猪屠宰和生猪产品流通行政主管部门处以五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_03f283a6cda7_36 := ceilingMet 500000
theorem rule_03f283a6cda7_36 (actual : Nat) : check_03f283a6cda7_36 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_03f283a6cda7_36 499999, check_03f283a6cda7_36 500000, check_03f283a6cda7_36 500001) = (true, true, false) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第四十二条　违反本条例第二十五条规定，生猪产品经营者没有在经营场所明示有关信息的，由生猪屠宰和生猪产品流通行政主管部门责令改正，可以根据情节单处或者并处警告或者二百元以下罚款。明示虚假信息的，处以四百元以下罚款。
罚款上限 · 「四百元以下罚款」
-/
def check_03f283a6cda7_42 := ceilingMet 40000
theorem rule_03f283a6cda7_42 (actual : Nat) : check_03f283a6cda7_42 actual = true ↔ actual - 40000 = 0 :=
  ceiling_excess 40000 actual
example : (check_03f283a6cda7_42 39999, check_03f283a6cda7_42 40000, check_03f283a6cda7_42 40001) = (true, true, false) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第四十四条　违反本条例第二十七、二十八条规定，肉菜市场开办者、超市经营者、生猪产品经营者以及生猪批发市场开办者不告知生猪、生猪产品质量安全信息的，由生猪屠宰和生猪产品流通行政主管部门责令限期补报，逾期仍不告知的，处以五千元以下罚款。告知虚假信息的，从重处罚。
罚款上限 · 「五千元以下罚款」
-/
def check_03f283a6cda7_44 := ceilingMet 500000
theorem rule_03f283a6cda7_44 (actual : Nat) : check_03f283a6cda7_44 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_03f283a6cda7_44 499999, check_03f283a6cda7_44 500000, check_03f283a6cda7_44 500001) = (true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第五条　国家机关、企业事业单位、社会团体以及其他组织应当要求本单位的人员规范使用电动自行车，并开展相关法律法规、标准规范等安全教育。
教育部门、学校以及学生的父母或者其他监护人应当要求未满十六周岁的学生不得驾驶电动自行车上道路行驶，加强电动自行车安全教育。
广播、电视、报刊、网络媒体等新闻媒体应当开展电动自行车法律法规、文明出行和道路交通安全、消防安全的公益宣传。
未满周岁 · 「未满十六周岁」
-/
def check_4d4de3aad202_5 := younger 16
theorem rule_4d4de3aad202_5 (actual : Nat) : check_4d4de3aad202_5 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_4d4de3aad202_5 15, check_4d4de3aad202_5 16, check_4d4de3aad202_5 17) = (true, false, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第二十五条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶人年满十六周岁。
（二）按照交通信号通行。
（三）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道的右侧行驶；确须在未设置非机动车道的路肩通过的下车推行。
（四）驾驶人和乘坐人规范佩戴安全头盔。
（五）因非机动车道被占用而无法通行的，可以借用相邻的机动车道行驶，并在驶过被占用路段后，驶回非机动车道。
（六）转弯前，注意瞭望，伸手或者开启转向灯示意；转弯时让直行车辆、行人优先通行；超越前车时不得妨碍被超越车辆正常行驶。
（七）在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，应当开启照明灯光，减速慢行。
（八）法律法规规定的其他通行规定。
年满周岁 · 「年满十六周岁」
-/
def check_4d4de3aad202_25 := floorMet 16
theorem rule_4d4de3aad202_25 (actual : Nat) : check_4d4de3aad202_25 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_4d4de3aad202_25 15, check_4d4de3aad202_25 16, check_4d4de3aad202_25 17) = (false, true, true) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第二十三条　市社会保险行政主管部门应当会同市财政、卫生行政管理部门，根据参保人员参加社会医疗保险的种类、档次、病种、就医的医疗机构等级和社会医疗保险基金收支等情况，适时提出社会医疗保险统筹基金起付标准、支付比例和年（月）度最高支付限额的调整方案，报市人民政府批准后施行。
前款规定的调整方案在报市人民政府批准前，应当征求社会医疗保险公众咨询监督委员会的意见，应当采取论证会、听证会等方式广泛征求社会公众和专家的意见，并通过本市主要媒体向社会公示，说明调整理由和依据，公示期不少于十五天。
数量下限 · 「不少于十五天」
-/
def check_c44b958f285e_23 := floorMet 15
theorem rule_c44b958f285e_23 (actual : Nat) : check_c44b958f285e_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c44b958f285e_23 14, check_c44b958f285e_23 15, check_c44b958f285e_23 16) = (false, true, true) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第三十一条　市社会保险行政主管部门应当会同市财政部门，根据国家和省的有关规定、本市经济社会发展水平、居民年龄构成、收入状况、医疗消费水平和社会医疗保险基金收支等情况，适时提出社会医疗保险缴费标准调整方案，报市人民政府批准后实施。
前款规定的调整方案在报市人民政府批准前，应当征求社会医疗保险公众咨询监督委员会的意见，应当采取论证会、听证会等方式广泛征求社会公众和专家的意见，并通过本市主要媒体向社会公示，说明调整理由和依据，公示期不少于十五天。
数量下限 · 「不少于十五天」
-/
def check_c44b958f285e_31 := floorMet 15
theorem rule_c44b958f285e_31 (actual : Nat) : check_c44b958f285e_31 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c44b958f285e_31 14, check_c44b958f285e_31 15, check_c44b958f285e_31 16) = (false, true, true) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第五十五条　用人单位违反本条例第二十六条规定，未按时足额缴纳职工社会医疗保险费的，由社会保险费征收机构责令限期补缴，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由社会保险费征收机构处以欠缴数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c44b958f285e_55 := scaledBand 1 3
theorem rule_c44b958f285e_55 (base paid : Nat) :
    check_c44b958f285e_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c44b958f285e_55 101 100, check_c44b958f285e_55 101 101, check_c44b958f285e_55 101 303, check_c44b958f285e_55 101 304, check_c44b958f285e_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第五十七条　定点零售药店有本条例第三十八条第二款所列行为之一的，由社会保险行政主管部门责令限期改正，退回骗取的社会医疗保险金，并处以违法行为涉及金额二倍以上五倍以下罚款，由社会保险经办机构按照服务协议予以处理，情节严重的，解除服务协议，由相关行政管理部门依法吊销其直接负责的主管人员和直接责任人员的执业资格。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c44b958f285e_57 := scaledBand 2 5
theorem rule_c44b958f285e_57 (base paid : Nat) :
    check_c44b958f285e_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c44b958f285e_57 101 201, check_c44b958f285e_57 101 202, check_c44b958f285e_57 101 505, check_c44b958f285e_57 101 506, check_c44b958f285e_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第五十八条　用人单位或者个人有本条例第三十九条所列行为之一的，由社会保险行政主管部门责令退回骗取的社会医疗保险金，处以违法行为涉及金额二倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c44b958f285e_58 := scaledBand 2 5
theorem rule_c44b958f285e_58 (base paid : Nat) :
    check_c44b958f285e_58 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c44b958f285e_58 101 201, check_c44b958f285e_58 101 202, check_c44b958f285e_58 101 505, check_c44b958f285e_58 101 506, check_c44b958f285e_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第五十九条　社会保险经办机构以欺诈、伪造证明材料或者其他手段骗取社会医疗保险基金的，由社会保险行政主管部门责令退回骗取的社会医疗保险金，处以违法行为涉及金额的二倍以上五倍以下罚款，由任免机关或者监察机关按照管理权限依法对其直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c44b958f285e_59 := scaledBand 2 5
theorem rule_c44b958f285e_59 (base paid : Nat) :
    check_c44b958f285e_59 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c44b958f285e_59 101 201, check_c44b958f285e_59 101 202, check_c44b958f285e_59 101 505, check_c44b958f285e_59 101 506, check_c44b958f285e_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第十二条　社会工作服务机构应当建立社会工作服务档案管理制度，妥善保管社会工作服务活动的记录和资料，并按照国家、省、市有关规定管理档案，档案的保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_6b7cfa451e48_12 := floorMet 5
theorem rule_6b7cfa451e48_12 (actual : Nat) : check_6b7cfa451e48_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6b7cfa451e48_12 4, check_6b7cfa451e48_12 5, check_6b7cfa451e48_12 6) = (false, true, true) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十条　违反本条例第二条规定，在酒楼、餐馆、食堂、农庄、会所等经营场所食用野生动物的，由市场监督管理部门责令停止违法行为，并按照下列规定处以罚款：
（一）属于国家重点保护野生动物及其制品的，处野生动物及其制品价值五倍以上二十倍以下的罚款，对组织食用者处以十倍以上二十倍以下罚款；
（二）属于非国家重点保护野生动物或者其他非法律、法规保护的野生动物的，处野生动物价值一倍以上五倍以下罚款，对组织食用者处以三倍以上五倍以下罚款。
违反本条例第二条规定，在酒楼、餐馆、食堂、农庄、会所等经营场所以外场所食用野生动物的，由林业、农业农村行政管理部门按照前款规定进行处罚。
公职人员违反本条例第二条规定，食用野生动物的，除按照本条第一款、第二款规定处罚外依法给予处分。
倍数罚款 · 「五倍以上二十倍以下的罚款」
-/
def check_3a5b581ffc8d_20 := scaledBand 5 20
theorem rule_3a5b581ffc8d_20 (base paid : Nat) :
    check_3a5b581ffc8d_20 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 15 * base :=
  scaled_offset 5 20 base paid (by decide)
example : (check_3a5b581ffc8d_20 101 504, check_3a5b581ffc8d_20 101 505, check_3a5b581ffc8d_20 101 2020, check_3a5b581ffc8d_20 101 2021, check_3a5b581ffc8d_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十一条　违反本条例第三条第一款规定的，由林业、农业农村行政管理部门责令停止违法行为，没收野生动物及其制品，并按照下列规定给予处罚：
（一）以食用为目的猎捕禁止食用的野生动物的，依据《中华人民共和国野生动物保护法》《广东省野生动物保护管理条例》的相关规定处罚；
（二）以食用为目的人工繁育、人工饲养禁止食用的国家重点保护的野生动物的，处野生动物及其制品价值三倍以上五倍以下罚款；
（三）以食用为目的人工繁育、人工饲养禁止食用的非国家重点保护野生动物的，处野生动物及其制品价值一倍以上三倍以下罚款；
（四）以食用为目的人工繁育、人工饲养禁止食用的非法律法规保护的野生动物的，处野生动物及其制品价值一倍以上二倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_3a5b581ffc8d_21 := scaledBand 3 5
theorem rule_3a5b581ffc8d_21 (base paid : Nat) :
    check_3a5b581ffc8d_21 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_3a5b581ffc8d_21 101 302, check_3a5b581ffc8d_21 101 303, check_3a5b581ffc8d_21 101 505, check_3a5b581ffc8d_21 101 506, check_3a5b581ffc8d_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十二条　违反本条例第四条第一款规定，在网络交易平台、商品交易市场以食用为目的交易、储存禁止食用的野生动物及其制品的，由市场监督管理部门没收野生动物及其制品和违法所得，并按照下列规定处以罚款：
（一）属于国家重点保护野生动物及其制品的，处野生动物及其制品价值五倍以上二十倍以下罚款；
（二）属于非国家重点保护野生动物、非法律法规保护的野生动物的，处野生动物价值二倍以上五倍以下罚款。
违反本条例第四条第一款规定，在网络交易平台、商品交易市场以外的场所以食用为目的交易、储存禁止食用的野生动物及其制品的，由林业、农业农村行政管理部门依照前款规定给予处罚。
违反本条例第四条第一款规定，以食用为目的运输、寄递禁止食用的野生动物及其制品的，由林业、农业农村行政管理部门按照本条第一款规定给予处罚。
倍数罚款 · 「五倍以上二十倍以下罚款」
-/
def check_3a5b581ffc8d_22 := scaledBand 5 20
theorem rule_3a5b581ffc8d_22 (base paid : Nat) :
    check_3a5b581ffc8d_22 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 15 * base :=
  scaled_offset 5 20 base paid (by decide)
example : (check_3a5b581ffc8d_22 101 504, check_3a5b581ffc8d_22 101 505, check_3a5b581ffc8d_22 101 2020, check_3a5b581ffc8d_22 101 2021, check_3a5b581ffc8d_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文
第二十七条　政府投资建设的科普场馆应当常年向公众免费开放，每周不少于五天，每天不少于八小时，节假日应当开放。
国家级新区、自由贸易（试验）区以及国家和省确定的经济技术开发区、高新技术产业区等设立的各功能区展馆应当增加科普功能，向公众开放。
数量下限 · 「不少于五天」
-/
def check_4b067e99f7ea_27 := floorMet 5
theorem rule_4b067e99f7ea_27 (actual : Nat) : check_4b067e99f7ea_27 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4b067e99f7ea_27 4, check_4b067e99f7ea_27 5, check_4b067e99f7ea_27 6) = (false, true, true) := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文
第五十三条　对于接受企业、其他社会组织委托项目形成的职务科技成果，高等学校、科研机构等事业单位依法享有所有权的，可以以合同约定由科技人员享有所有权或者使用权。
利用财政资金形成的职务科技成果，项目承担单位按照权利与责任对等、贡献与回报匹配的原则，依法赋予科技成果完成人或者团队所有权或者长期使用权，但不得影响国家安全、国家利益和重大社会公共利益。赋予科技成果完成人或者团队科技成果长期使用权的，许可使用期限不少于十年。
数量下限 · 「不少于十年」
-/
def check_ff3556877d73_53 := floorMet 10
theorem rule_ff3556877d73_53 (actual : Nat) : check_ff3556877d73_53 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_ff3556877d73_53 9, check_ff3556877d73_53 10, check_ff3556877d73_53 11) = (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第二十六条　已建成的公共绿地的主要树种和绿化景观不得随意变更。因特殊原因确需变更的，绿化行政主管部门应当组织专家对变更的必要性和合理性进行论证，并将变更方案和专家论证意见向社会公示，听取公众的意见，公示时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_68e198947cb1_26 := floorMet 15
theorem rule_68e198947cb1_26 (actual : Nat) : check_68e198947cb1_26 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_68e198947cb1_26 14, check_68e198947cb1_26 15, check_68e198947cb1_26 16) = (false, true, true) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十三条　任何单位和个人不得擅自占用绿地，已占用的必须限期归还，并恢复绿地的使用功能。
因城乡建设或者城乡基础设施维护需要临时占用已建成绿地的，建设单位应当征求所有权人意见，经绿化行政主管部门批准并按照有关规定办理临时用地手续。批准的内容包括临时占用绿地的位置、面积、期限、相关责任人、使用权限和要求等。临时占用绿地期限不得超过一年。因特殊原因需要延期的，应当在临时占用绿地许可期限届满三十日前申请，申请延期不超过两次，每次不超过六个月。
数量上限 · 「不得超过一年」
-/
def check_68e198947cb1_33 := ceilingMet 1
theorem rule_68e198947cb1_33 (actual : Nat) : check_68e198947cb1_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_68e198947cb1_33 0, check_68e198947cb1_33 1, check_68e198947cb1_33 2) = (true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第三十九条　修剪树木的，应当由绿地保护和管理责任人按照兼顾公共安全和树木正常生长原则制定修剪方案，并按照有关树木修剪技术规范进行修剪。绿化行政主管部门应当加强监督和指导。
修剪公共绿地的树木，应当由专业养护单位进行。修剪单位附属绿地和居住区绿地的树木，应当将修剪方案提前十日在现场显著位置公示，并告知区绿化行政主管部门。区绿化行政主管部门应当派专业技术人员进行监督，确保修剪符合规范要求。
古树名木和古树后续资源的修剪适用本条例第五十一条、第五十二条的规定。
提前量 · 「提前十日」
-/
def check_68e198947cb1_39 := leadDifference 10
theorem rule_68e198947cb1_39 (actual : Nat) : check_68e198947cb1_39 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_68e198947cb1_39 9, check_68e198947cb1_39 10, check_68e198947cb1_39 11) = (-1, 0, 1) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第九条　本市行政区域内禁止下列车辆、滑行工具上道路行驶：
（一）拼装、非法加装和改装以及其他不符合国家标准的残疾人机动轮椅车、电动自行车和摩托车；
（二）未在本市注册登记的残疾人机动轮椅车，但持有本市临时通行标识的除外；
（三）未在本市注册登记的摩托车，但特定时间在划定区域过境通行的除外；
（四）畜力车；
（五）电动独轮车、电动平衡车以及其他滑行工具；
（六）本市禁止上道路行驶的其他车辆、滑行工具。
前款第二项规定的残疾人机动轮椅车临时通行标识的具体管理办法由市人民政府另行制定。第三项规定的通行时间和区域由市公安机关提前十五日向社会公布。
提前量 · 「提前十五日」
-/
def check_670724c0a563_9 := leadDifference 15
theorem rule_670724c0a563_9 (actual : Nat) : check_670724c0a563_9 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_670724c0a563_9 14, check_670724c0a563_9 15, check_670724c0a563_9 16) = (-1, 0, 1) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第二十三条　申购残疾人机动轮椅车的，应当符合以下条件：
（一）年满十六周岁，未满七十周岁；
（二）持有下肢残疾的医学证明以及《中华人民共和国残疾人证》、《中华人民共和国残疾军人证》；
（三）上肢功能正常并符合驾驶条件。
残疾人机动轮椅车被盗窃、抢劫、抢夺后需要重新申购的，除符合前款规定条件外，还应当提供公安机关出具的被盗抢证明，并书面承诺追回车辆后，交由市残疾人联合会组织有关机构回收。
年满周岁 · 「年满十六周岁」
-/
def check_670724c0a563_23 := floorMet 16
theorem rule_670724c0a563_23 (actual : Nat) : check_670724c0a563_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_670724c0a563_23 15, check_670724c0a563_23 16, check_670724c0a563_23 17) = (false, true, true) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第四十四条　违反本规定第十八条第一款规定，生产、销售不符合国家标准的非机动车的，由市场监督管理部门依照《中华人民共和国产品质量法》第四十九条规定进行处罚。
违反本规定第十八条第一款规定，生产、销售未列入国家《道路机动车辆生产企业及产品公告》的摩托车的，由市场监督管理部门依照《中华人民共和国道路交通安全法》第一百零三条规定进行处罚。
违反本规定第十八条第二款规定，销售无合法来源的非机动车和摩托车的，由市场监督管理部门没收车辆和违法所得，可以并处非法车辆价值一倍以上三倍以下罚款。法律、法规另有规定的，从其规定。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_670724c0a563_44 := scaledBand 1 3
theorem rule_670724c0a563_44 (base paid : Nat) :
    check_670724c0a563_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_670724c0a563_44 101 100, check_670724c0a563_44 101 101, check_670724c0a563_44 101 303, check_670724c0a563_44 101 304, check_670724c0a563_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文
第二十五条　国家机关和有关单位应当开展下列预防职务犯罪教育工作：
（一）结合本机关或者本单位实际情况，制定有针对性的预防职务犯罪教育计划并组织实施；
（二）对本机关或者本单位的工作人员每年集中开展不少于一次的预防职务犯罪专题教育，对担任领导职务的工作人员和重要领域、关键环节的工作人员以及职务犯罪易发、多发岗位的工作人员应当定期开展预防职务犯罪教育；
（三）定期开展法制教育培训和职业操守教育培训；
（四）推广先进典型，加强示范教育；
（五）结合违法犯罪案件进行警示教育；
（六）其他预防职务犯罪教育。
数量下限 · 「不少于一次」
-/
def check_d5f65e098446_25 := floorMet 1
theorem rule_d5f65e098446_25 (actual : Nat) : check_d5f65e098446_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d5f65e098446_25 0, check_d5f65e098446_25 1, check_d5f65e098446_25 2) = (false, true, true) := by decide

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文
第十七条　排放油烟的餐饮场所应当安装与其经营规模、烹制工艺相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放；产生异味的餐饮场所还应当安装异味处理设施并保持正常使用；大中型餐饮场所还应当安装在线监控监测设备；其他餐饮场所至少每年自行或者委托具备相应资质的监测机构开展一次油烟监测并如实记录，记录材料保存期限不少于一年。
餐饮场所油烟污染物排放口的采样点、采样平台设置应当按照国家和地方油烟排放的标准和规定执行。
数量下限 · 「不少于一年」
-/
def check_daa0d0b27457_17 := floorMet 1
theorem rule_daa0d0b27457_17 (actual : Nat) : check_daa0d0b27457_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_daa0d0b27457_17 0, check_daa0d0b27457_17 1, check_daa0d0b27457_17 2) = (false, true, true) := by decide

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文
第二十条　餐饮场所的噪声排放应当符合国家和地方规定的噪声排放标准。
餐饮服务经营者应当科学合理安装排风机、鼓风机、冷却塔、空调器等产生噪声的设备，采取隔声降噪减振措施，定期保养维护。
餐饮服务经营者不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；容易产生社会生活噪声污染的餐饮场所应当对房顶、墙体、地面、门窗、管道等场所不同部位采取隔声降噪减振措施，每年对餐饮场所开展一次噪声监测并如实记录，记录材料保存期限不少于一年。
数量下限 · 「不少于一年」
-/
def check_daa0d0b27457_20 := floorMet 1
theorem rule_daa0d0b27457_20 (actual : Nat) : check_daa0d0b27457_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_daa0d0b27457_20 0, check_daa0d0b27457_20 1, check_daa0d0b27457_20 2) = (false, true, true) := by decide

end LocalLaw.Supplement
