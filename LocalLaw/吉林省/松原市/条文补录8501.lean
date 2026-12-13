import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第五十五条（节选）　扶余市、前郭县、长岭县、乾安县城市供热管理，可参照本条例执行。
可选参照与事项核对
-/
def check_940757cafb8c_55 : Rule :=
  ⟨none, "扶余市、前郭县、长岭县、乾安县城市供热管理", .optional, "本条例执行", false⟩
theorem rule_940757cafb8c_55 (e : Evidence) :
    review check_940757cafb8c_55 e = expected check_940757cafb8c_55 ↔ applies check_940757cafb8c_55 e :=
  conclusion_iff check_940757cafb8c_55 e
example : tests check_940757cafb8c_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第三十三条（节选）　各县（市）、开发区（园区）城市建成区范围内公园和广场的管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_eabaa9c45c24_33 : Rule :=
  ⟨none, "各县（市）、开发区（园区）城市建成区范围内公园和广场的管理", .optional, "本条例执行", false⟩
theorem rule_eabaa9c45c24_33 (e : Evidence) :
    review check_eabaa9c45c24_33 e = expected check_eabaa9c45c24_33 ↔ applies check_eabaa9c45c24_33 e :=
  conclusion_iff check_eabaa9c45c24_33 e
example : tests check_eabaa9c45c24_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二条（节选）　本条例适用于本市城市建成区、市、县（市、区）人民政府所在地以及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_aa906319a45d_2 : Rule :=
  ⟨none, "本市城市建成区、市、县（市、区）人民政府所在地以及其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_aa906319a45d_2 (e : Evidence) :
    review check_aa906319a45d_2 e = expected check_aa906319a45d_2 ↔ applies check_aa906319a45d_2 e :=
  conclusion_iff check_aa906319a45d_2 e
example : tests check_aa906319a45d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第二十九条（节选）　本市城市建成区外的建筑垃圾管理可以参照本条例执行。
可选参照与事项核对
-/
def check_3ab3ac688d78_29 : Rule :=
  ⟨none, "本市城市建成区外的建筑垃圾管理", .optional, "本条例执行", false⟩
theorem rule_3ab3ac688d78_29 (e : Evidence) :
    review check_3ab3ac688d78_29 e = expected check_3ab3ac688d78_29 ↔ applies check_3ab3ac688d78_29 e :=
  conclusion_iff check_3ab3ac688d78_29 e
example : tests check_3ab3ac688d78_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第二条（节选）　本条例适用于市、县（市）城市规划区内的城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_30543a89d603_2 : Rule :=
  ⟨none, "市、县（市）城市规划区内的城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_30543a89d603_2 (e : Evidence) :
    review check_30543a89d603_2 e = expected check_30543a89d603_2 ↔ applies check_30543a89d603_2 e :=
  conclusion_iff check_30543a89d603_2 e
example : tests check_30543a89d603_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二条（节选）　本条例适用于松原市行政区域内海绵城市规划、设计、建设、运营维护及管理活动。
直接适用与事项核对
-/
def check_cf90b48eede3_2 : Rule :=
  ⟨none, "松原市行政区域内海绵城市规划、设计、建设、运营维护及管理活动", .direct, "本条例", false⟩
theorem rule_cf90b48eede3_2 (e : Evidence) :
    review check_cf90b48eede3_2 e = expected check_cf90b48eede3_2 ↔ applies check_cf90b48eede3_2 e :=
  conclusion_iff check_cf90b48eede3_2 e
example : tests check_cf90b48eede3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第二条（节选）　对本行政区域内网络信息内容生产者和网络信息内容服务使用者开展的网络文明建设活动，适用本条例。
直接适用与事项核对
-/
def check_9cefe34b2d1a_2 : Rule :=
  ⟨none, "对本行政区域内网络信息内容生产者和网络信息内容服务使用者开展的网络文明建设活动", .direct, "本条例", false⟩
theorem rule_9cefe34b2d1a_2 (e : Evidence) :
    review check_9cefe34b2d1a_2 e = expected check_9cefe34b2d1a_2 ↔ applies check_9cefe34b2d1a_2 e :=
  conclusion_iff check_9cefe34b2d1a_2 e
example : tests check_9cefe34b2d1a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
