import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二条（节选）　自然保护区内的保护、建设、管理、利用及其他相关活动，适用本条例。
直接适用与事项核对
-/
def check_b63c04058019_2 : Rule :=
  ⟨none, "自然保护区内的保护、建设、管理、利用及其他相关活动", .direct, "本条例", false⟩
theorem rule_b63c04058019_2 (e : Evidence) :
    review check_b63c04058019_2 e = expected check_b63c04058019_2 ↔ applies check_b63c04058019_2 e :=
  conclusion_iff check_b63c04058019_2 e
example : tests check_b63c04058019_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二条（节选）　本条例适用于攀枝花市城市建成区以及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_f6dbdcda5567_2 : Rule :=
  ⟨none, "攀枝花市城市建成区以及其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_f6dbdcda5567_2 (e : Evidence) :
    review check_f6dbdcda5567_2 e = expected check_f6dbdcda5567_2 ↔ applies check_f6dbdcda5567_2 e :=
  conclusion_iff check_f6dbdcda5567_2 e
example : tests check_f6dbdcda5567_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第二条（节选）　本条例适用于攀枝花市市和县城市规划区内城市绿化的规划、建设、管理和保护。
直接适用与事项核对
-/
def check_7d6264079e64_2 : Rule :=
  ⟨none, "攀枝花市市和县城市规划区内城市绿化的规划、建设、管理和保护", .direct, "本条例", false⟩
theorem rule_7d6264079e64_2 (e : Evidence) :
    review check_7d6264079e64_2 e = expected check_7d6264079e64_2 ↔ applies check_7d6264079e64_2 e :=
  conclusion_iff check_7d6264079e64_2 e
example : tests check_7d6264079e64_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二条（节选）　攀枝花市行政区域内的文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_541bb13ef9fa_2 : Rule :=
  ⟨none, "攀枝花市行政区域内的文明行为促进工作", .direct, "本条例", false⟩
theorem rule_541bb13ef9fa_2 (e : Evidence) :
    review check_541bb13ef9fa_2 e = expected check_541bb13ef9fa_2 ↔ applies check_541bb13ef9fa_2 e :=
  conclusion_iff check_541bb13ef9fa_2 e
example : tests check_541bb13ef9fa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第二条（节选）　观音岩引水工程的建设、管理、利用、保护等适用本规定。
直接适用与事项核对
-/
def check_db7acd05272a_2 : Rule :=
  ⟨none, "观音岩引水工程的建设、管理、利用、保护等", .direct, "本规定", false⟩
theorem rule_db7acd05272a_2 (e : Evidence) :
    review check_db7acd05272a_2 e = expected check_db7acd05272a_2 ↔ applies check_db7acd05272a_2 e :=
  conclusion_iff check_db7acd05272a_2 e
example : tests check_db7acd05272a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第二十八条（节选）　本市行政区域范围内，其他水利管道工程的管理和保护，可参照本规定执行。
可选参照与事项核对
-/
def check_db7acd05272a_28 : Rule :=
  ⟨some "本市行政区域范围内", "，其他水利管道工程的管理和保护", .optional, "本规定执行", false⟩
theorem rule_db7acd05272a_28 (e : Evidence) :
    review check_db7acd05272a_28 e = expected check_db7acd05272a_28 ↔ applies check_db7acd05272a_28 e :=
  conclusion_iff check_db7acd05272a_28 e
example : tests check_db7acd05272a_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
