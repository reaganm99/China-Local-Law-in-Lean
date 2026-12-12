import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第四条　市、县（市、区）人民政府应当加强对村民住房建设管理工作的领导，主要履行下列职责：
（一）将村民住房建设纳入本行政区域国土空间规划；
（二）建立村民住房建设联合管理工作制度和执法机制；
（三）明确乡镇人民政府、街道办事处村民住房建设管理机构和管理人员，组织开展业务培训；
（四）将村庄规划编制、农村住房建设图集编制、集中居住区公共配套设施建设、相关奖励和补助、执法管理等经费纳入本级预算。
分项义务 · 「市、县（市、区）人民政府应当加强对村民住房建设管理工作的领导，主要履行下列职责：」
-/
def check_52d8074c8eb8_4 := review .obligation 4
theorem rule_52d8074c8eb8_4 (xs : List Item) :
    check_52d8074c8eb8_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_52d8074c8eb8_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_52d8074c8eb8_4 (List.replicate 4 .yes) = .clear := by decide
example : check_52d8074c8eb8_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_52d8074c8eb8_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第六条　乡镇人民政府、街道办事处具体负责村民住房建设的管理和服务工作，主要履行下列职责：
（一）根据法律、法规授权以及市、县（市、区）人民政府有关主管部门的委托，实施村民住房建设有关行政审批和综合执法；
（二）指导村民委员会做好村民住房建设自治管理，鼓励通过成立村民住房建设理事会和制定村规民约等自治方式，对村民住房建设进行规范管理；
（三）对村民住房建设情况进行动态巡查，及时制止、查处违法建设行为；
（四）建立村民住房建设管理档案，实行一户一档。
分项义务 · 「乡镇人民政府、街道办事处具体负责村民住房建设的管理和服务工作，主要履行下列职责：」
-/
def check_52d8074c8eb8_6 := review .obligation 4
theorem rule_52d8074c8eb8_6 (xs : List Item) :
    check_52d8074c8eb8_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_52d8074c8eb8_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_52d8074c8eb8_6 (List.replicate 4 .yes) = .clear := by decide
example : check_52d8074c8eb8_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_52d8074c8eb8_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第十一条　村民住房建设，应当遵守下列规定：
（一）符合乡镇国土空间规划和村庄规划，节约使用土地；
（二）按照规划选址，避开地质灾害、洪涝灾害、地下采空、地震断裂带等危险区域，严格控制削坡建房；
（三）符合公路沿线、高速公路沿线、电力线路、铁路线路安全保护区范围、机场周边、河湖岸线区域、生态保护区等有关控制标准；
（四）符合省、市规定的宅基地面积、建筑层数和层高标准；
（五）法律、法规的其他规定。
鼓励结合集镇建设、新农村建设、农村土地综合整治工作统建联建村民住房，引导新建村民住房适度有序集中。
分项义务 · 「村民住房建设，应当遵守下列规定：」
-/
def check_52d8074c8eb8_11 := review .obligation 5
theorem rule_52d8074c8eb8_11 (xs : List Item) :
    check_52d8074c8eb8_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_52d8074c8eb8_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_52d8074c8eb8_11 (List.replicate 5 .yes) = .clear := by decide
example : check_52d8074c8eb8_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_52d8074c8eb8_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第十七条　村民申请住房建设，应当提交下列材料：
（一）住房建设申请书；
（二）住房建设审批表；
（三）申请人身份证和户口簿；
（四）住房建设设计方案或者从村民住房建设图集选取的设计方案。
易地新建住房的，应当提供同意自愿退出原宅基地以及其他附属设施用地，并按规定交由集体经济组织调剂处理的承诺书。
村民住房建设申请书、审批表、承诺书和公示牌格式，由市农业农村主管部门会同市自然资源和规划、住房和城乡建设主管部门制定并公布。
分项义务 · 「村民申请住房建设，应当提交下列材料：」
-/
def check_52d8074c8eb8_17 := review .obligation 4
theorem rule_52d8074c8eb8_17 (xs : List Item) :
    check_52d8074c8eb8_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_52d8074c8eb8_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_52d8074c8eb8_17 (List.replicate 4 .yes) = .clear := by decide
