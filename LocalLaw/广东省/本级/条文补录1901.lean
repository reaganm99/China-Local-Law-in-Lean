import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十九条（节选）　鼓励自贸试验区片区根据片区特点和实际，发展与片区相适应的高端产业、特色产业，促进先进制造业、服务业等高端产业集聚发展，提高生产服务业国际化程度，推动产业向价值链高端发展。
政策表述与事项
-/
def check_15853e7aa7af_29 : Rule := ⟨"", [.encourage], .none, "自贸试验区片区根据片区特点和实际，发展与片区相适应的高端产业、特色产业，促进先进制造业、服务业等高端产业集聚发展，提高生产服务业国际化程度，推动产业向价值链高端发展"⟩
theorem rule_15853e7aa7af_29 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_29 e cs = .matchesText ↔ applies check_15853e7aa7af_29 e cs :=
  matches_iff check_15853e7aa7af_29 e cs
example : tests check_15853e7aa7af_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十一条（节选）　鼓励企业在自贸试验区设立全球总部、亚太总部、地区总部及营运总部、研发总部等多形态总部，建立整合物流、贸易、结算等功能的营运中心。
政策表述与事项
-/
def check_15853e7aa7af_31 : Rule := ⟨"", [.encourage], .none, "企业在自贸试验区设立全球总部、亚太总部、地区总部及营运总部、研发总部等多形态总部，建立整合物流、贸易、结算等功能的营运中心"⟩
theorem rule_15853e7aa7af_31 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_31 e cs = .matchesText ↔ applies check_15853e7aa7af_31 e cs :=
  matches_iff check_15853e7aa7af_31 e cs
example : tests check_15853e7aa7af_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十二条（节选）　鼓励引进高新技术产业，推动科技、金融、信息产业深度融合发展。
政策表述与事项
-/
def check_15853e7aa7af_32 : Rule := ⟨"", [.encourage], .none, "引进高新技术产业，推动科技、金融、信息产业深度融合发展"⟩
theorem rule_15853e7aa7af_32 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_32 e cs = .matchesText ↔ applies check_15853e7aa7af_32 e cs :=
  matches_iff check_15853e7aa7af_32 e cs
example : tests check_15853e7aa7af_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十九条（节选）　鼓励自贸试验区探索实施绿色低碳循环发展标准和规则，开展智慧城市、绿色建筑、出口产品低碳认证，建设绿色低碳循环发展示范区。
政策表述与事项
-/
def check_15853e7aa7af_39 : Rule := ⟨"", [.encourage], .none, "自贸试验区探索实施绿色低碳循环发展标准和规则，开展智慧城市、绿色建筑、出口产品低碳认证，建设绿色低碳循环发展示范区"⟩
theorem rule_15853e7aa7af_39 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_39 e cs = .matchesText ↔ applies check_15853e7aa7af_39 e cs :=
  matches_iff check_15853e7aa7af_39 e cs
example : tests check_15853e7aa7af_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十条（节选）　鼓励各类金融机构根据国家规定，在自贸试验区进行金融产品、业务、服务和风险管理等方面的创新。
政策表述与事项
-/
def check_15853e7aa7af_40 : Rule := ⟨"", [.encourage], .none, "各类金融机构根据国家规定，在自贸试验区进行金融产品、业务、服务和风险管理等方面的创新"⟩
theorem rule_15853e7aa7af_40 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_40 e cs = .matchesText ↔ applies check_15853e7aa7af_40 e cs :=
  matches_iff check_15853e7aa7af_40 e cs
example : tests check_15853e7aa7af_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十条（节选）　鼓励金融机构完善在沿线国家自贸园区的分支机构网络，提升跨境金融服务水平。
政策表述与事项
-/
def check_15853e7aa7af_60 : Rule := ⟨"", [.encourage], .none, "金融机构完善在沿线国家自贸园区的分支机构网络，提升跨境金融服务水平"⟩
theorem rule_15853e7aa7af_60 (e : Evidence) (cs : List Claim) :
    review check_15853e7aa7af_60 e cs = .matchesText ↔ applies check_15853e7aa7af_60 e cs :=
  matches_iff check_15853e7aa7af_60 e cs
example : tests check_15853e7aa7af_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第七条（节选）　鼓励和支持南沙结合实际情况，在法治框架内率先在改革开放重要领域和关键环节大胆探索、先行先试；
政策表述与事项
-/
def check_c761efce7b55_7 : Rule := ⟨"", [.encourage, .support], .none, "南沙结合实际情况，在法治框架内率先在改革开放重要领域和关键环节大胆探索、先行先试"⟩
theorem rule_c761efce7b55_7 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_7 e cs = .matchesText ↔ applies check_c761efce7b55_7 e cs :=
  matches_iff check_c761efce7b55_7 e cs
example : tests check_c761efce7b55_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十六条（节选）　支持南沙建设下一代互联网国家工程中心粤港澳大湾区创新中心，加强关键数字技术攻关，推动算力、算法、数据、应用资源集约化和服务化创新。
政策表述与事项
-/
def check_c761efce7b55_16 : Rule := ⟨"", [.support], .none, "南沙建设下一代互联网国家工程中心粤港澳大湾区创新中心，加强关键数字技术攻关，推动算力、算法、数据、应用资源集约化和服务化创新"⟩
theorem rule_c761efce7b55_16 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_16 e cs = .matchesText ↔ applies check_c761efce7b55_16 e cs :=
  matches_iff check_c761efce7b55_16 e cs
example : tests check_c761efce7b55_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十条（节选）　支持南沙创建国家生态文明建设示范区和加强农业对外开放合作试验区建设，在节能环保、清洁生产、资源综合利用、可再生能源、都市现代农业等领域协同港澳及国际开展绿色产业合作。
政策表述与事项
-/
def check_c761efce7b55_20 : Rule := ⟨"", [.support], .none, "南沙创建国家生态文明建设示范区和加强农业对外开放合作试验区建设，在节能环保、清洁生产、资源综合利用、可再生能源、都市现代农业等领域协同港澳及国际开展绿色产业合作"⟩
theorem rule_c761efce7b55_20 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_20 e cs = .matchesText ↔ applies check_c761efce7b55_20 e cs :=
  matches_iff check_c761efce7b55_20 e cs
example : tests check_c761efce7b55_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十二条（节选）　支持南沙探索试行商事登记确认制，优化办理流程，向投资者提供商事登记一站式办理服务，探索建立与港澳、国际接轨的市场主体登记管理制度。
政策表述与事项
-/
def check_c761efce7b55_42 : Rule := ⟨"", [.support], .none, "南沙探索试行商事登记确认制，优化办理流程，向投资者提供商事登记一站式办理服务，探索建立与港澳、国际接轨的市场主体登记管理制度"⟩
theorem rule_c761efce7b55_42 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_42 e cs = .matchesText ↔ applies check_c761efce7b55_42 e cs :=
  matches_iff check_c761efce7b55_42 e cs
example : tests check_c761efce7b55_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十七条（节选）　支持南沙对重要产学研合作平台引进的专业技术人才开展不定期的特殊评审，将其在境外的专业工作经历、学术成果、专业技术贡献等作为职称评价依据。
政策表述与事项
-/
def check_c761efce7b55_47 : Rule := ⟨"", [.support], .none, "南沙对重要产学研合作平台引进的专业技术人才开展不定期的特殊评审，将其在境外的专业工作经历、学术成果、专业技术贡献等作为职称评价依据"⟩
theorem rule_c761efce7b55_47 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_47 e cs = .matchesText ↔ applies check_c761efce7b55_47 e cs :=
  matches_iff check_c761efce7b55_47 e cs
example : tests check_c761efce7b55_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十条（节选）　支持南沙在相关领域建立发展咨询委员会，为粤港澳合作和南沙建设提供咨询建议。
政策表述与事项
-/
def check_c761efce7b55_50 : Rule := ⟨"", [.support], .none, "南沙在相关领域建立发展咨询委员会，为粤港澳合作和南沙建设提供咨询建议"⟩
theorem rule_c761efce7b55_50 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_50 e cs = .matchesText ↔ applies check_c761efce7b55_50 e cs :=
  matches_iff check_c761efce7b55_50 e cs
example : tests check_c761efce7b55_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十五条（节选）　省人民政府支持在南沙开展土地管理综合改革试点，经国家批准后在南沙实施。
政策表述与事项
-/
def check_c761efce7b55_55 : Rule := ⟨"省人民政府", [.support], .none, "在南沙开展土地管理综合改革试点，经国家批准后在南沙实施"⟩
theorem rule_c761efce7b55_55 (e : Evidence) (cs : List Claim) :
    review check_c761efce7b55_55 e cs = .matchesText ↔ applies check_c761efce7b55_55 e cs :=
  matches_iff check_c761efce7b55_55 e cs
example : tests check_c761efce7b55_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十四条（节选）　鼓励企事业单位、社会团体及其他社会组织和个人参与继续教育公共服务基础设施建设，资助或者捐赠公益性继续教育活动。
政策表述与事项
-/
def check_b2edb1bc5388_24 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会团体及其他社会组织和个人参与继续教育公共服务基础设施建设，资助或者捐赠公益性继续教育活动"⟩
theorem rule_b2edb1bc5388_24 (e : Evidence) (cs : List Claim) :
    review check_b2edb1bc5388_24 e cs = .matchesText ↔ applies check_b2edb1bc5388_24 e cs :=
  matches_iff check_b2edb1bc5388_24 e cs
example : tests check_b2edb1bc5388_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十三条（节选）　鼓励和支持有条件的企业事业单位、行业协会参与国家标准、行业标准和地方标准等技术标准的制定工作，推动自主研发的专利技术形成相关技术标准。
政策表述与资格
-/
def check_507b1c70ffe5_13 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "企业事业单位、行业协会参与国家标准、行业标准和地方标准等技术标准的制定工作，推动自主研发的专利技术形成相关技术标准"⟩
theorem rule_507b1c70ffe5_13 (e : Evidence) (cs : List Claim) :
    review check_507b1c70ffe5_13 e cs = .matchesText ↔ applies check_507b1c70ffe5_13 e cs :=
  matches_iff check_507b1c70ffe5_13 e cs
example : tests check_507b1c70ffe5_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十七条（节选）　鼓励和支持高等学校、科研机构和企业事业单位开展多渠道、多形式的合作，共同研究、开发和应用专利技术。
政策表述与事项
-/
def check_507b1c70ffe5_17 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构和企业事业单位开展多渠道、多形式的合作，共同研究、开发和应用专利技术"⟩
theorem rule_507b1c70ffe5_17 (e : Evidence) (cs : List Claim) :
    review check_507b1c70ffe5_17 e cs = .matchesText ↔ applies check_507b1c70ffe5_17 e cs :=
  matches_iff check_507b1c70ffe5_17 e cs
example : tests check_507b1c70ffe5_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第三十三条（节选）　支持中医药院校与其他高等学校联合培养高层次复合型中医药人才，加强中西医结合教育。
政策表述与事项
-/
def check_a5727a6fbf98_33 : Rule := ⟨"", [.support], .none, "中医药院校与其他高等学校联合培养高层次复合型中医药人才，加强中西医结合教育"⟩
theorem rule_a5727a6fbf98_33 (e : Evidence) (cs : List Claim) :
    review check_a5727a6fbf98_33 e cs = .matchesText ↔ applies check_a5727a6fbf98_33 e cs :=
  matches_iff check_a5727a6fbf98_33 e cs
example : tests check_a5727a6fbf98_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第六条（节选）　鼓励支持各类人才培训机构、中介机构以及从事国际人才交流的民间机构等社会组织，为人才提供个性化和多样化服务。
政策表述与事项
-/
def check_e065a9c9c60c_6 : Rule := ⟨"", [.encourage, .support], .none, "各类人才培训机构、中介机构以及从事国际人才交流的民间机构等社会组织，为人才提供个性化和多样化服务"⟩
theorem rule_e065a9c9c60c_6 (e : Evidence) (cs : List Claim) :
    review check_e065a9c9c60c_6 e cs = .matchesText ↔ applies check_e065a9c9c60c_6 e cs :=
  matches_iff check_e065a9c9c60c_6 e cs
example : tests check_e065a9c9c60c_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第八条（节选）　支持广州南沙新区、深圳前海合作区、珠海横琴新区作为全国人才管理改革试验区先行先试，创造可复制推广的经验。
政策表述与事项
-/
def check_e065a9c9c60c_8 : Rule := ⟨"", [.support], .none, "广州南沙新区、深圳前海合作区、珠海横琴新区作为全国人才管理改革试验区先行先试，创造可复制推广的经验"⟩
theorem rule_e065a9c9c60c_8 (e : Evidence) (cs : List Claim) :
    review check_e065a9c9c60c_8 e cs = .matchesText ↔ applies check_e065a9c9c60c_8 e cs :=
  matches_iff check_e065a9c9c60c_8 e cs
