import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十二条（节选）　示范区内原以协议出让方式取得的国有土地使用权不得擅自转让、改变用途；
擅自行为限制
-/
def check_735b9808b856_52 : Rule := ⟨.unilateral, "示范区内原以协议出让方式取得的国有土地使用权", "擅自", "转让、改变用途"⟩
theorem rule_735b9808b856_52 (e : Evidence) :
    review check_735b9808b856_52 e = .conflict ↔ conflictFacts check_735b9808b856_52 e :=
  conflict_iff check_735b9808b856_52 e
example : tests check_735b9808b856_52 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十四条（节选）　市人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_95b0e28bf0f0_24 : Rule := ⟨.direct, "市人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_95b0e28bf0f0_24 (e : Evidence) :
    review check_95b0e28bf0f0_24 e = .conflict ↔ conflictFacts check_95b0e28bf0f0_24 e :=
  conflict_iff check_95b0e28bf0f0_24 e
example : tests check_95b0e28bf0f0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十一条（节选）　禁止违反法定权限、条件、程序对经营主体的财产和企业经营者个人财产实施查封、扣押和冻结等行政强制措施；
直接禁止行为
-/
def check_00d0640f5c72_11 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序对经营主体的财产和企业经营者个人财产实施查封、扣押和冻结等行政强制措施"⟩
theorem rule_00d0640f5c72_11 (e : Evidence) :
    review check_00d0640f5c72_11 e = .conflict ↔ conflictFacts check_00d0640f5c72_11 e :=
  conflict_iff check_00d0640f5c72_11 e
example : tests check_00d0640f5c72_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十一条（节选）　办事指南中的办理条件、所需材料不得含有其他、有关等模糊性兜底要求。
直接禁止行为
-/
def check_00d0640f5c72_31 : Rule := ⟨.direct, "办事指南中的办理条件、所需材料", "", "含有其他、有关等模糊性兜底要求"⟩
theorem rule_00d0640f5c72_31 (e : Evidence) :
    review check_00d0640f5c72_31 e = .conflict ↔ conflictFacts check_00d0640f5c72_31 e :=
  conflict_iff check_00d0640f5c72_31 e
example : tests check_00d0640f5c72_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十九条（节选）　有关政府部门不得将清单以外的中介服务事项作为办理行政审批的条件。
直接禁止行为
-/
def check_00d0640f5c72_39 : Rule := ⟨.direct, "有关政府部门", "", "将清单以外的中介服务事项作为办理行政审批的条件"⟩
theorem rule_00d0640f5c72_39 (e : Evidence) :
    review check_00d0640f5c72_39 e = .conflict ↔ conflictFacts check_00d0640f5c72_39 e :=
  conflict_iff check_00d0640f5c72_39 e
example : tests check_00d0640f5c72_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十四条（节选）　首都功能核心区内禁止出租短租住房。
直接禁止行为
-/
def check_22d355d9b812_24 : Rule := ⟨.direct, "首都功能核心区内", "", "出租短租住房"⟩
theorem rule_22d355d9b812_24 (e : Evidence) :
    review check_22d355d9b812_24 e = .conflict ↔ conflictFacts check_22d355d9b812_24 e :=
  conflict_iff check_22d355d9b812_24 e
example : tests check_22d355d9b812_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十九条（节选）　房地产经纪机构不得开展住房转租经营业务。
直接禁止行为
-/
def check_22d355d9b812_39 : Rule := ⟨.direct, "房地产经纪机构", "", "开展住房转租经营业务"⟩
theorem rule_22d355d9b812_39 (e : Evidence) :
    review check_22d355d9b812_39 e = .conflict ↔ conflictFacts check_22d355d9b812_39 e :=
  conflict_iff check_22d355d9b812_39 e
example : tests check_22d355d9b812_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第七条（节选）　本市依法保护中小企业及其出资人、经营者的财产权和其他合法权益，任何单位和个人不得侵犯其合法收益。
直接禁止行为
-/
def check_6c2c6488da41_7 : Rule := ⟨.direct, "本市依法保护中小企业及其出资人、经营者的财产权和其他合法权益，任何单位和个人", "", "侵犯其合法收益"⟩
theorem rule_6c2c6488da41_7 (e : Evidence) :
    review check_6c2c6488da41_7 e = .conflict ↔ conflictFacts check_6c2c6488da41_7 e :=
  conflict_iff check_6c2c6488da41_7 e
example : tests check_6c2c6488da41_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十五条（节选）　信访人依法信访受法律保护，任何组织和个人不得压制、打击报复。
直接禁止行为
-/
def check_dc11849470fc_15 : Rule := ⟨.direct, "信访人依法信访受法律保护，任何组织和个人", "", "压制、打击报复"⟩
theorem rule_dc11849470fc_15 (e : Evidence) :
    review check_dc11849470fc_15 e = .conflict ↔ conflictFacts check_dc11849470fc_15 e :=
  conflict_iff check_dc11849470fc_15 e
example : tests check_dc11849470fc_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十条（节选）　对无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观，禁止改变原有风貌和格局。
直接禁止行为
-/
def check_ddf273c16e37_30 : Rule := ⟨.direct, "对无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观，", "", "改变原有风貌和格局"⟩
theorem rule_ddf273c16e37_30 (e : Evidence) :
    review check_ddf273c16e37_30 e = .conflict ↔ conflictFacts check_ddf273c16e37_30 e :=
  conflict_iff check_ddf273c16e37_30 e
example : tests check_ddf273c16e37_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十七条（节选）　在公园内禁止焚烧树枝树叶、垃圾和其他杂物；
直接禁止行为
-/
def check_ddf273c16e37_37 : Rule := ⟨.direct, "在公园内", "", "焚烧树枝树叶、垃圾和其他杂物"⟩
theorem rule_ddf273c16e37_37 (e : Evidence) :
    review check_ddf273c16e37_37 e = .conflict ↔ conflictFacts check_ddf273c16e37_37 e :=
  conflict_iff check_ddf273c16e37_37 e
example : tests check_ddf273c16e37_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十条（节选）　禁养区、重点管理区内禁止从事犬类养殖、销售和举办犬展览。
直接禁止行为
-/
def check_c6ae6edc5ea8_20 : Rule := ⟨.direct, "禁养区、重点管理区内", "", "从事犬类养殖、销售和举办犬展览"⟩
theorem rule_c6ae6edc5ea8_20 (e : Evidence) :
    review check_c6ae6edc5ea8_20 e = .conflict ↔ conflictFacts check_c6ae6edc5ea8_20 e :=
  conflict_iff check_c6ae6edc5ea8_20 e
example : tests check_c6ae6edc5ea8_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十二条（节选）　禁止冒用、涂改、伪造、买卖与养犬和从事犬类经营活动相关的证件、证明。
直接禁止行为
-/
def check_c6ae6edc5ea8_22 : Rule := ⟨.direct, "", "", "冒用、涂改、伪造、买卖与养犬和从事犬类经营活动相关的证件、证明"⟩
theorem rule_c6ae6edc5ea8_22 (e : Evidence) :
    review check_c6ae6edc5ea8_22 e = .conflict ↔ conflictFacts check_c6ae6edc5ea8_22 e :=
  conflict_iff check_c6ae6edc5ea8_22 e
example : tests check_c6ae6edc5ea8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十七条（节选）　不得歧视、侮辱、虐待老年人或者实施其他侵害老年人人身和财产权益的行为。
直接禁止行为
-/
def check_a5d1e412c3da_67 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待老年人或者实施其他侵害老年人人身和财产权益的行为"⟩
theorem rule_a5d1e412c3da_67 (e : Evidence) :
    review check_a5d1e412c3da_67 e = .conflict ↔ conflictFacts check_a5d1e412c3da_67 e :=
  conflict_iff check_a5d1e412c3da_67 e
example : tests check_a5d1e412c3da_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十一条（节选）　禁止改装、拆除农业机械安全设施。
直接禁止行为
-/
def check_7a1870422274_41 : Rule := ⟨.direct, "", "", "改装、拆除农业机械安全设施"⟩
theorem rule_7a1870422274_41 (e : Evidence) :
    review check_7a1870422274_41 e = .conflict ↔ conflictFacts check_7a1870422274_41 e :=
  conflict_iff check_7a1870422274_41 e
