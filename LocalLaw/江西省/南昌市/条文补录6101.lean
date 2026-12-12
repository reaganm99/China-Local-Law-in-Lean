import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十七条（节选）　历史文化街区、历史风貌区、历史文化名镇、历史文化名村的保护责任人应当按照保护规划和以下要求履行保护责任：（一）保持传统格局、历史风貌、空间尺度和历史环境要素的完整性；（二）发现危害历史文化资源行为的及时制止，并及时报告有管辖权限的主管部门和市名城管理机构；
列举前两项分别核对
-/
def check_1b54e1fab548_27 : Rule :=
  ⟨"历史文化街区、历史风貌区、历史文化名镇、历史文化名村的保护责任人应当按照保护规划和以下要求履行保护责任", .must, "保持传统格局、历史风貌、空间尺度和历史环境要素的完整性", "发现危害历史文化资源行为的及时制止，并及时报告有管辖权限的主管部门和市名城管理机构"⟩
theorem rule_1b54e1fab548_27 (e : Evidence) (i : Position) :
    review check_1b54e1fab548_27 e i = .fulfilled ↔
    e.applies check_1b54e1fab548_27 i (words check_1b54e1fab548_27 i) = .yes ∧
    e.fact check_1b54e1fab548_27 i (words check_1b54e1fab548_27 i) = .yes :=
  positive_iff check_1b54e1fab548_27 e i
example : tests check_1b54e1fab548_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十条（节选）　初步审查的主要内容：（一）上期计划执行情况；（二）计划编制的依据和指导思想；
列举前两项归类核对
-/
def check_16199372f0d1_10 : Rule :=
  ⟨"初步审查的主要内容", .member, "上期计划执行情况", "计划编制的依据和指导思想"⟩
theorem rule_16199372f0d1_10 (e : Evidence) (i : Position) :
    review check_16199372f0d1_10 e i = .listed ↔
    e.applies check_16199372f0d1_10 i (words check_16199372f0d1_10 i) = .yes ∧
    e.fact check_16199372f0d1_10 i (words check_16199372f0d1_10 i) = .yes :=
  positive_iff check_16199372f0d1_10 e i
example : tests check_16199372f0d1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十三条（节选）　市人民代表大会常务委员会对计划执行情况监督的主要内容：（一）国民经济主要预期目标的完成情况；（二）对本市经济社会发展、生态环境有重大影响或者投资额较大的重点项目完成情况；
列举前两项归类核对
-/
def check_16199372f0d1_13 : Rule :=
  ⟨"市人民代表大会常务委员会对计划执行情况监督的主要内容", .member, "国民经济主要预期目标的完成情况", "对本市经济社会发展、生态环境有重大影响或者投资额较大的重点项目完成情况"⟩
theorem rule_16199372f0d1_13 (e : Evidence) (i : Position) :
    review check_16199372f0d1_13 e i = .listed ↔
    e.applies check_16199372f0d1_13 i (words check_16199372f0d1_13 i) = .yes ∧
    e.fact check_16199372f0d1_13 i (words check_16199372f0d1_13 i) = .yes :=
  positive_iff check_16199372f0d1_13 e i
example : tests check_16199372f0d1_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第八条（节选）　工业节能监察包括下列内容：（一）固定资产投资项目投入运行后能源消耗指标达到节能评估审查要求情况；（二）用能单位落实节能措施情况；
列举前两项归类核对
-/
def check_91690f3dd64b_8 : Rule :=
  ⟨"工业节能监察包括下列内容", .member, "固定资产投资项目投入运行后能源消耗指标达到节能评估审查要求情况", "用能单位落实节能措施情况"⟩
theorem rule_91690f3dd64b_8 (e : Evidence) (i : Position) :
    review check_91690f3dd64b_8 e i = .listed ↔
    e.applies check_91690f3dd64b_8 i (words check_91690f3dd64b_8 i) = .yes ∧
    e.fact check_91690f3dd64b_8 i (words check_91690f3dd64b_8 i) = .yes :=
  positive_iff check_91690f3dd64b_8 e i
example : tests check_91690f3dd64b_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十四条（节选）　使用电动自行车从事快递、外卖等网约配送活动的企业应当履行电动自行车有关管理责任：（一）使用的电动自行车已依法办理登记；（二）建立电动自行车和驾驶人管理台账；
列举前两项分别核对
-/
def check_fc47150c1b83_34 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等网约配送活动的企业应当履行电动自行车有关管理责任", .must, "使用的电动自行车已依法办理登记", "建立电动自行车和驾驶人管理台账"⟩
theorem rule_fc47150c1b83_34 (e : Evidence) (i : Position) :
    review check_fc47150c1b83_34 e i = .fulfilled ↔
    e.applies check_fc47150c1b83_34 i (words check_fc47150c1b83_34 i) = .yes ∧
    e.fact check_fc47150c1b83_34 i (words check_fc47150c1b83_34 i) = .yes :=
  positive_iff check_fc47150c1b83_34 e i
example : tests check_fc47150c1b83_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第九条（节选）　科学技术投入主要包括：（一）财政性科学技术资金；（二）企事业单位自筹的科学技术资金；
列举前两项归类核对
-/
def check_6314b74d9d4b_9 : Rule :=
  ⟨"科学技术投入主要包括", .member, "财政性科学技术资金", "企事业单位自筹的科学技术资金"⟩
theorem rule_6314b74d9d4b_9 (e : Evidence) (i : Position) :
    review check_6314b74d9d4b_9 e i = .listed ↔
    e.applies check_6314b74d9d4b_9 i (words check_6314b74d9d4b_9 i) = .yes ∧
    e.fact check_6314b74d9d4b_9 i (words check_6314b74d9d4b_9 i) = .yes :=
  positive_iff check_6314b74d9d4b_9 e i
example : tests check_6314b74d9d4b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
