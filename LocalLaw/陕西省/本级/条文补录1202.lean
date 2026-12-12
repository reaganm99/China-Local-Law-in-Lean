import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十条（节选）　法定计量检定机构或者被授权的计量检定机构应当定期将强制检定计量器具的检定情况报主管的计量行政管理部门备案。
周期办理
-/
def check_8f2b8b2069c3_10 : Rule := ⟨.period, "法定计量检定机构或者被授权的计量检定机构", "定期", "将强制检定计量器具的检定情况报主管的计量行政管理部门备案"⟩
theorem rule_8f2b8b2069c3_10 (e : Evidence) :
    review check_8f2b8b2069c3_10 e = .complete ↔ fulfilled check_8f2b8b2069c3_10 e :=
  complete_iff check_8f2b8b2069c3_10 e
example : tests check_8f2b8b2069c3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十五条（节选）　对于集中出现的异常现象，应当立即组织调查核实。
立即办理
-/
def check_0e4ea36d8450_25 : Rule := ⟨.time, "对于集中出现的异常现象，", "立即", "组织调查核实"⟩
theorem rule_0e4ea36d8450_25 (e : Evidence) :
    review check_0e4ea36d8450_25 e = .complete ↔ fulfilled check_0e4ea36d8450_25 e :=
  complete_iff check_0e4ea36d8450_25 e
example : tests check_0e4ea36d8450_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十条（节选）　机关、团体、企业事业等单位，应当定期排查地震可能引发的次生灾害隐患，
周期办理
-/
def check_0e4ea36d8450_50 : Rule := ⟨.period, "机关、团体、企业事业等单位，", "定期", "排查地震可能引发的次生灾害隐患"⟩
theorem rule_0e4ea36d8450_50 (e : Evidence) :
    review check_0e4ea36d8450_50 e = .complete ↔ fulfilled check_0e4ea36d8450_50 e :=
  complete_iff check_0e4ea36d8450_50 e
example : tests check_0e4ea36d8450_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十七条（节选）　工程竣工后，应当及时清理施工现场，
及时办理
-/
def check_d47ff023e80b_17 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工现场"⟩
theorem rule_d47ff023e80b_17 (e : Evidence) :
    review check_d47ff023e80b_17 e = .complete ↔ fulfilled check_d47ff023e80b_17 e :=
  complete_iff check_d47ff023e80b_17 e
example : tests check_d47ff023e80b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十五条（节选）　食盐定点生产企业、批发企业应当按照有关规定建立企业社会责任储备，
依指定依据办理
-/
def check_3dbf31db2e1d_25 : Rule := ⟨.basis, "食盐定点生产企业、批发企业", "按照有关规定", "建立企业社会责任储备"⟩
theorem rule_3dbf31db2e1d_25 (e : Evidence) :
    review check_3dbf31db2e1d_25 e = .complete ↔ fulfilled check_3dbf31db2e1d_25 e :=
  complete_iff check_3dbf31db2e1d_25 e
example : tests check_3dbf31db2e1d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十二条（节选）　饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位应当立即启动应急方案，
立即办理
-/
def check_0d6822fc71dd_42 : Rule := ⟨.time, "饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位", "立即", "启动应急方案"⟩
theorem rule_0d6822fc71dd_42 (e : Evidence) :
    review check_0d6822fc71dd_42 e = .complete ↔ fulfilled check_0d6822fc71dd_42 e :=
  complete_iff check_0d6822fc71dd_42 e
example : tests check_0d6822fc71dd_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
