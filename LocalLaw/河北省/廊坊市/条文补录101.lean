import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第三十三条　民政部门依法履行监督检查职责，可以采取以下措施：
（一）向养老机构和个人了解情况；
（二）进入涉嫌违法的养老机构进行现场检查；
（三）查阅或者复制有关合同、票据、账簿及其他有关资料；
（四）发现养老机构存在可能危及人身健康和生命财产安全风险的，责令限期改正，逾期不改正的，责令停业整顿。
民政部门实施监督检查时，监督检查人员不得少于两人，应当出示执法证件。对民政部门依法进行的监督检查，养老机构应当配合，如实提供相关资料和信息，不得隐瞒、拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_33cafc872240_33 := floorMet 2
theorem rule_33cafc872240_33 (actual : Nat) : check_33cafc872240_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_33cafc872240_33 1, check_33cafc872240_33 2, check_33cafc872240_33 3) = (false, true, true) := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第三十四条　对已经备案的养老机构，备案民政部门应当自备案之日起二十个工作日以内进行现场检查，并核实备案信息；对未备案的养老机构，服务场所所在地的县级人民政府民政部门应当自发现其收住老年人之日起二十个工作日以内进行现场检查，并督促及时备案。民政部门应当每年对养老机构服务安全和质量进行不少于一次的现场检查。
数量下限 · 「不少于一次」
-/
def check_33cafc872240_34 := floorMet 1
theorem rule_33cafc872240_34 (actual : Nat) : check_33cafc872240_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_33cafc872240_34 0, check_33cafc872240_34 1, check_33cafc872240_34 2) = (false, true, true) := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第四十二条　未按照规定对染疫畜禽和病害畜禽养殖废弃物进行无害化处理的，由动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下的罚款。
罚款上限 · 「三千元以下的罚款」
-/
def check_863980df5f08_42 := ceilingMet 300000
theorem rule_863980df5f08_42 (actual : Nat) : check_863980df5f08_42 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_863980df5f08_42 299999, check_863980df5f08_42 300000, check_863980df5f08_42 300001) = (true, true, false) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第九条　市、县（市、区）人民政府应当根据城市发展定位、环首都经济圈和省、市相应规划以及本地资源状况，合理制定绿化造林等生态建设目标。
各类建设项目的绿地率（绿地面积占用地总面积的比例）应当达到下列标准：
（一）新建居住区不得低于百分之三十五，旧城改造区不得低于百分之三十；其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；
（二）新建城市道路，红线宽度五十米以上的不得低于百分之三十，红线宽度五十米以下四十米以上的不得低于百分之二十五，红线宽度四十米以下的不得低于百分之二十；新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（三）新建学校、医院、疗休养院所、公共文化设施等不得低于百分之三十五；其中，传染病医院应当建设宽度不少于五十米的防护绿地；
（四）新建商业中心、交通枢纽、仓储等不得低于百分之二十；
（五）新建公园的绿地面积不得低于陆地面积的百分之六十五；新建广场的绿地面积不得低于总用地面积的百分之六十。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
数量下限 · 「不少于五十米」
-/
def check_ed712c418b8c_9 := floorMet 50
theorem rule_ed712c418b8c_9 (actual : Nat) : check_ed712c418b8c_9 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_ed712c418b8c_9 49, check_ed712c418b8c_9 50, check_ed712c418b8c_9 51) = (false, true, true) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第二十九条　违反本条例规定，不履行保护和管理职责的，由所在地人民政府或者上一级人民政府绿化相关主管部门责令限期改正；致使绿化植物死亡的，责令限期补植，可以并处死亡绿化植物价值三倍以上五倍以下的罚款。对直接负责的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_ed712c418b8c_29 := scaledBand 3 5
theorem rule_ed712c418b8c_29 (base paid : Nat) :
    check_ed712c418b8c_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_ed712c418b8c_29 101 302, check_ed712c418b8c_29 101 303, check_ed712c418b8c_29 101 505, check_ed712c418b8c_29 101 506, check_ed712c418b8c_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第三十条　违反本条例规定，擅自砍伐城市树木的，由相关行政主管部门责令限期补植；擅自砍伐的，并处树木基准价值五倍以上十倍以下的罚款。擅自截除树木主干、去除树冠的，依照擅自砍伐城市树木处理。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_ed712c418b8c_30 := scaledBand 5 10
