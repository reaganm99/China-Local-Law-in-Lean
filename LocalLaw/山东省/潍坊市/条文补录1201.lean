import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十一条（节选）　承办单位应当及时更新12345热线知识库信息，
及时办理
-/
def check_fd39b590c43e_31 : Rule := ⟨.time, "承办单位", "及时", "更新12345热线知识库信息"⟩
theorem rule_fd39b590c43e_31 (e : Evidence) :
    review check_fd39b590c43e_31 e = .complete ↔ fulfilled check_fd39b590c43e_31 e :=
  complete_iff check_fd39b590c43e_31 e
example : tests check_fd39b590c43e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第二十六条（节选）　场馆单位应当定期维护场馆及设施。
周期办理
-/
def check_f2fc287c1390_26 : Rule := ⟨.period, "场馆单位", "定期", "维护场馆及设施"⟩
theorem rule_f2fc287c1390_26 (e : Evidence) :
    review check_f2fc287c1390_26 e = .complete ↔ fulfilled check_f2fc287c1390_26 e :=
  complete_iff check_f2fc287c1390_26 e
example : tests check_f2fc287c1390_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十八条（节选）　各代表团对地方性法规案的审议意见，应当书面报送大会秘书处。
书面方式
-/
def check_644c50a64345_18 : Rule := ⟨.written, "各代表团对地方性法规案的审议意见，", "书面", "报送大会秘书处"⟩
theorem rule_644c50a64345_18 (e : Evidence) :
    review check_644c50a64345_18 e = .complete ↔ fulfilled check_644c50a64345_18 e :=
  complete_iff check_644c50a64345_18 e
example : tests check_644c50a64345_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第六十条（节选）　地方性法规实施后，上位法就同一事项作出新规定或者修改、废止的，负责法规实施的机关、单位应当及时书面报告市人民代表大会常务委员会。
及时办理
-/
def check_644c50a64345_60 : Rule := ⟨.time, "地方性法规实施后，上位法就同一事项作出新规定或者修改、废止的，负责法规实施的机关、单位", "及时", "书面报告市人民代表大会常务委员会"⟩
theorem rule_644c50a64345_60 (e : Evidence) :
    review check_644c50a64345_60 e = .complete ↔ fulfilled check_644c50a64345_60 e :=
  complete_iff check_644c50a64345_60 e
example : tests check_644c50a64345_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第八条（节选）　对在历史文化名城保护工作中做出突出贡献的单位和个人，市、县（市、区）人民政府应当按照国家有关规定给予表彰和奖励。
依指定依据办理
-/
def check_25ca18dd5896_8 : Rule := ⟨.basis, "对在历史文化名城保护工作中做出突出贡献的单位和个人，市、县（市、区）人民政府", "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_25ca18dd5896_8 (e : Evidence) :
    review check_25ca18dd5896_8 e = .complete ↔ fulfilled check_25ca18dd5896_8 e :=
  complete_iff check_25ca18dd5896_8 e
example : tests check_25ca18dd5896_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十二条（节选）　市、县（市、区）民政部门应当会同相关部门对本行政区域内具有重要历史文化价值、体现潍坊历史文脉的地名进行普查，
会同办理
-/
def check_25ca18dd5896_12 : Rule := ⟨.joint, "市、县（市、区）民政部门", "会同相关部门", "对本行政区域内具有重要历史文化价值、体现潍坊历史文脉的地名进行普查"⟩
theorem rule_25ca18dd5896_12 (e : Evidence) :
    review check_25ca18dd5896_12 e = .complete ↔ fulfilled check_25ca18dd5896_12 e :=
  complete_iff check_25ca18dd5896_12 e
example : tests check_25ca18dd5896_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第七条（节选）　任何单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_4dd4e4997210_7 : Rule := ⟨.basis, "任何单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_4dd4e4997210_7 (e : Evidence) :
    review check_4dd4e4997210_7 e = .complete ↔ fulfilled check_4dd4e4997210_7 e :=
  complete_iff check_4dd4e4997210_7 e
example : tests check_4dd4e4997210_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十四条（节选）　文化和旅游部门和公安机关接到报告后，应当及时到达现场，
及时办理
-/
def check_5ff8c5397f83_24 : Rule := ⟨.time, "文化和旅游部门和公安机关接到报告后，", "及时", "到达现场"⟩
theorem rule_5ff8c5397f83_24 (e : Evidence) :
    review check_5ff8c5397f83_24 e = .complete ↔ fulfilled check_5ff8c5397f83_24 e :=
  complete_iff check_5ff8c5397f83_24 e
example : tests check_5ff8c5397f83_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家和省有关规定对在火灾预防、扑救和相关应急救援工作中做出突出贡献的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_7e65bc0b89c6_8 : Rule := ⟨.basis, "市、县（市、区）人民政府及其有关部门", "按照国家和省有关规定", "对在火灾预防、扑救和相关应急救援工作中做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_7e65bc0b89c6_8 (e : Evidence) :
    review check_7e65bc0b89c6_8 e = .complete ↔ fulfilled check_7e65bc0b89c6_8 e :=
  complete_iff check_7e65bc0b89c6_8 e
