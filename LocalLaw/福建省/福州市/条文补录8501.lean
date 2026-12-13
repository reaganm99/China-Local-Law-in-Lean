import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第四十四条（节选）　非住宅物业的专项维修资金交存、使用和监督，可以参照本办法执行。
可选参照与事项核对
-/
def check_a7b399073dfb_44 : Rule :=
  ⟨none, "非住宅物业的专项维修资金交存、使用和监督", .optional, "本办法执行", false⟩
theorem rule_a7b399073dfb_44 (e : Evidence) :
    review check_a7b399073dfb_44 e = expected check_a7b399073dfb_44 ↔ applies check_a7b399073dfb_44 e :=
  conclusion_iff check_a7b399073dfb_44 e
example : tests check_a7b399073dfb_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第二条（节选）　本规定适用于本市市区的中学、小学、幼儿园的校园现有建设用地和规划预留建设用地。
直接适用与事项核对
-/
def check_1979440c2432_2 : Rule :=
  ⟨none, "本市市区的中学、小学、幼儿园的校园现有建设用地和规划预留建设用地", .direct, "本规定", false⟩
theorem rule_1979440c2432_2 (e : Evidence) :
    review check_1979440c2432_2 e = expected check_1979440c2432_2 ↔ applies check_1979440c2432_2 e :=
  conclusion_iff check_1979440c2432_2 e
example : tests check_1979440c2432_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十五条（节选）　在本市行政区域内，举办全日制民办技工学校的活动，可以参照本规定执行。
可选参照与事项核对
-/
def check_03b79c1e8901_35 : Rule :=
  ⟨some "在本市行政区域内", "，举办全日制民办技工学校的活动", .optional, "本规定执行", false⟩
theorem rule_03b79c1e8901_35 (e : Evidence) :
    review check_03b79c1e8901_35 e = expected check_03b79c1e8901_35 ↔ applies check_03b79c1e8901_35 e :=
  conclusion_iff check_03b79c1e8901_35 e
example : tests check_03b79c1e8901_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四十五条（节选）　有关县（市）对历史文化名城相关内容的保护和管理，参照本条例执行。
参照执行与事项核对
-/
def check_25f57fdafde8_45 : Rule :=
  ⟨none, "有关县（市）对历史文化名城相关内容的保护和管理", .byReference, "本条例执行", false⟩
theorem rule_25f57fdafde8_45 (e : Evidence) :
    review check_25f57fdafde8_45 e = expected check_25f57fdafde8_45 ↔ applies check_25f57fdafde8_45 e :=
  conclusion_iff check_25f57fdafde8_45 e
example : tests check_25f57fdafde8_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第二条（节选）　本条例适用于福州市城市规划区以及各县（市）人民政府确定的镇（街）园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_29311054c9b5_2 : Rule :=
  ⟨none, "福州市城市规划区以及各县（市）人民政府确定的镇（街）园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_29311054c9b5_2 (e : Evidence) :
    review check_29311054c9b5_2 e = expected check_29311054c9b5_2 ↔ applies check_29311054c9b5_2 e :=
  conclusion_iff check_29311054c9b5_2 e
example : tests check_29311054c9b5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第四十二条（节选）　其他建制镇以及乡、村庄规划区范围内的园林绿化管理参照本条例执行。
参照执行与事项核对
-/
def check_29311054c9b5_42 : Rule :=
  ⟨none, "其他建制镇以及乡、村庄规划区范围内的园林绿化管理", .byReference, "本条例执行", false⟩
theorem rule_29311054c9b5_42 (e : Evidence) :
    review check_29311054c9b5_42 e = expected check_29311054c9b5_42 ↔ applies check_29311054c9b5_42 e :=
  conclusion_iff check_29311054c9b5_42 e
example : tests check_29311054c9b5_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第三条（节选）　本办法适用于福州市城市规划区内的各类公园以及规划确定的公园建设预留用地。
直接适用与事项核对
-/
def check_db2744900f6b_3 : Rule :=
  ⟨none, "福州市城市规划区内的各类公园以及规划确定的公园建设预留用地", .direct, "本办法", false⟩