example : tests check_e065a9c9c60c_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十六条（节选）　支持县级以上人民政府发展知识产权交易市场，建立知识产权鉴定和评议、质押融资风险补偿扶持等机制，促进知识产权交易。
政策表述与事项
-/
def check_e065a9c9c60c_46 : Rule := ⟨"", [.support], .none, "县级以上人民政府发展知识产权交易市场，建立知识产权鉴定和评议、质押融资风险补偿扶持等机制，促进知识产权交易"⟩
theorem rule_e065a9c9c60c_46 (e : Evidence) (cs : List Claim) :
    review check_e065a9c9c60c_46 e cs = .matchesText ↔ applies check_e065a9c9c60c_46 e cs :=
  matches_iff check_e065a9c9c60c_46 e cs
example : tests check_e065a9c9c60c_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十八条（节选）　鼓励有条件的地区通过建设各类创新创业服务平台，举办创新创业大赛，提供创新创业服务等方式，吸引国内外优秀项目和科技成果到本省落地转化及产业化。
政策表述与资格
-/
def check_e065a9c9c60c_48 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区通过建设各类创新创业服务平台，举办创新创业大赛，提供创新创业服务等方式，吸引国内外优秀项目和科技成果到本省落地转化及产业化"⟩
theorem rule_e065a9c9c60c_48 (e : Evidence) (cs : List Claim) :
    review check_e065a9c9c60c_48 e cs = .matchesText ↔ applies check_e065a9c9c60c_48 e cs :=
  matches_iff check_e065a9c9c60c_48 e cs
example : tests check_e065a9c9c60c_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十条（节选）　鼓励依法建立企业和企业经营者权益保护快速维权机构、专业维权机构、调解机构等，及时维护企业和企业经营者合法权益。
政策表述与事项
-/
def check_ee848b5b04cf_10 : Rule := ⟨"", [.encourage], .none, "依法建立企业和企业经营者权益保护快速维权机构、专业维权机构、调解机构等，及时维护企业和企业经营者合法权益"⟩
theorem rule_ee848b5b04cf_10 (e : Evidence) (cs : List Claim) :
    review check_ee848b5b04cf_10 e cs = .matchesText ↔ applies check_ee848b5b04cf_10 e cs :=
  matches_iff check_ee848b5b04cf_10 e cs
example : tests check_ee848b5b04cf_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二十四条（节选）　支持金融机构开展无还本续贷业务，对流动资金贷款到期后仍有融资需求的中小企业，提前开展贷款调查与评审；
政策表述与事项
-/
def check_319a5831a2b3_24 : Rule := ⟨"", [.support], .none, "金融机构开展无还本续贷业务，对流动资金贷款到期后仍有融资需求的中小企业，提前开展贷款调查与评审"⟩
theorem rule_319a5831a2b3_24 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_24 e cs = .matchesText ↔ applies check_319a5831a2b3_24 e cs :=
  matches_iff check_319a5831a2b3_24 e cs
example : tests check_319a5831a2b3_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二十五条（节选）　鼓励保险机构推广信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率。
政策表述与事项
-/
def check_319a5831a2b3_25 : Rule := ⟨"", [.encourage], .none, "保险机构推广信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率"⟩
theorem rule_319a5831a2b3_25 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_25 e cs = .matchesText ↔ applies check_319a5831a2b3_25 e cs :=
  matches_iff check_319a5831a2b3_25 e cs
example : tests check_319a5831a2b3_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第三十五条（节选）　支持中小企业提升信息化水平，运用工业互联网新技术、新模式，对生产管理关键环节实施数字化、网络化、智能化升级，提高生产效率。
政策表述与事项
-/
def check_319a5831a2b3_35 : Rule := ⟨"", [.support], .none, "中小企业提升信息化水平，运用工业互联网新技术、新模式，对生产管理关键环节实施数字化、网络化、智能化升级，提高生产效率"⟩
theorem rule_319a5831a2b3_35 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_35 e cs = .matchesText ↔ applies check_319a5831a2b3_35 e cs :=
  matches_iff check_319a5831a2b3_35 e cs
example : tests check_319a5831a2b3_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第四十二条（节选）　鼓励中小企业参与粤港澳大湾区创新合作，引进港澳科技创新人才，对接国际创新资源，提升企业创新能力。
政策表述与事项
-/
def check_319a5831a2b3_42 : Rule := ⟨"", [.encourage], .none, "中小企业参与粤港澳大湾区创新合作，引进港澳科技创新人才，对接国际创新资源，提升企业创新能力"⟩
theorem rule_319a5831a2b3_42 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_42 e cs = .matchesText ↔ applies check_319a5831a2b3_42 e cs :=
  matches_iff check_319a5831a2b3_42 e cs
example : tests check_319a5831a2b3_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五十九条（节选）　鼓励县级以上人民政府有关部门整合各种法律服务资源，建立中小企业法律服务队伍，为中小企业维护合法权益提供公益性的法律服务。
政策表述与事项
-/
def check_319a5831a2b3_59 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府有关部门整合各种法律服务资源，建立中小企业法律服务队伍，为中小企业维护合法权益提供公益性的法律服务"⟩
theorem rule_319a5831a2b3_59 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_59 e cs = .matchesText ↔ applies check_319a5831a2b3_59 e cs :=
  matches_iff check_319a5831a2b3_59 e cs
example : tests check_319a5831a2b3_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六十条（节选）　鼓励有条件的县级以上人民政府建设知识产权保护中心、知识产权快速维权中心，为中小企业提供快速审查、快速确权、快速维权和专利预警等服务。
政策表述与资格
-/
def check_319a5831a2b3_60 : Rule := ⟨"", [.encourage], .qualification "有条件的", "县级以上人民政府建设知识产权保护中心、知识产权快速维权中心，为中小企业提供快速审查、快速确权、快速维权和专利预警等服务"⟩
theorem rule_319a5831a2b3_60 (e : Evidence) (cs : List Claim) :
    review check_319a5831a2b3_60 e cs = .matchesText ↔ applies check_319a5831a2b3_60 e cs :=
  matches_iff check_319a5831a2b3_60 e cs
example : tests check_319a5831a2b3_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第五条（节选）　支持和引导企业、高等学校、职业学校（含技工学校）、科研机构和社会组织等，通过投资开发、产业共建、人才培养和科技推广等方式参与促进产业有序转移相关工作。
政策表述与事项
-/
def check_267877168b3a_5 : Rule := ⟨"", [.support, .guide], .none, "企业、高等学校、职业学校（含技工学校）、科研机构和社会组织等，通过投资开发、产业共建、人才培养和科技推广等方式参与促进产业有序转移相关工作"⟩
theorem rule_267877168b3a_5 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_5 e cs = .matchesText ↔ applies check_267877168b3a_5 e cs :=
  matches_iff check_267877168b3a_5 e cs
example : tests check_267877168b3a_5 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第七条（节选）　支持产业承接地和产业转出地建立健全产业共建共享机制，探索开展多种形式的跨区域产业合作，在省人民政府及有关部门的指导下建立成本分担、利益共享机制，合理确定利益分配办法。
政策表述与事项
-/
def check_267877168b3a_7 : Rule := ⟨"", [.support], .none, "产业承接地和产业转出地建立健全产业共建共享机制，探索开展多种形式的跨区域产业合作，在省人民政府及有关部门的指导下建立成本分担、利益共享机制，合理确定利益分配办法"⟩
theorem rule_267877168b3a_7 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_7 e cs = .matchesText ↔ applies check_267877168b3a_7 e cs :=
  matches_iff check_267877168b3a_7 e cs
example : tests check_267877168b3a_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十三条（节选）　支持产业承接载体引进社会化、专业化、市场化运营的机构等，完善运营管理机制，创新运营模式，提升运营能力。
政策表述与事项
-/
def check_267877168b3a_13 : Rule := ⟨"", [.support], .none, "产业承接载体引进社会化、专业化、市场化运营的机构等，完善运营管理机制，创新运营模式，提升运营能力"⟩
theorem rule_267877168b3a_13 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_13 e cs = .matchesText ↔ applies check_267877168b3a_13 e cs :=
  matches_iff check_267877168b3a_13 e cs
example : tests check_267877168b3a_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十九条（节选）　支持企业在有序转移过程中采用新技术、新工艺、新设备、新材料对现有设施、工艺条件及生产服务等进行改造提升，加快转型升级。
政策表述与事项
-/
def check_267877168b3a_19 : Rule := ⟨"", [.support], .none, "企业在有序转移过程中采用新技术、新工艺、新设备、新材料对现有设施、工艺条件及生产服务等进行改造提升，加快转型升级"⟩
theorem rule_267877168b3a_19 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_19 e cs = .matchesText ↔ applies check_267877168b3a_19 e cs :=
  matches_iff check_267877168b3a_19 e cs
example : tests check_267877168b3a_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十六条（节选）　支持产业帮扶协作双方建立健全劳动力素质提升合作发展机制，利用帮扶方现有优势，联合开展职业技能培训，提升被帮扶方劳动力素质。
政策表述与事项
-/
def check_267877168b3a_26 : Rule := ⟨"", [.support], .none, "产业帮扶协作双方建立健全劳动力素质提升合作发展机制，利用帮扶方现有优势，联合开展职业技能培训，提升被帮扶方劳动力素质"⟩
theorem rule_267877168b3a_26 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_26 e cs = .matchesText ↔ applies check_267877168b3a_26 e cs :=
  matches_iff check_267877168b3a_26 e cs
example : tests check_267877168b3a_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第三十一条（节选）　支持产业承接地和产业转出地加强数据领域的合作对接，促进区域数据互联互通、数字基础设施共建共享，促进跨地域、跨行业资源的精准配置与高效对接，推进产业协同发展。
政策表述与事项
-/
def check_267877168b3a_31 : Rule := ⟨"", [.support], .none, "产业承接地和产业转出地加强数据领域的合作对接，促进区域数据互联互通、数字基础设施共建共享，促进跨地域、跨行业资源的精准配置与高效对接，推进产业协同发展"⟩
theorem rule_267877168b3a_31 (e : Evidence) (cs : List Claim) :
    review check_267877168b3a_31 e cs = .matchesText ↔ applies check_267877168b3a_31 e cs :=
  matches_iff check_267877168b3a_31 e cs
example : tests check_267877168b3a_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十五条（节选）　支持有条件的地区培育现代航运服务机构、建设现代航运服务集聚区、发展航运总部经济，推动建设国际船舶登记中心、国际船舶锚地服务基地，加强国际中转港建设。
政策表述与资格
-/
def check_16d08a6506ba_25 : Rule := ⟨"", [.support], .qualification "有条件的", "地区培育现代航运服务机构、建设现代航运服务集聚区、发展航运总部经济，推动建设国际船舶登记中心、国际船舶锚地服务基地，加强国际中转港建设"⟩
theorem rule_16d08a6506ba_25 (e : Evidence) (cs : List Claim) :
    review check_16d08a6506ba_25 e cs = .matchesText ↔ applies check_16d08a6506ba_25 e cs :=
  matches_iff check_16d08a6506ba_25 e cs
example : tests check_16d08a6506ba_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第五十一条（节选）　支持有条件的地区发展海事法律服务业，完善海事纠纷多元化解机制，通过行业性专业性调解、仲裁等方式解决海事纠纷。
政策表述与资格
-/
def check_16d08a6506ba_51 : Rule := ⟨"", [.support], .qualification "有条件的", "地区发展海事法律服务业，完善海事纠纷多元化解机制，通过行业性专业性调解、仲裁等方式解决海事纠纷"⟩
theorem rule_16d08a6506ba_51 (e : Evidence) (cs : List Claim) :
    review check_16d08a6506ba_51 e cs = .matchesText ↔ applies check_16d08a6506ba_51 e cs :=
  matches_iff check_16d08a6506ba_51 e cs
example : tests check_16d08a6506ba_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第六条（节选）　支持港澳青年创新创业基地等与香港、澳门相关机构和组织建立创新创业交流机制，共享创新创业资源，共同完善创新创业生态，为港澳青年创新创业提供机遇和条件。
政策表述与事项
-/
def check_7f7d8a5744a6_6 : Rule := ⟨"", [.support], .none, "港澳青年创新创业基地等与香港、澳门相关机构和组织建立创新创业交流机制，共享创新创业资源，共同完善创新创业生态，为港澳青年创新创业提供机遇和条件"⟩
theorem rule_7f7d8a5744a6_6 (e : Evidence) (cs : List Claim) :
    review check_7f7d8a5744a6_6 e cs = .matchesText ↔ applies check_7f7d8a5744a6_6 e cs :=
  matches_iff check_7f7d8a5744a6_6 e cs
