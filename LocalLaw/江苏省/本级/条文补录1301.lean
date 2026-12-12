import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十一条（节选）　中医诊所按照备案的诊疗科目、技术开展医疗活动，不得超出备案范围开展医疗活动。
直接禁止行为
-/
def check_ce5961234a58_11 : Rule := ⟨.direct, "中医诊所按照备案的诊疗科目、技术开展医疗活动，", "", "超出备案范围开展医疗活动"⟩
theorem rule_ce5961234a58_11 (e : Evidence) :
    review check_ce5961234a58_11 e = .conflict ↔ conflictFacts check_ce5961234a58_11 e :=
  conflict_iff check_ce5961234a58_11 e
example : tests check_ce5961234a58_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十二条（节选）　禁止将校方责任保险费用向学生摊派。
直接禁止行为
-/
def check_14effadbe613_32 : Rule := ⟨.direct, "", "", "将校方责任保险费用向学生摊派"⟩
theorem rule_14effadbe613_32 (e : Evidence) :
    review check_14effadbe613_32 e = .conflict ↔ conflictFacts check_14effadbe613_32 e :=
  conflict_iff check_14effadbe613_32 e
example : tests check_14effadbe613_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第十三条（节选）　一级保护区内禁止建设与原景物景象景点等景观风景无关的工程设施。
直接禁止行为
-/
def check_e5b45b057b67_13 : Rule := ⟨.direct, "一级保护区内", "", "建设与原景物景象景点等景观风景无关的工程设施"⟩
theorem rule_e5b45b057b67_13 (e : Evidence) :
    review check_e5b45b057b67_13 e = .conflict ↔ conflictFacts check_e5b45b057b67_13 e :=
  conflict_iff check_e5b45b057b67_13 e
example : tests check_e5b45b057b67_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第十四条（节选）　风景区一级保护区、二级保护区内，不得新建、扩建工业企业；
直接禁止行为
-/
def check_e5b45b057b67_14 : Rule := ⟨.direct, "风景区一级保护区、二级保护区内，", "", "新建、扩建工业企业"⟩
theorem rule_e5b45b057b67_14 (e : Evidence) :
    review check_e5b45b057b67_14 e = .conflict ↔ conflictFacts check_e5b45b057b67_14 e :=
  conflict_iff check_e5b45b057b67_14 e
example : tests check_e5b45b057b67_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十六条（节选）　禁止篡改、伪造工程资料。
直接禁止行为
-/
def check_9b3bd28c1598_26 : Rule := ⟨.direct, "", "", "篡改、伪造工程资料"⟩
theorem rule_9b3bd28c1598_26 (e : Evidence) :
    review check_9b3bd28c1598_26 e = .conflict ↔ conflictFacts check_9b3bd28c1598_26 e :=
  conflict_iff check_9b3bd28c1598_26 e
example : tests check_9b3bd28c1598_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十七条（节选）　采用上述方式提供保证的，建设单位不得再预留保证金。
直接禁止行为
-/
def check_9b3bd28c1598_27 : Rule := ⟨.direct, "采用上述方式提供保证的，建设单位", "", "再预留保证金"⟩
theorem rule_9b3bd28c1598_27 (e : Evidence) :
    review check_9b3bd28c1598_27 e = .conflict ↔ conflictFacts check_9b3bd28c1598_27 e :=
  conflict_iff check_9b3bd28c1598_27 e
example : tests check_9b3bd28c1598_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十一条（节选）　专门委员会的组成人员不得担任国家行政机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_e2fabd448f96_11 : Rule := ⟨.direct, "专门委员会的组成人员", "", "担任国家行政机关、审判机关和检察机关的职务"⟩
theorem rule_e2fabd448f96_11 (e : Evidence) :
    review check_e2fabd448f96_11 e = .conflict ↔ conflictFacts check_e2fabd448f96_11 e :=
  conflict_iff check_e2fabd448f96_11 e
example : tests check_e2fabd448f96_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十四条（节选）　承办单位不得自行转办。
直接禁止行为
-/
def check_dc69ed600c13_14 : Rule := ⟨.direct, "承办单位", "", "自行转办"⟩
theorem rule_dc69ed600c13_14 (e : Evidence) :
    review check_dc69ed600c13_14 e = .conflict ↔ conflictFacts check_dc69ed600c13_14 e :=
  conflict_iff check_dc69ed600c13_14 e
example : tests check_dc69ed600c13_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第二十五条（节选）　公安机关及其人民警察不得为单位指定或者变相指定安全技术防范产品和设备的品牌、销售单位或者安全技术防范服务机构、设施施工单位。
直接禁止行为
-/
def check_dfb792b14ae0_25 : Rule := ⟨.direct, "公安机关及其人民警察", "", "为单位指定或者变相指定安全技术防范产品和设备的品牌、销售单位或者安全技术防范服务机构、设施施工单位"⟩
theorem rule_dfb792b14ae0_25 (e : Evidence) :
    review check_dfb792b14ae0_25 e = .conflict ↔ conflictFacts check_dfb792b14ae0_25 e :=
  conflict_iff check_dfb792b14ae0_25 e
example : tests check_dfb792b14ae0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第九条（节选）　不得违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结、扣押等行政强制措施；
直接禁止行为
-/
def check_db1269d466ad_9 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结、扣押等行政强制措施"⟩
theorem rule_db1269d466ad_9 (e : Evidence) :
    review check_db1269d466ad_9 e = .conflict ↔ conflictFacts check_db1269d466ad_9 e :=
  conflict_iff check_db1269d466ad_9 e
example : tests check_db1269d466ad_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十条（节选）　地方各级人民政府和有关部门不得另行制定市场准入性质的负面清单。
直接禁止行为
-/
def check_db1269d466ad_10 : Rule := ⟨.direct, "地方各级人民政府和有关部门", "", "另行制定市场准入性质的负面清单"⟩
theorem rule_db1269d466ad_10 (e : Evidence) :
    review check_db1269d466ad_10 e = .conflict ↔ conflictFacts check_db1269d466ad_10 e :=
  conflict_iff check_db1269d466ad_10 e
example : tests check_db1269d466ad_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十三条（节选）　清单之外，任何单位不得索要证明。
直接禁止行为
-/
def check_db1269d466ad_53 : Rule := ⟨.direct, "清单之外，任何单位", "", "索要证明"⟩
theorem rule_db1269d466ad_53 (e : Evidence) :
    review check_db1269d466ad_53 e = .conflict ↔ conflictFacts check_db1269d466ad_53 e :=
  conflict_iff check_db1269d466ad_53 e
example : tests check_db1269d466ad_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十五条（节选）　放宽中介服务机构市场准入条件，严禁通过限额管理控制中介服务机构数量。
直接禁止行为
-/
def check_db1269d466ad_55 : Rule := ⟨.direct, "放宽中介服务机构市场准入条件，", "", "通过限额管理控制中介服务机构数量"⟩
theorem rule_db1269d466ad_55 (e : Evidence) :
    review check_db1269d466ad_55 e = .conflict ↔ conflictFacts check_db1269d466ad_55 e :=
  conflict_iff check_db1269d466ad_55 e
example : tests check_db1269d466ad_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十九条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织不得滥用行政权力排除、限制竞争。
直接禁止行为
-/
def check_db1269d466ad_69 : Rule := ⟨.direct, "行政机关和法律、法规授权的具有管理公共事务职能的组织", "", "滥用行政权力排除、限制竞争"⟩
theorem rule_db1269d466ad_69 (e : Evidence) :
    review check_db1269d466ad_69 e = .conflict ↔ conflictFacts check_db1269d466ad_69 e :=
  conflict_iff check_db1269d466ad_69 e
example : tests check_db1269d466ad_69 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十二条（节选）　清单之外不得违法实施行政许可；
直接禁止行为
-/
def check_7f9882335c0b_22 : Rule := ⟨.direct, "清单之外", "", "违法实施行政许可"⟩
theorem rule_7f9882335c0b_22 (e : Evidence) :
    review check_7f9882335c0b_22 e = .conflict ↔ conflictFacts check_7f9882335c0b_22 e :=
  conflict_iff check_7f9882335c0b_22 e
example : tests check_7f9882335c0b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十七条（节选）　华侨投资者的生产经营自主权受法律保护，任何组织或者个人不得非法干预和侵犯。
直接禁止行为
-/
def check_1787c6279cac_27 : Rule := ⟨.direct, "华侨投资者的生产经营自主权受法律保护，任何组织或者个人", "", "非法干预和侵犯"⟩
theorem rule_1787c6279cac_27 (e : Evidence) :
    review check_1787c6279cac_27 e = .conflict ↔ conflictFacts check_1787c6279cac_27 e :=
  conflict_iff check_1787c6279cac_27 e
example : tests check_1787c6279cac_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十四条（节选）　台湾同胞投资企业或者个体工商户的生产经营自主权受法律保护，任何组织或者个人不得非法干预和侵犯。
直接禁止行为
-/
def check_0ceedc21338d_24 : Rule := ⟨.direct, "台湾同胞投资企业或者个体工商户的生产经营自主权受法律保护，任何组织或者个人", "", "非法干预和侵犯"⟩
theorem rule_0ceedc21338d_24 (e : Evidence) :
    review check_0ceedc21338d_24 e = .conflict ↔ conflictFacts check_0ceedc21338d_24 e :=
  conflict_iff check_0ceedc21338d_24 e
example : tests check_0ceedc21338d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第二十二条（节选）　严禁在全民健身活动中渲染封建迷信、色情和暴力。
直接禁止行为
-/
def check_1e18a7c7c51a_22 : Rule := ⟨.direct, "", "", "在全民健身活动中渲染封建迷信、色情和暴力"⟩
theorem rule_1e18a7c7c51a_22 (e : Evidence) :
    review check_1e18a7c7c51a_22 e = .conflict ↔ conflictFacts check_1e18a7c7c51a_22 e :=
  conflict_iff check_1e18a7c7c51a_22 e
