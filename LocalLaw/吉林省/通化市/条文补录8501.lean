import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二条（节选）　本条例适用于本行政区域内，人参品质提升与道地性保护、品牌培育与保护、传承与发展、监督与管理等活动。
直接适用与事项核对
-/
def check_85df2b7f3237_2 : Rule :=
  ⟨none, "本行政区域内，人参品质提升与道地性保护、品牌培育与保护、传承与发展、监督与管理等活动", .direct, "本条例", false⟩
theorem rule_85df2b7f3237_2 (e : Evidence) :
    review check_85df2b7f3237_2 e = expected check_85df2b7f3237_2 ↔ applies check_85df2b7f3237_2 e :=
  conclusion_iff check_85df2b7f3237_2 e
example : tests check_85df2b7f3237_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二条（节选）　本市人才培养开发、引进流动、评价激励和服务保障等工作，适用本条例。
直接适用与事项核对
-/
def check_34d62b761880_2 : Rule :=
  ⟨none, "本市人才培养开发、引进流动、评价激励和服务保障等工作", .direct, "本条例", false⟩
theorem rule_34d62b761880_2 (e : Evidence) :
    review check_34d62b761880_2 e = expected check_34d62b761880_2 ↔ applies check_34d62b761880_2 e :=
  conclusion_iff check_34d62b761880_2 e
example : tests check_34d62b761880_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二条（节选）　本条例适用于与哈泥河饮用水水源保护有关的活动。
直接适用与事项核对
-/
def check_b376b9c9558a_2 : Rule :=
  ⟨none, "与哈泥河饮用水水源保护有关的活动", .direct, "本条例", false⟩
theorem rule_b376b9c9558a_2 (e : Evidence) :
    review check_b376b9c9558a_2 e = expected check_b376b9c9558a_2 ↔ applies check_b376b9c9558a_2 e :=
  conclusion_iff check_b376b9c9558a_2 e
example : tests check_b376b9c9558a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二条（节选）　本条例适用于东昌区、二道江区范围内国有土地上房屋征收与补偿活动。
直接适用与事项核对
-/
def check_bd5c2bb2fe08_2 : Rule :=
  ⟨none, "东昌区、二道江区范围内国有土地上房屋征收与补偿活动", .direct, "本条例", false⟩
theorem rule_bd5c2bb2fe08_2 (e : Evidence) :
    review check_bd5c2bb2fe08_2 e = expected check_bd5c2bb2fe08_2 ↔ applies check_bd5c2bb2fe08_2 e :=
  conclusion_iff check_bd5c2bb2fe08_2 e
example : tests check_bd5c2bb2fe08_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第五十一条（节选）　各县（市）可以参照本条例执行。
可选参照与事项核对
-/
def check_46eb281add11_51 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例执行", false⟩
theorem rule_46eb281add11_51 (e : Evidence) :
    review check_46eb281add11_51 e = expected check_46eb281add11_51 ↔ applies check_46eb281add11_51 e :=
  conclusion_iff check_46eb281add11_51 e
example : tests check_46eb281add11_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第二条（节选）　本市区域内的祭祀活动，适用本条例。
直接适用与事项核对
-/
def check_be7af8d17656_2 : Rule :=
  ⟨some "本市区域内", "的祭祀活动", .direct, "本条例", false⟩
theorem rule_be7af8d17656_2 (e : Evidence) :
    review check_be7af8d17656_2 e = expected check_be7af8d17656_2 ↔ applies check_be7af8d17656_2 e :=
  conclusion_iff check_be7af8d17656_2 e
example : tests check_be7af8d17656_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四十四条（节选）　乡镇社区治理工作可以参照本条例执行。
可选参照与事项核对
-/
def check_4c18786bd49a_44 : Rule :=
  ⟨none, "乡镇社区治理工作", .optional, "本条例执行", false⟩
theorem rule_4c18786bd49a_44 (e : Evidence) :
    review check_4c18786bd49a_44 e = expected check_4c18786bd49a_44 ↔ applies check_4c18786bd49a_44 e :=
  conclusion_iff check_4c18786bd49a_44 e
example : tests check_4c18786bd49a_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
