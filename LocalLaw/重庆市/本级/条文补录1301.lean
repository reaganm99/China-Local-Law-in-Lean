import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十四条（节选）　市、区县（自治县）人民政府及有关部门不得以备案、登记、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍；
直接禁止行为
-/
def check_01a011b1d5d0_34 : Rule := ⟨.direct, "市、区县（自治县）人民政府及有关部门", "", "以备案、登记、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍"⟩
theorem rule_01a011b1d5d0_34 (e : Evidence) :
    review check_01a011b1d5d0_34 e = .conflict ↔ conflictFacts check_01a011b1d5d0_34 e :=
  conflict_iff check_01a011b1d5d0_34 e
example : tests check_01a011b1d5d0_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十九条（节选）　国家机关、事业单位、大型企业不得违约拖欠中小企业的货物、工程、服务款项；
直接禁止行为
-/
def check_01a011b1d5d0_49 : Rule := ⟨.direct, "国家机关、事业单位、大型企业", "", "违约拖欠中小企业的货物、工程、服务款项"⟩
theorem rule_01a011b1d5d0_49 (e : Evidence) :
    review check_01a011b1d5d0_49 e = .conflict ↔ conflictFacts check_01a011b1d5d0_49 e :=
  conflict_iff check_01a011b1d5d0_49 e
example : tests check_01a011b1d5d0_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十六条（节选）　市、区县（自治县）人民政府有关部门不得在法律法规规定以外对中小企业进行检查。
直接禁止行为
-/
def check_01a011b1d5d0_56 : Rule := ⟨.direct, "市、区县（自治县）人民政府有关部门", "", "在法律法规规定以外对中小企业进行检查"⟩
theorem rule_01a011b1d5d0_56 (e : Evidence) :
    review check_01a011b1d5d0_56 e = .conflict ↔ conflictFacts check_01a011b1d5d0_56 e :=
  conflict_iff check_01a011b1d5d0_56 e
example : tests check_01a011b1d5d0_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第九条（节选）　公办学校不得擅自跨招生范围组织招生。
擅自行为限制
-/
def check_309203bf7c3a_9 : Rule := ⟨.unilateral, "公办学校", "擅自", "跨招生范围组织招生"⟩
theorem rule_309203bf7c3a_9 (e : Evidence) :
    review check_309203bf7c3a_9 e = .conflict ↔ conflictFacts check_309203bf7c3a_9 e :=
  conflict_iff check_309203bf7c3a_9 e
example : tests check_309203bf7c3a_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十四条（节选）　区县（自治县）教育行政部门和学校不得聘用没有编制的人员从事教育教学工作。
直接禁止行为
-/
def check_309203bf7c3a_34 : Rule := ⟨.direct, "区县（自治县）教育行政部门和学校", "", "聘用没有编制的人员从事教育教学工作"⟩
theorem rule_309203bf7c3a_34 (e : Evidence) :
    review check_309203bf7c3a_34 e = .conflict ↔ conflictFacts check_309203bf7c3a_34 e :=
  conflict_iff check_309203bf7c3a_34 e
example : tests check_309203bf7c3a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十三条（节选）　质量技术监督部门、工商行政管理部门实施监督抽查所需检验费用由财政列支，不得向被检查人收取。
直接禁止行为
-/
def check_0dd2d8b7571c_33 : Rule := ⟨.direct, "质量技术监督部门、工商行政管理部门实施监督抽查所需检验费用由财政列支，", "", "向被检查人收取"⟩
theorem rule_0dd2d8b7571c_33 (e : Evidence) :
    review check_0dd2d8b7571c_33 e = .conflict ↔ conflictFacts check_0dd2d8b7571c_33 e :=
  conflict_iff check_0dd2d8b7571c_33 e
example : tests check_0dd2d8b7571c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十七条（节选）　禁止药品零售企业销售终止妊娠药品。
直接禁止行为
-/
def check_300e74380f35_37 : Rule := ⟨.direct, "", "", "药品零售企业销售终止妊娠药品"⟩
theorem rule_300e74380f35_37 (e : Evidence) :
    review check_300e74380f35_37 e = .conflict ↔ conflictFacts check_300e74380f35_37 e :=
  conflict_iff check_300e74380f35_37 e
example : tests check_300e74380f35_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十一条（节选）　各级人民政府及有关部门和单位依法保障各类市场主体在生产经营过程中获得平等待遇，不得制定和实施歧视性政策。
直接禁止行为
-/
def check_f5a18c8da102_11 : Rule := ⟨.direct, "各级人民政府及有关部门和单位依法保障各类市场主体在生产经营过程中获得平等待遇，", "", "制定和实施歧视性政策"⟩
theorem rule_f5a18c8da102_11 (e : Evidence) :
    review check_f5a18c8da102_11 e = .conflict ↔ conflictFacts check_f5a18c8da102_11 e :=
  conflict_iff check_f5a18c8da102_11 e
example : tests check_f5a18c8da102_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十五条（节选）　大型企业不得利用优势地位拖欠中小企业账款。
直接禁止行为
-/
def check_f5a18c8da102_35 : Rule := ⟨.direct, "大型企业", "", "利用优势地位拖欠中小企业账款"⟩
theorem rule_f5a18c8da102_35 (e : Evidence) :
    review check_f5a18c8da102_35 e = .conflict ↔ conflictFacts check_f5a18c8da102_35 e :=
  conflict_iff check_f5a18c8da102_35 e
example : tests check_f5a18c8da102_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十一条（节选）　口岸经营服务企业在清单之外不得收取任何费用。
直接禁止行为
-/
def check_f5a18c8da102_51 : Rule := ⟨.direct, "口岸经营服务企业在清单之外", "", "收取任何费用"⟩
theorem rule_f5a18c8da102_51 (e : Evidence) :
    review check_f5a18c8da102_51 e = .conflict ↔ conflictFacts check_f5a18c8da102_51 e :=
  conflict_iff check_f5a18c8da102_51 e
example : tests check_f5a18c8da102_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十四条（节选）　用电人投资建设供用电设施，供电企业不得指定设计单位、施工单位、设备材料供应单位。
直接禁止行为
-/
def check_9b38fdc929af_24 : Rule := ⟨.direct, "用电人投资建设供用电设施，供电企业", "", "指定设计单位、施工单位、设备材料供应单位"⟩
theorem rule_9b38fdc929af_24 (e : Evidence) :
    review check_9b38fdc929af_24 e = .conflict ↔ conflictFacts check_9b38fdc929af_24 e :=
  conflict_iff check_9b38fdc929af_24 e
example : tests check_9b38fdc929af_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十四条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织不得滥用行政权力限制竞争。
直接禁止行为
-/
def check_6021afe05ab6_24 : Rule := ⟨.direct, "行政机关和法律、法规授权的具有管理公共事务职能的组织", "", "滥用行政权力限制竞争"⟩
theorem rule_6021afe05ab6_24 (e : Evidence) :
    review check_6021afe05ab6_24 e = .conflict ↔ conflictFacts check_6021afe05ab6_24 e :=
  conflict_iff check_6021afe05ab6_24 e
example : tests check_6021afe05ab6_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十四条（节选）　信访人依法信访的行为受法律保护，任何单位和个人不得压制、阻挠和打击报复信访人。
直接禁止行为
-/
def check_1c2cf33144fc_14 : Rule := ⟨.direct, "信访人依法信访的行为受法律保护，任何单位和个人", "", "压制、阻挠和打击报复信访人"⟩
theorem rule_1c2cf33144fc_14 (e : Evidence) :
    review check_1c2cf33144fc_14 e = .conflict ↔ conflictFacts check_1c2cf33144fc_14 e :=
  conflict_iff check_1c2cf33144fc_14 e
example : tests check_1c2cf33144fc_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十三条（节选）　投入使用的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_6771ebc2688f_13 : Rule := ⟨.unilateral, "投入使用的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_6771ebc2688f_13 (e : Evidence) :
    review check_6771ebc2688f_13 e = .conflict ↔ conflictFacts check_6771ebc2688f_13 e :=
  conflict_iff check_6771ebc2688f_13 e
example : tests check_6771ebc2688f_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四十二条（节选）　路内停车泊位管理者不得将路内停车泊位固定给任何单位和个人使用。
直接禁止行为
-/
def check_6771ebc2688f_42 : Rule := ⟨.direct, "路内停车泊位管理者", "", "将路内停车泊位固定给任何单位和个人使用"⟩
theorem rule_6771ebc2688f_42 (e : Evidence) :
    review check_6771ebc2688f_42 e = .conflict ↔ conflictFacts check_6771ebc2688f_42 e :=
  conflict_iff check_6771ebc2688f_42 e
example : tests check_6771ebc2688f_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十八条（节选）　在公园保护范围内，禁止新建、扩建污染公园环境或影响、破坏公园景观的工程项目或设施。
直接禁止行为
-/
def check_52d3e02b61e6_18 : Rule := ⟨.direct, "在公园保护范围内，", "", "新建、扩建污染公园环境或影响、破坏公园景观的工程项目或设施"⟩
theorem rule_52d3e02b61e6_18 (e : Evidence) :
    review check_52d3e02b61e6_18 e = .conflict ↔ conflictFacts check_52d3e02b61e6_18 e :=
  conflict_iff check_52d3e02b61e6_18 e
example : tests check_52d3e02b61e6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十八条（节选）　禁止破坏公路、公路用地范围内的绿化物。
直接禁止行为
-/
def check_bd6e978d743a_28 : Rule := ⟨.direct, "", "", "破坏公路、公路用地范围内的绿化物"⟩
theorem rule_bd6e978d743a_28 (e : Evidence) :
    review check_bd6e978d743a_28 e = .conflict ↔ conflictFacts check_bd6e978d743a_28 e :=
  conflict_iff check_bd6e978d743a_28 e
