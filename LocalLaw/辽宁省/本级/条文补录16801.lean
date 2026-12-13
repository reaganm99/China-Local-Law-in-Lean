import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会审查批准设区的市的地方性法规、自治县的自治条例和单行条例，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_98337048664b_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会审查批准设区的市的地方性法规、自治县的自治条例和单行条例，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_98337048664b_2 (e : Evidence) :
    review check_98337048664b_2 e = expected check_98337048664b_2 ↔ applies check_98337048664b_2 e :=
  conclusion_iff check_98337048664b_2 e
example : tests check_98337048664b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三条（节选）　常务委员会对权限范围内的本省国家机关工作人员的决定任免、任免、批准任免，通过人选，推选或者决定代理人选，接受辞职，撤职撤换等人事任免事项，适用本办法。
独立分句的直接适用与事项核对
-/
def check_8b1f4985a375_3 : Rule :=
  ⟨none, "常务委员会对权限范围内的本省国家机关工作人员的决定任免、任免、批准任免，通过人选，推选或者决定代理人选，接受辞职，撤职撤换等人事任免事项", .direct, "本办法", false⟩
theorem rule_8b1f4985a375_3 (e : Evidence) :
    review check_8b1f4985a375_3 e = expected check_8b1f4985a375_3 ↔ applies check_8b1f4985a375_3 e :=
  conclusion_iff check_8b1f4985a375_3 e
example : tests check_8b1f4985a375_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第二条（节选）　本条例适用于本省农村集体经济组织资产（以下简称集体资产）的经营、管理和监督、指导。
独立分句的直接适用与事项核对
-/
def check_5695f3c00412_2 : Rule :=
  ⟨none, "本省农村集体经济组织资产（以下简称集体资产）的经营、管理和监督、指导", .direct, "本条例", false⟩
theorem rule_5695f3c00412_2 (e : Evidence) :
    review check_5695f3c00412_2 e = expected check_5695f3c00412_2 ↔ applies check_5695f3c00412_2 e :=
  conclusion_iff check_5695f3c00412_2 e
example : tests check_5695f3c00412_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第二条（节选）　本省行政区域内医疗废物的收集、运送、贮存、处置以及监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_fe19e983ddc7_2 : Rule :=
  ⟨some "本省行政区域内", "医疗废物的收集、运送、贮存、处置以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_fe19e983ddc7_2 (e : Evidence) :
    review check_fe19e983ddc7_2 e = expected check_fe19e983ddc7_2 ↔ applies check_fe19e983ddc7_2 e :=
  conclusion_iff check_fe19e983ddc7_2 e
example : tests check_fe19e983ddc7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二条（节选）　本实施细则适用于本省县乡两级人民代表大会代表的选举。
独立分句的直接适用与事项核对
-/
def check_d2e74a1f21c2_2 : Rule :=
  ⟨none, "本省县乡两级人民代表大会代表的选举", .direct, "本实施细则", false⟩
theorem rule_d2e74a1f21c2_2 (e : Evidence) :
    review check_d2e74a1f21c2_2 e = expected check_d2e74a1f21c2_2 ↔ applies check_d2e74a1f21c2_2 e :=
  conclusion_iff check_d2e74a1f21c2_2 e
example : tests check_d2e74a1f21c2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第二条（节选）　本省行政区域内城镇燃气规划建设、经营与服务、使用、设施保护、安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_94644be9d427_2 : Rule :=
  ⟨some "本省行政区域内", "城镇燃气规划建设、经营与服务、使用、设施保护、安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_94644be9d427_2 (e : Evidence) :
    review check_94644be9d427_2 e = expected check_94644be9d427_2 ↔ applies check_94644be9d427_2 e :=
  conclusion_iff check_94644be9d427_2 e
example : tests check_94644be9d427_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第三条（节选）　本条例适用于大伙房饮用水水源（以下简称水源）保护及相关管理工作。
独立分句的直接适用与事项核对
-/
def check_0d76753d5ac8_3 : Rule :=
  ⟨none, "大伙房饮用水水源（以下简称水源）保护及相关管理工作", .direct, "本条例", false⟩