example : tests check_1e18a7c7c51a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第十八条（节选）　录像资料留存三十日备查，不得删改或者挪作他用。
直接禁止行为
-/
def check_7932f6c1a851_18 : Rule := ⟨.direct, "录像资料留存三十日备查，", "", "删改或者挪作他用"⟩
theorem rule_7932f6c1a851_18 (e : Evidence) :
    review check_7932f6c1a851_18 e = .conflict ↔ conflictFacts check_7932f6c1a851_18 e :=
  conflict_iff check_7932f6c1a851_18 e
example : tests check_7932f6c1a851_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二十条（节选）　公安机关及其人民警察不得开办娱乐、服务场所；
直接禁止行为
-/
def check_7932f6c1a851_20 : Rule := ⟨.direct, "公安机关及其人民警察", "", "开办娱乐、服务场所"⟩
theorem rule_7932f6c1a851_20 (e : Evidence) :
    review check_7932f6c1a851_20 e = .conflict ↔ conflictFacts check_7932f6c1a851_20 e :=
  conflict_iff check_7932f6c1a851_20 e
example : tests check_7932f6c1a851_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十八条（节选）　公路建设项目的勘察设计、施工和监理业务不得转包、违法分包。
直接禁止行为
-/
def check_e1ae4f51926f_18 : Rule := ⟨.direct, "公路建设项目的勘察设计、施工和监理业务", "", "转包、违法分包"⟩
theorem rule_e1ae4f51926f_18 (e : Evidence) :
    review check_e1ae4f51926f_18 e = .conflict ↔ conflictFacts check_e1ae4f51926f_18 e :=
  conflict_iff check_e1ae4f51926f_18 e
example : tests check_e1ae4f51926f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三十二条（节选）　禁止在公路两侧违规占用耕地建设绿化带。
直接禁止行为
-/
def check_e1ae4f51926f_32 : Rule := ⟨.direct, "", "", "在公路两侧违规占用耕地建设绿化带"⟩
theorem rule_e1ae4f51926f_32 (e : Evidence) :
    review check_e1ae4f51926f_32 e = .conflict ↔ conflictFacts check_e1ae4f51926f_32 e :=
  conflict_iff check_e1ae4f51926f_32 e
example : tests check_e1ae4f51926f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十九条（节选）　对货运车辆进行超限超载检测，不得收取费用。
直接禁止行为
-/
def check_e1ae4f51926f_49 : Rule := ⟨.direct, "对货运车辆进行超限超载检测，", "", "收取费用"⟩
theorem rule_e1ae4f51926f_49 (e : Evidence) :
    review check_e1ae4f51926f_49 e = .conflict ↔ conflictFacts check_e1ae4f51926f_49 e :=
  conflict_iff check_e1ae4f51926f_49 e
example : tests check_e1ae4f51926f_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十三条（节选）　养老服务设施用地非经法定程序不得改变用途。
直接禁止行为
-/
def check_56e31841522b_23 : Rule := ⟨.direct, "养老服务设施用地非经法定程序", "", "改变用途"⟩
theorem rule_56e31841522b_23 (e : Evidence) :
    review check_56e31841522b_23 e = .conflict ↔ conflictFacts check_56e31841522b_23 e :=
  conflict_iff check_56e31841522b_23 e
example : tests check_56e31841522b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第八条（节选）　禁止旅（乘）客向内河水域抛弃垃圾。
直接禁止行为
-/
def check_7881c7da7e2e_8 : Rule := ⟨.direct, "", "", "旅（乘）客向内河水域抛弃垃圾"⟩
theorem rule_7881c7da7e2e_8 (e : Evidence) :
    review check_7881c7da7e2e_8 e = .conflict ↔ conflictFacts check_7881c7da7e2e_8 e :=
  conflict_iff check_7881c7da7e2e_8 e
example : tests check_7881c7da7e2e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十条（节选）　禁止船舶向内河水域排放废油、残油、货物残渣和船舶垃圾。
直接禁止行为
-/
def check_7881c7da7e2e_10 : Rule := ⟨.direct, "", "", "船舶向内河水域排放废油、残油、货物残渣和船舶垃圾"⟩
theorem rule_7881c7da7e2e_10 (e : Evidence) :
    review check_7881c7da7e2e_10 e = .conflict ↔ conflictFacts check_7881c7da7e2e_10 e :=
  conflict_iff check_7881c7da7e2e_10 e
example : tests check_7881c7da7e2e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十四条（节选）　禁止装运危险货物的船舶在城市市区航道、通航密集区、渡区、船闸、大型桥梁、水下通道等水域进行舱室驱气或者熏舱作业。
直接禁止行为
-/
def check_7881c7da7e2e_14 : Rule := ⟨.direct, "", "", "装运危险货物的船舶在城市市区航道、通航密集区、渡区、船闸、大型桥梁、水下通道等水域进行舱室驱气或者熏舱作业"⟩
theorem rule_7881c7da7e2e_14 (e : Evidence) :
    review check_7881c7da7e2e_14 e = .conflict ↔ conflictFacts check_7881c7da7e2e_14 e :=
  conflict_iff check_7881c7da7e2e_14 e
example : tests check_7881c7da7e2e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第十六条（节选）　联合收割机、上道路行驶的拖拉机的证书、牌照不得转借、涂改、伪造和变造。
直接禁止行为
-/
def check_911b9463b56c_16 : Rule := ⟨.direct, "联合收割机、上道路行驶的拖拉机的证书、牌照", "", "转借、涂改、伪造和变造"⟩
theorem rule_911b9463b56c_16 (e : Evidence) :
    review check_911b9463b56c_16 e = .conflict ↔ conflictFacts check_911b9463b56c_16 e :=
  conflict_iff check_911b9463b56c_16 e
example : tests check_911b9463b56c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十二条（节选）　农业机械科技事业单位的试验示范基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人不得侵占和破坏。
直接禁止行为
-/
def check_6b293e4f4efd_12 : Rule := ⟨.direct, "农业机械科技事业单位的试验示范基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人", "", "侵占和破坏"⟩
theorem rule_6b293e4f4efd_12 (e : Evidence) :
    review check_6b293e4f4efd_12 e = .conflict ↔ conflictFacts check_6b293e4f4efd_12 e :=
  conflict_iff check_6b293e4f4efd_12 e
example : tests check_6b293e4f4efd_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十六条（节选）　禁止生产、销售国家明令淘汰的农业机械产品。
直接禁止行为
-/
def check_6b293e4f4efd_16 : Rule := ⟨.direct, "", "", "生产、销售国家明令淘汰的农业机械产品"⟩
theorem rule_6b293e4f4efd_16 (e : Evidence) :
    review check_6b293e4f4efd_16 e = .conflict ↔ conflictFacts check_6b293e4f4efd_16 e :=
  conflict_iff check_6b293e4f4efd_16 e
example : tests check_6b293e4f4efd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第三十一条（节选）　禁止出售利用残次零配件或者报废农业机械的发动机、方向机、变速箱、前后桥、车架等部件拼装的农业机械；
直接禁止行为
-/
def check_6b293e4f4efd_31 : Rule := ⟨.direct, "", "", "出售利用残次零配件或者报废农业机械的发动机、方向机、变速箱、前后桥、车架等部件拼装的农业机械"⟩
theorem rule_6b293e4f4efd_31 (e : Evidence) :
    review check_6b293e4f4efd_31 e = .conflict ↔ conflictFacts check_6b293e4f4efd_31 e :=
  conflict_iff check_6b293e4f4efd_31 e
example : tests check_6b293e4f4efd_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十条（节选）　剧毒、高毒农药不得用于蔬菜、瓜果、茶叶、中草药和直接食用的其他农产品。
直接禁止行为
-/
def check_65d92ce3a959_20 : Rule := ⟨.direct, "剧毒、高毒农药", "", "用于蔬菜、瓜果、茶叶、中草药和直接食用的其他农产品"⟩
theorem rule_65d92ce3a959_20 (e : Evidence) :
    review check_65d92ce3a959_20 e = .conflict ↔ conflictFacts check_65d92ce3a959_20 e :=
  conflict_iff check_65d92ce3a959_20 e
example : tests check_65d92ce3a959_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十六条（节选）　禁止将不符合农用标准和生态环境保护标准的固体废物、废水施入农田。
直接禁止行为
-/
def check_65d92ce3a959_26 : Rule := ⟨.direct, "", "", "将不符合农用标准和生态环境保护标准的固体废物、废水施入农田"⟩
theorem rule_65d92ce3a959_26 (e : Evidence) :
    review check_65d92ce3a959_26 e = .conflict ↔ conflictFacts check_65d92ce3a959_26 e :=
  conflict_iff check_65d92ce3a959_26 e
example : tests check_65d92ce3a959_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第六条（节选）　依法保护和合理利用土地，不得给土地造成永久性损害。
直接禁止行为
-/
def check_39d80c234802_6 : Rule := ⟨.direct, "依法保护和合理利用土地，", "", "给土地造成永久性损害"⟩
theorem rule_39d80c234802_6 (e : Evidence) :
    review check_39d80c234802_6 e = .conflict ↔ conflictFacts check_39d80c234802_6 e :=
  conflict_iff check_39d80c234802_6 e
example : tests check_39d80c234802_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十条（节选）　承包合同生效后，发包方不得因承办人、负责人的变动和集体经济组织的分立、合并而变更或者解除。
直接禁止行为
-/
def check_39d80c234802_10 : Rule := ⟨.direct, "承包合同生效后，发包方", "", "因承办人、负责人的变动和集体经济组织的分立、合并而变更或者解除"⟩
theorem rule_39d80c234802_10 (e : Evidence) :
    review check_39d80c234802_10 e = .conflict ↔ conflictFacts check_39d80c234802_10 e :=
  conflict_iff check_39d80c234802_10 e