example : tests check_bd6e978d743a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十四条（节选）　超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁或者公路隧道行驶；
直接禁止行为
-/
def check_bd6e978d743a_34 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准的车辆，", "", "在公路、公路桥梁或者公路隧道行驶"⟩
theorem rule_bd6e978d743a_34 (e : Evidence) :
    review check_bd6e978d743a_34 e = .conflict ↔ conflictFacts check_bd6e978d743a_34 e :=
  conflict_iff check_bd6e978d743a_34 e
example : tests check_bd6e978d743a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十七条（节选）　公路管理机构不得擅自扩大公路赔（补）偿费收取范围、提高收费标准。
擅自行为限制
-/
def check_bd6e978d743a_57 : Rule := ⟨.unilateral, "公路管理机构", "擅自", "扩大公路赔（补）偿费收取范围、提高收费标准"⟩
theorem rule_bd6e978d743a_57 (e : Evidence) :
    review check_bd6e978d743a_57 e = .conflict ↔ conflictFacts check_bd6e978d743a_57 e :=
  conflict_iff check_bd6e978d743a_57 e
example : tests check_bd6e978d743a_57 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十六条（节选）　农村集体经济组织理事会成员、监事会成员或者监事、主要经营管理人员不得有利用工程项目套取资金、收受贿赂、优亲厚友、违规承揽等损害农村集体经济组织合法权益的行为。
直接禁止行为
-/
def check_10fd189dace9_16 : Rule := ⟨.direct, "农村集体经济组织理事会成员、监事会成员或者监事、主要经营管理人员", "", "有利用工程项目套取资金、收受贿赂、优亲厚友、违规承揽等损害农村集体经济组织合法权益的行为"⟩
theorem rule_10fd189dace9_16 (e : Evidence) :
    review check_10fd189dace9_16 e = .conflict ↔ conflictFacts check_10fd189dace9_16 e :=
  conflict_iff check_10fd189dace9_16 e
example : tests check_10fd189dace9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十六条（节选）　农村集体经济组织的贷款资金，严禁用于为他人提供担保。
直接禁止行为
-/
def check_10fd189dace9_26 : Rule := ⟨.direct, "农村集体经济组织的贷款资金，", "", "用于为他人提供担保"⟩
theorem rule_10fd189dace9_26 (e : Evidence) :
    review check_10fd189dace9_26 e = .conflict ↔ conflictFacts check_10fd189dace9_26 e :=
  conflict_iff check_10fd189dace9_26 e
example : tests check_10fd189dace9_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十五条（节选）　在传统风貌区保护范围内进行建设活动，不得对其传统格局和历史风貌构成破坏性影响。
直接禁止行为
-/
def check_ddf2fb5a196c_35 : Rule := ⟨.direct, "在传统风貌区保护范围内进行建设活动，", "", "对其传统格局和历史风貌构成破坏性影响"⟩
theorem rule_ddf2fb5a196c_35 (e : Evidence) :
    review check_ddf2fb5a196c_35 e = .conflict ↔ conflictFacts check_ddf2fb5a196c_35 e :=
  conflict_iff check_ddf2fb5a196c_35 e
example : tests check_ddf2fb5a196c_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十四条（节选）　历史建筑的利用不得损害其文化形象和价值特征。
直接禁止行为
-/
def check_ddf2fb5a196c_54 : Rule := ⟨.direct, "历史建筑的利用", "", "损害其文化形象和价值特征"⟩
theorem rule_ddf2fb5a196c_54 (e : Evidence) :
    review check_ddf2fb5a196c_54 e = .conflict ↔ conflictFacts check_ddf2fb5a196c_54 e :=
  conflict_iff check_ddf2fb5a196c_54 e
example : tests check_ddf2fb5a196c_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十六条（节选）　经营者不得借助行政机关和法律、法规授权的具有管理公共事务职能的组织或者具有市场支配地位的其他经营者的指定行为销售质价不符的商品。
直接禁止行为
-/
def check_1e0c451093a7_16 : Rule := ⟨.direct, "经营者", "", "借助行政机关和法律、法规授权的具有管理公共事务职能的组织或者具有市场支配地位的其他经营者的指定行为销售质价不符的商品"⟩
theorem rule_1e0c451093a7_16 (e : Evidence) :
    review check_1e0c451093a7_16 e = .conflict ↔ conflictFacts check_1e0c451093a7_16 e :=
  conflict_iff check_1e0c451093a7_16 e
example : tests check_1e0c451093a7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十九条（节选）　监督检查部门及其工作人员对调查过程中知悉的商业秘密负有保密义务，不得泄露或者非法向他人提供。
直接禁止行为
-/
def check_1e0c451093a7_19 : Rule := ⟨.direct, "监督检查部门及其工作人员对调查过程中知悉的商业秘密负有保密义务，", "", "泄露或者非法向他人提供"⟩
theorem rule_1e0c451093a7_19 (e : Evidence) :
    review check_1e0c451093a7_19 e = .conflict ↔ conflictFacts check_1e0c451093a7_19 e :=
  conflict_iff check_1e0c451093a7_19 e
example : tests check_1e0c451093a7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二十五条（节选）　没有法律、法规或者国务院决定和命令依据，不得制定减损市场主体合法权益或者增加其义务的公共政策措施。
直接禁止行为
-/
def check_1e0c451093a7_25 : Rule := ⟨.direct, "没有法律、法规或者国务院决定和命令依据，", "", "制定减损市场主体合法权益或者增加其义务的公共政策措施"⟩
theorem rule_1e0c451093a7_25 (e : Evidence) :
    review check_1e0c451093a7_25 e = .conflict ↔ conflictFacts check_1e0c451093a7_25 e :=
  conflict_iff check_1e0c451093a7_25 e
example : tests check_1e0c451093a7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第二十一条（节选）　查阅、调取不得超出执行反间谍工作任务所需的范围和限度。
直接禁止行为
-/
def check_60242b3cbdaf_21 : Rule := ⟨.direct, "查阅、调取", "", "超出执行反间谍工作任务所需的范围和限度"⟩
theorem rule_60242b3cbdaf_21 (e : Evidence) :
    review check_60242b3cbdaf_21 e = .conflict ↔ conflictFacts check_60242b3cbdaf_21 e :=
  conflict_iff check_60242b3cbdaf_21 e
example : tests check_60242b3cbdaf_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十一条（节选）　委托人不得要求或者暗示司法鉴定机构、司法鉴定人按照其意图或者特定目的提供鉴定意见。
直接禁止行为
-/
def check_7ec003e486ca_21 : Rule := ⟨.direct, "委托人", "", "要求或者暗示司法鉴定机构、司法鉴定人按照其意图或者特定目的提供鉴定意见"⟩
theorem rule_7ec003e486ca_21 (e : Evidence) :
    review check_7ec003e486ca_21 e = .conflict ↔ conflictFacts check_7ec003e486ca_21 e :=
  conflict_iff check_7ec003e486ca_21 e
example : tests check_7ec003e486ca_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十六条（节选）　由人大常委会决定任命、任命、批准任命的国家机关工作人员，在人大常委会表决通过任职之前不得对外公布。
直接禁止行为
-/
def check_d247b3f1c772_26 : Rule := ⟨.direct, "由人大常委会决定任命、任命、批准任命的国家机关工作人员，在人大常委会表决通过任职之前", "", "对外公布"⟩
theorem rule_d247b3f1c772_26 (e : Evidence) :
    review check_d247b3f1c772_26 e = .conflict ↔ conflictFacts check_d247b3f1c772_26 e :=
  conflict_iff check_d247b3f1c772_26 e
example : tests check_d247b3f1c772_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十八条（节选）　人大常委会组成人员、人民代表大会专门委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_d247b3f1c772_28 : Rule := ⟨.direct, "人大常委会组成人员、人民代表大会专门委员会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_d247b3f1c772_28 (e : Evidence) :
    review check_d247b3f1c772_28 e = .conflict ↔ conflictFacts check_d247b3f1c772_28 e :=
  conflict_iff check_d247b3f1c772_28 e
example : tests check_d247b3f1c772_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十五条（节选）　规范性文件制定主体清单以外的国家机关和组织不得制定规范性文件。
直接禁止行为
-/
def check_db50c4654fe3_55 : Rule := ⟨.direct, "规范性文件制定主体清单以外的国家机关和组织", "", "制定规范性文件"⟩
theorem rule_db50c4654fe3_55 (e : Evidence) :
    review check_db50c4654fe3_55 e = .conflict ↔ conflictFacts check_db50c4654fe3_55 e :=
  conflict_iff check_db50c4654fe3_55 e
example : tests check_db50c4654fe3_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十九条（节选）　教育行政部门、教育考试机构、学校及其工作人员不得擅自向社会公布国家教育考试相关信息及考生成绩、名次等信息。
擅自行为限制
-/
def check_dcc49163d979_39 : Rule := ⟨.unilateral, "教育行政部门、教育考试机构、学校及其工作人员", "擅自", "向社会公布国家教育考试相关信息及考生成绩、名次等信息"⟩
theorem rule_dcc49163d979_39 (e : Evidence) :
    review check_dcc49163d979_39 e = .conflict ↔ conflictFacts check_dcc49163d979_39 e :=
  conflict_iff check_dcc49163d979_39 e
example : tests check_dcc49163d979_39 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第八条（节选）　禁止任何组织或者个人采取暴力、威胁或者中断供水、供气、供电、道路通行等方式迫使被征收人搬迁。
直接禁止行为
-/
def check_5ece454ddfa6_8 : Rule := ⟨.direct, "", "", "任何组织或者个人采取暴力、威胁或者中断供水、供气、供电、道路通行等方式迫使被征收人搬迁"⟩
theorem rule_5ece454ddfa6_8 (e : Evidence) :
    review check_5ece454ddfa6_8 e = .conflict ↔ conflictFacts check_5ece454ddfa6_8 e :=
  conflict_iff check_5ece454ddfa6_8 e
