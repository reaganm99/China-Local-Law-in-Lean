import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十三条（节选）　市、旗县区人民政府应当每年向本级人民代表大会或者其常务委员会报告乌梁素海流域生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_48e279dddc45_53 : Rule := ⟨.period, "市、旗县区人民政府", "每年", "向本级人民代表大会或者其常务委员会报告乌梁素海流域生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_48e279dddc45_53 (e : Evidence) :
    review check_48e279dddc45_53 e = .complete ↔ fulfilled check_48e279dddc45_53 e :=
  complete_iff check_48e279dddc45_53 e
example : tests check_48e279dddc45_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十二条（节选）　对在农田灌溉节水控水中做出突出贡献的单位和个人，市、旗县区人民政府应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_9230279037de_22 : Rule := ⟨.basis, "对在农田灌溉节水控水中做出突出贡献的单位和个人，市、旗县区人民政府", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_9230279037de_22 (e : Evidence) :
    review check_9230279037de_22 e = .complete ↔ fulfilled check_9230279037de_22 e :=
  complete_iff check_9230279037de_22 e
example : tests check_9230279037de_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十四条（节选）　出现严重干旱、重要控制断面流量降至预警流量、水库运行故障、重大水污染事故等情形，可能造成供水危机时，市人民政府水行政主管部门应当及时向黄河流域管理机构和上级人民政府水行政主管部门报告。
及时办理
-/
def check_9230279037de_24 : Rule := ⟨.time, "出现严重干旱、重要控制断面流量降至预警流量、水库运行故障、重大水污染事故等情形，可能造成供水危机时，市人民政府水行政主管部门", "及时", "向黄河流域管理机构和上级人民政府水行政主管部门报告"⟩
theorem rule_9230279037de_24 (e : Evidence) :
    review check_9230279037de_24 e = .complete ↔ fulfilled check_9230279037de_24 e :=
  complete_iff check_9230279037de_24 e
example : tests check_9230279037de_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十八条（节选）　犬只死亡的，养犬人和动物诊疗机构应当及时报告农牧部门，
及时办理
-/
def check_dd0c30e2b8cb_18 : Rule := ⟨.time, "犬只死亡的，养犬人和动物诊疗机构", "及时", "报告农牧部门"⟩
theorem rule_dd0c30e2b8cb_18 (e : Evidence) :
    review check_dd0c30e2b8cb_18 e = .complete ↔ fulfilled check_dd0c30e2b8cb_18 e :=
  complete_iff check_dd0c30e2b8cb_18 e
example : tests check_dd0c30e2b8cb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十一条（节选）　饮用水水源保护区确定后，市人民政府生态环境主管部门或者其派出机构应当及时通知同级公安机关，
及时办理
-/
def check_53f7e8d3f7b3_21 : Rule := ⟨.time, "饮用水水源保护区确定后，市人民政府生态环境主管部门或者其派出机构", "及时", "通知同级公安机关"⟩
theorem rule_53f7e8d3f7b3_21 (e : Evidence) :
    review check_53f7e8d3f7b3_21 e = .complete ↔ fulfilled check_53f7e8d3f7b3_21 e :=
  complete_iff check_53f7e8d3f7b3_21 e
example : tests check_53f7e8d3f7b3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十六条（节选）　各级河长、湖长应当按照河长制、湖长制的有关规定组织领导饮用水水源保护区、准保护区内的地表水水资源保护、水域岸线管理、水污染防治和水环境治理等工作。
依指定依据办理
-/
def check_53f7e8d3f7b3_26 : Rule := ⟨.basis, "各级河长、湖长", "按照河长制、湖长制的有关规定", "组织领导饮用水水源保护区、准保护区内的地表水水资源保护、水域岸线管理、水污染防治和水环境治理等工作"⟩
theorem rule_53f7e8d3f7b3_26 (e : Evidence) :
    review check_53f7e8d3f7b3_26 e = .complete ↔ fulfilled check_53f7e8d3f7b3_26 e :=
  complete_iff check_53f7e8d3f7b3_26 e
example : tests check_53f7e8d3f7b3_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
