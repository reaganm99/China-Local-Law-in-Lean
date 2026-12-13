import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二条（节选）　本条例适用于城四家子城址的保护、管理和利用等活动。
直接适用与事项核对
-/
def check_ad708deb756c_2 : Rule :=
  ⟨none, "城四家子城址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_ad708deb756c_2 (e : Evidence) :
    review check_ad708deb756c_2 e = expected check_ad708deb756c_2 ↔ applies check_ad708deb756c_2 e :=
  conclusion_iff check_ad708deb756c_2 e
example : tests check_ad708deb756c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第二条（节选）　本条例适用于白城市人民政府所在地城市建成区内城市公园的建设、保护、服务及其监督管理活动。
直接适用与事项核对
-/
def check_44e3bef40776_2 : Rule :=
  ⟨none, "白城市人民政府所在地城市建成区内城市公园的建设、保护、服务及其监督管理活动", .direct, "本条例", false⟩
theorem rule_44e3bef40776_2 (e : Evidence) :
    review check_44e3bef40776_2 e = expected check_44e3bef40776_2 ↔ applies check_44e3bef40776_2 e :=
  conclusion_iff check_44e3bef40776_2 e
example : tests check_44e3bef40776_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二条（节选）　本条例适用于白城市人民政府所在地的城市建成区和其他实行城市化管理区域的城市管理活动，具体范围由市人民政府依法划定、公布。
直接适用与事项核对
-/
def check_3bc1c66bd82d_2 : Rule :=
  ⟨none, "白城市人民政府所在地的城市建成区和其他实行城市化管理区域的城市管理活动，具体范围由市人民政府依法划定、公布", .direct, "本条例", false⟩
theorem rule_3bc1c66bd82d_2 (e : Evidence) :
    review check_3bc1c66bd82d_2 e = expected check_3bc1c66bd82d_2 ↔ applies check_3bc1c66bd82d_2 e :=
  conclusion_iff check_3bc1c66bd82d_2 e
example : tests check_3bc1c66bd82d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第四十一条（节选）　各县（市）城市管理参照本条例执行。
参照执行与事项核对
-/
def check_3bc1c66bd82d_41 : Rule :=
  ⟨none, "各县（市）城市管理", .byReference, "本条例执行", false⟩
theorem rule_3bc1c66bd82d_41 (e : Evidence) :
    review check_3bc1c66bd82d_41 e = expected check_3bc1c66bd82d_41 ↔ applies check_3bc1c66bd82d_41 e :=
  conclusion_iff check_3bc1c66bd82d_41 e
example : tests check_3bc1c66bd82d_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设、管理和保护。
直接适用与事项核对
-/
def check_4759872cec30_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设、管理和保护", .direct, "本条例", false⟩
theorem rule_4759872cec30_2 (e : Evidence) :
    review check_4759872cec30_2 e = expected check_4759872cec30_2 ↔ applies check_4759872cec30_2 e :=
  conclusion_iff check_4759872cec30_2 e
example : tests check_4759872cec30_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第二条（节选）　本条例适用于白城市城市建成区以及由市、县（市、区）人民政府确定的实行城市化管理的区域。
直接适用与事项核对
-/
def check_6a85c3729ed7_2 : Rule :=
  ⟨none, "白城市城市建成区以及由市、县（市、区）人民政府确定的实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_6a85c3729ed7_2 (e : Evidence) :
    review check_6a85c3729ed7_2 e = expected check_6a85c3729ed7_2 ↔ applies check_6a85c3729ed7_2 e :=
  conclusion_iff check_6a85c3729ed7_2 e
example : tests check_6a85c3729ed7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十七条（节选）　农村区域门前责任区管理可以参照本条例执行。
可选参照与事项核对
-/
def check_6a85c3729ed7_17 : Rule :=
  ⟨none, "农村区域门前责任区管理", .optional, "本条例执行", false⟩
theorem rule_6a85c3729ed7_17 (e : Evidence) :
    review check_6a85c3729ed7_17 e = expected check_6a85c3729ed7_17 ↔ applies check_6a85c3729ed7_17 e :=
  conclusion_iff check_6a85c3729ed7_17 e
example : tests check_6a85c3729ed7_17 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
