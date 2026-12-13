import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第三十一条（节选）　学前教育机构幼儿集中就餐饮食健康管理参照本条例执行。
参照执行与事项核对
-/
def check_04e56690c44c_31 : Rule :=
  ⟨none, "学前教育机构幼儿集中就餐饮食健康管理", .byReference, "本条例执行", false⟩
theorem rule_04e56690c44c_31 (e : Evidence) :
    review check_04e56690c44c_31 e = expected check_04e56690c44c_31 ↔ applies check_04e56690c44c_31 e :=
  conclusion_iff check_04e56690c44c_31 e
example : tests check_04e56690c44c_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第二条（节选）　市、县（市）城镇开发边界内停车场的规划、建设、使用和管理适用本条例。
直接适用与事项核对
-/
def check_7656ce213235_2 : Rule :=
  ⟨none, "市、县（市）城镇开发边界内停车场的规划、建设、使用和管理", .direct, "本条例", false⟩
theorem rule_7656ce213235_2 (e : Evidence) :
    review check_7656ce213235_2 e = expected check_7656ce213235_2 ↔ applies check_7656ce213235_2 e :=
  conclusion_iff check_7656ce213235_2 e
example : tests check_7656ce213235_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_de3dc0281809_79 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_de3dc0281809_79 (e : Evidence) :
    review check_de3dc0281809_79 e = expected check_de3dc0281809_79 ↔ applies check_de3dc0281809_79 e :=
  conclusion_iff check_de3dc0281809_79 e
example : tests check_de3dc0281809_79 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三条（节选）　本市城区道路的规划、建设、管理、养护和维修适用本条例。
直接适用与事项核对
-/
def check_ab4a4b09ee0a_3 : Rule :=
  ⟨none, "本市城区道路的规划、建设、管理、养护和维修", .direct, "本条例", false⟩
theorem rule_ab4a4b09ee0a_3 (e : Evidence) :
    review check_ab4a4b09ee0a_3 e = expected check_ab4a4b09ee0a_3 ↔ applies check_ab4a4b09ee0a_3 e :=
  conclusion_iff check_ab4a4b09ee0a_3 e
example : tests check_ab4a4b09ee0a_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二条（节选）　本条例适用于市、县（市、区）城市规划区内城市绿地的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_2047fc9d98bc_2 : Rule :=
  ⟨none, "市、县（市、区）城市规划区内城市绿地的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_2047fc9d98bc_2 (e : Evidence) :
    review check_2047fc9d98bc_2 e = expected check_2047fc9d98bc_2 ↔ applies check_2047fc9d98bc_2 e :=
  conclusion_iff check_2047fc9d98bc_2 e
example : tests check_2047fc9d98bc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第三十三条（节选）　建制镇绿地管理参照本条例执行。
参照执行与事项核对
-/
def check_2047fc9d98bc_33 : Rule :=
  ⟨none, "建制镇绿地管理", .byReference, "本条例执行", false⟩
theorem rule_2047fc9d98bc_33 (e : Evidence) :
    review check_2047fc9d98bc_33 e = expected check_2047fc9d98bc_33 ↔ applies check_2047fc9d98bc_33 e :=
  conclusion_iff check_2047fc9d98bc_33 e
example : tests check_2047fc9d98bc_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第二条（节选）　本市管辖海域内海洋牧场的规划建设、开发利用、生态保护和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_32e6baa2528e_2 : Rule :=
  ⟨none, "本市管辖海域内海洋牧场的规划建设、开发利用、生态保护和监督管理等活动", .direct, "本条例", false⟩
theorem rule_32e6baa2528e_2 (e : Evidence) :
    review check_32e6baa2528e_2 e = expected check_32e6baa2528e_2 ↔ applies check_32e6baa2528e_2 e :=
  conclusion_iff check_32e6baa2528e_2 e
example : tests check_32e6baa2528e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭自用电梯不适用本条例。
排除适用与事项核对
-/
def check_292afea25931_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭自用电梯", .exclude, "本条例", false⟩
theorem rule_292afea25931_2 (e : Evidence) :
    review check_292afea25931_2 e = expected check_292afea25931_2 ↔ applies check_292afea25931_2 e :=
  conclusion_iff check_292afea25931_2 e
example : tests check_292afea25931_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第三十五条（节选）　国务院批准的特种设备目录中其他电梯的安全监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_292afea25931_35 : Rule :=
  ⟨none, "国务院批准的特种设备目录中其他电梯的安全监督管理", .byReference, "本条例执行", false⟩
theorem rule_292afea25931_35 (e : Evidence) :
    review check_292afea25931_35 e = expected check_292afea25931_35 ↔ applies check_292afea25931_35 e :=
  conclusion_iff check_292afea25931_35 e
example : tests check_292afea25931_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
