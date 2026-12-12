import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二十八条（节选）　对实名差评事项，业务办理单位应当及时联系核实。
及时办理
-/
def check_06d138934ef5_28 : Rule := ⟨.time, "对实名差评事项，业务办理单位", "及时", "联系核实"⟩
theorem rule_06d138934ef5_28 (e : Evidence) :
    review check_06d138934ef5_28 e = .complete ↔ fulfilled check_06d138934ef5_28 e :=
  complete_iff check_06d138934ef5_28 e
example : tests check_06d138934ef5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十三条（节选）　市、县（市）、区人民政府住房城乡建设主管部门应当会同自然资源和规划、文化和旅游等部门做好传统村落调查工作，
会同办理
-/
def check_de5ed7ab6582_13 : Rule := ⟨.joint, "市、县（市）、区人民政府住房城乡建设主管部门", "会同自然资源和规划、文化和旅游等部门", "做好传统村落调查工作"⟩
theorem rule_de5ed7ab6582_13 (e : Evidence) :
    review check_de5ed7ab6582_13 e = .complete ↔ fulfilled check_de5ed7ab6582_13 e :=
  complete_iff check_de5ed7ab6582_13 e
example : tests check_de5ed7ab6582_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当定期向同级人民代表大会常务委员会报告传统村落保护工作。
周期办理
-/
def check_de5ed7ab6582_23 : Rule := ⟨.period, "市、县（市）、区人民政府", "定期", "向同级人民代表大会常务委员会报告传统村落保护工作"⟩
theorem rule_de5ed7ab6582_23 (e : Evidence) :
    review check_de5ed7ab6582_23 e = .complete ↔ fulfilled check_de5ed7ab6582_23 e :=
  complete_iff check_de5ed7ab6582_23 e
example : tests check_de5ed7ab6582_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第二十九条（节选）　公共汽车客运车辆运营中发生故障不能正常行驶时，驾驶员应当及时向乘客说明原因，
及时办理
-/
def check_010104d99d63_29 : Rule := ⟨.time, "公共汽车客运车辆运营中发生故障不能正常行驶时，驾驶员", "及时", "向乘客说明原因"⟩
theorem rule_010104d99d63_29 (e : Evidence) :
    review check_010104d99d63_29 e = .complete ↔ fulfilled check_010104d99d63_29 e :=
  complete_iff check_010104d99d63_29 e
example : tests check_010104d99d63_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第四十一条（节选）　市、县（市）、石龙区交通运输主管部门应当会同有关部门制定城市公共汽车客运突发事件应急预案，
会同办理
-/
def check_010104d99d63_41 : Rule := ⟨.joint, "市、县（市）、石龙区交通运输主管部门", "会同有关部门", "制定城市公共汽车客运突发事件应急预案"⟩
theorem rule_010104d99d63_41 (e : Evidence) :
    review check_010104d99d63_41 e = .complete ↔ fulfilled check_010104d99d63_41 e :=
  complete_iff check_010104d99d63_41 e
example : tests check_010104d99d63_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第十七条（节选）　活动结束后，承办者应当及时拆除临时设施，
及时办理
-/
def check_f98936faa82b_17 : Rule := ⟨.time, "活动结束后，承办者", "及时", "拆除临时设施"⟩
theorem rule_f98936faa82b_17 (e : Evidence) :
    review check_f98936faa82b_17 e = .complete ↔ fulfilled check_f98936faa82b_17 e :=
  complete_iff check_f98936faa82b_17 e
example : tests check_f98936faa82b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十四条（节选）　出现污损、破损、残缺或者存在安全隐患等情况，设置人应当及时清洗、维修、更换或者拆除。
及时办理
-/
def check_f98936faa82b_24 : Rule := ⟨.time, "出现污损、破损、残缺或者存在安全隐患等情况，设置人", "及时", "清洗、维修、更换或者拆除"⟩
theorem rule_f98936faa82b_24 (e : Evidence) :
    review check_f98936faa82b_24 e = .complete ↔ fulfilled check_f98936faa82b_24 e :=
  complete_iff check_f98936faa82b_24 e
example : tests check_f98936faa82b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二十九条（节选）　活动结束后，活动主办单位或者个人应当及时清理现场，
及时办理
-/
def check_64d87ce544c6_29 : Rule := ⟨.time, "活动结束后，活动主办单位或者个人", "及时", "清理现场"⟩
theorem rule_64d87ce544c6_29 (e : Evidence) :
    review check_64d87ce544c6_29 e = .complete ↔ fulfilled check_64d87ce544c6_29 e :=
  complete_iff check_64d87ce544c6_29 e
