import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二条（节选）　本条例适用于本市行政区域内城市和镇的建成区以及建成区以外的开发区、工矿区、旅游景区等实行城镇化管理的区域。
直接适用与事项核对
-/
def check_58291c31fa99_2 : Rule :=
  ⟨some "本市行政区域内", "城市和镇的建成区以及建成区以外的开发区、工矿区、旅游景区等实行城镇化管理的区域", .direct, "本条例", false⟩
theorem rule_58291c31fa99_2 (e : Evidence) :
    review check_58291c31fa99_2 e = expected check_58291c31fa99_2 ↔ applies check_58291c31fa99_2 e :=
  conclusion_iff check_58291c31fa99_2 e
example : tests check_58291c31fa99_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第四十条（节选）　乡人民政府所在地的环境卫生管理工作参照本条例执行。
参照执行与事项核对
-/
def check_58291c31fa99_40 : Rule :=
  ⟨none, "乡人民政府所在地的环境卫生管理工作", .byReference, "本条例执行", false⟩
theorem rule_58291c31fa99_40 (e : Evidence) :
    review check_58291c31fa99_40 e = expected check_58291c31fa99_40 ↔ applies check_58291c31fa99_40 e :=
  conclusion_iff check_58291c31fa99_40 e
example : tests check_58291c31fa99_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第二条（节选）　本条例适用于红碱淖保护区的规划、保护、建设、管理、利用等活动。
直接适用与事项核对
-/
def check_78dccac06942_2 : Rule :=
  ⟨none, "红碱淖保护区的规划、保护、建设、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_78dccac06942_2 (e : Evidence) :
    review check_78dccac06942_2 e = expected check_78dccac06942_2 ↔ applies check_78dccac06942_2 e :=
  conclusion_iff check_78dccac06942_2 e
example : tests check_78dccac06942_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二条（节选）　本条例适用于统万城遗址的考古发掘、文物保护、科学研究、展示利用、生产建设及其监督管理等活动。
直接适用与事项核对
-/
def check_e57a31b82af3_2 : Rule :=
  ⟨none, "统万城遗址的考古发掘、文物保护、科学研究、展示利用、生产建设及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_e57a31b82af3_2 (e : Evidence) :
    review check_e57a31b82af3_2 e = expected check_e57a31b82af3_2 ↔ applies check_e57a31b82af3_2 e :=
  conclusion_iff check_e57a31b82af3_2 e
example : tests check_e57a31b82af3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