example : tests check_39d80c234802_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十二条（节选）　禁止以退出土地承包经营权作为农户进城落户的条件。
直接禁止行为
-/
def check_39d80c234802_12 : Rule := ⟨.direct, "", "", "以退出土地承包经营权作为农户进城落户的条件"⟩
theorem rule_39d80c234802_12 (e : Evidence) :
    review check_39d80c234802_12 e = .conflict ↔ conflictFacts check_39d80c234802_12 e :=
  conflict_iff check_39d80c234802_12 e
example : tests check_39d80c234802_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十条（节选）　发包方和其他任何组织、个人不得违背当事人意愿代为确定。
直接禁止行为
-/
def check_39d80c234802_20 : Rule := ⟨.direct, "发包方和其他任何组织、个人", "", "违背当事人意愿代为确定"⟩
theorem rule_39d80c234802_20 (e : Evidence) :
    review check_39d80c234802_20 e = .conflict ↔ conflictFacts check_39d80c234802_20 e :=
  conflict_iff check_39d80c234802_20 e
example : tests check_39d80c234802_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十二条（节选）　土地流转中介服务机构不得与农村土地承包主管部门、乡（镇）人民政府以及其他国家机关存在隶属关系或者其他利益关系。
直接禁止行为
-/
def check_39d80c234802_22 : Rule := ⟨.direct, "土地流转中介服务机构", "", "与农村土地承包主管部门、乡（镇）人民政府以及其他国家机关存在隶属关系或者其他利益关系"⟩
theorem rule_39d80c234802_22 (e : Evidence) :
    review check_39d80c234802_22 e = .conflict ↔ conflictFacts check_39d80c234802_22 e :=
  conflict_iff check_39d80c234802_22 e
example : tests check_39d80c234802_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十三条（节选）　成员代表不得委托他人参加成员代表大会会议。
直接禁止行为
-/
def check_59d375b99fa9_13 : Rule := ⟨.direct, "成员代表", "", "委托他人参加成员代表大会会议"⟩
theorem rule_59d375b99fa9_13 (e : Evidence) :
    review check_59d375b99fa9_13 e = .conflict ↔ conflictFacts check_59d375b99fa9_13 e :=
  conflict_iff check_59d375b99fa9_13 e
example : tests check_59d375b99fa9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十三条（节选）　调整农村集体资产权属和处置农村集体资产，不得损害农村集体经济组织及其成员的合法权益。
直接禁止行为
-/
def check_59d375b99fa9_23 : Rule := ⟨.direct, "调整农村集体资产权属和处置农村集体资产，", "", "损害农村集体经济组织及其成员的合法权益"⟩
theorem rule_59d375b99fa9_23 (e : Evidence) :
    review check_59d375b99fa9_23 e = .conflict ↔ conflictFacts check_59d375b99fa9_23 e :=
  conflict_iff check_59d375b99fa9_23 e
example : tests check_59d375b99fa9_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十一条（节选）　禁止将屠宰动物运达目的地后再分销；
直接禁止行为
-/
def check_1328765c49c7_31 : Rule := ⟨.direct, "", "", "将屠宰动物运达目的地后再分销"⟩
theorem rule_1328765c49c7_31 (e : Evidence) :
    review check_1328765c49c7_31 e = .conflict ↔ conflictFacts check_1328765c49c7_31 e :=
  conflict_iff check_1328765c49c7_31 e
example : tests check_1328765c49c7_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十一条（节选）　医药企业在医药购销中，不得有提供虚假材料、虚假报价、串通报价、不按合同约定供货和配送、贿赂等扰乱采购秩序的行为。
直接禁止行为
-/
def check_270edf5e71bd_51 : Rule := ⟨.direct, "医药企业在医药购销中，", "", "有提供虚假材料、虚假报价、串通报价、不按合同约定供货和配送、贿赂等扰乱采购秩序的行为"⟩
theorem rule_270edf5e71bd_51 (e : Evidence) :
    review check_270edf5e71bd_51 e = .conflict ↔ conflictFacts check_270edf5e71bd_51 e :=
  conflict_iff check_270edf5e71bd_51 e
example : tests check_270edf5e71bd_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第五条（节选）　华侨捐赠受法律保护，任何单位和个人不得侵占、挪用、损毁捐赠财产。
直接禁止行为
-/
def check_920ea95cbe14_5 : Rule := ⟨.direct, "华侨捐赠受法律保护，任何单位和个人", "", "侵占、挪用、损毁捐赠财产"⟩
theorem rule_920ea95cbe14_5 (e : Evidence) :
    review check_920ea95cbe14_5 e = .conflict ↔ conflictFacts check_920ea95cbe14_5 e :=
  conflict_iff check_920ea95cbe14_5 e
example : tests check_920ea95cbe14_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十一条（节选）　委托人不得就同一鉴定事项同时委托两个以上鉴定机构进行鉴定。
直接禁止行为
-/
def check_8fa0cd95c18d_21 : Rule := ⟨.direct, "委托人", "", "就同一鉴定事项同时委托两个以上鉴定机构进行鉴定"⟩
theorem rule_8fa0cd95c18d_21 (e : Evidence) :
    review check_8fa0cd95c18d_21 e = .conflict ↔ conflictFacts check_8fa0cd95c18d_21 e :=
  conflict_iff check_8fa0cd95c18d_21 e
example : tests check_8fa0cd95c18d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十七条（节选）　委托人不得以任何方式明示或者暗示鉴定人、鉴定机构作出某种特定倾向的司法鉴定意见。
直接禁止行为
-/
def check_8fa0cd95c18d_27 : Rule := ⟨.direct, "委托人", "", "以任何方式明示或者暗示鉴定人、鉴定机构作出某种特定倾向的司法鉴定意见"⟩
theorem rule_8fa0cd95c18d_27 (e : Evidence) :
    review check_8fa0cd95c18d_27 e = .conflict ↔ conflictFacts check_8fa0cd95c18d_27 e :=
  conflict_iff check_8fa0cd95c18d_27 e
example : tests check_8fa0cd95c18d_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十九条（节选）　人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_b945cfbd49e3_29 : Rule := ⟨.direct, "人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_b945cfbd49e3_29 (e : Evidence) :
    review check_b945cfbd49e3_29 e = .conflict ↔ conflictFacts check_b945cfbd49e3_29 e :=
  conflict_iff check_b945cfbd49e3_29 e
example : tests check_b945cfbd49e3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十五条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_85a0262c198f_45 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_85a0262c198f_45 (e : Evidence) :
    review check_85a0262c198f_45 e = .conflict ↔ conflictFacts check_85a0262c198f_45 e :=
  conflict_iff check_85a0262c198f_45 e
example : tests check_85a0262c198f_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十五条（节选）　禁止围湖造田和侵占江河滩地。
直接禁止行为
-/
def check_9ab3ca9b6267_25 : Rule := ⟨.direct, "", "", "围湖造田和侵占江河滩地"⟩
theorem rule_9ab3ca9b6267_25 (e : Evidence) :
    review check_9ab3ca9b6267_25 e = .conflict ↔ conflictFacts check_9ab3ca9b6267_25 e :=
  conflict_iff check_9ab3ca9b6267_25 e
example : tests check_9ab3ca9b6267_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十九条（节选）　拟作为居民住宅区、学校、幼儿园、医院、养老院、疗养院等用地的地块，在实施修复时原则上不得选用需要实施后期管理的修复方案。
直接禁止行为
-/
def check_0a2b1f5bf235_49 : Rule := ⟨.direct, "拟作为居民住宅区、学校、幼儿园、医院、养老院、疗养院等用地的地块，在实施修复时原则上", "", "选用需要实施后期管理的修复方案"⟩
theorem rule_0a2b1f5bf235_49 (e : Evidence) :
    review check_0a2b1f5bf235_49 e = .conflict ↔ conflictFacts check_0a2b1f5bf235_49 e :=
  conflict_iff check_0a2b1f5bf235_49 e
example : tests check_0a2b1f5bf235_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十条（节选）　开发利用山地丘陵等山体资源，不得造成地质地貌和生态环境的破坏。
直接禁止行为
-/
def check_e47db444bd04_20 : Rule := ⟨.direct, "开发利用山地丘陵等山体资源，", "", "造成地质地貌和生态环境的破坏"⟩
theorem rule_e47db444bd04_20 (e : Evidence) :
    review check_e47db444bd04_20 e = .conflict ↔ conflictFacts check_e47db444bd04_20 e :=
  conflict_iff check_e47db444bd04_20 e
example : tests check_e47db444bd04_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十九条（节选）　在地质遗迹保护区内不得修建与地质遗迹保护无关的建筑设施。
直接禁止行为
-/
def check_e47db444bd04_29 : Rule := ⟨.direct, "在地质遗迹保护区内", "", "修建与地质遗迹保护无关的建筑设施"⟩
theorem rule_e47db444bd04_29 (e : Evidence) :
    review check_e47db444bd04_29 e = .conflict ↔ conflictFacts check_e47db444bd04_29 e :=
  conflict_iff check_e47db444bd04_29 e
example : tests check_e47db444bd04_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十二条（节选）　用户不得擅自转供城乡公共供水或者将居民生活饮用水改作其他用水。
擅自行为限制
-/
def check_447d787a3cf1_42 : Rule := ⟨.unilateral, "用户", "擅自", "转供城乡公共供水或者将居民生活饮用水改作其他用水"⟩
theorem rule_447d787a3cf1_42 (e : Evidence) :
    review check_447d787a3cf1_42 e = .conflict ↔ conflictFacts check_447d787a3cf1_42 e :=
  conflict_iff check_447d787a3cf1_42 e
example : tests check_447d787a3cf1_42 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十四条（节选）　禁止使用不符合标准、规范的供水设备、供水管材和用水器具。
直接禁止行为
-/
def check_447d787a3cf1_44 : Rule := ⟨.direct, "", "", "使用不符合标准、规范的供水设备、供水管材和用水器具"⟩
theorem rule_447d787a3cf1_44 (e : Evidence) :
    review check_447d787a3cf1_44 e = .conflict ↔ conflictFacts check_447d787a3cf1_44 e :=
  conflict_iff check_447d787a3cf1_44 e