example : tests check_5ece454ddfa6_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十五条（节选）　任何组织和个人都有接受依法征用民用资源的义务，不得拒绝、拖延。
直接禁止行为
-/
def check_b2f111a027c4_25 : Rule := ⟨.direct, "任何组织和个人都有接受依法征用民用资源的义务，", "", "拒绝、拖延"⟩
theorem rule_b2f111a027c4_25 (e : Evidence) :
    review check_b2f111a027c4_25 e = .conflict ↔ conflictFacts check_b2f111a027c4_25 e :=
  conflict_iff check_b2f111a027c4_25 e
example : tests check_b2f111a027c4_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十九条（节选）　禁止违规占用耕地绿化造林、挖湖造景等行为。
直接禁止行为
-/
def check_22e4e7aa1373_19 : Rule := ⟨.direct, "", "", "违规占用耕地绿化造林、挖湖造景等行为"⟩
theorem rule_22e4e7aa1373_19 (e : Evidence) :
    review check_22e4e7aa1373_19 e = .conflict ↔ conflictFacts check_22e4e7aa1373_19 e :=
  conflict_iff check_22e4e7aa1373_19 e
example : tests check_22e4e7aa1373_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十条（节选）　临街建筑外轮廓线、建筑外包柱、门廊、采光井、橱窗、阳台、污水处理设施等不得超越建筑控制线；
直接禁止行为
-/
def check_be7bfb6ca5d0_50 : Rule := ⟨.direct, "临街建筑外轮廓线、建筑外包柱、门廊、采光井、橱窗、阳台、污水处理设施等", "", "超越建筑控制线"⟩
theorem rule_be7bfb6ca5d0_50 (e : Evidence) :
    review check_be7bfb6ca5d0_50 e = .conflict ↔ conflictFacts check_be7bfb6ca5d0_50 e :=
  conflict_iff check_be7bfb6ca5d0_50 e
example : tests check_be7bfb6ca5d0_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十三条（节选）　有关部门在办理不动产登记时不得改变规划核实文书确定的已建成房屋的使用功能、建筑位置、建筑平面外轮廓线等内容；
直接禁止行为
-/
def check_be7bfb6ca5d0_63 : Rule := ⟨.direct, "有关部门在办理不动产登记时", "", "改变规划核实文书确定的已建成房屋的使用功能、建筑位置、建筑平面外轮廓线等内容"⟩
theorem rule_be7bfb6ca5d0_63 (e : Evidence) :
    review check_be7bfb6ca5d0_63 e = .conflict ↔ conflictFacts check_be7bfb6ca5d0_63 e :=
  conflict_iff check_be7bfb6ca5d0_63 e
example : tests check_be7bfb6ca5d0_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十七条（节选）　禁止擅自改装、拆除或者迁移供水设施。
擅自行为限制
-/
def check_53c41b5a7915_47 : Rule := ⟨.unilateral, "", "擅自", "改装、拆除或者迁移供水设施"⟩
theorem rule_53c41b5a7915_47 (e : Evidence) :
    review check_53c41b5a7915_47 e = .conflict ↔ conflictFacts check_53c41b5a7915_47 e :=
  conflict_iff check_53c41b5a7915_47 e
example : tests check_53c41b5a7915_47 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十条（节选）　禁止将公园绿地、防护绿地、广场用地、道路附属绿地等进行出让、出租、抵押。
直接禁止行为
-/
def check_11d468cecb90_30 : Rule := ⟨.direct, "", "", "将公园绿地、防护绿地、广场用地、道路附属绿地等进行出让、出租、抵押"⟩
theorem rule_11d468cecb90_30 (e : Evidence) :
    review check_11d468cecb90_30 e = .conflict ↔ conflictFacts check_11d468cecb90_30 e :=
  conflict_iff check_11d468cecb90_30 e
example : tests check_11d468cecb90_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十三条（节选）　管线建设单位未经批准不得在综合管廊以外的位置另行建设管线。
须事先取得批准
-/
def check_7b5d1b11c9b6_33 : Rule := ⟨.prior .approval, "管线建设单位未经批准", "未经批准", "在综合管廊以外的位置另行建设管线"⟩
theorem rule_7b5d1b11c9b6_33 (e : Evidence) :
    review check_7b5d1b11c9b6_33 e = .conflict ↔ conflictFacts check_7b5d1b11c9b6_33 e :=
  conflict_iff check_7b5d1b11c9b6_33 e
example : tests check_7b5d1b11c9b6_33 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十一条（节选）　未提供工程监理机构出具的证明，预售资金监管银行不得直接向预售人划款。
直接禁止行为
-/
def check_5ac1555f3637_21 : Rule := ⟨.direct, "未提供工程监理机构出具的证明，预售资金监管银行", "", "直接向预售人划款"⟩
theorem rule_5ac1555f3637_21 (e : Evidence) :
    review check_5ac1555f3637_21 e = .conflict ↔ conflictFacts check_5ac1555f3637_21 e :=
  conflict_iff check_5ac1555f3637_21 e
example : tests check_5ac1555f3637_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十七条（节选）　房地产中介服务人员不得以个人名义承接业务。
直接禁止行为
-/
def check_5ac1555f3637_47 : Rule := ⟨.direct, "房地产中介服务人员", "", "以个人名义承接业务"⟩
theorem rule_5ac1555f3637_47 (e : Evidence) :
    review check_5ac1555f3637_47 e = .conflict ↔ conflictFacts check_5ac1555f3637_47 e :=
  conflict_iff check_5ac1555f3637_47 e
example : tests check_5ac1555f3637_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十八条（节选）　房地产经纪机构或者经纪人员不得代为收取客户交易资金、定金和相关税费。
直接禁止行为
-/
def check_5ac1555f3637_48 : Rule := ⟨.direct, "房地产经纪机构或者经纪人员", "", "代为收取客户交易资金、定金和相关税费"⟩
theorem rule_5ac1555f3637_48 (e : Evidence) :
    review check_5ac1555f3637_48 e = .conflict ↔ conflictFacts check_5ac1555f3637_48 e :=
  conflict_iff check_5ac1555f3637_48 e
example : tests check_5ac1555f3637_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十三条（节选）　基层法律服务工作者担任各级人民代表大会常务委员会组成人员期间不得从事诉讼代理业务。
直接禁止行为
-/
def check_6ddbca4bca15_13 : Rule := ⟨.direct, "基层法律服务工作者担任各级人民代表大会常务委员会组成人员期间", "", "从事诉讼代理业务"⟩
theorem rule_6ddbca4bca15_13 (e : Evidence) :
    review check_6ddbca4bca15_13 e = .conflict ↔ conflictFacts check_6ddbca4bca15_13 e :=
  conflict_iff check_6ddbca4bca15_13 e
example : tests check_6ddbca4bca15_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十四条（节选）　基层法律服务工作者不得以律师名义执业。
直接禁止行为
-/
def check_6ddbca4bca15_14 : Rule := ⟨.direct, "基层法律服务工作者", "", "以律师名义执业"⟩
theorem rule_6ddbca4bca15_14 (e : Evidence) :
    review check_6ddbca4bca15_14 e = .conflict ↔ conflictFacts check_6ddbca4bca15_14 e :=
  conflict_iff check_6ddbca4bca15_14 e
example : tests check_6ddbca4bca15_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十四条（节选）　曾担任法官、检察官的基层法律服务工作者，不得担任原任职法院、检察院办理案件的诉讼代理人。
直接禁止行为
-/
def check_6ddbca4bca15_24 : Rule := ⟨.direct, "曾担任法官、检察官的基层法律服务工作者，", "", "担任原任职法院、检察院办理案件的诉讼代理人"⟩
theorem rule_6ddbca4bca15_24 (e : Evidence) :
    review check_6ddbca4bca15_24 e = .conflict ↔ conflictFacts check_6ddbca4bca15_24 e :=
  conflict_iff check_6ddbca4bca15_24 e
example : tests check_6ddbca4bca15_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十四条（节选）　基层法律服务所和基层法律服务工作者不得采取不正当手段承揽业务。
直接禁止行为
-/
def check_6ddbca4bca15_34 : Rule := ⟨.direct, "基层法律服务所和基层法律服务工作者", "", "采取不正当手段承揽业务"⟩
theorem rule_6ddbca4bca15_34 (e : Evidence) :
    review check_6ddbca4bca15_34 e = .conflict ↔ conflictFacts check_6ddbca4bca15_34 e :=
  conflict_iff check_6ddbca4bca15_34 e
example : tests check_6ddbca4bca15_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十一条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_01c5111672d9_31 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_01c5111672d9_31 (e : Evidence) :
    review check_01c5111672d9_31 e = .conflict ↔ conflictFacts check_01c5111672d9_31 e :=
  conflict_iff check_01c5111672d9_31 e
example : tests check_01c5111672d9_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十九条（节选）　机动车船、非道路移动机械所有人或者使用人不得以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车船、非道路移动机械排放检验。
直接禁止行为
-/
def check_01c5111672d9_39 : Rule := ⟨.direct, "机动车船、非道路移动机械所有人或者使用人", "", "以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车船、非道路移动机械排放检验"⟩
theorem rule_01c5111672d9_39 (e : Evidence) :
    review check_01c5111672d9_39 e = .conflict ↔ conflictFacts check_01c5111672d9_39 e :=
  conflict_iff check_01c5111672d9_39 e
example : tests check_01c5111672d9_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十一条（节选）　禁止向机动车、非道路移动机械、内河和江海直达船舶销售非机动车船用燃料；
直接禁止行为
-/
def check_01c5111672d9_41 : Rule := ⟨.direct, "", "", "向机动车、非道路移动机械、内河和江海直达船舶销售非机动车船用燃料"⟩
theorem rule_01c5111672d9_41 (e : Evidence) :
    review check_01c5111672d9_41 e = .conflict ↔ conflictFacts check_01c5111672d9_41 e :=
  conflict_iff check_01c5111672d9_41 e
example : tests check_01c5111672d9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六十二条（节选）　露天烧烤食品，不得使用高污染燃料。
直接禁止行为
-/
def check_01c5111672d9_62 : Rule := ⟨.direct, "露天烧烤食品，", "", "使用高污染燃料"⟩
theorem rule_01c5111672d9_62 (e : Evidence) :
    review check_01c5111672d9_62 e = .conflict ↔ conflictFacts check_01c5111672d9_62 e :=
  conflict_iff check_01c5111672d9_62 e