example : tests check_7e65bc0b89c6_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十四条（节选）　供电企业应当定期对产权范围内的供电设施、电气线路进行检测，
周期办理
-/
def check_7e65bc0b89c6_34 : Rule := ⟨.period, "供电企业", "定期", "对产权范围内的供电设施、电气线路进行检测"⟩
theorem rule_7e65bc0b89c6_34 (e : Evidence) :
    review check_7e65bc0b89c6_34 e = .complete ↔ fulfilled check_7e65bc0b89c6_34 e :=
  complete_iff check_7e65bc0b89c6_34 e
example : tests check_7e65bc0b89c6_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第八条（节选）　因施工损坏燃气设施的，建设单位、施工单位应当立即停止施工，
立即办理
-/
def check_bfa8c2f07ff7_8 : Rule := ⟨.time, "因施工损坏燃气设施的，建设单位、施工单位", "立即", "停止施工"⟩
theorem rule_bfa8c2f07ff7_8 (e : Evidence) :
    review check_bfa8c2f07ff7_8 e = .complete ↔ fulfilled check_bfa8c2f07ff7_8 e :=
  complete_iff check_bfa8c2f07ff7_8 e
example : tests check_bfa8c2f07ff7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四十六条（节选）　物业服务人在市场主体登记部门办理登记后，应当及时登录物业服务企业信用档案管理系统，
及时办理
-/
def check_979647aa11db_46 : Rule := ⟨.time, "物业服务人在市场主体登记部门办理登记后，", "及时", "登录物业服务企业信用档案管理系统"⟩
theorem rule_979647aa11db_46 (e : Evidence) :
    review check_979647aa11db_46 e = .complete ↔ fulfilled check_979647aa11db_46 e :=
  complete_iff check_979647aa11db_46 e
example : tests check_979647aa11db_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十五条（节选）　专项维修资金增值收益应当每年定期分配到业主房屋账户；
逐年办理
-/
def check_979647aa11db_65 : Rule := ⟨.period, "专项维修资金增值收益", "每年", "定期分配到业主房屋账户"⟩
theorem rule_979647aa11db_65 (e : Evidence) :
    review check_979647aa11db_65 e = .complete ↔ fulfilled check_979647aa11db_65 e :=
  complete_iff check_979647aa11db_65 e
example : tests check_979647aa11db_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十七条（节选）　具备条件的国有红色文化资源应当免费向社会公众开放，
免费办理
-/
def check_0aed0c475d80_27 : Rule := ⟨.free, "具备条件的国有红色文化资源", "免费", "向社会公众开放"⟩
theorem rule_0aed0c475d80_27 (e : Evidence) :
    review check_0aed0c475d80_27 e = .complete ↔ fulfilled check_0aed0c475d80_27 e :=
  complete_iff check_0aed0c475d80_27 e
example : tests check_0aed0c475d80_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十三条（节选）　患有器质性心脏病、癫痫病、美尼尔氏症、眩晕症、癔病、震颤麻痹、精神疾病、痴呆以及影响肢体活动的神经系统疾病等妨碍安全驾驶疾病的驾驶人应当及时申请注销驾驶证；
及时办理
-/
def check_3b38080ff161_13 : Rule := ⟨.time, "患有器质性心脏病、癫痫病、美尼尔氏症、眩晕症、癔病、震颤麻痹、精神疾病、痴呆以及影响肢体活动的神经系统疾病等妨碍安全驾驶疾病的驾驶人", "及时", "申请注销驾驶证"⟩
theorem rule_3b38080ff161_13 (e : Evidence) :
    review check_3b38080ff161_13 e = .complete ↔ fulfilled check_3b38080ff161_13 e :=
  complete_iff check_3b38080ff161_13 e
example : tests check_3b38080ff161_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十七条（节选）　快递、外卖配送主管部门应当定期对经营快递和外卖配送业务的企业落实道路交通安全主体责任情况进行监督检查。
周期办理
-/
def check_3b38080ff161_17 : Rule := ⟨.period, "快递、外卖配送主管部门", "定期", "对经营快递和外卖配送业务的企业落实道路交通安全主体责任情况进行监督检查"⟩
theorem rule_3b38080ff161_17 (e : Evidence) :
    review check_3b38080ff161_17 e = .complete ↔ fulfilled check_3b38080ff161_17 e :=
  complete_iff check_3b38080ff161_17 e
example : tests check_3b38080ff161_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十六条（节选）　对发生同类交通违法行为或者道路交通事故较多的路段、路口，公安机关交通管理部门应当会同有关部门加强分析研判，
会同办理
-/
def check_3b38080ff161_26 : Rule := ⟨.joint, "对发生同类交通违法行为或者道路交通事故较多的路段、路口，公安机关交通管理部门", "会同有关部门", "加强分析研判"⟩
theorem rule_3b38080ff161_26 (e : Evidence) :
    review check_3b38080ff161_26 e = .complete ↔ fulfilled check_3b38080ff161_26 e :=
  complete_iff check_3b38080ff161_26 e
example : tests check_3b38080ff161_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十一条（节选）　在青州古城内居住、从事经营活动的单位和个人应当按照消防规定配备相应的消防器材，
依指定依据办理
-/
def check_b4d17d614b45_21 : Rule := ⟨.basis, "在青州古城内居住、从事经营活动的单位和个人", "按照消防规定", "配备相应的消防器材"⟩
theorem rule_b4d17d614b45_21 (e : Evidence) :
    review check_b4d17d614b45_21 e = .complete ↔ fulfilled check_b4d17d614b45_21 e :=
  complete_iff check_b4d17d614b45_21 e
example : tests check_b4d17d614b45_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
