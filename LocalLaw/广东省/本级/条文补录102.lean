import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第十五条　省人民政府标准化行政主管部门组织地方标准制定立项评审，发布地方标准制定项目计划；计划中应当明确项目的行政主管部门、标准起草单位以及完成时限等。
地方标准制定时间一般不超过两年。确有必要延期的，由标准起草单位于期限届满六十日前向标准化行政主管部门提出申请。
数量上限 · 「不超过两年」
-/
def check_847b7b9ab5dc_15 := ceilingMet 2
theorem rule_847b7b9ab5dc_15 (actual : Nat) : check_847b7b9ab5dc_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_847b7b9ab5dc_15 1, check_847b7b9ab5dc_15 2, check_847b7b9ab5dc_15 3) = (true, true, false) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第十六条　地方标准起草单位在充分调查研究、广泛征求意见后，形成地方标准送审稿、编制说明、意见处理情况等材料，报省人民政府有关行政主管部门。省人民政府有关行政主管部门应当征求社会公众对地方标准送审稿的意见。
省人民政府有关行政主管部门应当组织相应领域的标准化技术委员会，对地方标准送审稿内容的合法性、安全性、适用性、协调性、先进性进行技术审查，形成审查意见；未组成标准化技术委员会的，应当成立不少于七人的专家组进行技术审查。
实行标准化技术委员会方式审查的，参加审查的标准化技术委员会委员人数不得少于全体委员人数的四分之三。审查意见应当经参与审查的标准化技术委员会委员三分之二以上赞成，且反对的委员不超过四分之一。
实行专家组方式审查的，专家组应当具有广泛代表性、独立性和专业性，一般由标准利益相关方代表、专业领域专家和标准化专家等组成。审查时应当采取会议表决的方式，审查意见应当经专家组三分之二以上成员赞成，且反对的成员不超过四分之一。
数量下限 · 「不少于七人」
-/
def check_847b7b9ab5dc_16 := floorMet 7
theorem rule_847b7b9ab5dc_16 (actual : Nat) : check_847b7b9ab5dc_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_847b7b9ab5dc_16 6, check_847b7b9ab5dc_16 7, check_847b7b9ab5dc_16 8) = (false, true, true) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第二十四条　瓶装气体销售单位应当建立瓶装气体进货验收和销售台账制度，进货验收和销售台账保存期限不得少于两年。
瓶装气体销售单位发现已充气但未按照规定涂敷信息、未设置警示标签或者充装标签、存在明显损伤或者漏气，以及超过下次检验日期、使用截止日期或者终止使用日期的气瓶时，不得继续销售，应当退回到气瓶充装单位并作出记录。
数量下限 · 「不得少于两年」
-/
def check_77abbe477540_24 := floorMet 2
theorem rule_77abbe477540_24 (actual : Nat) : check_77abbe477540_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_77abbe477540_24 1, check_77abbe477540_24 2, check_77abbe477540_24 3) = (false, true, true) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第二十六条　瓶装燃气销售单位除应当遵守本条例第二十三条至第二十五条规定外，还应当在每年度对用户进行至少一次入户安全使用指导检查，重点检查瓶装燃气胶管、阀门等配件的安全使用情况并予以记录，相关服务档案保存期限不得少于两年；及时制止用户违规使用瓶装燃气，书面提醒用户及时整改其他安全隐患。
气瓶充装单位直接向用户销售瓶装燃气的，应当遵守前款规定。
鼓励有条件的单位提高服务质量，对用户瓶装燃气的相关配件予以免费更换。
数量下限 · 「至少一次」
-/
def check_77abbe477540_26 := floorMet 1
theorem rule_77abbe477540_26 (actual : Nat) : check_77abbe477540_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_77abbe477540_26 0, check_77abbe477540_26 1, check_77abbe477540_26 2) = (false, true, true) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第四十条　违反本条例第二十五条规定，瓶装气体销售单位或者气瓶充装单位未向瓶装气体使用人按次提供瓶装气体销售凭据或者拒绝调换瓶装气体的，由特种设备安全监督管理部门给予警告并责令改正；拒不改正的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_77abbe477540_40 := ceilingMet 1000000
theorem rule_77abbe477540_40 (actual : Nat) : check_77abbe477540_40 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_77abbe477540_40 999999, check_77abbe477540_40 1000000, check_77abbe477540_40 1000001) = (true, true, false) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第十九条　渔业投入品经营者应当建立购销台账，如实记录购销产品的名称、产品规格、数量、保质期、生产企业名称或者供货者名称及其联系方式、购销时间、销售对象和销售数量，渔用饲料和饲料添加剂、渔药经营者，还应当记录许可证编号、生产批号。购销台账保存期不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_60ca16bfb4cf_19 := floorMet 2
theorem rule_60ca16bfb4cf_19 (actual : Nat) : check_60ca16bfb4cf_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_60ca16bfb4cf_19 1, check_60ca16bfb4cf_19 2, check_60ca16bfb4cf_19 3) = (false, true, true) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第二十二条　水产品生产者应当建立水产品生产记录，如实载明下列事项：
（一）水产苗种来源以及检疫合格证编号；
（二）渔用饲料和饲料添加剂、渔药等渔业投入品的名称、来源、用法、用量和使用、停用日期；
（三）病害的发生和防治情况；
（四）水产品收获、捕捞日期；
（五）水产品销售日期、去向；
（六）法律、法规规定需要记载的其他事项。
水产品生产记录的保存期限自销售完成之日起不得少于二年，不得提前销毁记录。
禁止伪造水产品生产记录。
数量下限 · 「不得少于二年」
-/
def check_60ca16bfb4cf_22 := floorMet 2
theorem rule_60ca16bfb4cf_22 (actual : Nat) : check_60ca16bfb4cf_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_60ca16bfb4cf_22 1, check_60ca16bfb4cf_22 2, check_60ca16bfb4cf_22 3) = (false, true, true) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第二十九条　水产品销售者应当建立进货查验记录制度，如实记录水产品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并留存相关凭证。记录和凭证的保存期限不得少于六个月。
水产品销售者租赁仓库贮存、委托承运人运输水产品的，还应当记录贮存服务提供者、承运人的名称、地址、联系方式等内容。
数量下限 · 「不得少于六个月」
-/
def check_60ca16bfb4cf_29 := floorMet 6
theorem rule_60ca16bfb4cf_29 (actual : Nat) : check_60ca16bfb4cf_29 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_60ca16bfb4cf_29 5, check_60ca16bfb4cf_29 6, check_60ca16bfb4cf_29 7) = (false, true, true) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第三十条　从事水产品批发业务的企业应当建立销售记录制度，如实记录水产品名称、数量、销售日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。记录和凭证的保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_60ca16bfb4cf_30 := floorMet 6
theorem rule_60ca16bfb4cf_30 (actual : Nat) : check_60ca16bfb4cf_30 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_60ca16bfb4cf_30 5, check_60ca16bfb4cf_30 6, check_60ca16bfb4cf_30 7) = (false, true, true) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文
第十六条　县级以上人民政府应当按照下列标准在水利工程管理范围边界外延划定水利工程保护范围：水库、堤防、水闸和灌区的工程区、生产区的主体建筑物不少于二百米，其他附属建筑物不少于五十米；库区水库坝址上游坝顶高程线或者土地征用线以上至第一道分水岭脊之间的土地；大型渠道十五至二十米，中型渠道十至十五米，小型渠道五至十米。
其他水利工程的保护范围，由县或乡镇人民政府参照上述标准划定。
数量下限 · 「不少于二百米」
-/
def check_986893156eb5_16 := floorMet 200
theorem rule_986893156eb5_16 (actual : Nat) : check_986893156eb5_16 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_986893156eb5_16 199, check_986893156eb5_16 200, check_986893156eb5_16 201) = (false, true, true) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文
第三十三条　违反本条例第二十二条第三至九项、第二十三条规定的，责令其停止违法行为，赔偿损失，采取补救措施，对造成严重危害后果的，可处五万元以下的罚款。涉及其他法律、法规规定的，由有关行政主管部门依法处罚。
罚款上限 · 「五万元以下的罚款」
-/
def check_986893156eb5_33 := ceilingMet 5000000
theorem rule_986893156eb5_33 (actual : Nat) : check_986893156eb5_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_986893156eb5_33 4999999, check_986893156eb5_33 5000000, check_986893156eb5_33 5000001) = (true, true, false) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第十一条　县级以上人民政府水行政主管部门会同同级人民政府有关部门组织编制水土保持规划，报本级人民政府批准后予以公开，由水行政主管部门组织实施。
水土保持规划报送批准前，组织编制机关应当向社会公示水土保持规划草案，公示的时间不得少于三十日。
组织编制机关应当通过座谈会、论证会、听证会等形式征求专家和公众的意见，充分研究专家和公众的意见，并在报送批准的材料中附具意见采纳情况及说明。
数量下限 · 「不得少于三十日」
-/
def check_ffbf3ebc24fb_11 := floorMet 30
theorem rule_ffbf3ebc24fb_11 (actual : Nat) : check_ffbf3ebc24fb_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ffbf3ebc24fb_11 29, check_ffbf3ebc24fb_11 30, check_ffbf3ebc24fb_11 31) = (false, true, true) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文
第三十五条　违反本条例第三十条规定，侵占、毁坏或者擅自使用、移动水文监测设施的，责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处五万元以下罚款；构成违反治安管理行为的,依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下罚款」
-/
def check_a1b48d54ba55_35 := ceilingMet 5000000
theorem rule_a1b48d54ba55_35 (actual : Nat) : check_a1b48d54ba55_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a1b48d54ba55_35 4999999, check_a1b48d54ba55_35 5000000, check_a1b48d54ba55_35 5000001) = (true, true, false) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文
第二十二条　在河道管理范围内建设临时设施或者临时堆放物品的，临时占用的期限不得超过两年。确需继续占用的，应当在有效期届满三十日前向原批准机关提出延续申请，延续时间不得超过一年。
临时使用河道的单位或者个人，必须服从有关防汛指挥机构的防洪防汛调度指挥和监督。临时占用期满，建设单位或者实际占用人应当拆除临时设施，清除弃置和堆放的物品，恢复河道原状。
数量上限 · 「不得超过两年」
-/
def check_0a4d2fb00dff_22 := ceilingMet 2
theorem rule_0a4d2fb00dff_22 (actual : Nat) : check_0a4d2fb00dff_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_0a4d2fb00dff_22 1, check_0a4d2fb00dff_22 2, check_0a4d2fb00dff_22 3) = (true, true, false) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文
第四十三条　违反本条例第十七条第二款规定，擅自移动、损毁河道管理范围界桩、标示牌、公示牌的，由县级以上人民政府水行政主管部门责令改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_0a4d2fb00dff_43 := ceilingMet 1000000
theorem rule_0a4d2fb00dff_43 (actual : Nat) : check_0a4d2fb00dff_43 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_0a4d2fb00dff_43 999999, check_0a4d2fb00dff_43 1000000, check_0a4d2fb00dff_43 1000001) = (true, true, false) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文
第四十四条　违反本条例第十八条第一款第四项规定，在河道管理范围内设置拦河渔具的，由县级以上人民政府水行政主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_0a4d2fb00dff_44 := ceilingMet 5000000
theorem rule_0a4d2fb00dff_44 (actual : Nat) : check_0a4d2fb00dff_44 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_0a4d2fb00dff_44 4999999, check_0a4d2fb00dff_44 5000000, check_0a4d2fb00dff_44 5000001) = (true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第十三条　河道采砂实行许可制度。河道采砂由地级以上市、县级人民政府水行政主管部门分级许可并颁发许可证。
河道采砂许可证有效期不得超过一年。河道采砂许可证式样由省人民政府水行政主管部门制定，内容包括采砂人名称、采砂范围、采砂量、作业方式、采砂期限、卸砂点、采砂作业工具名称及其功率和数量等。
农村村民因自建房屋，需要采挖总量五十立方米以下河砂的，可以免予办理河道采砂许可证，但只可在本村所在河段采挖，且本条例第十条、第十一条规定禁采的河段除外。村民不得使用采砂船舶等大型作业工具采砂，所采挖的河砂不得销售。
数量上限 · 「不得超过一年」
-/
def check_bdb86caab565_13 := ceilingMet 1
theorem rule_bdb86caab565_13 (actual : Nat) : check_bdb86caab565_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bdb86caab565_13 0, check_bdb86caab565_13 1, check_bdb86caab565_13 2) = (true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第十五条　河道采砂许可由有许可权的水行政主管部门通过招标等公平竞争的方式作出决定。县级以上人民政府应当采取有效措施促进砂石市场公平竞争，防止形成价格垄断。
有许可权的水行政主管部门应当根据年度采砂计划编制招标文件并组织招标，或者委托下级水行政主管部门组织招标。
河砂开采权招标及其合同约定的采砂作业期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_bdb86caab565_15 := ceilingMet 1
theorem rule_bdb86caab565_15 (actual : Nat) : check_bdb86caab565_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bdb86caab565_15 0, check_bdb86caab565_15 1, check_bdb86caab565_15 2) = (true, true, false) := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文
第十四条　基础测绘成果实行定期更新制度。
大中城市至少三年更新一次，其他地区至少五年更新一次。
基础地理信息系统以及国民经济和社会发展急需的基础测绘成果应当及时更新。
县级以上人民政府测绘行政主管部门应当及时收集有关交通、居民点、地名等地理信息的变化情况，并予以更新。
数量下限 · 「至少三年」
-/
def check_ba3a17fc959b_14 := floorMet 3
theorem rule_ba3a17fc959b_14 (actual : Nat) : check_ba3a17fc959b_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_ba3a17fc959b_14 2, check_ba3a17fc959b_14 3, check_ba3a17fc959b_14 4) = (false, true, true) := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文
第四十四条　违反本条例规定，交付、提供未经检验或者经检验不合格的测绘成果的，责令改正，可以并处三万元以下的罚款；造成损失的，依法承担赔偿责任；有违法所得的，还应当没收违法所得；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_ba3a17fc959b_44 := ceilingMet 3000000
theorem rule_ba3a17fc959b_44 (actual : Nat) : check_ba3a17fc959b_44 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_ba3a17fc959b_44 2999999, check_ba3a17fc959b_44 3000000, check_ba3a17fc959b_44 3000001) = (true, true, false) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文
第十八条　需提交海域使用论证报告书的海域使用项目和关系公共利益的海域使用项目，县级以上人民政府海洋行政主管部门在提请本级人民政府审查或者批准前，应当进行公示，公示内容包括拟建议批准用海的范围、用途、面积等，公示时间不得少于十日。
公示期限内对建议批准的用海有异议的，应当进行复核。
数量下限 · 「不得少于十日」
-/
def check_fc170a2f30e4_18 := floorMet 10
theorem rule_fc170a2f30e4_18 (actual : Nat) : check_fc170a2f30e4_18 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_fc170a2f30e4_18 9, check_fc170a2f30e4_18 10, check_fc170a2f30e4_18 11) = (false, true, true) := by decide

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文
第二条　本条例适用于本省行政区域内湿地保护、利用、修复及相关管理活动。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
水田以及用于养殖的人工的水域和滩涂的保护、利用、修复及相关管理活动按照《中华人民共和国土地管理法》《中华人民共和国渔业法》等有关法律法规执行。
数量上限 · 「不超过六米」
-/
def check_282842e0aa2d_2 := ceilingMet 6
theorem rule_282842e0aa2d_2 (actual : Nat) : check_282842e0aa2d_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_282842e0aa2d_2 5, check_282842e0aa2d_2 6, check_282842e0aa2d_2 7) = (true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第三十八条　违反本条例第二十三条规定，未公布服务电话、抢险抢修电话或者未设专人每日二十四小时值班的，由县级以上人民政府燃气管理部门责令限期改正，可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_73217265eb57_38 := ceilingMet 3000000
theorem rule_73217265eb57_38 (actual : Nat) : check_73217265eb57_38 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_73217265eb57_38 2999999, check_73217265eb57_38 3000000, check_73217265eb57_38 3000001) = (true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第四十条　违反本条例第二十八条第一项至第七项规定的，由县级以上人民政府燃气管理部门责令改正或限期改正；逾期不改正的，对单位可以处十万元以下的罚款，对个人可以处一千元以下罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_73217265eb57_40 := ceilingMet 10000000
theorem rule_73217265eb57_40 (actual : Nat) : check_73217265eb57_40 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_73217265eb57_40 9999999, check_73217265eb57_40 10000000, check_73217265eb57_40 10000001) = (true, true, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第二十六条　业主委员会一般由五至十五人的单数委员组成，每届任期不超过五年，可以连选连任，具体人数、任期由业主大会议事规则约定。业主委员会主任、副主任在业主委员会成员中推选产生。
业主委员会委员候选人由业主联名推荐、业主自荐等方式产生。
业主委员会是否实行差额选举以及实行差额选举的差额比例由业主大会议事规则约定。
业主委员会实行差额选举的，未当选业主委员会委员且得票数达到法定票数的候选人，可以按照得票顺序当选业主委员会候补委员。候补委员人数由业主大会议事规则约定。候补委员可以列席业主委员会会议，不具有表决权。
数量上限 · 「不超过五年」
-/
def check_ed8512bba398_26 := ceilingMet 5
theorem rule_ed8512bba398_26 (actual : Nat) : check_ed8512bba398_26 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_ed8512bba398_26 4, check_ed8512bba398_26 5, check_ed8512bba398_26 6) = (true, true, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第二十九条　业主委员会会议应当按照业主大会议事规则的规定定期召开。经三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，可以召开业主委员会会议。
业主委员会会议应当有过半数委员出席，作出决定必须经全体委员过半数同意，并在物业管理区域的显著位置公布。
比例下限 · 「三分之一以上」
-/
def check_ed8512bba398_29 := fractionMin 1 3
theorem rule_ed8512bba398_29 (total part : Nat) :
    check_ed8512bba398_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_ed8512bba398_29 3 0, check_ed8512bba398_29 3 1, check_ed8512bba398_29 3 2, check_ed8512bba398_29 0 0, check_ed8512bba398_29 3 4) =
    (false, true, true, false, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第四十九条　物业服务收费实行酬金制的，物业服务企业应当向业主大会或者全体业主公布物业服务资金年度预决算，并每年不少于一次公布物业服务资金的收支情况。业主委员会可以聘请专业机构对物业服务资金的收支情况进行审计。
物业服务企业应当定期公布共用场地、共用设施设备产生的水电用量、单价、金额，按照实际费用和约定的方式向全体业主合理分摊。没有约定或者约定不明确的，按照业主专有部分占建筑物总面积的比例分摊。
业主或者业主大会对公布的物业服务资金年度预决算和物业服务资金的收支情况，以及共用场地、共用设施设备产生的水电费的分摊情况提出异议时，物业服务企业应当及时答复。
数量下限 · 「不少于一次」
-/
def check_ed8512bba398_49 := floorMet 1
theorem rule_ed8512bba398_49 (actual : Nat) : check_ed8512bba398_49 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ed8512bba398_49 0, check_ed8512bba398_49 1, check_ed8512bba398_49 2) = (false, true, true) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第五十四条　物业管理区域内，规划用于停放汽车的车位、车库，应当首先满足本区域业主的需要。
物业管理区域内规划用于停放汽车的车位、车库，建设单位应当首先出租给本区域业主、物业使用人。在满足本区域业主、物业使用人需要后，建设单位将车位、车库出租给本区域业主、物业使用人以外的其他人的，其租赁合同期限不得超过六个月。
建设单位依法取得车位、车库权属登记后方能出售车位、车库。建设单位应当在出售车位、车库一个月前，以书面形式告知本区域全体业主，并在物业管理区域的显著位置公示拟出售车位、车库的产权证明文件和出售价格。拟出售车位、车库数量少于本区域房屋套数时，每户业主只能购买一个车位、车库。
数量上限 · 「不得超过六个月」
-/
def check_ed8512bba398_54 := ceilingMet 6
theorem rule_ed8512bba398_54 (actual : Nat) : check_ed8512bba398_54 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ed8512bba398_54 5, check_ed8512bba398_54 6, check_ed8512bba398_54 7) = (true, true, false) := by decide

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文
第十三条　环境监管重点单位应当将生态环境教育纳入员工培训计划，采用绿色低碳生产知识培训、生态环境法律法规宣讲、专题讲座、参观学习等方式，对主要负责人、负有生态环境保护工作职责的主管人员以及其他人员开展每年不少于两次的生态环境专题教育，并建立生态环境教育台账，每年将生态环境教育情况向当地生态环境主管部门报告。
鼓励环境监管重点单位利用门户网站或者采取在其厂区出入口、建筑外墙设置展板、宣传栏、显示屏等方式向公众宣传有关生态环境知识。
数量下限 · 「不少于两次」
-/
def check_0e0f04755d60_13 := floorMet 2
theorem rule_0e0f04755d60_13 (actual : Nat) : check_0e0f04755d60_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0e0f04755d60_13 1, check_0e0f04755d60_13 2, check_0e0f04755d60_13 3) = (false, true, true) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第十五条　电梯维护保养单位应当对其维护保养的电梯的安全性能负责，按照维护保养合同以及法律法规、安全技术规范和标准的规定对电梯进行维护保养，确保维护保养质量，履行下列安全管理义务：
（一）在业务所在地有固定的经营场所，配备相应作业人员、仪器设备，并书面告知所在地地级以上市人民政府特种设备安全监督管理部门；
（二）实施维护保养时现场作业人员不得少于二人，并做好自身安全防护；
（三）在维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
（四）至少每十五日对电梯进行一次清洁、润滑、调整和检查等维护保养工作，并经使用管理人签字确认；
（五）在维护保养结束前对维护保养质量进行复核；
（六）在电梯的显著位置载明近期电梯维护保养记录；
（七）建立维护保养档案，真实记录维护保养情况，档案保存期不少于四年；
（八）未经使用管理人同意不得将维护保养事项转包、分包给其他维护保养单位；
（九）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度，接到故障通知后，三十分钟内赶到现场，并迅速采取应急救援措施；
（十）每年至少组织一次对本单位电梯作业人员的安全教育和技能培训，安全教育和技能培训记录保存不少于两年。
提倡维护保养单位采用现代信息管理技术，对电梯维护保养质量和维护保养行为实施监控。
电梯维护保养单位可以通过签订联保协议等方式委托其他具备应急救援能力的单位提供专业化、社会化的应急救援服务。
数量下限 · 「不得少于二人」
-/
def check_14da31b3fd67_15 := floorMet 2
theorem rule_14da31b3fd67_15 (actual : Nat) : check_14da31b3fd67_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_14da31b3fd67_15 1, check_14da31b3fd67_15 2, check_14da31b3fd67_15 3) = (false, true, true) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文
第四十条　违反本条例第十四条第一款、第二款规定的，责令限期改正，没收违法所得；逾期不改正的，责令停止生产、加工，没收盐产品和违法所得，处以盐产品价值和违法所得三倍以下的罚款。
违反本条例第十四条第三款规定，擅自印制、购销食盐包装袋和防伪碘盐标志的，没收违法印制、购销食盐包装袋和防伪碘盐标志和违法所得，处以违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_c7a0b5ac66f3_40 := scaledBand 1 5
theorem rule_c7a0b5ac66f3_40 (base paid : Nat) :
    check_c7a0b5ac66f3_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c7a0b5ac66f3_40 101 100, check_c7a0b5ac66f3_40 101 101, check_c7a0b5ac66f3_40 101 505, check_c7a0b5ac66f3_40 101 506, check_c7a0b5ac66f3_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文