example : tests check_01c5111672d9_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六十三条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及市人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_01c5111672d9_63 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及市人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_01c5111672d9_63 (e : Evidence) :
    review check_01c5111672d9_63 e = .conflict ↔ conflictFacts check_01c5111672d9_63 e :=
  conflict_iff check_01c5111672d9_63 e
example : tests check_01c5111672d9_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十七条（节选）　禁止机动车辆驶入大足石刻保护范围内；
直接禁止行为
-/
def check_b84bd87824c1_27 : Rule := ⟨.direct, "", "", "机动车辆驶入大足石刻保护范围内"⟩
theorem rule_b84bd87824c1_27 (e : Evidence) :
    review check_b84bd87824c1_27 e = .conflict ↔ conflictFacts check_b84bd87824c1_27 e :=
  conflict_iff check_b84bd87824c1_27 e
example : tests check_b84bd87824c1_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第三十六条（节选）　天然气供应企业在具备服务能力且符合安全运营的情况下，不得拒绝为符合条件的天然气经营企业提供服务或者提出不合理的要求。
直接禁止行为
-/
def check_bb459f0b56b4_36 : Rule := ⟨.direct, "天然气供应企业在具备服务能力且符合安全运营的情况下，", "", "拒绝为符合条件的天然气经营企业提供服务或者提出不合理的要求"⟩
theorem rule_bb459f0b56b4_36 (e : Evidence) :
    review check_bb459f0b56b4_36 e = .conflict ↔ conflictFacts check_bb459f0b56b4_36 e :=
  conflict_iff check_bb459f0b56b4_36 e
example : tests check_bb459f0b56b4_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十九条（节选）　在升学、进修、公派出国留学和科研、考察以及学位授予、职称评定、晋级等方面，不得对妇女作出歧视性规定和附加限制条件。
直接禁止行为
-/
def check_9d665c54bbbc_19 : Rule := ⟨.direct, "在升学、进修、公派出国留学和科研、考察以及学位授予、职称评定、晋级等方面，", "", "对妇女作出歧视性规定和附加限制条件"⟩
theorem rule_9d665c54bbbc_19 (e : Evidence) :
    review check_9d665c54bbbc_19 e = .conflict ↔ conflictFacts check_9d665c54bbbc_19 e :=
  conflict_iff check_9d665c54bbbc_19 e
example : tests check_9d665c54bbbc_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二十一条（节选）　父母或其他监护人不得迫使适龄女性少年儿童辍学。
直接禁止行为
-/
def check_9d665c54bbbc_21 : Rule := ⟨.direct, "父母或其他监护人", "", "迫使适龄女性少年儿童辍学"⟩
theorem rule_9d665c54bbbc_21 (e : Evidence) :
    review check_9d665c54bbbc_21 e = .conflict ↔ conflictFacts check_9d665c54bbbc_21 e :=
  conflict_iff check_9d665c54bbbc_21 e
example : tests check_9d665c54bbbc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二十六条（节选）　不得减少或取消其产假、晚育假、哺乳时间；
直接禁止行为
-/
def check_9d665c54bbbc_26 : Rule := ⟨.direct, "", "", "减少或取消其产假、晚育假、哺乳时间"⟩
theorem rule_9d665c54bbbc_26 (e : Evidence) :
    review check_9d665c54bbbc_26 e = .conflict ↔ conflictFacts check_9d665c54bbbc_26 e :=
  conflict_iff check_9d665c54bbbc_26 e
example : tests check_9d665c54bbbc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二十九条（节选）　不得损害妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收补偿费使用分配以及宅基地划分等方面的经济利益；
直接禁止行为
-/
def check_9d665c54bbbc_29 : Rule := ⟨.direct, "", "", "损害妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收补偿费使用分配以及宅基地划分等方面的经济利益"⟩
theorem rule_9d665c54bbbc_29 (e : Evidence) :
    review check_9d665c54bbbc_29 e = .conflict ↔ conflictFacts check_9d665c54bbbc_29 e :=
  conflict_iff check_9d665c54bbbc_29 e
example : tests check_9d665c54bbbc_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十二条（节选）　严禁侵犯妇女的人身自由和人格尊严。
直接禁止行为
-/
def check_9d665c54bbbc_32 : Rule := ⟨.direct, "", "", "侵犯妇女的人身自由和人格尊严"⟩
theorem rule_9d665c54bbbc_32 (e : Evidence) :
    review check_9d665c54bbbc_32 e = .conflict ↔ conflictFacts check_9d665c54bbbc_32 e :=
  conflict_iff check_9d665c54bbbc_32 e
example : tests check_9d665c54bbbc_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十三条（节选）　禁止拐卖、绑架妇女和收买被拐卖、绑架的妇女。
直接禁止行为
-/
def check_9d665c54bbbc_33 : Rule := ⟨.direct, "", "", "拐卖、绑架妇女和收买被拐卖、绑架的妇女"⟩
theorem rule_9d665c54bbbc_33 (e : Evidence) :
    review check_9d665c54bbbc_33 e = .conflict ↔ conflictFacts check_9d665c54bbbc_33 e :=
  conflict_iff check_9d665c54bbbc_33 e
example : tests check_9d665c54bbbc_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十四条（节选）　禁止以暴力及其他手段伤害、虐待女性家庭成员。
直接禁止行为
-/
def check_9d665c54bbbc_34 : Rule := ⟨.direct, "", "", "以暴力及其他手段伤害、虐待女性家庭成员"⟩
theorem rule_9d665c54bbbc_34 (e : Evidence) :
    review check_9d665c54bbbc_34 e = .conflict ↔ conflictFacts check_9d665c54bbbc_34 e :=
  conflict_iff check_9d665c54bbbc_34 e
example : tests check_9d665c54bbbc_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十五条（节选）　禁止组织、强迫、引诱、容留、介绍妇女卖淫；
直接禁止行为
-/
def check_9d665c54bbbc_35 : Rule := ⟨.direct, "", "", "组织、强迫、引诱、容留、介绍妇女卖淫"⟩
theorem rule_9d665c54bbbc_35 (e : Evidence) :
    review check_9d665c54bbbc_35 e = .conflict ↔ conflictFacts check_9d665c54bbbc_35 e :=
  conflict_iff check_9d665c54bbbc_35 e
example : tests check_9d665c54bbbc_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十八条（节选）　不得发布或传播损害妇女形象的语言、文字、图片、声像。
直接禁止行为
-/
def check_9d665c54bbbc_38 : Rule := ⟨.direct, "", "", "发布或传播损害妇女形象的语言、文字、图片、声像"⟩
theorem rule_9d665c54bbbc_38 (e : Evidence) :
    review check_9d665c54bbbc_38 e = .conflict ↔ conflictFacts check_9d665c54bbbc_38 e :=
  conflict_iff check_9d665c54bbbc_38 e
example : tests check_9d665c54bbbc_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十条（节选）　任何人不得干涉丧偶、离婚以及未婚妇女结婚和不结婚的自由；
直接禁止行为
-/
def check_9d665c54bbbc_40 : Rule := ⟨.direct, "任何人", "", "干涉丧偶、离婚以及未婚妇女结婚和不结婚的自由"⟩
theorem rule_9d665c54bbbc_40 (e : Evidence) :
    review check_9d665c54bbbc_40 e = .conflict ↔ conflictFacts check_9d665c54bbbc_40 e :=
  conflict_iff check_9d665c54bbbc_40 e
example : tests check_9d665c54bbbc_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十二条（节选）　夫妻双方都有实行计划生育的义务，任何人不得强迫妇女生育。
直接禁止行为
-/
def check_9d665c54bbbc_42 : Rule := ⟨.direct, "夫妻双方都有实行计划生育的义务，任何人", "", "强迫妇女生育"⟩
theorem rule_9d665c54bbbc_42 (e : Evidence) :
    review check_9d665c54bbbc_42 e = .conflict ↔ conflictFacts check_9d665c54bbbc_42 e :=
  conflict_iff check_9d665c54bbbc_42 e
example : tests check_9d665c54bbbc_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十六条（节选）　因共同生活形成家庭关系的成员，不得侵占妇女在家庭共有财产中依法享有的财产权利。
直接禁止行为
-/
def check_9d665c54bbbc_46 : Rule := ⟨.direct, "因共同生活形成家庭关系的成员，", "", "侵占妇女在家庭共有财产中依法享有的财产权利"⟩
theorem rule_9d665c54bbbc_46 (e : Evidence) :
    review check_9d665c54bbbc_46 e = .conflict ↔ conflictFacts check_9d665c54bbbc_46 e :=
  conflict_iff check_9d665c54bbbc_46 e
example : tests check_9d665c54bbbc_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十三条（节选）　监督检查不得影响被检查单位的正常生产经营活动。
直接禁止行为
-/
def check_a76a38920ba6_43 : Rule := ⟨.direct, "监督检查", "", "影响被检查单位的正常生产经营活动"⟩
theorem rule_a76a38920ba6_43 (e : Evidence) :
    review check_a76a38920ba6_43 e = .conflict ↔ conflictFacts check_a76a38920ba6_43 e :=
  conflict_iff check_a76a38920ba6_43 e
example : tests check_a76a38920ba6_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十八条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_2a1150c521ab_38 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_2a1150c521ab_38 (e : Evidence) :
    review check_2a1150c521ab_38 e = .conflict ↔ conflictFacts check_2a1150c521ab_38 e :=
  conflict_iff check_2a1150c521ab_38 e
example : tests check_2a1150c521ab_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第四十七条（节选）　代表候选人的近亲属不得担任本选区选举的主持人、监票人、计票人。
直接禁止行为
-/
def check_2a1150c521ab_47 : Rule := ⟨.direct, "代表候选人的近亲属", "", "担任本选区选举的主持人、监票人、计票人"⟩
theorem rule_2a1150c521ab_47 (e : Evidence) :
    review check_2a1150c521ab_47 e = .conflict ↔ conflictFacts check_2a1150c521ab_47 e :=
  conflict_iff check_2a1150c521ab_47 e
