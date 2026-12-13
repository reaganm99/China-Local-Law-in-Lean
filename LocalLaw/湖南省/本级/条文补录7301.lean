import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二条（节选）　本条例所称东江湖流域是指东江湖和向东江湖汇水的区域。
定义的属类与限定语核对
-/
def check_1194d1dd4b28_2 : Rule :=
  ⟨"东江湖流域", "东江湖和向东江湖汇水", "区域", []⟩
theorem rule_1194d1dd4b28_2 (e : Evidence) :
    review check_1194d1dd4b28_2 e = .matched ↔ fits check_1194d1dd4b28_2 e :=
  matched_iff check_1194d1dd4b28_2 e
example : tests check_1194d1dd4b28_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十七条（节选）　本条例所称人力资源服务机构，是指依法成立，为劳动者和用人单位提供求职招聘、人力资源开发配置以及相关服务的组织。
定义的属类与限定语核对
-/
def check_06004adb6b71_17 : Rule :=
  ⟨"人力资源服务机构", "依法成立，为劳动者和用人单位提供求职招聘、人力资源开发配置以及相关服务", "组织", []⟩
theorem rule_06004adb6b71_17 (e : Evidence) :
    review check_06004adb6b71_17 e = .matched ↔ fits check_06004adb6b71_17 e :=
  matched_iff check_06004adb6b71_17 e
example : tests check_06004adb6b71_17 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二条（节选）　本条例所称土地开发整理，是指运用财政专项资金，对农村宜农未利用土地、废弃地等进行开垦，对田、水、路、林、村等实行综合整治，以增加有效耕地面积、提高耕地质量的行为。
定义的属类与限定语核对
-/
def check_1cfac0445d67_2 : Rule :=
  ⟨"土地开发整理", "运用财政专项资金，对农村宜农未利用土地、废弃地等进行开垦，对田、水、路、林、村等实行综合整治，以增加有效耕地面积、提高耕地质量", "行为", []⟩
theorem rule_1cfac0445d67_2 (e : Evidence) :
    review check_1cfac0445d67_2 e = .matched ↔ fits check_1cfac0445d67_2 e :=
  matched_iff check_1cfac0445d67_2 e
example : tests check_1cfac0445d67_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二条（节选）　本条例所称土地监察，是指县级以上人民政府及其土地管理部门依法对执行土地管理法律、法规的行为进行监督检查和对土地违法行为进行查处的活动。
定义的属类与限定语核对
-/
def check_5139f0d95453_2 : Rule :=
  ⟨"土地监察", "县级以上人民政府及其土地管理部门依法对执行土地管理法律、法规的行为进行监督检查和对土地违法行为进行查处", "活动", []⟩
theorem rule_5139f0d95453_2 (e : Evidence) :
    review check_5139f0d95453_2 e = .matched ↔ fits check_5139f0d95453_2 e :=
  matched_iff check_5139f0d95453_2 e
example : tests check_5139f0d95453_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二条（节选）　本条例所称基本农田保护区，是指为对基本农田实行特殊保护而依据土地利用总体规划和法定程序确定的特定保护区域。
定义的属类与限定语核对
-/
def check_4dcc74973216_2 : Rule :=
  ⟨"基本农田保护区", "为对基本农田实行特殊保护而依据土地利用总体规划和法定程序确定", "特定保护区域", []⟩
theorem rule_4dcc74973216_2 (e : Evidence) :
    review check_4dcc74973216_2 e = .matched ↔ fits check_4dcc74973216_2 e :=
  matched_iff check_4dcc74973216_2 e
example : tests check_4dcc74973216_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第四十三条（节选）　本办法所称重度残疾人，是指持有残疾人证且残疾等级为一、二级的残疾人。
定义的属类与限定语核对
-/
def check_8ff6bb81b949_43 : Rule :=
  ⟨"重度残疾人", "持有残疾人证且残疾等级为一、二级", "残疾人", []⟩
theorem rule_8ff6bb81b949_43 (e : Evidence) :
    review check_8ff6bb81b949_43 e = .matched ↔ fits check_8ff6bb81b949_43 e :=
  matched_iff check_8ff6bb81b949_43 e
example : tests check_8ff6bb81b949_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_7771e2965c12_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_7771e2965c12_2 (e : Evidence) :
    review check_7771e2965c12_2 e = .matched ↔ fits check_7771e2965c12_2 e :=
  matched_iff check_7771e2965c12_2 e
example : tests check_7771e2965c12_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第五条（节选）　本条例所称监理单位，是指依法取得监理资质证书，具有法人资格，对建设工程项目实施监督管理的社会中介组织。
定义的属类与限定语核对
-/
def check_abcd02e455d4_5 : Rule :=
  ⟨"监理单位", "依法取得监理资质证书，具有法人资格，对建设工程项目实施监督管理", "社会中介组织", []⟩