第三十一条　展会主办方应当制定展会知识产权保护规则，加强对参展项目知识产权状况的审查，并在招展时与参展方签订有知识产权保护条款约定的合同。
展会举办三天以上的，展会主办方应当设立展会知识产权纠纷处理机构，及时调解处理知识产权纠纷。
展会主办方应当完整保存展会的知识产权纠纷信息与档案资料，并配合行政机关、司法机关以及公证、仲裁机构调取有关信息与资料。有关信息与资料自展会举办之日起应当保存至少三年。
数量下限 · 「至少三年」
-/
def check_8e1f04055e97_31 := floorMet 3
theorem rule_8e1f04055e97_31 (actual : Nat) : check_8e1f04055e97_31 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8e1f04055e97_31 2, check_8e1f04055e97_31 3, check_8e1f04055e97_31 4) = (false, true, true) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第六十条　社会保险经办机构以及医疗机构、药品经营单位等社会保险服务机构和承办社会保险业务的商业保险机构以欺诈、伪造证明材料或者其他手段骗取社会保险基金支出的，由社会保险行政部门责令退回骗取的社会保险金，处骗取金额二倍以上五倍以下的罚款。
社会保险服务机构有前款或者本条例第十九条第二款规定违法行为的，按照服务协议追究责任，根据情节严重程度，暂停履行或者解除服务协议；直接负责的主管人员和其他直接责任人员有执业资格的，依法吊销其执业资格。
承办社会保险业务的商业保险机构有本条第一款规定违法行为的，由社会保险经办机构解除合同，三年内不得承办社会保险业务。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_1f31acfacfe0_60 := scaledBand 2 5
theorem rule_1f31acfacfe0_60 (base paid : Nat) :
    check_1f31acfacfe0_60 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_1f31acfacfe0_60 101 201, check_1f31acfacfe0_60 101 202, check_1f31acfacfe0_60 101 505, check_1f31acfacfe0_60 101 506, check_1f31acfacfe0_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第六十一条　以欺诈、伪造证明材料、冒用他人证件、虚构劳动关系等手段办理社会保险业务的，社会保险行政部门、社会保险费征收机构、社会保险经办机构不予办理，将有关情况记入其信用档案；情节严重的，处涉案金额一倍以上三倍以下的罚款。