example : tests check_2a1150c521ab_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十二条（节选）　农业技术推广机构的资产，任何单位和个人不得侵占、平调、挤占。
直接禁止行为
-/
def check_103868b70616_32 : Rule := ⟨.direct, "农业技术推广机构的资产，任何单位和个人", "", "侵占、平调、挤占"⟩
theorem rule_103868b70616_32 (e : Evidence) :
    review check_103868b70616_32 e = .conflict ↔ conflictFacts check_103868b70616_32 e :=
  conflict_iff check_103868b70616_32 e
example : tests check_103868b70616_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第五条（节选）　未经登记，不得对抗善意第三人。
须事先办理手续
-/
def check_209bd84f4ce5_5 : Rule := ⟨.prior .procedure, "未经登记，", "未经登记", "对抗善意第三人"⟩
theorem rule_209bd84f4ce5_5 (e : Evidence) :
    review check_209bd84f4ce5_5 e = .conflict ↔ conflictFacts check_209bd84f4ce5_5 e :=
  conflict_iff check_209bd84f4ce5_5 e
example : tests check_209bd84f4ce5_5 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十条（节选）　代耕者不得损害土地的耕作条件。
直接禁止行为
-/
def check_209bd84f4ce5_10 : Rule := ⟨.direct, "代耕者", "", "损害土地的耕作条件"⟩
theorem rule_209bd84f4ce5_10 (e : Evidence) :
    review check_209bd84f4ce5_10 e = .conflict ↔ conflictFacts check_209bd84f4ce5_10 e :=
  conflict_iff check_209bd84f4ce5_10 e
example : tests check_209bd84f4ce5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十五条（节选）　归侨、侨眷的合法外汇收入受法律保护，任何单位和个人不得侵占、延迟支付、强行借贷、非法冻结和没收。
直接禁止行为
-/
def check_9c2f813d52fd_15 : Rule := ⟨.direct, "归侨、侨眷的合法外汇收入受法律保护，任何单位和个人", "", "侵占、延迟支付、强行借贷、非法冻结和没收"⟩
theorem rule_9c2f813d52fd_15 (e : Evidence) :
    review check_9c2f813d52fd_15 e = .conflict ↔ conflictFacts check_9c2f813d52fd_15 e :=
  conflict_iff check_9c2f813d52fd_15 e
example : tests check_9c2f813d52fd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十四条（节选）　正常晋级增薪不得冲销浮动工资和浮动后固定的工资。
直接禁止行为
-/
def check_24fccb016346_14 : Rule := ⟨.direct, "正常晋级增薪", "", "冲销浮动工资和浮动后固定的工资"⟩
theorem rule_24fccb016346_14 (e : Evidence) :
    review check_24fccb016346_14 e = .conflict ↔ conflictFacts check_24fccb016346_14 e :=
  conflict_iff check_24fccb016346_14 e
example : tests check_24fccb016346_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十八条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_8216a44c56b8_18 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_8216a44c56b8_18 (e : Evidence) :
    review check_8216a44c56b8_18 e = .conflict ↔ conflictFacts check_8216a44c56b8_18 e :=
  conflict_iff check_8216a44c56b8_18 e
example : tests check_8216a44c56b8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十一条（节选）　禁止在河流、湖泊等天然水域放养只宜在完全能够人工控制环境中养殖的品种。
直接禁止行为
-/
def check_d8770e9b5b00_31 : Rule := ⟨.direct, "", "", "在河流、湖泊等天然水域放养只宜在完全能够人工控制环境中养殖的品种"⟩
theorem rule_d8770e9b5b00_31 (e : Evidence) :
    review check_d8770e9b5b00_31 e = .conflict ↔ conflictFacts check_d8770e9b5b00_31 e :=
  conflict_iff check_d8770e9b5b00_31 e
example : tests check_d8770e9b5b00_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十九条（节选）　捐赠资金不得用于红十字会在编人员以及机构的经费支出。
直接禁止行为
-/
def check_19c49ad7ff09_19 : Rule := ⟨.direct, "捐赠资金", "", "用于红十字会在编人员以及机构的经费支出"⟩
theorem rule_19c49ad7ff09_19 (e : Evidence) :
    review check_19c49ad7ff09_19 e = .conflict ↔ conflictFacts check_19c49ad7ff09_19 e :=
  conflict_iff check_19c49ad7ff09_19 e
example : tests check_19c49ad7ff09_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十五条（节选）　依法举行的集会、游行、示威，任何人不得以暴力、胁迫或者其他非法手段扰乱、冲击和破坏。
直接禁止行为
-/
def check_bdcd4dad9c90_15 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力、胁迫或者其他非法手段扰乱、冲击和破坏"⟩
theorem rule_bdcd4dad9c90_15 (e : Evidence) :
    review check_bdcd4dad9c90_15 e = .conflict ↔ conflictFacts check_bdcd4dad9c90_15 e :=
  conflict_iff check_bdcd4dad9c90_15 e
example : tests check_bdcd4dad9c90_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二十二条（节选）　外国人未经主管机关批准不得参加本市公民举行的集会、游行、示威。
须事先取得批准
-/
def check_bdcd4dad9c90_22 : Rule := ⟨.prior .approval, "外国人未经主管机关批准", "未经主管机关批准", "参加本市公民举行的集会、游行、示威"⟩
theorem rule_bdcd4dad9c90_22 (e : Evidence) :
    review check_bdcd4dad9c90_22 e = .conflict ↔ conflictFacts check_bdcd4dad9c90_22 e :=
  conflict_iff check_bdcd4dad9c90_22 e
example : tests check_bdcd4dad9c90_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十八条（节选）　不得利用收购、兼并、联营等手段骗取移民补偿资金。
直接禁止行为
-/
def check_540e00300e52_28 : Rule := ⟨.direct, "", "", "利用收购、兼并、联营等手段骗取移民补偿资金"⟩
theorem rule_540e00300e52_28 (e : Evidence) :
    review check_540e00300e52_28 e = .conflict ↔ conflictFacts check_540e00300e52_28 e :=
  conflict_iff check_540e00300e52_28 e
example : tests check_540e00300e52_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十条（节选）　区县（自治县）移民行政部门拨付迁建单位或施工单位的移民项目资金不得经新城建设指挥部（管委会）转拨。
直接禁止行为
-/
def check_540e00300e52_50 : Rule := ⟨.direct, "区县（自治县）移民行政部门拨付迁建单位或施工单位的移民项目资金", "", "经新城建设指挥部（管委会）转拨"⟩
theorem rule_540e00300e52_50 (e : Evidence) :
    review check_540e00300e52_50 e = .conflict ↔ conflictFacts check_540e00300e52_50 e :=
  conflict_iff check_540e00300e52_50 e
example : tests check_540e00300e52_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十六条（节选）　公共就业服务机构不得从事经营性活动；
直接禁止行为
-/
def check_e3ea40d64a96_26 : Rule := ⟨.direct, "公共就业服务机构", "", "从事经营性活动"⟩
theorem rule_e3ea40d64a96_26 (e : Evidence) :
    review check_e3ea40d64a96_26 e = .conflict ↔ conflictFacts check_e3ea40d64a96_26 e :=
  conflict_iff check_e3ea40d64a96_26 e
example : tests check_e3ea40d64a96_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十条（节选）　禁止在主、次干道上清洗机动车辆。
直接禁止行为
-/
def check_2d3be3925d68_50 : Rule := ⟨.direct, "", "", "在主、次干道上清洗机动车辆"⟩
theorem rule_2d3be3925d68_50 (e : Evidence) :
    review check_2d3be3925d68_50 e = .conflict ↔ conflictFacts check_2d3be3925d68_50 e :=
  conflict_iff check_2d3be3925d68_50 e
example : tests check_2d3be3925d68_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十条（节选）　建筑工程质量检测机构与所检测建设工程相关的建设、施工、监理单位，以及建筑材料、建筑构配件和设备供应单位不得有隶属关系或者其他利害关系。
直接禁止行为
-/
def check_9502480e74c6_40 : Rule := ⟨.direct, "建筑工程质量检测机构与所检测建设工程相关的建设、施工、监理单位，以及建筑材料、建筑构配件和设备供应单位", "", "有隶属关系或者其他利害关系"⟩
theorem rule_9502480e74c6_40 (e : Evidence) :
    review check_9502480e74c6_40 e = .conflict ↔ conflictFacts check_9502480e74c6_40 e :=
  conflict_iff check_9502480e74c6_40 e
example : tests check_9502480e74c6_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十二条（节选）　从事建筑活动管理的有关行政机关及其工作人员，均不得利用职权强迫管理相对人采购指定单位供应的建筑材料、建筑构配件和设备等。
直接禁止行为
-/
def check_9502480e74c6_42 : Rule := ⟨.direct, "从事建筑活动管理的有关行政机关及其工作人员，均", "", "利用职权强迫管理相对人采购指定单位供应的建筑材料、建筑构配件和设备等"⟩
theorem rule_9502480e74c6_42 (e : Evidence) :
    review check_9502480e74c6_42 e = .conflict ↔ conflictFacts check_9502480e74c6_42 e :=
  conflict_iff check_9502480e74c6_42 e
example : tests check_9502480e74c6_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第五条（节选）　建设工程勘察、设计业务由依法取得相应资质等级的单位承担，其他任何单位和个人不得承接建设工程勘察、设计业务。
直接禁止行为
-/
def check_5bd4a108cdc1_5 : Rule := ⟨.direct, "建设工程勘察、设计业务由依法取得相应资质等级的单位承担，其他任何单位和个人", "", "承接建设工程勘察、设计业务"⟩
theorem rule_5bd4a108cdc1_5 (e : Evidence) :
    review check_5bd4a108cdc1_5 e = .conflict ↔ conflictFacts check_5bd4a108cdc1_5 e :=
  conflict_iff check_5bd4a108cdc1_5 e