example : check_52d8074c8eb8_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_52d8074c8eb8_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文
第十七条　保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）历史文化街区、名镇、名村的核心保护范围和建设控制地带；
（五）保护规划分期实施方案。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_4b5aa0d8d87f_17 := review .obligation 5
theorem rule_4b5aa0d8d87f_17 (xs : List Item) :
    check_4b5aa0d8d87f_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4b5aa0d8d87f_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4b5aa0d8d87f_17 (List.replicate 5 .yes) = .clear := by decide
example : check_4b5aa0d8d87f_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_4b5aa0d8d87f_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文
第二十五条　历史建筑的保护责任人应当履行下列责任：
（一）按照有关消防技术标准和规范设置消防设施；
（二）保障结构安全，发现存在安全隐患时应当及时采取安全防范措施，并向有关行政主管部门报告；
（三）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（市、区）人民政府城乡规划行政主管部门会同同级文物行政主管部门批准，并依照有关法律、法规的规定办理相关手续；
（四）按照保护规划的要求合理使用历史建筑；
（五）法律、法规规定的其他责任。
分项义务 · 「历史建筑的保护责任人应当履行下列责任：」
-/
def check_4b5aa0d8d87f_25 := review .obligation 5
theorem rule_4b5aa0d8d87f_25 (xs : List Item) :
    check_4b5aa0d8d87f_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4b5aa0d8d87f_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4b5aa0d8d87f_25 (List.replicate 5 .yes) = .clear := by decide
example : check_4b5aa0d8d87f_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_4b5aa0d8d87f_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文
第十五条　养犬人应当遵守下列规定：
（一）防止犬吠干扰他人正常生活；
（二）携犬出户为犬只佩戴智能犬牌；
（三）携犬出户使用约束绳（链）牵领，约束绳（链）长度不得超过1.5米；
（四）及时清理犬只粪便；
（五）不得占用公共区域饲养犬只；
（六）不得伪造、变造、冒用、转让、买卖养犬管理相关证件；
（七）不得由未成年人单独携犬出户；
（八）采取安全措施，防止犬只恐吓、伤害他人；
（九）法律、法规规定的其他义务。
鼓励养犬人对饲养的犬只实行绝育措施，投保犬只责任保险。
犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，先行垫付医疗费用，依法承担相应的法律责任。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_72061826798d_15 := review .obligation 9
theorem rule_72061826798d_15 (xs : List Item) :
    check_72061826798d_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_72061826798d_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_72061826798d_15 (List.replicate 9 .yes) = .clear := by decide
