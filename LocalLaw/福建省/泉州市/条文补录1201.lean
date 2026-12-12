import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第九条（节选）　对泉州世界遗产保护、管理、利用作出突出贡献的单位和个人，市、遗产点所在县（市、区）人民政府应当按照相关规定给予表彰或者奖励。
依指定依据办理
-/
def check_706626cb4662_9 : Rule := ⟨.basis, "对泉州世界遗产保护、管理、利用作出突出贡献的单位和个人，市、遗产点所在县（市、区）人民政府", "按照相关规定", "给予表彰或者奖励"⟩
theorem rule_706626cb4662_9 (e : Evidence) :
    review check_706626cb4662_9 e = .complete ↔ fulfilled check_706626cb4662_9 e :=
  complete_iff check_706626cb4662_9 e
example : tests check_706626cb4662_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十条（节选）　遗产点所在乡镇人民政府（街道办事处）、村（居）民委员会发现危害遗产安全或者破坏其历史风貌、生态环境的违法违规行为，应当及时制止并立即报告有关主管部门。
及时办理
-/
def check_706626cb4662_20 : Rule := ⟨.time, "遗产点所在乡镇人民政府（街道办事处）、村（居）民委员会发现危害遗产安全或者破坏其历史风貌、生态环境的违法违规行为，", "及时", "制止并立即报告有关主管部门"⟩
theorem rule_706626cb4662_20 (e : Evidence) :
    review check_706626cb4662_20 e = .complete ↔ fulfilled check_706626cb4662_20 e :=
  complete_iff check_706626cb4662_20 e
example : tests check_706626cb4662_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十一条（节选）　巡查中发现的问题，应当及时组织整改。
及时办理
-/
def check_706626cb4662_21 : Rule := ⟨.time, "巡查中发现的问题，", "及时", "组织整改"⟩
theorem rule_706626cb4662_21 (e : Evidence) :
    review check_706626cb4662_21 e = .complete ↔ fulfilled check_706626cb4662_21 e :=
  complete_iff check_706626cb4662_21 e
example : tests check_706626cb4662_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第七条（节选）　鲤城区人民政府应当定期公告骑楼建筑保护责任人名单。
周期办理
-/
def check_b690f3e35f83_7 : Rule := ⟨.period, "鲤城区人民政府", "定期", "公告骑楼建筑保护责任人名单"⟩
theorem rule_b690f3e35f83_7 (e : Evidence) :
    review check_b690f3e35f83_7 e = .complete ↔ fulfilled check_b690f3e35f83_7 e :=
  complete_iff check_b690f3e35f83_7 e
example : tests check_b690f3e35f83_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十六条（节选）　法规文本以及草案说明、审议结果报告等，应当及时在常务委员会公报、常务委员会门户网站以及《泉州晚报》上刊载。
及时办理
-/
def check_b81f696610d8_46 : Rule := ⟨.time, "法规文本以及草案说明、审议结果报告等，", "及时", "在常务委员会公报、常务委员会门户网站以及《泉州晚报》上刊载"⟩
theorem rule_b81f696610d8_46 (e : Evidence) :
    review check_b81f696610d8_46 e = .complete ↔ fulfilled check_b81f696610d8_46 e :=
  complete_iff check_b81f696610d8_46 e
example : tests check_b81f696610d8_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五十一条（节选）　司法行政部门应当会同有关部门指导、推动具备条件的行业协会、商会和民营经济组织设立人民调解组织，
会同办理
-/
def check_57af5347c9e1_51 : Rule := ⟨.joint, "司法行政部门", "会同有关部门", "指导、推动具备条件的行业协会、商会和民营经济组织设立人民调解组织"⟩
theorem rule_57af5347c9e1_51 (e : Evidence) :
    review check_57af5347c9e1_51 e = .complete ↔ fulfilled check_57af5347c9e1_51 e :=
  complete_iff check_57af5347c9e1_51 e
example : tests check_57af5347c9e1_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十一条（节选）　市、区内沟河行政主管部门应当会同水利、生态环境等行政主管部门建立内沟河日常水体调控机制，
会同办理
-/
def check_e0bd56d29013_21 : Rule := ⟨.joint, "市、区内沟河行政主管部门", "会同水利、生态环境等行政主管部门", "建立内沟河日常水体调控机制"⟩
theorem rule_e0bd56d29013_21 (e : Evidence) :
    review check_e0bd56d29013_21 e = .complete ↔ fulfilled check_e0bd56d29013_21 e :=
  complete_iff check_e0bd56d29013_21 e
example : tests check_e0bd56d29013_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第二十九条（节选）　街道办事处（乡镇人民政府）、居（村）民委员会发现违反前三款规定的行为，应当及时抄报公安机关、城市管理主管部门按职责依法处理。
及时办理
-/
def check_b6387b71898a_29 : Rule := ⟨.time, "街道办事处（乡镇人民政府）、居（村）民委员会发现违反前三款规定的行为，", "及时", "抄报公安机关、城市管理主管部门按职责依法处理"⟩
theorem rule_b6387b71898a_29 (e : Evidence) :
    review check_b6387b71898a_29 e = .complete ↔ fulfilled check_b6387b71898a_29 e :=
  complete_iff check_b6387b71898a_29 e
example : tests check_b6387b71898a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十五条（节选）　已建、改建生产、储存剧毒化学品的建设项目应当按照有关规定设置技术防范措施，
依指定依据办理
-/
def check_4a1070bdf27d_25 : Rule := ⟨.basis, "已建、改建生产、储存剧毒化学品的建设项目", "按照有关规定", "设置技术防范措施"⟩
theorem rule_4a1070bdf27d_25 (e : Evidence) :
    review check_4a1070bdf27d_25 e = .complete ↔ fulfilled check_4a1070bdf27d_25 e :=
  complete_iff check_4a1070bdf27d_25 e
example : tests check_4a1070bdf27d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第五条（节选）　自然资源主管部门应当会同有关部门建立砂石资源监督管理长效机制，
会同办理
-/
def check_e959b7525f4b_5 : Rule := ⟨.joint, "自然资源主管部门", "会同有关部门", "建立砂石资源监督管理长效机制"⟩
theorem rule_e959b7525f4b_5 (e : Evidence) :
    review check_e959b7525f4b_5 e = .complete ↔ fulfilled check_e959b7525f4b_5 e :=
  complete_iff check_e959b7525f4b_5 e
example : tests check_e959b7525f4b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十七条（节选）　评价结果等应当向社会公开并报市发展和改革部门备案。
社会公开
-/
def check_c3f7e276aea0_17 : Rule := ⟨.publicNotice, "评价结果等", "向社会", "公开并报市发展和改革部门备案"⟩
theorem rule_c3f7e276aea0_17 (e : Evidence) :
    review check_c3f7e276aea0_17 e = .complete ↔ fulfilled check_c3f7e276aea0_17 e :=
  complete_iff check_c3f7e276aea0_17 e
example : tests check_c3f7e276aea0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
