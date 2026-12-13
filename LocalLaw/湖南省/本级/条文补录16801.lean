import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二条（节选）　在本省行政区域内依法开展企业工资集体协商，适用本条例。
独立分句的直接适用与事项核对
-/
def check_89b834292f78_2 : Rule :=
  ⟨some "在本省行政区域内", "依法开展企业工资集体协商", .direct, "本条例", false⟩
theorem rule_89b834292f78_2 (e : Evidence) :
    review check_89b834292f78_2 e = expected check_89b834292f78_2 ↔ applies check_89b834292f78_2 e :=
  conclusion_iff check_89b834292f78_2 e
example : tests check_89b834292f78_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二条（节选）　在本省行政区域内从事与地质环境有关的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d18d4c4b1a83_2 : Rule :=
  ⟨some "在本省行政区域内", "从事与地质环境有关的活动", .direct, "本条例", false⟩
theorem rule_d18d4c4b1a83_2 (e : Evidence) :
    review check_d18d4c4b1a83_2 e = expected check_d18d4c4b1a83_2 ↔ applies check_d18d4c4b1a83_2 e :=
  conclusion_iff check_d18d4c4b1a83_2 e
example : tests check_d18d4c4b1a83_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十八条（节选）　非学历教育培训机构以及学校举办的培训班的学生人身伤害事故预防和处理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_9d2f422ff47c_48 : Rule :=
  ⟨none, "非学历教育培训机构以及学校举办的培训班的学生人身伤害事故预防和处理", .byReference, "本条例执行", false⟩
theorem rule_9d2f422ff47c_48 (e : Evidence) :
    review check_9d2f422ff47c_48 e = expected check_9d2f422ff47c_48 ↔ applies check_9d2f422ff47c_48 e :=
  conclusion_iff check_9d2f422ff47c_48 e
example : tests check_9d2f422ff47c_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二条（节选）　本条例适用于本省民用运输机场（以下简称机场）的规划和建设，安全、运营和服务，机场地区的公共秩序和场容环境管理，以及机场净空和电磁环境管理。
独立分句的直接适用与事项核对
-/
def check_98fe292538e0_2 : Rule :=
  ⟨none, "本省民用运输机场（以下简称机场）的规划和建设，安全、运营和服务，机场地区的公共秩序和场容环境管理，以及机场净空和电磁环境管理", .direct, "本条例", false⟩
theorem rule_98fe292538e0_2 (e : Evidence) :
    review check_98fe292538e0_2 e = expected check_98fe292538e0_2 ↔ applies check_98fe292538e0_2 e :=
  conclusion_iff check_98fe292538e0_2 e
example : tests check_98fe292538e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第二条（节选）　本省行政区域内的现场救护及相关培训服务、设备配置、救护保障等，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8d908d3a1c8b_2 : Rule :=
  ⟨some "本省行政区域内", "的现场救护及相关培训服务、设备配置、救护保障等", .direct, "本条例", false⟩
theorem rule_8d908d3a1c8b_2 (e : Evidence) :
    review check_8d908d3a1c8b_2 e = expected check_8d908d3a1c8b_2 ↔ applies check_8d908d3a1c8b_2 e :=
  conclusion_iff check_8d908d3a1c8b_2 e
example : tests check_8d908d3a1c8b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第二条（节选）　本条例适用于本省行政区域内的企业、事业单位以及民办非企业单位等组织（以下简称企业、事业单位）。
独立分句的直接适用与事项核对
-/
def check_ea90f1dccf19_2 : Rule :=
  ⟨some "本省行政区域内", "的企业、事业单位以及民办非企业单位等组织（以下简称企业、事业单位）", .direct, "本条例", false⟩
theorem rule_ea90f1dccf19_2 (e : Evidence) :
    review check_ea90f1dccf19_2 e = expected check_ea90f1dccf19_2 ↔ applies check_ea90f1dccf19_2 e :=
  conclusion_iff check_ea90f1dccf19_2 e
example : tests check_ea90f1dccf19_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二条（节选）　本省行政区域内公安机关警务辅助人员的招聘和使用、权利和义务、管理和监督等适用本条例。
独立分句的直接适用与事项核对
-/
def check_59148009aa74_2 : Rule :=
  ⟨some "本省行政区域内", "公安机关警务辅助人员的招聘和使用、权利和义务、管理和监督等", .direct, "本条例", false⟩
theorem rule_59148009aa74_2 (e : Evidence) :
    review check_59148009aa74_2 e = expected check_59148009aa74_2 ↔ applies check_59148009aa74_2 e :=
  conclusion_iff check_59148009aa74_2 e
example : tests check_59148009aa74_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第三十条（节选）　人民法院、人民检察院和司法行政机关警务辅助人员的监督管理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_59148009aa74_30 : Rule :=
  ⟨none, "人民法院、人民检察院和司法行政机关警务辅助人员的监督管理", .byReference, "本条例执行", false⟩
theorem rule_59148009aa74_30 (e : Evidence) :
    review check_59148009aa74_30 e = expected check_59148009aa74_30 ↔ applies check_59148009aa74_30 e :=
  conclusion_iff check_59148009aa74_30 e
example : tests check_59148009aa74_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