example : tests check_7a1870422274_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第三十八条（节选）　企业的合作股东和理事、经理、监事等高级管理人员，不得从事与本企业竞争或者损害本企业利益的活动。
直接禁止行为
-/
def check_60370634f57d_38 : Rule := ⟨.direct, "企业的合作股东和理事、经理、监事等高级管理人员，", "", "从事与本企业竞争或者损害本企业利益的活动"⟩
theorem rule_60370634f57d_38 (e : Evidence) :
    review check_60370634f57d_38 e = .conflict ↔ conflictFacts check_60370634f57d_38 e :=
  conflict_iff check_60370634f57d_38 e
example : tests check_60370634f57d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四十二条（节选）　企业当年没有利润时不得分配股利和提取职工积累基金。
直接禁止行为
-/
def check_60370634f57d_42 : Rule := ⟨.direct, "企业当年没有利润时", "", "分配股利和提取职工积累基金"⟩
theorem rule_60370634f57d_42 (e : Evidence) :
    review check_60370634f57d_42 e = .conflict ↔ conflictFacts check_60370634f57d_42 e :=
  conflict_iff check_60370634f57d_42 e
example : tests check_60370634f57d_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三条（节选）　农村集体资产受法律保护，禁止任何组织或者个人侵占、哄抢、私分、破坏、平调或者非法查封、扣押、冻结、没收。
直接禁止行为
-/
def check_e89f1cef2b5d_3 : Rule := ⟨.direct, "农村集体资产受法律保护，", "", "任何组织或者个人侵占、哄抢、私分、破坏、平调或者非法查封、扣押、冻结、没收"⟩
theorem rule_e89f1cef2b5d_3 (e : Evidence) :
    review check_e89f1cef2b5d_3 e = .conflict ↔ conflictFacts check_e89f1cef2b5d_3 e :=
  conflict_iff check_e89f1cef2b5d_3 e
example : tests check_e89f1cef2b5d_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十五条（节选）　公民参加本市区、乡、民族乡、镇人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_ca5e1d356da0_45 : Rule := ⟨.direct, "公民参加本市区、乡、民族乡、镇人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_ca5e1d356da0_45 (e : Evidence) :
    review check_ca5e1d356da0_45 e = .conflict ↔ conflictFacts check_ca5e1d356da0_45 e :=
  conflict_iff check_ca5e1d356da0_45 e
example : tests check_ca5e1d356da0_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十九条（节选）　代表候选人及其近亲属不得担任本选区投票选举的监票人、计票人。
直接禁止行为
-/
def check_ca5e1d356da0_49 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任本选区投票选举的监票人、计票人"⟩
theorem rule_ca5e1d356da0_49 (e : Evidence) :
    review check_ca5e1d356da0_49 e = .conflict ↔ conflictFacts check_ca5e1d356da0_49 e :=
  conflict_iff check_ca5e1d356da0_49 e
example : tests check_ca5e1d356da0_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十八条（节选）　区和乡、民族乡、镇人民代表大会代表均不得同时担任无隶属关系的其他行政区域的各级人民代表大会代表。
直接禁止行为
-/
def check_ca5e1d356da0_58 : Rule := ⟨.direct, "区和乡、民族乡、镇人民代表大会代表均", "", "同时担任无隶属关系的其他行政区域的各级人民代表大会代表"⟩
theorem rule_ca5e1d356da0_58 (e : Evidence) :
    review check_ca5e1d356da0_58 e = .conflict ↔ conflictFacts check_ca5e1d356da0_58 e :=
  conflict_iff check_ca5e1d356da0_58 e
example : tests check_ca5e1d356da0_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十四条（节选）　禁止无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动。
直接禁止行为
-/
def check_e7a45bffd17e_14 : Rule := ⟨.direct, "", "", "无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动"⟩
theorem rule_e7a45bffd17e_14 (e : Evidence) :
    review check_e7a45bffd17e_14 e = .conflict ↔ conflictFacts check_e7a45bffd17e_14 e :=
  conflict_iff check_e7a45bffd17e_14 e
example : tests check_e7a45bffd17e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第九条（节选）　未经登记不得从事司法鉴定业务。
须事先办理手续
-/
def check_366595abd7c7_9 : Rule := ⟨.prior .procedure, "未经登记", "未经登记", "从事司法鉴定业务"⟩
theorem rule_366595abd7c7_9 (e : Evidence) :
    review check_366595abd7c7_9 e = .conflict ↔ conflictFacts check_366595abd7c7_9 e :=
  conflict_iff check_366595abd7c7_9 e
example : tests check_366595abd7c7_9 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十七条（节选）　禁止将污泥及相关产品、厨余垃圾用于种植食用农产品。
直接禁止行为
-/
def check_d51425112e1d_17 : Rule := ⟨.direct, "", "", "将污泥及相关产品、厨余垃圾用于种植食用农产品"⟩
theorem rule_d51425112e1d_17 (e : Evidence) :
    review check_d51425112e1d_17 e = .conflict ↔ conflictFacts check_d51425112e1d_17 e :=
  conflict_iff check_d51425112e1d_17 e
example : tests check_d51425112e1d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第四十三条（节选）　未达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块，禁止开工建设任何与风险管控、修复无关的项目。
直接禁止行为
-/
def check_d51425112e1d_43 : Rule := ⟨.direct, "未达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块，", "", "开工建设任何与风险管控、修复无关的项目"⟩
theorem rule_d51425112e1d_43 (e : Evidence) :
    review check_d51425112e1d_43 e = .conflict ↔ conflictFacts check_d51425112e1d_43 e :=
  conflict_iff check_d51425112e1d_43 e
example : tests check_d51425112e1d_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十七条（节选）　处置涉及违法建设的房屋和土地，不得妨碍执法机关对违法建设的查处。
直接禁止行为
-/
def check_6265f046b122_47 : Rule := ⟨.direct, "处置涉及违法建设的房屋和土地，", "", "妨碍执法机关对违法建设的查处"⟩
theorem rule_6265f046b122_47 (e : Evidence) :
    review check_6265f046b122_47 e = .conflict ↔ conflictFacts check_6265f046b122_47 e :=
  conflict_iff check_6265f046b122_47 e
example : tests check_6265f046b122_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十七条（节选）　与特许经营产品、服务无关的费用，不得列入特许经营成本。
直接禁止行为
-/
def check_fa34ceb6e8d4_37 : Rule := ⟨.direct, "与特许经营产品、服务无关的费用，", "", "列入特许经营成本"⟩
theorem rule_fa34ceb6e8d4_37 (e : Evidence) :
    review check_fa34ceb6e8d4_37 e = .conflict ↔ conflictFacts check_fa34ceb6e8d4_37 e :=
  conflict_iff check_fa34ceb6e8d4_37 e
example : tests check_fa34ceb6e8d4_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第四十一条（节选）　被撤销特许经营权的企业或者其他经济组织，三年内不得参与竞争本市城市基础设施特许经营权。
直接禁止行为
-/
def check_fa34ceb6e8d4_41 : Rule := ⟨.direct, "被撤销特许经营权的企业或者其他经济组织，三年内", "", "参与竞争本市城市基础设施特许经营权"⟩
theorem rule_fa34ceb6e8d4_41 (e : Evidence) :
    review check_fa34ceb6e8d4_41 e = .conflict ↔ conflictFacts check_fa34ceb6e8d4_41 e :=
  conflict_iff check_fa34ceb6e8d4_41 e
example : tests check_fa34ceb6e8d4_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十二条（节选）　禁止挖沙、取土、烧砖、建坟、采石、采矿、建房等非种植业建设和生产经营活动；
直接禁止行为
-/
def check_afff081e271e_12 : Rule := ⟨.direct, "", "", "挖沙、取土、烧砖、建坟、采石、采矿、建房等非种植业建设和生产经营活动"⟩
theorem rule_afff081e271e_12 (e : Evidence) :
    review check_afff081e271e_12 e = .conflict ↔ conflictFacts check_afff081e271e_12 e :=
  conflict_iff check_afff081e271e_12 e
