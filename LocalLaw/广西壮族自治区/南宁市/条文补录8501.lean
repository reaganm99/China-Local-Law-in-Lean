import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二条（节选）　本条例适用于自治区人民政府同意设立的南宁---东盟经济开发区（南宁华侨投资区）。
直接适用与事项核对
-/
def check_da0d7566ae59_2 : Rule :=
  ⟨none, "自治区人民政府同意设立的南宁---东盟经济开发区（南宁华侨投资区）", .direct, "本条例", false⟩
theorem rule_da0d7566ae59_2 (e : Evidence) :
    review check_da0d7566ae59_2 e = expected check_da0d7566ae59_2 ↔ applies check_da0d7566ae59_2 e :=
  conclusion_iff check_da0d7566ae59_2 e
example : tests check_da0d7566ae59_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第二条（节选）　五象岭的保护适用本条例。
直接适用与事项核对
-/
def check_ae646ead47a4_2 : Rule :=
  ⟨none, "五象岭的保护", .direct, "本条例", false⟩
theorem rule_ae646ead47a4_2 (e : Evidence) :
    review check_ae646ead47a4_2 e = expected check_ae646ead47a4_2 ↔ applies check_ae646ead47a4_2 e :=
  conclusion_iff check_ae646ead47a4_2 e
example : tests check_ae646ead47a4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二条（节选）　本市城市规划区内停车场的规划、建设、管理和使用等活动，适用本条例。
直接适用与事项核对
-/
def check_22daafd5699d_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、管理和使用等活动", .direct, "本条例", false⟩
theorem rule_22daafd5699d_2 (e : Evidence) :
    review check_22daafd5699d_2 e = expected check_22daafd5699d_2 ↔ applies check_22daafd5699d_2 e :=
  conclusion_iff check_22daafd5699d_2 e
example : tests check_22daafd5699d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第五十二条（节选）　市辖县停车场的建设和管理可以参照本条例执行。
可选参照与事项核对
-/
def check_22daafd5699d_52 : Rule :=
  ⟨none, "市辖县停车场的建设和管理", .optional, "本条例执行", false⟩
theorem rule_22daafd5699d_52 (e : Evidence) :
    review check_22daafd5699d_52 e = expected check_22daafd5699d_52 ↔ applies check_22daafd5699d_52 e :=
  conclusion_iff check_22daafd5699d_52 e
example : tests check_22daafd5699d_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二条（节选）　军犬、警犬以及动物园、专业表演团体、科研机构等单位因特殊需要饲养的犬只的管理不适用本条例。
排除适用与事项核对
-/
def check_858182c09009_2 : Rule :=
  ⟨none, "军犬、警犬以及动物园、专业表演团体、科研机构等单位因特殊需要饲养的犬只的管理", .exclude, "本条例", false⟩
theorem rule_858182c09009_2 (e : Evidence) :
    review check_858182c09009_2 e = expected check_858182c09009_2 ↔ applies check_858182c09009_2 e :=
  conclusion_iff check_858182c09009_2 e
example : tests check_858182c09009_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市供水、节水及其相关活动。
直接适用与事项核对
-/
def check_517714ca337b_2 : Rule :=
  ⟨some "本市城市规划区内", "城市供水、节水及其相关活动", .direct, "本条例", false⟩
theorem rule_517714ca337b_2 (e : Evidence) :
    review check_517714ca337b_2 e = expected check_517714ca337b_2 ↔ applies check_517714ca337b_2 e :=
  conclusion_iff check_517714ca337b_2 e
example : tests check_517714ca337b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第四十条（节选）　市辖县城市供水节水管理工作参照本条例执行。
参照执行与事项核对
-/
def check_517714ca337b_40 : Rule :=
  ⟨none, "市辖县城市供水节水管理工作", .byReference, "本条例执行", false⟩
theorem rule_517714ca337b_40 (e : Evidence) :
    review check_517714ca337b_40 e = expected check_517714ca337b_40 ↔ applies check_517714ca337b_40 e :=
  conclusion_iff check_517714ca337b_40 e
example : tests check_517714ca337b_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第二条（节选）　本规定适用于本市城区范围内城市内河湖泊的保护与管理。
直接适用与事项核对
-/
def check_fc0bdabb3c50_2 : Rule :=
  ⟨some "本市城区范围内", "城市内河湖泊的保护与管理", .direct, "本规定", false⟩
theorem rule_fc0bdabb3c50_2 (e : Evidence) :
    review check_fc0bdabb3c50_2 e = expected check_fc0bdabb3c50_2 ↔ applies check_fc0bdabb3c50_2 e :=
  conclusion_iff check_fc0bdabb3c50_2 e
example : tests check_fc0bdabb3c50_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第二条（节选）　本市建成区范围内城市桥梁及其附属设施的养护、维修、检测评估和日常管理，适用本条例。
直接适用与事项核对
-/
def check_3146eda80855_2 : Rule :=
  ⟨none, "本市建成区范围内城市桥梁及其附属设施的养护、维修、检测评估和日常管理", .direct, "本条例", false⟩
theorem rule_3146eda80855_2 (e : Evidence) :
    review check_3146eda80855_2 e = expected check_3146eda80855_2 ↔ applies check_3146eda80855_2 e :=
  conclusion_iff check_3146eda80855_2 e