theorem rule_db2744900f6b_3 (e : Evidence) :
    review check_db2744900f6b_3 e = expected check_db2744900f6b_3 ↔ applies check_db2744900f6b_3 e :=
  conclusion_iff check_db2744900f6b_3 e
example : tests check_db2744900f6b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第三十二条（节选）　县（市）的公园管理参照本办法执行。
参照执行与事项核对
-/
def check_db2744900f6b_32 : Rule :=
  ⟨none, "县（市）的公园管理", .byReference, "本办法执行", false⟩
theorem rule_db2744900f6b_32 (e : Evidence) :
    review check_db2744900f6b_32 e = expected check_db2744900f6b_32 ↔ applies check_db2744900f6b_32 e :=
  conclusion_iff check_db2744900f6b_32 e
example : tests check_db2744900f6b_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第二条（节选）　本条例适用于本市中心城区城市内河的规划、建设、保护、利用及相关的管理活动。
直接适用与事项核对
-/
def check_4b6be2c98b9b_2 : Rule :=
  ⟨none, "本市中心城区城市内河的规划、建设、保护、利用及相关的管理活动", .direct, "本条例", false⟩
theorem rule_4b6be2c98b9b_2 (e : Evidence) :
    review check_4b6be2c98b9b_2 e = expected check_4b6be2c98b9b_2 ↔ applies check_4b6be2c98b9b_2 e :=
  conclusion_iff check_4b6be2c98b9b_2 e
example : tests check_4b6be2c98b9b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第三十三条（节选）　本市中心城区以外的内河管理可以参照本条例执行。
可选参照与事项核对
-/
def check_4b6be2c98b9b_33 : Rule :=
  ⟨none, "本市中心城区以外的内河管理", .optional, "本条例执行", false⟩
theorem rule_4b6be2c98b9b_33 (e : Evidence) :
    review check_4b6be2c98b9b_33 e = expected check_4b6be2c98b9b_33 ↔ applies check_4b6be2c98b9b_33 e :=
  conclusion_iff check_4b6be2c98b9b_33 e
example : tests check_4b6be2c98b9b_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二条（节选）　本办法适用于福州市行政区域内城市排水设施的规划、建设、管理、使用和保护。
直接适用与事项核对
-/
def check_148c18c0bd02_2 : Rule :=
  ⟨none, "福州市行政区域内城市排水设施的规划、建设、管理、使用和保护", .direct, "本办法", false⟩
theorem rule_148c18c0bd02_2 (e : Evidence) :
    review check_148c18c0bd02_2 e = expected check_148c18c0bd02_2 ↔ applies check_148c18c0bd02_2 e :=
  conclusion_iff check_148c18c0bd02_2 e
example : tests check_148c18c0bd02_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第二条（节选）　本规定适用于本市市区和本市行政区域内各建制镇的社会事业设施的规划、建设、利用和拆迁安置。
直接适用与事项核对
-/
def check_e974e3eb899a_2 : Rule :=
  ⟨none, "本市市区和本市行政区域内各建制镇的社会事业设施的规划、建设、利用和拆迁安置", .direct, "本规定", false⟩
theorem rule_e974e3eb899a_2 (e : Evidence) :
    review check_e974e3eb899a_2 e = expected check_e974e3eb899a_2 ↔ applies check_e974e3eb899a_2 e :=
  conclusion_iff check_e974e3eb899a_2 e
example : tests check_e974e3eb899a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第十三条（节选）　国家和省在本市行政区域内的社会事业设施的建设与保护，适用本规定。
直接适用与事项核对
-/
def check_e974e3eb899a_13 : Rule :=
  ⟨none, "国家和省在本市行政区域内的社会事业设施的建设与保护", .direct, "本规定", false⟩
theorem rule_e974e3eb899a_13 (e : Evidence) :
    review check_e974e3eb899a_13 e = expected check_e974e3eb899a_13 ↔ applies check_e974e3eb899a_13 e :=
  conclusion_iff check_e974e3eb899a_13 e