example : tests check_447d787a3cf1_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十七条（节选）　禁止使用国家明令淘汰的技术、工艺、设备和产品。
直接禁止行为
-/
def check_447d787a3cf1_47 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的技术、工艺、设备和产品"⟩
theorem rule_447d787a3cf1_47 (e : Evidence) :
    review check_447d787a3cf1_47 e = .conflict ↔ conflictFacts check_447d787a3cf1_47 e :=
  conflict_iff check_447d787a3cf1_47 e
example : tests check_447d787a3cf1_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十一条（节选）　国土空间、城市绿地系统规划确定的绿地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_bb839f39828d_11 : Rule := ⟨.unilateral, "国土空间、城市绿地系统规划确定的绿地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_bb839f39828d_11 (e : Evidence) :
    review check_bb839f39828d_11 e = .conflict ↔ conflictFacts check_bb839f39828d_11 e :=
  conflict_iff check_bb839f39828d_11 e
example : tests check_bb839f39828d_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十二条（节选）　禁止无排污许可证或者不按照排污许可证规定的排放标准、排放总量控制指标以及其他要求排放大气污染物。
直接禁止行为
-/
def check_30fd59594ff7_12 : Rule := ⟨.direct, "", "", "无排污许可证或者不按照排污许可证规定的排放标准、排放总量控制指标以及其他要求排放大气污染物"⟩
theorem rule_30fd59594ff7_12 (e : Evidence) :
    review check_30fd59594ff7_12 e = .conflict ↔ conflictFacts check_30fd59594ff7_12 e :=
  conflict_iff check_30fd59594ff7_12 e
example : tests check_30fd59594ff7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十九条（节选）　高污染燃料禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_30fd59594ff7_29 : Rule := ⟨.direct, "高污染燃料禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_30fd59594ff7_29 (e : Evidence) :
    review check_30fd59594ff7_29 e = .conflict ↔ conflictFacts check_30fd59594ff7_29 e :=
  conflict_iff check_30fd59594ff7_29 e
example : tests check_30fd59594ff7_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十六条（节选）　禁止直接排放有毒有害大气污染物。
直接禁止行为
-/
def check_30fd59594ff7_36 : Rule := ⟨.direct, "", "", "直接排放有毒有害大气污染物"⟩
theorem rule_30fd59594ff7_36 (e : Evidence) :
    review check_30fd59594ff7_36 e = .conflict ↔ conflictFacts check_30fd59594ff7_36 e :=
  conflict_iff check_30fd59594ff7_36 e
example : tests check_30fd59594ff7_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_30fd59594ff7_60 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_30fd59594ff7_60 (e : Evidence) :
    review check_30fd59594ff7_60 e = .conflict ↔ conflictFacts check_30fd59594ff7_60 e :=
  conflict_iff check_30fd59594ff7_60 e
example : tests check_30fd59594ff7_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十二条（节选）　在学校、医院、居民住宅区以及公共场所等人口集中区域周边，禁止设置畜禽养殖场、屠宰场（厂）。
直接禁止行为
-/
def check_30fd59594ff7_62 : Rule := ⟨.direct, "在学校、医院、居民住宅区以及公共场所等人口集中区域周边，", "", "设置畜禽养殖场、屠宰场（厂）"⟩
theorem rule_30fd59594ff7_62 (e : Evidence) :
    review check_30fd59594ff7_62 e = .conflict ↔ conflictFacts check_30fd59594ff7_62 e :=
  conflict_iff check_30fd59594ff7_62 e
example : tests check_30fd59594ff7_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十九条（节选）　鼓励太湖流域的企业事业单位和其他生产经营者向流域外转让排污权，禁止从太湖流域外向流域内转让排污权。
直接禁止行为
-/
def check_f5c26ac4078e_29 : Rule := ⟨.direct, "鼓励太湖流域的企业事业单位和其他生产经营者向流域外转让排污权，", "", "从太湖流域外向流域内转让排污权"⟩
theorem rule_f5c26ac4078e_29 (e : Evidence) :
    review check_f5c26ac4078e_29 e = .conflict ↔ conflictFacts check_f5c26ac4078e_29 e :=
  conflict_iff check_f5c26ac4078e_29 e
example : tests check_f5c26ac4078e_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十五条（节选）　禁止向水体倾倒垃圾及其他污染物。
直接禁止行为
-/
def check_7cb34833cf75_15 : Rule := ⟨.direct, "", "", "向水体倾倒垃圾及其他污染物"⟩
theorem rule_7cb34833cf75_15 (e : Evidence) :
    review check_7cb34833cf75_15 e = .conflict ↔ conflictFacts check_7cb34833cf75_15 e :=
  conflict_iff check_7cb34833cf75_15 e
example : tests check_7cb34833cf75_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十八条（节选）　不得建设破坏景观、危害安全、污染环境、影响防洪和降低水功能区水质、妨碍游览的项目和设施。
直接禁止行为
-/
def check_7cb34833cf75_28 : Rule := ⟨.direct, "", "", "建设破坏景观、危害安全、污染环境、影响防洪和降低水功能区水质、妨碍游览的项目和设施"⟩
theorem rule_7cb34833cf75_28 (e : Evidence) :
    review check_7cb34833cf75_28 e = .conflict ↔ conflictFacts check_7cb34833cf75_28 e :=
  conflict_iff check_7cb34833cf75_28 e
example : tests check_7cb34833cf75_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十三条（节选）　对因见义勇为负伤人员，用人单位不得降低其医疗期间的工资福利待遇。
直接禁止行为
-/
def check_2e4bcff4c1f2_33 : Rule := ⟨.direct, "对因见义勇为负伤人员，用人单位", "", "降低其医疗期间的工资福利待遇"⟩
theorem rule_2e4bcff4c1f2_33 (e : Evidence) :
    review check_2e4bcff4c1f2_33 e = .conflict ↔ conflictFacts check_2e4bcff4c1f2_33 e :=
  conflict_iff check_2e4bcff4c1f2_33 e
example : tests check_2e4bcff4c1f2_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十二条（节选）　见义勇为基金会的财产及其他收入受法律保护，任何单位和个人不得私分、侵占、挪用。
直接禁止行为
-/
def check_2e4bcff4c1f2_42 : Rule := ⟨.direct, "见义勇为基金会的财产及其他收入受法律保护，任何单位和个人", "", "私分、侵占、挪用"⟩
theorem rule_2e4bcff4c1f2_42 (e : Evidence) :
    review check_2e4bcff4c1f2_42 e = .conflict ↔ conflictFacts check_2e4bcff4c1f2_42 e :=
  conflict_iff check_2e4bcff4c1f2_42 e
example : tests check_2e4bcff4c1f2_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十九条（节选）　禁止在寺观教堂外利用投影、灯光或者其他手段营造大型露天宗教造像效果的图像、影像。
直接禁止行为
-/
def check_35d9f85b351c_39 : Rule := ⟨.direct, "", "", "在寺观教堂外利用投影、灯光或者其他手段营造大型露天宗教造像效果的图像、影像"⟩
theorem rule_35d9f85b351c_39 (e : Evidence) :
    review check_35d9f85b351c_39 e = .conflict ↔ conflictFacts check_35d9f85b351c_39 e :=
  conflict_iff check_35d9f85b351c_39 e
example : tests check_35d9f85b351c_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十条（节选）　其他组织或者个人在对外经济、文化、科技、教育、卫生、体育、旅游等合作、交流活动中不得接受附加的宗教条件。
直接禁止行为
-/
def check_35d9f85b351c_50 : Rule := ⟨.direct, "其他组织或者个人在对外经济、文化、科技、教育、卫生、体育、旅游等合作、交流活动中", "", "接受附加的宗教条件"⟩
theorem rule_35d9f85b351c_50 (e : Evidence) :
    review check_35d9f85b351c_50 e = .conflict ↔ conflictFacts check_35d9f85b351c_50 e :=
  conflict_iff check_35d9f85b351c_50 e
example : tests check_35d9f85b351c_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十八条（节选）　禁止经营、销售境外旧服装。
直接禁止行为
-/
def check_2393661c19f3_18 : Rule := ⟨.direct, "", "", "经营、销售境外旧服装"⟩
theorem rule_2393661c19f3_18 (e : Evidence) :
    review check_2393661c19f3_18 e = .conflict ↔ conflictFacts check_2393661c19f3_18 e :=
  conflict_iff check_2393661c19f3_18 e
example : tests check_2393661c19f3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十条（节选）　任何单位或者个人未经当地卫生行政部门许可，不得开展性病诊治业务。
须事先办理手续
-/
def check_2393661c19f3_30 : Rule := ⟨.prior .procedure, "任何单位或者个人未经当地卫生行政部门许可，", "未经当地卫生行政部门许可", "开展性病诊治业务"⟩
theorem rule_2393661c19f3_30 (e : Evidence) :
    review check_2393661c19f3_30 e = .conflict ↔ conflictFacts check_2393661c19f3_30 e :=
  conflict_iff check_2393661c19f3_30 e
example : tests check_2393661c19f3_30 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十二条（节选）　专业技术岗位不得安排非专业技术人员。
直接禁止行为
-/
def check_ca67efd60384_12 : Rule := ⟨.direct, "专业技术岗位", "", "安排非专业技术人员"⟩
theorem rule_ca67efd60384_12 (e : Evidence) :
    review check_ca67efd60384_12 e = .conflict ↔ conflictFacts check_ca67efd60384_12 e :=
  conflict_iff check_ca67efd60384_12 e