example : tests check_afff081e271e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十四条（节选）　严禁无权批准征收、占用土地的单位和个人批准征收、占用基本农田；
直接禁止行为
-/
def check_afff081e271e_14 : Rule := ⟨.direct, "", "", "无权批准征收、占用土地的单位和个人批准征收、占用基本农田"⟩
theorem rule_afff081e271e_14 (e : Evidence) :
    review check_afff081e271e_14 e = .conflict ↔ conflictFacts check_afff081e271e_14 e :=
  conflict_iff check_afff081e271e_14 e
example : tests check_afff081e271e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十八条（节选）　严禁荒芜基本农田。
直接禁止行为
-/
def check_afff081e271e_18 : Rule := ⟨.direct, "", "", "荒芜基本农田"⟩
theorem rule_afff081e271e_18 (e : Evidence) :
    review check_afff081e271e_18 e = .conflict ↔ conflictFacts check_afff081e271e_18 e :=
  conflict_iff check_afff081e271e_18 e
example : tests check_afff081e271e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二十二条（节选）　对经安全许可的大型活动，承办者不得擅自变更活动的时间、地点、内容或者扩大大型活动的举办规模。
擅自行为限制
-/
def check_6975d7e377d9_22 : Rule := ⟨.unilateral, "对经安全许可的大型活动，承办者", "擅自", "变更活动的时间、地点、内容或者扩大大型活动的举办规模"⟩
theorem rule_6975d7e377d9_22 (e : Evidence) :
    review check_6975d7e377d9_22 e = .conflict ↔ conflictFacts check_6975d7e377d9_22 e :=
  conflict_iff check_6975d7e377d9_22 e
example : tests check_6975d7e377d9_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十条（节选）　在禁燃区内，禁止新建、扩建燃烧高污染燃料的设施；
直接禁止行为
-/
def check_070b03337fb1_50 : Rule := ⟨.direct, "在禁燃区内，", "", "新建、扩建燃烧高污染燃料的设施"⟩
theorem rule_070b03337fb1_50 (e : Evidence) :
    review check_070b03337fb1_50 e = .conflict ↔ conflictFacts check_070b03337fb1_50 e :=
  conflict_iff check_070b03337fb1_50 e
example : tests check_070b03337fb1_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十九条（节选）　在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，禁止新建、改建、扩建产生油烟、异味、废气的饮食服务、服装干洗和机动车维修等项目。
直接禁止行为
-/
def check_070b03337fb1_59 : Rule := ⟨.direct, "在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，", "", "新建、改建、扩建产生油烟、异味、废气的饮食服务、服装干洗和机动车维修等项目"⟩
theorem rule_070b03337fb1_59 (e : Evidence) :
    review check_070b03337fb1_59 e = .conflict ↔ conflictFacts check_070b03337fb1_59 e :=
  conflict_iff check_070b03337fb1_59 e
example : tests check_070b03337fb1_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十三条（节选）　本市积极发展面向学龄前儿童的广播、电影电视节目、图书报刊、音像制品、游戏软件以及教具和玩具，但其内容或者产品质量不得危害学龄前儿童的身心健康。
直接禁止行为
-/
def check_6d5ae69b36cc_23 : Rule := ⟨.direct, "本市积极发展面向学龄前儿童的广播、电影电视节目、图书报刊、音像制品、游戏软件以及教具和玩具，但其内容或者产品质量", "", "危害学龄前儿童的身心健康"⟩
theorem rule_6d5ae69b36cc_23 (e : Evidence) :
    review check_6d5ae69b36cc_23 e = .conflict ↔ conflictFacts check_6d5ae69b36cc_23 e :=
  conflict_iff check_6d5ae69b36cc_23 e
example : tests check_6d5ae69b36cc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十六条（节选）　生产经营单位不得使用纳入国家和本市淘汰目录的工艺、设备。
直接禁止行为
-/
def check_714a6aeecc12_26 : Rule := ⟨.direct, "生产经营单位", "", "使用纳入国家和本市淘汰目录的工艺、设备"⟩
theorem rule_714a6aeecc12_26 (e : Evidence) :
    review check_714a6aeecc12_26 e = .conflict ↔ conflictFacts check_714a6aeecc12_26 e :=
  conflict_iff check_714a6aeecc12_26 e
example : tests check_714a6aeecc12_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十八条（节选）　在重大危险源、高压输电线路和输油、输气管道等场所和设施的安全距离范围内，规划和自然资源等有关部门不得批准新建、改建、扩建建筑物、构筑物。
直接禁止行为
-/
def check_714a6aeecc12_48 : Rule := ⟨.direct, "在重大危险源、高压输电线路和输油、输气管道等场所和设施的安全距离范围内，规划和自然资源等有关部门", "", "批准新建、改建、扩建建筑物、构筑物"⟩
theorem rule_714a6aeecc12_48 (e : Evidence) :
    review check_714a6aeecc12_48 e = .conflict ↔ conflictFacts check_714a6aeecc12_48 e :=
  conflict_iff check_714a6aeecc12_48 e
example : tests check_714a6aeecc12_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十六条（节选）　禁止在寺观教堂外修建露天宗教造像。
直接禁止行为
-/
def check_30bb351ee42a_26 : Rule := ⟨.direct, "", "", "在寺观教堂外修建露天宗教造像"⟩
theorem rule_30bb351ee42a_26 (e : Evidence) :
    review check_30bb351ee42a_26 e = .conflict ↔ conflictFacts check_30bb351ee42a_26 e :=
  conflict_iff check_30bb351ee42a_26 e
example : tests check_30bb351ee42a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十七条（节选）　不得干扰宗教活动的正常开展；
直接禁止行为
-/
def check_30bb351ee42a_27 : Rule := ⟨.direct, "", "", "干扰宗教活动的正常开展"⟩
theorem rule_30bb351ee42a_27 (e : Evidence) :
    review check_30bb351ee42a_27 e = .conflict ↔ conflictFacts check_30bb351ee42a_27 e :=
  conflict_iff check_30bb351ee42a_27 e
example : tests check_30bb351ee42a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十三条（节选）　禁止在宗教活动场所、宗教院校、指定的临时活动地点以外的公共场所、办公场所、生产经营场所传教。
直接禁止行为
-/
def check_30bb351ee42a_33 : Rule := ⟨.direct, "", "", "在宗教活动场所、宗教院校、指定的临时活动地点以外的公共场所、办公场所、生产经营场所传教"⟩
theorem rule_30bb351ee42a_33 (e : Evidence) :
    review check_30bb351ee42a_33 e = .conflict ↔ conflictFacts check_30bb351ee42a_33 e :=
  conflict_iff check_30bb351ee42a_33 e
example : tests check_30bb351ee42a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十四条（节选）　禁止在宗教院校以外的学校以及其他教育培训机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_30bb351ee42a_34 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校以及其他教育培训机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_30bb351ee42a_34 (e : Evidence) :
    review check_30bb351ee42a_34 e = .conflict ↔ conflictFacts check_30bb351ee42a_34 e :=
  conflict_iff check_30bb351ee42a_34 e
example : tests check_30bb351ee42a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十二条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房不得转让、抵押或者作为实物投资。
直接禁止行为
-/
def check_30bb351ee42a_42 : Rule := ⟨.direct, "宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房", "", "转让、抵押或者作为实物投资"⟩
theorem rule_30bb351ee42a_42 (e : Evidence) :
    review check_30bb351ee42a_42 e = .conflict ↔ conflictFacts check_30bb351ee42a_42 e :=
  conflict_iff check_30bb351ee42a_42 e
example : tests check_30bb351ee42a_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十四条（节选）　市和区、县人民政府及其教育行政部门不得以任何名义改变或者变相改变公办学校的性质。
直接禁止行为
-/
def check_92bcc0147d61_24 : Rule := ⟨.direct, "市和区、县人民政府及其教育行政部门", "", "以任何名义改变或者变相改变公办学校的性质"⟩
theorem rule_92bcc0147d61_24 (e : Evidence) :
    review check_92bcc0147d61_24 e = .conflict ↔ conflictFacts check_92bcc0147d61_24 e :=
  conflict_iff check_92bcc0147d61_24 e
