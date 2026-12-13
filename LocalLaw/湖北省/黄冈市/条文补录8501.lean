import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第四十五条（节选）　非住宅小区物业服务和管理，参照本条例执行。
参照执行与事项核对
-/
def check_f1658a0f6288_45 : Rule :=
  ⟨none, "非住宅小区物业服务和管理", .byReference, "本条例执行", false⟩
theorem rule_f1658a0f6288_45 (e : Evidence) :
    review check_f1658a0f6288_45 e = expected check_f1658a0f6288_45 ↔ applies check_f1658a0f6288_45 e :=
  conclusion_iff check_f1658a0f6288_45 e
example : tests check_f1658a0f6288_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第四十八条（节选）　龙感湖管理区、白莲河示范区参照本条例规定执行。
参照执行与事项核对
-/
def check_828faf43a59b_48 : Rule :=
  ⟨none, "龙感湖管理区、白莲河示范区", .byReference, "本条例规定执行", false⟩
theorem rule_828faf43a59b_48 (e : Evidence) :
    review check_828faf43a59b_48 e = expected check_828faf43a59b_48 ↔ applies check_828faf43a59b_48 e :=
  conclusion_iff check_828faf43a59b_48 e
example : tests check_828faf43a59b_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二条（节选）　县（市、区）人民政府划定的其他区域，可参照本条例执行。
可选参照与事项核对
-/
def check_4a8c5ce4c918_2 : Rule :=
  ⟨none, "县（市、区）人民政府划定的其他区域", .optional, "本条例执行", false⟩
theorem rule_4a8c5ce4c918_2 (e : Evidence) :
    review check_4a8c5ce4c918_2 e = expected check_4a8c5ce4c918_2 ↔ applies check_4a8c5ce4c918_2 e :=
  conclusion_iff check_4a8c5ce4c918_2 e
example : tests check_4a8c5ce4c918_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第三十五条（节选）　短期饲养从外地调入的畜禽的，参照本条例执行。
参照执行与事项核对
-/
def check_6d3924ce6023_35 : Rule :=
  ⟨none, "短期饲养从外地调入的畜禽的", .byReference, "本条例执行", false⟩
theorem rule_6d3924ce6023_35 (e : Evidence) :
    review check_6d3924ce6023_35 e = expected check_6d3924ce6023_35 ↔ applies check_6d3924ce6023_35 e :=
  conclusion_iff check_6d3924ce6023_35 e
example : tests check_6d3924ce6023_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