example : tests check_7f7d8a5744a6_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十二条（节选）　支持有内地工作经验、生活经历的港澳人士担任职场导师和创业导师，为有意向在内地九市就业创业的港澳青年提供职业发展指导、创业辅导等服务。
政策表述与事项
-/
def check_7f7d8a5744a6_22 : Rule := ⟨"", [.support], .none, "有内地工作经验、生活经历的港澳人士担任职场导师和创业导师，为有意向在内地九市就业创业的港澳青年提供职业发展指导、创业辅导等服务"⟩
theorem rule_7f7d8a5744a6_22 (e : Evidence) (cs : List Claim) :
    review check_7f7d8a5744a6_22 e cs = .matchesText ↔ applies check_7f7d8a5744a6_22 e cs :=
  matches_iff check_7f7d8a5744a6_22 e cs
example : tests check_7f7d8a5744a6_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十二条（节选）　鼓励企业通过购买科技成果、技术入股等方式，承接高等院校、科学技术研究开发机构等单位的科技成果并实施转化。
政策表述与事项
-/
def check_2f3252d08cc9_22 : Rule := ⟨"", [.encourage], .none, "企业通过购买科技成果、技术入股等方式，承接高等院校、科学技术研究开发机构等单位的科技成果并实施转化"⟩
theorem rule_2f3252d08cc9_22 (e : Evidence) (cs : List Claim) :
    review check_2f3252d08cc9_22 e cs = .matchesText ↔ applies check_2f3252d08cc9_22 e cs :=
  matches_iff check_2f3252d08cc9_22 e cs
example : tests check_2f3252d08cc9_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十三条（节选）　鼓励企业合理、有效地利用外资，引进国外先进的技术、设备和管理经验，实施科技成果转化。
政策表述与事项
-/
def check_2f3252d08cc9_23 : Rule := ⟨"", [.encourage], .none, "企业合理、有效地利用外资，引进国外先进的技术、设备和管理经验，实施科技成果转化"⟩
theorem rule_2f3252d08cc9_23 (e : Evidence) (cs : List Claim) :
    review check_2f3252d08cc9_23 e cs = .matchesText ↔ applies check_2f3252d08cc9_23 e cs :=
  matches_iff check_2f3252d08cc9_23 e cs
example : tests check_2f3252d08cc9_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十六条（节选）　鼓励和支持行业协会推动企业与高等院校、科学技术研究开发机构开展产学研合作，实施科技成果对接。
政策表述与事项
-/
def check_2f3252d08cc9_26 : Rule := ⟨"", [.encourage, .support], .none, "行业协会推动企业与高等院校、科学技术研究开发机构开展产学研合作，实施科技成果对接"⟩
theorem rule_2f3252d08cc9_26 (e : Evidence) (cs : List Claim) :
    review check_2f3252d08cc9_26 e cs = .matchesText ↔ applies check_2f3252d08cc9_26 e cs :=
  matches_iff check_2f3252d08cc9_26 e cs
example : tests check_2f3252d08cc9_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十四条（节选）　鼓励和引导企业通过依法发行股票和债券、股权交易、融资租赁、知识产权质押等方式筹集资金，开展科技成果转化活动。
政策表述与事项
-/
def check_2f3252d08cc9_34 : Rule := ⟨"", [.encourage, .guide], .none, "企业通过依法发行股票和债券、股权交易、融资租赁、知识产权质押等方式筹集资金，开展科技成果转化活动"⟩
theorem rule_2f3252d08cc9_34 (e : Evidence) (cs : List Claim) :
    review check_2f3252d08cc9_34 e cs = .matchesText ↔ applies check_2f3252d08cc9_34 e cs :=
  matches_iff check_2f3252d08cc9_34 e cs
example : tests check_2f3252d08cc9_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十五条（节选）　县级以上人民政府鼓励和引导企业、事业单位以及其他组织或者个人等参与风险投资事业，通过设立科技成果转化基金或者风险基金等方式促进科技成果转化。
政策表述与事项
-/
def check_2f3252d08cc9_35 : Rule := ⟨"县级以上人民政府", [.encourage, .guide], .none, "企业、事业单位以及其他组织或者个人等参与风险投资事业，通过设立科技成果转化基金或者风险基金等方式促进科技成果转化"⟩
theorem rule_2f3252d08cc9_35 (e : Evidence) (cs : List Claim) :
    review check_2f3252d08cc9_35 e cs = .matchesText ↔ applies check_2f3252d08cc9_35 e cs :=
  matches_iff check_2f3252d08cc9_35 e cs
example : tests check_2f3252d08cc9_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第六条（节选）　支持加强与香港特别行政区、澳门特别行政区的交流合作，推动粤港澳大湾区轨道交通的互联互通和规则衔接、机制对接，加强不同层次轨道交通的衔接协调和融合发展。
政策表述与事项
-/
def check_aa3c24ee55fb_6 : Rule := ⟨"", [.support], .none, "加强与香港特别行政区、澳门特别行政区的交流合作，推动粤港澳大湾区轨道交通的互联互通和规则衔接、机制对接，加强不同层次轨道交通的衔接协调和融合发展"⟩
theorem rule_aa3c24ee55fb_6 (e : Evidence) (cs : List Claim) :
    review check_aa3c24ee55fb_6 e cs = .matchesText ↔ applies check_aa3c24ee55fb_6 e cs :=
  matches_iff check_aa3c24ee55fb_6 e cs
example : tests check_aa3c24ee55fb_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第七条（节选）　鼓励高等学校、职业学校（含技工学校）开设轨道交通相关课程，加强与轨道交通企业的合作，建立人才培养实践基地，培养适应粤港澳大湾区轨道交通发展需求的专业技术人才和管理人才。
政策表述与事项
-/
def check_aa3c24ee55fb_7 : Rule := ⟨"", [.encourage], .none, "高等学校、职业学校（含技工学校）开设轨道交通相关课程，加强与轨道交通企业的合作，建立人才培养实践基地，培养适应粤港澳大湾区轨道交通发展需求的专业技术人才和管理人才"⟩
theorem rule_aa3c24ee55fb_7 (e : Evidence) (cs : List Claim) :
    review check_aa3c24ee55fb_7 e cs = .matchesText ↔ applies check_aa3c24ee55fb_7 e cs :=
  matches_iff check_aa3c24ee55fb_7 e cs
example : tests check_aa3c24ee55fb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十七条（节选）　支持推动轨道交通车辆维修、基础设施维修等设施和运输、应急资源实现共享共用，提高运输效益。
政策表述与事项
-/
def check_aa3c24ee55fb_17 : Rule := ⟨"", [.support], .none, "推动轨道交通车辆维修、基础设施维修等设施和运输、应急资源实现共享共用，提高运输效益"⟩
theorem rule_aa3c24ee55fb_17 (e : Evidence) (cs : List Claim) :
    review check_aa3c24ee55fb_17 e cs = .matchesText ↔ applies check_aa3c24ee55fb_17 e cs :=
  matches_iff check_aa3c24ee55fb_17 e cs
example : tests check_aa3c24ee55fb_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十六条（节选）　支持加强与香港特别行政区、澳门特别行政区轨道交通应急协调联动，提高协同应对突发事件能力。
政策表述与事项
-/
def check_aa3c24ee55fb_26 : Rule := ⟨"", [.support], .none, "加强与香港特别行政区、澳门特别行政区轨道交通应急协调联动，提高协同应对突发事件能力"⟩
theorem rule_aa3c24ee55fb_26 (e : Evidence) (cs : List Claim) :
    review check_aa3c24ee55fb_26 e cs = .matchesText ↔ applies check_aa3c24ee55fb_26 e cs :=
  matches_iff check_aa3c24ee55fb_26 e cs
example : tests check_aa3c24ee55fb_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第九条（节选）　支持省消费者委员会依法建设、优化粤港澳大湾区消费投诉转办平台，加强平台数据安全管理，推动实现粤港澳大湾区消费者登录平台一键投诉、一网转办。
政策表述与事项
-/
def check_d5a8fe351d7d_9 : Rule := ⟨"", [.support], .none, "省消费者委员会依法建设、优化粤港澳大湾区消费投诉转办平台，加强平台数据安全管理，推动实现粤港澳大湾区消费者登录平台一键投诉、一网转办"⟩
theorem rule_d5a8fe351d7d_9 (e : Evidence) (cs : List Claim) :
    review check_d5a8fe351d7d_9 e cs = .matchesText ↔ applies check_d5a8fe351d7d_9 e cs :=
  matches_iff check_d5a8fe351d7d_9 e cs
example : tests check_d5a8fe351d7d_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十五条（节选）　支持在横琴粤澳深度合作区创新气象工作机制，探索建设横琴粤澳深度合作区气象预报预警中心，推动构建与琴澳一体化发展相适应的气象服务体系，完善协同机制，提升气象服务水平。
政策表述与事项
-/
def check_4559c37c485e_15 : Rule := ⟨"", [.support], .none, "在横琴粤澳深度合作区创新气象工作机制，探索建设横琴粤澳深度合作区气象预报预警中心，推动构建与琴澳一体化发展相适应的气象服务体系，完善协同机制，提升气象服务水平"⟩
theorem rule_4559c37c485e_15 (e : Evidence) (cs : List Claim) :
    review check_4559c37c485e_15 e cs = .matchesText ↔ applies check_4559c37c485e_15 e cs :=
  matches_iff check_4559c37c485e_15 e cs
example : tests check_4559c37c485e_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十六条（节选）　支持南沙建设气象导航中心，推动与香港特别行政区、澳门特别行政区有关方面的交流合作，加强海洋气象观测能力建设，提升远洋气象导航服务能力，为海上运输重要航路和重要支点提供气象信息服务。
政策表述与事项
-/
def check_4559c37c485e_16 : Rule := ⟨"", [.support], .none, "南沙建设气象导航中心，推动与香港特别行政区、澳门特别行政区有关方面的交流合作，加强海洋气象观测能力建设，提升远洋气象导航服务能力，为海上运输重要航路和重要支点提供气象信息服务"⟩
theorem rule_4559c37c485e_16 (e : Evidence) (cs : List Claim) :
    review check_4559c37c485e_16 e cs = .matchesText ↔ applies check_4559c37c485e_16 e cs :=
  matches_iff check_4559c37c485e_16 e cs
example : tests check_4559c37c485e_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十七条（节选）　支持河套深港科技创新合作区深圳园区推进人工智能与气象监测预警、预报预测、数值预报等领域深度融合应用，推动与香港特别行政区有关方面加强数值预报、气象灾害早期预警等领域合作，提升区域防灾减灾能力。
政策表述与事项
-/
def check_4559c37c485e_17 : Rule := ⟨"", [.support], .none, "河套深港科技创新合作区深圳园区推进人工智能与气象监测预警、预报预测、数值预报等领域深度融合应用，推动与香港特别行政区有关方面加强数值预报、气象灾害早期预警等领域合作，提升区域防灾减灾能力"⟩
theorem rule_4559c37c485e_17 (e : Evidence) (cs : List Claim) :
    review check_4559c37c485e_17 e cs = .matchesText ↔ applies check_4559c37c485e_17 e cs :=
  matches_iff check_4559c37c485e_17 e cs
example : tests check_4559c37c485e_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十七条（节选）　引导旅游景区、度假区根据自身特点，建设特色健身休闲设施。
政策表述与事项
-/
def check_38b348623363_27 : Rule := ⟨"", [.guide], .none, "旅游景区、度假区根据自身特点，建设特色健身休闲设施"⟩
theorem rule_38b348623363_27 (e : Evidence) (cs : List Claim) :
    review check_38b348623363_27 e cs = .matchesText ↔ applies check_38b348623363_27 e cs :=
  matches_iff check_38b348623363_27 e cs
example : tests check_38b348623363_27 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第十三条（节选）　鼓励国家机关、企业事业组织、社会团体等为图书捐赠、交换提供便利，推动建立图书循环利用的体系和网络，促进阅读资源共享。
政策表述与事项
-/
def check_ef7378746420_13 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业组织、社会团体等为图书捐赠、交换提供便利，推动建立图书循环利用的体系和网络，促进阅读资源共享"⟩
theorem rule_ef7378746420_13 (e : Evidence) (cs : List Claim) :
    review check_ef7378746420_13 e cs = .matchesText ↔ applies check_ef7378746420_13 e cs :=
  matches_iff check_ef7378746420_13 e cs
