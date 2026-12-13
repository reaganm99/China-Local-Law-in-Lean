import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十五条（节选）　对省人民政府的公安、司法行政机关的监督参照本规定执行。
独立分句的参照执行与事项核对
-/
def check_65abac0ec069_25 : Rule :=
  ⟨none, "对省人民政府的公安、司法行政机关的监督", .byReference, "本规定执行", false⟩
theorem rule_65abac0ec069_25 (e : Evidence) :
    review check_65abac0ec069_25 e = expected check_65abac0ec069_25 ↔ applies check_65abac0ec069_25 e :=
  conclusion_iff check_65abac0ec069_25 e
example : tests check_65abac0ec069_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十五条（节选）　公民举报集体经济组织及其工作人员或者其他公民的违纪、违法和犯罪行为，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d731baccf2d4_15 : Rule :=
  ⟨none, "公民举报集体经济组织及其工作人员或者其他公民的违纪、违法和犯罪行为", .direct, "本条例", false⟩
theorem rule_d731baccf2d4_15 (e : Evidence) :
    review check_d731baccf2d4_15 e = expected check_d731baccf2d4_15 ↔ applies check_d731baccf2d4_15 e :=
  conclusion_iff check_d731baccf2d4_15 e
example : tests check_d731baccf2d4_15 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十六条（节选）　港澳同胞、台湾同胞、华侨、外籍华人和外国人举报本省国家机关及其工作人员的违纪、违法和犯罪行为，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d731baccf2d4_16 : Rule :=
  ⟨none, "港澳同胞、台湾同胞、华侨、外籍华人和外国人举报本省国家机关及其工作人员的违纪、违法和犯罪行为", .direct, "本条例", false⟩
theorem rule_d731baccf2d4_16 (e : Evidence) :
    review check_d731baccf2d4_16 e = expected check_d731baccf2d4_16 ↔ applies check_d731baccf2d4_16 e :=
  conclusion_iff check_d731baccf2d4_16 e
example : tests check_d731baccf2d4_16 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二条（节选）　本省公安机关警务辅助人员的招聘、使用、管理、保障、监督等适用本条例。
独立分句的直接适用与事项核对
-/
def check_b4cb86695b0f_2 : Rule :=
  ⟨none, "本省公安机关警务辅助人员的招聘、使用、管理、保障、监督等", .direct, "本条例", false⟩
theorem rule_b4cb86695b0f_2 (e : Evidence) :
    review check_b4cb86695b0f_2 e = expected check_b4cb86695b0f_2 ↔ applies check_b4cb86695b0f_2 e :=
  conclusion_iff check_b4cb86695b0f_2 e
example : tests check_b4cb86695b0f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二条（节选）　本条例适用于本省行政区域内固体废物污染环境的防治以及监督管理工作。
独立分句的直接适用与事项核对
-/
def check_9283ed4b6456_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治以及监督管理工作", .direct, "本条例", false⟩
theorem rule_9283ed4b6456_2 (e : Evidence) :
    review check_9283ed4b6456_2 e = expected check_9283ed4b6456_2 ↔ applies check_9283ed4b6456_2 e :=
  conclusion_iff check_9283ed4b6456_2 e
example : tests check_9283ed4b6456_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会审查批准设区的市的地方性法规、自治县的自治条例和单行条例，审查报请备案的地方政府规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_acb76ce5812d_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会审查批准设区的市的地方性法规、自治县的自治条例和单行条例，审查报请备案的地方政府规章", .direct, "本条例", false⟩
theorem rule_acb76ce5812d_2 (e : Evidence) :
    review check_acb76ce5812d_2 e = expected check_acb76ce5812d_2 ↔ applies check_acb76ce5812d_2 e :=
  conclusion_iff check_acb76ce5812d_2 e
example : tests check_acb76ce5812d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二条（节选）　本省行政区域内根据国防需要平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e6db9c955604_2 : Rule :=
  ⟨some "本省行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_e6db9c955604_2 (e : Evidence) :
    review check_e6db9c955604_2 e = expected check_e6db9c955604_2 ↔ applies check_e6db9c955604_2 e :=
  conclusion_iff check_e6db9c955604_2 e