theorem rule_abcd02e455d4_5 (e : Evidence) :
    review check_abcd02e455d4_5 e = .matched ↔ fits check_abcd02e455d4_5 e :=
  matched_iff check_abcd02e455d4_5 e
example : tests check_abcd02e455d4_5 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第二条（节选）　本条例所称教育督导，是指县级以上人民政府按照管理权限对本行政区域内教育工作依法进行监督、检查、评估和指导的活动。
定义的属类与限定语核对
-/
def check_af5d1b19f8e4_2 : Rule :=
  ⟨"教育督导", "县级以上人民政府按照管理权限对本行政区域内教育工作依法进行监督、检查、评估和指导", "活动", []⟩
theorem rule_af5d1b19f8e4_2 (e : Evidence) :
    review check_af5d1b19f8e4_2 e = .matched ↔ fits check_af5d1b19f8e4_2 e :=
  matched_iff check_af5d1b19f8e4_2 e
example : tests check_af5d1b19f8e4_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第四条（节选）　本条例所称涉案物价格鉴证，是指价格鉴证机构接受司法机关、行政机关、仲裁机构（以下统称委托人）的委托，对涉案的有形财产和无形资产的价格进行鉴定、认证并出具价格鉴证结论书的活动。
定义的属类与限定语核对
-/
def check_1e5077812212_4 : Rule :=
  ⟨"涉案物价格鉴证", "价格鉴证机构接受司法机关、行政机关、仲裁机构（以下统称委托人）的委托，对涉案的有形财产和无形资产的价格进行鉴定、认证并出具价格鉴证结论书", "活动", []⟩
theorem rule_1e5077812212_4 (e : Evidence) :
    review check_1e5077812212_4 e = .matched ↔ fits check_1e5077812212_4 e :=
  matched_iff check_1e5077812212_4 e
example : tests check_1e5077812212_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二条（节选）　本条例所称行政执法，是指行政执法机关在行政管理活动中执行法律、法规、规章的行为。
定义的属类与限定语核对
-/
def check_012111d661a3_2 : Rule :=
  ⟨"行政执法", "行政执法机关在行政管理活动中执行法律、法规、规章", "行为", []⟩
theorem rule_012111d661a3_2 (e : Evidence) :
    review check_012111d661a3_2 e = .matched ↔ fits check_012111d661a3_2 e :=
  matched_iff check_012111d661a3_2 e
example : tests check_012111d661a3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第六条（节选）　本条例所称行政执法机关，是指依法行使行政执法职权的行政机关和法律、法规授予行政执法职权的具有管理公共事务职能的组织。
定义的属类与限定语核对
-/
def check_012111d661a3_6 : Rule :=
  ⟨"行政执法机关", "依法行使行政执法职权的行政机关和法律、法规授予行政执法职权的具有管理公共事务职能", "组织", []⟩
theorem rule_012111d661a3_6 (e : Evidence) :
    review check_012111d661a3_6 e = .matched ↔ fits check_012111d661a3_6 e :=
  matched_iff check_012111d661a3_6 e
example : tests check_012111d661a3_6 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第三十五条（节选）　本条例所称铁路监督管理机构，是指国务院铁路行业监督管理部门设立的负责本省行政区域内铁路监督管理工作的地区铁路监督管理机构。
定义的属类与限定语核对
-/
def check_ae299a7a036a_35 : Rule :=
  ⟨"铁路监督管理机构", "国务院铁路行业监督管理部门设立的负责本省行政区域内铁路监督管理工作", "地区铁路监督管理机构", []⟩
theorem rule_ae299a7a036a_35 (e : Evidence) :
    review check_ae299a7a036a_35 e = .matched ↔ fits check_ae299a7a036a_35 e :=
  matched_iff check_ae299a7a036a_35 e
example : tests check_ae299a7a036a_35 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二条（节选）　本条例所称高新技术，是指列入国家和省划定的高新技术领域范围，处于当代科学技术前沿，能够对国民经济和社会发展产生重要影响，能够较快转化成新兴产业或者大幅度提高产品附加值的技术。
定义的属类与限定语核对
-/
def check_416b856e0530_2 : Rule :=
  ⟨"高新技术", "列入国家和省划定的高新技术领域范围，处于当代科学技术前沿，能够对国民经济和社会发展产生重要影响，能够较快转化成新兴产业或者大幅度提高产品附加值", "技术", []⟩
theorem rule_416b856e0530_2 (e : Evidence) :
    review check_416b856e0530_2 e = .matched ↔ fits check_416b856e0530_2 e :=
  matched_iff check_416b856e0530_2 e
example : tests check_416b856e0530_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