example : tests check_64d87ce544c6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第五条（节选）　在居民住宅区消防安全工作中作出突出贡献的单位和个人，市、县（市）、区人民政府应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_9665922ead78_5 : Rule := ⟨.basis, "在居民住宅区消防安全工作中作出突出贡献的单位和个人，市、县（市）、区人民政府", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_9665922ead78_5 (e : Evidence) :
    review check_9665922ead78_5 e = .complete ↔ fulfilled check_9665922ead78_5 e :=
  complete_iff check_9665922ead78_5 e
example : tests check_9665922ead78_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第七条（节选）　受理投诉、举报的有关部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_050614f793e3_7 : Rule := ⟨.publicNotice, "受理投诉、举报的有关部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_050614f793e3_7 (e : Evidence) :
    review check_050614f793e3_7 e = .complete ↔ fulfilled check_050614f793e3_7 e :=
  complete_iff check_050614f793e3_7 e
example : tests check_050614f793e3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十五条（节选）　市、县（市、区）水行政主管部门应当定期监测本行政区域内的河道淤积情况，
周期办理
-/
def check_64c74ade5b74_15 : Rule := ⟨.period, "市、县（市、区）水行政主管部门", "定期", "监测本行政区域内的河道淤积情况"⟩
theorem rule_64c74ade5b74_15 (e : Evidence) :
    review check_64c74ade5b74_15 e = .complete ↔ fulfilled check_64c74ade5b74_15 e :=
  complete_iff check_64c74ade5b74_15 e
example : tests check_64c74ade5b74_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十九条（节选）　发现有危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况的，应当及时进行整改，
及时办理
-/
def check_64c74ade5b74_29 : Rule := ⟨.time, "发现有危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况的，", "及时", "进行整改"⟩
theorem rule_64c74ade5b74_29 (e : Evidence) :
    review check_64c74ade5b74_29 e = .complete ↔ fulfilled check_64c74ade5b74_29 e :=
  complete_iff check_64c74ade5b74_29 e
example : tests check_64c74ade5b74_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三十四条（节选）　各有关部门在执法过程中发现不属于本部门职责的违法行为，应当及时移交有查处职责的部门处理。
及时办理
-/
def check_64c74ade5b74_34 : Rule := ⟨.time, "各有关部门在执法过程中发现不属于本部门职责的违法行为，", "及时", "移交有查处职责的部门处理"⟩
theorem rule_64c74ade5b74_34 (e : Evidence) :
    review check_64c74ade5b74_34 e = .complete ↔ fulfilled check_64c74ade5b74_34 e :=
  complete_iff check_64c74ade5b74_34 e
example : tests check_64c74ade5b74_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第七条（节选）　对节约用水成绩显著的单位和个人，市、县（市、区）人民政府应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_e66fd5f03f7b_7 : Rule := ⟨.basis, "对节约用水成绩显著的单位和个人，市、县（市、区）人民政府", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_e66fd5f03f7b_7 (e : Evidence) :
    review check_e66fd5f03f7b_7 e = .complete ↔ fulfilled check_e66fd5f03f7b_7 e :=
  complete_iff check_e66fd5f03f7b_7 e
example : tests check_e66fd5f03f7b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十八条（节选）　编制与水资源开发利用相关的规划，开展与取用水有关的建设项目水资源论证，应当按照有关规定进行节约用水评价，
依指定依据办理
-/
def check_e66fd5f03f7b_18 : Rule := ⟨.basis, "编制与水资源开发利用相关的规划，开展与取用水有关的建设项目水资源论证，", "按照有关规定", "进行节约用水评价"⟩
theorem rule_e66fd5f03f7b_18 (e : Evidence) :
    review check_e66fd5f03f7b_18 e = .complete ↔ fulfilled check_e66fd5f03f7b_18 e :=
  complete_iff check_e66fd5f03f7b_18 e
example : tests check_e66fd5f03f7b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十五条（节选）　市、县（市、区）水行政主管部门应当会同有关部门指导和推进区域、行业、用水单位、居民等节约用水工作，
会同办理
-/
def check_e66fd5f03f7b_25 : Rule := ⟨.joint, "市、县（市、区）水行政主管部门", "会同有关部门", "指导和推进区域、行业、用水单位、居民等节约用水工作"⟩
theorem rule_e66fd5f03f7b_25 (e : Evidence) :
    review check_e66fd5f03f7b_25 e = .complete ↔ fulfilled check_e66fd5f03f7b_25 e :=
  complete_iff check_e66fd5f03f7b_25 e
example : tests check_e66fd5f03f7b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