theorem rule_0d76753d5ac8_3 (e : Evidence) :
    review check_0d76753d5ac8_3 e = expected check_0d76753d5ac8_3 ↔ applies check_0d76753d5ac8_3 e :=
  conclusion_iff check_0d76753d5ac8_3 e
example : tests check_0d76753d5ac8_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二条（节选）　本条例适用于我省行政区域内城镇企业事业单位及其职工，社会团体及其专职人员，民办非企业单位及其职工，有雇工的城镇个体工商户及其雇工。
独立分句的直接适用与事项核对
-/
def check_3aadb7c6210c_2 : Rule :=
  ⟨none, "我省行政区域内城镇企业事业单位及其职工，社会团体及其专职人员，民办非企业单位及其职工，有雇工的城镇个体工商户及其雇工", .direct, "本条例", false⟩
theorem rule_3aadb7c6210c_2 (e : Evidence) :
    review check_3aadb7c6210c_2 e = expected check_3aadb7c6210c_2 ↔ applies check_3aadb7c6210c_2 e :=
  conclusion_iff check_3aadb7c6210c_2 e
example : tests check_3aadb7c6210c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第二条（节选）　凡在我省行政区域内的营业性的娱乐、饮食、服务场所的治安管理，均适用本条例。
独立分句的直接适用与事项核对
-/
def check_444a3ba97230_2 : Rule :=
  ⟨none, "凡在我省行政区域内的营业性的娱乐、饮食、服务场所的治安管理", .direct, "本条例", false⟩
theorem rule_444a3ba97230_2 (e : Evidence) :
    review check_444a3ba97230_2 e = expected check_444a3ba97230_2 ↔ applies check_444a3ba97230_2 e :=
  conclusion_iff check_444a3ba97230_2 e
example : tests check_444a3ba97230_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第二条（节选）　本条例适用于我省行政区域内的各级各类机关、团体、事业和国有、集体企业以及含有国有、集体资产的股份制、中外合资、中外合作等企业单位（以下简称单位）。
独立分句的直接适用与事项核对
-/
def check_6d71afaefa2a_2 : Rule :=
  ⟨none, "我省行政区域内的各级各类机关、团体、事业和国有、集体企业以及含有国有、集体资产的股份制、中外合资、中外合作等企业单位（以下简称单位）", .direct, "本条例", false⟩
theorem rule_6d71afaefa2a_2 (e : Evidence) :
    review check_6d71afaefa2a_2 e = expected check_6d71afaefa2a_2 ↔ applies check_6d71afaefa2a_2 e :=
  conclusion_iff check_6d71afaefa2a_2 e
example : tests check_6d71afaefa2a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二条（节选）　在我省行政区域内从事水产种质资源开发利用，水产品种选育、水产苗种生产、经营、进出口和管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_24cfc3f36006_2 : Rule :=
  ⟨none, "在我省行政区域内从事水产种质资源开发利用，水产品种选育、水产苗种生产、经营、进出口和管理等活动", .direct, "本条例", false⟩
theorem rule_24cfc3f36006_2 (e : Evidence) :
    review check_24cfc3f36006_2 e = expected check_24cfc3f36006_2 ↔ applies check_24cfc3f36006_2 e :=
  conclusion_iff check_24cfc3f36006_2 e
example : tests check_24cfc3f36006_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第三条（节选）　本条例适用于我省辖区内渔业船舶监督检验的管理。
独立分句的直接适用与事项核对
-/
def check_31a9e93aeb2b_3 : Rule :=
  ⟨none, "我省辖区内渔业船舶监督检验的管理", .direct, "本条例", false⟩
theorem rule_31a9e93aeb2b_3 (e : Evidence) :
    review check_31a9e93aeb2b_3 e = expected check_31a9e93aeb2b_3 ↔ applies check_31a9e93aeb2b_3 e :=
  conclusion_iff check_31a9e93aeb2b_3 e
example : tests check_31a9e93aeb2b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