example : tests check_92bcc0147d61_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四十一条（节选）　不得利用假期、公休日、课余时间组织学生进行强制补课；
直接禁止行为
-/
def check_92bcc0147d61_41 : Rule := ⟨.direct, "", "", "利用假期、公休日、课余时间组织学生进行强制补课"⟩
theorem rule_92bcc0147d61_41 (e : Evidence) :
    review check_92bcc0147d61_41 e = .conflict ↔ conflictFacts check_92bcc0147d61_41 e :=
  conflict_iff check_92bcc0147d61_41 e
example : tests check_92bcc0147d61_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十四条（节选）　任何部门不得要求农业技术推广机构上缴利润。
直接禁止行为
-/
def check_d0c79d6bb059_24 : Rule := ⟨.direct, "任何部门", "", "要求农业技术推广机构上缴利润"⟩
theorem rule_d0c79d6bb059_24 (e : Evidence) :
    review check_d0c79d6bb059_24 e = .conflict ↔ conflictFacts check_d0c79d6bb059_24 e :=
  conflict_iff check_d0c79d6bb059_24 e
example : tests check_d0c79d6bb059_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第二十九条（节选）　居民委员会成员及其近亲属不得担任居务监督委员会成员。
直接禁止行为
-/
def check_d951e40849cc_29 : Rule := ⟨.direct, "居民委员会成员及其近亲属", "", "担任居务监督委员会成员"⟩
theorem rule_d951e40849cc_29 (e : Evidence) :
    review check_d951e40849cc_29 e = .conflict ↔ conflictFacts check_d951e40849cc_29 e :=
  conflict_iff check_d951e40849cc_29 e
example : tests check_d951e40849cc_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十五条（节选）　目录以外的事项，不得派交居民委员会承担。
直接禁止行为
-/
def check_d951e40849cc_35 : Rule := ⟨.direct, "目录以外的事项，", "", "派交居民委员会承担"⟩
theorem rule_d951e40849cc_35 (e : Evidence) :
    review check_d951e40849cc_35 e = .conflict ↔ conflictFacts check_d951e40849cc_35 e :=
  conflict_iff check_d951e40849cc_35 e
example : tests check_d951e40849cc_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十四条（节选）　妇女享有从事科学、技术、文学、艺术和其他文化活动的权利，任何单位和个人不得非法干涉。
直接禁止行为
-/
def check_608c67bfe4b5_14 : Rule := ⟨.direct, "妇女享有从事科学、技术、文学、艺术和其他文化活动的权利，任何单位和个人", "", "非法干涉"⟩
theorem rule_608c67bfe4b5_14 (e : Evidence) :
    review check_608c67bfe4b5_14 e = .conflict ↔ conflictFacts check_608c67bfe4b5_14 e :=
  conflict_iff check_608c67bfe4b5_14 e
example : tests check_608c67bfe4b5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十四条（节选）　禁止以侮辱、诽谤、宣扬隐私等方式损害妇女的人格尊严。
直接禁止行为
-/
def check_608c67bfe4b5_34 : Rule := ⟨.direct, "", "", "以侮辱、诽谤、宣扬隐私等方式损害妇女的人格尊严"⟩
theorem rule_608c67bfe4b5_34 (e : Evidence) :
    review check_608c67bfe4b5_34 e = .conflict ↔ conflictFacts check_608c67bfe4b5_34 e :=
  conflict_iff check_608c67bfe4b5_34 e
example : tests check_608c67bfe4b5_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三条（节选）　不得对参加和组织工会的劳动者进行打击报复。
直接禁止行为
-/
def check_b6dee3f2f244_3 : Rule := ⟨.direct, "", "", "对参加和组织工会的劳动者进行打击报复"⟩
theorem rule_b6dee3f2f244_3 (e : Evidence) :
    review check_b6dee3f2f244_3 e = .conflict ↔ conflictFacts check_b6dee3f2f244_3 e :=
  conflict_iff check_b6dee3f2f244_3 e
example : tests check_b6dee3f2f244_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第五十条（节选）　工会财产、经费和国家拨给工会使用的不动产受法律保护，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_b6dee3f2f244_50 : Rule := ⟨.direct, "工会财产、经费和国家拨给工会使用的不动产受法律保护，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_b6dee3f2f244_50 (e : Evidence) :
    review check_b6dee3f2f244_50 e = .conflict ↔ conflictFacts check_b6dee3f2f244_50 e :=
  conflict_iff check_b6dee3f2f244_50 e
example : tests check_b6dee3f2f244_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十条（节选）　归侨、侨眷与境外亲友的联系和往来、通信自由和秘密以及互相馈赠受法律保护，任何组织或者个人不得限制和干涉。
直接禁止行为
-/
def check_5a30ec14cc75_20 : Rule := ⟨.direct, "归侨、侨眷与境外亲友的联系和往来、通信自由和秘密以及互相馈赠受法律保护，任何组织或者个人", "", "限制和干涉"⟩
theorem rule_5a30ec14cc75_20 (e : Evidence) :
    review check_5a30ec14cc75_20 e = .conflict ↔ conflictFacts check_5a30ec14cc75_20 e :=
  conflict_iff check_5a30ec14cc75_20 e
example : tests check_5a30ec14cc75_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十一条（节选）　村民委员会成员及其近亲属不得担任村务监督委员会成员。
直接禁止行为
-/
def check_7a1c3c943ebe_31 : Rule := ⟨.direct, "村民委员会成员及其近亲属", "", "担任村务监督委员会成员"⟩
theorem rule_7a1c3c943ebe_31 (e : Evidence) :
    review check_7a1c3c943ebe_31 e = .conflict ↔ conflictFacts check_7a1c3c943ebe_31 e :=
  conflict_iff check_7a1c3c943ebe_31 e
example : tests check_7a1c3c943ebe_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十四条（节选）　村民委员会成员的近亲属不得担任本村财务管理工作人员。
直接禁止行为
-/
def check_7a1c3c943ebe_34 : Rule := ⟨.direct, "村民委员会成员的近亲属", "", "担任本村财务管理工作人员"⟩
theorem rule_7a1c3c943ebe_34 (e : Evidence) :
    review check_7a1c3c943ebe_34 e = .conflict ↔ conflictFacts check_7a1c3c943ebe_34 e :=
  conflict_iff check_7a1c3c943ebe_34 e
example : tests check_7a1c3c943ebe_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十八条（节选）　目录以外的事项，不得派交村民委员会承担。
直接禁止行为
-/
def check_7a1c3c943ebe_38 : Rule := ⟨.direct, "目录以外的事项，", "", "派交村民委员会承担"⟩
theorem rule_7a1c3c943ebe_38 (e : Evidence) :
    review check_7a1c3c943ebe_38 e = .conflict ↔ conflictFacts check_7a1c3c943ebe_38 e :=
  conflict_iff check_7a1c3c943ebe_38 e
example : tests check_7a1c3c943ebe_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第二条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_d4c0b22ca88a_2 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_d4c0b22ca88a_2 (e : Evidence) :
    review check_d4c0b22ca88a_2 e = .conflict ↔ conflictFacts check_d4c0b22ca88a_2 e :=
  conflict_iff check_d4c0b22ca88a_2 e
example : tests check_d4c0b22ca88a_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十四条（节选）　其他任何组织或者个人不得向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_de0bb4aa3ade_14 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_de0bb4aa3ade_14 (e : Evidence) :
    review check_de0bb4aa3ade_14 e = .conflict ↔ conflictFacts check_de0bb4aa3ade_14 e :=
  conflict_iff check_de0bb4aa3ade_14 e
example : tests check_de0bb4aa3ade_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十条（节选）　气象无线电专用频道和信道受法律保护，任何组织或者个人不得挤占和干扰。
直接禁止行为
-/
def check_de0bb4aa3ade_20 : Rule := ⟨.direct, "气象无线电专用频道和信道受法律保护，任何组织或者个人", "", "挤占和干扰"⟩
theorem rule_de0bb4aa3ade_20 (e : Evidence) :
    review check_de0bb4aa3ade_20 e = .conflict ↔ conflictFacts check_de0bb4aa3ade_20 e :=
  conflict_iff check_de0bb4aa3ade_20 e