example : tests check_5bd4a108cdc1_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第八条（节选）　禁止建设工程勘察、设计单位超越资质许可范围或以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务。
直接禁止行为
-/
def check_5bd4a108cdc1_8 : Rule := ⟨.direct, "", "", "建设工程勘察、设计单位超越资质许可范围或以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务"⟩
theorem rule_5bd4a108cdc1_8 (e : Evidence) :
    review check_5bd4a108cdc1_8 e = .conflict ↔ conflictFacts check_5bd4a108cdc1_8 e :=
  conflict_iff check_5bd4a108cdc1_8 e
example : tests check_5bd4a108cdc1_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十三条（节选）　承包方不得转包建设工程勘察、设计业务；
直接禁止行为
-/
def check_5bd4a108cdc1_23 : Rule := ⟨.direct, "承包方", "", "转包建设工程勘察、设计业务"⟩
theorem rule_5bd4a108cdc1_23 (e : Evidence) :
    review check_5bd4a108cdc1_23 e = .conflict ↔ conflictFacts check_5bd4a108cdc1_23 e :=
  conflict_iff check_5bd4a108cdc1_23 e
example : tests check_5bd4a108cdc1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十四条（节选）　任何单位和个人不得向被拐卖的妇女、儿童及其家属或者解救人索要收买妇女、儿童所付的费用和妇女、儿童在被拐卖期间的生活费用；
直接禁止行为
-/
def check_bf225a005086_14 : Rule := ⟨.direct, "任何单位和个人", "", "向被拐卖的妇女、儿童及其家属或者解救人索要收买妇女、儿童所付的费用和妇女、儿童在被拐卖期间的生活费用"⟩
theorem rule_bf225a005086_14 (e : Evidence) :
    review check_bf225a005086_14 e = .conflict ↔ conflictFacts check_bf225a005086_14 e :=
  conflict_iff check_bf225a005086_14 e
example : tests check_bf225a005086_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十八条（节选）　禁止转让、出租、买卖、借用清真专用标志。
直接禁止行为
-/
def check_e64bb3ae9cd4_28 : Rule := ⟨.direct, "", "", "转让、出租、买卖、借用清真专用标志"⟩
theorem rule_e64bb3ae9cd4_28 (e : Evidence) :
    review check_e64bb3ae9cd4_28 e = .conflict ↔ conflictFacts check_e64bb3ae9cd4_28 e :=
  conflict_iff check_e64bb3ae9cd4_28 e
example : tests check_e64bb3ae9cd4_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十三条（节选）　旅行社设立的分社不得超越旅行社的经营范围；
直接禁止行为
-/
def check_f9de6045d20c_43 : Rule := ⟨.direct, "旅行社设立的分社", "", "超越旅行社的经营范围"⟩
theorem rule_f9de6045d20c_43 (e : Evidence) :
    review check_f9de6045d20c_43 e = .conflict ↔ conflictFacts check_f9de6045d20c_43 e :=
  conflict_iff check_f9de6045d20c_43 e
example : tests check_f9de6045d20c_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十六条（节选）　摊点服务人员不得强迫或者变相强迫旅游者购买商品、接受服务。
直接禁止行为
-/
def check_f9de6045d20c_46 : Rule := ⟨.direct, "摊点服务人员", "", "强迫或者变相强迫旅游者购买商品、接受服务"⟩
theorem rule_f9de6045d20c_46 (e : Evidence) :
    review check_f9de6045d20c_46 e = .conflict ↔ conflictFacts check_f9de6045d20c_46 e :=
  conflict_iff check_f9de6045d20c_46 e
example : tests check_f9de6045d20c_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十一条（节选）　禁止溺婴和其他残害婴儿的行为。
直接禁止行为
-/
def check_3319b6f498f7_11 : Rule := ⟨.direct, "", "", "溺婴和其他残害婴儿的行为"⟩
theorem rule_3319b6f498f7_11 (e : Evidence) :
    review check_3319b6f498f7_11 e = .conflict ↔ conflictFacts check_3319b6f498f7_11 e :=
  conflict_iff check_3319b6f498f7_11 e
example : tests check_3319b6f498f7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十六条（节选）　父母或者其他监护人不得以未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务。
直接禁止行为
-/
def check_3319b6f498f7_16 : Rule := ⟨.direct, "父母或者其他监护人", "", "以未成年人有违法犯罪行为而拒绝履行监护职责和抚养义务"⟩
theorem rule_3319b6f498f7_16 (e : Evidence) :
    review check_3319b6f498f7_16 e = .conflict ↔ conflictFacts check_3319b6f498f7_16 e :=
  conflict_iff check_3319b6f498f7_16 e
example : tests check_3319b6f498f7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十四条（节选）　中小学校园周围二百米范围和居民住宅楼内不得设置营业性歌舞娱乐场所、互联网上网服务营业场所、营业性电子游戏场所。
直接禁止行为
-/
def check_3319b6f498f7_34 : Rule := ⟨.direct, "中小学校园周围二百米范围和居民住宅楼内", "", "设置营业性歌舞娱乐场所、互联网上网服务营业场所、营业性电子游戏场所"⟩
theorem rule_3319b6f498f7_34 (e : Evidence) :
    review check_3319b6f498f7_34 e = .conflict ↔ conflictFacts check_3319b6f498f7_34 e :=
  conflict_iff check_3319b6f498f7_34 e
example : tests check_3319b6f498f7_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十七条（节选）　调查材料不得向社会公布。
直接禁止行为
-/
def check_3319b6f498f7_47 : Rule := ⟨.direct, "调查材料", "", "向社会公布"⟩
theorem rule_3319b6f498f7_47 (e : Evidence) :
    review check_3319b6f498f7_47 e = .conflict ↔ conflictFacts check_3319b6f498f7_47 e :=
  conflict_iff check_3319b6f498f7_47 e
example : tests check_3319b6f498f7_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十条（节选）　广播、电视、报刊、互联网对未成年人犯罪案件的报道，不得披露未成年人的姓名、住所、照片、图像及可能推断出该未成年人的资料。
直接禁止行为
-/
def check_3319b6f498f7_50 : Rule := ⟨.direct, "广播、电视、报刊、互联网对未成年人犯罪案件的报道，", "", "披露未成年人的姓名、住所、照片、图像及可能推断出该未成年人的资料"⟩
theorem rule_3319b6f498f7_50 (e : Evidence) :
    review check_3319b6f498f7_50 e = .conflict ↔ conflictFacts check_3319b6f498f7_50 e :=
  conflict_iff check_3319b6f498f7_50 e
example : tests check_3319b6f498f7_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十六条（节选）　禁止生产、使用有毒有害物质的单位或者个人将生产设施与村镇供水管道连接。
直接禁止行为
-/
def check_c4c5ea623b58_26 : Rule := ⟨.direct, "", "", "生产、使用有毒有害物质的单位或者个人将生产设施与村镇供水管道连接"⟩
theorem rule_c4c5ea623b58_26 (e : Evidence) :
    review check_c4c5ea623b58_26 e = .conflict ↔ conflictFacts check_c4c5ea623b58_26 e :=
  conflict_iff check_c4c5ea623b58_26 e
example : tests check_c4c5ea623b58_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十四条（节选）　市、区县（自治县）疾病预防控制和水行政主管部门所属水质检测机构按照计划开展的水质检测费用纳入本级财政预算，不得向供水单位收取。
直接禁止行为
-/
def check_c4c5ea623b58_34 : Rule := ⟨.direct, "市、区县（自治县）疾病预防控制和水行政主管部门所属水质检测机构按照计划开展的水质检测费用纳入本级财政预算，", "", "向供水单位收取"⟩
theorem rule_c4c5ea623b58_34 (e : Evidence) :
    review check_c4c5ea623b58_34 e = .conflict ↔ conflictFacts check_c4c5ea623b58_34 e :=
  conflict_iff check_c4c5ea623b58_34 e
example : tests check_c4c5ea623b58_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十九条（节选）　禁止毁林开垦和毁林采石、采砂、采土以及其他毁林行为。
直接禁止行为
-/
def check_2e959ad86fb5_19 : Rule := ⟨.direct, "", "", "毁林开垦和毁林采石、采砂、采土以及其他毁林行为"⟩
theorem rule_2e959ad86fb5_19 (e : Evidence) :
    review check_2e959ad86fb5_19 e = .conflict ↔ conflictFacts check_2e959ad86fb5_19 e :=
  conflict_iff check_2e959ad86fb5_19 e
example : tests check_2e959ad86fb5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十一条（节选）　禁止利用标准、地方标准化指导性技术文件实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_3439c55e06f6_21 : Rule := ⟨.direct, "", "", "利用标准、地方标准化指导性技术文件实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_3439c55e06f6_21 (e : Evidence) :
    review check_3439c55e06f6_21 e = .conflict ↔ conflictFacts check_3439c55e06f6_21 e :=
  conflict_iff check_3439c55e06f6_21 e
example : tests check_3439c55e06f6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十五条（节选）　不得在招用、转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾人。
直接禁止行为
-/
def check_f2bf49c1e2d0_25 : Rule := ⟨.direct, "", "", "在招用、转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾人"⟩
theorem rule_f2bf49c1e2d0_25 (e : Evidence) :
    review check_f2bf49c1e2d0_25 e = .conflict ↔ conflictFacts check_f2bf49c1e2d0_25 e :=
  conflict_iff check_f2bf49c1e2d0_25 e
example : tests check_f2bf49c1e2d0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十一条（节选）　禁止将骨灰装棺埋葬和在公墓、骨灰堂以外的地方建坟埋葬。
直接禁止行为
-/
def check_30103694f75a_11 : Rule := ⟨.direct, "", "", "将骨灰装棺埋葬和在公墓、骨灰堂以外的地方建坟埋葬"⟩
theorem rule_30103694f75a_11 (e : Evidence) :
    review check_30103694f75a_11 e = .conflict ↔ conflictFacts check_30103694f75a_11 e :=
  conflict_iff check_30103694f75a_11 e