example : tests check_e974e3eb899a_13 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十五条（节选）　志愿服务组织组织志愿者到本市行政区域外从事志愿服务活动，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_7493a0f21be0_35 : Rule :=
  ⟨none, "志愿服务组织组织志愿者到本市行政区域外从事志愿服务活动", .byReference, "本条例的有关规定执行", true⟩
theorem rule_7493a0f21be0_35 (e : Evidence) :
    review check_7493a0f21be0_35 e = expected check_7493a0f21be0_35 ↔ applies check_7493a0f21be0_35 e :=
  conclusion_iff check_7493a0f21be0_35 e
example : tests check_7493a0f21be0_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二条（节选）　本办法适用于本市市区范围内户外广告的规划、设置以及相关管理活动。
直接适用与事项核对
-/
def check_b3f0046e0a4e_2 : Rule :=
  ⟨some "本市市区范围内", "户外广告的规划、设置以及相关管理活动", .direct, "本办法", false⟩
theorem rule_b3f0046e0a4e_2 (e : Evidence) :
    review check_b3f0046e0a4e_2 e = expected check_b3f0046e0a4e_2 ↔ applies check_b3f0046e0a4e_2 e :=
  conclusion_iff check_b3f0046e0a4e_2 e
example : tests check_b3f0046e0a4e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第四十四条（节选）　各县（市）的户外广告设置管理参照本办法执行。
参照执行与事项核对
-/
def check_b3f0046e0a4e_44 : Rule :=
  ⟨none, "各县（市）的户外广告设置管理", .byReference, "本办法执行", false⟩
theorem rule_b3f0046e0a4e_44 (e : Evidence) :
    review check_b3f0046e0a4e_44 e = expected check_b3f0046e0a4e_44 ↔ applies check_b3f0046e0a4e_44 e :=
  conclusion_iff check_b3f0046e0a4e_44 e
example : tests check_b3f0046e0a4e_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二条（节选）　本条例适用于福州市行政区域内水工程的规划、建设、管理和保护。
直接适用与事项核对
-/
def check_2a1923a44b40_2 : Rule :=
  ⟨none, "福州市行政区域内水工程的规划、建设、管理和保护", .direct, "本条例", false⟩
theorem rule_2a1923a44b40_2 (e : Evidence) :
    review check_2a1923a44b40_2 e = expected check_2a1923a44b40_2 ↔ applies check_2a1923a44b40_2 e :=
  conclusion_iff check_2a1923a44b40_2 e
example : tests check_2a1923a44b40_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二条（节选）　非住宅物业管理活动，参照本规定有关规定执行。
参照执行与事项核对
-/
def check_e2cc5eec283e_2 : Rule :=
  ⟨none, "非住宅物业管理活动", .byReference, "本规定有关规定执行", true⟩
theorem rule_e2cc5eec283e_2 (e : Evidence) :
    review check_e2cc5eec283e_2 e = expected check_e2cc5eec283e_2 ↔ applies check_e2cc5eec283e_2 e :=
  conclusion_iff check_e2cc5eec283e_2 e
example : tests check_e2cc5eec283e_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第二十二条（节选）　本市行政区域内福州伬艺、福州评话的保护与传承可以参照本规定执行。
可选参照与事项核对
-/
def check_1087593c9d7e_22 : Rule :=
  ⟨some "本市行政区域内", "福州伬艺、福州评话的保护与传承", .optional, "本规定执行", false⟩
theorem rule_1087593c9d7e_22 (e : Evidence) :
    review check_1087593c9d7e_22 e = expected check_1087593c9d7e_22 ↔ applies check_1087593c9d7e_22 e :=
  conclusion_iff check_1087593c9d7e_22 e
example : tests check_1087593c9d7e_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十八条（节选）　华侨、港澳台胞在开发区内投资兴办的企业，适用本条例。
直接适用与事项核对
-/
def check_30687452a989_38 : Rule :=
  ⟨none, "华侨、港澳台胞在开发区内投资兴办的企业", .direct, "本条例", false⟩
theorem rule_30687452a989_38 (e : Evidence) :
    review check_30687452a989_38 e = expected check_30687452a989_38 ↔ applies check_30687452a989_38 e :=
  conclusion_iff check_30687452a989_38 e
example : tests check_30687452a989_38 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