example : tests check_e6db9c955604_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二条（节选）　本条例适用于在本省海域内停泊、航行、作业的船舶及其生产作业人员。
独立分句的直接适用与事项核对
-/
def check_5fe9abf6c46b_2 : Rule :=
  ⟨none, "在本省海域内停泊、航行、作业的船舶及其生产作业人员", .direct, "本条例", false⟩
theorem rule_5fe9abf6c46b_2 (e : Evidence) :
    review check_5fe9abf6c46b_2 e = expected check_5fe9abf6c46b_2 ↔ applies check_5fe9abf6c46b_2 e :=
  conclusion_iff check_5fe9abf6c46b_2 e
example : tests check_5fe9abf6c46b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十五条（节选）　出海船舶以外的用于海上生产经营的移动装置的边防治安管理，参照本条例有关规定执行。
独立分句的参照执行与事项核对
-/
def check_5fe9abf6c46b_35 : Rule :=
  ⟨none, "出海船舶以外的用于海上生产经营的移动装置的边防治安管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_5fe9abf6c46b_35 (e : Evidence) :
    review check_5fe9abf6c46b_35 e = expected check_5fe9abf6c46b_35 ↔ applies check_5fe9abf6c46b_35 e :=
  conclusion_iff check_5fe9abf6c46b_35 e
example : tests check_5fe9abf6c46b_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第五十五条（节选）　使用智能网联汽车以及其他安装或者集成空间位置传感器的智能设备，对自然地理要素或者地表人工设施的空间坐标、影像、点云及其属性信息进行生产、保管、利用等行为，适用本条例。
独立分句的直接适用与事项核对
-/
def check_cd176c1254da_55 : Rule :=
  ⟨none, "使用智能网联汽车以及其他安装或者集成空间位置传感器的智能设备，对自然地理要素或者地表人工设施的空间坐标、影像、点云及其属性信息进行生产、保管、利用等行为", .direct, "本条例", false⟩
theorem rule_cd176c1254da_55 (e : Evidence) :
    review check_cd176c1254da_55 e = expected check_cd176c1254da_55 ↔ applies check_cd176c1254da_55 e :=
  conclusion_iff check_cd176c1254da_55 e
example : tests check_cd176c1254da_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第八十六条（节选）　草种、烟草种、花卉种、中药材种、蜂种、蚕种的种质资源管理、品种选育、生产经营管理、品种推广等，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_072129e34398_86 : Rule :=
  ⟨none, "草种、烟草种、花卉种、中药材种、蜂种、蚕种的种质资源管理、品种选育、生产经营管理、品种推广等", .byReference, "本条例执行", false⟩
theorem rule_072129e34398_86 (e : Evidence) :
    review check_072129e34398_86 e = expected check_072129e34398_86 ↔ applies check_072129e34398_86 e :=
  conclusion_iff check_072129e34398_86 e
example : tests check_072129e34398_86 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二条（节选）　本条例适用于国务院授权本省负责稽察的重大建设项目和省人民政府确定稽察的重点建设项目。
独立分句的直接适用与事项核对
-/
def check_a0af615bae36_2 : Rule :=
  ⟨none, "国务院授权本省负责稽察的重大建设项目和省人民政府确定稽察的重点建设项目", .direct, "本条例", false⟩
theorem rule_a0af615bae36_2 (e : Evidence) :
    review check_a0af615bae36_2 e = expected check_a0af615bae36_2 ↔ applies check_a0af615bae36_2 e :=
  conclusion_iff check_a0af615bae36_2 e
example : tests check_a0af615bae36_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十五条（节选）　畜牧用盐适用本条例。
独立分句的直接适用与事项核对
-/
def check_47ccbc2a936c_25 : Rule :=
  ⟨none, "畜牧用盐", .direct, "本条例", false⟩
theorem rule_47ccbc2a936c_25 (e : Evidence) :
    review check_47ccbc2a936c_25 e = expected check_47ccbc2a936c_25 ↔ applies check_47ccbc2a936c_25 e :=
  conclusion_iff check_47ccbc2a936c_25 e
example : tests check_47ccbc2a936c_25 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