example : check_72061826798d_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_72061826798d_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第二条　本市行政区域内城区农贸市场（以下简称农贸市场）的规划建设、经营规范和监督管理等活动，适用本条例。
本条例所称农贸市场，是指在本市行政区域城市规划建设区内依法设立有固定交易场所和相应配套设施，以食用农产品现货经营为主的，具有公益性质的公共交易场所。
本条例所称农贸市场开办者，是指依法为场内经营者提供场地、设施和服务，从事农贸市场经营和管理活动的公民、法人或者其他组织。
本条例所称场内经营者，是指在农贸市场内从事经营活动的公民、法人或者其他组织。
地域和事项 · 「本市行政区域内城区农贸市场（以下简称农贸市场）的规划建设、经营规范和监督管理等活动，适用本条例。」
-/
def domain_c4557adc36ee_2 : Domain := ⟨"湖南省", "郴州市", "城区农贸市场（以下简称农贸市场）的规划建设、经营规范和监督管理等活动", false⟩
def check_c4557adc36ee_2 := route domain_c4557adc36ee_2
theorem rule_c4557adc36ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4557adc36ee_2 p c fact other = .included ↔ territory domain_c4557adc36ee_2 p c ∧
    fact domain_c4557adc36ee_2.subject = .yes ∧ (domain_c4557adc36ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4557adc36ee_2 p c fact other
example : check_c4557adc36ee_2 "湖南省" "郴州市" (fun _ => .yes) .no = .included := by decide
example : check_c4557adc36ee_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4557adc36ee_2 "湖南省" "郴州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文
第二条　本市行政区域内居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益互助服务组成的，以满足居家老年人需求的养老服务。
居家养老服务主要包括以下内容：
（一）助餐、助浴、助洁、助行、代办、短期托养、日间照料等生活照料服务；
（二）家庭护理、保健指导、医疗康复、临终关怀等医疗卫生健康服务；
（三）关怀访视、生活陪伴、心理咨询、情绪疏导等精神慰藉服务；
（四）文体娱乐、教育培训等文娱教育服务；
（五）法律服务、安全指导、紧急救援等其他居家养老服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理，适用本条例。」
-/
def domain_422c45febc0c_2 : Domain := ⟨"湖南省", "郴州市", "居家养老服务及其监督管理", false⟩
def check_422c45febc0c_2 := route domain_422c45febc0c_2
theorem rule_422c45febc0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_422c45febc0c_2 p c fact other = .included ↔ territory domain_422c45febc0c_2 p c ∧
    fact domain_422c45febc0c_2.subject = .yes ∧ (domain_422c45febc0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_422c45febc0c_2 p c fact other
example : check_422c45febc0c_2 "湖南省" "郴州市" (fun _ => .yes) .no = .included := by decide
example : check_422c45febc0c_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_422c45febc0c_2 "湖南省" "郴州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德规范，维护公序良俗、引领社会风尚、弘扬民族精神和时代精神、体现社会进步的行为。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_d2315485ce1c_2 : Domain := ⟨"湖南省", "郴州市", "文明行为促进及其相关工作", false⟩
def check_d2315485ce1c_2 := route domain_d2315485ce1c_2
theorem rule_d2315485ce1c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2315485ce1c_2 p c fact other = .included ↔ territory domain_d2315485ce1c_2 p c ∧
    fact domain_d2315485ce1c_2.subject = .yes ∧ (domain_d2315485ce1c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2315485ce1c_2 p c fact other
example : check_d2315485ce1c_2 "湖南省" "郴州市" (fun _ => .yes) .no = .included := by decide
example : check_d2315485ce1c_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2315485ce1c_2 "湖南省" "郴州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文
第二十条　除本条例第十九条规定的禁止行为外，在苏仙岭―万华岩风景名胜区一级保护区、二级保护区、三级保护区内，还禁止下列行为：
（一）开山、开矿、探矿、选矿、采石等破坏景观、植被、地形地貌的；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性等物品设施的；
（三）烧山、烧木炭、烧砖瓦、烧石灰、烧田埂、开荒、挖沙等破坏景观、植被、地形地貌的；
（四）猎捕野生动物的；
（五）在水体炸鱼、毒鱼、电鱼的；
（六）葬坟、修坟立碑的；
（七）毁坏、擅自移动界桩位置或者其他边界标志的；
（八）损毁导览图、路标、安全警示标牌等公共设施的；
（九）燃放孔明灯等带有明火的空中飘移物，在禁烟、禁火区内吸烟、生火、烧香点烛、燃放烟花爆竹的；
（十）在景物、设施上刻划、涂污或者乱扔垃圾的；
（十一）砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的；
（十二）破坏自然水系或者向河流、湖泊超标排放污水、倾倒垃圾和其他污染物的；
（十三）法律、法规规定的其他禁止行为。
分项禁止 · 「除本条例第十九条规定的禁止行为外，在苏仙岭―万华岩风景名胜区一级保护区、二级保护区、三级保护区内，还禁止下列行为：」
-/
def check_2e11101802d3_20 := review .prohibition 13
theorem rule_2e11101802d3_20 (xs : List Item) :
    check_2e11101802d3_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_2e11101802d3_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_2e11101802d3_20 (List.replicate 13 .no) = .clear := by decide
example : check_2e11101802d3_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_2e11101802d3_20 (List.replicate 12 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
