import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第五十七条（节选）　经省人大常委会批准的自治条例、单行条例、地方性法规文本以及草案说明、审议结果报告等，应当及时在《海北藏族自治州人民代表大会会刊》《海北藏族自治州人民代表大会常务委员会公报》、海北人大网和《祁连山报》上刊载。
及时办理
-/
def check_8a2adb595eb6_57 : Rule := ⟨.time, "经省人大常委会批准的自治条例、单行条例、地方性法规文本以及草案说明、审议结果报告等，", "及时", "在《海北藏族自治州人民代表大会会刊》《海北藏族自治州人民代表大会常务委员会公报》、海北人大网和《祁连山报》上刊载"⟩
theorem rule_8a2adb595eb6_57 (e : Evidence) :
    review check_8a2adb595eb6_57 e = .complete ↔ fulfilled check_8a2adb595eb6_57 e :=
  complete_iff check_8a2adb595eb6_57 e
example : tests check_8a2adb595eb6_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十八条（节选）　州、县人民政府水行政主管部门应当会同有关部门制定并组织实施自治州内重要河湖水系连通修复方案，
会同办理
-/
def check_5f7d6001e15f_18 : Rule := ⟨.joint, "州、县人民政府水行政主管部门", "会同有关部门", "制定并组织实施自治州内重要河湖水系连通修复方案"⟩
theorem rule_5f7d6001e15f_18 (e : Evidence) :
    review check_5f7d6001e15f_18 e = .complete ↔ fulfilled check_5f7d6001e15f_18 e :=
  complete_iff check_5f7d6001e15f_18 e
example : tests check_5f7d6001e15f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十七条（节选）　州、县人民代表大会常务委员会应当定期监督检查本行政区域的生态环境保护与修复情况。
周期办理
-/
def check_5f7d6001e15f_37 : Rule := ⟨.period, "州、县人民代表大会常务委员会", "定期", "监督检查本行政区域的生态环境保护与修复情况"⟩
theorem rule_5f7d6001e15f_37 (e : Evidence) :
    review check_5f7d6001e15f_37 e = .complete ↔ fulfilled check_5f7d6001e15f_37 e :=
  complete_iff check_5f7d6001e15f_37 e
example : tests check_5f7d6001e15f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十八条（节选）　州、县人民政府应当每年向本级人民代表大会或者其常务委员会报告本行政区域的生态环境保护与修复目标完成情况。
逐年办理
-/
def check_5f7d6001e15f_38 : Rule := ⟨.period, "州、县人民政府", "每年", "向本级人民代表大会或者其常务委员会报告本行政区域的生态环境保护与修复目标完成情况"⟩
theorem rule_5f7d6001e15f_38 (e : Evidence) :
    review check_5f7d6001e15f_38 e = .complete ↔ fulfilled check_5f7d6001e15f_38 e :=
  complete_iff check_5f7d6001e15f_38 e
example : tests check_5f7d6001e15f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十四条（节选）　市场监管、交通运输、医疗卫生等行政主管部门在履行职责过程中，发现涉黑涉恶案件线索的，应当及时移送公安机关。
及时办理
-/
def check_70dc30a3bc9b_24 : Rule := ⟨.time, "市场监管、交通运输、医疗卫生等行政主管部门在履行职责过程中，发现涉黑涉恶案件线索的，", "及时", "移送公安机关"⟩
theorem rule_70dc30a3bc9b_24 (e : Evidence) :
    review check_70dc30a3bc9b_24 e = .complete ↔ fulfilled check_70dc30a3bc9b_24 e :=
  complete_iff check_70dc30a3bc9b_24 e
example : tests check_70dc30a3bc9b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