example : tests check_ca67efd60384_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十二条（节选）　国家依法保护归侨、侨眷与境外亲友的正常联系和往来，任何组织或者个人不得非法限制和干涉。
直接禁止行为
-/
def check_1b8f62231854_22 : Rule := ⟨.direct, "国家依法保护归侨、侨眷与境外亲友的正常联系和往来，任何组织或者个人", "", "非法限制和干涉"⟩
theorem rule_1b8f62231854_22 (e : Evidence) :
    review check_1b8f62231854_22 e = .conflict ↔ conflictFacts check_1b8f62231854_22 e :=
  conflict_iff check_1b8f62231854_22 e
example : tests check_1b8f62231854_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十条（节选）　禁止破坏古树名木和珍贵树木及其生存的自然环境。
直接禁止行为
-/
def check_00d744c7fbe9_30 : Rule := ⟨.direct, "", "", "破坏古树名木和珍贵树木及其生存的自然环境"⟩
theorem rule_00d744c7fbe9_30 (e : Evidence) :
    review check_00d744c7fbe9_30 e = .conflict ↔ conflictFacts check_00d744c7fbe9_30 e :=
  conflict_iff check_00d744c7fbe9_30 e
example : tests check_00d744c7fbe9_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十六条（节选）　外国人在本省境内未经主管机关批准不得参加我国公民举行的集会、游行、示威。
须事先取得批准
-/
def check_222e627e9f62_26 : Rule := ⟨.prior .approval, "外国人在本省境内未经主管机关批准", "未经主管机关批准", "参加我国公民举行的集会、游行、示威"⟩
theorem rule_222e627e9f62_26 (e : Evidence) :
    review check_222e627e9f62_26 e = .conflict ↔ conflictFacts check_222e627e9f62_26 e :=
  conflict_iff check_222e627e9f62_26 e
example : tests check_222e627e9f62_26 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十六条（节选）　开展家庭教育指导不得收取费用。
直接禁止行为
-/
def check_fe8beeab724c_26 : Rule := ⟨.direct, "开展家庭教育指导", "", "收取费用"⟩
theorem rule_fe8beeab724c_26 (e : Evidence) :
    review check_fe8beeab724c_26 e = .conflict ↔ conflictFacts check_fe8beeab724c_26 e :=
  conflict_iff check_fe8beeab724c_26 e
example : tests check_fe8beeab724c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十七条（节选）　用人单位招用人员，不得因户籍对劳动者就业设置歧视性限制。
直接禁止行为
-/
def check_496d2491ef89_47 : Rule := ⟨.direct, "用人单位招用人员，", "", "因户籍对劳动者就业设置歧视性限制"⟩
theorem rule_496d2491ef89_47 (e : Evidence) :
    review check_496d2491ef89_47 e = .conflict ↔ conflictFacts check_496d2491ef89_47 e :=
  conflict_iff check_496d2491ef89_47 e
example : tests check_496d2491ef89_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十条（节选）　广播电视站不得出租、转让、承包。
直接禁止行为
-/
def check_5d84512d94fc_10 : Rule := ⟨.direct, "广播电视站", "", "出租、转让、承包"⟩
theorem rule_5d84512d94fc_10 (e : Evidence) :
    review check_5d84512d94fc_10 e = .conflict ↔ conflictFacts check_5d84512d94fc_10 e :=
  conflict_iff check_5d84512d94fc_10 e
example : tests check_5d84512d94fc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十三条（节选）　发包人不得任意压缩合理工期。
直接禁止行为
-/
def check_1c8035c2d78a_33 : Rule := ⟨.direct, "发包人", "", "任意压缩合理工期"⟩
theorem rule_1c8035c2d78a_33 (e : Evidence) :
    review check_1c8035c2d78a_33 e = .conflict ↔ conflictFacts check_1c8035c2d78a_33 e :=
  conflict_iff check_1c8035c2d78a_33 e
example : tests check_1c8035c2d78a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第十七条（节选）　禁止生产和销售过度包装的商品。
直接禁止行为
-/
def check_e3de8dab7a2d_17 : Rule := ⟨.direct, "", "", "生产和销售过度包装的商品"⟩
theorem rule_e3de8dab7a2d_17 (e : Evidence) :
    review check_e3de8dab7a2d_17 e = .conflict ↔ conflictFacts check_e3de8dab7a2d_17 e :=
  conflict_iff check_e3de8dab7a2d_17 e
example : tests check_e3de8dab7a2d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十六条（节选）　超市、商场、集贸市场等商品零售场所不得销售、无偿或者变相无偿提供不可降解的塑料购物袋。
直接禁止行为
-/
def check_e3de8dab7a2d_26 : Rule := ⟨.direct, "超市、商场、集贸市场等商品零售场所", "", "销售、无偿或者变相无偿提供不可降解的塑料购物袋"⟩
theorem rule_e3de8dab7a2d_26 (e : Evidence) :
    review check_e3de8dab7a2d_26 e = .conflict ↔ conflictFacts check_e3de8dab7a2d_26 e :=
  conflict_iff check_e3de8dab7a2d_26 e
example : tests check_e3de8dab7a2d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_1baaeea07f40_10 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_1baaeea07f40_10 (e : Evidence) :
    review check_1baaeea07f40_10 e = .conflict ↔ conflictFacts check_1baaeea07f40_10 e :=
  conflict_iff check_1baaeea07f40_10 e
example : tests check_1baaeea07f40_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十六条（节选）　禁止利用志愿服务标志进行非法活动、营利性活动以及其他与志愿服务无关的活动。
直接禁止行为
-/
def check_1baaeea07f40_26 : Rule := ⟨.direct, "", "", "利用志愿服务标志进行非法活动、营利性活动以及其他与志愿服务无关的活动"⟩
theorem rule_1baaeea07f40_26 (e : Evidence) :
    review check_1baaeea07f40_26 e = .conflict ↔ conflictFacts check_1baaeea07f40_26 e :=
  conflict_iff check_1baaeea07f40_26 e
example : tests check_1baaeea07f40_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十九条（节选）　单位负责人为同一人或者存在控股、管理关系的不同单位，不得参加同一标段投标或者未划分标段的同一招标项目投标。
直接禁止行为
-/
def check_1f012bf1d8d5_39 : Rule := ⟨.direct, "单位负责人为同一人或者存在控股、管理关系的不同单位，", "", "参加同一标段投标或者未划分标段的同一招标项目投标"⟩
theorem rule_1f012bf1d8d5_39 (e : Evidence) :
    review check_1f012bf1d8d5_39 e = .conflict ↔ conflictFacts check_1f012bf1d8d5_39 e :=
  conflict_iff check_1f012bf1d8d5_39 e
example : tests check_1f012bf1d8d5_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四十三条（节选）　以联合体形式投标的，联合体各方不得再以自己名义单独或者参加其他联合体在同一标段中投标或者未划分标段的同一招标项目投标。
直接禁止行为
-/
def check_1f012bf1d8d5_43 : Rule := ⟨.direct, "以联合体形式投标的，联合体各方", "", "再以自己名义单独或者参加其他联合体在同一标段中投标或者未划分标段的同一招标项目投标"⟩
theorem rule_1f012bf1d8d5_43 (e : Evidence) :
    review check_1f012bf1d8d5_43 e = .conflict ↔ conflictFacts check_1f012bf1d8d5_43 e :=
  conflict_iff check_1f012bf1d8d5_43 e
example : tests check_1f012bf1d8d5_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六十二条（节选）　没有法律、行政法规、地方性法规的依据，政府规章、行政规范性文件不得设定减损公民、非法人组织或者自然人权利或者增加其义务的规范。
直接禁止行为
-/
def check_1f012bf1d8d5_62 : Rule := ⟨.direct, "没有法律、行政法规、地方性法规的依据，政府规章、行政规范性文件", "", "设定减损公民、非法人组织或者自然人权利或者增加其义务的规范"⟩
theorem rule_1f012bf1d8d5_62 (e : Evidence) :
    review check_1f012bf1d8d5_62 e = .conflict ↔ conflictFacts check_1f012bf1d8d5_62 e :=
  conflict_iff check_1f012bf1d8d5_62 e
example : tests check_1f012bf1d8d5_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六十三条（节选）　信用评价标准不得违反公平竞争原则和全国统一大市场建设要求。
直接禁止行为
-/
def check_1f012bf1d8d5_63 : Rule := ⟨.direct, "信用评价标准", "", "违反公平竞争原则和全国统一大市场建设要求"⟩
theorem rule_1f012bf1d8d5_63 (e : Evidence) :
    review check_1f012bf1d8d5_63 e = .conflict ↔ conflictFacts check_1f012bf1d8d5_63 e :=
  conflict_iff check_1f012bf1d8d5_63 e
example : tests check_1f012bf1d8d5_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十五条（节选）　禁止通过误导、欺诈、胁迫等方式处理个人信息。
直接禁止行为
-/
def check_fbaa91550a49_65 : Rule := ⟨.direct, "", "", "通过误导、欺诈、胁迫等方式处理个人信息"⟩
theorem rule_fbaa91550a49_65 (e : Evidence) :
    review check_fbaa91550a49_65 e = .conflict ↔ conflictFacts check_fbaa91550a49_65 e :=
  conflict_iff check_fbaa91550a49_65 e
example : tests check_fbaa91550a49_65 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十一条（节选）　导游证、领队证仅限本人使用，不得涂改、出借或者出租。
直接禁止行为
-/
def check_744ed1c0d3b9_41 : Rule := ⟨.direct, "导游证、领队证仅限本人使用，", "", "涂改、出借或者出租"⟩
theorem rule_744ed1c0d3b9_41 (e : Evidence) :
    review check_744ed1c0d3b9_41 e = .conflict ↔ conflictFacts check_744ed1c0d3b9_41 e :=
  conflict_iff check_744ed1c0d3b9_41 e
example : tests check_744ed1c0d3b9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第十六条（节选）　父母或者其他监护人不得因未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务。
直接禁止行为
-/
def check_46d6ebc11c89_16 : Rule := ⟨.direct, "父母或者其他监护人", "", "因未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务"⟩
theorem rule_46d6ebc11c89_16 (e : Evidence) :
    review check_46d6ebc11c89_16 e = .conflict ↔ conflictFacts check_46d6ebc11c89_16 e :=
  conflict_iff check_46d6ebc11c89_16 e