example : tests check_de0bb4aa3ade_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十一条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_2799126a165f_31 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_2799126a165f_31 (e : Evidence) :
    review check_2799126a165f_31 e = .conflict ↔ conflictFacts check_2799126a165f_31 e :=
  conflict_iff check_2799126a165f_31 e
example : tests check_2799126a165f_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第六条（节选）　渔业生产者所有的渔业生产设施和产品以及依法取得的养殖水面使用权受法律保护，任何单位和个人不得侵占和破坏。
直接禁止行为
-/
def check_a9d6f84a4a88_6 : Rule := ⟨.direct, "渔业生产者所有的渔业生产设施和产品以及依法取得的养殖水面使用权受法律保护，任何单位和个人", "", "侵占和破坏"⟩
theorem rule_a9d6f84a4a88_6 (e : Evidence) :
    review check_a9d6f84a4a88_6 e = .conflict ↔ conflictFacts check_a9d6f84a4a88_6 e :=
  conflict_iff check_a9d6f84a4a88_6 e
example : tests check_a9d6f84a4a88_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十条（节选）　禁止伪造水产养殖生产记录和水产养殖用药记录。
直接禁止行为
-/
def check_a9d6f84a4a88_10 : Rule := ⟨.direct, "", "", "伪造水产养殖生产记录和水产养殖用药记录"⟩
theorem rule_a9d6f84a4a88_10 (e : Evidence) :
    review check_a9d6f84a4a88_10 e = .conflict ↔ conflictFacts check_a9d6f84a4a88_10 e :=
  conflict_iff check_a9d6f84a4a88_10 e
example : tests check_a9d6f84a4a88_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十三条（节选）　渔业生产者不得销售不符合质量安全标准的水产品。
直接禁止行为
-/
def check_a9d6f84a4a88_13 : Rule := ⟨.direct, "渔业生产者", "", "销售不符合质量安全标准的水产品"⟩
theorem rule_a9d6f84a4a88_13 (e : Evidence) :
    review check_a9d6f84a4a88_13 e = .conflict ↔ conflictFacts check_a9d6f84a4a88_13 e :=
  conflict_iff check_a9d6f84a4a88_13 e
example : tests check_a9d6f84a4a88_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十五条（节选）　禁止生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
直接禁止行为
-/
def check_5f0023bddd78_15 : Rule := ⟨.direct, "", "", "生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备"⟩
theorem rule_5f0023bddd78_15 (e : Evidence) :
    review check_5f0023bddd78_15 e = .conflict ↔ conflictFacts check_5f0023bddd78_15 e :=
  conflict_iff check_5f0023bddd78_15 e
example : tests check_5f0023bddd78_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十九条（节选）　其他单位和个人不得设置、占用、撤销道路停车泊位。
直接禁止行为
-/
def check_b63be49b9f98_29 : Rule := ⟨.direct, "其他单位和个人", "", "设置、占用、撤销道路停车泊位"⟩
theorem rule_b63be49b9f98_29 (e : Evidence) :
    review check_b63be49b9f98_29 e = .conflict ↔ conflictFacts check_b63be49b9f98_29 e :=
  conflict_iff check_b63be49b9f98_29 e
example : tests check_b63be49b9f98_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十五条（节选）　禁止在蓄滞洪区分洪口门300米范围内建设妨碍行洪的建筑物和构筑物。
直接禁止行为
-/
def check_48a8b1488034_25 : Rule := ⟨.direct, "", "", "在蓄滞洪区分洪口门300米范围内建设妨碍行洪的建筑物和构筑物"⟩
theorem rule_48a8b1488034_25 (e : Evidence) :
    review check_48a8b1488034_25 e = .conflict ↔ conflictFacts check_48a8b1488034_25 e :=
  conflict_iff check_48a8b1488034_25 e
example : tests check_48a8b1488034_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十七条（节选）　禁止使用带有侮辱、歧视少数民族性质的称谓、地名和伤害少数民族感情的牌匾、字号。
直接禁止行为
-/
def check_3a418b23f3a3_27 : Rule := ⟨.direct, "", "", "使用带有侮辱、歧视少数民族性质的称谓、地名和伤害少数民族感情的牌匾、字号"⟩
theorem rule_3a418b23f3a3_27 (e : Evidence) :
    review check_3a418b23f3a3_27 e = .conflict ↔ conflictFacts check_3a418b23f3a3_27 e :=
  conflict_iff check_3a418b23f3a3_27 e
example : tests check_3a418b23f3a3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十九条（节选）　禁止转让、出租、买卖、借用清真专用标志。
直接禁止行为
-/
def check_3a418b23f3a3_29 : Rule := ⟨.direct, "", "", "转让、出租、买卖、借用清真专用标志"⟩
theorem rule_3a418b23f3a3_29 (e : Evidence) :
    review check_3a418b23f3a3_29 e = .conflict ↔ conflictFacts check_3a418b23f3a3_29 e :=
  conflict_iff check_3a418b23f3a3_29 e
example : tests check_3a418b23f3a3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第三十七条（节选）　禁止擅自挖掘道路。
擅自行为限制
-/
def check_eece1816ecf7_37 : Rule := ⟨.unilateral, "", "擅自", "挖掘道路"⟩
theorem rule_eece1816ecf7_37 (e : Evidence) :
    review check_eece1816ecf7_37 e = .conflict ↔ conflictFacts check_eece1816ecf7_37 e :=
  conflict_iff check_eece1816ecf7_37 e
example : tests check_eece1816ecf7_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六十三条（节选）　中标或者接受委托的市容环境卫生专业作业企业不得将服务项目转让或者再委托给他人。
直接禁止行为
-/
def check_eece1816ecf7_63 : Rule := ⟨.direct, "中标或者接受委托的市容环境卫生专业作业企业", "", "将服务项目转让或者再委托给他人"⟩
theorem rule_eece1816ecf7_63 (e : Evidence) :
    review check_eece1816ecf7_63 e = .conflict ↔ conflictFacts check_eece1816ecf7_63 e :=
  conflict_iff check_eece1816ecf7_63 e
example : tests check_eece1816ecf7_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十四条（节选）　施工单位不得转包或者违法分包工程。
直接禁止行为
-/
def check_635dcb8af2d1_34 : Rule := ⟨.direct, "施工单位", "", "转包或者违法分包工程"⟩
theorem rule_635dcb8af2d1_34 (e : Evidence) :
    review check_635dcb8af2d1_34 e = .conflict ↔ conflictFacts check_635dcb8af2d1_34 e :=
  conflict_iff check_635dcb8af2d1_34 e
example : tests check_635dcb8af2d1_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第一百零二条（节选）　建设、勘察、设计、施工、监理单位项目负责人和注册执业人员因过错造成涉及结构安全、主要使用功能等重大质量问题的，二年以内不得担任项目负责人。
直接禁止行为
-/
def check_635dcb8af2d1_102 : Rule := ⟨.direct, "建设、勘察、设计、施工、监理单位项目负责人和注册执业人员因过错造成涉及结构安全、主要使用功能等重大质量问题的，二年以内", "", "担任项目负责人"⟩
theorem rule_635dcb8af2d1_102 (e : Evidence) :
    review check_635dcb8af2d1_102 e = .conflict ↔ conflictFacts check_635dcb8af2d1_102 e :=
  conflict_iff check_635dcb8af2d1_102 e
example : tests check_635dcb8af2d1_102 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十九条（节选）　技术合同登记机构不得从事经营活动。
直接禁止行为
-/
def check_c045ca4c6261_29 : Rule := ⟨.direct, "技术合同登记机构", "", "从事经营活动"⟩
theorem rule_c045ca4c6261_29 (e : Evidence) :
    review check_c045ca4c6261_29 e = .conflict ↔ conflictFacts check_c045ca4c6261_29 e :=
  conflict_iff check_c045ca4c6261_29 e