example : tests check_ef7378746420_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第十五条（节选）　鼓励和支持国家机关、企业事业组织、社会团体、村民委员会、居民委员会根据自身条件，设立图书馆、阅览室、图书报刊架或者其他阅读设施，并对社会开放。
政策表述与事项
-/
def check_ef7378746420_15 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业组织、社会团体、村民委员会、居民委员会根据自身条件，设立图书馆、阅览室、图书报刊架或者其他阅读设施，并对社会开放"⟩
theorem rule_ef7378746420_15 (e : Evidence) (cs : List Claim) :
    review check_ef7378746420_15 e cs = .matchesText ↔ applies check_ef7378746420_15 e cs :=
  matches_iff check_ef7378746420_15 e cs
example : tests check_ef7378746420_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三十六条（节选）　县级以上人民政府鼓励和支持高等院校、科研机构和社会组织开展数字阅读研究，促进阅读新技术、新载体、新设施的开发和应用。
政策表述与事项
-/
def check_ef7378746420_36 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "高等院校、科研机构和社会组织开展数字阅读研究，促进阅读新技术、新载体、新设施的开发和应用"⟩
theorem rule_ef7378746420_36 (e : Evidence) (cs : List Claim) :
    review check_ef7378746420_36 e cs = .matchesText ↔ applies check_ef7378746420_36 e cs :=
  matches_iff check_ef7378746420_36 e cs
example : tests check_ef7378746420_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十一条（节选）　支持公共文化服务设施管理单位与高等院校、科研机构、文化企业等单位合作，加强公共文化服务的理论研究、教育培训和服务创新等。
政策表述与事项
-/
def check_984b277318d8_41 : Rule := ⟨"", [.support], .none, "公共文化服务设施管理单位与高等院校、科研机构、文化企业等单位合作，加强公共文化服务的理论研究、教育培训和服务创新等"⟩
theorem rule_984b277318d8_41 (e : Evidence) (cs : List Claim) :
    review check_984b277318d8_41 e cs = .matchesText ↔ applies check_984b277318d8_41 e cs :=
  matches_iff check_984b277318d8_41 e cs
example : tests check_984b277318d8_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十条（节选）　支持社会力量运用信息化手段创新养老服务模式，开发和推广居家社区养老服务智能终端产品和应用，为居家老年人提供紧急呼叫、远程医疗、无线定位、安全监测、家政预约、物品代购、费用代缴、服务转介等服务。
政策表述与事项
-/
def check_5097f06455cc_20 : Rule := ⟨"", [.support], .none, "社会力量运用信息化手段创新养老服务模式，开发和推广居家社区养老服务智能终端产品和应用，为居家老年人提供紧急呼叫、远程医疗、无线定位、安全监测、家政预约、物品代购、费用代缴、服务转介等服务"⟩
theorem rule_5097f06455cc_20 (e : Evidence) (cs : List Claim) :
    review check_5097f06455cc_20 e cs = .matchesText ↔ applies check_5097f06455cc_20 e cs :=
  matches_iff check_5097f06455cc_20 e cs
example : tests check_5097f06455cc_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十四条（节选）　鼓励企业、社会组织和个人建设或者运营居家社区养老服务设施，开展专业化、多样化的居家社区养老服务。
政策表述与事项
-/
def check_5097f06455cc_24 : Rule := ⟨"", [.encourage], .none, "企业、社会组织和个人建设或者运营居家社区养老服务设施，开展专业化、多样化的居家社区养老服务"⟩
theorem rule_5097f06455cc_24 (e : Evidence) (cs : List Claim) :
    review check_5097f06455cc_24 e cs = .matchesText ↔ applies check_5097f06455cc_24 e cs :=
  matches_iff check_5097f06455cc_24 e cs
example : tests check_5097f06455cc_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第七十八条（节选）　引导和支持养老服务类社会组织制定和规范行业标准，开展服务质量评估、服务行为监督、价格自律、养老机构等级评估、第三方认证等活动，加强行业自律和诚信建设。
政策表述与事项
-/
def check_5097f06455cc_78 : Rule := ⟨"", [.guide, .support], .none, "养老服务类社会组织制定和规范行业标准，开展服务质量评估、服务行为监督、价格自律、养老机构等级评估、第三方认证等活动，加强行业自律和诚信建设"⟩
theorem rule_5097f06455cc_78 (e : Evidence) (cs : List Claim) :
    review check_5097f06455cc_78 e cs = .matchesText ↔ applies check_5097f06455cc_78 e cs :=
  matches_iff check_5097f06455cc_78 e cs
example : tests check_5097f06455cc_78 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第六条（节选）　鼓励推进城乡要素平等交换和公共资源均衡配置，探索创新市场经济条件下农村集体经济的有效实现形式，建立归属清晰、权责明确、保护严格、流转顺畅的现代产权制度，构建赋予农村集体经济组织成员更多财产权利的实现机制。
政策表述与事项
-/
def check_4726bd58a5b3_6 : Rule := ⟨"", [.encourage], .none, "推进城乡要素平等交换和公共资源均衡配置，探索创新市场经济条件下农村集体经济的有效实现形式，建立归属清晰、权责明确、保护严格、流转顺畅的现代产权制度，构建赋予农村集体经济组织成员更多财产权利的实现机制"⟩
theorem rule_4726bd58a5b3_6 (e : Evidence) (cs : List Claim) :
    review check_4726bd58a5b3_6 e cs = .matchesText ↔ applies check_4726bd58a5b3_6 e cs :=
  matches_iff check_4726bd58a5b3_6 e cs
example : tests check_4726bd58a5b3_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第二十三条（节选）　支持构建创新联合体，加强企业主导的产学研深度融合，推动产业链上下游企业联合创新。
政策表述与事项
-/
def check_6c2d48c4bdde_23 : Rule := ⟨"", [.support], .none, "构建创新联合体，加强企业主导的产学研深度融合，推动产业链上下游企业联合创新"⟩
theorem rule_6c2d48c4bdde_23 (e : Evidence) (cs : List Claim) :
    review check_6c2d48c4bdde_23 e cs = .matchesText ↔ applies check_6c2d48c4bdde_23 e cs :=
  matches_iff check_6c2d48c4bdde_23 e cs
example : tests check_6c2d48c4bdde_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第四十三条（节选）　鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索促进制造业高质量发展的改革措施；
政策表述与事项
-/
def check_6c2d48c4bdde_43 : Rule := ⟨"", [.encourage, .support], .none, "各地区、各部门结合实际情况，在法治框架内积极探索促进制造业高质量发展的改革措施"⟩
theorem rule_6c2d48c4bdde_43 (e : Evidence) (cs : List Claim) :
    review check_6c2d48c4bdde_43 e cs = .matchesText ↔ applies check_6c2d48c4bdde_43 e cs :=
  matches_iff check_6c2d48c4bdde_43 e cs
example : tests check_6c2d48c4bdde_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第五条（节选）　鼓励捐赠人与受赠人签订书面捐赠协议，对捐赠财产的种类、质量、数量、用途和相关权利义务等事项作出约定。
政策表述与事项
-/
def check_6653551a691d_5 : Rule := ⟨"", [.encourage], .none, "捐赠人与受赠人签订书面捐赠协议，对捐赠财产的种类、质量、数量、用途和相关权利义务等事项作出约定"⟩
theorem rule_6653551a691d_5 (e : Evidence) (cs : List Claim) :
    review check_6653551a691d_5 e cs = .matchesText ↔ applies check_6653551a691d_5 e cs :=
  matches_iff check_6653551a691d_5 e cs
example : tests check_6653551a691d_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第六条（节选）　鼓励和支持企业事业单位、社会组织、个人等社会力量以捐助、捐赠、设立基金会、成立公益性社会团体、开展志愿服务、提供技术服务、直接投资等方式，依法参与历史文化名城、名镇、名村保护和传承利用工作。
政策表述与事项
-/
def check_4d2c208bd80d_6 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会组织、个人等社会力量以捐助、捐赠、设立基金会、成立公益性社会团体、开展志愿服务、提供技术服务、直接投资等方式，依法参与历史文化名城、名镇、名村保护和传承利用工作"⟩
theorem rule_4d2c208bd80d_6 (e : Evidence) (cs : List Claim) :
    review check_4d2c208bd80d_6 e cs = .matchesText ↔ applies check_4d2c208bd80d_6 e cs :=
  matches_iff check_4d2c208bd80d_6 e cs
example : tests check_4d2c208bd80d_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第四十一条（节选）　鼓励和支持持有危险废物经营许可证的单位建设区域性危险废物收集、贮存设施，依法收集、贮存机动车维修和报废机动车回收拆解行业危险废物、废铅酸蓄电池、废含汞荧光灯管等。
政策表述与事项
-/
def check_1a1749b365d1_41 : Rule := ⟨"", [.encourage, .support], .none, "持有危险废物经营许可证的单位建设区域性危险废物收集、贮存设施，依法收集、贮存机动车维修和报废机动车回收拆解行业危险废物、废铅酸蓄电池、废含汞荧光灯管等"⟩
theorem rule_1a1749b365d1_41 (e : Evidence) (cs : List Claim) :
    review check_1a1749b365d1_41 e cs = .matchesText ↔ applies check_1a1749b365d1_41 e cs :=
  matches_iff check_1a1749b365d1_41 e cs
example : tests check_1a1749b365d1_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十条（节选）　鼓励和支持城乡生活垃圾分类的科学研究、技术开发、先进技术推广和科学普及，为源头减量、资源化利用和无害化处理提供科技支撑，提高生活垃圾分类效益。
政策表述与事项
-/
def check_f58a6e422c0b_10 : Rule := ⟨"", [.encourage, .support], .none, "城乡生活垃圾分类的科学研究、技术开发、先进技术推广和科学普及，为源头减量、资源化利用和无害化处理提供科技支撑，提高生活垃圾分类效益"⟩
theorem rule_f58a6e422c0b_10 (e : Evidence) (cs : List Claim) :
    review check_f58a6e422c0b_10 e cs = .matchesText ↔ applies check_f58a6e422c0b_10 e cs :=
  matches_iff check_f58a6e422c0b_10 e cs
example : tests check_f58a6e422c0b_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十六条（节选）　倡导餐饮服务单位不主动向消费者提供一次性餐具。
政策表述与事项
-/
def check_f58a6e422c0b_16 : Rule := ⟨"", [.advocate], .none, "餐饮服务单位不主动向消费者提供一次性餐具"⟩
theorem rule_f58a6e422c0b_16 (e : Evidence) (cs : List Claim) :
    review check_f58a6e422c0b_16 e cs = .matchesText ↔ applies check_f58a6e422c0b_16 e cs :=
  matches_iff check_f58a6e422c0b_16 e cs
example : tests check_f58a6e422c0b_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十七条（节选）　鼓励和引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。
政策表述与事项
-/
def check_f58a6e422c0b_17 : Rule := ⟨"", [.encourage, .guide], .none, "减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品"⟩
theorem rule_f58a6e422c0b_17 (e : Evidence) (cs : List Claim) :
    review check_f58a6e422c0b_17 e cs = .matchesText ↔ applies check_f58a6e422c0b_17 e cs :=
  matches_iff check_f58a6e422c0b_17 e cs
example : tests check_f58a6e422c0b_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十八条（节选）　鼓励企业采用先进的技术、工艺和设备，减少恶臭污染物排放。
政策表述与事项
-/
def check_2365ca7868c5_28 : Rule := ⟨"", [.encourage], .none, "企业采用先进的技术、工艺和设备，减少恶臭污染物排放"⟩
theorem rule_2365ca7868c5_28 (e : Evidence) (cs : List Claim) :
    review check_2365ca7868c5_28 e cs = .matchesText ↔ applies check_2365ca7868c5_28 e cs :=
  matches_iff check_2365ca7868c5_28 e cs
example : tests check_2365ca7868c5_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第九条（节选）　鼓励科研机构、社会组织等开展学校安全教育和管理研究，在县级以上人民政府教育、人力资源社会保障等学校主管部门的指导监督下开展学校安全培训、宣传和评价等工作。
政策表述与事项
-/
def check_1f6be3fb7d81_9 : Rule := ⟨"", [.encourage], .none, "科研机构、社会组织等开展学校安全教育和管理研究，在县级以上人民政府教育、人力资源社会保障等学校主管部门的指导监督下开展学校安全培训、宣传和评价等工作"⟩
theorem rule_1f6be3fb7d81_9 (e : Evidence) (cs : List Claim) :
    review check_1f6be3fb7d81_9 e cs = .matchesText ↔ applies check_1f6be3fb7d81_9 e cs :=
  matches_iff check_1f6be3fb7d81_9 e cs
