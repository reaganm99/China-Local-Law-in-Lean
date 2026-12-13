import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第四十一条（节选）　国家、省未有规定的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_abd2098a1b60_41 : Rule :=
  ⟨none, "国家、省未有规定的", .byReference, "本条例有关规定执行", true⟩
theorem rule_abd2098a1b60_41 (e : Evidence) :
    review check_abd2098a1b60_41 e = expected check_abd2098a1b60_41 ↔ applies check_abd2098a1b60_41 e :=
  conclusion_iff check_abd2098a1b60_41 e
example : tests check_abd2098a1b60_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二条（节选）　本条例适用于本市市、县（市）城市规划区内地下水保护、开发、节约、利用和管理活动。
直接适用与事项核对
-/
def check_399ec06182be_2 : Rule :=
  ⟨none, "本市市、县（市）城市规划区内地下水保护、开发、节约、利用和管理活动", .direct, "本条例", false⟩
theorem rule_399ec06182be_2 (e : Evidence) :
    review check_399ec06182be_2 e = expected check_399ec06182be_2 ↔ applies check_399ec06182be_2 e :=
  conclusion_iff check_399ec06182be_2 e
example : tests check_399ec06182be_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第四十条（节选）　城市规划区外深层地下水的保护、开发、节约、利用和管理，参照本条例执行。
参照执行与事项核对
-/
def check_399ec06182be_40 : Rule :=
  ⟨none, "城市规划区外深层地下水的保护、开发、节约、利用和管理", .byReference, "本条例执行", false⟩
theorem rule_399ec06182be_40 (e : Evidence) :
    review check_399ec06182be_40 e = expected check_399ec06182be_40 ↔ applies check_399ec06182be_40 e :=
  conclusion_iff check_399ec06182be_40 e
example : tests check_399ec06182be_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二条（节选）　本条例适用于本市市区建成区、县（市）人民政府所在地镇（街道）建成区、乡镇人民政府所在地建成区以及其他实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_9747cfaed074_2 : Rule :=
  ⟨none, "本市市区建成区、县（市）人民政府所在地镇（街道）建成区、乡镇人民政府所在地建成区以及其他实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_9747cfaed074_2 (e : Evidence) :
    review check_9747cfaed074_2 e = expected check_9747cfaed074_2 ↔ applies check_9747cfaed074_2 e :=
  conclusion_iff check_9747cfaed074_2 e
example : tests check_9747cfaed074_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二条（节选）　本条例适用于本市行政区域城市规划区内和县人民政府所在地镇规划区内排水与污水处理的规划、管理，排水与污水处理设施的建设、运行和维护，以及内涝防治。
直接适用与事项核对
-/
def check_7cad9ed62e72_2 : Rule :=
  ⟨none, "本市行政区域城市规划区内和县人民政府所在地镇规划区内排水与污水处理的规划、管理，排水与污水处理设施的建设、运行和维护，以及内涝防治", .direct, "本条例", false⟩
theorem rule_7cad9ed62e72_2 (e : Evidence) :
    review check_7cad9ed62e72_2 e = expected check_7cad9ed62e72_2 ↔ applies check_7cad9ed62e72_2 e :=
  conclusion_iff check_7cad9ed62e72_2 e
example : tests check_7cad9ed62e72_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第三十九条（节选）　本市行政区域城市规划区和县人民政府所在地镇规划区以外排水与污水处理设施的建设、运行和维护，以及内涝防治，参照本条例执行。
参照执行与事项核对
-/
def check_7cad9ed62e72_39 : Rule :=
  ⟨none, "本市行政区域城市规划区和县人民政府所在地镇规划区以外排水与污水处理设施的建设、运行和维护，以及内涝防治", .byReference, "本条例执行", false⟩
theorem rule_7cad9ed62e72_39 (e : Evidence) :
    review check_7cad9ed62e72_39 e = expected check_7cad9ed62e72_39 ↔ applies check_7cad9ed62e72_39 e :=
  conclusion_iff check_7cad9ed62e72_39 e
example : tests check_7cad9ed62e72_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十九条（节选）　农村的燃气管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_20b1da958355_49 : Rule :=
  ⟨none, "农村的燃气管理", .byReference, "本条例的规定执行", false⟩
theorem rule_20b1da958355_49 (e : Evidence) :
    review check_20b1da958355_49 e = expected check_20b1da958355_49 ↔ applies check_20b1da958355_49 e :=
  conclusion_iff check_20b1da958355_49 e
example : tests check_20b1da958355_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
