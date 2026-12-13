import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十四条（节选）　市属各旗县区和乡镇人大的代表工作可以参照本条例执行。
可选参照与事项核对
-/
def check_271db2382d6f_44 : Rule :=
  ⟨none, "市属各旗县区和乡镇人大的代表工作", .optional, "本条例执行", false⟩
theorem rule_271db2382d6f_44 (e : Evidence) :
    review check_271db2382d6f_44 e = expected check_271db2382d6f_44 ↔ applies check_271db2382d6f_44 e :=
  conclusion_iff check_271db2382d6f_44 e
example : tests check_271db2382d6f_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第二条（节选）　市人大常委会讨论、决定本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目，适用本规定。
直接适用与事项核对
-/
def check_ae071b282b93_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目", .direct, "本规定", false⟩
theorem rule_ae071b282b93_2 (e : Evidence) :
    review check_ae071b282b93_2 e = expected check_ae071b282b93_2 ↔ applies check_ae071b282b93_2 e :=
  conclusion_iff check_ae071b282b93_2 e
example : tests check_ae071b282b93_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第十四条（节选）　各旗县区人民代表大会常务委员会讨论、决定重大事项可以参照本规定执行。
可选参照与事项核对
-/
def check_ae071b282b93_14 : Rule :=
  ⟨none, "各旗县区人民代表大会常务委员会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_ae071b282b93_14 (e : Evidence) :
    review check_ae071b282b93_14 e = expected check_ae071b282b93_14 ↔ applies check_ae071b282b93_14 e :=
  conclusion_iff check_ae071b282b93_14 e
example : tests check_ae071b282b93_14 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第三条（节选）　本条例适用于本市城市规划区范围内的中小学、幼儿园规划和建设。
直接适用与事项核对
-/
def check_c2c3829f3f39_3 : Rule :=
  ⟨none, "本市城市规划区范围内的中小学、幼儿园规划和建设", .direct, "本条例", false⟩
theorem rule_c2c3829f3f39_3 (e : Evidence) :
    review check_c2c3829f3f39_3 e = expected check_c2c3829f3f39_3 ↔ applies check_c2c3829f3f39_3 e :=
  conclusion_iff check_c2c3829f3f39_3 e
example : tests check_c2c3829f3f39_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十三条（节选）　各旗县中小学、幼儿园规划建设参照本条例执行。
参照执行与事项核对
-/
def check_c2c3829f3f39_23 : Rule :=
  ⟨none, "各旗县中小学、幼儿园规划建设", .byReference, "本条例执行", false⟩
theorem rule_c2c3829f3f39_23 (e : Evidence) :
    review check_c2c3829f3f39_23 e = expected check_c2c3829f3f39_23 ↔ applies check_c2c3829f3f39_23 e :=
  conclusion_iff check_c2c3829f3f39_23 e
example : tests check_c2c3829f3f39_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第六十八条（节选）　各旗县城镇供水用水管理参照本条例执行。
参照执行与事项核对
-/
def check_b3d531296679_68 : Rule :=
  ⟨none, "各旗县城镇供水用水管理", .byReference, "本条例执行", false⟩
theorem rule_b3d531296679_68 (e : Evidence) :
    review check_b3d531296679_68 e = expected check_b3d531296679_68 ↔ applies check_b3d531296679_68 e :=
  conclusion_iff check_b3d531296679_68 e
example : tests check_b3d531296679_68 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第五十条（节选）　旗、县供热管理可以参照本条例执行。
可选参照与事项核对
-/
def check_56ef24c27cfe_50 : Rule :=
  ⟨none, "旗、县供热管理", .optional, "本条例执行", false⟩
theorem rule_56ef24c27cfe_50 (e : Evidence) :
    review check_56ef24c27cfe_50 e = expected check_56ef24c27cfe_50 ↔ applies check_56ef24c27cfe_50 e :=
  conclusion_iff check_56ef24c27cfe_50 e
example : tests check_56ef24c27cfe_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第三十七条（节选）　旗、县公共汽车客运管理可以参照本条例执行。
可选参照与事项核对
-/
def check_207b63113ee8_37 : Rule :=
  ⟨none, "旗、县公共汽车客运管理", .optional, "本条例执行", false⟩
theorem rule_207b63113ee8_37 (e : Evidence) :
    review check_207b63113ee8_37 e = expected check_207b63113ee8_37 ↔ applies check_207b63113ee8_37 e :=
  conclusion_iff check_207b63113ee8_37 e
example : tests check_207b63113ee8_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十五条（节选）　各旗县城市规划区外的国有土地范围内进行房地产交易可以参照本条例执行。
可选参照与事项核对
-/
def check_fc7e751185bc_35 : Rule :=
  ⟨none, "各旗县城市规划区外的国有土地范围内进行房地产交易", .optional, "本条例执行", false⟩
theorem rule_fc7e751185bc_35 (e : Evidence) :
    review check_fc7e751185bc_35 e = expected check_fc7e751185bc_35 ↔ applies check_fc7e751185bc_35 e :=
  conclusion_iff check_fc7e751185bc_35 e
example : tests check_fc7e751185bc_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十八条（节选）　各旗县城镇排水管理参照本条例执行。
参照执行与事项核对
-/
def check_8b736f9ce5ff_28 : Rule :=
  ⟨none, "各旗县城镇排水管理", .byReference, "本条例执行", false⟩
theorem rule_8b736f9ce5ff_28 (e : Evidence) :
    review check_8b736f9ce5ff_28 e = expected check_8b736f9ce5ff_28 ↔ applies check_8b736f9ce5ff_28 e :=
  conclusion_iff check_8b736f9ce5ff_28 e
