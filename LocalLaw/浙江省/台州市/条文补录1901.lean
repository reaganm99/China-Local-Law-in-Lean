import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第八条（节选）　鼓励企业建立和完善信用管理制度，运用大数据、互联网等现代科技手段开展信用管理和风险防控。
政策表述与事项
-/
def check_e1917e0f8ae2_8 : Rule := ⟨"", [.encourage], .none, "企业建立和完善信用管理制度，运用大数据、互联网等现代科技手段开展信用管理和风险防控"⟩
theorem rule_e1917e0f8ae2_8 (e : Evidence) (cs : List Claim) :
    review check_e1917e0f8ae2_8 e cs = .matchesText ↔ applies check_e1917e0f8ae2_8 e cs :=
  matches_iff check_e1917e0f8ae2_8 e cs
example : tests check_e1917e0f8ae2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第十七条（节选）　鼓励行业协会、企业和其他市场主体在会员管理、生产经营、市场交易等活动中，依法查询企业信用信息或者信用报告。
政策表述与事项
-/
def check_e1917e0f8ae2_17 : Rule := ⟨"", [.encourage], .none, "行业协会、企业和其他市场主体在会员管理、生产经营、市场交易等活动中，依法查询企业信用信息或者信用报告"⟩
theorem rule_e1917e0f8ae2_17 (e : Evidence) (cs : List Claim) :
    review check_e1917e0f8ae2_17 e cs = .matchesText ↔ applies check_e1917e0f8ae2_17 e cs :=
  matches_iff check_e1917e0f8ae2_17 e cs
example : tests check_e1917e0f8ae2_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十七条（节选）　鼓励和支持单位、个人在传统村落内设立传统文化教育基地、博物馆、陈列馆、纪念馆和非物质文化遗产传习、展示场所，传承优秀传统文化。
政策表述与事项
-/
def check_eb7ff3bd2059_27 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人在传统村落内设立传统文化教育基地、博物馆、陈列馆、纪念馆和非物质文化遗产传习、展示场所，传承优秀传统文化"⟩
theorem rule_eb7ff3bd2059_27 (e : Evidence) (cs : List Claim) :
    review check_eb7ff3bd2059_27 e cs = .matchesText ↔ applies check_eb7ff3bd2059_27 e cs :=
  matches_iff check_eb7ff3bd2059_27 e cs
example : tests check_eb7ff3bd2059_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三十条（节选）　支持传统村落所在地的村集体经济组织，参与传统村落保护和利用。
政策表述与事项
-/
def check_eb7ff3bd2059_30 : Rule := ⟨"", [.support], .none, "传统村落所在地的村集体经济组织，参与传统村落保护和利用"⟩
theorem rule_eb7ff3bd2059_30 (e : Evidence) (cs : List Claim) :
    review check_eb7ff3bd2059_30 e cs = .matchesText ↔ applies check_eb7ff3bd2059_30 e cs :=
  matches_iff check_eb7ff3bd2059_30 e cs
example : tests check_eb7ff3bd2059_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十一条（节选）　鼓励片区发展现代种植业、现代养殖业、农产品加工业、农资农机产业、乡村商贸流通业、乡村资源环保产业、乡村休闲旅游业等产业，促进片区一二三产业融合发展。
政策表述与事项
-/
def check_09e0775738ae_11 : Rule := ⟨"", [.encourage], .none, "片区发展现代种植业、现代养殖业、农产品加工业、农资农机产业、乡村商贸流通业、乡村资源环保产业、乡村休闲旅游业等产业，促进片区一二三产业融合发展"⟩
theorem rule_09e0775738ae_11 (e : Evidence) (cs : List Claim) :
    review check_09e0775738ae_11 e cs = .matchesText ↔ applies check_09e0775738ae_11 e cs :=
  matches_iff check_09e0775738ae_11 e cs
