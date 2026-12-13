import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十五条（节选）　开发区（园区）人大代表联络站的相关工作，以及街道居民议事组织成员参加人大代表联络站活动，参照本条例执行。
参照执行与事项核对
-/
def check_599152f2ac93_25 : Rule :=
  ⟨none, "开发区（园区）人大代表联络站的相关工作，以及街道居民议事组织成员参加人大代表联络站活动", .byReference, "本条例执行", false⟩
theorem rule_599152f2ac93_25 (e : Evidence) :
    review check_599152f2ac93_25 e = expected check_599152f2ac93_25 ↔ applies check_599152f2ac93_25 e :=
  conclusion_iff check_599152f2ac93_25 e
example : tests check_599152f2ac93_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二条（节选）　信安湖水域及其沿岸每侧十五米范围内的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_13b9d075f0b8_2 : Rule :=
  ⟨none, "信安湖水域及其沿岸每侧十五米范围内的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_13b9d075f0b8_2 (e : Evidence) :
    review check_13b9d075f0b8_2 e = expected check_13b9d075f0b8_2 ↔ applies check_13b9d075f0b8_2 e :=
  conclusion_iff check_13b9d075f0b8_2 e
example : tests check_13b9d075f0b8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二条（节选）　本市行政区域内国土空间规划确定的城镇开发边界以外农民集体所有土地上农村住房建设管理活动，适用本条例。
直接适用与事项核对
-/
def check_b7005fb61a04_2 : Rule :=
  ⟨some "本市行政区域内", "国土空间规划确定的城镇开发边界以外农民集体所有土地上农村住房建设管理活动", .direct, "本条例", false⟩
theorem rule_b7005fb61a04_2 (e : Evidence) :
    review check_b7005fb61a04_2 e = expected check_b7005fb61a04_2 ↔ applies check_b7005fb61a04_2 e :=
  conclusion_iff check_b7005fb61a04_2 e
example : tests check_b7005fb61a04_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第二条（节选）　本市市区电动自行车生产、销售、登记、通行、停放等活动，适用本规定。
直接适用与事项核对
-/
def check_1fa2ea23285b_2 : Rule :=
  ⟨none, "本市市区电动自行车生产、销售、登记、通行、停放等活动", .direct, "本规定", false⟩
theorem rule_1fa2ea23285b_2 (e : Evidence) :
    review check_1fa2ea23285b_2 e = expected check_1fa2ea23285b_2 ↔ applies check_1fa2ea23285b_2 e :=
  conclusion_iff check_1fa2ea23285b_2 e
example : tests check_1fa2ea23285b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三十五条（节选）　本市所辖各县（市）电动自行车管理工作适用本规定。
直接适用与事项核对
-/
def check_1fa2ea23285b_35 : Rule :=
  ⟨none, "本市所辖各县（市）电动自行车管理工作", .direct, "本规定", false⟩
theorem rule_1fa2ea23285b_35 (e : Evidence) :
    review check_1fa2ea23285b_35 e = expected check_1fa2ea23285b_35 ↔ applies check_1fa2ea23285b_35 e :=
  conclusion_iff check_1fa2ea23285b_35 e
example : tests check_1fa2ea23285b_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