以欺诈、伪造证明材料、虚构劳动关系或者其他手段骗取社会保险待遇的，由社会保险行政部门责令退还已骗取的社会保险待遇，并处骗取金额二倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1f31acfacfe0_61 := scaledBand 1 3
theorem rule_1f31acfacfe0_61 (base paid : Nat) :
    check_1f31acfacfe0_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1f31acfacfe0_61 101 100, check_1f31acfacfe0_61 101 101, check_1f31acfacfe0_61 101 303, check_1f31acfacfe0_61 101 304, check_1f31acfacfe0_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文
第四十三条　公共信用信息中的失信信息公开期限不得超过五年。公开期限届满后不得再行公开。公开期限自失信行为认定之日起计算；失信行为处于持续状态的，公开期限自失信行为终止之日起计算。法律、法规和国家另有规定的，从其规定。
数量上限 · 「不得超过五年」
-/
def check_f33edbcd2fa9_43 := ceilingMet 5
theorem rule_f33edbcd2fa9_43 (actual : Nat) : check_f33edbcd2fa9_43 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f33edbcd2fa9_43 4, check_f33edbcd2fa9_43 5, check_f33edbcd2fa9_43 6) = (true, true, false) := by decide

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文
第三十三条　单位未按时足额缴纳养老保险费的，由社会保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收应缴额万分之五的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_dbc68c29efae_33 := scaledBand 1 3
theorem rule_dbc68c29efae_33 (base paid : Nat) :
    check_dbc68c29efae_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dbc68c29efae_33 101 100, check_dbc68c29efae_33 101 101, check_dbc68c29efae_33 101 303, check_dbc68c29efae_33 101 304, check_dbc68c29efae_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第六十五条　救助管理机构对在站的流浪、乞讨及其走失人员，查明其身份和住址的，应当及时告知其亲属或者户籍所在地人民政府民政部门，并为其提供乘车凭证或购买车、船票，协助其返回，交通运输部门应当予以配合，提供交通便利。
