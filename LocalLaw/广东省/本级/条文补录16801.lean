import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第二条（节选）　本条例适用于本省促进粤港澳大湾区海上搜寻救助（以下称海上搜救）合作的相关活动。
独立分句的直接适用与事项核对
-/
def check_336f6937fc80_2 : Rule :=
  ⟨none, "本省促进粤港澳大湾区海上搜寻救助（以下称海上搜救）合作的相关活动", .direct, "本条例", false⟩
theorem rule_336f6937fc80_2 (e : Evidence) :
    review check_336f6937fc80_2 e = expected check_336f6937fc80_2 ↔ applies check_336f6937fc80_2 e :=
  conclusion_iff check_336f6937fc80_2 e
example : tests check_336f6937fc80_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十九条（节选）　港澳同胞、台湾同胞、华侨和外国人举报国家机关和国家工作人员的违纪、违法和犯罪行为，适用本条例。
独立分句的直接适用与事项核对
-/
def check_faca61ffbb45_19 : Rule :=
  ⟨none, "港澳同胞、台湾同胞、华侨和外国人举报国家机关和国家工作人员的违纪、违法和犯罪行为", .direct, "本条例", false⟩
theorem rule_faca61ffbb45_19 (e : Evidence) :
    review check_faca61ffbb45_19 e = expected check_faca61ffbb45_19 ↔ applies check_faca61ffbb45_19 e :=
  conclusion_iff check_faca61ffbb45_19 e
example : tests check_faca61ffbb45_19 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第二条（节选）　本条例适用于本省行政区域内从事危险货物道路运输及相关活动的安全管理工作。
独立分句的直接适用与事项核对
-/
def check_65a54c1eeb4b_2 : Rule :=
  ⟨some "本省行政区域内", "从事危险货物道路运输及相关活动的安全管理工作", .direct, "本条例", false⟩
theorem rule_65a54c1eeb4b_2 (e : Evidence) :
    review check_65a54c1eeb4b_2 e = expected check_65a54c1eeb4b_2 ↔ applies check_65a54c1eeb4b_2 e :=
  conclusion_iff check_65a54c1eeb4b_2 e
example : tests check_65a54c1eeb4b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二条（节选）　本条例适用于本省行政区域内固体废物污染环境的防治及其监督管理。
独立分句的直接适用与事项核对
-/
def check_1a1749b365d1_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_1a1749b365d1_2 (e : Evidence) :
    review check_1a1749b365d1_2 e = expected check_1a1749b365d1_2 ↔ applies check_1a1749b365d1_2 e :=
  conclusion_iff check_1a1749b365d1_2 e
example : tests check_1a1749b365d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二条（节选）　本办法适用于国家机构以外的社会组织或者个人，利用非国家财政性经费，依法在本省行政区域内面向社会举办学校及其他教育机构（以下统称民办学校）的活动。
独立分句的直接适用与事项核对
-/
def check_3af66db4b8d8_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，依法在本省行政区域内面向社会举办学校及其他教育机构（以下统称民办学校）的活动", .direct, "本办法", false⟩
theorem rule_3af66db4b8d8_2 (e : Evidence) :
    review check_3af66db4b8d8_2 e = expected check_3af66db4b8d8_2 ↔ applies check_3af66db4b8d8_2 e :=
  conclusion_iff check_3af66db4b8d8_2 e
example : tests check_3af66db4b8d8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第三条（节选）　本规定适用于本省行政区域内根据国防需要平时征集公民服现役的工作。
独立分句的直接适用与事项核对
-/
def check_6d95c28e5955_3 : Rule :=
  ⟨some "本省行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本规定", false⟩
theorem rule_6d95c28e5955_3 (e : Evidence) :
    review check_6d95c28e5955_3 e = expected check_6d95c28e5955_3 ↔ applies check_6d95c28e5955_3 e :=
  conclusion_iff check_6d95c28e5955_3 e
example : tests check_6d95c28e5955_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二条（节选）　本条例适用于本省行政区域内气瓶的充装、检验和瓶装气体的运输、经营、使用以及相关安全监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_77abbe477540_2 : Rule :=
  ⟨some "本省行政区域内", "气瓶的充装、检验和瓶装气体的运输、经营、使用以及相关安全监督管理等活动", .direct, "本条例", false⟩
theorem rule_77abbe477540_2 (e : Evidence) :
    review check_77abbe477540_2 e = expected check_77abbe477540_2 ↔ applies check_77abbe477540_2 e :=
  conclusion_iff check_77abbe477540_2 e
example : tests check_77abbe477540_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二条（节选）　本条例适用于深汕特别合作区（以下简称合作区）的开发、建设、管理和服务等活动。
独立分句的直接适用与事项核对
-/
def check_4b047e1ff6a9_2 : Rule :=
  ⟨none, "深汕特别合作区（以下简称合作区）的开发、建设、管理和服务等活动", .direct, "本条例", false⟩
theorem rule_4b047e1ff6a9_2 (e : Evidence) :
    review check_4b047e1ff6a9_2 e = expected check_4b047e1ff6a9_2 ↔ applies check_4b047e1ff6a9_2 e :=
  conclusion_iff check_4b047e1ff6a9_2 e
example : tests check_4b047e1ff6a9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二条（节选）　本规定适用于本省行政区域内用于居住的租赁房屋的治安管理活动。
独立分句的直接适用与事项核对
-/
def check_d6857baa7519_2 : Rule :=
  ⟨some "本省行政区域内", "用于居住的租赁房屋的治安管理活动", .direct, "本规定", false⟩
theorem rule_d6857baa7519_2 (e : Evidence) :
    review check_d6857baa7519_2 e = expected check_d6857baa7519_2 ↔ applies check_d6857baa7519_2 e :=
  conclusion_iff check_d6857baa7519_2 e
example : tests check_d6857baa7519_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二条（节选）　本条例适用于在粤港澳大湾区内地九市行政区域内临床急需进口港澳药品医疗器械的申请、采购、进口、配送、使用以及监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_8311c39bb2bf_2 : Rule :=
  ⟨none, "在粤港澳大湾区内地九市行政区域内临床急需进口港澳药品医疗器械的申请、采购、进口、配送、使用以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_8311c39bb2bf_2 (e : Evidence) :
    review check_8311c39bb2bf_2 e = expected check_8311c39bb2bf_2 ↔ applies check_8311c39bb2bf_2 e :=
  conclusion_iff check_8311c39bb2bf_2 e
example : tests check_8311c39bb2bf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二条（节选）　本条例适用于本省行政区域内野生动物及其栖息地保护和管理活动。
独立分句的直接适用与事项核对
-/
def check_325032f06bc0_2 : Rule :=
  ⟨some "本省行政区域内", "野生动物及其栖息地保护和管理活动", .direct, "本条例", false⟩
theorem rule_325032f06bc0_2 (e : Evidence) :
    review check_325032f06bc0_2 e = expected check_325032f06bc0_2 ↔ applies check_325032f06bc0_2 e :=
  conclusion_iff check_325032f06bc0_2 e
example : tests check_325032f06bc0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第二条（节选）　本规定适用于本省行政区域内高危险性体育项目经营活动的管理。
独立分句的直接适用与事项核对
-/
def check_85a933f48918_2 : Rule :=
  ⟨some "本省行政区域内", "高危险性体育项目经营活动的管理", .direct, "本规定", false⟩
theorem rule_85a933f48918_2 (e : Evidence) :
    review check_85a933f48918_2 e = expected check_85a933f48918_2 ↔ applies check_85a933f48918_2 e :=
  conclusion_iff check_85a933f48918_2 e
example : tests check_85a933f48918_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