example : tests check_09e0775738ae_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十三条（节选）　鼓励各类市场主体依法参与片区建设和经营，通过推行股金、薪金、租金等多元化收入分配方式，与农村集体经济组织、农户之间建立紧密型利益联结机制，促进片区发展和农民增收。
政策表述与事项
-/
def check_09e0775738ae_13 : Rule := ⟨"", [.encourage], .none, "各类市场主体依法参与片区建设和经营，通过推行股金、薪金、租金等多元化收入分配方式，与农村集体经济组织、农户之间建立紧密型利益联结机制，促进片区发展和农民增收"⟩
theorem rule_09e0775738ae_13 (e : Evidence) (cs : List Claim) :
    review check_09e0775738ae_13 e cs = .matchesText ↔ applies check_09e0775738ae_13 e cs :=
  matches_iff check_09e0775738ae_13 e cs
example : tests check_09e0775738ae_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十四条（节选）　鼓励片区农村集体经济组织通过土地流转、标准地改革等方式，盘活农村低效用地，整合土地资源，拓展片区发展空间。
政策表述与事项
-/
def check_09e0775738ae_14 : Rule := ⟨"", [.encourage], .none, "片区农村集体经济组织通过土地流转、标准地改革等方式，盘活农村低效用地，整合土地资源，拓展片区发展空间"⟩
theorem rule_09e0775738ae_14 (e : Evidence) (cs : List Claim) :
    review check_09e0775738ae_14 e cs = .matchesText ↔ applies check_09e0775738ae_14 e cs :=
  matches_iff check_09e0775738ae_14 e cs
example : tests check_09e0775738ae_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十三条（节选）　鼓励、支持农村集体经济组织结合当地山林、田地、水源、特色文化等资源禀赋，依法利用闲置房屋、车间厂房、景点景区、乡村民宿、非遗工作室等场所，建设共富工坊。
政策表述与事项
-/
def check_b7a5371a28f7_13 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织结合当地山林、田地、水源、特色文化等资源禀赋，依法利用闲置房屋、车间厂房、景点景区、乡村民宿、非遗工作室等场所，建设共富工坊"⟩
theorem rule_b7a5371a28f7_13 (e : Evidence) (cs : List Claim) :
    review check_b7a5371a28f7_13 e cs = .matchesText ↔ applies check_b7a5371a28f7_13 e cs :=
  matches_iff check_b7a5371a28f7_13 e cs
example : tests check_b7a5371a28f7_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第六条（节选）　鼓励市场主体参与城市更新活动，投资、建设、运营城市更新项目。
政策表述与事项
-/
def check_4464008d9449_6 : Rule := ⟨"", [.encourage], .none, "市场主体参与城市更新活动，投资、建设、运营城市更新项目"⟩
theorem rule_4464008d9449_6 (e : Evidence) (cs : List Claim) :
    review check_4464008d9449_6 e cs = .matchesText ↔ applies check_4464008d9449_6 e cs :=
  matches_iff check_4464008d9449_6 e cs
example : tests check_4464008d9449_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十二条（节选）　鼓励对历史文化资源在保护的基础上进行活化利用，传承和弘扬优秀历史文化。
政策表述与事项
-/
def check_4464008d9449_22 : Rule := ⟨"", [.encourage], .none, "对历史文化资源在保护的基础上进行活化利用，传承和弘扬优秀历史文化"⟩
theorem rule_4464008d9449_22 (e : Evidence) (cs : List Claim) :
    review check_4464008d9449_22 e cs = .matchesText ↔ applies check_4464008d9449_22 e cs :=
  matches_iff check_4464008d9449_22 e cs
example : tests check_4464008d9449_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第九条（节选）　鼓励银行业金融机构完善小微企业信用等级评估和授信制度，提升信用贷款服务能力，提高信用贷款比重。
政策表述与事项
-/
def check_bc11b548a2a2_9 : Rule := ⟨"", [.encourage], .none, "银行业金融机构完善小微企业信用等级评估和授信制度，提升信用贷款服务能力，提高信用贷款比重"⟩
theorem rule_bc11b548a2a2_9 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_9 e cs = .matchesText ↔ applies check_bc11b548a2a2_9 e cs :=
  matches_iff check_bc11b548a2a2_9 e cs
example : tests check_bc11b548a2a2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十一条（节选）　支持保险业金融机构开展知识产权保险工作，扩大知识产权被侵权损失险、知识产权专利执行险等常规险种保险覆盖面。
政策表述与事项
-/
def check_bc11b548a2a2_11 : Rule := ⟨"", [.support], .none, "保险业金融机构开展知识产权保险工作，扩大知识产权被侵权损失险、知识产权专利执行险等常规险种保险覆盖面"⟩
theorem rule_bc11b548a2a2_11 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_11 e cs = .matchesText ↔ applies check_bc11b548a2a2_11 e cs :=
  matches_iff check_bc11b548a2a2_11 e cs