对不满16周岁的未成年人、行动不便残疾人和其他特殊困难受助人员，应当由其亲属领回；亲属不能领回的，救助管理机构应当核实情况后安排安全接送返回。
对送返的流浪、乞讨及其走失人员，其监护人应当妥善安置，不得拒绝。流出地救助管理机构应当按照国家规定对送返的流浪、乞讨及其走失人员予以妥善安置。
未满周岁 · 「不满16周岁」
-/
def check_8df9b92c80c1_65 := younger 16
theorem rule_8df9b92c80c1_65 (actual : Nat) : check_8df9b92c80c1_65 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_8df9b92c80c1_65 15, check_8df9b92c80c1_65 16, check_8df9b92c80c1_65 17) = (true, false, false) := by decide

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文
第十六条　同一出租人在同一建筑物有十间以上房间或者二十张以上床位集中出租的，应当落实下列治安防范措施：
（一）建立符合实际的治安管理制度；
（二）配备或者指定管理人员；
（三）在租赁房屋的主要出入口等公共区域安装图像采集设备及相关设施，留存视频图像信息时长不得少于三十日；
（四）在租赁房屋公共区域的显著位置悬挂、张贴或者摆放租赁房屋治安管理宣传教育资料。
安装图像采集设备及相关设施应当遵守法律、法规规定，不得危害公共安全或者侵犯他人的合法权益。留存期满，对已经实现处理目的的视频图像信息，应当予以删除。
数量下限 · 「不得少于三十日」
-/
def check_d6857baa7519_16 := floorMet 30
theorem rule_d6857baa7519_16 (actual : Nat) : check_d6857baa7519_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d6857baa7519_16 29, check_d6857baa7519_16 30, check_d6857baa7519_16 31) = (false, true, true) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第八条　设立股份合作企业，应当符合下列条件:
（一）职工股东人数不少于五人；
（二）有符合企业章程规定的全体股东认缴的出资额；
（三）有股东共同制定的企业章程；
（四）有企业名称，符合本条例规定的组织机构；
（五）有固定的生产经营场所和必要的生产经营条件。
符合公司条件的股份合作企业，可以依照本条例登记为股份合作公司。
数量下限 · 「不少于五人」
-/
def check_6cddcc966663_8 := floorMet 5
theorem rule_6cddcc966663_8 (actual : Nat) : check_6cddcc966663_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6cddcc966663_8 4, check_6cddcc966663_8 5, check_6cddcc966663_8 6) = (false, true, true) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第二十五条　股东大会的表决方式由企业章程规定。
股东大会作出决议，应当经出席会议的有表决权股东人数的半数以上通过，但对本条例第二十三条第（五）项、第（六）项、第（七）项规定事项作出决议时，应当经有表决权的股东人数的三分之二以上通过。
比例下限 · 「半数以上」
-/
def check_6cddcc966663_25 := fractionMin 1 2
theorem rule_6cddcc966663_25 (total part : Nat) :
    check_6cddcc966663_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_6cddcc966663_25 2 0, check_6cddcc966663_25 2 1, check_6cddcc966663_25 2 2, check_6cddcc966663_25 0 0, check_6cddcc966663_25 2 3) =
    (false, true, true, false, false) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第二十六条　设立董事会和监事会的，其成员人数由企业章程规定，但董事会成员不得少于五名，监事会成员不得少于三名。董事长是企业法定代表人，由董事会选举产生。监事会成员中应当有职工代表和优先股股东推派的代表，但普通股股东代表应占成员半数以上。