example : tests check_c045ca4c6261_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十条（节选）　招标人不得以获得本地区、本行业奖项作为投标条件或者以不合理的地域、行业、所有制等条件限制、排斥潜在投标人投标；
直接禁止行为
-/
def check_2acedd4bc502_20 : Rule := ⟨.direct, "招标人", "", "以获得本地区、本行业奖项作为投标条件或者以不合理的地域、行业、所有制等条件限制、排斥潜在投标人投标"⟩
theorem rule_2acedd4bc502_20 (e : Evidence) :
    review check_2acedd4bc502_20 e = .conflict ↔ conflictFacts check_2acedd4bc502_20 e :=
  conflict_iff check_2acedd4bc502_20 e
example : tests check_2acedd4bc502_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十三条（节选）　投标人不得相互约定抬高或者压低投标报价；
直接禁止行为
-/
def check_2acedd4bc502_23 : Rule := ⟨.direct, "投标人", "", "相互约定抬高或者压低投标报价"⟩
theorem rule_2acedd4bc502_23 (e : Evidence) :
    review check_2acedd4bc502_23 e = .conflict ↔ conflictFacts check_2acedd4bc502_23 e :=
  conflict_iff check_2acedd4bc502_23 e
example : tests check_2acedd4bc502_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十五条（节选）　旅游购物场所经营者、另行付费旅游项目经营者，不得以回扣、人头费或者奖励费等财物或者其他手段给予旅行社、导游、旅游客运车辆驾驶人员贿赂。
直接禁止行为
-/
def check_4c578a87a59e_45 : Rule := ⟨.direct, "旅游购物场所经营者、另行付费旅游项目经营者，", "", "以回扣、人头费或者奖励费等财物或者其他手段给予旅行社、导游、旅游客运车辆驾驶人员贿赂"⟩
theorem rule_4c578a87a59e_45 (e : Evidence) :
    review check_4c578a87a59e_45 e = .conflict ↔ conflictFacts check_4c578a87a59e_45 e :=
  conflict_iff check_4c578a87a59e_45 e
example : tests check_4c578a87a59e_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第三条（节选）　禁止在本市行政区域内实施无人驾驶航空器飞行活动。
直接禁止行为
-/
def check_af87a787019d_3 : Rule := ⟨.direct, "", "", "在本市行政区域内实施无人驾驶航空器飞行活动"⟩
theorem rule_af87a787019d_3 (e : Evidence) :
    review check_af87a787019d_3 e = .conflict ↔ conflictFacts check_af87a787019d_3 e :=
  conflict_iff check_af87a787019d_3 e
example : tests check_af87a787019d_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第四条（节选）　禁止向在本市行政区域内的单位和个人销售、出租无人驾驶航空器及其核心部件。
直接禁止行为
-/
def check_af87a787019d_4 : Rule := ⟨.direct, "", "", "向在本市行政区域内的单位和个人销售、出租无人驾驶航空器及其核心部件"⟩
theorem rule_af87a787019d_4 (e : Evidence) :
    review check_af87a787019d_4 e = .conflict ↔ conflictFacts check_af87a787019d_4 e :=
  conflict_iff check_af87a787019d_4 e
example : tests check_af87a787019d_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第五条（节选）　禁止非法破解无人驾驶航空器运行控制系统和改变无人驾驶航空器出厂性能、参数。
直接禁止行为
-/
def check_af87a787019d_5 : Rule := ⟨.direct, "", "", "非法破解无人驾驶航空器运行控制系统和改变无人驾驶航空器出厂性能、参数"⟩
theorem rule_af87a787019d_5 (e : Evidence) :
    review check_af87a787019d_5 e = .conflict ↔ conflictFacts check_af87a787019d_5 e :=
  conflict_iff check_af87a787019d_5 e
example : tests check_af87a787019d_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十三条（节选）　不得录用具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员。
直接禁止行为
-/
def check_1885527c062b_33 : Rule := ⟨.direct, "", "", "录用具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员"⟩
theorem rule_1885527c062b_33 (e : Evidence) :
    review check_1885527c062b_33 e = .conflict ↔ conflictFacts check_1885527c062b_33 e :=
  conflict_iff check_1885527c062b_33 e
example : tests check_1885527c062b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十二条（节选）　任何单位和个人不得干扰远程排放管理系统的功能；
直接禁止行为
-/
def check_bb673a918136_12 : Rule := ⟨.direct, "任何单位和个人", "", "干扰远程排放管理系统的功能"⟩
theorem rule_bb673a918136_12 (e : Evidence) :
    review check_bb673a918136_12 e = .conflict ↔ conflictFacts check_bb673a918136_12 e :=
  conflict_iff check_bb673a918136_12 e
example : tests check_bb673a918136_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第二条（节选）　未经许可不得从事或者组织从事客运经营。
须事先办理手续
-/
def check_55e51e2ce587_2 : Rule := ⟨.prior .procedure, "未经许可", "未经许可", "从事或者组织从事客运经营"⟩
theorem rule_55e51e2ce587_2 (e : Evidence) :
    review check_55e51e2ce587_2 e = .conflict ↔ conflictFacts check_55e51e2ce587_2 e :=
  conflict_iff check_55e51e2ce587_2 e
example : tests check_55e51e2ce587_2 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十一条（节选）　禁止其他单位和个人经营遗体运送业务。
直接禁止行为
-/
def check_fcc798a40ffb_11 : Rule := ⟨.direct, "", "", "其他单位和个人经营遗体运送业务"⟩
theorem rule_fcc798a40ffb_11 (e : Evidence) :
    review check_fcc798a40ffb_11 e = .conflict ↔ conflictFacts check_fcc798a40ffb_11 e :=
  conflict_iff check_fcc798a40ffb_11 e
example : tests check_fcc798a40ffb_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十二条（节选）　禁止在殡仪活动中妨害公共秩序、危害公共安全、侵害他人合法权益。
直接禁止行为
-/
def check_fcc798a40ffb_12 : Rule := ⟨.direct, "", "", "在殡仪活动中妨害公共秩序、危害公共安全、侵害他人合法权益"⟩
theorem rule_fcc798a40ffb_12 (e : Evidence) :
    review check_fcc798a40ffb_12 e = .conflict ↔ conflictFacts check_fcc798a40ffb_12 e :=
  conflict_iff check_fcc798a40ffb_12 e
example : tests check_fcc798a40ffb_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十六条（节选）　禁止将骨灰装棺埋葬。
直接禁止行为
-/
def check_fcc798a40ffb_16 : Rule := ⟨.direct, "", "", "将骨灰装棺埋葬"⟩
theorem rule_fcc798a40ffb_16 (e : Evidence) :
    review check_fcc798a40ffb_16 e = .conflict ↔ conflictFacts check_fcc798a40ffb_16 e :=
  conflict_iff check_fcc798a40ffb_16 e
example : tests check_fcc798a40ffb_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十九条（节选）　禁止在公墓以外修墓立碑。
直接禁止行为
-/
def check_fcc798a40ffb_19 : Rule := ⟨.direct, "", "", "在公墓以外修墓立碑"⟩
theorem rule_fcc798a40ffb_19 (e : Evidence) :
    review check_fcc798a40ffb_19 e = .conflict ↔ conflictFacts check_fcc798a40ffb_19 e :=
  conflict_iff check_fcc798a40ffb_19 e
example : tests check_fcc798a40ffb_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第二十二条（节选）　禁止出租寿穴。
直接禁止行为
-/
def check_fcc798a40ffb_22 : Rule := ⟨.direct, "", "", "出租寿穴"⟩
theorem rule_fcc798a40ffb_22 (e : Evidence) :
    review check_fcc798a40ffb_22 e = .conflict ↔ conflictFacts check_fcc798a40ffb_22 e :=
  conflict_iff check_fcc798a40ffb_22 e
example : tests check_fcc798a40ffb_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第二十三条（节选）　禁止任何单位或者个人制造、销售冥票和纸人、纸马等封建迷信殡葬用品。
直接禁止行为
-/
def check_fcc798a40ffb_23 : Rule := ⟨.direct, "", "", "任何单位或者个人制造、销售冥票和纸人、纸马等封建迷信殡葬用品"⟩
theorem rule_fcc798a40ffb_23 (e : Evidence) :
    review check_fcc798a40ffb_23 e = .conflict ↔ conflictFacts check_fcc798a40ffb_23 e :=
  conflict_iff check_fcc798a40ffb_23 e