example : tests check_30103694f75a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十二条（节选）　在允许土葬的地区，禁止在公墓和农村的公益性墓地以外的其他任何地方埋葬遗体、建造坟墓。
直接禁止行为
-/
def check_30103694f75a_12 : Rule := ⟨.direct, "在允许土葬的地区，", "", "在公墓和农村的公益性墓地以外的其他任何地方埋葬遗体、建造坟墓"⟩
theorem rule_30103694f75a_12 (e : Evidence) :
    review check_30103694f75a_12 e = .conflict ↔ conflictFacts check_30103694f75a_12 e :=
  conflict_iff check_30103694f75a_12 e
example : tests check_30103694f75a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十三条（节选）　禁止在办理丧事中搞封建迷信活动。
直接禁止行为
-/
def check_30103694f75a_13 : Rule := ⟨.direct, "", "", "在办理丧事中搞封建迷信活动"⟩
theorem rule_30103694f75a_13 (e : Evidence) :
    review check_30103694f75a_13 e = .conflict ↔ conflictFacts check_30103694f75a_13 e :=
  conflict_iff check_30103694f75a_13 e
example : tests check_30103694f75a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十四条（节选）　殡仪馆、殡仪服务站以外的单位和个人不得从事经营性的遗体运送、防腐、整容、冷藏及火化服务活动。
直接禁止行为
-/
def check_30103694f75a_14 : Rule := ⟨.direct, "殡仪馆、殡仪服务站以外的单位和个人", "", "从事经营性的遗体运送、防腐、整容、冷藏及火化服务活动"⟩
theorem rule_30103694f75a_14 (e : Evidence) :
    review check_30103694f75a_14 e = .conflict ↔ conflictFacts check_30103694f75a_14 e :=
  conflict_iff check_30103694f75a_14 e
example : tests check_30103694f75a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十六条（节选）　禁止制造、销售阴币、冥币、纸扎等封建迷信殡葬用品。
直接禁止行为
-/
def check_30103694f75a_16 : Rule := ⟨.direct, "", "", "制造、销售阴币、冥币、纸扎等封建迷信殡葬用品"⟩
theorem rule_30103694f75a_16 (e : Evidence) :
    review check_30103694f75a_16 e = .conflict ↔ conflictFacts check_30103694f75a_16 e :=
  conflict_iff check_30103694f75a_16 e
example : tests check_30103694f75a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十九条（节选）　禁止建立或恢复宗族墓地。
直接禁止行为
-/
def check_30103694f75a_19 : Rule := ⟨.direct, "", "", "建立或恢复宗族墓地"⟩
theorem rule_30103694f75a_19 (e : Evidence) :
    review check_30103694f75a_19 e = .conflict ↔ conflictFacts check_30103694f75a_19 e :=
  conflict_iff check_30103694f75a_19 e
example : tests check_30103694f75a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十一条（节选）　市、区县（自治县）人民政府及其有关部门不得以备案、注册、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍。
直接禁止行为
-/
def check_b9136bcbbbc2_11 : Rule := ⟨.direct, "市、区县（自治县）人民政府及其有关部门", "", "以备案、注册、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍"⟩
theorem rule_b9136bcbbbc2_11 (e : Evidence) :
    review check_b9136bcbbbc2_11 e = .conflict ↔ conflictFacts check_b9136bcbbbc2_11 e :=
  conflict_iff check_b9136bcbbbc2_11 e
example : tests check_b9136bcbbbc2_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十二条（节选）　禁止滥用职权实施异地执法。
直接禁止行为
-/
def check_b9136bcbbbc2_52 : Rule := ⟨.direct, "", "", "滥用职权实施异地执法"⟩
theorem rule_b9136bcbbbc2_52 (e : Evidence) :
    review check_b9136bcbbbc2_52 e = .conflict ↔ conflictFacts check_b9136bcbbbc2_52 e :=
  conflict_iff check_b9136bcbbbc2_52 e
example : tests check_b9136bcbbbc2_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第九条（节选）　无线电管理部门指配的气象专用频率、信道受国家法律保护，任何单位和个人不得占用、干扰和破坏。
直接禁止行为
-/
def check_bedca01ab4e9_9 : Rule := ⟨.direct, "无线电管理部门指配的气象专用频率、信道受国家法律保护，任何单位和个人", "", "占用、干扰和破坏"⟩
theorem rule_bedca01ab4e9_9 (e : Evidence) :
    review check_bedca01ab4e9_9 e = .conflict ↔ conflictFacts check_bedca01ab4e9_9 e :=
  conflict_iff check_bedca01ab4e9_9 e
example : tests check_bedca01ab4e9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十九条（节选）　其他组织或者个人不得以任何形式向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_655ed2704514_19 : Rule := ⟨.direct, "其他组织或者个人", "", "以任何形式向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_655ed2704514_19 (e : Evidence) :
    review check_655ed2704514_19 e = .conflict ↔ conflictFacts check_655ed2704514_19 e :=
  conflict_iff check_655ed2704514_19 e
example : tests check_655ed2704514_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十条（节选）　禁止任何其他单位和个人向社会发布水文情报预报。
直接禁止行为
-/
def check_0a720ed8e961_20 : Rule := ⟨.direct, "", "", "任何其他单位和个人向社会发布水文情报预报"⟩
theorem rule_0a720ed8e961_20 (e : Evidence) :
    review check_0a720ed8e961_20 e = .conflict ↔ conflictFacts check_0a720ed8e961_20 e :=
  conflict_iff check_0a720ed8e961_20 e
example : tests check_0a720ed8e961_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十六条（节选）　禁止实行排污许可管理的企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放废水、污水。
直接禁止行为
-/
def check_a2ce1adef102_16 : Rule := ⟨.direct, "", "", "实行排污许可管理的企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放废水、污水"⟩
theorem rule_a2ce1adef102_16 (e : Evidence) :
    review check_a2ce1adef102_16 e = .conflict ↔ conflictFacts check_a2ce1adef102_16 e :=
  conflict_iff check_a2ce1adef102_16 e
example : tests check_a2ce1adef102_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十一条（节选）　禁止从事餐饮、洗浴、洗涤、洗车等经营活动的单位和个人向雨水收集系统排放污水或者倾倒垃圾等废弃物。
直接禁止行为
-/
def check_a2ce1adef102_31 : Rule := ⟨.direct, "", "", "从事餐饮、洗浴、洗涤、洗车等经营活动的单位和个人向雨水收集系统排放污水或者倾倒垃圾等废弃物"⟩
theorem rule_a2ce1adef102_31 (e : Evidence) :
    review check_a2ce1adef102_31 e = .conflict ↔ conflictFacts check_a2ce1adef102_31 e :=
  conflict_iff check_a2ce1adef102_31 e
example : tests check_a2ce1adef102_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十五条（节选）　禁止向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废弃物和其他污染物。
直接禁止行为
-/
def check_a2ce1adef102_35 : Rule := ⟨.direct, "", "", "向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废弃物和其他污染物"⟩
theorem rule_a2ce1adef102_35 (e : Evidence) :
    review check_a2ce1adef102_35 e = .conflict ↔ conflictFacts check_a2ce1adef102_35 e :=
  conflict_iff check_a2ce1adef102_35 e
example : tests check_a2ce1adef102_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十八条（节选）　禁止采取冲滩方式进行船舶拆解作业。
直接禁止行为
-/
def check_a2ce1adef102_38 : Rule := ⟨.direct, "", "", "采取冲滩方式进行船舶拆解作业"⟩
theorem rule_a2ce1adef102_38 (e : Evidence) :
    review check_a2ce1adef102_38 e = .conflict ↔ conflictFacts check_a2ce1adef102_38 e :=
  conflict_iff check_a2ce1adef102_38 e
example : tests check_a2ce1adef102_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十八条（节选）　禁止从事对水体有污染的网箱、网栏养殖。
直接禁止行为
-/
def check_a2ce1adef102_48 : Rule := ⟨.direct, "", "", "从事对水体有污染的网箱、网栏养殖"⟩
theorem rule_a2ce1adef102_48 (e : Evidence) :
    review check_a2ce1adef102_48 e = .conflict ↔ conflictFacts check_a2ce1adef102_48 e :=
  conflict_iff check_a2ce1adef102_48 e
example : tests check_a2ce1adef102_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十一条（节选）　在地下水超采地区，禁止开采地下水。
直接禁止行为
-/
def check_53a67d8c3adb_21 : Rule := ⟨.direct, "在地下水超采地区，", "", "开采地下水"⟩
theorem rule_53a67d8c3adb_21 (e : Evidence) :
    review check_53a67d8c3adb_21 e = .conflict ↔ conflictFacts check_53a67d8c3adb_21 e :=
  conflict_iff check_53a67d8c3adb_21 e
example : tests check_53a67d8c3adb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十三条（节选）　禁止在城市、集镇等建筑物密集区直接取用地下水用于地源热泵系统。
直接禁止行为
-/
def check_53a67d8c3adb_23 : Rule := ⟨.direct, "", "", "在城市、集镇等建筑物密集区直接取用地下水用于地源热泵系统"⟩
theorem rule_53a67d8c3adb_23 (e : Evidence) :
    review check_53a67d8c3adb_23 e = .conflict ↔ conflictFacts check_53a67d8c3adb_23 e :=
  conflict_iff check_53a67d8c3adb_23 e
example : tests check_53a67d8c3adb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十四条（节选）　禁止使用、改装已经报废的船舶从事水路运输。
直接禁止行为
-/
def check_fe14586dbbc0_14 : Rule := ⟨.direct, "", "", "使用、改装已经报废的船舶从事水路运输"⟩
theorem rule_fe14586dbbc0_14 (e : Evidence) :
    review check_fe14586dbbc0_14 e = .conflict ↔ conflictFacts check_fe14586dbbc0_14 e :=
  conflict_iff check_fe14586dbbc0_14 e
