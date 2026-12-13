import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十六条（节选）　矿山建设工程安全设施未达到验收标准，参加验收的单位批准其投产的，由有关部门追究责任单位和责任人员的行政责任。
明列前提下的追责前提及认定核对
-/
def check_6661b50fcd3a_46 : Rule :=
  ⟨"矿山建设工程安全设施未达到验收标准，参加验收的单位批准其投产的", "由有关部门追究责任单位和责任人员的行政责任", .liability⟩
theorem rule_6661b50fcd3a_46 (e : Evidence) :
    inspectCase check_6661b50fcd3a_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6661b50fcd3a_46.situation = .yes ∧ e.responseScope check_6661b50fcd3a_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6661b50fcd3a_46.branch e = .yes ∧
    e.record check_6661b50fcd3a_46.branch check_6661b50fcd3a_46.response = .yes :=
  documented_iff check_6661b50fcd3a_46 e
example : tests check_6661b50fcd3a_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十一条（节选）　经营者提供的机动车、农业机械、计算机、电视机、摄像机、照相机、空调器、电冰箱、洗衣机、空气净化器、净水器、排油烟机、机器人等耐用商品或者装饰装修、医疗美容等服务，自消费者接受商品或者服务之日起六个月内发现瑕疵，发生争议的，由经营者承担有关瑕疵的举证责任。
明列前提下的追责前提及认定核对
-/
def check_e9cd50e8c94a_31 : Rule :=
  ⟨"经营者提供的机动车、农业机械、计算机、电视机、摄像机、照相机、空调器、电冰箱、洗衣机、空气净化器、净水器、排油烟机、机器人等耐用商品或者装饰装修、医疗美容等服务，自消费者接受商品或者服务之日起六个月内发现瑕疵，发生争议的", "由经营者承担有关瑕疵的举证责任", .liability⟩
theorem rule_e9cd50e8c94a_31 (e : Evidence) :
    inspectCase check_e9cd50e8c94a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cd50e8c94a_31.situation = .yes ∧ e.responseScope check_e9cd50e8c94a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cd50e8c94a_31.branch e = .yes ∧
    e.record check_e9cd50e8c94a_31.branch check_e9cd50e8c94a_31.response = .yes :=
  documented_iff check_e9cd50e8c94a_31 e
example : tests check_e9cd50e8c94a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十五条（节选）　执法机关对扣押财物依法决定没收的，没收物品依照本条例第六条的规定处理；
明列前提下的处理依据转引核对
-/
def check_f01f6b2c7517_15 : Rule :=
  ⟨"执法机关对扣押财物依法决定没收的", "没收物品依照本条例第六条的规定处理", .refer⟩
theorem rule_f01f6b2c7517_15 (e : Evidence) :
    inspectCase check_f01f6b2c7517_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f01f6b2c7517_15.situation = .yes ∧ e.responseScope check_f01f6b2c7517_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f01f6b2c7517_15.branch e = .yes ∧
    e.record check_f01f6b2c7517_15.branch check_f01f6b2c7517_15.response = .yes :=
  documented_iff check_f01f6b2c7517_15 e
example : tests check_f01f6b2c7517_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十七条（节选）　对违反本条例规定，造成自然保护区重大环境污染事故或资源破坏，构成犯罪的，对直接负责的主管人员和其他主要责任人依法追究其刑事责任。
明列前提下的追责前提及认定核对
-/
def check_28637dc7c46c_27 : Rule :=
  ⟨"对违反本条例规定，造成自然保护区重大环境污染事故或资源破坏，构成犯罪的", "对直接负责的主管人员和其他主要责任人依法追究其刑事责任", .liability⟩
theorem rule_28637dc7c46c_27 (e : Evidence) :
    inspectCase check_28637dc7c46c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28637dc7c46c_27.situation = .yes ∧ e.responseScope check_28637dc7c46c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28637dc7c46c_27.branch e = .yes ∧
    e.record check_28637dc7c46c_27.branch check_28637dc7c46c_27.response = .yes :=
  documented_iff check_28637dc7c46c_27 e
example : tests check_28637dc7c46c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