example : tests check_1f6be3fb7d81_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二条（节选）　鼓励妇女自尊、自信、自立、自强，提升法治意识，运用法律维护自身合法权益。
政策表述与事项
-/
def check_085a7ebd5578_2 : Rule := ⟨"", [.encourage], .none, "妇女自尊、自信、自立、自强，提升法治意识，运用法律维护自身合法权益"⟩
theorem rule_085a7ebd5578_2 (e : Evidence) (cs : List Claim) :
    review check_085a7ebd5578_2 e cs = .matchesText ↔ applies check_085a7ebd5578_2 e cs :=
  matches_iff check_085a7ebd5578_2 e cs
example : tests check_085a7ebd5578_2 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第七条（节选）　鼓励和支持企业事业单位、社会组织以及个人通过捐赠、资助或者提供志愿服务等方式，依法参与保障、维护妇女权益工作。
政策表述与事项
-/
def check_085a7ebd5578_7 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会组织以及个人通过捐赠、资助或者提供志愿服务等方式，依法参与保障、维护妇女权益工作"⟩
theorem rule_085a7ebd5578_7 (e : Evidence) (cs : List Claim) :
    review check_085a7ebd5578_7 e cs = .matchesText ↔ applies check_085a7ebd5578_7 e cs :=
  matches_iff check_085a7ebd5578_7 e cs
example : tests check_085a7ebd5578_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第十条（节选）　各级人民政府鼓励开展志愿助残服务，为残疾人提供扶贫解困、生活照料、支教助学、出行帮助等服务。
政策表述与事项
-/
def check_effc2d126e0f_10 : Rule := ⟨"各级人民政府", [.encourage], .none, "开展志愿助残服务，为残疾人提供扶贫解困、生活照料、支教助学、出行帮助等服务"⟩
theorem rule_effc2d126e0f_10 (e : Evidence) (cs : List Claim) :
    review check_effc2d126e0f_10 e cs = .matchesText ↔ applies check_effc2d126e0f_10 e cs :=
  matches_iff check_effc2d126e0f_10 e cs
example : tests check_effc2d126e0f_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十一条（节选）　鼓励公民、法人和其他组织以独资、参股、承包、租赁等多种形式依法投资建设、经营管理水工程，其合法权益受法律保护。
政策表述与事项
-/
def check_f60d1610963a_11 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织以独资、参股、承包、租赁等多种形式依法投资建设、经营管理水工程，其合法权益受法律保护"⟩
theorem rule_f60d1610963a_11 (e : Evidence) (cs : List Claim) :
    review check_f60d1610963a_11 e cs = .matchesText ↔ applies check_f60d1610963a_11 e cs :=
  matches_iff check_f60d1610963a_11 e cs
example : tests check_f60d1610963a_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第九条（节选）　鼓励和支持企业事业单位、社会组织及个人通过捐赠、志愿服务、互助互济等方式，依法开展公益性家庭教育服务活动。
政策表述与事项
-/
def check_b7f049e921a7_9 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会组织及个人通过捐赠、志愿服务、互助互济等方式，依法开展公益性家庭教育服务活动"⟩
theorem rule_b7f049e921a7_9 (e : Evidence) (cs : List Claim) :
    review check_b7f049e921a7_9 e cs = .matchesText ↔ applies check_b7f049e921a7_9 e cs :=
  matches_iff check_b7f049e921a7_9 e cs
example : tests check_b7f049e921a7_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十一条（节选）　鼓励高等学校、中小学、幼儿园建立培养家庭教育指导专门人才的家庭教育研究基地、培训基地、实践基地，培育家庭教育工作室。
政策表述与事项
-/
def check_b7f049e921a7_21 : Rule := ⟨"", [.encourage], .none, "高等学校、中小学、幼儿园建立培养家庭教育指导专门人才的家庭教育研究基地、培训基地、实践基地，培育家庭教育工作室"⟩
theorem rule_b7f049e921a7_21 (e : Evidence) (cs : List Claim) :
    review check_b7f049e921a7_21 e cs = .matchesText ↔ applies check_b7f049e921a7_21 e cs :=
  matches_iff check_b7f049e921a7_21 e cs
example : tests check_b7f049e921a7_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十四条（节选）　鼓励和支持社会工作者参与公益性家庭教育指导服务和实践活动，发挥教育、医疗、心理健康、体育、法律等领域从业人员的作用。
政策表述与事项
-/
def check_b7f049e921a7_34 : Rule := ⟨"", [.encourage, .support], .none, "社会工作者参与公益性家庭教育指导服务和实践活动，发挥教育、医疗、心理健康、体育、法律等领域从业人员的作用"⟩
theorem rule_b7f049e921a7_34 (e : Evidence) (cs : List Claim) :
    review check_b7f049e921a7_34 e cs = .matchesText ↔ applies check_b7f049e921a7_34 e cs :=
  matches_iff check_b7f049e921a7_34 e cs
example : tests check_b7f049e921a7_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四十条（节选）　支持和引导社会工作专业服务机构、志愿服务组织等对留守未成年人、困境未成年人和涉案未成年人家庭进行跟踪指导，提供心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展。
政策表述与事项
-/
def check_b7f049e921a7_40 : Rule := ⟨"", [.support, .guide], .none, "社会工作专业服务机构、志愿服务组织等对留守未成年人、困境未成年人和涉案未成年人家庭进行跟踪指导，提供心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展"⟩
theorem rule_b7f049e921a7_40 (e : Evidence) (cs : List Claim) :
    review check_b7f049e921a7_40 e cs = .matchesText ↔ applies check_b7f049e921a7_40 e cs :=
  matches_iff check_b7f049e921a7_40 e cs
example : tests check_b7f049e921a7_40 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十一条（节选）　鼓励原施工单位对超出保修范围或者保修期限的建设工程，提供有偿维修服务。
政策表述与事项
-/
def check_fd2496bc8ea2_31 : Rule := ⟨"", [.encourage], .none, "原施工单位对超出保修范围或者保修期限的建设工程，提供有偿维修服务"⟩
theorem rule_fd2496bc8ea2_31 (e : Evidence) (cs : List Claim) :
    review check_fd2496bc8ea2_31 e cs = .matchesText ↔ applies check_fd2496bc8ea2_31 e cs :=
  matches_iff check_fd2496bc8ea2_31 e cs
example : tests check_fd2496bc8ea2_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十八条（节选）　鼓励快递经营企业、包装物生产企业、选择原装直发的商品生产企业建立快递包装物可追溯机制，方便查询快递包装物的生产企业名称、生产日期、材料类型、回收指南等信息。
政策表述与事项
-/
def check_cddbaa8c4725_38 : Rule := ⟨"", [.encourage], .none, "快递经营企业、包装物生产企业、选择原装直发的商品生产企业建立快递包装物可追溯机制，方便查询快递包装物的生产企业名称、生产日期、材料类型、回收指南等信息"⟩
theorem rule_cddbaa8c4725_38 (e : Evidence) (cs : List Claim) :
    review check_cddbaa8c4725_38 e cs = .matchesText ↔ applies check_cddbaa8c4725_38 e cs :=
  matches_iff check_cddbaa8c4725_38 e cs
example : tests check_cddbaa8c4725_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十九条（节选）　鼓励快递经营企业与制造业、农业、商贸业等相关企业加强协同，推进一体化包装和简约包装，共同落实有关包装管理要求。
政策表述与事项
-/
def check_cddbaa8c4725_39 : Rule := ⟨"", [.encourage], .none, "快递经营企业与制造业、农业、商贸业等相关企业加强协同，推进一体化包装和简约包装，共同落实有关包装管理要求"⟩
theorem rule_cddbaa8c4725_39 (e : Evidence) (cs : List Claim) :
    review check_cddbaa8c4725_39 e cs = .matchesText ↔ applies check_cddbaa8c4725_39 e cs :=
  matches_iff check_cddbaa8c4725_39 e cs
example : tests check_cddbaa8c4725_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十条（节选）　鼓励行业组织、企业和职业学校等根据现代产业发展需要和国家职业分类动态调整情况，开展职业标准或者评价规范的开发研究工作。
政策表述与事项
-/
def check_eeaad685b987_20 : Rule := ⟨"", [.encourage], .none, "行业组织、企业和职业学校等根据现代产业发展需要和国家职业分类动态调整情况，开展职业标准或者评价规范的开发研究工作"⟩
theorem rule_eeaad685b987_20 (e : Evidence) (cs : List Claim) :
    review check_eeaad685b987_20 e cs = .matchesText ↔ applies check_eeaad685b987_20 e cs :=
  matches_iff check_eeaad685b987_20 e cs
example : tests check_eeaad685b987_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十九条（节选）　支持社会团体、企业及其他组织开展数字经济国际国内标准交流合作，参与制定数字经济国际规则、国际国内标准，自主制定数字经济团体标准和企业标准。
政策表述与事项
-/
def check_d52d99da2583_49 : Rule := ⟨"", [.support], .none, "社会团体、企业及其他组织开展数字经济国际国内标准交流合作，参与制定数字经济国际规则、国际国内标准，自主制定数字经济团体标准和企业标准"⟩
theorem rule_d52d99da2583_49 (e : Evidence) (cs : List Claim) :
    review check_d52d99da2583_49 e cs = .matchesText ↔ applies check_d52d99da2583_49 e cs :=
  matches_iff check_d52d99da2583_49 e cs
example : tests check_d52d99da2583_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第七条（节选）　鼓励国有企业、民营企业、科研机构、新型农业经营主体等发挥各自优势，带动农村集体经济组织创建联合发展平台、产业联合体等，参与优势特色产业集群、产业园等产业融合发展项目建设，推动农村集体经济转型升级。
政策表述与事项
-/
def check_dcaef41681b2_7 : Rule := ⟨"", [.encourage], .none, "国有企业、民营企业、科研机构、新型农业经营主体等发挥各自优势，带动农村集体经济组织创建联合发展平台、产业联合体等，参与优势特色产业集群、产业园等产业融合发展项目建设，推动农村集体经济转型升级"⟩
theorem rule_dcaef41681b2_7 (e : Evidence) (cs : List Claim) :
    review check_dcaef41681b2_7 e cs = .matchesText ↔ applies check_dcaef41681b2_7 e cs :=
  matches_iff check_dcaef41681b2_7 e cs
example : tests check_dcaef41681b2_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第九条（节选）　各级人民政府支持农村集体经济组织依法利用矿藏、水流、海域等资源，盘活闲置的土地、房屋、设施，发展温泉疗养、水上漂流、休闲露营、学农劳动、研学实践、科普教育等符合乡村特点的经营性项目。
政策表述与事项
-/
def check_dcaef41681b2_9 : Rule := ⟨"各级人民政府", [.support], .none, "农村集体经济组织依法利用矿藏、水流、海域等资源，盘活闲置的土地、房屋、设施，发展温泉疗养、水上漂流、休闲露营、学农劳动、研学实践、科普教育等符合乡村特点的经营性项目"⟩
theorem rule_dcaef41681b2_9 (e : Evidence) (cs : List Claim) :
    review check_dcaef41681b2_9 e cs = .matchesText ↔ applies check_dcaef41681b2_9 e cs :=
  matches_iff check_dcaef41681b2_9 e cs
example : tests check_dcaef41681b2_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十一条（节选）　支持农村集体经济组织根据农业生产主体的服务需求，协助对接或者直接提供农田管理、农资供应、生产托管、市场营销、电子商务、信息咨询等农业生产性服务。
政策表述与事项
-/
def check_dcaef41681b2_11 : Rule := ⟨"", [.support], .none, "农村集体经济组织根据农业生产主体的服务需求，协助对接或者直接提供农田管理、农资供应、生产托管、市场营销、电子商务、信息咨询等农业生产性服务"⟩
theorem rule_dcaef41681b2_11 (e : Evidence) (cs : List Claim) :
    review check_dcaef41681b2_11 e cs = .matchesText ↔ applies check_dcaef41681b2_11 e cs :=
  matches_iff check_dcaef41681b2_11 e cs
example : tests check_dcaef41681b2_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十六条（节选）　支持金融机构结合地方需求派驻金融人才参与新型农村集体经济发展促进工作，协助研究盘活资源资产、设计金融发展规划方案、防控金融风险等。
政策表述与事项
-/
def check_dcaef41681b2_16 : Rule := ⟨"", [.support], .none, "金融机构结合地方需求派驻金融人才参与新型农村集体经济发展促进工作，协助研究盘活资源资产、设计金融发展规划方案、防控金融风险等"⟩
theorem rule_dcaef41681b2_16 (e : Evidence) (cs : List Claim) :
    review check_dcaef41681b2_16 e cs = .matchesText ↔ applies check_dcaef41681b2_16 e cs :=
  matches_iff check_dcaef41681b2_16 e cs