example : tests check_bc11b548a2a2_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十二条（节选）　鼓励金融机构开展商业汇票产品技术创新，推动供应链信息平台与商业汇票基础设施互联互通。
政策表述与事项
-/
def check_bc11b548a2a2_12 : Rule := ⟨"", [.encourage], .none, "金融机构开展商业汇票产品技术创新，推动供应链信息平台与商业汇票基础设施互联互通"⟩
theorem rule_bc11b548a2a2_12 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_12 e cs = .matchesText ↔ applies check_bc11b548a2a2_12 e cs :=
  matches_iff check_bc11b548a2a2_12 e cs
example : tests check_bc11b548a2a2_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十三条（节选）　支持银行业金融机构、地方金融组织持续开展还款续贷方式创新，根据小微企业差异化生产经营周期，应用推广中长期流动资金贷款、循环贷等产品和服务。
政策表述与事项
-/
def check_bc11b548a2a2_13 : Rule := ⟨"", [.support], .none, "银行业金融机构、地方金融组织持续开展还款续贷方式创新，根据小微企业差异化生产经营周期，应用推广中长期流动资金贷款、循环贷等产品和服务"⟩
theorem rule_bc11b548a2a2_13 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_13 e cs = .matchesText ↔ applies check_bc11b548a2a2_13 e cs :=
  matches_iff check_bc11b548a2a2_13 e cs
example : tests check_bc11b548a2a2_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十四条（节选）　鼓励银行业金融机构、保险业金融机构、政策性融资担保机构等开展合作，探索小微企业小额贷款保证保险的风险分担模式。
政策表述与事项
-/
def check_bc11b548a2a2_14 : Rule := ⟨"", [.encourage], .none, "银行业金融机构、保险业金融机构、政策性融资担保机构等开展合作，探索小微企业小额贷款保证保险的风险分担模式"⟩
theorem rule_bc11b548a2a2_14 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_14 e cs = .matchesText ↔ applies check_bc11b548a2a2_14 e cs :=
  matches_iff check_bc11b548a2a2_14 e cs
example : tests check_bc11b548a2a2_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十五条（节选）　支持法人银行业金融机构发行永续债、二级资本债、小微企业金融债等各类金融债，开展小微企业贷款资产证券化以及其他主动负债业务，增强对小微企业提供持续信贷的能力。
政策表述与事项
-/
def check_bc11b548a2a2_15 : Rule := ⟨"", [.support], .none, "法人银行业金融机构发行永续债、二级资本债、小微企业金融债等各类金融债，开展小微企业贷款资产证券化以及其他主动负债业务，增强对小微企业提供持续信贷的能力"⟩
theorem rule_bc11b548a2a2_15 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_15 e cs = .matchesText ↔ applies check_bc11b548a2a2_15 e cs :=
  matches_iff check_bc11b548a2a2_15 e cs
example : tests check_bc11b548a2a2_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十六条（节选）　鼓励各类金融机构之间加强合作，提升对科技型小微企业的专业化服务水平，完善符合科技型小微企业特征的信用评价办法，创新科技金融产品和服务。
政策表述与事项
-/
def check_bc11b548a2a2_16 : Rule := ⟨"", [.encourage], .none, "各类金融机构之间加强合作，提升对科技型小微企业的专业化服务水平，完善符合科技型小微企业特征的信用评价办法，创新科技金融产品和服务"⟩
theorem rule_bc11b548a2a2_16 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_16 e cs = .matchesText ↔ applies check_bc11b548a2a2_16 e cs :=
  matches_iff check_bc11b548a2a2_16 e cs
example : tests check_bc11b548a2a2_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十七条（节选）　支持金融机构、地方金融组织推动普惠金融和绿色金融融合发展，创新小微企业绿色金融产品和服务。
政策表述与事项
-/
def check_bc11b548a2a2_17 : Rule := ⟨"", [.support], .none, "金融机构、地方金融组织推动普惠金融和绿色金融融合发展，创新小微企业绿色金融产品和服务"⟩
theorem rule_bc11b548a2a2_17 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_17 e cs = .matchesText ↔ applies check_bc11b548a2a2_17 e cs :=
  matches_iff check_bc11b548a2a2_17 e cs
