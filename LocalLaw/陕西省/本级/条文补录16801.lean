import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二条（节选）　县级以上人民代表大会常务委员会履行国有资产管理情况监督职责，县级以上人民政府向本级人民代表大会常务委员会报告国有资产管理情况、加强国有资产管理情况审计监督和查出问题整改落实等工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_b507347d699a_2 : Rule :=
  ⟨none, "县级以上人民代表大会常务委员会履行国有资产管理情况监督职责，县级以上人民政府向本级人民代表大会常务委员会报告国有资产管理情况、加强国有资产管理情况审计监督和查出问题整改落实等工作", .direct, "本条例", false⟩
theorem rule_b507347d699a_2 (e : Evidence) :
    review check_b507347d699a_2 e = expected check_b507347d699a_2 ↔ applies check_b507347d699a_2 e :=
  conclusion_iff check_b507347d699a_2 e
example : tests check_b507347d699a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二条（节选）　本条例适用于本省行政区域内固体废物污染环境的防治及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_6f3bf14badb0_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_6f3bf14badb0_2 (e : Evidence) :
    review check_6f3bf14badb0_2 e = expected check_6f3bf14badb0_2 ↔ applies check_6f3bf14badb0_2 e :=
  conclusion_iff check_6f3bf14badb0_2 e
example : tests check_6f3bf14badb0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六十三条（节选）　镇地下管线的规划、建设和管理，参照本条例的规定执行。
独立分句的参照执行与事项核对
-/
def check_9243aba48f93_63 : Rule :=
  ⟨none, "镇地下管线的规划、建设和管理", .byReference, "本条例的规定执行", false⟩
theorem rule_9243aba48f93_63 (e : Evidence) :
    review check_9243aba48f93_63 e = expected check_9243aba48f93_63 ↔ applies check_9243aba48f93_63 e :=
  conclusion_iff check_9243aba48f93_63 e
example : tests check_9243aba48f93_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二条（节选）　本条例适用于本省行政区域内城镇各类企业（以下统称企业）职工基本养老保险。
独立分句的直接适用与事项核对
-/
def check_2445d4f8a228_2 : Rule :=
  ⟨some "本省行政区域内", "城镇各类企业（以下统称企业）职工基本养老保险", .direct, "本条例", false⟩
theorem rule_2445d4f8a228_2 (e : Evidence) :
    review check_2445d4f8a228_2 e = expected check_2445d4f8a228_2 ↔ applies check_2445d4f8a228_2 e :=
  conclusion_iff check_2445d4f8a228_2 e
example : tests check_2445d4f8a228_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二条（节选）　在本省行政区域内从事野生动物保护及相关活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_0c9f6a7a60d7_2 : Rule :=
  ⟨some "在本省行政区域内", "从事野生动物保护及相关活动", .direct, "本办法", false⟩
theorem rule_0c9f6a7a60d7_2 (e : Evidence) :
    review check_0c9f6a7a60d7_2 e = expected check_0c9f6a7a60d7_2 ↔ applies check_0c9f6a7a60d7_2 e :=
  conclusion_iff check_0c9f6a7a60d7_2 e
example : tests check_0c9f6a7a60d7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二条（节选）　本省行政区域内根据国防需要平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_bdb3d05b3392_2 : Rule :=
  ⟨some "本省行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_bdb3d05b3392_2 (e : Evidence) :
    review check_bdb3d05b3392_2 e = expected check_bdb3d05b3392_2 ↔ applies check_bdb3d05b3392_2 e :=
  conclusion_iff check_bdb3d05b3392_2 e
example : tests check_bdb3d05b3392_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二条（节选）　在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7b73e7fdc556_2 : Rule :=
  ⟨some "在本省行政区域内", "使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_7b73e7fdc556_2 (e : Evidence) :
    review check_7b73e7fdc556_2 e = expected check_7b73e7fdc556_2 ↔ applies check_7b73e7fdc556_2 e :=
  conclusion_iff check_7b73e7fdc556_2 e
example : tests check_7b73e7fdc556_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二条（节选）　本省行政区域内的消防及相关应急救援工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a983eb2c3aed_2 : Rule :=
  ⟨some "本省行政区域内", "的消防及相关应急救援工作", .direct, "本条例", false⟩
theorem rule_a983eb2c3aed_2 (e : Evidence) :
    review check_a983eb2c3aed_2 e = expected check_a983eb2c3aed_2 ↔ applies check_a983eb2c3aed_2 e :=
  conclusion_iff check_a983eb2c3aed_2 e
example : tests check_a983eb2c3aed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二条（节选）　在本省行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ec8e9484c4d5_2 : Rule :=
  ⟨some "在本省行政区域内", "从事湿地保护、利用、修复及相关管理活动", .direct, "本条例", false⟩
theorem rule_ec8e9484c4d5_2 (e : Evidence) :
    review check_ec8e9484c4d5_2 e = expected check_ec8e9484c4d5_2 ↔ applies check_ec8e9484c4d5_2 e :=
  conclusion_iff check_ec8e9484c4d5_2 e
example : tests check_ec8e9484c4d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三条（节选）　本省行政区域内特种设备的生产（含设计、制造、安装、改造、维修、充装）、使用、检验检测以及监督检查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0d63188a0bfd_3 : Rule :=
  ⟨some "本省行政区域内", "特种设备的生产（含设计、制造、安装、改造、维修、充装）、使用、检验检测以及监督检查", .direct, "本条例", false⟩
theorem rule_0d63188a0bfd_3 (e : Evidence) :
    review check_0d63188a0bfd_3 e = expected check_0d63188a0bfd_3 ↔ applies check_0d63188a0bfd_3 e :=
  conclusion_iff check_0d63188a0bfd_3 e
example : tests check_0d63188a0bfd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二条（节选）　本省公安机关警务辅助人员的招聘、使用、保障、管理和监督等，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e4fbd3fe73ca_2 : Rule :=
  ⟨none, "本省公安机关警务辅助人员的招聘、使用、保障、管理和监督等", .direct, "本条例", false⟩
theorem rule_e4fbd3fe73ca_2 (e : Evidence) :
    review check_e4fbd3fe73ca_2 e = expected check_e4fbd3fe73ca_2 ↔ applies check_e4fbd3fe73ca_2 e :=
  conclusion_iff check_e4fbd3fe73ca_2 e
example : tests check_e4fbd3fe73ca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