example : tests check_dcaef41681b2_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十九条（节选）　支持盘活利用存量土地，依法实行旅游用地分类管理。
政策表述与事项
-/
def check_42272f657f0e_29 : Rule := ⟨"", [.support], .none, "盘活利用存量土地，依法实行旅游用地分类管理"⟩
theorem rule_42272f657f0e_29 (e : Evidence) (cs : List Claim) :
    review check_42272f657f0e_29 e cs = .matchesText ↔ applies check_42272f657f0e_29 e cs :=
  matches_iff check_42272f657f0e_29 e cs
example : tests check_42272f657f0e_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十六条（节选）　鼓励和支持社会组织、个人发展未成年人福利事业，依法设立未成年人福利机构、学前教育机构、特殊教育机构、救助机构或者救助基金。
政策表述与事项
-/
def check_a2efe1393b67_36 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、个人发展未成年人福利事业，依法设立未成年人福利机构、学前教育机构、特殊教育机构、救助机构或者救助基金"⟩
theorem rule_a2efe1393b67_36 (e : Evidence) (cs : List Claim) :
    review check_a2efe1393b67_36 e cs = .matchesText ↔ applies check_a2efe1393b67_36 e cs :=
  matches_iff check_a2efe1393b67_36 e cs
example : tests check_a2efe1393b67_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第九条（节选）　鼓励企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标和个人工作业绩考核指标，作为申报专业技术资格和工作业绩考核的成果。
政策表述与事项
-/
def check_847b7b9ab5dc_9 : Rule := ⟨"", [.encourage], .none, "企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标和个人工作业绩考核指标，作为申报专业技术资格和工作业绩考核的成果"⟩
theorem rule_847b7b9ab5dc_9 (e : Evidence) (cs : List Claim) :
    review check_847b7b9ab5dc_9 e cs = .matchesText ↔ applies check_847b7b9ab5dc_9 e cs :=
  matches_iff check_847b7b9ab5dc_9 e cs
example : tests check_847b7b9ab5dc_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十八条（节选）　鼓励团体标准、企业标准制定者通过标准信息公共服务平台公开标准全文，主动向社会公开团体标准、企业标准的制定、实施、变更情况以及相关检测报告、认证证书等验证信息。
政策表述与事项
-/
def check_847b7b9ab5dc_28 : Rule := ⟨"", [.encourage], .none, "团体标准、企业标准制定者通过标准信息公共服务平台公开标准全文，主动向社会公开团体标准、企业标准的制定、实施、变更情况以及相关检测报告、认证证书等验证信息"⟩
theorem rule_847b7b9ab5dc_28 (e : Evidence) (cs : List Claim) :
    review check_847b7b9ab5dc_28 e cs = .matchesText ↔ applies check_847b7b9ab5dc_28 e cs :=
  matches_iff check_847b7b9ab5dc_28 e cs
example : tests check_847b7b9ab5dc_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十一条（节选）　鼓励社会团体、企业事业组织以及公民在使用地方标准的过程中，向标准化行政主管部门或者有关行政主管部门提出意见和建议。
政策表述与事项
-/
def check_847b7b9ab5dc_31 : Rule := ⟨"", [.encourage], .none, "社会团体、企业事业组织以及公民在使用地方标准的过程中，向标准化行政主管部门或者有关行政主管部门提出意见和建议"⟩
theorem rule_847b7b9ab5dc_31 (e : Evidence) (cs : List Claim) :
    review check_847b7b9ab5dc_31 e cs = .matchesText ↔ applies check_847b7b9ab5dc_31 e cs :=
  matches_iff check_847b7b9ab5dc_31 e cs
example : tests check_847b7b9ab5dc_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十七条（节选）　鼓励和支持企业、社会团体和教育、科研机构等积极参与国际标准化活动，积极参与制定国际标准。
政策表述与事项
-/
def check_847b7b9ab5dc_37 : Rule := ⟨"", [.encourage, .support], .none, "企业、社会团体和教育、科研机构等积极参与国际标准化活动，积极参与制定国际标准"⟩
theorem rule_847b7b9ab5dc_37 (e : Evidence) (cs : List Claim) :
    review check_847b7b9ab5dc_37 e cs = .matchesText ↔ applies check_847b7b9ab5dc_37 e cs :=
  matches_iff check_847b7b9ab5dc_37 e cs
example : tests check_847b7b9ab5dc_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第七条（节选）　倡导家庭成员相互关爱，形成符合孕产妇自身和家庭特点的健康生活方式。
政策表述与事项
-/
def check_fadcd7aa31ed_7 : Rule := ⟨"", [.advocate], .none, "家庭成员相互关爱，形成符合孕产妇自身和家庭特点的健康生活方式"⟩
theorem rule_fadcd7aa31ed_7 (e : Evidence) (cs : List Claim) :
    review check_fadcd7aa31ed_7 e cs = .matchesText ↔ applies check_fadcd7aa31ed_7 e cs :=
  matches_iff check_fadcd7aa31ed_7 e cs
example : tests check_fadcd7aa31ed_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十条（节选）　鼓励有条件的地区加强法治宣传橱窗、法治文化长廊、法治文化主题广场、法治文化主题公园等基层法治文化公共设施建设，开展群众性法治文化活动。
政策表述与资格
-/
def check_b7dbaa5b76f6_20 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区加强法治宣传橱窗、法治文化长廊、法治文化主题广场、法治文化主题公园等基层法治文化公共设施建设，开展群众性法治文化活动"⟩
theorem rule_b7dbaa5b76f6_20 (e : Evidence) (cs : List Claim) :
    review check_b7dbaa5b76f6_20 e cs = .matchesText ↔ applies check_b7dbaa5b76f6_20 e cs :=
  matches_iff check_b7dbaa5b76f6_20 e cs
example : tests check_b7dbaa5b76f6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十二条（节选）　鼓励和支持合作区开展农村综合性改革试点试验，规划建设现代农业产业园，高质量建设高标准农田。
政策表述与事项
-/
def check_4b047e1ff6a9_22 : Rule := ⟨"", [.encourage, .support], .none, "合作区开展农村综合性改革试点试验，规划建设现代农业产业园，高质量建设高标准农田"⟩
theorem rule_4b047e1ff6a9_22 (e : Evidence) (cs : List Claim) :
    review check_4b047e1ff6a9_22 e cs = .matchesText ↔ applies check_4b047e1ff6a9_22 e cs :=
  matches_iff check_4b047e1ff6a9_22 e cs
example : tests check_4b047e1ff6a9_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十四条（节选）　鼓励和支持企业、高等学校和科学研究开发机构在合作区建立产学研技术创新联盟或者科技创新基地，开展产业技术合作攻关，推进科技成果转化和产业化，推动高端产业集聚发展。
政策表述与事项
-/
def check_4b047e1ff6a9_24 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校和科学研究开发机构在合作区建立产学研技术创新联盟或者科技创新基地，开展产业技术合作攻关，推进科技成果转化和产业化，推动高端产业集聚发展"⟩
theorem rule_4b047e1ff6a9_24 (e : Evidence) (cs : List Claim) :
    review check_4b047e1ff6a9_24 e cs = .matchesText ↔ applies check_4b047e1ff6a9_24 e cs :=
  matches_iff check_4b047e1ff6a9_24 e cs
example : tests check_4b047e1ff6a9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十一条（节选）　支持建设合作区与深圳市之间的轨道交通、公路、港航等重大交通基础设施，并加强与汕尾市交通网络体系的协调对接，助力提升区域交通水平和质量。
政策表述与事项
-/
def check_4b047e1ff6a9_31 : Rule := ⟨"", [.support], .none, "建设合作区与深圳市之间的轨道交通、公路、港航等重大交通基础设施，并加强与汕尾市交通网络体系的协调对接，助力提升区域交通水平和质量"⟩
theorem rule_4b047e1ff6a9_31 (e : Evidence) (cs : List Claim) :
    review check_4b047e1ff6a9_31 e cs = .matchesText ↔ applies check_4b047e1ff6a9_31 e cs :=
  matches_iff check_4b047e1ff6a9_31 e cs
example : tests check_4b047e1ff6a9_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十九条（节选）　支持合作区接入省及深圳市相关政务管理系统，给予合作区独立账户。
政策表述与事项
-/
def check_4b047e1ff6a9_39 : Rule := ⟨"", [.support], .none, "合作区接入省及深圳市相关政务管理系统，给予合作区独立账户"⟩
theorem rule_4b047e1ff6a9_39 (e : Evidence) (cs : List Claim) :
    review check_4b047e1ff6a9_39 e cs = .matchesText ↔ applies check_4b047e1ff6a9_39 e cs :=
  matches_iff check_4b047e1ff6a9_39 e cs
example : tests check_4b047e1ff6a9_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十九条（节选）　倡导吸烟控制，减少吸烟对公民健康的危害，创造良好公共卫生环境。
政策表述与事项
-/
def check_27e71cb82a11_49 : Rule := ⟨"", [.advocate], .none, "吸烟控制，减少吸烟对公民健康的危害，创造良好公共卫生环境"⟩
theorem rule_27e71cb82a11_49 (e : Evidence) (cs : List Claim) :
    review check_27e71cb82a11_49 e cs = .matchesText ↔ applies check_27e71cb82a11_49 e cs :=
  matches_iff check_27e71cb82a11_49 e cs
example : tests check_27e71cb82a11_49 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第五条（节选）　支持行业协会、商会、高等学校、科研院所、专业机构等参与中国特色现代企业制度建设促进工作，开展相关理论研究，为企业提供相关咨询、培训等服务，推动企业规范、健康、持续发展。
政策表述与事项
-/
def check_ddb64f830ec8_5 : Rule := ⟨"", [.support], .none, "行业协会、商会、高等学校、科研院所、专业机构等参与中国特色现代企业制度建设促进工作，开展相关理论研究，为企业提供相关咨询、培训等服务，推动企业规范、健康、持续发展"⟩
theorem rule_ddb64f830ec8_5 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_5 e cs = .matchesText ↔ applies check_ddb64f830ec8_5 e cs :=
  matches_iff check_ddb64f830ec8_5 e cs
example : tests check_ddb64f830ec8_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第六条（节选）　引导企业根据行业特点、发展阶段和功能定位等，形成归属清晰、结构合理、流转顺畅的企业产权制度。
政策表述与事项
-/
def check_ddb64f830ec8_6 : Rule := ⟨"", [.guide], .none, "企业根据行业特点、发展阶段和功能定位等，形成归属清晰、结构合理、流转顺畅的企业产权制度"⟩
theorem rule_ddb64f830ec8_6 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_6 e cs = .matchesText ↔ applies check_ddb64f830ec8_6 e cs :=
  matches_iff check_ddb64f830ec8_6 e cs
example : tests check_ddb64f830ec8_6 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十五条（节选）　鼓励企业立足发展目标科学制定发展战略和规划，完善发展战略研究、实施、评价、调整机制；
政策表述与事项
-/
def check_ddb64f830ec8_15 : Rule := ⟨"", [.encourage], .none, "企业立足发展目标科学制定发展战略和规划，完善发展战略研究、实施、评价、调整机制"⟩
theorem rule_ddb64f830ec8_15 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_15 e cs = .matchesText ↔ applies check_ddb64f830ec8_15 e cs :=
  matches_iff check_ddb64f830ec8_15 e cs
example : tests check_ddb64f830ec8_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十六条（节选）　引导企业建立健全财务制度，加强预算和决算管理，规范资金管理，完善投资和融资管理程序。
政策表述与事项
-/
def check_ddb64f830ec8_16 : Rule := ⟨"", [.guide], .none, "企业建立健全财务制度，加强预算和决算管理，规范资金管理，完善投资和融资管理程序"⟩
theorem rule_ddb64f830ec8_16 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_16 e cs = .matchesText ↔ applies check_ddb64f830ec8_16 e cs :=
  matches_iff check_ddb64f830ec8_16 e cs
example : tests check_ddb64f830ec8_16 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十九条（节选）　鼓励企业创新管理制度，提高企业管理的科学民主决策水平。
政策表述与事项
-/
def check_ddb64f830ec8_19 : Rule := ⟨"", [.encourage], .none, "企业创新管理制度，提高企业管理的科学民主决策水平"⟩
theorem rule_ddb64f830ec8_19 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_19 e cs = .matchesText ↔ applies check_ddb64f830ec8_19 e cs :=
  matches_iff check_ddb64f830ec8_19 e cs
example : tests check_ddb64f830ec8_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十一条（节选）　鼓励企业依法根据自身情况创新组织模式、组织架构形态和管理手段，建立适应市场需求和新技术、新业态要求的组织形态。
政策表述与事项
-/
def check_ddb64f830ec8_21 : Rule := ⟨"", [.encourage], .none, "企业依法根据自身情况创新组织模式、组织架构形态和管理手段，建立适应市场需求和新技术、新业态要求的组织形态"⟩
theorem rule_ddb64f830ec8_21 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_21 e cs = .matchesText ↔ applies check_ddb64f830ec8_21 e cs :=
  matches_iff check_ddb64f830ec8_21 e cs
