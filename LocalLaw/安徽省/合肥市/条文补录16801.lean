import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十八条（节选）　学前教育机构中的学龄前儿童以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_44043b58d5e1_38 : Rule :=
  ⟨none, "学前教育机构中的学龄前儿童以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理", .byReference, "本条例执行", false⟩
theorem rule_44043b58d5e1_38 (e : Evidence) :
    review check_44043b58d5e1_38 e = expected check_44043b58d5e1_38 ↔ applies check_44043b58d5e1_38 e :=
  conclusion_iff check_44043b58d5e1_38 e
example : tests check_44043b58d5e1_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二条（节选）　本条例适用于本市行政区域内燃气规划与建设、燃气经营与服务、燃气使用与安全管理、燃气设施保护、燃气安全事故预防与处理及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_4025f028eb97_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划与建设、燃气经营与服务、燃气使用与安全管理、燃气设施保护、燃气安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_4025f028eb97_2 (e : Evidence) :
    review check_4025f028eb97_2 e = expected check_4025f028eb97_2 ↔ applies check_4025f028eb97_2 e :=
  conclusion_iff check_4025f028eb97_2 e
example : tests check_4025f028eb97_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二条（节选）　本条例适用于本市市、县（区）人民代表大会常务委员会（以下简称人大常委会）对预算的审查监督。
独立分句的直接适用与事项核对
-/
def check_b0a200cd1d0b_2 : Rule :=
  ⟨none, "本市市、县（区）人民代表大会常务委员会（以下简称人大常委会）对预算的审查监督", .direct, "本条例", false⟩
theorem rule_b0a200cd1d0b_2 (e : Evidence) :
    review check_b0a200cd1d0b_2 e = expected check_b0a200cd1d0b_2 ↔ applies check_b0a200cd1d0b_2 e :=
  conclusion_iff check_b0a200cd1d0b_2 e
example : tests check_b0a200cd1d0b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
