import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二条（节选）　本市行政区域内实行城市化管理区域的公共停车场规划、建设、使用和管理活动，适用本规定。
独立分句的直接适用与事项核对
-/
def check_86ce3c6480e9_2 : Rule :=
  ⟨some "本市行政区域内", "实行城市化管理区域的公共停车场规划、建设、使用和管理活动", .direct, "本规定", false⟩
theorem rule_86ce3c6480e9_2 (e : Evidence) :
    review check_86ce3c6480e9_2 e = expected check_86ce3c6480e9_2 ↔ applies check_86ce3c6480e9_2 e :=
  conclusion_iff check_86ce3c6480e9_2 e
example : tests check_86ce3c6480e9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二条（节选）　本条例适用于本市行政区域内排水与污水处理及其相关监督管理工作。
独立分句的直接适用与事项核对
-/
def check_f9432a4443f3_2 : Rule :=
  ⟨some "本市行政区域内", "排水与污水处理及其相关监督管理工作", .direct, "本条例", false⟩
theorem rule_f9432a4443f3_2 (e : Evidence) :
    review check_f9432a4443f3_2 e = expected check_f9432a4443f3_2 ↔ applies check_f9432a4443f3_2 e :=
  conclusion_iff check_f9432a4443f3_2 e
example : tests check_f9432a4443f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