example : tests check_bc11b548a2a2_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十八条（节选）　支持金融机构在乡镇等小微企业普惠金融服务薄弱地区延伸网点和业务，完善农村支付体系、农村信用体系、农村信息数据化等农村金融基础设施，扩大农村金融服务覆盖面。
政策表述与事项
-/
def check_bc11b548a2a2_18 : Rule := ⟨"", [.support], .none, "金融机构在乡镇等小微企业普惠金融服务薄弱地区延伸网点和业务，完善农村支付体系、农村信用体系、农村信息数据化等农村金融基础设施，扩大农村金融服务覆盖面"⟩
theorem rule_bc11b548a2a2_18 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_18 e cs = .matchesText ↔ applies check_bc11b548a2a2_18 e cs :=
  matches_iff check_bc11b548a2a2_18 e cs
example : tests check_bc11b548a2a2_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十四条（节选）　鼓励金融机构、地方金融组织合理运用大数据、云计算、人工智能等技术手段，创新金融科技产品，优化风险评估模式，提升线上服务能力。
政策表述与事项
-/
def check_bc11b548a2a2_34 : Rule := ⟨"", [.encourage], .none, "金融机构、地方金融组织合理运用大数据、云计算、人工智能等技术手段，创新金融科技产品，优化风险评估模式，提升线上服务能力"⟩
theorem rule_bc11b548a2a2_34 (e : Evidence) (cs : List Claim) :
    review check_bc11b548a2a2_34 e cs = .matchesText ↔ applies check_bc11b548a2a2_34 e cs :=
  matches_iff check_bc11b548a2a2_34 e cs
example : tests check_bc11b548a2a2_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第十条（节选）　鼓励、支持运用大数据、物联网、云计算等先进技术，推进居住出租房屋智能化管理。
政策表述与事项
-/
def check_b2492acd9a8e_10 : Rule := ⟨"", [.encourage, .support], .none, "运用大数据、物联网、云计算等先进技术，推进居住出租房屋智能化管理"⟩
theorem rule_b2492acd9a8e_10 (e : Evidence) (cs : List Claim) :
    review check_b2492acd9a8e_10 e cs = .matchesText ↔ applies check_b2492acd9a8e_10 e cs :=
  matches_iff check_b2492acd9a8e_10 e cs
example : tests check_b2492acd9a8e_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第四条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_173307afd12c_4 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_173307afd12c_4 (e : Evidence) (cs : List Claim) :
    review check_173307afd12c_4 e cs = .matchesText ↔ applies check_173307afd12c_4 e cs :=
  matches_iff check_173307afd12c_4 e cs
example : tests check_173307afd12c_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十六条（节选）　鼓励有条件的农村集体经济组织依法建设农村老年公寓，发展农村普惠型养老服务和互助性养老。
政策表述与资格
-/
def check_173307afd12c_16 : Rule := ⟨"", [.encourage], .qualification "有条件的", "农村集体经济组织依法建设农村老年公寓，发展农村普惠型养老服务和互助性养老"⟩
theorem rule_173307afd12c_16 (e : Evidence) (cs : List Claim) :
    review check_173307afd12c_16 e cs = .matchesText ↔ applies check_173307afd12c_16 e cs :=
  matches_iff check_173307afd12c_16 e cs
example : tests check_173307afd12c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十九条（节选）　鼓励乡镇（街道）居家养老服务中心、居家养老服务机构与基层医疗卫生机构、康复疗养机构、护理机构合作，通过建立康养联合体等医养护融合方式，整合养老、医疗、康复和护理资源，为居家老年人提供治疗期住院、康复期护理、稳定期生活照料以及安宁疗护等一体化的养老、医疗、康复和护理服务。
政策表述与事项
-/
def check_173307afd12c_29 : Rule := ⟨"", [.encourage], .none, "乡镇（街道）居家养老服务中心、居家养老服务机构与基层医疗卫生机构、康复疗养机构、护理机构合作，通过建立康养联合体等医养护融合方式，整合养老、医疗、康复和护理资源，为居家老年人提供治疗期住院、康复期护理、稳定期生活照料以及安宁疗护等一体化的养老、医疗、康复和护理服务"⟩
theorem rule_173307afd12c_29 (e : Evidence) (cs : List Claim) :
    review check_173307afd12c_29 e cs = .matchesText ↔ applies check_173307afd12c_29 e cs :=
  matches_iff check_173307afd12c_29 e cs