非股东职工可以推荐职工代表列席董事会，具体推荐办法由企业章程规定。
数量下限 · 「不得少于五名」
-/
def check_6cddcc966663_26 := floorMet 5
theorem rule_6cddcc966663_26 (actual : Nat) : check_6cddcc966663_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6cddcc966663_26 4, check_6cddcc966663_26 5, check_6cddcc966663_26 6) = (false, true, true) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第三十一条　董事、监事的任期由企业章程规定，但每届任期不得超过三年，连选可以连任。
数量上限 · 「不得超过三年」
-/
def check_6cddcc966663_31 := ceilingMet 3
theorem rule_6cddcc966663_31 (actual : Nat) : check_6cddcc966663_31 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6cddcc966663_31 2, check_6cddcc966663_31 3, check_6cddcc966663_31 4) = (true, true, false) := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文
第三十二条　违反本条例规定，荔枝种植企业、农民专业合作社和家庭农场未建立生产记录，未及时记载生产事项的，由县级以上人民政府农业（果业）行政主管部门责令限期改正；逾期不改正的，可以处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_d7155a6f3d66_32 := ceilingMet 200000
theorem rule_d7155a6f3d66_32 (actual : Nat) : check_d7155a6f3d66_32 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_d7155a6f3d66_32 199999, check_d7155a6f3d66_32 200000, check_d7155a6f3d66_32 200001) = (true, true, false) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十二条　发起人在接到登记管理机关准予筹备的决定后，应当在一个月内，通过报纸、网站向社会发布筹备公告，并接受同行业经济组织的入会申请。
发起人应当在登记管理机关作出准予筹备的决定之日起六个月内召开筹备大会。
筹备大会行使下列职权：
（一）通过协会章程和选举办法；
（二）选举产生协会的组织机构。
筹备大会必须有全体申请人的三分之二以上出席；协会章程由出席会议的申请人的三分之二以上通过，筹备大会的其他决议由出席会议的申请人的过半数通过。
过半数 · 「过半数」
-/
def check_1ed78d4841c5_12 := moreThanHalf
theorem rule_1ed78d4841c5_12 (total yes : Nat) :
    check_1ed78d4841c5_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1ed78d4841c5_12 6 3, check_1ed78d4841c5_12 6 4, check_1ed78d4841c5_12 5 3, check_1ed78d4841c5_12 5 6, check_1ed78d4841c5_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第二十二条　会员（会员代表）大会是协会的权力机构，依照法律、法规和协会章程的规定组成，行使下列职权：