example : tests check_ddb64f830ec8_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十三条（节选）　鼓励企业建立创新导向的激励机制，赋予项目团队充分自主权，采用现金奖励、股权奖励、晋升机会等多种方式实施激励，建立独立核算、容错纠错的研发准备金制度。
政策表述与事项
-/
def check_ddb64f830ec8_23 : Rule := ⟨"", [.encourage], .none, "企业建立创新导向的激励机制，赋予项目团队充分自主权，采用现金奖励、股权奖励、晋升机会等多种方式实施激励，建立独立核算、容错纠错的研发准备金制度"⟩
theorem rule_ddb64f830ec8_23 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_23 e cs = .matchesText ↔ applies check_ddb64f830ec8_23 e cs :=
  matches_iff check_ddb64f830ec8_23 e cs
example : tests check_ddb64f830ec8_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十七条（节选）　引导企业将社会责任理念融入生产经营全过程，结合行业、领域特点等明确企业社会责任重点内容，推动经济责任和社会责任有机融合。
政策表述与事项
-/
def check_ddb64f830ec8_27 : Rule := ⟨"", [.guide], .none, "企业将社会责任理念融入生产经营全过程，结合行业、领域特点等明确企业社会责任重点内容，推动经济责任和社会责任有机融合"⟩
theorem rule_ddb64f830ec8_27 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_27 e cs = .matchesText ↔ applies check_ddb64f830ec8_27 e cs :=
  matches_iff check_ddb64f830ec8_27 e cs
example : tests check_ddb64f830ec8_27 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十八条（节选）　支持银行业金融机构依法通过联合授信机制共同收集汇总、交叉验证企业经营和财务信息，开展联合评估、协同监测等，提升信用风险防控水平。
政策表述与事项
-/
def check_ddb64f830ec8_38 : Rule := ⟨"", [.support], .none, "银行业金融机构依法通过联合授信机制共同收集汇总、交叉验证企业经营和财务信息，开展联合评估、协同监测等，提升信用风险防控水平"⟩
theorem rule_ddb64f830ec8_38 (e : Evidence) (cs : List Claim) :
    review check_ddb64f830ec8_38 e cs = .matchesText ↔ applies check_ddb64f830ec8_38 e cs :=
  matches_iff check_ddb64f830ec8_38 e cs
example : tests check_ddb64f830ec8_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十四条（节选）　鼓励创新宣传形式，通过公众号、微博、小程序或者短视频平台等向公众开展生态环境教育。
政策表述与事项
-/
def check_0e0f04755d60_14 : Rule := ⟨"", [.encourage], .none, "创新宣传形式，通过公众号、微博、小程序或者短视频平台等向公众开展生态环境教育"⟩
theorem rule_0e0f04755d60_14 (e : Evidence) (cs : List Claim) :
    review check_0e0f04755d60_14 e cs = .matchesText ↔ applies check_0e0f04755d60_14 e cs :=
  matches_iff check_0e0f04755d60_14 e cs
example : tests check_0e0f04755d60_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十七条（节选）　鼓励公共文化场馆、机场、火车站、港口码头、公共交通站点、高速公路服务区等公共场所结合自身特点和优势，利用宣传栏、广告牌、显示屏、广播等载体开展生态环境教育。
政策表述与事项
-/
def check_0e0f04755d60_17 : Rule := ⟨"", [.encourage], .none, "公共文化场馆、机场、火车站、港口码头、公共交通站点、高速公路服务区等公共场所结合自身特点和优势，利用宣传栏、广告牌、显示屏、广播等载体开展生态环境教育"⟩
theorem rule_0e0f04755d60_17 (e : Evidence) (cs : List Claim) :
    review check_0e0f04755d60_17 e cs = .matchesText ↔ applies check_0e0f04755d60_17 e cs :=
  matches_iff check_0e0f04755d60_17 e cs
example : tests check_0e0f04755d60_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十八条（节选）　鼓励社会组织、志愿服务队伍、企业事业单位以及个人以捐助、捐赠、提供志愿服务等方式，向社会提供生态环境教育资源和服务。
政策表述与事项
-/
def check_0e0f04755d60_18 : Rule := ⟨"", [.encourage], .none, "社会组织、志愿服务队伍、企业事业单位以及个人以捐助、捐赠、提供志愿服务等方式，向社会提供生态环境教育资源和服务"⟩
theorem rule_0e0f04755d60_18 (e : Evidence) (cs : List Claim) :
    review check_0e0f04755d60_18 e cs = .matchesText ↔ applies check_0e0f04755d60_18 e cs :=
  matches_iff check_0e0f04755d60_18 e cs
example : tests check_0e0f04755d60_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第五条（节选）　鼓励特种设备行业协会等社会组织参与电梯使用安全监督管理工作，建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务，提高电梯安全管理水平。
政策表述与事项
-/
def check_14da31b3fd67_5 : Rule := ⟨"", [.encourage], .none, "特种设备行业协会等社会组织参与电梯使用安全监督管理工作，建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务，提高电梯安全管理水平"⟩
theorem rule_14da31b3fd67_5 (e : Evidence) (cs : List Claim) :
    review check_14da31b3fd67_5 e cs = .matchesText ↔ applies check_14da31b3fd67_5 e cs :=
  matches_iff check_14da31b3fd67_5 e cs
example : tests check_14da31b3fd67_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十条（节选）　鼓励制盐企业对小型、分散、低产、劣质的盐田实行停产或者转产，发展多种经营。
政策表述与事项
-/
def check_c7a0b5ac66f3_10 : Rule := ⟨"", [.encourage], .none, "制盐企业对小型、分散、低产、劣质的盐田实行停产或者转产，发展多种经营"⟩
theorem rule_c7a0b5ac66f3_10 (e : Evidence) (cs : List Claim) :
    review check_c7a0b5ac66f3_10 e cs = .matchesText ↔ applies check_c7a0b5ac66f3_10 e cs :=
  matches_iff check_c7a0b5ac66f3_10 e cs
example : tests check_c7a0b5ac66f3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十八条（节选）　支持和鼓励企业、高等学校、科研机构建立健全知识产权内部管理和保护机制，设立知识产权管理部门或者岗位。
政策表述与事项
-/
def check_8e1f04055e97_28 : Rule := ⟨"", [.support, .encourage], .none, "企业、高等学校、科研机构建立健全知识产权内部管理和保护机制，设立知识产权管理部门或者岗位"⟩
theorem rule_8e1f04055e97_28 (e : Evidence) (cs : List Claim) :
    review check_8e1f04055e97_28 e cs = .matchesText ↔ applies check_8e1f04055e97_28 e cs :=
  matches_iff check_8e1f04055e97_28 e cs
example : tests check_8e1f04055e97_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四十条（节选）　鼓励保险机构结合知识产权保护、海外维权等需求开展知识产权保险业务，提高企事业单位知识产权风险应对能力。
政策表述与事项
-/
def check_8e1f04055e97_40 : Rule := ⟨"", [.encourage], .none, "保险机构结合知识产权保护、海外维权等需求开展知识产权保险业务，提高企事业单位知识产权风险应对能力"⟩
theorem rule_8e1f04055e97_40 (e : Evidence) (cs : List Claim) :
    review check_8e1f04055e97_40 e cs = .matchesText ↔ applies check_8e1f04055e97_40 e cs :=
  matches_iff check_8e1f04055e97_40 e cs
example : tests check_8e1f04055e97_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十三条（节选）　鼓励企业事业单位、人民团体、社会组织拓展一卡通应用领域，开展便民服务、惠民消费。
政策表述与事项
-/
def check_c0f52610da60_13 : Rule := ⟨"", [.encourage], .none, "企业事业单位、人民团体、社会组织拓展一卡通应用领域，开展便民服务、惠民消费"⟩
theorem rule_c0f52610da60_13 (e : Evidence) (cs : List Claim) :
    review check_c0f52610da60_13 e cs = .matchesText ↔ applies check_c0f52610da60_13 e cs :=
  matches_iff check_c0f52610da60_13 e cs
example : tests check_c0f52610da60_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十三条（节选）　鼓励信用服务行业组织、信用服务行业从业人员以及专家、志愿者通过进社区、进企业等形式，开展诚信文化宣传和普及信用知识。
政策表述与事项
-/
def check_f33edbcd2fa9_13 : Rule := ⟨"", [.encourage], .none, "信用服务行业组织、信用服务行业从业人员以及专家、志愿者通过进社区、进企业等形式，开展诚信文化宣传和普及信用知识"⟩
theorem rule_f33edbcd2fa9_13 (e : Evidence) (cs : List Claim) :
    review check_f33edbcd2fa9_13 e cs = .matchesText ↔ applies check_f33edbcd2fa9_13 e cs :=
  matches_iff check_f33edbcd2fa9_13 e cs
example : tests check_f33edbcd2fa9_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十四条（节选）　鼓励开展信用理论研究和学术交流，引进国外、省外高层次信用服务专业人才。
政策表述与事项
-/
def check_f33edbcd2fa9_54 : Rule := ⟨"", [.encourage], .none, "开展信用理论研究和学术交流，引进国外、省外高层次信用服务专业人才"⟩
theorem rule_f33edbcd2fa9_54 (e : Evidence) (cs : List Claim) :
    review check_f33edbcd2fa9_54 e cs = .matchesText ↔ applies check_f33edbcd2fa9_54 e cs :=
  matches_iff check_f33edbcd2fa9_54 e cs
example : tests check_f33edbcd2fa9_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第八条（节选）　鼓励社会力量参与县级以上人民政府及其有关部门的减灾防灾规划及物资储备规划、避护场所规划、灾后恢复重建规划等专项规划的编制和总体应急预案、部门应急预案、专项应急预案的制定，并提出意见和建议。
政策表述与事项
-/
def check_2602c837660d_8 : Rule := ⟨"", [.encourage], .none, "社会力量参与县级以上人民政府及其有关部门的减灾防灾规划及物资储备规划、避护场所规划、灾后恢复重建规划等专项规划的编制和总体应急预案、部门应急预案、专项应急预案的制定，并提出意见和建议"⟩
theorem rule_2602c837660d_8 (e : Evidence) (cs : List Claim) :
    review check_2602c837660d_8 e cs = .matchesText ↔ applies check_2602c837660d_8 e cs :=
  matches_iff check_2602c837660d_8 e cs
example : tests check_2602c837660d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第九条（节选）　鼓励社会力量开展减灾防灾知识宣传、自救互救技能培训和必要的应急救援演练，提高公民的防灾避险意识和自救互救能力。
政策表述与事项
-/
def check_2602c837660d_9 : Rule := ⟨"", [.encourage], .none, "社会力量开展减灾防灾知识宣传、自救互救技能培训和必要的应急救援演练，提高公民的防灾避险意识和自救互救能力"⟩
theorem rule_2602c837660d_9 (e : Evidence) (cs : List Claim) :
    review check_2602c837660d_9 e cs = .matchesText ↔ applies check_2602c837660d_9 e cs :=
  matches_iff check_2602c837660d_9 e cs
example : tests check_2602c837660d_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十三条（节选）　鼓励社会组织、企业事业单位根据受灾地区需求，组织有专业人员、专业设备的应急救援队伍进入灾区开展应急救援活动。
政策表述与事项
-/
def check_2602c837660d_13 : Rule := ⟨"", [.encourage], .none, "社会组织、企业事业单位根据受灾地区需求，组织有专业人员、专业设备的应急救援队伍进入灾区开展应急救援活动"⟩
theorem rule_2602c837660d_13 (e : Evidence) (cs : List Claim) :
    review check_2602c837660d_13 e cs = .matchesText ↔ applies check_2602c837660d_13 e cs :=
  matches_iff check_2602c837660d_13 e cs
example : tests check_2602c837660d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十七条（节选）　鼓励社会力量通过捐赠、设立帮扶项目、提供志愿服务等方式，为应急期、过渡期生活救助对象以及当年冬季、次年春季生活困难对象提供帮助。
政策表述与事项
-/
def check_2602c837660d_17 : Rule := ⟨"", [.encourage], .none, "社会力量通过捐赠、设立帮扶项目、提供志愿服务等方式，为应急期、过渡期生活救助对象以及当年冬季、次年春季生活困难对象提供帮助"⟩
theorem rule_2602c837660d_17 (e : Evidence) (cs : List Claim) :
    review check_2602c837660d_17 e cs = .matchesText ↔ applies check_2602c837660d_17 e cs :=
  matches_iff check_2602c837660d_17 e cs
