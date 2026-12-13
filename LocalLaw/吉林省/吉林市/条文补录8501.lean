import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三条（节选）　凡在本市行政区域内一切人防工程设施的建设、管理和使用，均适用本条例。
直接适用与事项核对
-/
def check_905357760079_3 : Rule :=
  ⟨some "凡在本市行政区域内", "一切人防工程设施的建设、管理和使用", .direct, "本条例", false⟩
theorem rule_905357760079_3 (e : Evidence) :
    review check_905357760079_3 e = expected check_905357760079_3 ↔ applies check_905357760079_3 e :=
  conclusion_iff check_905357760079_3 e
example : tests check_905357760079_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十八条（节选）　本市行政区域内非住宅物业管理活动参照本条例相关规定执行。
参照执行与事项核对
-/
def check_8b1d0031dabf_38 : Rule :=
  ⟨some "本市行政区域内", "非住宅物业管理活动", .byReference, "本条例相关规定执行", true⟩
theorem rule_8b1d0031dabf_38 (e : Evidence) :
    review check_8b1d0031dabf_38 e = expected check_8b1d0031dabf_38 ↔ applies check_8b1d0031dabf_38 e :=
  conclusion_iff check_8b1d0031dabf_38 e
example : tests check_8b1d0031dabf_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二条（节选）　本条例适用于本市年度、中期、长期国民经济和社会发展计划的审查、批准及计划执行的监督。
直接适用与事项核对
-/
def check_23b58d4111ba_2 : Rule :=
  ⟨none, "本市年度、中期、长期国民经济和社会发展计划的审查、批准及计划执行的监督", .direct, "本条例", false⟩
theorem rule_23b58d4111ba_2 (e : Evidence) :
    review check_23b58d4111ba_2 e = expected check_23b58d4111ba_2 ↔ applies check_23b58d4111ba_2 e :=
  conclusion_iff check_23b58d4111ba_2 e
example : tests check_23b58d4111ba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第二条（节选）　本市城市建成区内饲养犬只及相关管理活动适用本条例。
直接适用与事项核对
-/
def check_c3481f729050_2 : Rule :=
  ⟨some "本市城市建成区内", "饲养犬只及相关管理活动", .direct, "本条例", false⟩
theorem rule_c3481f729050_2 (e : Evidence) :
    review check_c3481f729050_2 e = expected check_c3481f729050_2 ↔ applies check_c3481f729050_2 e :=
  conclusion_iff check_c3481f729050_2 e
example : tests check_c3481f729050_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二条（节选）　本条例适用于本市城市规划区城市园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_64316005f936_2 : Rule :=
  ⟨none, "本市城市规划区城市园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_64316005f936_2 (e : Evidence) :
    review check_64316005f936_2 e = expected check_64316005f936_2 ↔ applies check_64316005f936_2 e :=
  conclusion_iff check_64316005f936_2 e
example : tests check_64316005f936_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二十三条（节选）　县（市）城市规划区、建制镇园林绿化规划、建设、保护和管理参照本条例执行。
参照执行与事项核对
-/
def check_64316005f936_23 : Rule :=
  ⟨none, "县（市）城市规划区、建制镇园林绿化规划、建设、保护和管理", .byReference, "本条例执行", false⟩
theorem rule_64316005f936_23 (e : Evidence) :
    review check_64316005f936_23 e = expected check_64316005f936_23 ↔ applies check_64316005f936_23 e :=
  conclusion_iff check_64316005f936_23 e
example : tests check_64316005f936_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三条（节选）　本条例适用于本市城区客运出租汽车的管理。
直接适用与事项核对
-/
def check_0c7313950453_3 : Rule :=
  ⟨none, "本市城区客运出租汽车的管理", .direct, "本条例", false⟩
theorem rule_0c7313950453_3 (e : Evidence) :
    review check_0c7313950453_3 e = expected check_0c7313950453_3 ↔ applies check_0c7313950453_3 e :=
  conclusion_iff check_0c7313950453_3 e
example : tests check_0c7313950453_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三条（节选）　本条例适用于本市城市建成区内市政设施的规划、建设、维修、养护、使用及相关管理活动。
直接适用与事项核对
-/
def check_0ecadfda04d0_3 : Rule :=
  ⟨some "本市城市建成区内", "市政设施的规划、建设、维修、养护、使用及相关管理活动", .direct, "本条例", false⟩
theorem rule_0ecadfda04d0_3 (e : Evidence) :
    review check_0ecadfda04d0_3 e = expected check_0ecadfda04d0_3 ↔ applies check_0ecadfda04d0_3 e :=
  conclusion_iff check_0ecadfda04d0_3 e
example : tests check_0ecadfda04d0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十五条（节选）　各县（市）城市市政设施管理参照本条例执行。
参照执行与事项核对
-/
def check_0ecadfda04d0_65 : Rule :=
  ⟨none, "各县（市）城市市政设施管理", .byReference, "本条例执行", false⟩
theorem rule_0ecadfda04d0_65 (e : Evidence) :
    review check_0ecadfda04d0_65 e = expected check_0ecadfda04d0_65 ↔ applies check_0ecadfda04d0_65 e :=
  conclusion_iff check_0ecadfda04d0_65 e
example : tests check_0ecadfda04d0_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二条（节选）　本市城市建成区内餐厨垃圾的排放、收运、处置及其相关管理活动适用本条例。
直接适用与事项核对
-/
def check_dd1d8ebdf679_2 : Rule :=
  ⟨some "本市城市建成区内", "餐厨垃圾的排放、收运、处置及其相关管理活动", .direct, "本条例", false⟩
theorem rule_dd1d8ebdf679_2 (e : Evidence) :
    review check_dd1d8ebdf679_2 e = expected check_dd1d8ebdf679_2 ↔ applies check_dd1d8ebdf679_2 e :=
  conclusion_iff check_dd1d8ebdf679_2 e
example : tests check_dd1d8ebdf679_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
