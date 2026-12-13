import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十九条（节选）　未实行城市化管理的开发区、工业园区等区域生活垃圾分类及资源化利用工作参照本条例执行。
参照执行与事项核对
-/
def check_50c6c4896d6c_19 : Rule :=
  ⟨none, "未实行城市化管理的开发区、工业园区等区域生活垃圾分类及资源化利用工作", .byReference, "本条例执行", false⟩
theorem rule_50c6c4896d6c_19 (e : Evidence) :
    review check_50c6c4896d6c_19 e = expected check_50c6c4896d6c_19 ↔ applies check_50c6c4896d6c_19 e :=
  conclusion_iff check_50c6c4896d6c_19 e
example : tests check_50c6c4896d6c_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第二条（节选）　本条例适用于城市建成区内和其他实行城市化管理区域的城市市容和环境卫生管理工作。
直接适用与事项核对
-/
def check_833ce8ac83b0_2 : Rule :=
  ⟨none, "城市建成区内和其他实行城市化管理区域的城市市容和环境卫生管理工作", .direct, "本条例", false⟩
theorem rule_833ce8ac83b0_2 (e : Evidence) :
    review check_833ce8ac83b0_2 e = expected check_833ce8ac83b0_2 ↔ applies check_833ce8ac83b0_2 e :=
  conclusion_iff check_833ce8ac83b0_2 e
example : tests check_833ce8ac83b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第八十三条（节选）　非住宅物业管理区域和开发区、工业园区等各类经济功能区物业管理区域，参照本条例执行。
参照执行与事项核对
-/
def check_834934156f6d_83 : Rule :=
  ⟨none, "非住宅物业管理区域和开发区、工业园区等各类经济功能区物业管理区域", .byReference, "本条例执行", false⟩
theorem rule_834934156f6d_83 (e : Evidence) :
    review check_834934156f6d_83 e = expected check_834934156f6d_83 ↔ applies check_834934156f6d_83 e :=
  conclusion_iff check_834934156f6d_83 e
example : tests check_834934156f6d_83 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第三条（节选）　在本行政区域内，电动车生产、销售、登记、通行、维修及停放，适用本条例。
直接适用与事项核对
-/
def check_9eb4f95aee79_3 : Rule :=
  ⟨none, "在本行政区域内，电动车生产、销售、登记、通行、维修及停放", .direct, "本条例", false⟩
theorem rule_9eb4f95aee79_3 (e : Evidence) :
    review check_9eb4f95aee79_3 e = expected check_9eb4f95aee79_3 ↔ applies check_9eb4f95aee79_3 e :=
  conclusion_iff check_9eb4f95aee79_3 e
example : tests check_9eb4f95aee79_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