example : tests check_173307afd12c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十一条（节选）　鼓励商业保险机构提供与长期护理保险相衔接的保险产品，满足老年人个性化照护服务需求。
政策表述与事项
-/
def check_173307afd12c_31 : Rule := ⟨"", [.encourage], .none, "商业保险机构提供与长期护理保险相衔接的保险产品，满足老年人个性化照护服务需求"⟩
theorem rule_173307afd12c_31 (e : Evidence) (cs : List Claim) :
    review check_173307afd12c_31 e cs = .matchesText ↔ applies check_173307afd12c_31 e cs :=
  matches_iff check_173307afd12c_31 e cs
example : tests check_173307afd12c_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十二条（节选）　鼓励利用云计算、大数据、物联网、人工智能等技术开发智慧养老服务产品，对老年人常用的互联网应用和移动终端进行适老化改造，为居家老年人提供生活呼叫、远程照护、安全监测、应急救援等服务。
政策表述与事项
-/
def check_173307afd12c_32 : Rule := ⟨"", [.encourage], .none, "利用云计算、大数据、物联网、人工智能等技术开发智慧养老服务产品，对老年人常用的互联网应用和移动终端进行适老化改造，为居家老年人提供生活呼叫、远程照护、安全监测、应急救援等服务"⟩
theorem rule_173307afd12c_32 (e : Evidence) (cs : List Claim) :
    review check_173307afd12c_32 e cs = .matchesText ↔ applies check_173307afd12c_32 e cs :=
  matches_iff check_173307afd12c_32 e cs
example : tests check_173307afd12c_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第五条（节选）　鼓励企业在薪酬分配体系中设置体现技术技能价值的工资单元，对关键技术岗位、关键工序和紧缺急需的技术工人实施协议工资、项目工资、年薪制等分配形式，提高技术工人工资待遇。
政策表述与事项
-/
def check_027ae7662446_5 : Rule := ⟨"", [.encourage], .none, "企业在薪酬分配体系中设置体现技术技能价值的工资单元，对关键技术岗位、关键工序和紧缺急需的技术工人实施协议工资、项目工资、年薪制等分配形式，提高技术工人工资待遇"⟩
theorem rule_027ae7662446_5 (e : Evidence) (cs : List Claim) :
    review check_027ae7662446_5 e cs = .matchesText ↔ applies check_027ae7662446_5 e cs :=
  matches_iff check_027ae7662446_5 e cs
example : tests check_027ae7662446_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第十条（节选）　鼓励企业结合自身特点和发展需要，以国家职业技能标准为基础，在企业内部自主设置技术工人技能岗位等级，制定岗位规范，打通技术工人职业发展通道。
政策表述与事项
-/
def check_027ae7662446_10 : Rule := ⟨"", [.encourage], .none, "企业结合自身特点和发展需要，以国家职业技能标准为基础，在企业内部自主设置技术工人技能岗位等级，制定岗位规范，打通技术工人职业发展通道"⟩
theorem rule_027ae7662446_10 (e : Evidence) (cs : List Claim) :
    review check_027ae7662446_10 e cs = .matchesText ↔ applies check_027ae7662446_10 e cs :=
  matches_iff check_027ae7662446_10 e cs
example : tests check_027ae7662446_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第五条（节选）　鼓励企业事业单位、人民团体、社会组织和个人发挥各自优势，积极参与母婴设施共建共管。
政策表述与事项
-/
def check_f51160a49b48_5 : Rule := ⟨"", [.encourage], .none, "企业事业单位、人民团体、社会组织和个人发挥各自优势，积极参与母婴设施共建共管"⟩
theorem rule_f51160a49b48_5 (e : Evidence) (cs : List Claim) :
    review check_f51160a49b48_5 e cs = .matchesText ↔ applies check_f51160a49b48_5 e cs :=
  matches_iff check_f51160a49b48_5 e cs
