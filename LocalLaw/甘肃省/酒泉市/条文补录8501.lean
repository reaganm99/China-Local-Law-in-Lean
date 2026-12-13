import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第四十二条（节选）　业主自行管理的住宅物业和非住宅物业的管理服务及其监督活动，参照本条例执行。
参照执行与事项核对
-/
def check_a0ee6a018fa7_42 : Rule :=
  ⟨none, "业主自行管理的住宅物业和非住宅物业的管理服务及其监督活动", .byReference, "本条例执行", false⟩
theorem rule_a0ee6a018fa7_42 (e : Evidence) :
    review check_a0ee6a018fa7_42 e = expected check_a0ee6a018fa7_42 ↔ applies check_a0ee6a018fa7_42 e :=
  conclusion_iff check_a0ee6a018fa7_42 e
example : tests check_a0ee6a018fa7_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二条（节选）　本市城市规划区内建筑垃圾的排放、运输、消纳、综合利用等处置活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_331d1c6e4aec_2 : Rule :=
  ⟨some "本市城市规划区内", "建筑垃圾的排放、运输、消纳、综合利用等处置活动及其监督管理", .direct, "本条例", false⟩
theorem rule_331d1c6e4aec_2 (e : Evidence) :
    review check_331d1c6e4aec_2 e = expected check_331d1c6e4aec_2 ↔ applies check_331d1c6e4aec_2 e :=
  conclusion_iff check_331d1c6e4aec_2 e
example : tests check_331d1c6e4aec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二条（节选）　城市规划区以外的乡镇规划区以及风景区、开发区、化工区等各类园区的绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_bd3a2edd12a5_2 : Rule :=
  ⟨none, "城市规划区以外的乡镇规划区以及风景区、开发区、化工区等各类园区的绿化工作", .byReference, "本条例执行", false⟩
theorem rule_bd3a2edd12a5_2 (e : Evidence) :
    review check_bd3a2edd12a5_2 e = expected check_bd3a2edd12a5_2 ↔ applies check_bd3a2edd12a5_2 e :=
  conclusion_iff check_bd3a2edd12a5_2 e
example : tests check_bd3a2edd12a5_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第四十四条（节选）　应急水源、备用水源的设置、保护、监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_0d34ae0a35ec_44 : Rule :=
  ⟨none, "应急水源、备用水源的设置、保护、监督管理", .byReference, "本条例执行", false⟩
theorem rule_0d34ae0a35ec_44 (e : Evidence) :
    review check_0d34ae0a35ec_44 e = expected check_0d34ae0a35ec_44 ↔ applies check_0d34ae0a35ec_44 e :=
  conclusion_iff check_0d34ae0a35ec_44 e
example : tests check_0d34ae0a35ec_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