example : tests check_46d6ebc11c89_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十三条（节选）　从事机动车、非道路移动机械现场检测、遥感监测的机构及其负责人对检测数据的真实性和准确性负责，不得出具虚假检测报告。
直接禁止行为
-/
def check_8efdf5b0b9d4_33 : Rule := ⟨.direct, "从事机动车、非道路移动机械现场检测、遥感监测的机构及其负责人对检测数据的真实性和准确性负责，", "", "出具虚假检测报告"⟩
theorem rule_8efdf5b0b9d4_33 (e : Evidence) :
    review check_8efdf5b0b9d4_33 e = .conflict ↔ conflictFacts check_8efdf5b0b9d4_33 e :=
  conflict_iff check_8efdf5b0b9d4_33 e
example : tests check_8efdf5b0b9d4_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第五条（节选）　核事故预防和应急设施、设备依法受到保护，不得侵占、破坏。
直接禁止行为
-/
def check_933d4736365f_5 : Rule := ⟨.direct, "核事故预防和应急设施、设备依法受到保护，", "", "侵占、破坏"⟩
theorem rule_933d4736365f_5 (e : Evidence) :
    review check_933d4736365f_5 e = .conflict ↔ conflictFacts check_933d4736365f_5 e :=
  conflict_iff check_933d4736365f_5 e
example : tests check_933d4736365f_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十八条（节选）　约定不得违反法律、行政法规的强制性规定。
直接禁止行为
-/
def check_b8e7e3acf88d_18 : Rule := ⟨.direct, "约定", "", "违反法律、行政法规的强制性规定"⟩
theorem rule_b8e7e3acf88d_18 (e : Evidence) :
    review check_b8e7e3acf88d_18 e = .conflict ↔ conflictFacts check_b8e7e3acf88d_18 e :=
  conflict_iff check_b8e7e3acf88d_18 e
example : tests check_b8e7e3acf88d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十五条（节选）　检验检测设备的供应商、代理商或者维护保养单位，不得协助检验检测机构以修改设备及配套软件参数的方式篡改、伪造检验检测数据。
直接禁止行为
-/
def check_b8e7e3acf88d_25 : Rule := ⟨.direct, "检验检测设备的供应商、代理商或者维护保养单位，", "", "协助检验检测机构以修改设备及配套软件参数的方式篡改、伪造检验检测数据"⟩
theorem rule_b8e7e3acf88d_25 (e : Evidence) :
    review check_b8e7e3acf88d_25 e = .conflict ↔ conflictFacts check_b8e7e3acf88d_25 e :=
  conflict_iff check_b8e7e3acf88d_25 e
example : tests check_b8e7e3acf88d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第二条（节选）　禁止通过大众传播媒介或者其他方式贬低损害残疾人人格。
直接禁止行为
-/
def check_fa87354493a0_2 : Rule := ⟨.direct, "", "", "通过大众传播媒介或者其他方式贬低损害残疾人人格"⟩
theorem rule_fa87354493a0_2 (e : Evidence) :
    review check_fa87354493a0_2 e = .conflict ↔ conflictFacts check_fa87354493a0_2 e :=
  conflict_iff check_fa87354493a0_2 e
example : tests check_fa87354493a0_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十三条（节选）　禁止在公墓以外的区域建造坟墓。
直接禁止行为
-/
def check_13b1277af2ef_13 : Rule := ⟨.direct, "", "", "在公墓以外的区域建造坟墓"⟩
theorem rule_13b1277af2ef_13 (e : Evidence) :
    review check_13b1277af2ef_13 e = .conflict ↔ conflictFacts check_13b1277af2ef_13 e :=
  conflict_iff check_13b1277af2ef_13 e
example : tests check_13b1277af2ef_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十一条（节选）　任何单位及个人，不得擅自改变或阻挠以上方案的执行。
擅自行为限制
-/
def check_09d692cefa33_21 : Rule := ⟨.unilateral, "任何单位及个人，", "擅自", "改变或阻挠以上方案的执行"⟩
theorem rule_09d692cefa33_21 (e : Evidence) :
    review check_09d692cefa33_21 e = .conflict ↔ conflictFacts check_09d692cefa33_21 e :=
  conflict_iff check_09d692cefa33_21 e
example : tests check_09d692cefa33_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十二条（节选）　新工业区、新住宅区在新的防洪排涝工程系统建成以前，不得任意打乱、堵塞、填毁原有的防洪、排涝水系。
直接禁止行为
-/
def check_09d692cefa33_22 : Rule := ⟨.direct, "新工业区、新住宅区在新的防洪排涝工程系统建成以前，", "", "任意打乱、堵塞、填毁原有的防洪、排涝水系"⟩
theorem rule_09d692cefa33_22 (e : Evidence) :
    review check_09d692cefa33_22 e = .conflict ↔ conflictFacts check_09d692cefa33_22 e :=
  conflict_iff check_09d692cefa33_22 e
example : tests check_09d692cefa33_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十五条（节选）　不得违反法律、法规的规定从事取土、挖砂、采石等可能造成水土流失的活动。
直接禁止行为
-/
def check_b711265250c9_15 : Rule := ⟨.direct, "", "", "违反法律、法规的规定从事取土、挖砂、采石等可能造成水土流失的活动"⟩
theorem rule_b711265250c9_15 (e : Evidence) :
    review check_b711265250c9_15 e = .conflict ↔ conflictFacts check_b711265250c9_15 e :=
  conflict_iff check_b711265250c9_15 e
example : tests check_b711265250c9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十六条（节选）　城镇建设和发展不得占用水库管理范围。
直接禁止行为
-/
def check_d62f180aa3a4_26 : Rule := ⟨.direct, "城镇建设和发展", "", "占用水库管理范围"⟩
theorem rule_d62f180aa3a4_26 (e : Evidence) :
    review check_d62f180aa3a4_26 e = .conflict ↔ conflictFacts check_d62f180aa3a4_26 e :=
  conflict_iff check_d62f180aa3a4_26 e
example : tests check_d62f180aa3a4_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十一条（节选）　禁止工业企业、宾馆、餐饮、洗涤等企业事业单位以及个人使用各类含磷洗涤用品。
直接禁止行为
-/
def check_68c7c935e7ba_21 : Rule := ⟨.direct, "", "", "工业企业、宾馆、餐饮、洗涤等企业事业单位以及个人使用各类含磷洗涤用品"⟩
theorem rule_68c7c935e7ba_21 (e : Evidence) :
    review check_68c7c935e7ba_21 e = .conflict ↔ conflictFacts check_68c7c935e7ba_21 e :=
  conflict_iff check_68c7c935e7ba_21 e
example : tests check_68c7c935e7ba_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十六条（节选）　禁止向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_68c7c935e7ba_46 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_68c7c935e7ba_46 (e : Evidence) :
    review check_68c7c935e7ba_46 e = .conflict ↔ conflictFacts check_68c7c935e7ba_46 e :=
  conflict_iff check_68c7c935e7ba_46 e
example : tests check_68c7c935e7ba_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十四条（节选）　任何单位和个人从事开发利用水资源的活动以及向水体排污，不得影响水功能区确定的保护目标。
直接禁止行为
-/
def check_2ec49ccdef84_24 : Rule := ⟨.direct, "任何单位和个人从事开发利用水资源的活动以及向水体排污，", "", "影响水功能区确定的保护目标"⟩
theorem rule_2ec49ccdef84_24 (e : Evidence) :
    review check_2ec49ccdef84_24 e = .conflict ↔ conflictFacts check_2ec49ccdef84_24 e :=
  conflict_iff check_2ec49ccdef84_24 e
example : tests check_2ec49ccdef84_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三十条（节选）　禁止向废井、废坑、裂隙和溶洞排放、倾倒有害的污水和其他废弃物。
直接禁止行为
-/
def check_2ec49ccdef84_30 : Rule := ⟨.direct, "", "", "向废井、废坑、裂隙和溶洞排放、倾倒有害的污水和其他废弃物"⟩
theorem rule_2ec49ccdef84_30 (e : Evidence) :
    review check_2ec49ccdef84_30 e = .conflict ↔ conflictFacts check_2ec49ccdef84_30 e :=
  conflict_iff check_2ec49ccdef84_30 e
example : tests check_2ec49ccdef84_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三十八条（节选）　不得擅自拆除、更换取水计量设施。
擅自行为限制
-/
def check_2ec49ccdef84_38 : Rule := ⟨.unilateral, "", "擅自", "拆除、更换取水计量设施"⟩
theorem rule_2ec49ccdef84_38 (e : Evidence) :
    review check_2ec49ccdef84_38 e = .conflict ↔ conflictFacts check_2ec49ccdef84_38 e :=
  conflict_iff check_2ec49ccdef84_38 e
example : tests check_2ec49ccdef84_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第二十五条（节选）　禁止围垦河道。
直接禁止行为
-/
def check_8acff79b0580_25 : Rule := ⟨.direct, "", "", "围垦河道"⟩
theorem rule_8acff79b0580_25 (e : Evidence) :
    review check_8acff79b0580_25 e = .conflict ↔ conflictFacts check_8acff79b0580_25 e :=
  conflict_iff check_8acff79b0580_25 e
example : tests check_8acff79b0580_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第二十六条（节选）　禁止填堵、覆盖河道。
直接禁止行为
-/
def check_8acff79b0580_26 : Rule := ⟨.direct, "", "", "填堵、覆盖河道"⟩
theorem rule_8acff79b0580_26 (e : Evidence) :
    review check_8acff79b0580_26 e = .conflict ↔ conflictFacts check_8acff79b0580_26 e :=
  conflict_iff check_8acff79b0580_26 e