example : tests check_fcc798a40ffb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第二十六条（节选）　其他单位或者个人不得向社会发布气象灾害预警信息。
直接禁止行为
-/
def check_3672cad15814_26 : Rule := ⟨.direct, "其他单位或者个人", "", "向社会发布气象灾害预警信息"⟩
theorem rule_3672cad15814_26 (e : Evidence) :
    review check_3672cad15814_26 e = .conflict ↔ conflictFacts check_3672cad15814_26 e :=
  conflict_iff check_3672cad15814_26 e
example : tests check_3672cad15814_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十三条（节选）　禁止在二十五度以上陡坡地开垦、放牧和种植农作物。
直接禁止行为
-/
def check_59c897e1fced_13 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦、放牧和种植农作物"⟩
theorem rule_59c897e1fced_13 (e : Evidence) :
    review check_59c897e1fced_13 e = .conflict ↔ conflictFacts check_59c897e1fced_13 e :=
  conflict_iff check_59c897e1fced_13 e
example : tests check_59c897e1fced_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十四条（节选）　禁止新建、扩建制浆、制革、电镀、印染、有色冶炼、氯碱、农药合成、炼焦等对水体有严重污染的项目。
直接禁止行为
-/
def check_c07088b7d566_34 : Rule := ⟨.direct, "", "", "新建、扩建制浆、制革、电镀、印染、有色冶炼、氯碱、农药合成、炼焦等对水体有严重污染的项目"⟩
theorem rule_c07088b7d566_34 (e : Evidence) :
    review check_c07088b7d566_34 e = .conflict ↔ conflictFacts check_c07088b7d566_34 e :=
  conflict_iff check_c07088b7d566_34 e
example : tests check_c07088b7d566_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十条（节选）　禁止采用倾倒、堆放、直接填埋的方式处置污泥。
直接禁止行为
-/
def check_c07088b7d566_40 : Rule := ⟨.direct, "", "", "采用倾倒、堆放、直接填埋的方式处置污泥"⟩
theorem rule_c07088b7d566_40 (e : Evidence) :
    review check_c07088b7d566_40 e = .conflict ↔ conflictFacts check_c07088b7d566_40 e :=
  conflict_iff check_c07088b7d566_40 e
example : tests check_c07088b7d566_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十七条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目。
直接禁止行为
-/
def check_c07088b7d566_57 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_c07088b7d566_57 (e : Evidence) :
    review check_c07088b7d566_57 e = .conflict ↔ conflictFacts check_c07088b7d566_57 e :=
  conflict_iff check_c07088b7d566_57 e
example : tests check_c07088b7d566_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十六条（节选）　禁止违反禁渔区、禁渔期的规定从事捕捞活动。
直接禁止行为
-/
def check_a1d28a3cc3d7_46 : Rule := ⟨.direct, "", "", "违反禁渔区、禁渔期的规定从事捕捞活动"⟩
theorem rule_a1d28a3cc3d7_46 (e : Evidence) :
    review check_a1d28a3cc3d7_46 e = .conflict ↔ conflictFacts check_a1d28a3cc3d7_46 e :=
  conflict_iff check_a1d28a3cc3d7_46 e
example : tests check_a1d28a3cc3d7_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四十四条（节选）　保密地图和内部地图不得以任何形式公开出版、发行、销售或者展示。
直接禁止行为
-/
def check_c48ba73bd3a9_44 : Rule := ⟨.direct, "保密地图和内部地图", "", "以任何形式公开出版、发行、销售或者展示"⟩
theorem rule_c48ba73bd3a9_44 (e : Evidence) :
    review check_c48ba73bd3a9_44 e = .conflict ↔ conflictFacts check_c48ba73bd3a9_44 e :=
  conflict_iff check_c48ba73bd3a9_44 e
example : tests check_c48ba73bd3a9_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四十五条（节选）　地图编制、展示单位不得在普通地图、内部地图上刊登广告。
直接禁止行为
-/
def check_c48ba73bd3a9_45 : Rule := ⟨.direct, "地图编制、展示单位", "", "在普通地图、内部地图上刊登广告"⟩
theorem rule_c48ba73bd3a9_45 (e : Evidence) :
    review check_c48ba73bd3a9_45 e = .conflict ↔ conflictFacts check_c48ba73bd3a9_45 e :=
  conflict_iff check_c48ba73bd3a9_45 e
example : tests check_c48ba73bd3a9_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十九条（节选）　规划和自然资源、住房城乡建设、消防监管部门及其工作人员进行消防设计审查、消防验收、备案和抽查以及消防安全检查等，不得收取费用；
直接禁止行为
-/
def check_e9ae54ac125c_89 : Rule := ⟨.direct, "规划和自然资源、住房城乡建设、消防监管部门及其工作人员进行消防设计审查、消防验收、备案和抽查以及消防安全检查等，", "", "收取费用"⟩
theorem rule_e9ae54ac125c_89 (e : Evidence) :
    review check_e9ae54ac125c_89 e = .conflict ↔ conflictFacts check_e9ae54ac125c_89 e :=
  conflict_iff check_e9ae54ac125c_89 e
example : tests check_e9ae54ac125c_89 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十一条（节选）　恢复原状前不得开展湿地保护以外的其他活动。
直接禁止行为
-/
def check_89753a224609_41 : Rule := ⟨.direct, "恢复原状前", "", "开展湿地保护以外的其他活动"⟩
theorem rule_89753a224609_41 (e : Evidence) :
    review check_89753a224609_41 e = .conflict ↔ conflictFacts check_89753a224609_41 e :=
  conflict_iff check_89753a224609_41 e
example : tests check_89753a224609_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十五条（节选）　规划城市道路、城市公共绿地、城市河道等公共区域不得划入物业管理区域。
直接禁止行为
-/
def check_f6387d871123_15 : Rule := ⟨.direct, "规划城市道路、城市公共绿地、城市河道等公共区域", "", "划入物业管理区域"⟩
theorem rule_f6387d871123_15 (e : Evidence) :
    review check_f6387d871123_15 e = .conflict ↔ conflictFacts check_f6387d871123_15 e :=
  conflict_iff check_f6387d871123_15 e
example : tests check_f6387d871123_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十三条（节选）　临时管理规约不得侵害物业买受人的合法权益。
直接禁止行为
-/
def check_f6387d871123_23 : Rule := ⟨.direct, "临时管理规约", "", "侵害物业买受人的合法权益"⟩
theorem rule_f6387d871123_23 (e : Evidence) :
    review check_f6387d871123_23 e = .conflict ↔ conflictFacts check_f6387d871123_23 e :=
  conflict_iff check_f6387d871123_23 e
example : tests check_f6387d871123_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十六条（节选）　禁止在本市生产、销售超薄塑料袋。
直接禁止行为
-/
def check_1cbc7a1b3f49_26 : Rule := ⟨.direct, "", "", "在本市生产、销售超薄塑料袋"⟩
theorem rule_1cbc7a1b3f49_26 (e : Evidence) :
    review check_1cbc7a1b3f49_26 e = .conflict ↔ conflictFacts check_1cbc7a1b3f49_26 e :=
  conflict_iff check_1cbc7a1b3f49_26 e
example : tests check_1cbc7a1b3f49_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十六条（节选）　供水设施的管理责任单位及其工作人员不得拒绝或者隐瞒。
直接禁止行为
-/
def check_9760137ced04_16 : Rule := ⟨.direct, "供水设施的管理责任单位及其工作人员", "", "拒绝或者隐瞒"⟩
theorem rule_9760137ced04_16 (e : Evidence) :
    review check_9760137ced04_16 e = .conflict ↔ conflictFacts check_9760137ced04_16 e :=
  conflict_iff check_9760137ced04_16 e
example : tests check_9760137ced04_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十条（节选）　禁止采取破坏性开采方法开采矿产资源。
直接禁止行为
-/
def check_d3a0e77d33e0_20 : Rule := ⟨.direct, "", "", "采取破坏性开采方法开采矿产资源"⟩
theorem rule_d3a0e77d33e0_20 (e : Evidence) :
    review check_d3a0e77d33e0_20 e = .conflict ↔ conflictFacts check_d3a0e77d33e0_20 e :=
  conflict_iff check_d3a0e77d33e0_20 e
