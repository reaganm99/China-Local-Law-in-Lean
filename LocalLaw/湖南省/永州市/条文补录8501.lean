import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二条（节选）　本市行政区域内国土空间规划城镇开发边界以外集体土地上的房屋建设管理，适用本条例。
直接适用与事项核对
-/
def check_60a7b5b6846c_2 : Rule :=
  ⟨some "本市行政区域内", "国土空间规划城镇开发边界以外集体土地上的房屋建设管理", .direct, "本条例", false⟩
theorem rule_60a7b5b6846c_2 (e : Evidence) :
    review check_60a7b5b6846c_2 e = expected check_60a7b5b6846c_2 ↔ applies check_60a7b5b6846c_2 e :=
  conclusion_iff check_60a7b5b6846c_2 e
example : tests check_60a7b5b6846c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二十六条（节选）　在国土空间规划实施前，本行政区域内城镇规划建设用地范围以外集体土地上的房屋建设管理适用本条例规定。
直接适用与事项核对
-/
def check_60a7b5b6846c_26 : Rule :=
  ⟨none, "在国土空间规划实施前，本行政区域内城镇规划建设用地范围以外集体土地上的房屋建设管理", .direct, "本条例规定", false⟩
theorem rule_60a7b5b6846c_26 (e : Evidence) :
    review check_60a7b5b6846c_26 e = expected check_60a7b5b6846c_26 ↔ applies check_60a7b5b6846c_26 e :=
  conclusion_iff check_60a7b5b6846c_26 e
example : tests check_60a7b5b6846c_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二十八条（节选）　街道办事处管辖范围内的乡村房屋建设管理，参照本条例执行。
参照执行与事项核对
-/
def check_60a7b5b6846c_28 : Rule :=
  ⟨none, "街道办事处管辖范围内的乡村房屋建设管理", .byReference, "本条例执行", false⟩
theorem rule_60a7b5b6846c_28 (e : Evidence) :
    review check_60a7b5b6846c_28 e = expected check_60a7b5b6846c_28 ↔ applies check_60a7b5b6846c_28 e :=
  conclusion_iff check_60a7b5b6846c_28 e
example : tests check_60a7b5b6846c_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第十三条（节选）　电动摩托车、电动三轮车的消防安全管理，参照本规定执行。
参照执行与事项核对
-/
def check_eac6d953b157_13 : Rule :=
  ⟨none, "电动摩托车、电动三轮车的消防安全管理", .byReference, "本规定执行", false⟩
theorem rule_eac6d953b157_13 (e : Evidence) :
    review check_eac6d953b157_13 e = expected check_eac6d953b157_13 ↔ applies check_eac6d953b157_13 e :=
  conclusion_iff check_eac6d953b157_13 e
example : tests check_eac6d953b157_13 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