（一）决定协会的业务范围和工作职权；
（二）选举或者罢免会长、副会长、理事、监事；
（三）审议理事会、监事会的年度工作报告、年度财务预决算方案；
（四）审议理事会对会员除名的提议；
（五）对协会变更、解散和清算等事项作出决议；
（六）改变或者撤销理事会不适当的决定；
（七）修改章程；
（八）章程规定的其他职权。
对前款规定的事项作出决议，应当由全体会员（会员代表）的过半数通过。
过半数 · 「过半数」
-/
def check_1ed78d4841c5_22 := moreThanHalf
theorem rule_1ed78d4841c5_22 (total yes : Nat) :
    check_1ed78d4841c5_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1ed78d4841c5_22 6 3, check_1ed78d4841c5_22 6 4, check_1ed78d4841c5_22 5 3, check_1ed78d4841c5_22 5 6, check_1ed78d4841c5_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第三十六条　行业协会有下列情形之一的，由登记管理机关给予警告，责令改正；情节严重的，予以撤销登记：
（一）未按照章程规定的宗旨和业务范围进行活动的；
（二）对分支机构、代表机构疏于管理，造成严重后果的；
（三） 提供虚假或者隐瞒重要事实的财务预算、决算报告的；
（四）违法或者违反章程规定收取会费、取得其他收入或者使用资助、捐赠的；
（五）有本条例第二十八条规定情形的。
前款规定的行为有违法经营额或者违法所得的，予以没收，并处违法经营额一倍以上三倍以下或者违法所得三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_1ed78d4841c5_36 := scaledBand 3 5
theorem rule_1ed78d4841c5_36 (base paid : Nat) :
    check_1ed78d4841c5_36 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_1ed78d4841c5_36 101 302, check_1ed78d4841c5_36 101 303, check_1ed78d4841c5_36 101 505, check_1ed78d4841c5_36 101 506, check_1ed78d4841c5_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文
