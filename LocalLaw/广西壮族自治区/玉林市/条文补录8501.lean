import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第三十二条（节选）　本市各县（市、区）、建制镇规划区范围内的城市绿化规划、建设、保护和管理，参照本条例执行。
参照执行与事项核对
-/
def check_0b0dd09056fd_32 : Rule :=
  ⟨none, "本市各县（市、区）、建制镇规划区范围内的城市绿化规划、建设、保护和管理", .byReference, "本条例执行", false⟩
theorem rule_0b0dd09056fd_32 (e : Evidence) :
    review check_0b0dd09056fd_32 e = expected check_0b0dd09056fd_32 ↔ applies check_0b0dd09056fd_32 e :=
  conclusion_iff check_0b0dd09056fd_32 e
example : tests check_0b0dd09056fd_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十五条（节选）　市人民代表大会及其常务委员会作出有关法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_ff8c0b74d175_85 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_ff8c0b74d175_85 (e : Evidence) :
    review check_ff8c0b74d175_85 e = expected check_ff8c0b74d175_85 ↔ applies check_ff8c0b74d175_85 e :=
  conclusion_iff check_ff8c0b74d175_85 e
example : tests check_ff8c0b74d175_85 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第三十三条（节选）　市、县（市、区）绩效管理工作机构确定的实行绩效管理的单位参照本条例执行。
参照执行与事项核对
-/
def check_9e157b928472_33 : Rule :=
  ⟨none, "市、县（市、区）绩效管理工作机构确定的实行绩效管理的单位", .byReference, "本条例执行", false⟩
theorem rule_9e157b928472_33 (e : Evidence) :
    review check_9e157b928472_33 e = expected check_9e157b928472_33 ↔ applies check_9e157b928472_33 e :=
  conclusion_iff check_9e157b928472_33 e
example : tests check_9e157b928472_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第三十条（节选）　大容山水库饮用水水源保护区、江口水库饮用水水源保护区、罗田水库饮用水水源保护区，以及玉林市市区集中式供水的其他饮用水水源保护区水源保护和管理参照本条例执行。
参照执行与事项核对
-/
def check_f9cf6eaa915d_30 : Rule :=
  ⟨none, "大容山水库饮用水水源保护区、江口水库饮用水水源保护区、罗田水库饮用水水源保护区，以及玉林市市区集中式供水的其他饮用水水源保护区水源保护和管理", .byReference, "本条例执行", false⟩
theorem rule_f9cf6eaa915d_30 (e : Evidence) :
    review check_f9cf6eaa915d_30 e = expected check_f9cf6eaa915d_30 ↔ applies check_f9cf6eaa915d_30 e :=
  conclusion_iff check_f9cf6eaa915d_30 e
example : tests check_f9cf6eaa915d_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