example : tests check_3146eda80855_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第二十二条（节选）　隧道的管理参照本条例执行。
参照执行与事项核对
-/
def check_3146eda80855_22 : Rule :=
  ⟨none, "隧道的管理", .byReference, "本条例执行", false⟩
theorem rule_3146eda80855_22 (e : Evidence) :
    review check_3146eda80855_22 e = expected check_3146eda80855_22 ↔ applies check_3146eda80855_22 e :=
  conclusion_iff check_3146eda80855_22 e
example : tests check_3146eda80855_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二条（节选）　大明山的保护管理等各项活动，适用本条例。
直接适用与事项核对
-/
def check_594d0714b7a3_2 : Rule :=
  ⟨none, "大明山的保护管理等各项活动", .direct, "本条例", false⟩
theorem rule_594d0714b7a3_2 (e : Evidence) :
    review check_594d0714b7a3_2 e = expected check_594d0714b7a3_2 ↔ applies check_594d0714b7a3_2 e :=
  conclusion_iff check_594d0714b7a3_2 e
example : tests check_594d0714b7a3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第二条（节选）　本市城市公共供水管网覆盖范围内居民生活用水二次供水的设施建设、运行维护及其监督管理等活动，适用本规定。
直接适用与事项核对
-/
def check_add27807f3fc_2 : Rule :=
  ⟨none, "本市城市公共供水管网覆盖范围内居民生活用水二次供水的设施建设、运行维护及其监督管理等活动", .direct, "本规定", false⟩
theorem rule_add27807f3fc_2 (e : Evidence) :
    review check_add27807f3fc_2 e = expected check_add27807f3fc_2 ↔ applies check_add27807f3fc_2 e :=
  conclusion_iff check_add27807f3fc_2 e
example : tests check_add27807f3fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第二条（节选）　本条例适用于本市市区范围内市政设施的管理。
直接适用与事项核对
-/
def check_8307063fe04e_2 : Rule :=
  ⟨some "本市市区范围内", "市政设施的管理", .direct, "本条例", false⟩
theorem rule_8307063fe04e_2 (e : Evidence) :
    review check_8307063fe04e_2 e = expected check_8307063fe04e_2 ↔ applies check_8307063fe04e_2 e :=
  conclusion_iff check_8307063fe04e_2 e
example : tests check_8307063fe04e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十九条（节选）　武鸣县、邕宁县可参照本条例执行。
可选参照与事项核对
-/
def check_8307063fe04e_49 : Rule :=
  ⟨none, "武鸣县、邕宁县", .optional, "本条例执行", false⟩
theorem rule_8307063fe04e_49 (e : Evidence) :
    review check_8307063fe04e_49 e = expected check_8307063fe04e_49 ↔ applies check_8307063fe04e_49 e :=
  conclusion_iff check_8307063fe04e_49 e
example : tests check_8307063fe04e_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第二十四条（节选）　外国公民、华侨和香港、澳门特别行政区居民以及台湾地区居民在本市献血、用血的，参照本条例执行。
参照执行与事项核对
-/
def check_5e714a29ce6d_24 : Rule :=
  ⟨none, "外国公民、华侨和香港、澳门特别行政区居民以及台湾地区居民在本市献血、用血的", .byReference, "本条例执行", false⟩
theorem rule_5e714a29ce6d_24 (e : Evidence) :
    review check_5e714a29ce6d_24 e = expected check_5e714a29ce6d_24 ↔ applies check_5e714a29ce6d_24 e :=
  conclusion_iff check_5e714a29ce6d_24 e
example : tests check_5e714a29ce6d_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二条（节选）　因从事本职生产、经营工作受到噪声危害的防治，不适用本条例。
排除适用与事项核对
-/
def check_19822b9404c3_2 : Rule :=
  ⟨none, "因从事本职生产、经营工作受到噪声危害的防治", .exclude, "本条例", false⟩
theorem rule_19822b9404c3_2 (e : Evidence) :
    review check_19822b9404c3_2 e = expected check_19822b9404c3_2 ↔ applies check_19822b9404c3_2 e :=
  conclusion_iff check_19822b9404c3_2 e
example : tests check_19822b9404c3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第二条（节选）　在本市所辖城区范围内查处违法建设，适用本条例。
直接适用与事项核对
-/
def check_c3eb31063bae_2 : Rule :=
  ⟨none, "在本市所辖城区范围内查处违法建设", .direct, "本条例", false⟩
theorem rule_c3eb31063bae_2 (e : Evidence) :
    review check_c3eb31063bae_2 e = expected check_c3eb31063bae_2 ↔ applies check_c3eb31063bae_2 e :=
  conclusion_iff check_c3eb31063bae_2 e
example : tests check_c3eb31063bae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二条（节选）　本条例适用于横州市辖区内茉莉花的保护管理、产业发展和文化传承等活动。
直接适用与事项核对
-/
def check_849bde8cc364_2 : Rule :=
  ⟨none, "横州市辖区内茉莉花的保护管理、产业发展和文化传承等活动", .direct, "本条例", false⟩
theorem rule_849bde8cc364_2 (e : Evidence) :
    review check_849bde8cc364_2 e = expected check_849bde8cc364_2 ↔ applies check_849bde8cc364_2 e :=
  conclusion_iff check_849bde8cc364_2 e
example : tests check_849bde8cc364_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