theorem rule_ed712c418b8c_30 (base paid : Nat) :
    check_ed712c418b8c_30 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_ed712c418b8c_30 101 504, check_ed712c418b8c_30 101 505, check_ed712c418b8c_30 101 1010, check_ed712c418b8c_30 101 1011, check_ed712c418b8c_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第十八条　经营快递业务的企业应当依法在门户网站、营业场所公示或者以其他明显方式向社会公布其服务种类、服务地域、服务时限、营业时间、资费标准、快件查询、损失赔偿、投诉处理等服务事项。服务承诺事项发生变更的，经营快递业务的企业应当提前十日向社会发布服务提示公告。经营快递业务的企业公示或者公布的服务地域，应当以建制村、社区为基本单元，明确服务地域范围。
经营快递业务的企业进行分拣作业时，应当使用专门的场地和设备，按照快件的种类和时限分别处理、分区作业、规范操作，不得占道分拣。禁止抛扔、踩踏或者以其他方式造成快件损毁。
快递从业人员为用户提供快递服务时，应当穿着印有所属企业专用标识的工作服、佩戴工号牌。快递服务车辆应当喷涂所属企业名称和快递品牌的专用标识。
提前量 · 「提前十日」
-/
def check_f974640b952f_18 := leadDifference 10
theorem rule_f974640b952f_18 (actual : Nat) : check_f974640b952f_18 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_f974640b952f_18 9, check_f974640b952f_18 10, check_f974640b952f_18 11) = (-1, 0, 1) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第十九条　经营快递业务的企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人。对上门投递的快件，经营快递业务的企业应当提供至少两次免费投递，与用户另有约定的除外。经营快递业务的企业未经用户同意，不得代为确认收到快件，不得将快件放置在无人保管的地方。收件人或者寄件人要求将快件放置在无人保管地方的，经营快递业务的企业应当告知用户快件遗失或者损毁的风险；快件遗失或者损毁的，赔偿责任适用民事法律的规定。
鼓励经营快递业务的企业在快递运单或者网络订单应用程序中为寄件人提供投递时间、投递方式等个性化、差异化的快递服务选择。
数量下限 · 「至少两次」
-/
def check_f974640b952f_19 := floorMet 2
theorem rule_f974640b952f_19 (actual : Nat) : check_f974640b952f_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f974640b952f_19 1, check_f974640b952f_19 2, check_f974640b952f_19 3) = (false, true, true) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第三十九条　市邮政管理部门依法履行监督管理职责，进行监督检查时应当出示执法证件，监督检查人员不得少于两人。对市邮政管理部门进行的监督检查，有关单位和个人应当配合，不得拒绝、阻碍。
市邮政管理部门工作人员对监督检查过程中知悉的商业秘密和个人隐私，应当予以保密。
数量下限 · 「不得少于两人」
-/
def check_f974640b952f_39 := floorMet 2
theorem rule_f974640b952f_39 (actual : Nat) : check_f974640b952f_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f974640b952f_39 1, check_f974640b952f_39 2, check_f974640b952f_39 3) = (false, true, true) := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第九条　从事餐厨废弃物收集、运输、处置活动应当取得服务许可，并具备相应条件。
市容和环境卫生主管部门应当通过招标等公平竞争方式确定餐厨废弃物的收集、运输、处置单位，并与其签订服务协议，协议应当明确约定经营期限、服务标准、违约责任等内容。
餐厨废弃物产生、收集、运输和处置实行联单制度，建立台账，真实、完整记录餐厨废弃物相关内容。联单和台账资料的保存期限不少于二年。
未经批准，任何单位和个人不得从事餐厨废弃物收集、运输和处置活动。
数量下限 · 「不少于二年」
-/
def check_c3fdeebea18a_9 := floorMet 2
theorem rule_c3fdeebea18a_9 (actual : Nat) : check_c3fdeebea18a_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c3fdeebea18a_9 1, check_c3fdeebea18a_9 2, check_c3fdeebea18a_9 3) = (false, true, true) := by decide

end LocalLaw.Supplement