第二十七条　开展行政执法监督，可以采取下列措施：
（一）查阅、调取行政执法案卷和其他有关材料；
（二）询问行政执法人员、行政相对人和其他相关人员，并制作询问笔录；
（三）组织实地调查、勘验，或者进行必要的录音、录像、拍照等；
（四）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验；
（五）组织召开座谈会、论证会，听取行政相对人、专家、学者的意见；
（六）法律、法规、规章规定的其他措施。
调查取证时，行政执法监督工作人员不得少于两人，并出示省人民政府统一制发的行政执法督察证件。
数量下限 · 「不得少于两人」
-/
def check_c63a87e21e80_27 := floorMet 2
theorem rule_c63a87e21e80_27 (actual : Nat) : check_c63a87e21e80_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c63a87e21e80_27 1, check_c63a87e21e80_27 2, check_c63a87e21e80_27 3) = (false, true, true) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第十四条　见义勇为评定委员会应当将拟确认为见义勇为人员的事迹向社会公示，公示时间不得少于七日。为保护拟确认为见义勇为的人员及其近亲属安全或者因法定事由需要保密的，可以不公示。
数量下限 · 「不得少于七日」
-/
def check_7bee37c14c0c_14 := floorMet 7
theorem rule_7bee37c14c0c_14 (actual : Nat) : check_7bee37c14c0c_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7bee37c14c0c_14 6, check_7bee37c14c0c_14 7, check_7bee37c14c0c_14 8) = (false, true, true) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第十七条　交通信号、交通技术监控设备的设置应当征求公安机关交通管理部门的意见，符合道路交通安全、畅通的要求和国家标准，并保持清晰、醒目、准确、完好。
道路主管部门或者交通设施管理部门应当根据道路通行需要或者公安机关交通管理部门的建议，及时增设、调换、更新道路交通信号灯、交通标志、交通标线。增设、调换、更新限制性的道路交通信号灯、交通标志、交通标线，应当提前十个工作日向社会公告，广泛进行宣传。
任何单位和个人不得设置、移动、占用、损毁交通信号和交通技术监控设备。
提前量 · 「提前十个工作日」
-/
def check_9798e26ad56c_17 := leadDifference 10
theorem rule_9798e26ad56c_17 (actual : Nat) : check_9798e26ad56c_17 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_9798e26ad56c_17 9, check_9798e26ad56c_17 10, check_9798e26ad56c_17 11) = (-1, 0, 1) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第二十一条　国道、省道穿越城镇的路段，有条件的应当设置中心隔离设施、交通信号灯、照明、机动车与非机动车隔离栏等交通安全设施。
设有中心隔离设施的公路，确有需要设置缺口的，间隔不得少于五百米。
数量下限 · 「不得少于五百米」
-/
def check_9798e26ad56c_21 := floorMet 500
theorem rule_9798e26ad56c_21 (actual : Nat) : check_9798e26ad56c_21 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_9798e26ad56c_21 499, check_9798e26ad56c_21 500, check_9798e26ad56c_21 501) = (false, true, true) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第二十六条　县级以上人民政府对机动车、非机动车限制、禁止通行区域或者道路作出规定，应当提前十五个工作日向社会公告，必要时公开征求意见。
提前量 · 「提前十五个工作日」
-/
def check_9798e26ad56c_26 := leadDifference 15
theorem rule_9798e26ad56c_26 (actual : Nat) : check_9798e26ad56c_26 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_9798e26ad56c_26 14, check_9798e26ad56c_26 15, check_9798e26ad56c_26 16) = (-1, 0, 1) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第三十三条　两轮摩托车只允许在后座位置搭载一人，但不得搭载未满十二周岁的未成年人。
摩托车行驶时，驾驶人以及乘坐人员应当配戴符合国家规定标准的安全头盔，并系扣牢固。驾驶人应当督促乘坐人员正确使用安全头盔，不得在乘坐人员未按照规定使用安全头盔的情况下驾驶摩托车。
未满周岁 · 「未满十二周岁」
-/
def check_9798e26ad56c_33 := younger 12
theorem rule_9798e26ad56c_33 (actual : Nat) : check_9798e26ad56c_33 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_9798e26ad56c_33 11, check_9798e26ad56c_33 12, check_9798e26ad56c_33 13) = (true, false, false) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第三十六条　非机动车和行人不得进入城市快速路、高速公路。
在没有划分非机动车道和人行道的道路，非机动车和行人应当在道路两侧通行。通行宽度从道路（不含路肩）右侧边缘线算起，行人不得超过一米，电动自行车、自行车不得超过一点五米，三轮车不得超过二点二米，畜力车不得超过二点六米。
数量上限 · 「不得超过一米」
-/
def check_9798e26ad56c_36 := ceilingMet 1
theorem rule_9798e26ad56c_36 (actual : Nat) : check_9798e26ad56c_36 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9798e26ad56c_36 0, check_9798e26ad56c_36 1, check_9798e26ad56c_36 2) = (true, true, false) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第三十七条　自行车、电动自行车在城市市区道路上不得载人，但安装有固定安全座椅的，可以附载一名身高一点二米以下儿童。在其他道路上载人不得超过一人。
残疾人机动轮椅车等其他非机动车载人的规定，由地级以上市人民政府根据当地实际情况制定，报省人民政府批准。
数量上限 · 「不得超过一人」
-/
def check_9798e26ad56c_37 := ceilingMet 1
theorem rule_9798e26ad56c_37 (actual : Nat) : check_9798e26ad56c_37 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9798e26ad56c_37 0, check_9798e26ad56c_37 1, check_9798e26ad56c_37 2) = (true, true, false) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第四十六条　机动车与非机动车驾驶人、行人之间发生交通事故，造成人身伤亡、财产损失的，由保险公司在机动车第三者责任强制保险责任限额范围内予以赔偿。不足的部分，按照下列规定承担赔偿责任：
（一）非机动车驾驶人、行人无事故责任的，由机动车一方承担赔偿责任；
（二）非机动车驾驶人、行人负事故次要责任的，由机动车一方承担百分之八十的赔偿责任；
（三）非机动车驾驶人、行人负事故同等责任的，由机动车一方承担百分之六十的赔偿责任；
（四）非机动车驾驶人、行人负事故主要责任的，由机动车一方承担百分之四十的赔偿责任；
（五）非机动车驾驶人、行人负事故全部责任的，由机动车一方承担不超过百分之十的赔偿责任。
交通事故的损失是由非机动车驾驶人、行人故意造成的，机动车一方不承担责任。
非机动车驾驶人、行人与处于静止状态的机动车发生交通事故，机动车一方无交通事故责任的，不承担赔偿责任。
未参加机动车第三者责任强制保险的，由机动车方在该车应当投保的最低保险责任限额内予以赔偿，对超过最低保险责任限额的部分，按照第一款的规定赔偿。
比例上限 · 「不超过百分之十」
-/
def check_9798e26ad56c_46 := fractionMax 10 100
theorem rule_9798e26ad56c_46 (total part : Nat) :
    check_9798e26ad56c_46 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_9798e26ad56c_46 100 9, check_9798e26ad56c_46 100 10, check_9798e26ad56c_46 100 11, check_9798e26ad56c_46 0 0, check_9798e26ad56c_46 100 101) =
    (true, true, false, false, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十一条　违反本条例第十四条第三款规定，人工繁育非国家重点保护野生动物未持有种源合法来源证明的，由县级以上野生动物保护主管部门没收野生动物及其制品，可以并处野生动物及其制品价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_325032f06bc0_41 := scaledBand 1 3
theorem rule_325032f06bc0_41 (base paid : Nat) :
    check_325032f06bc0_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_325032f06bc0_41 101 100, check_325032f06bc0_41 101 101, check_325032f06bc0_41 101 303, check_325032f06bc0_41 101 304, check_325032f06bc0_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十三条　违反本条例第二十三条、第二十六条第一款、第二十七条规定，未经批准、未取得或者未按照规定使用专用标识，或者未持有、未附有其他合法来源证明出售、购买、利用、运输、携带、寄递野生动物及其制品的，由县级以上野生动物保护、市场监督管理、邮政管理部门按照职责分工没收野生动物及其制品和违法所得，并按照以下规定处以罚款；情节严重的，吊销相关许可、撤销批准文件、收回专用标识；构成犯罪的，依法追究刑事责任：
（一）属于国家重点保护野生动物的，并处野生动物及其制品价值二倍以上二十倍以下的罚款；
（二）属于非国家重点保护野生动物的，并处野生动物价值二倍以上十倍以下的罚款；
（三）以食用为目的出售、购买、运输、携带、寄递其他陆生野生动物和省禁止交易的其他野生动物的，并处野生动物价值一倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上二十倍以下的罚款」
-/
def check_325032f06bc0_43 := scaledBand 2 20
theorem rule_325032f06bc0_43 (base paid : Nat) :
    check_325032f06bc0_43 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 18 * base :=
  scaled_offset 2 20 base paid (by decide)
example : (check_325032f06bc0_43 101 201, check_325032f06bc0_43 101 202, check_325032f06bc0_43 101 2020, check_325032f06bc0_43 101 2021, check_325032f06bc0_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十五条　违反本条例第二十九条第一款、第三十条规定，食用野生动物的，由县级以上林业、农业农村、市场监督管理等部门按照职责分工责令停止违法行为，按以下规定对食用者进行处罚；对组织食用的，从重处罚：
（一）属于国家重点保护野生动物及其制品的，处野生动物及其制品价值二倍以上二十倍以下的罚款；
（二）属于非国家重点保护野生动物或者其他陆生野生动物的，处野生动物价值一倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上二十倍以下的罚款」
-/
def check_325032f06bc0_45 := scaledBand 2 20
theorem rule_325032f06bc0_45 (base paid : Nat) :
    check_325032f06bc0_45 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 18 * base :=
  scaled_offset 2 20 base paid (by decide)
example : (check_325032f06bc0_45 101 201, check_325032f06bc0_45 101 202, check_325032f06bc0_45 101 2020, check_325032f06bc0_45 101 2021, check_325032f06bc0_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十四条　违反本条例第三十五条第四款规定，设置影响船舶安全航行和避风的养殖和捕捞等设施的，由负责航道管理的部门责令改正，对单位处五万元以下罚款，对个人处二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_86217c80e785_64 := ceilingMet 5000000
theorem rule_86217c80e785_64 (actual : Nat) : check_86217c80e785_64 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_86217c80e785_64 4999999, check_86217c80e785_64 5000000, check_86217c80e785_64 5000001) = (true, true, false) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文
第九条　审计机关进行审计或者审计调查时，有权就审计事项的有关问题向有关单位和个人进行调查。审计机关调查时应当出具审计通知书或者审计调查通知书副本，以及审计人员工作证件，并不得少于两人。
有关单位和个人应当配合审计机关工作，如实向审计机关反映情况，及时提供会计凭证、会计账簿、财务会计报告及其他有关资料，并对所反映情况和所提供材料的真实性和完整性负责。
数量下限 · 「不得少于两人」
-/
def check_25e18ebc5137_9 := floorMet 2
theorem rule_25e18ebc5137_9 (actual : Nat) : check_25e18ebc5137_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_25e18ebc5137_9 1, check_25e18ebc5137_9 2, check_25e18ebc5137_9 3) = (false, true, true) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第二十七条　餐饮服务企业采购食品、食品添加剂、食品相关产品的，应当查验、索取并留存供货者的许可证照、产品合格证明等文件和每笔供货清单，按照采购品种、进货时间先后顺序建立采购记录，并保存相关凭证。记录、票据的保存期限不得少于食品保质期满后六个月。其他餐饮服务提供者相关采购记录、凭证的保存期限不得少于三个月。
餐饮服务提供者购置、使用集中消毒服务单位供应的餐具、饮具的，应当索取并留存集中消毒服务单位的资质证明与餐具、饮具消毒合格证明、每笔采购清单。相关证明和采购清单的保存期限不得少于消毒餐具饮具使用期限到期后六个月。
数量下限 · 「不得少于三个月」
-/
def check_963e732d8d37_27 := floorMet 3
theorem rule_963e732d8d37_27 (actual : Nat) : check_963e732d8d37_27 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_963e732d8d37_27 2, check_963e732d8d37_27 3, check_963e732d8d37_27 4) = (false, true, true) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第十六条　食品小作坊应当建立进货（原辅材料）、销售台账，食品召回和销毁记录。相关记录、票据的保存期不得少于食品保质期满后六个月；没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_3a2b557dc59b_16 := floorMet 1
theorem rule_3a2b557dc59b_16 (actual : Nat) : check_3a2b557dc59b_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3a2b557dc59b_16 0, check_3a2b557dc59b_16 1, check_3a2b557dc59b_16 2) = (false, true, true) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第二十一条　食品摊贩实行登记管理。取得食品摊贩登记卡的，无需向工商行政管理部门申请办理登记手续，即可从事食品经营活动。
乡镇人民政府、街道办事处负责食品摊贩登记工作，并将登记的食品摊贩信息告知食品药品监督管理部门。
申请食品摊贩登记卡，应当提交下列材料：
（一）申请人的身份证复印件及联系方式；
（二）拟经营食品类别以及食品原料来源的说明；
（三）从事直接接触入口食品工作的人员的有效健康证明。
食品摊贩登记卡的有效期不超过一年，有效期届满三十日前向原登记部门提出延续申请。逾期提出延续申请的，按照新申请登记卡办理。
原登记部门应当根据申请，在食品摊贩登记卡有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。
数量上限 · 「不超过一年」
-/
def check_3a2b557dc59b_21 := ceilingMet 1
theorem rule_3a2b557dc59b_21 (actual : Nat) : check_3a2b557dc59b_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3a2b557dc59b_21 0, check_3a2b557dc59b_21 1, check_3a2b557dc59b_21 2) = (true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第二十七条　食品摊贩应当保存所采购的食品、食品添加剂、食品相关产品的票据凭证，保存期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3a2b557dc59b_27 := floorMet 30
theorem rule_3a2b557dc59b_27 (actual : Nat) : check_3a2b557dc59b_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3a2b557dc59b_27 29, check_3a2b557dc59b_27 30, check_3a2b557dc59b_27 31) = (false, true, true) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十条　违反本条例第十四条和第十五条规定，食品小作坊生产加工禁止生产加工食品的，由食品药品监督管理部门没收违法所得和违法生产的食品以及用于违法生产的工具、设备、原料等物品；违法生产的食品货值不足一万元的，并处一万元以上十万元以下罚款；货值一万元以上的，并处金额十倍以上二十倍以下罚款；情节严重的，吊销食品小作坊登记证；构成犯罪的，依法追究刑事责任。
明知从事前款规定的违法行为，仍为其提供生产场所或者其他条件的，由食品药品监督管理部门责令停止违法行为，没收违法所得，并处一万元以上十万元以下罚款；使消费者的合法权益受到损害的，应当与食品小作坊承担连带责任。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_3a2b557dc59b_50 := scaledBand 10 20
theorem rule_3a2b557dc59b_50 (base paid : Nat) :
    check_3a2b557dc59b_50 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_3a2b557dc59b_50 101 1009, check_3a2b557dc59b_50 101 1010, check_3a2b557dc59b_50 101 2020, check_3a2b557dc59b_50 101 2021, check_3a2b557dc59b_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第二十二条　学校和实习单位不得有下列行为：