example : tests check_fe14586dbbc0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十九条（节选）　禁止伪造、变造、涂改水路运输经营许可证件。
直接禁止行为
-/
def check_fe14586dbbc0_19 : Rule := ⟨.direct, "", "", "伪造、变造、涂改水路运输经营许可证件"⟩
theorem rule_fe14586dbbc0_19 (e : Evidence) :
    review check_fe14586dbbc0_19 e = .conflict ↔ conflictFacts check_fe14586dbbc0_19 e :=
  conflict_iff check_fe14586dbbc0_19 e
example : tests check_fe14586dbbc0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十五条（节选）　在河道管理范围内，禁止堆放、倾倒、掩埋、排放污染水体的物体。
直接禁止行为
-/
def check_d67616795869_15 : Rule := ⟨.direct, "在河道管理范围内，", "", "堆放、倾倒、掩埋、排放污染水体的物体"⟩
theorem rule_d67616795869_15 (e : Evidence) :
    review check_d67616795869_15 e = .conflict ↔ conflictFacts check_d67616795869_15 e :=
  conflict_iff check_d67616795869_15 e
example : tests check_d67616795869_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十三条（节选）　其他单位不得提供卫星导航定位基准信息公共服务。
直接禁止行为
-/
def check_df27ece25c7e_13 : Rule := ⟨.direct, "其他单位", "", "提供卫星导航定位基准信息公共服务"⟩
theorem rule_df27ece25c7e_13 (e : Evidence) :
    review check_df27ece25c7e_13 e = .conflict ↔ conflictFacts check_df27ece25c7e_13 e :=
  conflict_iff check_df27ece25c7e_13 e
example : tests check_df27ece25c7e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十条（节选）　行政区划地图不得进行地理要素的有偿标注和广告登载。
直接禁止行为
-/
def check_df27ece25c7e_40 : Rule := ⟨.direct, "行政区划地图", "", "进行地理要素的有偿标注和广告登载"⟩
theorem rule_df27ece25c7e_40 (e : Evidence) :
    review check_df27ece25c7e_40 e = .conflict ↔ conflictFacts check_df27ece25c7e_40 e :=
  conflict_iff check_df27ece25c7e_40 e
example : tests check_df27ece25c7e_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十四条（节选）　不得在明示的价格外增加收取费用。
直接禁止行为
-/
def check_04601ef9c3f2_14 : Rule := ⟨.direct, "", "", "在明示的价格外增加收取费用"⟩
theorem rule_04601ef9c3f2_14 (e : Evidence) :
    review check_04601ef9c3f2_14 e = .conflict ↔ conflictFacts check_04601ef9c3f2_14 e :=
  conflict_iff check_04601ef9c3f2_14 e
example : tests check_04601ef9c3f2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十四条（节选）　妥善保管洗染的衣、物，不得损坏、污染、遗失、调换。
直接禁止行为
-/
def check_04601ef9c3f2_24 : Rule := ⟨.direct, "妥善保管洗染的衣、物，", "", "损坏、污染、遗失、调换"⟩
theorem rule_04601ef9c3f2_24 (e : Evidence) :
    review check_04601ef9c3f2_24 e = .conflict ↔ conflictFacts check_04601ef9c3f2_24 e :=
  conflict_iff check_04601ef9c3f2_24 e
example : tests check_04601ef9c3f2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四十二条（节选）　禁止载客进入加油站、加气站。
直接禁止行为
-/
def check_e044c29a15fc_42 : Rule := ⟨.direct, "", "", "载客进入加油站、加气站"⟩
theorem rule_e044c29a15fc_42 (e : Evidence) :
    review check_e044c29a15fc_42 e = .conflict ↔ conflictFacts check_e044c29a15fc_42 e :=
  conflict_iff check_e044c29a15fc_42 e
example : tests check_e044c29a15fc_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四十四条（节选）　禁止在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电。
直接禁止行为
-/
def check_e044c29a15fc_44 : Rule := ⟨.direct, "", "", "在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电"⟩
theorem rule_e044c29a15fc_44 (e : Evidence) :
    review check_e044c29a15fc_44 e = .conflict ↔ conflictFacts check_e044c29a15fc_44 e :=
  conflict_iff check_e044c29a15fc_44 e
example : tests check_e044c29a15fc_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十五条（节选）　禁止伪造、冒用、倒卖、抵押、出租、出借、转让、涂改燃气经营许可证。
直接禁止行为
-/
def check_cd55c1200222_15 : Rule := ⟨.direct, "", "", "伪造、冒用、倒卖、抵押、出租、出借、转让、涂改燃气经营许可证"⟩
theorem rule_cd55c1200222_15 (e : Evidence) :
    review check_cd55c1200222_15 e = .conflict ↔ conflictFacts check_cd55c1200222_15 e :=
  conflict_iff check_cd55c1200222_15 e
example : tests check_cd55c1200222_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二十五条（节选）　液化气经营者不得将瓶装液化气委托给无危险货物运输资格的单位或个人运输。
直接禁止行为
-/
def check_cd55c1200222_25 : Rule := ⟨.direct, "液化气经营者", "", "将瓶装液化气委托给无危险货物运输资格的单位或个人运输"⟩
theorem rule_cd55c1200222_25 (e : Evidence) :
    review check_cd55c1200222_25 e = .conflict ↔ conflictFacts check_cd55c1200222_25 e :=
  conflict_iff check_cd55c1200222_25 e
example : tests check_cd55c1200222_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十六条（节选）　烟草制品零售经营者不得向未成年人出售烟草制品。
直接禁止行为
-/
def check_a833291cc530_16 : Rule := ⟨.direct, "烟草制品零售经营者", "", "向未成年人出售烟草制品"⟩
theorem rule_a833291cc530_16 (e : Evidence) :
    review check_a833291cc530_16 e = .conflict ↔ conflictFacts check_a833291cc530_16 e :=
  conflict_iff check_a833291cc530_16 e
example : tests check_a833291cc530_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十八条（节选）　禁止销售走私烟草专卖品。
直接禁止行为
-/
def check_a833291cc530_18 : Rule := ⟨.direct, "", "", "销售走私烟草专卖品"⟩
theorem rule_a833291cc530_18 (e : Evidence) :
    review check_a833291cc530_18 e = .conflict ↔ conflictFacts check_a833291cc530_18 e :=
  conflict_iff check_a833291cc530_18 e
example : tests check_a833291cc530_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十九条（节选）　禁止生产、销售假冒伪劣烟草专卖品。
直接禁止行为
-/
def check_a833291cc530_19 : Rule := ⟨.direct, "", "", "生产、销售假冒伪劣烟草专卖品"⟩
theorem rule_a833291cc530_19 (e : Evidence) :
    review check_a833291cc530_19 e = .conflict ↔ conflictFacts check_a833291cc530_19 e :=
  conflict_iff check_a833291cc530_19 e
example : tests check_a833291cc530_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十一条（节选）　禁止非法生产、销售、使用烟草专卖标识。
直接禁止行为
-/
def check_a833291cc530_21 : Rule := ⟨.direct, "", "", "非法生产、销售、使用烟草专卖标识"⟩
theorem rule_a833291cc530_21 (e : Evidence) :
    review check_a833291cc530_21 e = .conflict ↔ conflictFacts check_a833291cc530_21 e :=
  conflict_iff check_a833291cc530_21 e
example : tests check_a833291cc530_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第六条（节选）　任何机构和个人不得非法采集、提供临床用血。
直接禁止行为
-/
def check_fb96d22bf72a_6 : Rule := ⟨.direct, "任何机构和个人", "", "非法采集、提供临床用血"⟩
theorem rule_fb96d22bf72a_6 (e : Evidence) :
    review check_fb96d22bf72a_6 e = .conflict ↔ conflictFacts check_fb96d22bf72a_6 e :=
  conflict_iff check_fb96d22bf72a_6 e
example : tests check_fb96d22bf72a_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第二十四条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_fb96d22bf72a_24 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_fb96d22bf72a_24 (e : Evidence) :
    review check_fb96d22bf72a_24 e = .conflict ↔ conflictFacts check_fb96d22bf72a_24 e :=
  conflict_iff check_fb96d22bf72a_24 e
example : tests check_fb96d22bf72a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第四十五条（节选）　从事建设项目生态环境影响评价工作的技术单位、生态环境监测机构以及从事生态环境监测设备和防治污染设施维护、运营的机构，不得在有关生态环境服务活动中弄虚作假。
直接禁止行为
-/
def check_35b3ceb95a12_45 : Rule := ⟨.direct, "从事建设项目生态环境影响评价工作的技术单位、生态环境监测机构以及从事生态环境监测设备和防治污染设施维护、运营的机构，", "", "在有关生态环境服务活动中弄虚作假"⟩
theorem rule_35b3ceb95a12_45 (e : Evidence) :
    review check_35b3ceb95a12_45 e = .conflict ↔ conflictFacts check_35b3ceb95a12_45 e :=
  conflict_iff check_35b3ceb95a12_45 e
example : tests check_35b3ceb95a12_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第四十七条（节选）　禁止擅自倾倒工业固体废物。
擅自行为限制
-/
def check_35b3ceb95a12_47 : Rule := ⟨.unilateral, "", "擅自", "倾倒工业固体废物"⟩
theorem rule_35b3ceb95a12_47 (e : Evidence) :
    review check_35b3ceb95a12_47 e = .conflict ↔ conflictFacts check_35b3ceb95a12_47 e :=
  conflict_iff check_35b3ceb95a12_47 e
example : tests check_35b3ceb95a12_47 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十二条（节选）　禁止无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动。
直接禁止行为
-/
def check_35b3ceb95a12_52 : Rule := ⟨.direct, "", "", "无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动"⟩
theorem rule_35b3ceb95a12_52 (e : Evidence) :
    review check_35b3ceb95a12_52 e = .conflict ↔ conflictFacts check_35b3ceb95a12_52 e :=
  conflict_iff check_35b3ceb95a12_52 e
example : tests check_35b3ceb95a12_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