example : tests check_8acff79b0580_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第二十八条（节选）　禁止在涵、闸、泵站、水电站安全警戒区内从事渔业养殖、捕（钓）鱼、停泊船舶、建设水上设施。
直接禁止行为
-/
def check_8acff79b0580_28 : Rule := ⟨.direct, "", "", "在涵、闸、泵站、水电站安全警戒区内从事渔业养殖、捕（钓）鱼、停泊船舶、建设水上设施"⟩
theorem rule_8acff79b0580_28 (e : Evidence) :
    review check_8acff79b0580_28 e = .conflict ↔ conflictFacts check_8acff79b0580_28 e :=
  conflict_iff check_8acff79b0580_28 e
example : tests check_8acff79b0580_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十五条（节选）　采砂船舶、机具不得在禁采区内滞留；
直接禁止行为
-/
def check_8acff79b0580_45 : Rule := ⟨.direct, "采砂船舶、机具", "", "在禁采区内滞留"⟩
theorem rule_8acff79b0580_45 (e : Evidence) :
    review check_8acff79b0580_45 e = .conflict ↔ conflictFacts check_8acff79b0580_45 e :=
  conflict_iff check_8acff79b0580_45 e
example : tests check_8acff79b0580_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第十七条（节选）　禁止在洪泽湖蓄水范围内开展圩区建设。
直接禁止行为
-/
def check_5e510dac9013_17 : Rule := ⟨.direct, "", "", "在洪泽湖蓄水范围内开展圩区建设"⟩
theorem rule_5e510dac9013_17 (e : Evidence) :
    review check_5e510dac9013_17 e = .conflict ↔ conflictFacts check_5e510dac9013_17 e :=
  conflict_iff check_5e510dac9013_17 e
example : tests check_5e510dac9013_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十八条（节选）　无船名船号、无船舶证书、无船籍港的船舶和住家船、餐饮船不得进入洪泽湖保护范围。
直接禁止行为
-/
def check_5e510dac9013_38 : Rule := ⟨.direct, "无船名船号、无船舶证书、无船籍港的船舶和住家船、餐饮船", "", "进入洪泽湖保护范围"⟩
theorem rule_5e510dac9013_38 (e : Evidence) :
    review check_5e510dac9013_38 e = .conflict ↔ conflictFacts check_5e510dac9013_38 e :=
  conflict_iff check_5e510dac9013_38 e
example : tests check_5e510dac9013_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十九条（节选）　禁止在洪泽湖保护范围和入湖河道管理范围内倾倒、填埋、堆放、贮存、弃置、处理固体废物和其他污染物。
直接禁止行为
-/
def check_5e510dac9013_39 : Rule := ⟨.direct, "", "", "在洪泽湖保护范围和入湖河道管理范围内倾倒、填埋、堆放、贮存、弃置、处理固体废物和其他污染物"⟩
theorem rule_5e510dac9013_39 (e : Evidence) :
    review check_5e510dac9013_39 e = .conflict ↔ conflictFacts check_5e510dac9013_39 e :=
  conflict_iff check_5e510dac9013_39 e
example : tests check_5e510dac9013_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十四条（节选）　禁止在沿海陆域建设不符合国家产业政策的化学制浆造纸、化工、印染、制革、电镀、酿造、炼油、岸边冲滩拆船及其他严重污染海洋环境的生产项目。
直接禁止行为
-/
def check_aed9ba28e3b9_24 : Rule := ⟨.direct, "", "", "在沿海陆域建设不符合国家产业政策的化学制浆造纸、化工、印染、制革、电镀、酿造、炼油、岸边冲滩拆船及其他严重污染海洋环境的生产项目"⟩
theorem rule_aed9ba28e3b9_24 (e : Evidence) :
    review check_aed9ba28e3b9_24 e = .conflict ↔ conflictFacts check_aed9ba28e3b9_24 e :=
  conflict_iff check_aed9ba28e3b9_24 e
example : tests check_aed9ba28e3b9_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十三条（节选）　禁止违反用电安全要求私拉电线和插座为电动汽车、电动自行车充电。
直接禁止行为
-/
def check_01a9c73ee46d_53 : Rule := ⟨.direct, "", "", "违反用电安全要求私拉电线和插座为电动汽车、电动自行车充电"⟩
theorem rule_01a9c73ee46d_53 (e : Evidence) :
    review check_01a9c73ee46d_53 e = .conflict ↔ conflictFacts check_01a9c73ee46d_53 e :=
  conflict_iff check_01a9c73ee46d_53 e
example : tests check_01a9c73ee46d_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十一条（节选）　禁止在湖泊、河道内围堤筑坝。
直接禁止行为
-/
def check_9467bd115ba2_11 : Rule := ⟨.direct, "", "", "在湖泊、河道内围堤筑坝"⟩
theorem rule_9467bd115ba2_11 (e : Evidence) :
    review check_9467bd115ba2_11 e = .conflict ↔ conflictFacts check_9467bd115ba2_11 e :=
  conflict_iff check_9467bd115ba2_11 e
example : tests check_9467bd115ba2_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十四条（节选）　禁止炸鱼、毒鱼、电鱼。
直接禁止行为
-/
def check_9467bd115ba2_24 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电鱼"⟩
theorem rule_9467bd115ba2_24 (e : Evidence) :
    review check_9467bd115ba2_24 e = .conflict ↔ conflictFacts check_9467bd115ba2_24 e :=
  conflict_iff check_9467bd115ba2_24 e
example : tests check_9467bd115ba2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十九条（节选）　禁止生产、销售禁用的鱼药、伪劣的鱼药和有毒有害的饲料、饲料添加剂、添加剂预混合饲料。
直接禁止行为
-/
def check_9467bd115ba2_29 : Rule := ⟨.direct, "", "", "生产、销售禁用的鱼药、伪劣的鱼药和有毒有害的饲料、饲料添加剂、添加剂预混合饲料"⟩
theorem rule_9467bd115ba2_29 (e : Evidence) :
    review check_9467bd115ba2_29 e = .conflict ↔ conflictFacts check_9467bd115ba2_29 e :=
  conflict_iff check_9467bd115ba2_29 e
example : tests check_9467bd115ba2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第十六条（节选）　城镇建设和发展不得占用湖泊。
直接禁止行为
-/
def check_d6e230d5e98c_16 : Rule := ⟨.direct, "城镇建设和发展", "", "占用湖泊"⟩
theorem rule_d6e230d5e98c_16 (e : Evidence) :
    review check_d6e230d5e98c_16 e = .conflict ↔ conflictFacts check_d6e230d5e98c_16 e :=
  conflict_iff check_d6e230d5e98c_16 e
example : tests check_d6e230d5e98c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十四条（节选）　禁止在地下或者半地下建筑物内、高层建筑内使用瓶装燃气。
直接禁止行为
-/
def check_bd58f25bb91e_34 : Rule := ⟨.direct, "", "", "在地下或者半地下建筑物内、高层建筑内使用瓶装燃气"⟩
theorem rule_bd58f25bb91e_34 (e : Evidence) :
    review check_bd58f25bb91e_34 e = .conflict ↔ conflictFacts check_bd58f25bb91e_34 e :=
  conflict_iff check_bd58f25bb91e_34 e
example : tests check_bd58f25bb91e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十六条（节选）　禁止设置自动售烟机。
直接禁止行为
-/
def check_2229c3ad0e74_36 : Rule := ⟨.direct, "", "", "设置自动售烟机"⟩
theorem rule_2229c3ad0e74_36 (e : Evidence) :
    review check_2229c3ad0e74_36 e = .conflict ↔ conflictFacts check_2229c3ad0e74_36 e :=
  conflict_iff check_2229c3ad0e74_36 e
example : tests check_2229c3ad0e74_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十六条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_1d40a7474914_16 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_1d40a7474914_16 (e : Evidence) :
    review check_1d40a7474914_16 e = .conflict ↔ conflictFacts check_1d40a7474914_16 e :=
  conflict_iff check_1d40a7474914_16 e
example : tests check_1d40a7474914_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十七条（节选）　有关单位和个人不得指使或者变相指使第三方机构弄虚作假。
直接禁止行为
-/
def check_494db03361b4_67 : Rule := ⟨.direct, "有关单位和个人", "", "指使或者变相指使第三方机构弄虚作假"⟩
theorem rule_494db03361b4_67 (e : Evidence) :
    review check_494db03361b4_67 e = .conflict ↔ conflictFacts check_494db03361b4_67 e :=
  conflict_iff check_494db03361b4_67 e
example : tests check_494db03361b4_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七十六条（节选）　禁止建设不符合国家、省产业政策和生态环境保护准入条件的生产项目；
直接禁止行为
-/
def check_494db03361b4_76 : Rule := ⟨.direct, "", "", "建设不符合国家、省产业政策和生态环境保护准入条件的生产项目"⟩
theorem rule_494db03361b4_76 (e : Evidence) :
    review check_494db03361b4_76 e = .conflict ↔ conflictFacts check_494db03361b4_76 e :=
  conflict_iff check_494db03361b4_76 e
example : tests check_494db03361b4_76 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十三条（节选）　赔偿费用不得在社会保险基金中列支。
直接禁止行为
-/
def check_5503d16dbad6_33 : Rule := ⟨.direct, "赔偿费用", "", "在社会保险基金中列支"⟩
theorem rule_5503d16dbad6_33 (e : Evidence) :
    review check_5503d16dbad6_33 e = .conflict ↔ conflictFacts check_5503d16dbad6_33 e :=
  conflict_iff check_5503d16dbad6_33 e
example : tests check_5503d16dbad6_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十七条（节选）　禁止在法律、法规和国家有关文件的规定外增设失信惩戒措施或者加重惩戒。
直接禁止行为
-/
def check_1e7b9c7ee0a1_47 : Rule := ⟨.direct, "", "", "在法律、法规和国家有关文件的规定外增设失信惩戒措施或者加重惩戒"⟩
theorem rule_1e7b9c7ee0a1_47 (e : Evidence) :
    review check_1e7b9c7ee0a1_47 e = .conflict ↔ conflictFacts check_1e7b9c7ee0a1_47 e :=
  conflict_iff check_1e7b9c7ee0a1_47 e
