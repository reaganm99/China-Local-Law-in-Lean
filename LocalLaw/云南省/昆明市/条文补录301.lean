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

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文
第五条　教育行政部门根据对学校管理的权限履行下列职责：
（一）制定并组织实施学校安全管理工作责任制和考核办法，督促学校建立并落实安全管理制度；
（二）指导学校制定突发事件应急预案，督促学校定期演练；
（三）联合相关部门定期对学校开展安全检查，督促学校及时消除安全隐患，落实整改措施；
（四）建立学校安全事故责任追究制，指导、协助学校处理安全事故；
（五）指导学校对学生进行安全教育，将安全教育、心理健康教育列入教育教学计划；
（六）定期组织学校负责人、学校安全管理人员进行安全管理培训；
（七）法律、法规和规章规定的其他职责。
分项义务 · 「教育行政部门根据对学校管理的权限履行下列职责：」
-/
def check_fe97ab6ebb28_5 := review .obligation 7
theorem rule_fe97ab6ebb28_5 (xs : List Item) :
    check_fe97ab6ebb28_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fe97ab6ebb28_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fe97ab6ebb28_5 (List.replicate 7 .yes) = .clear := by decide
example : check_fe97ab6ebb28_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_fe97ab6ebb28_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文
第三条　本市行政区域内中小学、幼儿园场地校舍的规划、建设和保护，适用本条例。
地域和事项 · 「本市行政区域内中小学、幼儿园场地校舍的规划、建设和保护，适用本条例。」
-/
def domain_2bcc2f292a39_3 : Domain := ⟨"云南省", "昆明市", "中小学、幼儿园场地校舍的规划、建设和保护", false⟩
def check_2bcc2f292a39_3 := route domain_2bcc2f292a39_3
theorem rule_2bcc2f292a39_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2bcc2f292a39_3 p c fact other = .included ↔ territory domain_2bcc2f292a39_3 p c ∧
    fact domain_2bcc2f292a39_3.subject = .yes ∧ (domain_2bcc2f292a39_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2bcc2f292a39_3 p c fact other
example : check_2bcc2f292a39_3 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_2bcc2f292a39_3 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2bcc2f292a39_3 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文
第二条　本市行政区域内人民防空工程的规划、建设、使用、维护、改造、拆除、报废及其监督管理活动，适用本条例。
本条例所称的人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。
地域和事项 · 「本市行政区域内人民防空工程的规划、建设、使用、维护、改造、拆除、报废及其监督管理活动，适用本条例。」
-/
def domain_f9dae1a85e8b_2 : Domain := ⟨"云南省", "昆明市", "人民防空工程的规划、建设、使用、维护、改造、拆除、报废及其监督管理活动", false⟩
def check_f9dae1a85e8b_2 := route domain_f9dae1a85e8b_2
theorem rule_f9dae1a85e8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9dae1a85e8b_2 p c fact other = .included ↔ territory domain_f9dae1a85e8b_2 p c ∧
    fact domain_f9dae1a85e8b_2.subject = .yes ∧ (domain_f9dae1a85e8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9dae1a85e8b_2 p c fact other
example : check_f9dae1a85e8b_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_f9dae1a85e8b_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9dae1a85e8b_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文
第十四条　市、县（市、区）人民防空主管部门负责人民防空工程的质量监督管理，履行下列职责：
（一）对竣工验收的组织、程序、内容进行监督；
（二）审查施工单位出具的人民防空工程质量竣工报告、勘察设计单位出具的人民防空工程质量检查报告、监理单位出具的人民防空工程质量评估报告；
（三）对工程实体质量抽查和工程观感质量验收情况进行监督；
（四）对工程质量检验评定资料进行监督检查；
（五）对工程质量评定等级及质量问题的整改意见进行监督。
分项义务 · 「市、县（市、区）人民防空主管部门负责人民防空工程的质量监督管理，履行下列职责：」
-/
def check_f9dae1a85e8b_14 := review .obligation 5
theorem rule_f9dae1a85e8b_14 (xs : List Item) :
    check_f9dae1a85e8b_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f9dae1a85e8b_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f9dae1a85e8b_14 (List.replicate 5 .yes) = .clear := by decide
example : check_f9dae1a85e8b_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_f9dae1a85e8b_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第二十八条　公共汽车客运经营者应当遵守下列规定：
（一）依法运营，服从管理；
（二）执行行业标准、规范，保证服务质量；
（三）开展安全教育，加强行车安全管理，保证运营安全；
（四）定期对客运车辆进行维护和检测，保持车辆技术、性能符合运营安全、环保、节能标准；
（五）按照有关规定投保相应的险种；
（六）按照核准的收费标准收费，提供有效的报销票证，执行相关优惠或者免费乘车的规定；
（七）遇有抢险救灾、突发性事件以及重大活动等情况时，服从当地政府的统一调度和指挥。
分项义务 · 「公共汽车客运经营者应当遵守下列规定：」
-/
def check_d63762267307_28 := review .obligation 7
theorem rule_d63762267307_28 (xs : List Item) :
    check_d63762267307_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d63762267307_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d63762267307_28 (List.replicate 7 .yes) = .clear := by decide
example : check_d63762267307_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_d63762267307_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第二十九条　投入运营的公共汽车客运车辆应当符合下列规定：
（一）车辆性能符合国家规定的安全技术标准，污染物排放符合国家标准并达到相关要求；
（二）车辆整洁、设施完好；
（三）配置救生锤、灭火器等安全设备；
（四）安装具有行驶记录功能、符合标准的卫星定位装置，接入符合标准的监控平台或者监控端；
（五）在规定位置标明公共汽车客运类型、线路站点、票价、安全乘车须知和投诉电话等内容。
分项义务 · 「投入运营的公共汽车客运车辆应当符合下列规定：」
-/
def check_d63762267307_29 := review .obligation 5
theorem rule_d63762267307_29 (xs : List Item) :
    check_d63762267307_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d63762267307_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d63762267307_29 (List.replicate 5 .yes) = .clear := by decide
example : check_d63762267307_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_d63762267307_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第三十条　驾驶员、乘务员应当遵守下列规定：
（一）遵守行业管理及服务规范，着装整洁，安全、文明行车；
（二）遵守道路交通安全法律、法规，按规定携带、佩带相关证件；
（三）正确及时播报线路名称、走向、停靠站点和相关提示语，依次进站，规范停靠；
（四）引导乘客有序乘车、文明让座，为需要协助的乘客提供必要的帮助；
（五）不得拒载乘客、中途甩客、滞站揽客或者到站不停；
（六）在运营过程中因故不能继续运营时，应当安排乘客免费换乘同线路同方向运营车辆或者调派车辆；
（七）驾驶员连续驾驶时间不得超过4个小时。
分项义务 · 「驾驶员、乘务员应当遵守下列规定：」
-/
def check_d63762267307_30 := review .obligation 7
theorem rule_d63762267307_30 (xs : List Item) :
    check_d63762267307_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d63762267307_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d63762267307_30 (List.replicate 7 .yes) = .clear := by decide
example : check_d63762267307_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_d63762267307_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第三十一条　乘客应当遵守下列规定：
（一）遵守社会公德，文明乘车；
（二）购票或者持有效票证乘车；
（三）不得携带宠物或者其他有碍乘客安全的物品乘车；
（四）不得携带管制器具以及爆炸性、易燃性、放射性、毒害性、腐蚀性等物品乘车；
（五）不得在车厢内吸烟、随地吐痰、乱扔垃圾、散发广告，或者向车外抛掷物品；
（六）学龄前儿童、不能辨认自己行为的醉酒者、精神病患者乘车应当有人陪护；
（七）不得有影响车辆正常行驶、乘客安全和乘车秩序的行为。
乘客违反上述规定情形之一，经劝阻拒不改正的，驾驶员、乘务员可以拒绝对其提供服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_d63762267307_31 := review .obligation 7
theorem rule_d63762267307_31 (xs : List Item) :
    check_d63762267307_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d63762267307_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d63762267307_31 (List.replicate 7 .yes) = .clear := by decide
example : check_d63762267307_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_d63762267307_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第十五条　重点区域内的养犬人，应当自取得《犬只免疫证》之日起，10日内携犬到居住地公安派出所申请办理养犬登记。
申请办理养犬登记手续应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所的独立住户；
（三）持本人居民身份证、居住证等有效证件。
对符合登记条件的，经市动物疫病预防控制中心或者其委托的动物诊疗机构为犬只植入识别芯片后，由公安机关发放《养犬登记证》及犬牌。
分项义务 · 「申请办理养犬登记手续应当符合下列条件：」
-/
def check_989a2c6474d8_15 := review .obligation 3
theorem rule_989a2c6474d8_15 (xs : List Item) :
    check_989a2c6474d8_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_989a2c6474d8_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_989a2c6474d8_15 (List.replicate 3 .yes) = .clear := by decide
example : check_989a2c6474d8_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_989a2c6474d8_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第二十一条　养犬人应当遵守下列规定：
（一）养犬不得干扰他人正常生活；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）养犬不得破坏环境卫生或者公共设施；
（四）不得遗弃犬只。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_989a2c6474d8_21 := review .obligation 4
theorem rule_989a2c6474d8_21 (xs : List Item) :
    check_989a2c6474d8_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_989a2c6474d8_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_989a2c6474d8_21 (List.replicate 4 .yes) = .clear := by decide
example : check_989a2c6474d8_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_989a2c6474d8_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第二十二条　重点区域内，养犬人除遵守本条例第二十一条规定外，还应当遵守下列规定：
（一）个人饲养的犬只在养犬人的住所内饲养，单位饲养的烈性犬由专人负责管理，实行圈养或者拴养；
（二）携犬外出，为犬只束犬链、挂犬牌，并由具有完全民事行为能力的人牵引，约束好犬只，主动避让他人；
（三）不得携犬乘坐公共交通工具，携犬乘坐小型出租汽车，需征得驾驶人同意，并为犬只戴嘴套或者将犬只装入犬笼；
（四）携犬外出，携带清洁用具，及时清除犬只排泄物；
（五）放弃饲养的犬只，主动送交犬只留检所；
（六）对死亡的犬只，在48小时内进行无害化处理或者送犬只留检所。
分项义务 · 「重点区域内，养犬人除遵守本条例第二十一条规定外，还应当遵守下列规定：」
-/
def check_989a2c6474d8_22 := review .obligation 6
theorem rule_989a2c6474d8_22 (xs : List Item) :
    check_989a2c6474d8_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_989a2c6474d8_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_989a2c6474d8_22 (List.replicate 6 .yes) = .clear := by decide
example : check_989a2c6474d8_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_989a2c6474d8_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文
第二条　本市行政区域内养老服务及其发展促进、监督管理工作，适用本条例。
本条例所称养老服务，是指由政府和社会为有服务需求的老年人提供的生活照料、康复护理、健康管理、文化娱乐、精神慰藉、安宁疗护、紧急救援等服务。
地域和事项 · 「本市行政区域内养老服务及其发展促进、监督管理工作，适用本条例。」
-/
def domain_314241a8136c_2 : Domain := ⟨"云南省", "昆明市", "养老服务及其发展促进、监督管理工作", false⟩
def check_314241a8136c_2 := route domain_314241a8136c_2
theorem rule_314241a8136c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_314241a8136c_2 p c fact other = .included ↔ territory domain_314241a8136c_2 p c ∧
    fact domain_314241a8136c_2.subject = .yes ∧ (domain_314241a8136c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_314241a8136c_2 p c fact other
example : check_314241a8136c_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_314241a8136c_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_314241a8136c_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第十二条　下列有关行政管理部门在再生资源回收管理工作中，主要履行下列职责：
（一）自然资源规划主管部门负责将再生资源回收网点纳入国土空间规划；
（二）公安机关负责再生资源回收经营活动的治安管理；
（三）市场监管部门负责对再生资源回收经营者的工商注册登记及经营场所的监督管理；
（四）城市管理部门负责设置垃圾分类回收装置，查处在再生资源的回收、储存、运输、处理过程中影响城市市容市貌的违法行为；
（五）生态环境行政管理部门负责对再生资源回收过程中环境污染防治工作的监督管理。
分项义务 · 「下列有关行政管理部门在再生资源回收管理工作中，主要履行下列职责：」
-/
def check_95439ec4bd5f_12 := review .obligation 5
theorem rule_95439ec4bd5f_12 (xs : List Item) :
    check_95439ec4bd5f_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95439ec4bd5f_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95439ec4bd5f_12 (List.replicate 5 .yes) = .clear := by decide
example : check_95439ec4bd5f_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_95439ec4bd5f_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文
第四条　人大街道工委履行下列职责：
（一）宣传贯彻宪法、法律、法规和上级人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内各级人大代表，为人大代表联系人民群众和人大代表依法履行代表职务、参加代表活动提供服务；
（三）根据区（市）人大常委会的安排，组织街道辖区的区（市）人大代表听取街道办事处和区（市）国家机关派驻街道工作机构的有关工作报告、对法律法规实施情况进行监督和检查，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展视察和专题调研；
（四）组织街道辖区的区（市）人大代表开展联系选民、向原选区选民报告履职情况等活动，协助区（市）人大常委会建立代表履职档案；
（五）听取和反映街道辖区内各级人大代表、人民群众对各方面工作提出的建议、批评和意见，协调并督促办理人大代表建议、批评和意见；
（六）负责街道辖区内的人大代表活动场所、代表履职网络服务平台的建设和管理；
（七）办理区（市）人大常委会交办的人大代表选举、罢免、补选的有关工作；
（八）承担区（市）人大常委会交办的其他工作。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_40cac6144dfc_4 := review .obligation 8
theorem rule_40cac6144dfc_4 (xs : List Item) :
    check_40cac6144dfc_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_40cac6144dfc_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_40cac6144dfc_4 (List.replicate 8 .yes) = .clear := by decide
example : check_40cac6144dfc_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_40cac6144dfc_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第十八条　县（市、区）人民政府应当建立辖区范围内历史文化名城保护的地理信息系统和保护名录档案，并在纳入保护名录后12个月内，将保护名录档案报送市自然资源规划行政主管部门备案。
保护档案应当包括下列内容：
（一）普查获取的资料、保护对象的基本信息；
（二）有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等；
（三）权属变化和使用现状情况、保护范围内建设审批情况；
（四）保护规划；
（五）设计、测绘信息资料；
（六）修缮、维修、迁移、拆除过程中形成的文字、图纸、图片和影像等资料；
（七）其他需要保存的资料。
分项义务 · 「保护档案应当包括下列内容：」
-/
def check_1fb030bb8a9d_18 := review .obligation 7
theorem rule_1fb030bb8a9d_18 (xs : List Item) :
    check_1fb030bb8a9d_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1fb030bb8a9d_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1fb030bb8a9d_18 (List.replicate 7 .yes) = .clear := by decide
example : check_1fb030bb8a9d_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_1fb030bb8a9d_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文
第十二条　编制发展规划应当遵循下列原则：
（一）下级发展规划服从上级发展规划；
（二）专项发展规划、区域发展规划服从本级和上级总体发展规划；
（三）各专项发展规划之间互不矛盾。
分项义务 · 「编制发展规划应当遵循下列原则：」
-/
def check_849a9b82c6da_12 := review .obligation 3
theorem rule_849a9b82c6da_12 (xs : List Item) :
    check_849a9b82c6da_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_849a9b82c6da_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_849a9b82c6da_12 (List.replicate 3 .yes) = .clear := by decide
example : check_849a9b82c6da_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_849a9b82c6da_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文
第二条　本市行政区域内的地下水调查与监测、规划与利用、节约与保护、污染防治、监督管理等活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水。
地域和事项 · 「本市行政区域内的地下水调查与监测、规划与利用、节约与保护、污染防治、监督管理等活动，适用本条例。」
-/
def domain_f8648c4fb3c6_2 : Domain := ⟨"云南省", "昆明市", "的地下水调查与监测、规划与利用、节约与保护、污染防治、监督管理等活动", false⟩
def check_f8648c4fb3c6_2 := route domain_f8648c4fb3c6_2
theorem rule_f8648c4fb3c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8648c4fb3c6_2 p c fact other = .included ↔ territory domain_f8648c4fb3c6_2 p c ∧
    fact domain_f8648c4fb3c6_2.subject = .yes ∧ (domain_f8648c4fb3c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8648c4fb3c6_2 p c fact other
example : check_f8648c4fb3c6_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_f8648c4fb3c6_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8648c4fb3c6_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第五十三条　城乡规划主管部门或者管理机构有下列行为之一的，由县级以上人民政府和有关部门责令改正，并对主管人员和其他责任人依法追究责任：
（一）违反规定核发建设项目选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证的；
（二）未在规定期限内核发建设项目选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证的；
（三）未按规定公布建设工程规划许可证、建设工程设计方案总平面图或者修建性详细规划、乡村建设规划许可证的；
（四）未按规定程序变更规划条件、建设工程规划许可证、乡村建设规划许可证及其附图、附件的；
（五）未按规定对建设工程的建设进行跟踪监督检查的；
（六）未依据规划条件、建设工程规划许可证及其附图、附件，对建设工程予以规划核实的。
本级人民政府或者上级城乡规划主管部门有权责令撤销或者直接撤销城乡规划主管部门违法作出的规划许可，因撤销规划许可对当事人合法权益造成损失的，由原许可部门依法给予赔偿。
列举情形之一 · 「城乡规划主管部门或者管理机构有下列行为之一的，由县级以上人民政府和有关部门责令改正，并对主管人员和其他责任人依法追究责任：」
-/
def check_56aa018d56cd_53 := review .alternative 6
theorem rule_56aa018d56cd_53 (xs : List Item) :
    check_56aa018d56cd_53 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_56aa018d56cd_53 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_56aa018d56cd_53 (List.replicate 6 .no) = .clear := by decide
example : check_56aa018d56cd_53 (List.replicate 6 .unknown) = .pending := by decide
example : check_56aa018d56cd_53 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第二条　在本市行政区域内的城市供水用水及其相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内的城市供水用水及其相关管理活动，适用本条例。」
-/
def domain_bc9b53592022_2 : Domain := ⟨"云南省", "昆明市", "的城市供水用水及其相关管理活动", false⟩
def check_bc9b53592022_2 := route domain_bc9b53592022_2
theorem rule_bc9b53592022_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc9b53592022_2 p c fact other = .included ↔ territory domain_bc9b53592022_2 p c ∧
    fact domain_bc9b53592022_2.subject = .yes ∧ (domain_bc9b53592022_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc9b53592022_2 p c fact other
example : check_bc9b53592022_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_bc9b53592022_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc9b53592022_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第三条　本条例适用于本市行政区域内城市轨道交通的规划、建设、投资、运营、综合开发、设施设备保护及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市轨道交通的规划、建设、投资、运营、综合开发、设施设备保护及其相关的管理活动。」
-/
def domain_9fe057337e06_3 : Domain := ⟨"云南省", "昆明市", "城市轨道交通的规划、建设、投资、运营、综合开发、设施设备保护及其相关的管理活动", false⟩
def check_9fe057337e06_3 := route domain_9fe057337e06_3
theorem rule_9fe057337e06_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fe057337e06_3 p c fact other = .included ↔ territory domain_9fe057337e06_3 p c ∧
    fact domain_9fe057337e06_3.subject = .yes ∧ (domain_9fe057337e06_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fe057337e06_3 p c fact other
example : check_9fe057337e06_3 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_9fe057337e06_3 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fe057337e06_3 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文
第二十四条　因工程建设或者其他原因需临时占用城市道路的，应当经城市道路行政主管部门批准，缴纳城市道路占用费，并报公安交通管理部门审核。
经批准临时占用城市道路的，应当遵守下列规定：
（一）在现场明示临时占道许可的内容和监督举报电话；
（二）不得擅自改变占道使用性质或者扩大面积；
（三）不得损坏城市道路及其附属设施；
（四）建设施工要设置警示标志，采取安全措施，并按规定修筑临时围栏，保持完好整洁；
（五）占用期满后恢复城市道路原状。
分项义务 · 「经批准临时占用城市道路的，应当遵守下列规定：」
-/
def check_683f3652a228_24 := review .obligation 5
theorem rule_683f3652a228_24 (xs : List Item) :
    check_683f3652a228_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_683f3652a228_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_683f3652a228_24 (List.replicate 5 .yes) = .clear := by decide
example : check_683f3652a228_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_683f3652a228_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文
第二十六条　经批准挖掘城市道路的，应当遵守下列规定：
（一）面积大于20平方米的，在开工7日前公示；
（二）在施工前需探明施工区域地下管线敷设情况；
（三）在现场明示城市道路挖掘许可的内容和监督举报电话；
（四）在作业区周围设置围栏及警示标志；
（五）建筑垃圾采用袋装收集清运；
（六）不得在城市道路路面上直接搅拌混凝土；
（七）施工作业应当在规定的范围和时限内完工，清除现场遗留物，恢复损坏路面，并经城市道路行政主管部门验收合格。
分项义务 · 「经批准挖掘城市道路的，应当遵守下列规定：」
-/
def check_683f3652a228_26 := review .obligation 7
theorem rule_683f3652a228_26 (xs : List Item) :
    check_683f3652a228_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_683f3652a228_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_683f3652a228_26 (List.replicate 7 .yes) = .clear := by decide
example : check_683f3652a228_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_683f3652a228_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文
第二条　本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。」
-/
def domain_805215e0c397_2 : Domain := ⟨"云南省", "昆明市", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理", false⟩
def check_805215e0c397_2 := route domain_805215e0c397_2
theorem rule_805215e0c397_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_805215e0c397_2 p c fact other = .included ↔ territory domain_805215e0c397_2 p c ∧
    fact domain_805215e0c397_2.subject = .yes ∧ (domain_805215e0c397_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_805215e0c397_2 p c fact other
example : check_805215e0c397_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_805215e0c397_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_805215e0c397_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文
第十四条　生产经营单位将生产经营项目、场所、设备发包或者出租给单位或者个人的，应当遵守下列规定：
（一）对承包单位、承租单位的安全生产条件或者相应资质进行审查，不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人；
（二）应当与承包单位、承租单位签订专门的安全生产管理协议或者在承包合同、租赁合同中约定各自的安全生产管理职责，书面告知涉及厂房、场所的有关情况；
（三）对承包单位、承租单位的安全生产工作统一协调、管理，定期组织开展安全生产检查，发现安全生产问题的，应当及时督促整改。
承包、承租单位应当遵守安全生产法律、法规，具备相应的安全生产资质和条件，服从发包、出租单位对其安全生产工作的统一协调、管理，发生生产安全事故时，及时向发包、出租单位和所在地负有安全生产监督管理职责的部门报告。
房屋出租单位出租房屋时，应当确保房屋质量安全，对房屋使用情况进行监督管理，不得出租违法建筑、不符合安全性能的房屋。房屋承租方不得破坏房屋的抗震性和结构安全性，使用过程中发现事故隐患或者险情的，应当及时报告房屋出租单位或者负有安全生产监督管理职责的部门。
分项义务 · 「生产经营单位将生产经营项目、场所、设备发包或者出租给单位或者个人的，应当遵守下列规定：」
-/
def check_805215e0c397_14 := review .obligation 3
theorem rule_805215e0c397_14 (xs : List Item) :
    check_805215e0c397_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_805215e0c397_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_805215e0c397_14 (List.replicate 3 .yes) = .clear := by decide
example : check_805215e0c397_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_805215e0c397_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第三条　本市行政区域内的客运出租汽车经营活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的客运出租汽车经营活动及其监督管理，适用本条例。」
-/
def domain_b8e5cba23f30_3 : Domain := ⟨"云南省", "昆明市", "的客运出租汽车经营活动及其监督管理", false⟩
def check_b8e5cba23f30_3 := route domain_b8e5cba23f30_3
theorem rule_b8e5cba23f30_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8e5cba23f30_3 p c fact other = .included ↔ territory domain_b8e5cba23f30_3 p c ∧
    fact domain_b8e5cba23f30_3.subject = .yes ∧ (domain_b8e5cba23f30_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8e5cba23f30_3 p c fact other
example : check_b8e5cba23f30_3 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_b8e5cba23f30_3 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8e5cba23f30_3 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十二条　申请从事巡游车经营的，应当符合下列条件：
（一）具有独立承担民事责任的权利能力和行为能力；
（二）有符合规定要求的车辆和相应的固定经营管理场所、停车场地及信息化管理等必要设施；
（三）有与经营业务相适应的票据、安全技术、调度、驾驶、车辆、服务质量等专职管理人员；
（四）有与经营方式相配套的安全生产、财务、保险、劳动人事、服务质量等管理制度；
（五）法律、法规、规章规定的其他条件。
在五华区、盘龙区、官渡区、西山区、呈贡区范围内的经营者，应当有50台以上的巡游车。
分项义务 · 「申请从事巡游车经营的，应当符合下列条件：」
-/
def check_b8e5cba23f30_12 := review .obligation 5
theorem rule_b8e5cba23f30_12 (xs : List Item) :
    check_b8e5cba23f30_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b8e5cba23f30_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b8e5cba23f30_12 (List.replicate 5 .yes) = .clear := by decide
example : check_b8e5cba23f30_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_b8e5cba23f30_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十一条　有下列情形之一的，客运出租汽车管理机构应当及时办理客运出租汽车道路运输证的注销手续：
（一）出租汽车道路运输证有效期届满或者被依法吊销的；
（二）车辆已达到机动车报废标准的；
（三）车辆退出客运出租汽车经营的；
（四）车辆所有权发生转移的；
（五）巡游车对应的车辆经营权被依法收回的。
巡游车道路运输证被注销后车辆继续使用的，车辆所有人应当按照有关规定向公安机关交通管理部门申请变更登记，并清除与巡游车相关的车身颜色和标志、标识。
列举情形之一 · 「有下列情形之一的，客运出租汽车管理机构应当及时办理客运出租汽车道路运输证的注销手续：」
-/
def check_b8e5cba23f30_21 := review .alternative 5
theorem rule_b8e5cba23f30_21 (xs : List Item) :
    check_b8e5cba23f30_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b8e5cba23f30_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b8e5cba23f30_21 (List.replicate 5 .no) = .clear := by decide
example : check_b8e5cba23f30_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_b8e5cba23f30_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十二条　巡游车经营者应当遵守下列规定：
（一）定期开展职业道德、服务规范和道路交通安全教育培训；
（二）做好票务管理工作，建立驾驶员、车辆档案和有关登记台账；
（三）协助有关部门做好驾驶员交通事故的处理及保险索赔，做好日常监督检查和投诉处理、失物查找以及营运车辆调度，及时、准确地报送有关统计表；
（四）执行核定的收费标准，实行明码标价，公布计程计价方式，不得擅自提高收费标准和增加收费项目；
（五）依法投保法律、行政法规规定的强制性保险；
（六）不得将客运出租汽车交给无从业资格证、未经从业资格注册的人员营运。
分项义务 · 「巡游车经营者应当遵守下列规定：」
-/
def check_b8e5cba23f30_22 := review .obligation 6
theorem rule_b8e5cba23f30_22 (xs : List Item) :
    check_b8e5cba23f30_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b8e5cba23f30_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b8e5cba23f30_22 (List.replicate 6 .yes) = .clear := by decide
example : check_b8e5cba23f30_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_b8e5cba23f30_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十三条　巡游车驾驶员应当遵守下列规定：
（一）自觉维护营运秩序，并接受客运出租汽车管理机构的监督检查和管理；
（二）做好营运前例行检查，保持车辆设施设备、装置完好，车容整洁；
（三）衣着整洁，语言文明，礼貌待客，诚信经营；
（四）随车携带相关证照，并按规定位置摆放有关证件和标志；
（五）在机场、火车站、汽车客运站、港口、公共交通枢纽等客流集散地的指定区域依次排队候客，不得在临时停靠站点停车候客；
（六）按照乘客的要求及合理的路线行驶，不得甩客，未经乘客同意不得搭载其他人员、绕道行驶；
（七）按照标准收费，不得议价，主动给付发票；
（八）发现乘客遗失在车辆内的物品，应当妥善保管，联系乘客及时归还，难以确定失主的，应当24小时内交给经营者、客运出租汽车管理机构或者公安机关等有关部门；
（九）不得将车辆交给无从业资格证、未经从业资格注册的人员营运。
分项义务 · 「巡游车驾驶员应当遵守下列规定：」
-/
def check_b8e5cba23f30_23 := review .obligation 9
theorem rule_b8e5cba23f30_23 (xs : List Item) :
    check_b8e5cba23f30_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b8e5cba23f30_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b8e5cba23f30_23 (List.replicate 9 .yes) = .clear := by decide
example : check_b8e5cba23f30_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_b8e5cba23f30_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十七条　网约车驾驶员应当遵守下列规定：
（一）不得接入未取得经营许可的服务平台或者使用未取得经营许可的车辆提供网约车运营服务；
（二）通过网络预约方式承运，不得巡游揽客，不得在巡游车候客区域候客；
（三）执行规定的计程计价方式，向乘客提供相应的出租汽车发票；
（四）按照网络平台规划路线或者乘客意愿选择合理路线，不得绕道行驶，不得拒载或者甩客；
（五）随车携带道路运输证和从业资格证；
（六）不得将车辆交给无从业资格证、未经从业资格注册的人员营运；
（七）法律、法规、规章的其他规定。
分项义务 · 「网约车驾驶员应当遵守下列规定：」
-/
def check_b8e5cba23f30_27 := review .obligation 7
theorem rule_b8e5cba23f30_27 (xs : List Item) :
    check_b8e5cba23f30_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b8e5cba23f30_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b8e5cba23f30_27 (List.replicate 7 .yes) = .clear := by decide
example : check_b8e5cba23f30_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_b8e5cba23f30_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第二十八条　乘客应当遵守下列规定：
（一）不得向客运出租汽车驾驶员提出违反交通管理法规和本条例的要求；
（二）严禁携带易燃易爆等违禁物品乘坐客运出租汽车；
（三）文明乘车，不得吸烟和抛洒物品，爱护车辆卫生、设施和标志；
（四）醉酒者或者精神病患者乘车的，应当有人陪护；
（五）按照规定支付车费及租乘客运出租汽车途中所经路段发生的合法征收的道路、桥梁费；
（六）遵守预约服务规定，按照约定的时间和地点乘车；
（七）要求驾驶员送还遗失物品的，支付合理的运输费用。
违反前款规定的，客运出租汽车驾驶员有权拒绝服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_b8e5cba23f30_28 := review .obligation 7
theorem rule_b8e5cba23f30_28 (xs : List Item) :
    check_b8e5cba23f30_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b8e5cba23f30_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b8e5cba23f30_28 (List.replicate 7 .yes) = .clear := by decide
example : check_b8e5cba23f30_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_b8e5cba23f30_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文
第四条　本市行政区域内的工会劳动法律监督，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动法律监督，适用本条例。」
-/
def domain_34dc228e38ec_4 : Domain := ⟨"云南省", "昆明市", "的工会劳动法律监督", false⟩
def check_34dc228e38ec_4 := route domain_34dc228e38ec_4
theorem rule_34dc228e38ec_4 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34dc228e38ec_4 p c fact other = .included ↔ territory domain_34dc228e38ec_4 p c ∧
    fact domain_34dc228e38ec_4.subject = .yes ∧ (domain_34dc228e38ec_4.hasReferral = false ∨ other = .no) :=
  included_iff domain_34dc228e38ec_4 p c fact other
example : check_34dc228e38ec_4 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_34dc228e38ec_4 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34dc228e38ec_4 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文
第十八条　工会劳动法律监督员开展监督活动，应当遵守下列规定：
（一）有两名以上工会劳动法律监督员参加，并出示《工会劳动法律监督员证》；
（二）告知用人单位监督的目的、要求、内容、方法；
（三）开展调查应当作好记录，由调查人员和被调查人签名或者盖章。被调查人不签名或者盖章的，应当注明原因。
分项义务 · 「工会劳动法律监督员开展监督活动，应当遵守下列规定：」
-/
def check_34dc228e38ec_18 := review .obligation 3
theorem rule_34dc228e38ec_18 (xs : List Item) :
    check_34dc228e38ec_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_34dc228e38ec_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_34dc228e38ec_18 (List.replicate 3 .yes) = .clear := by decide
example : check_34dc228e38ec_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_34dc228e38ec_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文
第二条　本条例适用于本市行政区域内开展的有组织的志愿服务活动。
地域和事项 · 「本条例适用于本市行政区域内开展的有组织的志愿服务活动。」
-/
def domain_1c29325dfb70_2 : Domain := ⟨"云南省", "昆明市", "开展的有组织的志愿服务活动", false⟩
def check_1c29325dfb70_2 := route domain_1c29325dfb70_2
theorem rule_1c29325dfb70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c29325dfb70_2 p c fact other = .included ↔ territory domain_1c29325dfb70_2 p c ∧
    fact domain_1c29325dfb70_2.subject = .yes ∧ (domain_1c29325dfb70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c29325dfb70_2 p c fact other
example : check_1c29325dfb70_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_1c29325dfb70_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c29325dfb70_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文
第九条　市、县（市、区）志愿者协会应当依法登记成立，在同级志愿服务活动协调小组的指导下负责所在区域内的志愿服务工作，履行下列职责：
（一）建立健全志愿服务的各项制度；
（二）制定志愿服务计划，发布志愿服务信息；
（三）组织、指导、协调志愿者组织开展志愿服务活动；
（四）维护志愿者组织和志愿者的合法权益，为志愿服务活动提供必要的帮助；
（五）开展志愿服务宣传、交流与合作。
分项义务 · 「市、县（市、区）志愿者协会应当依法登记成立，在同级志愿服务活动协调小组的指导下负责所在区域内的志愿服务工作，履行下列职责：」
-/
def check_1c29325dfb70_9 := review .obligation 5
theorem rule_1c29325dfb70_9 (xs : List Item) :
    check_1c29325dfb70_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1c29325dfb70_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1c29325dfb70_9 (List.replicate 5 .yes) = .clear := by decide
example : check_1c29325dfb70_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_1c29325dfb70_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文
第十条　国家机关、社会团体、企事业单位和其他组织，根据需要成立的行业性志愿者组织，可以申请加入志愿者协会，成为其分支机构或者团体会员,履行下列职责：
（一）负责志愿者的招募、登记、注册、培训；
（二）组织实施志愿服务项目；
（三）维护志愿者的合法权益，为志愿服务提供必要的帮助。
分项义务 · 「国家机关、社会团体、企事业单位和其他组织，根据需要成立的行业性志愿者组织，可以申请加入志愿者协会，成为其分支机构或者团体会员,履行下列职责：」
-/
def check_1c29325dfb70_10 := review .obligation 3
theorem rule_1c29325dfb70_10 (xs : List Item) :
    check_1c29325dfb70_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1c29325dfb70_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1c29325dfb70_10 (List.replicate 3 .yes) = .clear := by decide
example : check_1c29325dfb70_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_1c29325dfb70_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文
第十九条　志愿者应当履行下列义务：
（一）服从志愿者组织管理，完成志愿服务工作；
（二）遵守志愿者组织章程，维护志愿者组织的声誉和形象；
（三）尊重志愿服务对象的意愿，不得侵害志愿服务对象的合法权益；
（四）保守在志愿服务活动中获悉的依法受保护的秘密。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_1c29325dfb70_19 := review .obligation 4
theorem rule_1c29325dfb70_19 (xs : List Item) :
    check_1c29325dfb70_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1c29325dfb70_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1c29325dfb70_19 (List.replicate 4 .yes) = .clear := by decide
example : check_1c29325dfb70_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c29325dfb70_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第八条　申请户外广告发布登记，应当提交下列材料：
（一）户外广告登记申请表；
（二）广告主、广告发布者、广告经营者的营业执照或者具有同等法律效力的经营资格证明文件；
（三）户外广告设施设置许可或者批准证明文件；
（四）户外广告样件；
（五）医疗、药品、医疗器械、保健食品、农药和兽药等相关行政管理部门的审批文件；
（六）法律、法规、规章规定提交的其他文件。
分项义务 · 「申请户外广告发布登记，应当提交下列材料：」
-/
def check_9ba129a496f0_8 := review .obligation 6
theorem rule_9ba129a496f0_8 (xs : List Item) :
    check_9ba129a496f0_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9ba129a496f0_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9ba129a496f0_8 (List.replicate 6 .yes) = .clear := by decide
example : check_9ba129a496f0_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_9ba129a496f0_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文
第三条　观赏红嘴鸥时，应当遵守下列规定：
（一）遵守文明观赏红嘴鸥的行为规范，服从现场管理；
（二）尊重红嘴鸥的自然习性，保持适当观赏距离，文明拍摄，避免直接接触；
（三）投喂红嘴鸥时，应当在陆地区域投喂符合标准的鸥粮。
分项义务 · 「观赏红嘴鸥时，应当遵守下列规定：」
-/
def check_a078c1ea6991_3 := review .obligation 3
theorem rule_a078c1ea6991_3 (xs : List Item) :
    check_a078c1ea6991_3 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a078c1ea6991_3 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a078c1ea6991_3 (List.replicate 3 .yes) = .clear := by decide
example : check_a078c1ea6991_3 (List.replicate 3 .unknown) = .pending := by decide
example : check_a078c1ea6991_3 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第十一条　旅游业监察机构及其工作人员应当遵守下列规定：
（一）忠于职守、秉公执法、文明监察；
（二）提供旅游法律、法规、规章的咨询服务；
（三）保守工作秘密和行政相对人的商业秘密和信息；
（四）不得参与任何形式的旅游经营活动；
（五）接受旅游行政主管部门监督和社会监督。
分项义务 · 「旅游业监察机构及其工作人员应当遵守下列规定：」
-/
def check_16951e37d460_11 := review .obligation 5
theorem rule_16951e37d460_11 (xs : List Item) :
    check_16951e37d460_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_16951e37d460_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_16951e37d460_11 (List.replicate 5 .yes) = .clear := by decide
example : check_16951e37d460_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_16951e37d460_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文
第十一条　公安部门在机动车客运行业治安管理工作中履行下列职责：
（一）处置机动车客运经营者、从业人员在营运中的报警求助；
（二）处理客运机动车营运中发生的治安、刑事案件；
（三）指导经营者、从业人员落实治安防范措施，提出治安安全隐患整改意见；
（四）建立动态管理机制，发布治安备案信息；
（五）组织从业人员进行治安安全防范教育培训。
分项义务 · 「公安部门在机动车客运行业治安管理工作中履行下列职责：」
-/
def check_2ef9a32d987f_11 := review .obligation 5
theorem rule_2ef9a32d987f_11 (xs : List Item) :
    check_2ef9a32d987f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2ef9a32d987f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2ef9a32d987f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_2ef9a32d987f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_2ef9a32d987f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第二十一条　盘龙区、嵩明县人民政府在水源保护区管理中履行下列职责：
（一）依照本条例加强对本行政辖区内水源保护管理工作的领导，落实领导责任制，保护水源；
（二）按照水源保护专项规划，拟定本行政辖区内水源保护实施方案、综合整治方案及保护管理配套办法，并组织实施；
（三）建立健全实施本条例的各项责任制度，监督检查本辖区有关部门落实责任制度的具体情况；
（四）组织制定本行政辖区内水源重点污染物的总量控制实施方案，做好水源保护区生活污水和垃圾处理设施的建设和管理工作，防止污染水源；
（五）严格控制水源保护区人口机械增长，按照市人民政府的统一安排，有计划地组织实施一级保护区农户的搬迁工作，并妥善安排其生产生活；
（六）进行水源保护的法律、法规和本条例的宣传教育。
分项义务 · 「盘龙区、嵩明县人民政府在水源保护区管理中履行下列职责：」
-/
def check_846d07661d62_21 := review .obligation 6
theorem rule_846d07661d62_21 (xs : List Item) :
    check_846d07661d62_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_846d07661d62_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_846d07661d62_21 (List.replicate 6 .yes) = .clear := by decide
example : check_846d07661d62_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_846d07661d62_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第二十二条　市水行政主管部门在水源保护区管理中履行下列职责：
（一）与相关部门共同拟定水源保护专项规划,报昆明市人民政府批准后，负责监督实施；
（二）协调有关部门和县（区）依法保护水库水源；
（三）制定年度蓄水、供水计划及水库工程运行调度方案和防洪预案；
（四）做好供水服务，确保用水安全；
（五）负责水源保护区及枢纽工程、设施、设备的保护和管理。
分项义务 · 「市水行政主管部门在水源保护区管理中履行下列职责：」
-/
def check_846d07661d62_22 := review .obligation 5
theorem rule_846d07661d62_22 (xs : List Item) :
    check_846d07661d62_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_846d07661d62_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_846d07661d62_22 (List.replicate 5 .yes) = .clear := by decide
example : check_846d07661d62_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_846d07661d62_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第二十三条　市环境保护行政主管部门在水源保护区管理中履行下列职责：
（一）按照水源保护专项规划,编制水源保护区水污染防治方案，并指导和监督实施；
（二）组织协调水源保护区环境污染防治工作，做好水源保护区建设项目的环境管理和监督工作；
（三）依法实施水污染物排放许可证制度，调查处理水污染纠纷和事故；
（四）负责水源保护区环境质量和水质状况的监测，建立和完善水源保护区水体水质监测网络，汇总监测资料，定期向市人民政府报告水质情况；发现重点污染物排放总量超过控制指标或者水质未达到饮用水水源水质标准的，提出防治污染的对策措施，及时向市人民政府报告。
分项义务 · 「市环境保护行政主管部门在水源保护区管理中履行下列职责：」
-/
def check_846d07661d62_23 := review .obligation 4
theorem rule_846d07661d62_23 (xs : List Item) :
    check_846d07661d62_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_846d07661d62_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_846d07661d62_23 (List.replicate 4 .yes) = .clear := by decide
example : check_846d07661d62_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_846d07661d62_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第二十四条　水源保护区管理机构履行下列职责：
（一）宣传贯彻水源保护法律法规和本条例；
（二）负责水源保护区及枢纽工程的保护和管理；
（三）会同有关部门编制和实施水源保护的规划；
（四）依据职权或者在受委托权限内制止和查处水源保护的违法行为。
分项义务 · 「水源保护区管理机构履行下列职责：」
-/
def check_846d07661d62_24 := review .obligation 4
theorem rule_846d07661d62_24 (xs : List Item) :
    check_846d07661d62_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_846d07661d62_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_846d07661d62_24 (List.replicate 4 .yes) = .clear := by decide
example : check_846d07661d62_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_846d07661d62_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文
第二条　本市行政区域内的残疾人权益保障，适用本条例。
地域和事项 · 「本市行政区域内的残疾人权益保障，适用本条例。」
-/
def domain_dce70bc5af7f_2 : Domain := ⟨"云南省", "昆明市", "的残疾人权益保障", false⟩
def check_dce70bc5af7f_2 := route domain_dce70bc5af7f_2
theorem rule_dce70bc5af7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dce70bc5af7f_2 p c fact other = .included ↔ territory domain_dce70bc5af7f_2 p c ∧
    fact domain_dce70bc5af7f_2.subject = .yes ∧ (domain_dce70bc5af7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dce70bc5af7f_2 p c fact other
example : check_dce70bc5af7f_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_dce70bc5af7f_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dce70bc5af7f_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第七条　乡（镇）人民政府和街道办事处履行下列职责：
（一）宣传贯彻实施有关流动人口的法律、法规、规章和政策；
（二）组织落实上级人民政府安排的流动人口服务、管理工作；
（三）设立流动人口服务管理中心，并在流动人口集中的村（居）民委员会建立流动人口服务管理站；
（四）领导、监督流动人口服务管理中心（站）开展工作，并为流动人口服务管理工作提供必要的经费；
（五）采集辖区内流动人口和出租房基本信息；
（六）上级人民政府交办的其他事项。
分项义务 · 「乡（镇）人民政府和街道办事处履行下列职责：」
-/
def check_3ea0235e0099_7 := review .obligation 6
theorem rule_3ea0235e0099_7 (xs : List Item) :
    check_3ea0235e0099_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3ea0235e0099_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3ea0235e0099_7 (List.replicate 6 .yes) = .clear := by decide
example : check_3ea0235e0099_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_3ea0235e0099_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第二十五条　建设工程施工现场的消防安全由施工单位负责。
施工现场应当符合下列规定：
（一）设置消防车通道，并确保畅通；
（二）设置临时消防水源，配备必要的消防设施和灭火器材；
（三）高层建筑施工应当根据施工进度，同步安装临时消防供水竖管，在正式消防给水系统投入使用前，不得拆除或者停用；
（四）施工作业、电气工程和装置符合有关安全规定。
分项义务 · 「施工现场应当符合下列规定：」
-/
def check_30b2145e9465_25 := review .obligation 4
theorem rule_30b2145e9465_25 (xs : List Item) :
    check_30b2145e9465_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_30b2145e9465_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_30b2145e9465_25 (List.replicate 4 .yes) = .clear := by decide
example : check_30b2145e9465_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_30b2145e9465_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第二十六条　高层建筑的消防安全应当符合下列规定：
（一）在出入口、电梯口、防火门等位置设置醒目的消防安全标志和安全疏散示意图；
（二）保障疏散通道、安全出口、消防车通道畅通，保证防火防烟分区、防火间距符合消防技术标准；
（三）因检修、维护保养需要暂时停用消防设施设备的，应当采取有效措施，确保消防安全；
（四）不得设置影响登高消防车扑救作业的障碍物；
（五）不得在高层建筑内生产、经营、储存易燃易爆危险品。
倡导高层建筑的管理人、使用人配备缓降器、救生绳、救生袋、软梯、防毒面具、手电筒等救生设备和自救工具。
分项义务 · 「高层建筑的消防安全应当符合下列规定：」
-/
def check_30b2145e9465_26 := review .obligation 5
theorem rule_30b2145e9465_26 (xs : List Item) :
    check_30b2145e9465_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_30b2145e9465_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_30b2145e9465_26 (List.replicate 5 .yes) = .clear := by decide
example : check_30b2145e9465_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_30b2145e9465_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第二十八条　人员密集场所的消防安全应当符合下列规定：
（一）门窗不得设置影响逃生和灭火救援的障碍物；
（二）明确疏散引导员，确保发生火灾时能够及时组织在场人员安全疏散；
（三）营业、使用期间，不得进行电焊、气焊、气割、砂轮切割、油漆等有火灾危险的施工、维修作业；
（四）对厨房排油烟设施、集烟罩、灶具等设备经常进行安全检查，每月至少清洗一次。
分项义务 · 「人员密集场所的消防安全应当符合下列规定：」
-/
def check_30b2145e9465_28 := review .obligation 4
theorem rule_30b2145e9465_28 (xs : List Item) :
    check_30b2145e9465_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_30b2145e9465_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_30b2145e9465_28 (List.replicate 4 .yes) = .clear := by decide
example : check_30b2145e9465_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_30b2145e9465_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第四十一条　机关、团体、企业、事业单位的应急预案应当包括下列内容：
（一）灭火行动、通讯联络、疏散引导、安全防护救护等组织分工；
（二）报警和接警处置程序；
（三）应急疏散的组织程序和措施；
（四）扑救初起火灾的程序和措施；
（五）通讯联络、安全防护救护的程序和措施。
发生火灾时，单位应当立即启动应急预案，实施自救。
易燃易爆危险品场所发生火灾，事故单位应当立即组织疏散危险区域内的人员，并采取措施，防止爆炸、中毒等事故发生。
分项义务 · 「机关、团体、企业、事业单位的应急预案应当包括下列内容：」
-/
def check_30b2145e9465_41 := review .obligation 5
theorem rule_30b2145e9465_41 (xs : List Item) :
    check_30b2145e9465_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_30b2145e9465_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_30b2145e9465_41 (List.replicate 5 .yes) = .clear := by decide
example : check_30b2145e9465_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_30b2145e9465_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第十五条　二级保护区内禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）生产、储存、销售和使用国家明令禁止或者淘汰的农药及农药混合物；
（四）使用不可自然降解的塑料袋和一次性塑料餐具；
（五）向河道、沟渠倾倒废弃物；
（六）新建陵园、公墓；
（七）采石、采矿，挖砂、取土造成水土流失的；
（八）盗伐、滥伐林木和采脂等破坏林业资源的；
（九）规模化畜禽养殖；
（十）在河道滩地和岸坡堆放固体废弃物和其他污染物，或者将其埋入集水区范围内的土壤中；
（十一）直接排放或者利用溶洞、渗井、渗坑、裂隙、坑塘排放、倾倒含有毒有害物质的废水、废渣；
（十二）设置储存有害化学物品的仓库或者堆栈；
（十三）运输剧毒和危险物品；
（十四）其他污染水体水质的行为。
二级保护区内已建成的排放污染物的建设项目，由寻甸县、盘龙区人民政府责令拆除或者关闭。
在二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体。
分项禁止 · 「二级保护区内禁止下列行为：」
-/
def check_09c65fb6cccb_15 := review .prohibition 14
theorem rule_09c65fb6cccb_15 (xs : List Item) :
    check_09c65fb6cccb_15 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_09c65fb6cccb_15 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_09c65fb6cccb_15 (List.replicate 14 .no) = .clear := by decide
example : check_09c65fb6cccb_15 (List.replicate 14 .unknown) = .pending := by decide
example : check_09c65fb6cccb_15 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第十六条　一级保护区内除遵守本条例第十五条规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）围堰、网箱、围网养殖水生生物；
（三）捕鱼、毒鱼、炸鱼、电鱼，捕猎水生动物和水禽；
（四）围填水库造田、造地；
（五）损毁枢纽工程、堤防、护岸、堤坝、桥闸、泵站、水利、水文、科研、气象、测量、环境监测、防护网等设施设备；
（六）设置商业、饮食等服务网点或者临时搭棚、摆摊、设点经营；
（七）擅自采捞对净化水质有益的水草和其他水生植物；
（八）个人从事露营、野炊、洗浴、放牧、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（九）组织旅游、垂钓或者其他可能污染饮用水水体的活动；
（十）在水库及河道内洗刷生产、生活用具以及其他污染水体的物品；
（十一）进行水上训练、影视拍摄以及其他文化、体育、娱乐活动。
一级保护区内已建成的与供水设施和保护水源无关的建设项目，由寻甸县、盘龙区人民政府责令拆除或者关闭。
分项禁止 · 「一级保护区内除遵守本条例第十五条规定外，还禁止下列行为：」
-/
def check_09c65fb6cccb_16 := review .prohibition 11
theorem rule_09c65fb6cccb_16 (xs : List Item) :
    check_09c65fb6cccb_16 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_09c65fb6cccb_16 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_09c65fb6cccb_16 (List.replicate 11 .no) = .clear := by decide
example : check_09c65fb6cccb_16 (List.replicate 11 .unknown) = .pending := by decide
example : check_09c65fb6cccb_16 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第二十三条　清水海保护机构履行下列职责：
（一）宣传贯彻清水海保护有关法律、法规；
（二）会同相关部门编制清水海水资源保护和水污染防治规划；制定清水海保护措施和应急预案，并组织实施；
（三）制定重点水污染物总量控制方案，并组织实施；
（四）对清水海污水和垃圾处理设施的正常运行进行监督；
（五）参与清水海内建设项目的审批工作，并提出意见；
（六）协调有关乡（镇）人民政府、街道办事处和有关部门依法保护清水海；
（七）对清水海的保护根据授权集中行使行政处罚权。
分项义务 · 「清水海保护机构履行下列职责：」
-/
def check_09c65fb6cccb_23 := review .obligation 7
theorem rule_09c65fb6cccb_23 (xs : List Item) :
    check_09c65fb6cccb_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_09c65fb6cccb_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_09c65fb6cccb_23 (List.replicate 7 .yes) = .clear := by decide
example : check_09c65fb6cccb_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_09c65fb6cccb_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第二十六条　清水海输水工程设施管理单位履行下列职责：
（一）负责清水海输水设施、设备的管理和维护，定期对输水设施进行安全检查；
（二）负责制定清水海输水设施的管理制度，并组织实施；
（三）制止影响或者损害输水设施安全的行为；
（四）协助市、县（区）人民政府及有关管理部门做好清水海的管理和保护工作。
分项义务 · 「清水海输水工程设施管理单位履行下列职责：」
-/
def check_09c65fb6cccb_26 := review .obligation 4
theorem rule_09c65fb6cccb_26 (xs : List Item) :
    check_09c65fb6cccb_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_09c65fb6cccb_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_09c65fb6cccb_26 (List.replicate 4 .yes) = .clear := by decide
example : check_09c65fb6cccb_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_09c65fb6cccb_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文
第三条　本条例适用于本市行政区域内清真食品的生产经营及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内清真食品的生产经营及其监督管理活动。」
-/
def domain_9134a8b2eaa8_3 : Domain := ⟨"云南省", "昆明市", "清真食品的生产经营及其监督管理活动", false⟩
def check_9134a8b2eaa8_3 := route domain_9134a8b2eaa8_3
theorem rule_9134a8b2eaa8_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9134a8b2eaa8_3 p c fact other = .included ↔ territory domain_9134a8b2eaa8_3 p c ∧
    fact domain_9134a8b2eaa8_3.subject = .yes ∧ (domain_9134a8b2eaa8_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_9134a8b2eaa8_3 p c fact other
example : check_9134a8b2eaa8_3 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_9134a8b2eaa8_3 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9134a8b2eaa8_3 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二条　本市行政区域内燃气的规划建设、应急保障、经营服务，燃气使用和器具管理、设施保护、安全事故预防和处置及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内燃气的规划建设、应急保障、经营服务，燃气使用和器具管理、设施保护、安全事故预防和处置及相关管理活动，适用本条例。」
-/
def domain_e1db376a4822_2 : Domain := ⟨"云南省", "昆明市", "燃气的规划建设、应急保障、经营服务，燃气使用和器具管理、设施保护、安全事故预防和处置及相关管理活动", false⟩
def check_e1db376a4822_2 := route domain_e1db376a4822_2
theorem rule_e1db376a4822_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1db376a4822_2 p c fact other = .included ↔ territory domain_e1db376a4822_2 p c ∧
    fact domain_e1db376a4822_2.subject = .yes ∧ (domain_e1db376a4822_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1db376a4822_2 p c fact other
example : check_e1db376a4822_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_e1db376a4822_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1db376a4822_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十九条　经营瓶装燃气的，除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）建立气瓶管理台账制度，对气瓶实行登记管理；
（二）充装和销售的液化气气瓶、减压阀、胶管、燃烧器具等燃气器具应当符合国家相关规定；
（三）充装气瓶前，按照技术规范进行抽残等处理；
（四）对气瓶充装过程进行检查，不符合安全技术规范的气瓶不得出站；
（五）不得在许可的经营场所外存储、销售瓶装燃气；
（六）瓶装燃气供应站内不得经营与燃气、燃气器具无关的其他商品，不得在气瓶之间相互倒灌燃气；
（七）瓶装燃气库房内不得住人、堆放其他物品、存在火源，不得使用不符合国家防火防爆规定的供电线路及电器设备。
分项义务 · 「经营瓶装燃气的，除遵守本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_e1db376a4822_19 := review .obligation 7
theorem rule_e1db376a4822_19 (xs : List Item) :
    check_e1db376a4822_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e1db376a4822_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e1db376a4822_19 (List.replicate 7 .yes) = .clear := by decide
example : check_e1db376a4822_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_e1db376a4822_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二十条　经营燃气汽车加气的，应当遵守下列规定：
（一）加气前乘客离车到安全区域等候，车辆熄火；
（二）加气前检查气瓶状况和装置是否符合充装要求，不得充装不符合安全技术规范的车用气瓶；
（三）不得为无车用气瓶使用登记证或者使用登记信息与车用气瓶、汽车信息不一致的车辆加气，不得充装非燃气车用气瓶；
（四）不得在燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全的情况下，进行加气或者卸气作业。
分项义务 · 「经营燃气汽车加气的，应当遵守下列规定：」
-/
def check_e1db376a4822_20 := review .obligation 4
theorem rule_e1db376a4822_20 (xs : List Item) :
    check_e1db376a4822_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e1db376a4822_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e1db376a4822_20 (List.replicate 4 .yes) = .clear := by decide
example : check_e1db376a4822_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1db376a4822_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二十七条　从事燃气燃烧器具安装维修的，应当遵守下列规定：
（一）按照国家有关标准进行安装维修；
（二）安装完毕并经检测合格的，向用户出具合格证书；
（三）负责指导用户安全使用所安装维修的燃气燃烧器具；
（四）建立用户档案；
（五）按照公布的标准向用户收取费用；
（六）按照燃气管理部门的要求报送安装维修情况；
（七）不得聘用未经考核合格的人员从事安装维修业务；
（八）禁止涂改、出租、借用、转让燃气燃烧器具安装维修许可证；
（九）法律、法规规定的其他要求。
分项义务 · 「从事燃气燃烧器具安装维修的，应当遵守下列规定：」
-/
def check_e1db376a4822_27 := review .obligation 9
theorem rule_e1db376a4822_27 (xs : List Item) :
    check_e1db376a4822_27 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e1db376a4822_27 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e1db376a4822_27 (List.replicate 9 .yes) = .clear := by decide
example : check_e1db376a4822_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_e1db376a4822_27 (List.replicate 8 .no) = .wrongCount := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文
第十条　爱卫会履行下列职责：
（一）贯彻实施爱国卫生工作的方针政策、法律法规；
（二）制定本区域内爱国卫生工作规划、计划和标准；
（三）组织动员、协调和指导爱国卫生工作，开展爱国卫生工作监督检查和考核评比；
（四）组织开展爱国卫生工作学习培训、交流合作；
（五）组织开展爱国卫生宣传、健康教育和健康促进；
（六）组织开展卫生创建和健康城市、健康村镇建设；
（七）其他爱国卫生工作。
分项义务 · 「爱卫会履行下列职责：」
-/
def check_52a38d29d67c_10 := review .obligation 7
theorem rule_52a38d29d67c_10 (xs : List Item) :
    check_52a38d29d67c_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_52a38d29d67c_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_52a38d29d67c_10 (List.replicate 7 .yes) = .clear := by decide
example : check_52a38d29d67c_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_52a38d29d67c_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第十七条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）拟定共有部分、共有收益使用与管理办法；
（四）监督住宅专项维修资金的使用；
（五）建立定期接待制度，听取业主、物业使用人对物业管理和业主委员会日常工作的意见和建议，接受业主、物业使用人的咨询、投诉和监督；
（六）督促业主及时足额支付物业服务费用，监督物业服务人履行物业服务合同；监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况，每半年公示业主委员会委员支付物业服务费用、停车费情况；
（九）每年公布业主共有部分经营与收益、专项维修资金使用、经费开支等信息；
（十）协调解决因物业使用、维护和管理产生的纠纷；
（十一）在物业管理区域内配合有关部门开展监督管理工作；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_d9b6de488bcc_17 := review .obligation 12
theorem rule_d9b6de488bcc_17 (xs : List Item) :
    check_d9b6de488bcc_17 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_d9b6de488bcc_17 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_d9b6de488bcc_17 (List.replicate 12 .yes) = .clear := by decide
example : check_d9b6de488bcc_17 (List.replicate 12 .unknown) = .pending := by decide
example : check_d9b6de488bcc_17 (List.replicate 11 .no) = .wrongCount := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第十八条　业主委员会及其委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）挪用、侵占业主共有财产；
（七）与物业服务人、其他利害关系人有影响其公正履行职务的经济往来或者利益交换；
（八）泄露业主信息，发布违反法律法规、社会公共秩序的不实言论、信息；
（九）侵害业主合法权益的其他行为。
业主委员会委员有前款规定的第一项至第五项行为的，乡（镇）人民政府、街道办事处责令业主委员会提请业主大会罢免有关委员资格。在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
被提出罢免的业主委员会成员有权向业主大会提出申辩意见。业主委员会成员向业主大会提出申辩意见的，业主大会应当在听取申辩意见后作出决定。
分项禁止 · 「业主委员会及其委员不得有下列行为：」
-/
def check_d9b6de488bcc_18 := review .prohibition 9
theorem rule_d9b6de488bcc_18 (xs : List Item) :
    check_d9b6de488bcc_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_d9b6de488bcc_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_d9b6de488bcc_18 (List.replicate 9 .no) = .clear := by decide
example : check_d9b6de488bcc_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_d9b6de488bcc_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第四十七条　物业管理区域内不得实施下列行为：
（一）损坏、擅自拆改建筑物承重结构、主体结构；
（二）擅自利用共用部位、共用设施设备进行经营；
（三）违法搭建建筑物、构筑物、障碍物或者私挖地下空间；
（四）违反关于社会生活噪声污染防治的规定，制造噪声干扰他人正常生活；
（五）擅自拆改供水、排水、再生水等管线；
（六）侵占绿地、毁坏绿化植物和绿化设施；
（七）擅自通过设置地锁、石墩、栅栏等障碍物和乱堆乱放杂物等方式，占用、堵塞、封闭消防通道、疏散通道等共用部位，或者损坏消防设施等共用设施设备；
（八）擅自改变物业规划用途；
（九）饲养动物干扰他人正常生活；
（十）违反出租房屋管理规定。
物业服务人应当采取必要的安全保障措施防止前款规定情形的发生。
发生本条第一款规定行为的，利害关系人有权投诉、举报，业主委员会、物业服务人应当及时劝阻；劝阻无效的，应当向乡（镇）人民政府、街道办事处或者有关部门报告。
分项禁止 · 「物业管理区域内不得实施下列行为：」
-/
def check_d9b6de488bcc_47 := review .prohibition 10
theorem rule_d9b6de488bcc_47 (xs : List Item) :
    check_d9b6de488bcc_47 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_d9b6de488bcc_47 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_d9b6de488bcc_47 (List.replicate 10 .no) = .clear := by decide
example : check_d9b6de488bcc_47 (List.replicate 10 .unknown) = .pending := by decide
example : check_d9b6de488bcc_47 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第六条　公安机关在特种行业和公共场所治安管理中应当履行下列职责：
（一）按照法律、法规规定的程序和条件实施行政许可或者进行备案管理；
（二）督促、指导治安责任单位落实治安保卫组织、人员，建立治安防范制度，落实各项治安防范措施；
（三）组织法定代表人或者负责人和从业人员的专项治安培训；
（四）检查治安、安全情况，发现隐患及时提出整改意见，并督促整改；
（五）及时查处治安、刑事案件，处理治安危害事故；
（六）接受报警和紧急求助，并及时处理；
（七）法律、法规规定的其他职责。
分项义务 · 「公安机关在特种行业和公共场所治安管理中应当履行下列职责：」
-/
def check_d2131391aadc_6 := review .obligation 7
theorem rule_d2131391aadc_6 (xs : List Item) :
    check_d2131391aadc_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d2131391aadc_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d2131391aadc_6 (List.replicate 7 .yes) = .clear := by decide
example : check_d2131391aadc_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_d2131391aadc_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第十二条　经营旅馆业的，应当遵守下列规定：
（一）执行住宿登记、会客登记、贵重物品保管和值班巡查等制度；
（二）不得带入、存放危险物品和违禁物品；
（三）不得从事色情、卖淫、嫖娼、赌博、吸毒、传播淫秽物品等违法犯罪活动或者为其提供条件；
（四）接待未成年人入住的，依法履行未成年人保护的相关措施；
（五）法律、法规的其他规定。
分项义务 · 「经营旅馆业的，应当遵守下列规定：」
-/
def check_d2131391aadc_12 := review .obligation 5
theorem rule_d2131391aadc_12 (xs : List Item) :
    check_d2131391aadc_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d2131391aadc_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d2131391aadc_12 (List.replicate 5 .yes) = .clear := by decide
example : check_d2131391aadc_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_d2131391aadc_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第十四条　经营典当业、寄售业等旧货业的，应当遵守下列规定：
（一）实行查验登记制度；
（二）不得经营国家明令禁止的物品；
（三）在经营活动中发现可疑人员和物品的，及时向公安机关报告；
（四）法律、法规的其他规定。
分项义务 · 「经营典当业、寄售业等旧货业的，应当遵守下列规定：」
-/
def check_d2131391aadc_14 := review .obligation 4
theorem rule_d2131391aadc_14 (xs : List Item) :
    check_d2131391aadc_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2131391aadc_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2131391aadc_14 (List.replicate 4 .yes) = .clear := by decide
example : check_d2131391aadc_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2131391aadc_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第十五条　经营开锁服务业的，应当遵守下列规定：
（一）承接开锁业务时，确认委托人拥有闭锁物的所有权或者使用权，不能确认的不得提供服务，发现有违法犯罪嫌疑的，及时向公安机关报告；
（二）如实填写开锁服务记录，由委托开锁人、开锁技术人员分别签名、注明联系方式，并留存12个月备查；
（三）对委托人的身份和财产信息予以保密；
（四）不得出售、出借专用开锁工具。
未经公安机关同意，任何单位和个人不得从事开锁技术培训。
分项义务 · 「经营开锁服务业的，应当遵守下列规定：」
-/
def check_d2131391aadc_15 := review .obligation 4
theorem rule_d2131391aadc_15 (xs : List Item) :
    check_d2131391aadc_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2131391aadc_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2131391aadc_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d2131391aadc_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2131391aadc_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第十八条　经营特种行业和公共场所的法定代表人、负责人，应当遵守下列规定：
（一）教育从业人员遵守法律、法规、规章和社会公德、职业道德；
（二）建立和完善各项治安防范制度和措施，发现安全隐患及时整改；
（三）采取有效措施维护消费者、参与者的人身、财产安全；
（四）配合有关部门和单位维护场所的治安和交通秩序；
（五）调解责任范围内的纠纷；
（六）发生安全事故及时处置，并报告有关部门；
（七）采取有效措施，防止在其所经营的特种行业和公共场所内发生违法犯罪行为，发现违法犯罪行为及时报告并配合公安机关做好查处工作；
（八）严格执行物品保管制度，发现易燃、易爆、剧毒、放射性等危险物品和违禁物品及时报告公安机关；
（九）配合有关部门推行技术防范、信息化管理工作；
（十）法律、法规的其他规定。
分项义务 · 「经营特种行业和公共场所的法定代表人、负责人，应当遵守下列规定：」
-/
def check_d2131391aadc_18 := review .obligation 10
theorem rule_d2131391aadc_18 (xs : List Item) :
    check_d2131391aadc_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d2131391aadc_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d2131391aadc_18 (List.replicate 10 .yes) = .clear := by decide
example : check_d2131391aadc_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_d2131391aadc_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文
第二条　本市行政区域内的献血服务管理活动，适用本条例。
地域和事项 · 「本市行政区域内的献血服务管理活动，适用本条例。」
-/
def domain_3ec540925055_2 : Domain := ⟨"云南省", "昆明市", "的献血服务管理活动", false⟩
def check_3ec540925055_2 := route domain_3ec540925055_2
theorem rule_3ec540925055_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ec540925055_2 p c fact other = .included ↔ territory domain_3ec540925055_2 p c ∧
    fact domain_3ec540925055_2.subject = .yes ∧ (domain_3ec540925055_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ec540925055_2 p c fact other
example : check_3ec540925055_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_3ec540925055_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ec540925055_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第二十四条　管理责任人应当遵守下列规定：
（一）按照相关规定设置和管理生活垃圾分类收集容器；
（二）建立生活垃圾分类日常管理制度，并公示不同类别生活垃圾的投放时间、地点、方式等；
（三）对生活垃圾分类投放工作进行宣传、指导，对不符合分类投放要求、翻拣或者混合已分类投放的生活垃圾等行为予以劝告、制止；
（四）将分类投放的生活垃圾分类收集到垃圾收集点或者交由具备相应资质的单位收集；
（五）指导、督促保洁人员按照生活垃圾分类标准进行分类工作；
（六）发现分类收集、运输单位违反分类收集、运输要求的，将已经分类的生活垃圾混装混运的，要求其改正，拒不改正的，应当向城市管理部门报告。
乡（镇）人民政府、街道办事处可以根据需要与管理责任人签订责任书。
分项义务 · 「管理责任人应当遵守下列规定：」
-/
def check_8e05d4791ce3_24 := review .obligation 6
theorem rule_8e05d4791ce3_24 (xs : List Item) :
    check_8e05d4791ce3_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8e05d4791ce3_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8e05d4791ce3_24 (List.replicate 6 .yes) = .clear := by decide
example : check_8e05d4791ce3_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_8e05d4791ce3_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第二十八条　从事生活垃圾经营性清扫、收集、运输的单位，应当遵守下列规定：
（一）按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾；
（二）分类投放的生活垃圾不得混合收集、中转、运输；
（三）清扫、收运生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；
（四）用于收集、运输生活垃圾的车辆、船舶应当做到密闭、完好和整洁；
（五）运输过程中不得沿途丢弃、遗撒生活垃圾；
（六）法律、法规和规章中有关生活垃圾清扫、收集、运输的其他规定。
分项义务 · 「从事生活垃圾经营性清扫、收集、运输的单位，应当遵守下列规定：」
-/
def check_8e05d4791ce3_28 := review .obligation 6
theorem rule_8e05d4791ce3_28 (xs : List Item) :
    check_8e05d4791ce3_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8e05d4791ce3_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8e05d4791ce3_28 (List.replicate 6 .yes) = .clear := by decide
example : check_8e05d4791ce3_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_8e05d4791ce3_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第三十条　从事生活垃圾经营性处置的单位，应当遵守下列规定：
（一）严格按照国家有关规定和技术标准，处置生活垃圾；
（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）按照城市管理部门规定的时间和要求接收生活垃圾；
（四）按照要求配备生活垃圾处置设备、设施，保证设施、设备运行良好；
（五）保证生活垃圾处置站、场（厂）环境整洁；
（六）按照要求配备合格的管理人员及操作人员；
（七）对每日收运、进出场站、处置的生活垃圾进行计量，按照要求将统计数据和报表报送所在地城市管理部门；
（八）按照要求定期进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价，向所在地城市管理部门报告检测、评价结果；
（九）有控制污染和应对设施故障、处置事故等突发事件的预案；
（十）法律、法规和规章中有关生活垃圾处置的其他规定。
鼓励处置单位配套建设相应的参观、宣传、科普设施，在规定的公众开放日接待社会公众参观、访问。
分项义务 · 「从事生活垃圾经营性处置的单位，应当遵守下列规定：」
-/
def check_8e05d4791ce3_30 := review .obligation 10
theorem rule_8e05d4791ce3_30 (xs : List Item) :
    check_8e05d4791ce3_30 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8e05d4791ce3_30 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8e05d4791ce3_30 (List.replicate 10 .yes) = .clear := by decide
example : check_8e05d4791ce3_30 (List.replicate 10 .unknown) = .pending := by decide
example : check_8e05d4791ce3_30 (List.replicate 9 .no) = .wrongCount := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第二条　本条例适用于本市行政区域内的生猪屠宰、生猪产品经营及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的生猪屠宰、生猪产品经营及其监督管理活动。」
-/
def domain_a2b58e7ec9d4_2 : Domain := ⟨"云南省", "昆明市", "的生猪屠宰、生猪产品经营及其监督管理活动", false⟩
def check_a2b58e7ec9d4_2 := route domain_a2b58e7ec9d4_2
theorem rule_a2b58e7ec9d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2b58e7ec9d4_2 p c fact other = .included ↔ territory domain_a2b58e7ec9d4_2 p c ∧
    fact domain_a2b58e7ec9d4_2.subject = .yes ∧ (domain_a2b58e7ec9d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2b58e7ec9d4_2 p c fact other
example : check_a2b58e7ec9d4_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_a2b58e7ec9d4_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2b58e7ec9d4_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文
第二条　本市行政区域内知识产权的创造、运用、保护、管理以及与之相关的活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权的创造、运用、保护、管理以及与之相关的活动，适用本条例。」
-/
def domain_6932ab7639aa_2 : Domain := ⟨"云南省", "昆明市", "知识产权的创造、运用、保护、管理以及与之相关的活动", false⟩
def check_6932ab7639aa_2 := route domain_6932ab7639aa_2
theorem rule_6932ab7639aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6932ab7639aa_2 p c fact other = .included ↔ territory domain_6932ab7639aa_2 p c ∧
    fact domain_6932ab7639aa_2.subject = .yes ∧ (domain_6932ab7639aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6932ab7639aa_2 p c fact other
example : check_6932ab7639aa_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_6932ab7639aa_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6932ab7639aa_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文
第七条　石寨山大遗址保护管理机构履行下列职责：
（一）承担保护规划编制的相关具体工作并负责实施；
（二）协助考古调查、勘探、发掘等工作；
（三）负责石寨山大遗址日常保护管理、文物征集收藏工作，建立保护档案；
（四）建立综合信息管理系统，保存石寨山大遗址相关数据，并联合有关部门对石寨山大遗址本体保护状况和周边环境实施监测；
（五）组织开展文物研究交流、活化利用和宣传教育等活动；
（六）负责石寨山大遗址知识产权申请、注册、登记、使用、保护等工作；
（七）负责石寨山国家考古遗址公园建设和运行管理；
（八）对石寨山大遗址保护区划内规划和建设项目提出意见建议；
（九）其他与石寨山大遗址保护利用相关工作。
分项义务 · 「石寨山大遗址保护管理机构履行下列职责：」
-/
def check_f78206499c73_7 := review .obligation 9
theorem rule_f78206499c73_7 (xs : List Item) :
    check_f78206499c73_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f78206499c73_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f78206499c73_7 (List.replicate 9 .yes) = .clear := by decide
example : check_f78206499c73_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_f78206499c73_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文
第二条　本市行政区域内的科学技术进步与创新及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的科学技术进步与创新及其相关活动，适用本条例。」
-/
def domain_9a320f1e1525_2 : Domain := ⟨"云南省", "昆明市", "的科学技术进步与创新及其相关活动", false⟩
def check_9a320f1e1525_2 := route domain_9a320f1e1525_2
theorem rule_9a320f1e1525_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a320f1e1525_2 p c fact other = .included ↔ territory domain_9a320f1e1525_2 p c ∧
    fact domain_9a320f1e1525_2.subject = .yes ∧ (domain_9a320f1e1525_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a320f1e1525_2 p c fact other
example : check_9a320f1e1525_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_9a320f1e1525_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a320f1e1525_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文
第六条　市、县（市、区）人民政府在科学技术进步与创新工作中履行下列职责：
（一）将科学技术进步与创新工作纳入国民经济和社会发展规划，组织编制和实施科技创新规划；
（二）在编制、修编国土空间规划时充分保障科技创新发展的基本要求；
（三）加大财政投入，完善经费投入和使用机制，支持基础研究和应用基础研究、产业发展重大关键共性技术研究、社会公益性技术研究、科技成果转化、创新平台建设、知识产权创造和运用等科学技术进步与创新活动；
（四）加强对创新主体、创新过程、创新成就的宣传，营造尊重人才、开放包容、追求卓越的创新文化；
（五）完善创新驱动评价机制，把创新业绩纳入相关考核；
（六）协调解决科技创新活动中的重大问题；
（七）其他依法应当做好的工作。
分项义务 · 「市、县（市、区）人民政府在科学技术进步与创新工作中履行下列职责：」
-/
def check_9a320f1e1525_6 := review .obligation 7
theorem rule_9a320f1e1525_6 (xs : List Item) :
    check_9a320f1e1525_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9a320f1e1525_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9a320f1e1525_6 (List.replicate 7 .yes) = .clear := by decide
example : check_9a320f1e1525_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_9a320f1e1525_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第二条　本市行政区域内老年人权益保障及其有关工作，适用本条例。
本条例所称老年人是指60周岁以上的公民。
地域和事项 · 「本市行政区域内老年人权益保障及其有关工作，适用本条例。」
-/
def domain_5e3c948f57b0_2 : Domain := ⟨"云南省", "昆明市", "老年人权益保障及其有关工作", false⟩
def check_5e3c948f57b0_2 := route domain_5e3c948f57b0_2
theorem rule_5e3c948f57b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e3c948f57b0_2 p c fact other = .included ↔ territory domain_5e3c948f57b0_2 p c ∧
    fact domain_5e3c948f57b0_2.subject = .yes ∧ (domain_5e3c948f57b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e3c948f57b0_2 p c fact other
example : check_5e3c948f57b0_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_5e3c948f57b0_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e3c948f57b0_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第二十六条　机动车在行驶中，应当遵守下列规定：
（一）在同方向划有两条以上机动车道的道路上，载货汽车、拖拉机、摩托车、轮式自行机械车在最右侧机动车道行驶；
（二）在同方向划有一条机动车道的道路上，摩托车在机动车道右侧行驶；
（三）实习期内的驾驶人驾驶机动车，在最右侧机动车道行驶；
（四）在快速车道上行驶的车辆低速行驶遇后车超越时，应当变更至右侧相邻车道行驶；
（五）行经无交通信号灯控制的人行横道时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；
（六）遇校车接送儿童及学生时主动让行；
（七）不得急转、急停、骑线行驶，影响其他车辆正常行驶；
（八）在允许借道通行的路口、路段借道通行时，不得影响其他车辆和行人的正常通行；
（九）通过设置有延长待转区的路口时，应当依次进入待转区等待；
（十）不得向车窗外抛洒物品、吐痰。
分项义务 · 「机动车在行驶中，应当遵守下列规定：」
-/
def check_fbea430a187b_26 := review .obligation 10
theorem rule_fbea430a187b_26 (xs : List Item) :
    check_fbea430a187b_26 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fbea430a187b_26 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fbea430a187b_26 (List.replicate 10 .yes) = .clear := by decide
example : check_fbea430a187b_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_fbea430a187b_26 (List.replicate 9 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第二十七条　上道路行驶的机动车应当符合下列要求：
（一）取得合法、有效机动车证件，同一车辆只能拥有一本（副）机动车行驶证、号牌或者其他证件；
（二）按照规定使用机动车号牌专用固封装置，在规定位置安装号牌，不得使用翻牌或者换牌等可变式装置，不得倒置、弯折安装号牌，应当保持号牌清洁、明晰；
（三）车窗不得使用镜面反光遮阳膜；
（四）取得机动车安全技术检验合格标志。
分项义务 · 「上道路行驶的机动车应当符合下列要求：」
-/
def check_fbea430a187b_27 := review .obligation 4
theorem rule_fbea430a187b_27 (xs : List Item) :
    check_fbea430a187b_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fbea430a187b_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fbea430a187b_27 (List.replicate 4 .yes) = .clear := by decide
example : check_fbea430a187b_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_fbea430a187b_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第三十条　驾驶渣土运输车、水泥搅拌车等工程类运输车应当遵守下列规定：
（一）按照规定悬挂车辆号牌、喷涂放大号牌，保持车辆号牌和放大号牌清晰、完整，不得故意遮挡、污损；
（二）按照经公安机关交通管理部门批准的运输路线和时间行驶；
（三）严禁超高、超载、超速；
（四）法律、法规规定的其他行为。
运输单位应当加强对渣土运输车、水泥搅拌车等工程类运输车及其驾驶人的管理，落实交通安全责任制。
分项义务 · 「驾驶渣土运输车、水泥搅拌车等工程类运输车应当遵守下列规定：」
-/
def check_fbea430a187b_30 := review .obligation 4
theorem rule_fbea430a187b_30 (xs : List Item) :
    check_fbea430a187b_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fbea430a187b_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fbea430a187b_30 (List.replicate 4 .yes) = .clear := by decide
example : check_fbea430a187b_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_fbea430a187b_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第三十二条　公共汽车行驶时，应当遵守下列规定：
（一）进出站点的，在站点一侧单排靠边停车，并保持必要的安全距离；
（二）暂时不能进出站点的，在本车道内依次单排等候；
（三）不得在站点以外上下乘客；
（四）在交叉路口遇放行信号，不能进入前方站点的，应在本车道停止线内等候，不得驶入路口。
分项义务 · 「公共汽车行驶时，应当遵守下列规定：」
-/
def check_fbea430a187b_32 := review .obligation 4
theorem rule_fbea430a187b_32 (xs : List Item) :
    check_fbea430a187b_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fbea430a187b_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fbea430a187b_32 (List.replicate 4 .yes) = .clear := by decide
example : check_fbea430a187b_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_fbea430a187b_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第三十五条　教练机动车应当符合下列要求：
（一）注册时是初次注册登记的车辆；
（二）车身喷印、粘贴规范的教练车标识；
（三）按照规定安装教练员能够控制车辆安全行驶的必要装置；
（四）按照营运机动车的规定，确定报废年限和参加机动车安全技术检验。
分项义务 · 「教练机动车应当符合下列要求：」
-/
def check_fbea430a187b_35 := review .obligation 4
theorem rule_fbea430a187b_35 (xs : List Item) :
    check_fbea430a187b_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fbea430a187b_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fbea430a187b_35 (List.replicate 4 .yes) = .clear := by decide
example : check_fbea430a187b_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_fbea430a187b_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第三十六条　教练车在教学期间行驶，应当遵守下列规定：
（一）按公安机关交通管理部门指定的时间、路线行驶；
（二）不得搭乘与教学无关的人员；
（三）机动车教练员饮酒后不得从事教学活动。
分项义务 · 「教练车在教学期间行驶，应当遵守下列规定：」
-/
def check_fbea430a187b_36 := review .obligation 3
theorem rule_fbea430a187b_36 (xs : List Item) :
    check_fbea430a187b_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fbea430a187b_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fbea430a187b_36 (List.replicate 3 .yes) = .clear := by decide
example : check_fbea430a187b_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_fbea430a187b_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十三条　驾驶非机动车应当遵守下列规定：
（一）自行车、电动自行车在非机动车道内行驶，在没有非机动车道的道路上，靠车行道的右侧行驶；
（二）遇行人横过道路时，停车让行或者主动避让；
（三）车辆制动失效或者横过机动车道时下车推行；
（四）驾驶电动自行车转弯、变更车道、靠边停车时减速慢行，并提前开启转向灯或者鸣喇叭。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_fbea430a187b_43 := review .obligation 4
theorem rule_fbea430a187b_43 (xs : List Item) :
    check_fbea430a187b_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fbea430a187b_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fbea430a187b_43 (List.replicate 4 .yes) = .clear := by decide
example : check_fbea430a187b_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_fbea430a187b_43 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十五条　驾驶残疾人机动轮椅车应当遵守下列规定：
（一）车辆符合国家安全技术标准；
（二）携带残疾证及公安机关交通管理部门核发的证件；
（三）仅供下肢残疾的人代步使用；
（四）不得饮酒后驾驶；
（五）不得从事经营性客运活动。
分项义务 · 「驾驶残疾人机动轮椅车应当遵守下列规定：」
-/
def check_fbea430a187b_45 := review .obligation 5
theorem rule_fbea430a187b_45 (xs : List Item) :
    check_fbea430a187b_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fbea430a187b_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fbea430a187b_45 (List.replicate 5 .yes) = .clear := by decide
example : check_fbea430a187b_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_fbea430a187b_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十六条　行人应当遵守下列规定：
（一）在人行道内通行，没有人行道的靠路边通行；
（二）进出公共汽车专用站点的，在人行横道内通行；没有人行横道的路段，在确保安全的前提下通行；
（三）不得跨越、倚坐道路隔离设施；
（四）不得在城市主干道、次干道、快速道上推拉人力车、轴承车等工具；
（五）不得进入高速公路、城市快速路、立交桥、高架桥或者其他封闭的专用车道。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_fbea430a187b_46 := review .obligation 5
theorem rule_fbea430a187b_46 (xs : List Item) :
    check_fbea430a187b_46 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fbea430a187b_46 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fbea430a187b_46 (List.replicate 5 .yes) = .clear := by decide
example : check_fbea430a187b_46 (List.replicate 5 .unknown) = .pending := by decide
example : check_fbea430a187b_46 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十七条　乘车人应当遵守下列规定：
（一）在站点或者指定地点依次候车和上下车；
（二）不得妨碍驾驶人安全驾驶；
（三）不得向车外抛撒、投掷物品；
（四）货运机动车附载的作业人员，不得站立或者坐在车厢栏板上；
（五）乘坐摩托车时正向骑坐。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_fbea430a187b_47 := review .obligation 5
theorem rule_fbea430a187b_47 (xs : List Item) :
    check_fbea430a187b_47 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fbea430a187b_47 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fbea430a187b_47 (List.replicate 5 .yes) = .clear := by decide
example : check_fbea430a187b_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_fbea430a187b_47 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第六十六条　道路交通安全协管员在交通警察的指导和监督下，履行下列职责：
（一）指挥和疏导交通、劝阻交通违法行为，维护道路交通秩序；
（二）协助拦截涉嫌违法车辆，并将其引导至安全和不影响交通的地点有序停放；
（三）使用摄录设备记录车辆交通违法行为，并向交通警察报告；
（四）对仅造成财产损失，车辆可以移动的交通事故，引导当事人固定现场证据后将车辆快速撤离，恢复交通；
（五）遇有人员伤亡交通事故发生时，协助抢救伤者，保护现场，配合查找事故当事人和证人；
（六）协助交通警察执行法律、法规规定的其他公务。
道路交通安全协管员应当经公安机关交通管理部门培训考核合格后上岗。
分项义务 · 「道路交通安全协管员在交通警察的指导和监督下，履行下列职责：」
-/
def check_fbea430a187b_66 := review .obligation 6
theorem rule_fbea430a187b_66 (xs : List Item) :
    check_fbea430a187b_66 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fbea430a187b_66 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fbea430a187b_66 (List.replicate 6 .yes) = .clear := by decide
example : check_fbea430a187b_66 (List.replicate 6 .unknown) = .pending := by decide
example : check_fbea430a187b_66 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十二条　有下列情形之一的，处100元罚款：
（一）擅自在机动车上安装、增设灯光装置的；
（二）机动车违反规定在车窗上使用镜面反光遮阳膜的；
（三）驾驶机动车不按规定上下乘车人的；
（四）驾驶机动车开关车门时妨碍其他车辆和行人通行的；
（五）通过设置有延长待转区的路口时，未按照交通信号灯指示依次进入待转区等待的；
（六）向车窗外抛洒物品、吐痰的。
有前款第一项、第二项情形之一的，扣留机动车行驶证，责令当事人在限定时间内拆除灯光装置、镜面反光遮阳膜，符合规定后发还。
列举情形之一 · 「有下列情形之一的，处100元罚款：」
-/
def check_fbea430a187b_72 := review .alternative 6
theorem rule_fbea430a187b_72 (xs : List Item) :
    check_fbea430a187b_72 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_fbea430a187b_72 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_fbea430a187b_72 (List.replicate 6 .no) = .clear := by decide
example : check_fbea430a187b_72 (List.replicate 6 .unknown) = .pending := by decide
example : check_fbea430a187b_72 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文
第二条　本市行政区域内非物质文化遗产的保护、保存和管理，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的保护、保存和管理，适用本条例。」
-/
def domain_7574ffbe1e09_2 : Domain := ⟨"云南省", "昆明市", "非物质文化遗产的保护、保存和管理", false⟩
def check_7574ffbe1e09_2 := route domain_7574ffbe1e09_2
theorem rule_7574ffbe1e09_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7574ffbe1e09_2 p c fact other = .included ↔ territory domain_7574ffbe1e09_2 p c ∧
    fact domain_7574ffbe1e09_2.subject = .yes ∧ (domain_7574ffbe1e09_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7574ffbe1e09_2 p c fact other
example : check_7574ffbe1e09_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_7574ffbe1e09_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7574ffbe1e09_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文
第十一条　国家机关、国有公司、企业、事业单位、人民团体在负责本单位预防职务犯罪工作中履行下列职责：
（一）建立、完善并落实预防职务犯罪工作制度和措施，确定相应机构、专人负责预防职务犯罪工作；
（二）组织开展本单位、本系统预防职务犯罪的宣传和教育；
（三）参与检察机关组织建立的预防职务犯罪网络，及时提供职务犯罪预测预警信息；
（四）发现职务犯罪隐患，及时采取预防措施；
（五）接受有关机关对预防职务犯罪工作的指导、监督和检查，并对所属部门和下级单位预防职务犯罪工作进行指导、监督和检查；
（六）其他预防职务犯罪工作的职责。
分项义务 · 「国家机关、国有公司、企业、事业单位、人民团体在负责本单位预防职务犯罪工作中履行下列职责：」
-/
def check_42ecadf79dfa_11 := review .obligation 6
theorem rule_42ecadf79dfa_11 (xs : List Item) :
    check_42ecadf79dfa_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_42ecadf79dfa_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_42ecadf79dfa_11 (List.replicate 6 .yes) = .clear := by decide
example : check_42ecadf79dfa_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_42ecadf79dfa_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文
第十二条　检察机关在指导、监督其他国家机关、国有公司、企业、事业单位、人民团体开展预防职务犯罪工作中履行下列职责：
（一）结合执法办案，开展案件预防工作；
（二）落实职务犯罪预测预警工作机制；
（三）组织建立预防职务犯罪工作网络，指导有关单位开展预防职务犯罪工作；
（四）发挥警示教育基地作用，组织开展预防职务犯罪宣传教育，提供法律咨询；
（五）针对职务犯罪发生的原因、特点和规律进行预防调查，提出预防对策和建议；
（六）建立职务犯罪信息库，管理和完善行贿犯罪档案查询系统，受理社会查询；
（七）其他预防职务犯罪工作的职责。
分项义务 · 「检察机关在指导、监督其他国家机关、国有公司、企业、事业单位、人民团体开展预防职务犯罪工作中履行下列职责：」
-/
def check_42ecadf79dfa_12 := review .obligation 7
theorem rule_42ecadf79dfa_12 (xs : List Item) :
    check_42ecadf79dfa_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42ecadf79dfa_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42ecadf79dfa_12 (List.replicate 7 .yes) = .clear := by decide
example : check_42ecadf79dfa_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_42ecadf79dfa_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文
第十三条　审判机关、公安机关、监察机关、审计机关在结合工作职能开展预防职务犯罪工作中履行下列职责：
（一）落实职务犯罪预测预警信息交换机制；
（二）结合案件办理，开展预防职务犯罪宣传教育；
（三）及时向检察机关移送职务犯罪线索；
（四）其他预防职务犯罪工作的职责。
分项义务 · 「审判机关、公安机关、监察机关、审计机关在结合工作职能开展预防职务犯罪工作中履行下列职责：」
-/
def check_42ecadf79dfa_13 := review .obligation 4
theorem rule_42ecadf79dfa_13 (xs : List Item) :
    check_42ecadf79dfa_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_42ecadf79dfa_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_42ecadf79dfa_13 (List.replicate 4 .yes) = .clear := by decide
example : check_42ecadf79dfa_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_42ecadf79dfa_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文
第六条　管委会履行下列职责：
（一）贯彻法律、法规、规章，负责落实度假区工作的政策和措施；
（二）制定和组织实施度假区经济、社会发展规划，以及环境保护、产业发展等专项规划；
（三）受委托编制度假区的总体规划、详细规划和土地利用规划，经批准后组织实施；
（四）管理度假区的科技、教育、文化、卫生、民政、财政、国有资产、劳动保障、园林绿化等社会公共事务；
（五）依照权限审批、核准、管理进入度假区的各类投资项目；
（六）审核度假区内建设性项目规划；
（七）组织实施和管理度假区内基本建设项目，审批相关行政许可事项；
（八）实施度假区内农村集体土地征收、征用和国有土地上房屋及其他设施征收等工作；
（九）依照滇池流域保护的法规、规章，负责度假区范围内的污染治理等生态环境保护工作；
（十）昆明市人民政府赋予的其他职责。
分项义务 · 「管委会履行下列职责：」
-/
def check_673143c14a88_6 := review .obligation 10
theorem rule_673143c14a88_6 (xs : List Item) :
    check_673143c14a88_6 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_673143c14a88_6 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_673143c14a88_6 (List.replicate 10 .yes) = .clear := by decide
example : check_673143c14a88_6 (List.replicate 10 .unknown) = .pending := by decide
example : check_673143c14a88_6 (List.replicate 9 .no) = .wrongCount := by decide

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文
第六条　管委会履行下列职责：
（一）贯彻实施法律、法规、规章及有关经开区的方针政策；
（二）编制经开区经济和社会发展规划、总体规划、控制性详细规划和环境保护等有关专项规划，报市人民政府批准后组织实施；
（三）制定并组织实施经开区的各项管理规定、激励措施、促进投资和生产经营的政策；
（四）依照权限审批、核准进入区内的各类投资项目；
（五）管理经开区的财政收支和国有资产；
（六）负责经开区的规划、国土资源、住房和城乡建设、科技、教育、文化、卫生、城市管理、安全生产、环境保护、知识产权保护、统计、档案管理等经济社会事务；
（七）为经开区的组织和个人提供公共服务；
（八）国家和省、市人民政府授予的其他职权。
分项义务 · 「管委会履行下列职责：」
-/
def check_757eb7f43d28_6 := review .obligation 8
theorem rule_757eb7f43d28_6 (xs : List Item) :
    check_757eb7f43d28_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_757eb7f43d28_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_757eb7f43d28_6 (List.replicate 8 .yes) = .clear := by decide
example : check_757eb7f43d28_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_757eb7f43d28_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