example : tests check_d3a0e77d33e0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第五条（节选）　禁止以科学为名从事封建迷信、反科学、伪科学的活动。
直接禁止行为
-/
def check_d02355c26278_5 : Rule := ⟨.direct, "", "", "以科学为名从事封建迷信、反科学、伪科学的活动"⟩
theorem rule_d02355c26278_5 (e : Evidence) :
    review check_d02355c26278_5 e = .conflict ↔ conflictFacts check_d02355c26278_5 e :=
  conflict_iff check_d02355c26278_5 e
example : tests check_d02355c26278_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十四条（节选）　国家投资兴建的科普场所、设施，禁止出租、出借或者以其他形式改作他用。
直接禁止行为
-/
def check_d02355c26278_24 : Rule := ⟨.direct, "国家投资兴建的科普场所、设施，", "", "出租、出借或者以其他形式改作他用"⟩
theorem rule_d02355c26278_24 (e : Evidence) :
    review check_d02355c26278_24 e = .conflict ↔ conflictFacts check_d02355c26278_24 e :=
  conflict_iff check_d02355c26278_24 e
example : tests check_d02355c26278_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第六条（节选）　禁止歧视、侮辱精神疾病患者及其家庭成员；
直接禁止行为
-/
def check_20a816d10e6c_6 : Rule := ⟨.direct, "", "", "歧视、侮辱精神疾病患者及其家庭成员"⟩
theorem rule_20a816d10e6c_6 (e : Evidence) :
    review check_20a816d10e6c_6 e = .conflict ↔ conflictFacts check_20a816d10e6c_6 e :=
  conflict_iff check_20a816d10e6c_6 e
example : tests check_20a816d10e6c_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十二条（节选）　心理咨询机构不得从事精神疾病的诊断、治疗。
直接禁止行为
-/
def check_20a816d10e6c_22 : Rule := ⟨.direct, "心理咨询机构", "", "从事精神疾病的诊断、治疗"⟩
theorem rule_20a816d10e6c_22 (e : Evidence) :
    review check_20a816d10e6c_22 e = .conflict ↔ conflictFacts check_20a816d10e6c_22 e :=
  conflict_iff check_20a816d10e6c_22 e
example : tests check_20a816d10e6c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十八条（节选）　与精神疾病患者有人身或者财产利害关系的医师，不得为其进行诊断、诊断复核、会诊和治疗。
直接禁止行为
-/
def check_20a816d10e6c_28 : Rule := ⟨.direct, "与精神疾病患者有人身或者财产利害关系的医师，", "", "为其进行诊断、诊断复核、会诊和治疗"⟩
theorem rule_20a816d10e6c_28 (e : Evidence) :
    review check_20a816d10e6c_28 e = .conflict ↔ conflictFacts check_20a816d10e6c_28 e :=
  conflict_iff check_20a816d10e6c_28 e
example : tests check_20a816d10e6c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十五条（节选）　被监督检查的单位和人员不得拒绝、阻挠、妨碍行政执法人员依法进行监督检查。
直接禁止行为
-/
def check_0073d439641f_55 : Rule := ⟨.direct, "被监督检查的单位和人员", "", "拒绝、阻挠、妨碍行政执法人员依法进行监督检查"⟩
theorem rule_0073d439641f_55 (e : Evidence) :
    review check_0073d439641f_55 e = .conflict ↔ conflictFacts check_0073d439641f_55 e :=
  conflict_iff check_0073d439641f_55 e
example : tests check_0073d439641f_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三条（节选）　禁止侮辱、诽谤、殴打、虐待和遗弃老年人。
直接禁止行为
-/
def check_e5aafec255f5_3 : Rule := ⟨.direct, "", "", "侮辱、诽谤、殴打、虐待和遗弃老年人"⟩
theorem rule_e5aafec255f5_3 (e : Evidence) :
    review check_e5aafec255f5_3 e = .conflict ↔ conflictFacts check_e5aafec255f5_3 e :=
  conflict_iff check_e5aafec255f5_3 e
example : tests check_e5aafec255f5_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十二条（节选）　禁止产生或者使用有毒有害物质的单位将其生产用水管网与供水管网直接连接；
直接禁止行为
-/
def check_a06122e15e49_32 : Rule := ⟨.direct, "", "", "产生或者使用有毒有害物质的单位将其生产用水管网与供水管网直接连接"⟩
theorem rule_a06122e15e49_32 (e : Evidence) :
    review check_a06122e15e49_32 e = .conflict ↔ conflictFacts check_a06122e15e49_32 e :=
  conflict_iff check_a06122e15e49_32 e
example : tests check_a06122e15e49_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十二条（节选）　不得允许非法的道路运输经营者和车辆进入场站经营。
直接禁止行为
-/
def check_80728dd05c7f_32 : Rule := ⟨.direct, "", "", "允许非法的道路运输经营者和车辆进入场站经营"⟩
theorem rule_80728dd05c7f_32 (e : Evidence) :
    review check_80728dd05c7f_32 e = .conflict ↔ conflictFacts check_80728dd05c7f_32 e :=
  conflict_iff check_80728dd05c7f_32 e
example : tests check_80728dd05c7f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十六条（节选）　禁止擅自实施放生活动。
擅自行为限制
-/
def check_57c160480a31_16 : Rule := ⟨.unilateral, "", "擅自", "实施放生活动"⟩
theorem rule_57c160480a31_16 (e : Evidence) :
    review check_57c160480a31_16 e = .conflict ↔ conflictFacts check_57c160480a31_16 e :=
  conflict_iff check_57c160480a31_16 e
example : tests check_57c160480a31_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三十条（节选）　禁止为违反野生动物保护管理法律法规的行为制作、发布广告。
直接禁止行为
-/
def check_57c160480a31_30 : Rule := ⟨.direct, "", "", "为违反野生动物保护管理法律法规的行为制作、发布广告"⟩
theorem rule_57c160480a31_30 (e : Evidence) :
    review check_57c160480a31_30 e = .conflict ↔ conflictFacts check_57c160480a31_30 e :=
  conflict_iff check_57c160480a31_30 e
example : tests check_57c160480a31_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三条（节选）　院前医疗急救与非急救医疗转运实行分类服务和管理，非急救医疗转运不得占用院前医疗急救资源。
直接禁止行为
-/
def check_07bdbb0617bb_3 : Rule := ⟨.direct, "院前医疗急救与非急救医疗转运实行分类服务和管理，非急救医疗转运", "", "占用院前医疗急救资源"⟩
theorem rule_07bdbb0617bb_3 (e : Evidence) :
    review check_07bdbb0617bb_3 e = .conflict ↔ conflictFacts check_07bdbb0617bb_3 e :=
  conflict_iff check_07bdbb0617bb_3 e
example : tests check_07bdbb0617bb_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十六条（节选）　院前医疗急救机构、院内医疗急救机构及其急救人员依法开展院前医疗急救活动受法律保护，任何单位和个人不得干扰、阻碍其正常工作。
直接禁止行为
-/
def check_07bdbb0617bb_36 : Rule := ⟨.direct, "院前医疗急救机构、院内医疗急救机构及其急救人员依法开展院前医疗急救活动受法律保护，任何单位和个人", "", "干扰、阻碍其正常工作"⟩
theorem rule_07bdbb0617bb_36 (e : Evidence) :
    review check_07bdbb0617bb_36 e = .conflict ↔ conflictFacts check_07bdbb0617bb_36 e :=
  conflict_iff check_07bdbb0617bb_36 e
example : tests check_07bdbb0617bb_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十六条（节选）　禁止携带电动自行车电池进入居住建筑。
直接禁止行为
-/
def check_3b6d4c5db074_36 : Rule := ⟨.direct, "", "", "携带电动自行车电池进入居住建筑"⟩
theorem rule_3b6d4c5db074_36 (e : Evidence) :
    review check_3b6d4c5db074_36 e = .conflict ↔ conflictFacts check_3b6d4c5db074_36 e :=
  conflict_iff check_3b6d4c5db074_36 e
example : tests check_3b6d4c5db074_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