（一）安排未满十六周岁学生顶岗实习；
（二）安排学生到夜总会、歌厅、洗浴中心等场所实习；
（三）安排学生从事高毒、易燃易爆、国家规定的第四级体力劳动强度以及其他具有安全隐患的劳动，但完成学生本专业实习所必需的除外；
（四）安排学生在需要相应职业资格的岗位上顶岗实习；
（五）安排学生周实习时间超过四十小时；
（六）委托中介机构或者个人代为组织和管理实习；
（七）其他影响实习学生人身安全、身心健康的行为。
未满周岁 · 「未满十六周岁」
-/
def check_ba9d2c273243_22 := younger 16
theorem rule_ba9d2c273243_22 (actual : Nat) : check_ba9d2c273243_22 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_ba9d2c273243_22 15, check_ba9d2c273243_22 16, check_ba9d2c273243_22 17) = (true, false, false) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第三十五条　见习期限一般为三个月至六个月，最长不超过十二个月。
数量上限 · 「不超过十二个月」
-/
def check_ba9d2c273243_35 := ceilingMet 12
theorem rule_ba9d2c273243_35 (actual : Nat) : check_ba9d2c273243_35 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_ba9d2c273243_35 11, check_ba9d2c273243_35 12, check_ba9d2c273243_35 13) = (true, true, false) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第五十四条　学校有下列行为之一的，由教育行政主管部门处以警告、责令改正，对拒不改正或者因工作失误造成重大损失的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：
（一）未按规定安排实习经费或者挪用实习经费的；
（二）安排未满十六周岁学生顶岗实习的；
（三）安排学生到夜总会、歌厅、洗浴中心等场所实习的；
（四）拖欠、克扣学生实习补助的；
（五）未按照协议为学生购买意外伤害保险的；
（六）发现实习单位违反本条例规定侵害学生权益未及时采取有效措施制止的；
（七）其他影响学生实习或者侵害学生合法权益的行为的。
未满周岁 · 「未满十六周岁」
-/
def check_ba9d2c273243_54 := younger 16
theorem rule_ba9d2c273243_54 (actual : Nat) : check_ba9d2c273243_54 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_ba9d2c273243_54 15, check_ba9d2c273243_54 16, check_ba9d2c273243_54 17) = (true, false, false) := by decide

end LocalLaw.Supplement