example : tests check_1e7b9c7ee0a1_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十五条（节选）　治安联防队不得进行与维护社会治安无关的其他活动。
直接禁止行为
-/
def check_04dab6aed38c_25 : Rule := ⟨.direct, "治安联防队", "", "进行与维护社会治安无关的其他活动"⟩
theorem rule_04dab6aed38c_25 (e : Evidence) :
    review check_04dab6aed38c_25 e = .conflict ↔ conflictFacts check_04dab6aed38c_25 e :=
  conflict_iff check_04dab6aed38c_25 e
example : tests check_04dab6aed38c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第四条（节选）　任何组织和个人不得以科普为名宣传不健康、不文明的生活方式和有损社会公共利益的内容；
直接禁止行为
-/
def check_612dcd9a0340_4 : Rule := ⟨.direct, "任何组织和个人", "", "以科普为名宣传不健康、不文明的生活方式和有损社会公共利益的内容"⟩
theorem rule_612dcd9a0340_4 (e : Evidence) :
    review check_612dcd9a0340_4 e = .conflict ↔ conflictFacts check_612dcd9a0340_4 e :=
  conflict_iff check_612dcd9a0340_4 e
example : tests check_612dcd9a0340_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第二十三条（节选）　成品粮储备不得以原粮或者半成品粮折合代替。
直接禁止行为
-/
def check_41ab8e815aa6_23 : Rule := ⟨.direct, "成品粮储备", "", "以原粮或者半成品粮折合代替"⟩
theorem rule_41ab8e815aa6_23 (e : Evidence) :
    review check_41ab8e815aa6_23 e = .conflict ↔ conflictFacts check_41ab8e815aa6_23 e :=
  conflict_iff check_41ab8e815aa6_23 e
example : tests check_41ab8e815aa6_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十三条（节选）　任何组织和个人未经授权不得使用红十字标志和名称。
须事先办理手续
-/
def check_b65dfe32da79_43 : Rule := ⟨.prior .procedure, "任何组织和个人未经授权", "未经授权", "使用红十字标志和名称"⟩
theorem rule_b65dfe32da79_43 (e : Evidence) :
    review check_b65dfe32da79_43 e = .conflict ↔ conflictFacts check_b65dfe32da79_43 e :=
  conflict_iff check_b65dfe32da79_43 e
example : tests check_b65dfe32da79_43 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十八条（节选）　子女或者其他亲属不得干涉老年人的婚姻自由和婚后的家庭生活。
直接禁止行为
-/
def check_a0eebf2a4b94_18 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人的婚姻自由和婚后的家庭生活"⟩
theorem rule_a0eebf2a4b94_18 (e : Evidence) :
    review check_a0eebf2a4b94_18 e = .conflict ↔ conflictFacts check_a0eebf2a4b94_18 e :=
  conflict_iff check_a0eebf2a4b94_18 e
example : tests check_a0eebf2a4b94_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十八条（节选）　老年福利设施未经县级以上地方人民政府批准，不得改变用途或者拆除；
须事先取得批准
-/
def check_a0eebf2a4b94_38 : Rule := ⟨.prior .approval, "老年福利设施未经县级以上地方人民政府批准，", "未经县级以上地方人民政府批准", "改变用途或者拆除"⟩
theorem rule_a0eebf2a4b94_38 (e : Evidence) :
    review check_a0eebf2a4b94_38 e = .conflict ↔ conflictFacts check_a0eebf2a4b94_38 e :=
  conflict_iff check_a0eebf2a4b94_38 e
example : tests check_a0eebf2a4b94_38 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十四条（节选）　学校和企业不得骗取、套取政府校企合作奖励、补助或者财政、金融、税收、用地等优惠。
直接禁止行为
-/
def check_0b90049f13c7_44 : Rule := ⟨.direct, "学校和企业", "", "骗取、套取政府校企合作奖励、补助或者财政、金融、税收、用地等优惠"⟩
theorem rule_0b90049f13c7_44 (e : Evidence) :
    review check_0b90049f13c7_44 e = .conflict ↔ conflictFacts check_0b90049f13c7_44 e :=
  conflict_iff check_0b90049f13c7_44 e
example : tests check_0b90049f13c7_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十八条（节选）　禁止生产、销售、使用列入国家淘汰目录的用水工艺、设备和产品。
直接禁止行为
-/
def check_9398348b5efe_28 : Rule := ⟨.direct, "", "", "生产、销售、使用列入国家淘汰目录的用水工艺、设备和产品"⟩
theorem rule_9398348b5efe_28 (e : Evidence) :
    review check_9398348b5efe_28 e = .conflict ↔ conflictFacts check_9398348b5efe_28 e :=
  conflict_iff check_9398348b5efe_28 e
example : tests check_9398348b5efe_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十六条（节选）　聘任或者向社会公开招聘的秘书长不得担任法定代表人。
直接禁止行为
-/
def check_13a0435d95ff_16 : Rule := ⟨.direct, "聘任或者向社会公开招聘的秘书长", "", "担任法定代表人"⟩
theorem rule_13a0435d95ff_16 (e : Evidence) :
    review check_13a0435d95ff_16 e = .conflict ↔ conflictFacts check_13a0435d95ff_16 e :=
  conflict_iff check_13a0435d95ff_16 e
example : tests check_13a0435d95ff_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十二条（节选）　对行业协会进行评估不得收取任何费用。
直接禁止行为
-/
def check_13a0435d95ff_22 : Rule := ⟨.direct, "对行业协会进行评估", "", "收取任何费用"⟩
theorem rule_13a0435d95ff_22 (e : Evidence) :
    review check_13a0435d95ff_22 e = .conflict ↔ conflictFacts check_13a0435d95ff_22 e :=
  conflict_iff check_13a0435d95ff_22 e
example : tests check_13a0435d95ff_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八条（节选）　非因法定事由并经法定程序，行政机关不得撤销、撤回、变更已经生效的行政决定。
直接禁止行为
-/
def check_9058c6e11002_8 : Rule := ⟨.direct, "非因法定事由并经法定程序，行政机关", "", "撤销、撤回、变更已经生效的行政决定"⟩
theorem rule_9058c6e11002_8 (e : Evidence) :
    review check_9058c6e11002_8 e = .conflict ↔ conflictFacts check_9058c6e11002_8 e :=
  conflict_iff check_9058c6e11002_8 e
example : tests check_9058c6e11002_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十六条（节选）　行政强制措施依法由行使相对集中行政处罚权的行政机关行使后，原有关行政机关不得再实施相应行政强制措施。
直接禁止行为
-/
def check_9058c6e11002_86 : Rule := ⟨.direct, "行政强制措施依法由行使相对集中行政处罚权的行政机关行使后，原有关行政机关", "", "再实施相应行政强制措施"⟩
theorem rule_9058c6e11002_86 (e : Evidence) :
    review check_9058c6e11002_86 e = .conflict ↔ conflictFacts check_9058c6e11002_86 e :=
  conflict_iff check_9058c6e11002_86 e
example : tests check_9058c6e11002_86 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第八条（节选）　经营者不得使用无检定合格印证或者超过检定周期以及经检定不合格的计量器具。
直接禁止行为
-/
def check_cd12087beec2_8 : Rule := ⟨.direct, "经营者", "", "使用无检定合格印证或者超过检定周期以及经检定不合格的计量器具"⟩
theorem rule_cd12087beec2_8 (e : Evidence) :
    review check_cd12087beec2_8 e = .conflict ↔ conflictFacts check_cd12087beec2_8 e :=
  conflict_iff check_cd12087beec2_8 e
example : tests check_cd12087beec2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二十五条（节选）　在争议处理期间，任何一方当事人均不得改变与争议有关的计量器具的技术状态和贸易量。
直接禁止行为
-/
def check_cd12087beec2_25 : Rule := ⟨.direct, "在争议处理期间，任何一方当事人均", "", "改变与争议有关的计量器具的技术状态和贸易量"⟩
theorem rule_cd12087beec2_25 (e : Evidence) :
    review check_cd12087beec2_25 e = .conflict ↔ conflictFacts check_cd12087beec2_25 e :=
  conflict_iff check_cd12087beec2_25 e
example : tests check_cd12087beec2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二十条（节选）　禁止无排污许可证或者不按照排污许可证规定排放水污染物。
直接禁止行为
-/
def check_0da37261e464_20 : Rule := ⟨.direct, "", "", "无排污许可证或者不按照排污许可证规定排放水污染物"⟩
theorem rule_0da37261e464_20 (e : Evidence) :
    review check_0da37261e464_20 e = .conflict ↔ conflictFacts check_0da37261e464_20 e :=
  conflict_iff check_0da37261e464_20 e
example : tests check_0da37261e464_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十九条（节选）　机动车进出非机动车道、人行道，不得妨碍非机动车、行人正常通行。
直接禁止行为
-/
def check_ea992f929534_49 : Rule := ⟨.direct, "机动车进出非机动车道、人行道，", "", "妨碍非机动车、行人正常通行"⟩
theorem rule_ea992f929534_49 (e : Evidence) :
    review check_ea992f929534_49 e = .conflict ↔ conflictFacts check_ea992f929534_49 e :=
  conflict_iff check_ea992f929534_49 e
example : tests check_ea992f929534_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十七条（节选）　未设停放地点的，非机动车的停放不得妨碍其他车辆和行人通行。
直接禁止行为
-/
def check_ea992f929534_57 : Rule := ⟨.direct, "未设停放地点的，非机动车的停放", "", "妨碍其他车辆和行人通行"⟩
theorem rule_ea992f929534_57 (e : Evidence) :
    review check_ea992f929534_57 e = .conflict ↔ conflictFacts check_ea992f929534_57 e :=
  conflict_iff check_ea992f929534_57 e
example : tests check_ea992f929534_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