example : tests check_f51160a49b48_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第七条（节选）　鼓励市、沿海县（市、区）人民政府加强与毗邻地区协作，建立海洋塑料废弃物治理跨区域协作机制，协同开展海洋塑料废弃物的治理工作。
政策表述与事项
-/
def check_938631de3541_7 : Rule := ⟨"", [.encourage], .none, "市、沿海县（市、区）人民政府加强与毗邻地区协作，建立海洋塑料废弃物治理跨区域协作机制，协同开展海洋塑料废弃物的治理工作"⟩
theorem rule_938631de3541_7 (e : Evidence) (cs : List Claim) :
    review check_938631de3541_7 e cs = .matchesText ↔ applies check_938631de3541_7 e cs :=
  matches_iff check_938631de3541_7 e cs
example : tests check_938631de3541_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十六条（节选）　鼓励企业对海洋塑料废弃物再生利用开展全流程溯源，通过推进海洋塑料和再生塑料国际认证、加贴再生资源产品碳标签等方式，将海洋塑料废弃物转化为具有较高经济和社会价值的产品或者资源，实现海洋塑料废弃物的高值利用。
政策表述与事项
-/
def check_938631de3541_16 : Rule := ⟨"", [.encourage], .none, "企业对海洋塑料废弃物再生利用开展全流程溯源，通过推进海洋塑料和再生塑料国际认证、加贴再生资源产品碳标签等方式，将海洋塑料废弃物转化为具有较高经济和社会价值的产品或者资源，实现海洋塑料废弃物的高值利用"⟩
theorem rule_938631de3541_16 (e : Evidence) (cs : List Claim) :
    review check_938631de3541_16 e cs = .matchesText ↔ applies check_938631de3541_16 e cs :=
  matches_iff check_938631de3541_16 e cs
example : tests check_938631de3541_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十七条（节选）　支持企业等市场主体以高于市场平均价格水平支付劳动报酬或者收购海洋塑料废弃物等方式，激励低收入群体、船东、渔民等参与海洋塑料废弃物收集、处理，实现生态共富。
政策表述与事项
-/
def check_938631de3541_17 : Rule := ⟨"", [.support], .none, "企业等市场主体以高于市场平均价格水平支付劳动报酬或者收购海洋塑料废弃物等方式，激励低收入群体、船东、渔民等参与海洋塑料废弃物收集、处理，实现生态共富"⟩
theorem rule_938631de3541_17 (e : Evidence) (cs : List Claim) :
    review check_938631de3541_17 e cs = .matchesText ↔ applies check_938631de3541_17 e cs :=
  matches_iff check_938631de3541_17 e cs
example : tests check_938631de3541_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十九条（节选）　鼓励社区居民委员会、业主委员会和物业服务人通过举办文化体育等各类活动增进邻里关系，营造和谐社区环境。
政策表述与事项
-/
def check_2a6797460486_39 : Rule := ⟨"", [.encourage], .none, "社区居民委员会、业主委员会和物业服务人通过举办文化体育等各类活动增进邻里关系，营造和谐社区环境"⟩
theorem rule_2a6797460486_39 (e : Evidence) (cs : List Claim) :
    review check_2a6797460486_39 e cs = .matchesText ↔ applies check_2a6797460486_39 e cs :=
  matches_iff check_2a6797460486_39 e cs
example : tests check_2a6797460486_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第八条（节选）　鼓励企业根据发展需要制定校企合作规划，利用人才、资本、技术、知识、设施、设备和管理等要素参与校企合作，促进人力资源开发和技术技能传承创新。
政策表述与事项
-/
def check_1893699d781c_8 : Rule := ⟨"", [.encourage], .none, "企业根据发展需要制定校企合作规划，利用人才、资本、技术、知识、设施、设备和管理等要素参与校企合作，促进人力资源开发和技术技能传承创新"⟩
theorem rule_1893699d781c_8 (e : Evidence) (cs : List Claim) :
    review check_1893699d781c_8 e cs = .matchesText ↔ applies check_1893699d781c_8 e cs :=
  matches_iff check_1893699d781c_8 e cs
example : tests check_1893699d781c_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