example : tests check_8b736f9ce5ff_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二条（节选）　本条例适用于本市中心城区城镇开发边界内公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地的规划、建设、保护和监督管理活动。
直接适用与事项核对
-/
def check_e4c762e9c138_2 : Rule :=
  ⟨none, "本市中心城区城镇开发边界内公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地的规划、建设、保护和监督管理活动", .direct, "本条例", false⟩
theorem rule_e4c762e9c138_2 (e : Evidence) :
    review check_e4c762e9c138_2 e = expected check_e4c762e9c138_2 ↔ applies check_e4c762e9c138_2 e :=
  conclusion_iff check_e4c762e9c138_2 e
example : tests check_e4c762e9c138_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十八条（节选）　旗、县的城镇绿化参照本条例执行。
参照执行与事项核对
-/
def check_e4c762e9c138_58 : Rule :=
  ⟨none, "旗、县的城镇绿化", .byReference, "本条例执行", false⟩
theorem rule_e4c762e9c138_58 (e : Evidence) :
    review check_e4c762e9c138_58 e = expected check_e4c762e9c138_58 ↔ applies check_e4c762e9c138_58 e :=
  conclusion_iff check_e4c762e9c138_58 e
example : tests check_e4c762e9c138_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二条（节选）　本条例适用于城市规划区内城市道路设施的规划、建设和管理。
直接适用与事项核对
-/
def check_096d2dc21377_2 : Rule :=
  ⟨none, "城市规划区内城市道路设施的规划、建设和管理", .direct, "本条例", false⟩
theorem rule_096d2dc21377_2 (e : Evidence) :
    review check_096d2dc21377_2 e = expected check_096d2dc21377_2 ↔ applies check_096d2dc21377_2 e :=
  conclusion_iff check_096d2dc21377_2 e
example : tests check_096d2dc21377_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第四十二条（节选）　各旗、县建制镇的城市道路设施规划、建设和管理参照本条例执行。
参照执行与事项核对
-/
def check_096d2dc21377_42 : Rule :=
  ⟨none, "各旗、县建制镇的城市道路设施规划、建设和管理", .byReference, "本条例执行", false⟩
theorem rule_096d2dc21377_42 (e : Evidence) :
    review check_096d2dc21377_42 e = expected check_096d2dc21377_42 ↔ applies check_096d2dc21377_42 e :=
  conclusion_iff check_096d2dc21377_42 e
example : tests check_096d2dc21377_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二条（节选）　本条例适用于大青山前坡生态保护的规划、建设、治理、利用以及相关管理活动。
直接适用与事项核对
-/
def check_ccca55c5d98f_2 : Rule :=
  ⟨none, "大青山前坡生态保护的规划、建设、治理、利用以及相关管理活动", .direct, "本条例", false⟩
theorem rule_ccca55c5d98f_2 (e : Evidence) :
    review check_ccca55c5d98f_2 e = expected check_ccca55c5d98f_2 ↔ applies check_ccca55c5d98f_2 e :=
  conclusion_iff check_ccca55c5d98f_2 e
example : tests check_ccca55c5d98f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二条（节选）　大黑河郊野公园生态建设、保护利用和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_e2fa5d33bf04_2 : Rule :=
  ⟨none, "大黑河郊野公园生态建设、保护利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_e2fa5d33bf04_2 (e : Evidence) :
    review check_e2fa5d33bf04_2 e = expected check_e2fa5d33bf04_2 ↔ applies check_e2fa5d33bf04_2 e :=
  conclusion_iff check_e2fa5d33bf04_2 e
example : tests check_e2fa5d33bf04_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第三十条（节选）　电动摩托车、电动轻便摩托车、电动三轮车的消防安全管理，参照本条例执行。
参照执行与事项核对
-/
def check_fd4f3347fa18_30 : Rule :=
  ⟨none, "电动摩托车、电动轻便摩托车、电动三轮车的消防安全管理", .byReference, "本条例执行", false⟩
theorem rule_fd4f3347fa18_30 (e : Evidence) :
    review check_fd4f3347fa18_30 e = expected check_fd4f3347fa18_30 ↔ applies check_fd4f3347fa18_30 e :=
  conclusion_iff check_fd4f3347fa18_30 e
example : tests check_fd4f3347fa18_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第六条（节选）　凡在本行政区域内的单位、公民，均适用本条例。
直接适用与事项核对
-/
def check_6763d18b9d4d_6 : Rule :=
  ⟨none, "凡在本行政区域内的单位、公民", .direct, "本条例", false⟩
theorem rule_6763d18b9d4d_6 (e : Evidence) :
    review check_6763d18b9d4d_6 e = expected check_6763d18b9d4d_6 ↔ applies check_6763d18b9d4d_6 e :=
  conclusion_iff check_6763d18b9d4d_6 e
example : tests check_6763d18b9d4d_6 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十八条（节选）　本市行政区域内其他开发区，参照本条例执行。
参照执行与事项核对
-/
def check_0cf026b22bab_48 : Rule :=
  ⟨some "本市行政区域内", "其他开发区", .byReference, "本条例执行", false⟩
theorem rule_0cf026b22bab_48 (e : Evidence) :
    review check_0cf026b22bab_48 e = expected check_0cf026b22bab_48 ↔ applies check_0cf026b22bab_48 e :=
  conclusion_iff check_0cf026b22bab_48 e
example : tests check_0cf026b22bab_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