example : tests check_2602c837660d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十三条（节选）　鼓励单位和个人通过设立、主办、承办、协办、冠名帮扶项目，或者捐赠、创办服务机构，提供志愿服务等方式，参与社会救助。
政策表述与事项
-/
def check_8df9b92c80c1_73 : Rule := ⟨"", [.encourage], .none, "单位和个人通过设立、主办、承办、协办、冠名帮扶项目，或者捐赠、创办服务机构，提供志愿服务等方式，参与社会救助"⟩
theorem rule_8df9b92c80c1_73 (e : Evidence) (cs : List Claim) :
    review check_8df9b92c80c1_73 e cs = .matchesText ↔ applies check_8df9b92c80c1_73 e cs :=
  matches_iff check_8df9b92c80c1_73 e cs
example : tests check_8df9b92c80c1_73 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十一条（节选）　鼓励大型洽谈会、博览会、交易会等活动的承办单位结合活动，利用场馆和设施开展相关的社会科学普及宣传。
政策表述与事项
-/
def check_c2e25f8bfe74_21 : Rule := ⟨"", [.encourage], .none, "大型洽谈会、博览会、交易会等活动的承办单位结合活动，利用场馆和设施开展相关的社会科学普及宣传"⟩
theorem rule_c2e25f8bfe74_21 (e : Evidence) (cs : List Claim) :
    review check_c2e25f8bfe74_21 e cs = .matchesText ↔ applies check_c2e25f8bfe74_21 e cs :=
  matches_iff check_c2e25f8bfe74_21 e cs
example : tests check_c2e25f8bfe74_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第三十五条（节选）　鼓励社会组织和个人对社会科学普及事业进行捐赠，用于资助社会科学普及事业。
政策表述与事项
-/
def check_c2e25f8bfe74_35 : Rule := ⟨"", [.encourage], .none, "社会组织和个人对社会科学普及事业进行捐赠，用于资助社会科学普及事业"⟩
theorem rule_c2e25f8bfe74_35 (e : Evidence) (cs : List Claim) :
    review check_c2e25f8bfe74_35 e cs = .matchesText ↔ applies check_c2e25f8bfe74_35 e cs :=
  matches_iff check_c2e25f8bfe74_35 e cs
example : tests check_c2e25f8bfe74_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十九条（节选）　鼓励和支持机场、车站、码头、公园、景区、宾馆、银行、商场等公共场所，以及飞机、列车、客车、客轮等公共交通工具，设立向公众开放的科普设施或者提供科普服务。
政策表述与事项
-/
def check_f0bfc5e30677_39 : Rule := ⟨"", [.encourage, .support], .none, "机场、车站、码头、公园、景区、宾馆、银行、商场等公共场所，以及飞机、列车、客车、客轮等公共交通工具，设立向公众开放的科普设施或者提供科普服务"⟩
theorem rule_f0bfc5e30677_39 (e : Evidence) (cs : List Claim) :
    review check_f0bfc5e30677_39 e cs = .matchesText ↔ applies check_f0bfc5e30677_39 e cs :=
  matches_iff check_f0bfc5e30677_39 e cs
example : tests check_f0bfc5e30677_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第四十三条（节选）　鼓励科技工作者、教师、医疗卫生人员、媒体工作者等发挥自身专业和技术特长，参与各类科普活动；
政策表述与事项
-/
def check_f0bfc5e30677_43 : Rule := ⟨"", [.encourage], .none, "科技工作者、教师、医疗卫生人员、媒体工作者等发挥自身专业和技术特长，参与各类科普活动"⟩
theorem rule_f0bfc5e30677_43 (e : Evidence) (cs : List Claim) :
    review check_f0bfc5e30677_43 e cs = .matchesText ↔ applies check_f0bfc5e30677_43 e cs :=
  matches_iff check_f0bfc5e30677_43 e cs
example : tests check_f0bfc5e30677_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十一条（节选）　鼓励社会力量设立科学技术奖项，激励科技创新。
政策表述与事项
-/
def check_85cd4dd0c58e_11 : Rule := ⟨"", [.encourage], .none, "社会力量设立科学技术奖项，激励科技创新"⟩
theorem rule_85cd4dd0c58e_11 (e : Evidence) (cs : List Claim) :
    review check_85cd4dd0c58e_11 e cs = .matchesText ↔ applies check_85cd4dd0c58e_11 e cs :=
  matches_iff check_85cd4dd0c58e_11 e cs
example : tests check_85cd4dd0c58e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十七条（节选）　支持科技领军企业开展基础研究，承担基础研究类财政科研项目，联合高等学校、科研机构等单位开展产业核心技术的基础理论、技术原理和前沿应用等方面研究。
政策表述与事项
-/
def check_85cd4dd0c58e_17 : Rule := ⟨"", [.support], .none, "科技领军企业开展基础研究，承担基础研究类财政科研项目，联合高等学校、科研机构等单位开展产业核心技术的基础理论、技术原理和前沿应用等方面研究"⟩
theorem rule_85cd4dd0c58e_17 (e : Evidence) (cs : List Claim) :
    review check_85cd4dd0c58e_17 e cs = .matchesText ↔ applies check_85cd4dd0c58e_17 e cs :=
  matches_iff check_85cd4dd0c58e_17 e cs
example : tests check_85cd4dd0c58e_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十二条（节选）　支持企业牵头承担科研项目，利用财政性资金设立的、产业应用目标明确的技术攻关类项目主要由企业牵头组织实施。
政策表述与事项
-/
def check_85cd4dd0c58e_22 : Rule := ⟨"", [.support], .none, "企业牵头承担科研项目，利用财政性资金设立的、产业应用目标明确的技术攻关类项目主要由企业牵头组织实施"⟩
theorem rule_85cd4dd0c58e_22 (e : Evidence) (cs : List Claim) :
    review check_85cd4dd0c58e_22 e cs = .matchesText ↔ applies check_85cd4dd0c58e_22 e cs :=
  matches_iff check_85cd4dd0c58e_22 e cs
example : tests check_85cd4dd0c58e_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十五条（节选）　鼓励保险机构开发符合科技型企业特点的科技保险产品和服务，建立科技保险理赔快速通道，为科技型企业在技术研发、创新产品应用、知识产权保护等方面提供保险保障。
政策表述与事项
-/
def check_85cd4dd0c58e_45 : Rule := ⟨"", [.encourage], .none, "保险机构开发符合科技型企业特点的科技保险产品和服务，建立科技保险理赔快速通道，为科技型企业在技术研发、创新产品应用、知识产权保护等方面提供保险保障"⟩
theorem rule_85cd4dd0c58e_45 (e : Evidence) (cs : List Claim) :
    review check_85cd4dd0c58e_45 e cs = .matchesText ↔ applies check_85cd4dd0c58e_45 e cs :=
  matches_iff check_85cd4dd0c58e_45 e cs
example : tests check_85cd4dd0c58e_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十八条（节选）　鼓励金融机构利用大数据、云计算、区块链、人工智能等技术创新科技金融产品，提升金融服务水平。
政策表述与事项
-/
def check_85cd4dd0c58e_48 : Rule := ⟨"", [.encourage], .none, "金融机构利用大数据、云计算、区块链、人工智能等技术创新科技金融产品，提升金融服务水平"⟩
theorem rule_85cd4dd0c58e_48 (e : Evidence) (cs : List Claim) :
    review check_85cd4dd0c58e_48 e cs = .matchesText ↔ applies check_85cd4dd0c58e_48 e cs :=
  matches_iff check_85cd4dd0c58e_48 e cs
example : tests check_85cd4dd0c58e_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十条（节选）　支持完善急需港澳药械医保赋码制度，优化赋码流程，提高赋码效率。
政策表述与事项
-/
def check_8311c39bb2bf_20 : Rule := ⟨"", [.support], .none, "完善急需港澳药械医保赋码制度，优化赋码流程，提高赋码效率"⟩
theorem rule_8311c39bb2bf_20 (e : Evidence) (cs : List Claim) :
    review check_8311c39bb2bf_20 e cs = .matchesText ↔ applies check_8311c39bb2bf_20 e cs :=
  matches_iff check_8311c39bb2bf_20 e cs
example : tests check_8311c39bb2bf_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十二条（节选）　鼓励保险机构开发覆盖急需港澳药械的保险品种，优化保险赔付程序，保障患者合法权益。
政策表述与事项
-/
def check_8311c39bb2bf_22 : Rule := ⟨"", [.encourage], .none, "保险机构开发覆盖急需港澳药械的保险品种，优化保险赔付程序，保障患者合法权益"⟩
theorem rule_8311c39bb2bf_22 (e : Evidence) (cs : List Claim) :
    review check_8311c39bb2bf_22 e cs = .matchesText ↔ applies check_8311c39bb2bf_22 e cs :=
  matches_iff check_8311c39bb2bf_22 e cs
example : tests check_8311c39bb2bf_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十条（节选）　支持餐饮企业运用互联网、大数据等信息技术，开展服务创新、管理创新和商业模式创新，发展粤菜餐饮新兴业态。
政策表述与事项
-/
def check_d237fbc480b7_10 : Rule := ⟨"", [.support], .none, "餐饮企业运用互联网、大数据等信息技术，开展服务创新、管理创新和商业模式创新，发展粤菜餐饮新兴业态"⟩
theorem rule_d237fbc480b7_10 (e : Evidence) (cs : List Claim) :
    review check_d237fbc480b7_10 e cs = .matchesText ↔ applies check_d237fbc480b7_10 e cs :=
  matches_iff check_d237fbc480b7_10 e cs
example : tests check_d237fbc480b7_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十七条（节选）　鼓励有条件的高等学校按照规定设立烹饪技术、营养膳食、食品科学、饮食文化等粤菜相关专业或者课程，培养具有科学研究能力的粤菜高层次专业人才。
政策表述与资格
-/
def check_d237fbc480b7_17 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校按照规定设立烹饪技术、营养膳食、食品科学、饮食文化等粤菜相关专业或者课程，培养具有科学研究能力的粤菜高层次专业人才"⟩
theorem rule_d237fbc480b7_17 (e : Evidence) (cs : List Claim) :
    review check_d237fbc480b7_17 e cs = .matchesText ↔ applies check_d237fbc480b7_17 e cs :=
  matches_iff check_d237fbc480b7_17 e cs
example : tests check_d237fbc480b7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第二十二条（节选）　鼓励企业利用对口帮扶地区资源优势，开发粤菜相关乡村振兴项目，对接市场用工需求开展定向就业帮扶培训，巩固拓展脱贫攻坚成果同乡村振兴有效衔接。
政策表述与事项
-/
def check_d237fbc480b7_22 : Rule := ⟨"", [.encourage], .none, "企业利用对口帮扶地区资源优势，开发粤菜相关乡村振兴项目，对接市场用工需求开展定向就业帮扶培训，巩固拓展脱贫攻坚成果同乡村振兴有效衔接"⟩
theorem rule_d237fbc480b7_22 (e : Evidence) (cs : List Claim) :
    review check_d237fbc480b7_22 e cs = .matchesText ↔ applies check_d237fbc480b7_22 e cs :=
  matches_iff check_d237fbc480b7_22 e cs
example : tests check_d237fbc480b7_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十六条（节选）　鼓励建设跨区域粮食应急保障中心，健全跨区域政府粮食储备动用协调机制，对接粮食主产区建立多元化粮源基地，畅通协同应急供应通道，提高跨区域粮食应急保障能力。
政策表述与事项
-/
def check_456221371312_36 : Rule := ⟨"", [.encourage], .none, "建设跨区域粮食应急保障中心，健全跨区域政府粮食储备动用协调机制，对接粮食主产区建立多元化粮源基地，畅通协同应急供应通道，提高跨区域粮食应急保障能力"⟩
theorem rule_456221371312_36 (e : Evidence) (cs : List Claim) :
    review check_456221371312_36 e cs = .matchesText ↔ applies check_456221371312_36 e cs :=
  matches_iff check_456221371312_36 e cs
example : tests check_456221371312_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十一条（节选）　鼓励职业学校针对粤港澳大湾区产业特点，建立跨校、跨境技能型人才培养机制，促进资源共享、优势互补，加强粤港澳大湾区职业教育合作。
政策表述与事项
-/
def check_dcad5e46f835_31 : Rule := ⟨"", [.encourage], .none, "职业学校针对粤港澳大湾区产业特点，建立跨校、跨境技能型人才培养机制，促进资源共享、优势互补，加强粤港澳大湾区职业教育合作"⟩
theorem rule_dcad5e46f835_31 (e : Evidence) (cs : List Claim) :
    review check_dcad5e46f835_31 e cs = .matchesText ↔ applies check_dcad5e46f835_31 e cs :=
  matches_iff check_dcad5e46f835_31 e cs
example : tests check_dcad5e46f835_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
