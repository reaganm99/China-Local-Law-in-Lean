import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二条（节选）　本条例适用于本市城市规划区内地下管线的规划、建设、运行保障和档案信息管理等活动。
直接适用与事项核对
-/
def check_73108cbece54_2 : Rule :=
  ⟨some "本市城市规划区内", "地下管线的规划、建设、运行保障和档案信息管理等活动", .direct, "本条例", false⟩
theorem rule_73108cbece54_2 (e : Evidence) :
    review check_73108cbece54_2 e = expected check_73108cbece54_2 ↔ applies check_73108cbece54_2 e :=
  conclusion_iff check_73108cbece54_2 e
example : tests check_73108cbece54_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第二条（节选）　本市国土空间规划确定的城镇开发边界范围内的排水规划、建设、管理、设施运行维护与保护以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_4b3429cc2146_2 : Rule :=
  ⟨none, "本市国土空间规划确定的城镇开发边界范围内的排水规划、建设、管理、设施运行维护与保护以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_4b3429cc2146_2 (e : Evidence) :
    review check_4b3429cc2146_2 e = expected check_4b3429cc2146_2 ↔ applies check_4b3429cc2146_2 e :=
  conclusion_iff check_4b3429cc2146_2 e
example : tests check_4b3429cc2146_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第二十三条（节选）　国（境）外人员在本市献血的,参照本规定执行。
参照执行与事项核对
-/
def check_64e46ae96f62_23 : Rule :=
  ⟨none, "国（境）外人员在本市献血的,", .byReference, "本规定执行", false⟩
theorem rule_64e46ae96f62_23 (e : Evidence) :
    review check_64e46ae96f62_23 e = expected check_64e46ae96f62_23 ↔ applies check_64e46ae96f62_23 e :=
  conclusion_iff check_64e46ae96f62_23 e
example : tests check_64e46ae96f62_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二条（节选）　本市行政区域以及管辖海域内的气象灾害防御活动，适用本条例。
直接适用与事项核对
-/
def check_b8060134f688_2 : Rule :=
  ⟨none, "本市行政区域以及管辖海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_b8060134f688_2 (e : Evidence) :
    review check_b8060134f688_2 e = expected check_b8060134f688_2 ↔ applies check_b8060134f688_2 e :=
  conclusion_iff check_b8060134f688_2 e
example : tests check_b8060134f688_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二条（节选）　本市海洋经济发展以及相关服务保障等活动，适用本条例。
直接适用与事项核对
-/
def check_911482436ee2_2 : Rule :=
  ⟨none, "本市海洋经济发展以及相关服务保障等活动", .direct, "本条例", false⟩
theorem rule_911482436ee2_2 (e : Evidence) :
    review check_911482436ee2_2 e = expected check_911482436ee2_2 ↔ applies check_911482436ee2_2 e :=
  conclusion_iff check_911482436ee2_2 e
example : tests check_911482436ee2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二条（节选）　本市行政区域内燃气规划、建设、经营与服务、使用、设施保护、安全管理以及应急处置等相关活动，适用本条例。
直接适用与事项核对
-/
def check_802428894222_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划、建设、经营与服务、使用、设施保护、安全管理以及应急处置等相关活动", .direct, "本条例", false⟩
theorem rule_802428894222_2 (e : Evidence) :
    review check_802428894222_2 e = expected check_802428894222_2 ↔ applies check_802428894222_2 e :=
  conclusion_iff check_802428894222_2 e
example : tests check_802428894222_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第三十条（节选）　农村地区个人自宰自食畜禽的，不适用本条例。
排除适用与事项核对
-/
def check_9e90c60df0fb_30 : Rule :=
  ⟨none, "农村地区个人自宰自食畜禽的", .exclude, "本条例", false⟩
theorem rule_9e90c60df0fb_30 (e : Evidence) :
    review check_9e90c60df0fb_30 e = expected check_9e90c60df0fb_30 ↔ applies check_9e90c60df0fb_30 e :=
  conclusion_iff check_9e90c60df0fb_30 e
example : tests check_9e90c60df0fb_30 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二条（节选）　本条例适用于胶州湾保护范围和入胶州湾河流及其两侧控制区域。
直接适用与事项核对
-/
def check_d42550b1628a_2 : Rule :=
  ⟨none, "胶州湾保护范围和入胶州湾河流及其两侧控制区域", .direct, "本条例", false⟩
theorem rule_d42550b1628a_2 (e : Evidence) :
    review check_d42550b1628a_2 e = expected check_d42550b1628a_2 ↔ applies check_d42550b1628a_2 e :=
  conclusion_iff check_d42550b1628a_2 e
example : tests check_d42550b1628a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第三条（节选）　具有本市常住户口的公民见义勇为的，适用本条例。
直接适用与事项核对
-/
def check_e96743a807c9_3 : Rule :=
  ⟨none, "具有本市常住户口的公民见义勇为的", .direct, "本条例", false⟩
theorem rule_e96743a807c9_3 (e : Evidence) :
    review check_e96743a807c9_3 e = expected check_e96743a807c9_3 ↔ applies check_e96743a807c9_3 e :=
  conclusion_iff check_e96743a807c9_3 e
example : tests check_e96743a807c9_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二条（节选）　本市城市、镇规划区以及村庄规划区内违法建设的防控和查处等治理活动适用本条例。
直接适用与事项核对
-/
def check_c24146af72c0_2 : Rule :=
  ⟨none, "本市城市、镇规划区以及村庄规划区内违法建设的防控和查处等治理活动", .direct, "本条例", false⟩
theorem rule_c24146af72c0_2 (e : Evidence) :
    review check_c24146af72c0_2 e = expected check_c24146af72c0_2 ↔ applies check_c24146af72c0_2 e :=
  conclusion_iff check_c24146af72c0_2 e
example : tests check_c24146af72c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二条（节选）　市人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动，适用本条例。
直接适用与事项核对
-/
def check_b6efe121ab1a_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动", .direct, "本条例", false⟩
theorem rule_b6efe121ab1a_2 (e : Evidence) :
    review check_b6efe121ab1a_2 e = expected check_b6efe121ab1a_2 ↔ applies check_b6efe121ab1a_2 e :=
  conclusion_iff check_b6efe121ab1a_2 e
example : tests check_b6efe121ab1a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第五十一条（节选）　区（市）预算审查监督工作可以参照本条例执行。
可选参照与事项核对
-/
def check_b6efe121ab1a_51 : Rule :=
  ⟨none, "区（市）预算审查监督工作", .optional, "本条例执行", false⟩
theorem rule_b6efe121ab1a_51 (e : Evidence) :
    review check_b6efe121ab1a_51 e = expected check_b6efe121ab1a_51 ↔ applies check_b6efe121ab1a_51 e :=
  conclusion_iff check_b6efe121ab1a_51 e
example : tests check_b6efe121ab1a_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十五条（节选）　市、区（市）人民政府确定的有关经济功能区管理机构的预算绩效管理工作适用本条例。
直接适用与事项核对
-/
def check_a4cb8e30f921_35 : Rule :=
  ⟨none, "市、区（市）人民政府确定的有关经济功能区管理机构的预算绩效管理工作", .direct, "本条例", false⟩
theorem rule_a4cb8e30f921_35 (e : Evidence) :
    review check_a4cb8e30f921_35 e = expected check_a4cb8e30f921_35 ↔ applies check_a4cb8e30f921_35 e :=
  conclusion_iff check_a4cb8e30f921_35 e
example : tests check_a4cb8e30f921_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
