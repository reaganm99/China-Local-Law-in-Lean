import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第二条（节选）　本市行政区域内城市建成区以外的乡镇和村寨的乡村环境卫生管理及有关活动，适用本条例。
直接适用与事项核对
-/
def check_a2992bc77491_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以外的乡镇和村寨的乡村环境卫生管理及有关活动", .direct, "本条例", false⟩
theorem rule_a2992bc77491_2 (e : Evidence) :
    review check_a2992bc77491_2 e = expected check_a2992bc77491_2 ↔ applies check_a2992bc77491_2 e :=
  conclusion_iff check_a2992bc77491_2 e
example : tests check_a2992bc77491_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第二条（节选）　本市城市建成区和实行城市化管理区域内政府投资建设的城市公园和广场的规划、建设与管理等活动，适用本条例。
直接适用与事项核对
-/
def check_04dc8b47d38f_2 : Rule :=
  ⟨none, "本市城市建成区和实行城市化管理区域内政府投资建设的城市公园和广场的规划、建设与管理等活动", .direct, "本条例", false⟩
theorem rule_04dc8b47d38f_2 (e : Evidence) :
    review check_04dc8b47d38f_2 e = expected check_04dc8b47d38f_2 ↔ applies check_04dc8b47d38f_2 e :=
  conclusion_iff check_04dc8b47d38f_2 e
example : tests check_04dc8b47d38f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
