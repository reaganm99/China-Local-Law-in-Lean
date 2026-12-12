import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十二条（节选）　鼓励企业开展群众性的技术革新、技术改造和合理化建议活动，为职工发挥技术专长创造条件。
政策表述与事项
-/
def check_7dea78ae7455_12 : Rule := ⟨"", [.encourage], .none, "企业开展群众性的技术革新、技术改造和合理化建议活动，为职工发挥技术专长创造条件"⟩
theorem rule_7dea78ae7455_12 (e : Evidence) (cs : List Claim) :
    review check_7dea78ae7455_12 e cs = .matchesText ↔ applies check_7dea78ae7455_12 e cs :=
  matches_iff check_7dea78ae7455_12 e cs
example : tests check_7dea78ae7455_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十二条（节选）　鼓励企业利用原有工业用地进行技术改造，工业用地在符合规划、不改变用途的前提下，提高利用率和容积率的，不再增收土地价款。
政策表述与事项
-/
def check_7dea78ae7455_22 : Rule := ⟨"", [.encourage], .none, "企业利用原有工业用地进行技术改造，工业用地在符合规划、不改变用途的前提下，提高利用率和容积率的，不再增收土地价款"⟩
theorem rule_7dea78ae7455_22 (e : Evidence) (cs : List Claim) :
    review check_7dea78ae7455_22 e cs = .matchesText ↔ applies check_7dea78ae7455_22 e cs :=
  matches_iff check_7dea78ae7455_22 e cs
example : tests check_7dea78ae7455_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五条（节选）　鼓励各地区、各部门结合实际先行先试有利于优化营商环境的改革举措，在现行法治框架内，探索原创性、差异化的优化营商环境具体措施，对行之有效的改革措施在全省推广；
政策表述与事项
-/
def check_db1269d466ad_5 : Rule := ⟨"", [.encourage], .none, "各地区、各部门结合实际先行先试有利于优化营商环境的改革举措，在现行法治框架内，探索原创性、差异化的优化营商环境具体措施，对行之有效的改革措施在全省推广"⟩
theorem rule_db1269d466ad_5 (e : Evidence) (cs : List Claim) :
    review check_db1269d466ad_5 e cs = .matchesText ↔ applies check_db1269d466ad_5 e cs :=
  matches_iff check_db1269d466ad_5 e cs
example : tests check_db1269d466ad_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十二条（节选）　鼓励和引导社会资本参与创新创业投资。
政策表述与事项
-/
def check_db1269d466ad_22 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与创新创业投资"⟩
theorem rule_db1269d466ad_22 (e : Evidence) (cs : List Claim) :
    review check_db1269d466ad_22 e cs = .matchesText ↔ applies check_db1269d466ad_22 e cs :=
  matches_iff check_db1269d466ad_22 e cs
example : tests check_db1269d466ad_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十条（节选）　引导口岸经营服务单位制定并公开水运、空运、铁运货物场内转运、吊箱移位、掏箱和提箱等生产作业时限标准，方便企业合理安排提箱和运输计划。
政策表述与事项
-/
def check_db1269d466ad_50 : Rule := ⟨"", [.guide], .none, "口岸经营服务单位制定并公开水运、空运、铁运货物场内转运、吊箱移位、掏箱和提箱等生产作业时限标准，方便企业合理安排提箱和运输计划"⟩
theorem rule_db1269d466ad_50 (e : Evidence) (cs : List Claim) :
    review check_db1269d466ad_50 e cs = .matchesText ↔ applies check_db1269d466ad_50 e cs :=
  matches_iff check_db1269d466ad_50 e cs
example : tests check_db1269d466ad_50 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十三条（节选）　鼓励公共法律服务机构为民营企业、中小微企业提供公共法律服务，帮助排查经营管理的法律风险，提供风险防范举措和法律建议。
政策表述与事项
-/
def check_db1269d466ad_73 : Rule := ⟨"", [.encourage], .none, "公共法律服务机构为民营企业、中小微企业提供公共法律服务，帮助排查经营管理的法律风险，提供风险防范举措和法律建议"⟩
theorem rule_db1269d466ad_73 (e : Evidence) (cs : List Claim) :
    review check_db1269d466ad_73 e cs = .matchesText ↔ applies check_db1269d466ad_73 e cs :=
  matches_iff check_db1269d466ad_73 e cs
example : tests check_db1269d466ad_73 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十一条（节选）　鼓励传统工艺美术生产经营者通过专利申请、商标注册、作品登记等，依法维护、转化和推广应用知识产权。
政策表述与事项
-/
def check_3a6dba065945_11 : Rule := ⟨"", [.encourage], .none, "传统工艺美术生产经营者通过专利申请、商标注册、作品登记等，依法维护、转化和推广应用知识产权"⟩
theorem rule_3a6dba065945_11 (e : Evidence) (cs : List Claim) :
    review check_3a6dba065945_11 e cs = .matchesText ↔ applies check_3a6dba065945_11 e cs :=
  matches_iff check_3a6dba065945_11 e cs
example : tests check_3a6dba065945_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十三条（节选）　鼓励和支持研发、检测、鉴定、评估、经纪等专业机构发展，提供专业化社会服务。
政策表述与事项
-/
def check_3a6dba065945_13 : Rule := ⟨"", [.encourage, .support], .none, "研发、检测、鉴定、评估、经纪等专业机构发展，提供专业化社会服务"⟩
theorem rule_3a6dba065945_13 (e : Evidence) (cs : List Claim) :
    review check_3a6dba065945_13 e cs = .matchesText ↔ applies check_3a6dba065945_13 e cs :=
  matches_iff check_3a6dba065945_13 e cs
example : tests check_3a6dba065945_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十五条（节选）　鼓励跨国公司地区总部和功能性机构集聚业务、拓展功能、提升能级，深度参与全球产业分工和合作。
政策表述与事项
-/
def check_1c670f310d5c_15 : Rule := ⟨"", [.encourage], .none, "跨国公司地区总部和功能性机构集聚业务、拓展功能、提升能级，深度参与全球产业分工和合作"⟩
theorem rule_1c670f310d5c_15 (e : Evidence) (cs : List Claim) :
    review check_1c670f310d5c_15 e cs = .matchesText ↔ applies check_1c670f310d5c_15 e cs :=
  matches_iff check_1c670f310d5c_15 e cs
example : tests check_1c670f310d5c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十六条（节选）　鼓励和支持仲裁机构探索制度创新，依照法律、法规并借鉴国际商事仲裁惯例，制定与外商投资相适应的仲裁规则。
政策表述与事项
-/
def check_1c670f310d5c_26 : Rule := ⟨"", [.encourage, .support], .none, "仲裁机构探索制度创新，依照法律、法规并借鉴国际商事仲裁惯例，制定与外商投资相适应的仲裁规则"⟩
theorem rule_1c670f310d5c_26 (e : Evidence) (cs : List Claim) :
    review check_1c670f310d5c_26 e cs = .matchesText ↔ applies check_1c670f310d5c_26 e cs :=
  matches_iff check_1c670f310d5c_26 e cs
example : tests check_1c670f310d5c_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第六条（节选）　鼓励研究开发机构、高等学校聚焦现代化产业体系建设，加大技术研发和转移转化力度，增加高质量科技供给；
政策表述与事项
-/
def check_dffa907e08c8_6 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等学校聚焦现代化产业体系建设，加大技术研发和转移转化力度，增加高质量科技供给"⟩
theorem rule_dffa907e08c8_6 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_6 e cs = .matchesText ↔ applies check_dffa907e08c8_6 e cs :=
  matches_iff check_dffa907e08c8_6 e cs
example : tests check_dffa907e08c8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十六条（节选）　鼓励和支持行业协会、学会推动企业与研究开发机构、高等学校以及其他组织开展产学研合作，实施科技成果对接。
政策表述与事项
-/
def check_dffa907e08c8_26 : Rule := ⟨"", [.encourage, .support], .none, "行业协会、学会推动企业与研究开发机构、高等学校以及其他组织开展产学研合作，实施科技成果对接"⟩
theorem rule_dffa907e08c8_26 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_26 e cs = .matchesText ↔ applies check_dffa907e08c8_26 e cs :=
  matches_iff check_dffa907e08c8_26 e cs
example : tests check_dffa907e08c8_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十三条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式，激励研究开发机构、高等学校和本单位科技人员开展科技成果转化。
政策表述与事项
-/
def check_dffa907e08c8_33 : Rule := ⟨"", [.encourage], .none, "企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式，激励研究开发机构、高等学校和本单位科技人员开展科技成果转化"⟩
theorem rule_dffa907e08c8_33 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_33 e cs = .matchesText ↔ applies check_dffa907e08c8_33 e cs :=
  matches_iff check_dffa907e08c8_33 e cs
example : tests check_dffa907e08c8_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十九条（节选）　支持大学科技园建立科技成果转化以及产业化平台，发挥科技成果转化功能，促进高等学校创新资源开放共享，集聚人才、技术、资本、信息、数据等创新要素，实现科技成果供需对接。
政策表述与事项
-/
def check_dffa907e08c8_39 : Rule := ⟨"", [.support], .none, "大学科技园建立科技成果转化以及产业化平台，发挥科技成果转化功能，促进高等学校创新资源开放共享，集聚人才、技术、资本、信息、数据等创新要素，实现科技成果供需对接"⟩
theorem rule_dffa907e08c8_39 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_39 e cs = .matchesText ↔ applies check_dffa907e08c8_39 e cs :=
  matches_iff check_dffa907e08c8_39 e cs
example : tests check_dffa907e08c8_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十一条（节选）　支持开发区、研究开发机构、高等学校、企业和其他组织投资建设概念验证中心、中试验证平台、应用场景等，完善科技成果产出与转化服务体系，促进科技成果从样品到产品再到商品的转化。
政策表述与事项
-/
def check_dffa907e08c8_41 : Rule := ⟨"", [.support], .none, "开发区、研究开发机构、高等学校、企业和其他组织投资建设概念验证中心、中试验证平台、应用场景等，完善科技成果产出与转化服务体系，促进科技成果从样品到产品再到商品的转化"⟩
theorem rule_dffa907e08c8_41 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_41 e cs = .matchesText ↔ applies check_dffa907e08c8_41 e cs :=
  matches_iff check_dffa907e08c8_41 e cs
example : tests check_dffa907e08c8_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十九条（节选）　支持建立健全符合科技成果转化特点和发展规律的国有资本出资、考核、容错和退出的政策机制，对国资创业投资机构按照整个基金生命周期进行考核。
政策表述与事项
-/
def check_dffa907e08c8_49 : Rule := ⟨"", [.support], .none, "建立健全符合科技成果转化特点和发展规律的国有资本出资、考核、容错和退出的政策机制，对国资创业投资机构按照整个基金生命周期进行考核"⟩
theorem rule_dffa907e08c8_49 (e : Evidence) (cs : List Claim) :
    review check_dffa907e08c8_49 e cs = .matchesText ↔ applies check_dffa907e08c8_49 e cs :=
  matches_iff check_dffa907e08c8_49 e cs
example : tests check_dffa907e08c8_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第十条（节选）　鼓励银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理。
政策表述与事项
-/
def check_1339a8b75b42_10 : Rule := ⟨"", [.encourage], .none, "银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理"⟩
theorem rule_1339a8b75b42_10 (e : Evidence) (cs : List Claim) :
    review check_1339a8b75b42_10 e cs = .matchesText ↔ applies check_1339a8b75b42_10 e cs :=
  matches_iff check_1339a8b75b42_10 e cs
example : tests check_1339a8b75b42_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六条（节选）　支持示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范。
政策表述与事项
-/
def check_49cd1e9671ef_6 : Rule := ⟨"", [.support], .none, "示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范"⟩
theorem rule_49cd1e9671ef_6 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_6 e cs = .matchesText ↔ applies check_49cd1e9671ef_6 e cs :=
  matches_iff check_49cd1e9671ef_6 e cs
example : tests check_49cd1e9671ef_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第七条（节选）　鼓励企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制。
政策表述与事项
-/
def check_49cd1e9671ef_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制"⟩
theorem rule_49cd1e9671ef_7 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_7 e cs = .matchesText ↔ applies check_49cd1e9671ef_7 e cs :=
  matches_iff check_49cd1e9671ef_7 e cs
example : tests check_49cd1e9671ef_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十五条（节选）　支持示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用。
政策表述与事项
-/
def check_49cd1e9671ef_15 : Rule := ⟨"", [.support], .none, "示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用"⟩
theorem rule_49cd1e9671ef_15 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_15 e cs = .matchesText ↔ applies check_49cd1e9671ef_15 e cs :=
  matches_iff check_49cd1e9671ef_15 e cs
example : tests check_49cd1e9671ef_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十三条（节选）　支持示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展。
政策表述与事项
-/
def check_49cd1e9671ef_23 : Rule := ⟨"", [.support], .none, "示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展"⟩
theorem rule_49cd1e9671ef_23 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_23 e cs = .matchesText ↔ applies check_49cd1e9671ef_23 e cs :=
  matches_iff check_49cd1e9671ef_23 e cs
example : tests check_49cd1e9671ef_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十八条（节选）　支持示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复。
政策表述与事项
-/
def check_49cd1e9671ef_28 : Rule := ⟨"", [.support], .none, "示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复"⟩
theorem rule_49cd1e9671ef_28 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_28 e cs = .matchesText ↔ applies check_49cd1e9671ef_28 e cs :=
  matches_iff check_49cd1e9671ef_28 e cs
example : tests check_49cd1e9671ef_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十九条（节选）　支持在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平。
政策表述与事项
-/
def check_49cd1e9671ef_29 : Rule := ⟨"", [.support], .none, "在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平"⟩
theorem rule_49cd1e9671ef_29 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_29 e cs = .matchesText ↔ applies check_49cd1e9671ef_29 e cs :=
  matches_iff check_49cd1e9671ef_29 e cs
example : tests check_49cd1e9671ef_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十条（节选）　支持在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新。
政策表述与事项
-/
def check_49cd1e9671ef_30 : Rule := ⟨"", [.support], .none, "在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新"⟩
theorem rule_49cd1e9671ef_30 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_30 e cs = .matchesText ↔ applies check_49cd1e9671ef_30 e cs :=
  matches_iff check_49cd1e9671ef_30 e cs
example : tests check_49cd1e9671ef_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十一条（节选）　支持示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快长三角绿色认证先行区建设。
政策表述与事项
-/
def check_49cd1e9671ef_31 : Rule := ⟨"", [.support], .none, "示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快长三角绿色认证先行区建设"⟩
theorem rule_49cd1e9671ef_31 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_31 e cs = .matchesText ↔ applies check_49cd1e9671ef_31 e cs :=
  matches_iff check_49cd1e9671ef_31 e cs
example : tests check_49cd1e9671ef_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十二条（节选）　支持示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范；
政策表述与事项
-/
def check_49cd1e9671ef_32 : Rule := ⟨"", [.support], .none, "示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范"⟩
theorem rule_49cd1e9671ef_32 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_32 e cs = .matchesText ↔ applies check_49cd1e9671ef_32 e cs :=
  matches_iff check_49cd1e9671ef_32 e cs
example : tests check_49cd1e9671ef_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十四条（节选）　支持示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村。
政策表述与事项
-/
def check_49cd1e9671ef_34 : Rule := ⟨"", [.support], .none, "示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村"⟩
theorem rule_49cd1e9671ef_34 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_34 e cs = .matchesText ↔ applies check_49cd1e9671ef_34 e cs :=
  matches_iff check_49cd1e9671ef_34 e cs
example : tests check_49cd1e9671ef_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十五条（节选）　支持示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展。
政策表述与事项
-/
def check_49cd1e9671ef_35 : Rule := ⟨"", [.support], .none, "示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展"⟩
theorem rule_49cd1e9671ef_35 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_35 e cs = .matchesText ↔ applies check_49cd1e9671ef_35 e cs :=
  matches_iff check_49cd1e9671ef_35 e cs
example : tests check_49cd1e9671ef_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十七条（节选）　支持高等学校、科研机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合；
政策表述与事项
-/
def check_49cd1e9671ef_37 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合"⟩
theorem rule_49cd1e9671ef_37 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_37 e cs = .matchesText ↔ applies check_49cd1e9671ef_37 e cs :=
  matches_iff check_49cd1e9671ef_37 e cs
example : tests check_49cd1e9671ef_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十八条（节选）　支持示范区科技创新载体建设，加大知识创新型总部培育和基地建设；
政策表述与事项
-/
def check_49cd1e9671ef_38 : Rule := ⟨"", [.support], .none, "示范区科技创新载体建设，加大知识创新型总部培育和基地建设"⟩
theorem rule_49cd1e9671ef_38 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_38 e cs = .matchesText ↔ applies check_49cd1e9671ef_38 e cs :=
  matches_iff check_49cd1e9671ef_38 e cs
example : tests check_49cd1e9671ef_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十二条（节选）　支持在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审。
政策表述与事项
-/
def check_49cd1e9671ef_42 : Rule := ⟨"", [.support], .none, "在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审"⟩
theorem rule_49cd1e9671ef_42 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_42 e cs = .matchesText ↔ applies check_49cd1e9671ef_42 e cs :=
  matches_iff check_49cd1e9671ef_42 e cs
example : tests check_49cd1e9671ef_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十三条（节选）　支持示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新。
政策表述与事项
-/
def check_49cd1e9671ef_43 : Rule := ⟨"", [.support], .none, "示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新"⟩
theorem rule_49cd1e9671ef_43 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_43 e cs = .matchesText ↔ applies check_49cd1e9671ef_43 e cs :=
  matches_iff check_49cd1e9671ef_43 e cs
example : tests check_49cd1e9671ef_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十四条（节选）　支持示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖—黄浦江、嘉兴—吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地。
政策表述与事项
-/
def check_49cd1e9671ef_44 : Rule := ⟨"", [.support], .none, "示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖—黄浦江、嘉兴—吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地"⟩
theorem rule_49cd1e9671ef_44 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_44 e cs = .matchesText ↔ applies check_49cd1e9671ef_44 e cs :=
  matches_iff check_49cd1e9671ef_44 e cs
example : tests check_49cd1e9671ef_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十五条（节选）　鼓励、支持单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化。
政策表述与事项
-/
def check_49cd1e9671ef_45 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化"⟩
theorem rule_49cd1e9671ef_45 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_45 e cs = .matchesText ↔ applies check_49cd1e9671ef_45 e cs :=
  matches_iff check_49cd1e9671ef_45 e cs
example : tests check_49cd1e9671ef_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十六条（节选）　支持在示范区开展江南水乡文化相关文艺作品创作和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌。
政策表述与事项
-/
def check_49cd1e9671ef_46 : Rule := ⟨"", [.support], .none, "在示范区开展江南水乡文化相关文艺作品创作和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌"⟩
theorem rule_49cd1e9671ef_46 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_46 e cs = .matchesText ↔ applies check_49cd1e9671ef_46 e cs :=
  matches_iff check_49cd1e9671ef_46 e cs
example : tests check_49cd1e9671ef_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十七条（节选）　支持示范区拓展民间民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区。
政策表述与事项
-/
def check_49cd1e9671ef_47 : Rule := ⟨"", [.support], .none, "示范区拓展民间民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区"⟩
theorem rule_49cd1e9671ef_47 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_47 e cs = .matchesText ↔ applies check_49cd1e9671ef_47 e cs :=
  matches_iff check_49cd1e9671ef_47 e cs
example : tests check_49cd1e9671ef_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十八条（节选）　支持示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率。
政策表述与事项
-/
def check_49cd1e9671ef_48 : Rule := ⟨"", [.support], .none, "示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率"⟩
theorem rule_49cd1e9671ef_48 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_48 e cs = .matchesText ↔ applies check_49cd1e9671ef_48 e cs :=
  matches_iff check_49cd1e9671ef_48 e cs
example : tests check_49cd1e9671ef_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十九条（节选）　支持示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库。
政策表述与事项
-/
def check_49cd1e9671ef_49 : Rule := ⟨"", [.support], .none, "示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库"⟩
theorem rule_49cd1e9671ef_49 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_49 e cs = .matchesText ↔ applies check_49cd1e9671ef_49 e cs :=
  matches_iff check_49cd1e9671ef_49 e cs
example : tests check_49cd1e9671ef_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十条（节选）　支持在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办政务服务事项统一，推行医保电子凭证一码通。
政策表述与事项
-/
def check_49cd1e9671ef_50 : Rule := ⟨"", [.support], .none, "在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办政务服务事项统一，推行医保电子凭证一码通"⟩
theorem rule_49cd1e9671ef_50 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_50 e cs = .matchesText ↔ applies check_49cd1e9671ef_50 e cs :=
  matches_iff check_49cd1e9671ef_50 e cs
example : tests check_49cd1e9671ef_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十一条（节选）　支持在示范区加强养老服务合作，建设康养基地，推动实现养老服务补贴和长期护理保险异地结算，为异地养老提供便利。
政策表述与事项
-/
def check_49cd1e9671ef_51 : Rule := ⟨"", [.support], .none, "在示范区加强养老服务合作，建设康养基地，推动实现养老服务补贴和长期护理保险异地结算，为异地养老提供便利"⟩
theorem rule_49cd1e9671ef_51 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_51 e cs = .matchesText ↔ applies check_49cd1e9671ef_51 e cs :=
  matches_iff check_49cd1e9671ef_51 e cs
example : tests check_49cd1e9671ef_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十二条（节选）　支持在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现同城化服务。
政策表述与事项
-/
def check_49cd1e9671ef_52 : Rule := ⟨"", [.support], .none, "在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现同城化服务"⟩
theorem rule_49cd1e9671ef_52 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_52 e cs = .matchesText ↔ applies check_49cd1e9671ef_52 e cs :=
  matches_iff check_49cd1e9671ef_52 e cs
example : tests check_49cd1e9671ef_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十三条（节选）　支持在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享；
政策表述与事项
-/
def check_49cd1e9671ef_53 : Rule := ⟨"", [.support], .none, "在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享"⟩
theorem rule_49cd1e9671ef_53 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_53 e cs = .matchesText ↔ applies check_49cd1e9671ef_53 e cs :=
  matches_iff check_49cd1e9671ef_53 e cs
example : tests check_49cd1e9671ef_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十五条（节选）　支持示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制。
政策表述与事项
-/
def check_49cd1e9671ef_55 : Rule := ⟨"", [.support], .none, "示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制"⟩
theorem rule_49cd1e9671ef_55 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_55 e cs = .matchesText ↔ applies check_49cd1e9671ef_55 e cs :=
  matches_iff check_49cd1e9671ef_55 e cs
example : tests check_49cd1e9671ef_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十六条（节选）　支持示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用。
政策表述与事项
-/
def check_49cd1e9671ef_56 : Rule := ⟨"", [.support], .none, "示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用"⟩
theorem rule_49cd1e9671ef_56 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_56 e cs = .matchesText ↔ applies check_49cd1e9671ef_56 e cs :=
  matches_iff check_49cd1e9671ef_56 e cs
example : tests check_49cd1e9671ef_56 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十七条（节选）　支持本省行政机关与上海市、浙江省有关行政机关在示范区加强行政执法协同，建立跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作。
政策表述与事项
-/
def check_49cd1e9671ef_57 : Rule := ⟨"", [.support], .none, "本省行政机关与上海市、浙江省有关行政机关在示范区加强行政执法协同，建立跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作"⟩
theorem rule_49cd1e9671ef_57 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_57 e cs = .matchesText ↔ applies check_49cd1e9671ef_57 e cs :=
  matches_iff check_49cd1e9671ef_57 e cs
example : tests check_49cd1e9671ef_57 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十二条（节选）　支持在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、信息共享、审判交流等方面加强协作。
政策表述与事项
-/
def check_49cd1e9671ef_62 : Rule := ⟨"", [.support], .none, "在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、信息共享、审判交流等方面加强协作"⟩
theorem rule_49cd1e9671ef_62 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_62 e cs = .matchesText ↔ applies check_49cd1e9671ef_62 e cs :=
  matches_iff check_49cd1e9671ef_62 e cs
example : tests check_49cd1e9671ef_62 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十三条（节选）　支持在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求。
政策表述与事项
-/
def check_49cd1e9671ef_63 : Rule := ⟨"", [.support], .none, "在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求"⟩
theorem rule_49cd1e9671ef_63 (e : Evidence) (cs : List Claim) :
    review check_49cd1e9671ef_63 e cs = .matchesText ↔ applies check_49cd1e9671ef_63 e cs :=
  matches_iff check_49cd1e9671ef_63 e cs
example : tests check_49cd1e9671ef_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十条（节选）　引导和支持华侨投资者投资的企业开展对外投资和经济合作，利用国际资源，参与丝绸之路经济带和21世纪海上丝绸之路建设。
政策表述与事项
-/
def check_1787c6279cac_10 : Rule := ⟨"", [.guide, .support], .none, "华侨投资者投资的企业开展对外投资和经济合作，利用国际资源，参与丝绸之路经济带和21世纪海上丝绸之路建设"⟩
theorem rule_1787c6279cac_10 (e : Evidence) (cs : List Claim) :
    review check_1787c6279cac_10 e cs = .matchesText ↔ applies check_1787c6279cac_10 e cs :=
  matches_iff check_1787c6279cac_10 e cs
example : tests check_1787c6279cac_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十三条（节选）　鼓励华侨投资者在本省依法设立各种形式的研究开发机构，研究开发或者与其他单位共同研究开发具有自主知识产权的新技术、新产品、新工艺。
政策表述与事项
-/
def check_1787c6279cac_13 : Rule := ⟨"", [.encourage], .none, "华侨投资者在本省依法设立各种形式的研究开发机构，研究开发或者与其他单位共同研究开发具有自主知识产权的新技术、新产品、新工艺"⟩
theorem rule_1787c6279cac_13 (e : Evidence) (cs : List Claim) :
    review check_1787c6279cac_13 e cs = .matchesText ↔ applies check_1787c6279cac_13 e cs :=
  matches_iff check_1787c6279cac_13 e cs
example : tests check_1787c6279cac_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十三条（节选）　鼓励台湾地区的银行、证券、期货、保险等金融机构依法在本省投资，设立分支机构或者参股本省金融机构。
政策表述与事项
-/
def check_0ceedc21338d_13 : Rule := ⟨"", [.encourage], .none, "台湾地区的银行、证券、期货、保险等金融机构依法在本省投资，设立分支机构或者参股本省金融机构"⟩
theorem rule_0ceedc21338d_13 (e : Evidence) (cs : List Claim) :
    review check_0ceedc21338d_13 e cs = .matchesText ↔ applies check_0ceedc21338d_13 e cs :=
  matches_iff check_0ceedc21338d_13 e cs
example : tests check_0ceedc21338d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十四条（节选）　鼓励台湾同胞投资者在本省依法设立各种形式的研究开发机构，研究开发或者与本省其他研究开发机构、高等院校、企业等共同研究开发具有自主知识产权的新技术、新产品、新工艺。
政策表述与事项
-/
def check_0ceedc21338d_14 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资者在本省依法设立各种形式的研究开发机构，研究开发或者与本省其他研究开发机构、高等院校、企业等共同研究开发具有自主知识产权的新技术、新产品、新工艺"⟩
theorem rule_0ceedc21338d_14 (e : Evidence) (cs : List Claim) :
    review check_0ceedc21338d_14 e cs = .matchesText ↔ applies check_0ceedc21338d_14 e cs :=
  matches_iff check_0ceedc21338d_14 e cs
example : tests check_0ceedc21338d_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十二条（节选）　鼓励香港特别行政区、澳门特别行政区的银行、保险等金融机构依法在本省投资，设立金融机构和参股本省金融机构，并可与本地其他金融机构开展合作，依法创新金融产品和服务。
政策表述与事项
-/
def check_9387840c209b_12 : Rule := ⟨"", [.encourage], .none, "香港特别行政区、澳门特别行政区的银行、保险等金融机构依法在本省投资，设立金融机构和参股本省金融机构，并可与本地其他金融机构开展合作，依法创新金融产品和服务"⟩
theorem rule_9387840c209b_12 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_12 e cs = .matchesText ↔ applies check_9387840c209b_12 e cs :=
  matches_iff check_9387840c209b_12 e cs
example : tests check_9387840c209b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十三条（节选）　鼓励符合条件的港澳投资者依法在本省投资，发起设立或者参与发起设立创业投资公司，以及小额贷款公司、融资担保公司、融资租赁公司、商业保理公司等地方金融组织。
政策表述与资格
-/
def check_9387840c209b_13 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "港澳投资者依法在本省投资，发起设立或者参与发起设立创业投资公司，以及小额贷款公司、融资担保公司、融资租赁公司、商业保理公司等地方金融组织"⟩
theorem rule_9387840c209b_13 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_13 e cs = .matchesText ↔ applies check_9387840c209b_13 e cs :=
  matches_iff check_9387840c209b_13 e cs
example : tests check_9387840c209b_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十九条（节选）　鼓励港澳投资者参与健康江苏建设，按照国家有关规定在本省投资设立医疗、养老、残疾人福利等机构，提供医疗、照护等服务。
政策表述与事项
-/
def check_9387840c209b_19 : Rule := ⟨"", [.encourage], .none, "港澳投资者参与健康江苏建设，按照国家有关规定在本省投资设立医疗、养老、残疾人福利等机构，提供医疗、照护等服务"⟩
theorem rule_9387840c209b_19 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_19 e cs = .matchesText ↔ applies check_9387840c209b_19 e cs :=
  matches_iff check_9387840c209b_19 e cs
example : tests check_9387840c209b_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十条（节选）　鼓励港澳投资者按照国家有关规定在本省投资，进入会计服务市场。
政策表述与事项
-/
def check_9387840c209b_20 : Rule := ⟨"", [.encourage], .none, "港澳投资者按照国家有关规定在本省投资，进入会计服务市场"⟩
theorem rule_9387840c209b_20 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_20 e cs = .matchesText ↔ applies check_9387840c209b_20 e cs :=
  matches_iff check_9387840c209b_20 e cs
example : tests check_9387840c209b_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十四条（节选）　支持港澳投资企业绿色低碳发展，开展智能化改造和数字化转型。
政策表述与事项
-/
def check_9387840c209b_24 : Rule := ⟨"", [.support], .none, "港澳投资企业绿色低碳发展，开展智能化改造和数字化转型"⟩
theorem rule_9387840c209b_24 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_24 e cs = .matchesText ↔ applies check_9387840c209b_24 e cs :=
  matches_iff check_9387840c209b_24 e cs
example : tests check_9387840c209b_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十三条（节选）　鼓励港澳投资企业加强与区域全面经济伙伴关系协定成员国交流合作，共同开展国际标准研制。
政策表述与事项
-/
def check_9387840c209b_33 : Rule := ⟨"", [.encourage], .none, "港澳投资企业加强与区域全面经济伙伴关系协定成员国交流合作，共同开展国际标准研制"⟩
theorem rule_9387840c209b_33 (e : Evidence) (cs : List Claim) :
    review check_9387840c209b_33 e cs = .matchesText ↔ applies check_9387840c209b_33 e cs :=
  matches_iff check_9387840c209b_33 e cs
example : tests check_9387840c209b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十七条（节选）　支持宜兴陶瓷文化和旅游融合发展，规划建设兼具文化展示、休闲旅游、产品展销、创意设计功能的陶瓷文化体验综合体。
政策表述与事项
-/
def check_31fb58e69907_17 : Rule := ⟨"", [.support], .none, "宜兴陶瓷文化和旅游融合发展，规划建设兼具文化展示、休闲旅游、产品展销、创意设计功能的陶瓷文化体验综合体"⟩
theorem rule_31fb58e69907_17 (e : Evidence) (cs : List Claim) :
    review check_31fb58e69907_17 e cs = .matchesText ↔ applies check_31fb58e69907_17 e cs :=
  matches_iff check_31fb58e69907_17 e cs
example : tests check_31fb58e69907_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十四条（节选）　鼓励公民、法人和其他组织依托本地区特色文化资源与公共图书馆共建服务网点，方便文献信息查询、借阅等。
政策表述与事项
-/
def check_4e288de2f90d_14 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依托本地区特色文化资源与公共图书馆共建服务网点，方便文献信息查询、借阅等"⟩
theorem rule_4e288de2f90d_14 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_14 e cs = .matchesText ↔ applies check_4e288de2f90d_14 e cs :=
  matches_iff check_4e288de2f90d_14 e cs
example : tests check_4e288de2f90d_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十五条（节选）　鼓励有条件的地区在新型公共文化空间建设中，结合地域特点、文化特色、功能布局，开发图书借阅、数字阅读、文化交流、艺术体验以及其他便捷多元的公益性阅读功能。
政策表述与资格
-/
def check_4e288de2f90d_15 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区在新型公共文化空间建设中，结合地域特点、文化特色、功能布局，开发图书借阅、数字阅读、文化交流、艺术体验以及其他便捷多元的公益性阅读功能"⟩
theorem rule_4e288de2f90d_15 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_15 e cs = .matchesText ↔ applies check_4e288de2f90d_15 e cs :=
  matches_iff check_4e288de2f90d_15 e cs
example : tests check_4e288de2f90d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十九条（节选）　鼓励设区的市在市级公共图书馆成立古籍保护中心，做好本地区古籍保护工作。
政策表述与事项
-/
def check_4e288de2f90d_19 : Rule := ⟨"", [.encourage], .none, "设区的市在市级公共图书馆成立古籍保护中心，做好本地区古籍保护工作"⟩
theorem rule_4e288de2f90d_19 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_19 e cs = .matchesText ↔ applies check_4e288de2f90d_19 e cs :=
  matches_iff check_4e288de2f90d_19 e cs
example : tests check_4e288de2f90d_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织向公共图书馆捐赠正式出版物，以及其他有价值的家谱、日记、信札、书画作品等。
政策表述与事项
-/
def check_4e288de2f90d_22 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织向公共图书馆捐赠正式出版物，以及其他有价值的家谱、日记、信札、书画作品等"⟩
theorem rule_4e288de2f90d_22 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_22 e cs = .matchesText ↔ applies check_4e288de2f90d_22 e cs :=
  matches_iff check_4e288de2f90d_22 e cs
example : tests check_4e288de2f90d_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十条（节选）　鼓励有条件的公共图书馆在地方各级人民代表大会会议、中国人民政治协商会议各级地方委员会全体会议期间，为代表、委员提供信息服务。
政策表述与资格
-/
def check_4e288de2f90d_30 : Rule := ⟨"", [.encourage], .qualification "有条件的", "公共图书馆在地方各级人民代表大会会议、中国人民政治协商会议各级地方委员会全体会议期间，为代表、委员提供信息服务"⟩
theorem rule_4e288de2f90d_30 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_30 e cs = .matchesText ↔ applies check_4e288de2f90d_30 e cs :=
  matches_iff check_4e288de2f90d_30 e cs
example : tests check_4e288de2f90d_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十二条（节选）　鼓励公共图书馆联合博物馆、档案馆、学校、科研机构等整合古籍资源，挖掘文化内涵，通过数字资源共建共享、巡回展览、公益性讲座、文献整理出版、文创产品开发、互动体验活动等方式，推进古籍活化利用。
政策表述与事项
-/
def check_4e288de2f90d_32 : Rule := ⟨"", [.encourage], .none, "公共图书馆联合博物馆、档案馆、学校、科研机构等整合古籍资源，挖掘文化内涵，通过数字资源共建共享、巡回展览、公益性讲座、文献整理出版、文创产品开发、互动体验活动等方式，推进古籍活化利用"⟩
theorem rule_4e288de2f90d_32 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_32 e cs = .matchesText ↔ applies check_4e288de2f90d_32 e cs :=
  matches_iff check_4e288de2f90d_32 e cs
example : tests check_4e288de2f90d_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十六条（节选）　鼓励公共图书馆之间以及公共图书馆与学校图书馆、科研机构图书馆等加强交流合作，通过馆际互借、文献传递、数据库开放等方式实现文献信息共享，开展联合服务。
政策表述与事项
-/
def check_4e288de2f90d_36 : Rule := ⟨"", [.encourage], .none, "公共图书馆之间以及公共图书馆与学校图书馆、科研机构图书馆等加强交流合作，通过馆际互借、文献传递、数据库开放等方式实现文献信息共享，开展联合服务"⟩
theorem rule_4e288de2f90d_36 (e : Evidence) (cs : List Claim) :
    review check_4e288de2f90d_36 e cs = .matchesText ↔ applies check_4e288de2f90d_36 e cs :=
  matches_iff check_4e288de2f90d_36 e cs
example : tests check_4e288de2f90d_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十四条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建公共文化设施，通过主办、承办、联办、冠名等方式参与公共文化服务活动。
政策表述与事项
-/
def check_17f09cc88a5e_34 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织兴建、捐建公共文化设施，通过主办、承办、联办、冠名等方式参与公共文化服务活动"⟩
theorem rule_17f09cc88a5e_34 (e : Evidence) (cs : List Claim) :
    review check_17f09cc88a5e_34 e cs = .matchesText ↔ applies check_17f09cc88a5e_34 e cs :=
  matches_iff check_17f09cc88a5e_34 e cs
example : tests check_17f09cc88a5e_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十七条（节选）　鼓励和支持公共文化机构、高等院校、科研机构、高科技企业合作开展研究，促进现代科技成果在公共文化服务领域的运用，提高公共文化服务现代化水平。
政策表述与事项
-/
def check_17f09cc88a5e_37 : Rule := ⟨"", [.encourage, .support], .none, "公共文化机构、高等院校、科研机构、高科技企业合作开展研究，促进现代科技成果在公共文化服务领域的运用，提高公共文化服务现代化水平"⟩
theorem rule_17f09cc88a5e_37 (e : Evidence) (cs : List Claim) :
    review check_17f09cc88a5e_37 e cs = .matchesText ↔ applies check_17f09cc88a5e_37 e cs :=
  matches_iff check_17f09cc88a5e_37 e cs
example : tests check_17f09cc88a5e_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十九条（节选）　鼓励和引导社会各界开展与本行业有关的文化活动，推动社区文化、校园文化、企业文化、乡土文化和家庭文化等发展，形成全社会参与和协同推进公共文化服务机制。
政策表述与事项
-/
def check_17f09cc88a5e_39 : Rule := ⟨"", [.encourage, .guide], .none, "社会各界开展与本行业有关的文化活动，推动社区文化、校园文化、企业文化、乡土文化和家庭文化等发展，形成全社会参与和协同推进公共文化服务机制"⟩
theorem rule_17f09cc88a5e_39 (e : Evidence) (cs : List Claim) :
    review check_17f09cc88a5e_39 e cs = .matchesText ↔ applies check_17f09cc88a5e_39 e cs :=
  matches_iff check_17f09cc88a5e_39 e cs
example : tests check_17f09cc88a5e_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三十三条（节选）　鼓励和支持社会力量通过捐助设施设备、资助项目、赞助活动，提供智力成果、产品或者服务等方式参与公共法律服务。
政策表述与事项
-/
def check_0c30386814eb_33 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过捐助设施设备、资助项目、赞助活动，提供智力成果、产品或者服务等方式参与公共法律服务"⟩
theorem rule_0c30386814eb_33 (e : Evidence) (cs : List Claim) :
    review check_0c30386814eb_33 e cs = .matchesText ↔ applies check_0c30386814eb_33 e cs :=
  matches_iff check_0c30386814eb_33 e cs
example : tests check_0c30386814eb_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十四条（节选）　鼓励对相邻住宅区的配套养老服务设施进行资源整合、统筹利用，统一管理运营。
政策表述与事项
-/
def check_56e31841522b_24 : Rule := ⟨"", [.encourage], .none, "对相邻住宅区的配套养老服务设施进行资源整合、统筹利用，统一管理运营"⟩
theorem rule_56e31841522b_24 (e : Evidence) (cs : List Claim) :
    review check_56e31841522b_24 e cs = .matchesText ↔ applies check_56e31841522b_24 e cs :=
  matches_iff check_56e31841522b_24 e cs
example : tests check_56e31841522b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十五条（节选）　鼓励邻里互助养老，提倡邻里间关心帮助有困难的老年人。
政策表述与事项
-/
def check_56e31841522b_35 : Rule := ⟨"", [.encourage], .none, "邻里互助养老，提倡邻里间关心帮助有困难的老年人"⟩
theorem rule_56e31841522b_35 (e : Evidence) (cs : List Claim) :
    review check_56e31841522b_35 e cs = .matchesText ↔ applies check_56e31841522b_35 e cs :=
  matches_iff check_56e31841522b_35 e cs
example : tests check_56e31841522b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十二条（节选）　鼓励、支持高等学校、中等职业学校、技工院校和培训机构设置养老服务相关专业或者培训项目，在养老服务组织设立实习实训基地，培养养老服务相关专业人才。
政策表述与事项
-/
def check_56e31841522b_62 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、中等职业学校、技工院校和培训机构设置养老服务相关专业或者培训项目，在养老服务组织设立实习实训基地，培养养老服务相关专业人才"⟩
theorem rule_56e31841522b_62 (e : Evidence) (cs : List Claim) :
    review check_56e31841522b_62 e cs = .matchesText ↔ applies check_56e31841522b_62 e cs :=
  matches_iff check_56e31841522b_62 e cs
example : tests check_56e31841522b_62 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十五条（节选）　支持区域性农业综合服务中心、基层国家农业技术推广机构配置农产品质量安全检测设备，依据农产品质量安全标准开展快速检测服务。
政策表述与事项
-/
def check_712c51b3bf79_35 : Rule := ⟨"", [.support], .none, "区域性农业综合服务中心、基层国家农业技术推广机构配置农产品质量安全检测设备，依据农产品质量安全标准开展快速检测服务"⟩
theorem rule_712c51b3bf79_35 (e : Evidence) (cs : List Claim) :
    review check_712c51b3bf79_35 e cs = .matchesText ↔ applies check_712c51b3bf79_35 e cs :=
  matches_iff check_712c51b3bf79_35 e cs
example : tests check_712c51b3bf79_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十一条（节选）　鼓励农产品集中交易市场与农产品种植养殖基地、屠宰厂（场）等生产经营者签订农产品质量安全协议，在协议中明确保障农产品质量安全的措施要求、违反法律法规规定的退场条款、不符合农产品质量安全标准的农产品处置措施等。
政策表述与事项
-/
def check_712c51b3bf79_41 : Rule := ⟨"", [.encourage], .none, "农产品集中交易市场与农产品种植养殖基地、屠宰厂（场）等生产经营者签订农产品质量安全协议，在协议中明确保障农产品质量安全的措施要求、违反法律法规规定的退场条款、不符合农产品质量安全标准的农产品处置措施等"⟩
theorem rule_712c51b3bf79_41 (e : Evidence) (cs : List Claim) :
    review check_712c51b3bf79_41 e cs = .matchesText ↔ applies check_712c51b3bf79_41 e cs :=
  matches_iff check_712c51b3bf79_41 e cs
example : tests check_712c51b3bf79_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十六条（节选）　鼓励依托城乡客运网络，推行货运班线、客运班车代运邮件等农村物流组织模式。
政策表述与事项
-/
def check_d1053381eeca_46 : Rule := ⟨"", [.encourage], .none, "依托城乡客运网络，推行货运班线、客运班车代运邮件等农村物流组织模式"⟩
theorem rule_d1053381eeca_46 (e : Evidence) (cs : List Claim) :
    review check_d1053381eeca_46 e cs = .matchesText ↔ applies check_d1053381eeca_46 e cs :=
  matches_iff check_d1053381eeca_46 e cs
example : tests check_d1053381eeca_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十七条（节选）　鼓励通过政府购买服务、管养分离等运行维护方式，确定运行维护主体。
政策表述与方式
-/
def check_f9e081984c0b_27 : Rule := ⟨"", [.encourage], .method "通过政府购买服务、管养分离等运行维护方式", "确定运行维护主体"⟩
theorem rule_f9e081984c0b_27 (e : Evidence) (cs : List Claim) :
    review check_f9e081984c0b_27 e cs = .matchesText ↔ applies check_f9e081984c0b_27 e cs :=
  matches_iff check_f9e081984c0b_27 e cs
example : tests check_f9e081984c0b_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十一条（节选）　鼓励有条件的农村集体经济组织通过购买服务等方式，委托专业水利服务队伍对农村水利工程设施进行日常运行维护。
政策表述与资格
-/
def check_f9e081984c0b_41 : Rule := ⟨"", [.encourage], .qualification "有条件的", "农村集体经济组织通过购买服务等方式，委托专业水利服务队伍对农村水利工程设施进行日常运行维护"⟩
theorem rule_f9e081984c0b_41 (e : Evidence) (cs : List Claim) :
    review check_f9e081984c0b_41 e cs = .matchesText ↔ applies check_f9e081984c0b_41 e cs :=
  matches_iff check_f9e081984c0b_41 e cs
example : tests check_f9e081984c0b_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十四条（节选）　鼓励和引导农村集体经济组织、农民用水合作组织、农业龙头企业、种植养殖专业大户、农村居民以及其他社会力量参与农村水利工程建设、经营和运行维护，保护农村水利工程设施，保护水生态环境。
政策表述与事项
-/
def check_f9e081984c0b_44 : Rule := ⟨"", [.encourage, .guide], .none, "农村集体经济组织、农民用水合作组织、农业龙头企业、种植养殖专业大户、农村居民以及其他社会力量参与农村水利工程建设、经营和运行维护，保护农村水利工程设施，保护水生态环境"⟩
theorem rule_f9e081984c0b_44 (e : Evidence) (cs : List Claim) :
    review check_f9e081984c0b_44 e cs = .matchesText ↔ applies check_f9e081984c0b_44 e cs :=
  matches_iff check_f9e081984c0b_44 e cs
example : tests check_f9e081984c0b_44 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十八条（节选）　鼓励村（社区）股份经济合作社拓展生产、加工、销售、投资、信息、科技等功能，提高综合服务能力。
政策表述与事项
-/
def check_59d375b99fa9_48 : Rule := ⟨"", [.encourage], .none, "村（社区）股份经济合作社拓展生产、加工、销售、投资、信息、科技等功能，提高综合服务能力"⟩
theorem rule_59d375b99fa9_48 (e : Evidence) (cs : List Claim) :
    review check_59d375b99fa9_48 e cs = .matchesText ↔ applies check_59d375b99fa9_48 e cs :=
  matches_iff check_59d375b99fa9_48 e cs
example : tests check_59d375b99fa9_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十三条（节选）　鼓励和支持农民以土地经营权出资等方式，设立农民专业合作社，开展农业适度规模经营。
政策表述与事项
-/
def check_fdf7ffda665f_13 : Rule := ⟨"", [.encourage, .support], .none, "农民以土地经营权出资等方式，设立农民专业合作社，开展农业适度规模经营"⟩
theorem rule_fdf7ffda665f_13 (e : Evidence) (cs : List Claim) :
    review check_fdf7ffda665f_13 e cs = .matchesText ↔ applies check_fdf7ffda665f_13 e cs :=
  matches_iff check_fdf7ffda665f_13 e cs
example : tests check_fdf7ffda665f_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第二十三条（节选）　支持村集体经济组织为主领办农民专业合作社，开展多种形式的综合性服务，发展特色优势产业，为全体成员提供农业生产经营的各环节社会化服务。
政策表述与事项
-/
def check_fdf7ffda665f_23 : Rule := ⟨"", [.support], .none, "村集体经济组织为主领办农民专业合作社，开展多种形式的综合性服务，发展特色优势产业，为全体成员提供农业生产经营的各环节社会化服务"⟩
theorem rule_fdf7ffda665f_23 (e : Evidence) (cs : List Claim) :
    review check_fdf7ffda665f_23 e cs = .matchesText ↔ applies check_fdf7ffda665f_23 e cs :=
  matches_iff check_fdf7ffda665f_23 e cs
example : tests check_fdf7ffda665f_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第二十九条（节选）　支持农民专业合作社申报绿色食品、有机农产品认证，申请专利、注册商标和地理标志产品保护，创建具有地方特色的农产品品牌。
政策表述与事项
-/
def check_fdf7ffda665f_29 : Rule := ⟨"", [.support], .none, "农民专业合作社申报绿色食品、有机农产品认证，申请专利、注册商标和地理标志产品保护，创建具有地方特色的农产品品牌"⟩
theorem rule_fdf7ffda665f_29 (e : Evidence) (cs : List Claim) :
    review check_fdf7ffda665f_29 e cs = .matchesText ↔ applies check_fdf7ffda665f_29 e cs :=
  matches_iff check_fdf7ffda665f_29 e cs
example : tests check_fdf7ffda665f_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十六条（节选）　支持农民专业合作社为其他农业经营主体和小农户提供农资供应、配方施肥、农机作业、统防统治、收储加工等农业社会化服务，推动农业适度规模经营。
政策表述与事项
-/
def check_fdf7ffda665f_36 : Rule := ⟨"", [.support], .none, "农民专业合作社为其他农业经营主体和小农户提供农资供应、配方施肥、农机作业、统防统治、收储加工等农业社会化服务，推动农业适度规模经营"⟩
theorem rule_fdf7ffda665f_36 (e : Evidence) (cs : List Claim) :
    review check_fdf7ffda665f_36 e cs = .matchesText ↔ applies check_fdf7ffda665f_36 e cs :=
  matches_iff check_fdf7ffda665f_36 e cs
example : tests check_fdf7ffda665f_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十七条（节选）　鼓励和支持基层法律服务机构为农民专业合作社提供法律服务，帮助其依法经营，维护农民专业合作社及其成员的合法权益。
政策表述与事项
-/
def check_fdf7ffda665f_37 : Rule := ⟨"", [.encourage, .support], .none, "基层法律服务机构为农民专业合作社提供法律服务，帮助其依法经营，维护农民专业合作社及其成员的合法权益"⟩
theorem rule_fdf7ffda665f_37 (e : Evidence) (cs : List Claim) :
    review check_fdf7ffda665f_37 e cs = .matchesText ↔ applies check_fdf7ffda665f_37 e cs :=
  matches_iff check_fdf7ffda665f_37 e cs
example : tests check_fdf7ffda665f_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十一条（节选）　鼓励向公安机关等报告家庭暴力行为。
政策表述与事项
-/
def check_dd8c7fba045f_21 : Rule := ⟨"", [.encourage], .none, "向公安机关等报告家庭暴力行为"⟩
theorem rule_dd8c7fba045f_21 (e : Evidence) (cs : List Claim) :
    review check_dd8c7fba045f_21 e cs = .matchesText ↔ applies check_dd8c7fba045f_21 e cs :=
  matches_iff check_dd8c7fba045f_21 e cs
example : tests check_dd8c7fba045f_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十七条（节选）　鼓励高新技术产品出口，不断提高高新技术产品出口额占出口总额的比例。
政策表述与事项
-/
def check_84326c0042c0_27 : Rule := ⟨"", [.encourage], .none, "高新技术产品出口，不断提高高新技术产品出口额占出口总额的比例"⟩
theorem rule_84326c0042c0_27 (e : Evidence) (cs : List Claim) :
    review check_84326c0042c0_27 e cs = .matchesText ↔ applies check_84326c0042c0_27 e cs :=
  matches_iff check_84326c0042c0_27 e cs
example : tests check_84326c0042c0_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十五条（节选）　支持哲学社会科学机构和研究人员围绕马克思主义基本理论、马克思主义中国化最新成果，组织开展重大理论问题研究、重大现实问题研究、重大实践经验总结；
政策表述与事项
-/
def check_2d0a2d9c3018_15 : Rule := ⟨"", [.support], .none, "哲学社会科学机构和研究人员围绕马克思主义基本理论、马克思主义中国化最新成果，组织开展重大理论问题研究、重大现实问题研究、重大实践经验总结"⟩
theorem rule_2d0a2d9c3018_15 (e : Evidence) (cs : List Claim) :
    review check_2d0a2d9c3018_15 e cs = .matchesText ↔ applies check_2d0a2d9c3018_15 e cs :=
  matches_iff check_2d0a2d9c3018_15 e cs
example : tests check_2d0a2d9c3018_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十七条（节选）　支持哲学社会科学机构和研究人员围绕传承弘扬革命文化、发展社会主义先进文化，研究阐发重要党史事件、党史人物的精神内涵和时代价值，研究阐发以爱国主义为核心的民族精神和以改革创新为核心的时代精神，充分挖掘改革开放和社会主义现代化建设新时期、中国特色社会主义新时代的江苏特色精神文化资源。
政策表述与事项
-/
def check_2d0a2d9c3018_17 : Rule := ⟨"", [.support], .none, "哲学社会科学机构和研究人员围绕传承弘扬革命文化、发展社会主义先进文化，研究阐发重要党史事件、党史人物的精神内涵和时代价值，研究阐发以爱国主义为核心的民族精神和以改革创新为核心的时代精神，充分挖掘改革开放和社会主义现代化建设新时期、中国特色社会主义新时代的江苏特色精神文化资源"⟩
theorem rule_2d0a2d9c3018_17 (e : Evidence) (cs : List Claim) :
    review check_2d0a2d9c3018_17 e cs = .matchesText ↔ applies check_2d0a2d9c3018_17 e cs :=
  matches_iff check_2d0a2d9c3018_17 e cs
example : tests check_2d0a2d9c3018_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第二十二条（节选）　鼓励发展哲学社会科学应用研究，以应用研究带动基础研究，以基础研究支撑应用研究，促进基础研究与应用研究、成果转化融通发展。
政策表述与事项
-/
def check_2d0a2d9c3018_22 : Rule := ⟨"", [.encourage], .none, "发展哲学社会科学应用研究，以应用研究带动基础研究，以基础研究支撑应用研究，促进基础研究与应用研究、成果转化融通发展"⟩
theorem rule_2d0a2d9c3018_22 (e : Evidence) (cs : List Claim) :
    review check_2d0a2d9c3018_22 e cs = .matchesText ↔ applies check_2d0a2d9c3018_22 e cs :=
  matches_iff check_2d0a2d9c3018_22 e cs
example : tests check_2d0a2d9c3018_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第二十三条（节选）　支持哲学社会科学机构、各类智库和研究人员聚焦现代化建设的战略需求和重大问题，加强前瞻性、针对性、储备性政策研究，形成应用研究成果，为科学民主依法决策提供服务。
政策表述与事项
-/
def check_2d0a2d9c3018_23 : Rule := ⟨"", [.support], .none, "哲学社会科学机构、各类智库和研究人员聚焦现代化建设的战略需求和重大问题，加强前瞻性、针对性、储备性政策研究，形成应用研究成果，为科学民主依法决策提供服务"⟩
theorem rule_2d0a2d9c3018_23 (e : Evidence) (cs : List Claim) :
    review check_2d0a2d9c3018_23 e cs = .matchesText ↔ applies check_2d0a2d9c3018_23 e cs :=
  matches_iff check_2d0a2d9c3018_23 e cs
example : tests check_2d0a2d9c3018_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十七条（节选）　鼓励组织和个人依法捐赠财产、设立基金，资助哲学社会科学事业。
政策表述与事项
-/
def check_2d0a2d9c3018_37 : Rule := ⟨"", [.encourage], .none, "组织和个人依法捐赠财产、设立基金，资助哲学社会科学事业"⟩
theorem rule_2d0a2d9c3018_37 (e : Evidence) (cs : List Claim) :
    review check_2d0a2d9c3018_37 e cs = .matchesText ↔ applies check_2d0a2d9c3018_37 e cs :=
  matches_iff check_2d0a2d9c3018_37 e cs
example : tests check_2d0a2d9c3018_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十六条（节选）　鼓励社会资本在养殖场户集中区域开展畜禽粪污的统一收集、集中处理，采取粪肥还田、制取沼气、制造有机肥等方法进行综合利用。
政策表述与事项
-/
def check_b3896a6eb331_56 : Rule := ⟨"", [.encourage], .none, "社会资本在养殖场户集中区域开展畜禽粪污的统一收集、集中处理，采取粪肥还田、制取沼气、制造有机肥等方法进行综合利用"⟩
theorem rule_b3896a6eb331_56 (e : Evidence) (cs : List Claim) :
    review check_b3896a6eb331_56 e cs = .matchesText ↔ applies check_b3896a6eb331_56 e cs :=
  matches_iff check_b3896a6eb331_56 e cs
example : tests check_b3896a6eb331_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十八条（节选）　鼓励处理企业与相关电器电子产品生产者、销售者以及废弃电器电子产品回收经营者等建立长期合作关系，回收处理废弃电器电子产品。
政策表述与事项
-/
def check_b3896a6eb331_58 : Rule := ⟨"", [.encourage], .none, "处理企业与相关电器电子产品生产者、销售者以及废弃电器电子产品回收经营者等建立长期合作关系，回收处理废弃电器电子产品"⟩
theorem rule_b3896a6eb331_58 (e : Evidence) (cs : List Claim) :
    review check_b3896a6eb331_58 e cs = .matchesText ↔ applies check_b3896a6eb331_58 e cs :=
  matches_iff check_b3896a6eb331_58 e cs
example : tests check_b3896a6eb331_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十四条（节选）　支持按照特定功能要求，组织编制跨行政区域或者流域的国土空间规划。
政策表述与事项
-/
def check_9ab3ca9b6267_14 : Rule := ⟨"", [.support], .none, "按照特定功能要求，组织编制跨行政区域或者流域的国土空间规划"⟩
theorem rule_9ab3ca9b6267_14 (e : Evidence) (cs : List Claim) :
    review check_9ab3ca9b6267_14 e cs = .matchesText ↔ applies check_9ab3ca9b6267_14 e cs :=
  matches_iff check_9ab3ca9b6267_14 e cs
example : tests check_9ab3ca9b6267_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第八条（节选）　支持土壤污染风险管控和修复、监测等污染防治科学技术研究开发、成果转化和推广应用，加强土壤污染防治专业技术人才培养，促进土壤污染防治科学技术进步。
政策表述与事项
-/
def check_0a2b1f5bf235_8 : Rule := ⟨"", [.support], .none, "土壤污染风险管控和修复、监测等污染防治科学技术研究开发、成果转化和推广应用，加强土壤污染防治专业技术人才培养，促进土壤污染防治科学技术进步"⟩
theorem rule_0a2b1f5bf235_8 (e : Evidence) (cs : List Claim) :
    review check_0a2b1f5bf235_8 e cs = .matchesText ↔ applies check_0a2b1f5bf235_8 e cs :=
  matches_iff check_0a2b1f5bf235_8 e cs
example : tests check_0a2b1f5bf235_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第二十八条（节选）　鼓励、支持开展地名文化保护、研究、宣传和阐释，开发地名文化产品，发展文化创意、移动媒体、动漫等新兴地名文化业态，促进地名文化普及和传承创新。
政策表述与事项
-/
def check_fb58d434371f_28 : Rule := ⟨"", [.encourage, .support], .none, "开展地名文化保护、研究、宣传和阐释，开发地名文化产品，发展文化创意、移动媒体、动漫等新兴地名文化业态，促进地名文化普及和传承创新"⟩
theorem rule_fb58d434371f_28 (e : Evidence) (cs : List Claim) :
    review check_fb58d434371f_28 e cs = .matchesText ↔ applies check_fb58d434371f_28 e cs :=
  matches_iff check_fb58d434371f_28 e cs
example : tests check_fb58d434371f_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三十三条（节选）　鼓励单位和个人通过捐赠、资助、志愿服务等方式，参与地名文化保护和利用。
政策表述与事项
-/
def check_fb58d434371f_33 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、志愿服务等方式，参与地名文化保护和利用"⟩
theorem rule_fb58d434371f_33 (e : Evidence) (cs : List Claim) :
    review check_fb58d434371f_33 e cs = .matchesText ↔ applies check_fb58d434371f_33 e cs :=
  matches_iff check_fb58d434371f_33 e cs
example : tests check_fb58d434371f_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织通过依法举办基层医疗卫生机构和捐赠、资助等方式，参与基层卫生事业。
政策表述与事项
-/
def check_cbe0ac9e59a3_8 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过依法举办基层医疗卫生机构和捐赠、资助等方式，参与基层卫生事业"⟩
theorem rule_cbe0ac9e59a3_8 (e : Evidence) (cs : List Claim) :
    review check_cbe0ac9e59a3_8 e cs = .matchesText ↔ applies check_cbe0ac9e59a3_8 e cs :=
  matches_iff check_cbe0ac9e59a3_8 e cs
example : tests check_cbe0ac9e59a3_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第三十九条（节选）　鼓励社区开展学生健康教育与体育活动，促进家长和子女共同参加体育锻炼。
政策表述与事项
-/
def check_13606added3b_39 : Rule := ⟨"", [.encourage], .none, "社区开展学生健康教育与体育活动，促进家长和子女共同参加体育锻炼"⟩
theorem rule_13606added3b_39 (e : Evidence) (cs : List Claim) :
    review check_13606added3b_39 e cs = .matchesText ↔ applies check_13606added3b_39 e cs :=
  matches_iff check_13606added3b_39 e cs
example : tests check_13606added3b_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十三条（节选）　鼓励公民、法人和其他组织向学校和依法设立的以教育发展为宗旨的基金会捐赠财产，用于发展义务教育事业。
政策表述与事项
-/
def check_d8eb20f487d2_43 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织向学校和依法设立的以教育发展为宗旨的基金会捐赠财产，用于发展义务教育事业"⟩
theorem rule_d8eb20f487d2_43 (e : Evidence) (cs : List Claim) :
    review check_d8eb20f487d2_43 e cs = .matchesText ↔ applies check_d8eb20f487d2_43 e cs :=
  matches_iff check_d8eb20f487d2_43 e cs
example : tests check_d8eb20f487d2_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十七条（节选）　鼓励和引导科技人员到基层从事农业技术推广工作。
政策表述与事项
-/
def check_ca67efd60384_17 : Rule := ⟨"", [.encourage, .guide], .none, "科技人员到基层从事农业技术推广工作"⟩
theorem rule_ca67efd60384_17 (e : Evidence) (cs : List Claim) :
    review check_ca67efd60384_17 e cs = .matchesText ↔ applies check_ca67efd60384_17 e cs :=
  matches_iff check_ca67efd60384_17 e cs
example : tests check_ca67efd60384_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十八条（节选）　鼓励和支持农场、林场、牧场、渔场、水利工程管理单位和供销合作社、群众性科技组织等企业事业单位、社会组织，直接面向农业劳动者和农业生产经营组织开展农业技术推广服务。
政策表述与事项
-/
def check_ca67efd60384_18 : Rule := ⟨"", [.encourage, .support], .none, "农场、林场、牧场、渔场、水利工程管理单位和供销合作社、群众性科技组织等企业事业单位、社会组织，直接面向农业劳动者和农业生产经营组织开展农业技术推广服务"⟩
theorem rule_ca67efd60384_18 (e : Evidence) (cs : List Claim) :
    review check_ca67efd60384_18 e cs = .matchesText ↔ applies check_ca67efd60384_18 e cs :=
  matches_iff check_ca67efd60384_18 e cs
example : tests check_ca67efd60384_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十五条（节选）　鼓励和支持以大宗农产品和优势特色农产品生产为重点的农业示范区、试验区、科技园区建设，集成、推广农业技术成果，发挥对农业技术推广的引领带动作用，促进现代农业发展。
政策表述与事项
-/
def check_ca67efd60384_25 : Rule := ⟨"", [.encourage, .support], .none, "以大宗农产品和优势特色农产品生产为重点的农业示范区、试验区、科技园区建设，集成、推广农业技术成果，发挥对农业技术推广的引领带动作用，促进现代农业发展"⟩
theorem rule_ca67efd60384_25 (e : Evidence) (cs : List Claim) :
    review check_ca67efd60384_25 e cs = .matchesText ↔ applies check_ca67efd60384_25 e cs :=
  matches_iff check_ca67efd60384_25 e cs
example : tests check_ca67efd60384_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第二十四条（节选）　鼓励和支持金融机构针对家庭农场，开发和推广低门槛、低成本、易申请、高效率并与农业生产周期相匹配的流动资金贷款产品、中长期贷款产品，完善信用建档评级，增加对家庭农场的信用贷款，扩大家庭农场贷款覆盖面。
政策表述与事项
-/
def check_6974c5038d16_24 : Rule := ⟨"", [.encourage, .support], .none, "金融机构针对家庭农场，开发和推广低门槛、低成本、易申请、高效率并与农业生产周期相匹配的流动资金贷款产品、中长期贷款产品，完善信用建档评级，增加对家庭农场的信用贷款，扩大家庭农场贷款覆盖面"⟩
theorem rule_6974c5038d16_24 (e : Evidence) (cs : List Claim) :
    review check_6974c5038d16_24 e cs = .matchesText ↔ applies check_6974c5038d16_24 e cs :=
  matches_iff check_6974c5038d16_24 e cs
example : tests check_6974c5038d16_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第三十二条（节选）　鼓励和支持社会组织在农业农村等部门和单位指导下开展家庭农场宣传推介活动，树立家庭农场发展典型。
政策表述与事项
-/
def check_6974c5038d16_32 : Rule := ⟨"", [.encourage, .support], .none, "社会组织在农业农村等部门和单位指导下开展家庭农场宣传推介活动，树立家庭农场发展典型"⟩
theorem rule_6974c5038d16_32 (e : Evidence) (cs : List Claim) :
    review check_6974c5038d16_32 e cs = .matchesText ↔ applies check_6974c5038d16_32 e cs :=
  matches_iff check_6974c5038d16_32 e cs
example : tests check_6974c5038d16_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十九条（节选）　鼓励台湾同胞投资企业在本省实施科技成果转化，推动科技成果产业化。
政策表述与事项
-/
def check_d012392b9e7c_19 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资企业在本省实施科技成果转化，推动科技成果产业化"⟩
theorem rule_d012392b9e7c_19 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_19 e cs = .matchesText ↔ applies check_d012392b9e7c_19 e cs :=
  matches_iff check_d012392b9e7c_19 e cs
example : tests check_d012392b9e7c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十条（节选）　支持台湾同胞、台湾同胞投资企业在本省发展特色农业、现代农产品加工业、乡村休闲旅游等乡村产业，参与农村一二三产业融合发展。
政策表述与事项
-/
def check_d012392b9e7c_20 : Rule := ⟨"", [.support], .none, "台湾同胞、台湾同胞投资企业在本省发展特色农业、现代农产品加工业、乡村休闲旅游等乡村产业，参与农村一二三产业融合发展"⟩
theorem rule_d012392b9e7c_20 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_20 e cs = .matchesText ↔ applies check_d012392b9e7c_20 e cs :=
  matches_iff check_d012392b9e7c_20 e cs
example : tests check_d012392b9e7c_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十三条（节选）　支持各类涉台经济园区建设，深化苏台两地产业合作。
政策表述与事项
-/
def check_d012392b9e7c_23 : Rule := ⟨"", [.support], .none, "各类涉台经济园区建设，深化苏台两地产业合作"⟩
theorem rule_d012392b9e7c_23 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_23 e cs = .matchesText ↔ applies check_d012392b9e7c_23 e cs :=
  matches_iff check_d012392b9e7c_23 e cs
example : tests check_d012392b9e7c_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十四条（节选）　支持两岸企业家峰会在本省举办年会等活动，发挥峰会平台在深化对台经济文化交流合作中的促进作用。
政策表述与事项
-/
def check_d012392b9e7c_24 : Rule := ⟨"", [.support], .none, "两岸企业家峰会在本省举办年会等活动，发挥峰会平台在深化对台经济文化交流合作中的促进作用"⟩
theorem rule_d012392b9e7c_24 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_24 e cs = .matchesText ↔ applies check_d012392b9e7c_24 e cs :=
  matches_iff check_d012392b9e7c_24 e cs
example : tests check_d012392b9e7c_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十五条（节选）　支持苏台两地教育文化科研机构合作开展中国文化、历史、民族等领域的研究和成果应用，共同弘扬中华优秀传统文化。
政策表述与事项
-/
def check_d012392b9e7c_25 : Rule := ⟨"", [.support], .none, "苏台两地教育文化科研机构合作开展中国文化、历史、民族等领域的研究和成果应用，共同弘扬中华优秀传统文化"⟩
theorem rule_d012392b9e7c_25 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_25 e cs = .matchesText ↔ applies check_d012392b9e7c_25 e cs :=
  matches_iff check_d012392b9e7c_25 e cs
example : tests check_d012392b9e7c_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十七条（节选）　鼓励本省出版发行单位与台湾地区出版界加强交流合作，参加两岸图书交易会展活动。
政策表述与事项
-/
def check_d012392b9e7c_27 : Rule := ⟨"", [.encourage], .none, "本省出版发行单位与台湾地区出版界加强交流合作，参加两岸图书交易会展活动"⟩
theorem rule_d012392b9e7c_27 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_27 e cs = .matchesText ↔ applies check_d012392b9e7c_27 e cs :=
  matches_iff check_d012392b9e7c_27 e cs
example : tests check_d012392b9e7c_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十条（节选）　支持苏台两地旅游界加强交流合作，持续开展海峡两岸（昆山）中秋灯会、江苏台湾交流灯会等旅游民俗文化交流活动。
政策表述与事项
-/
def check_d012392b9e7c_30 : Rule := ⟨"", [.support], .none, "苏台两地旅游界加强交流合作，持续开展海峡两岸（昆山）中秋灯会、江苏台湾交流灯会等旅游民俗文化交流活动"⟩
theorem rule_d012392b9e7c_30 (e : Evidence) (cs : List Claim) :
    review check_d012392b9e7c_30 e cs = .matchesText ↔ applies check_d012392b9e7c_30 e cs :=
  matches_iff check_d012392b9e7c_30 e cs
example : tests check_d012392b9e7c_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第十一条（节选）　引导夜间经济、便民生活圈等健康发展，开发社区服务工作岗位。
政策表述与事项
-/
def check_496d2491ef89_11 : Rule := ⟨"", [.guide], .none, "夜间经济、便民生活圈等健康发展，开发社区服务工作岗位"⟩
theorem rule_496d2491ef89_11 (e : Evidence) (cs : List Claim) :
    review check_496d2491ef89_11 e cs = .matchesText ↔ applies check_496d2491ef89_11 e cs :=
  matches_iff check_496d2491ef89_11 e cs
example : tests check_496d2491ef89_11 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第十四条（节选）　支持多渠道灵活就业和新就业形态发展，建立促进多渠道灵活就业机制。
政策表述与事项
-/
def check_496d2491ef89_14 : Rule := ⟨"", [.support], .none, "多渠道灵活就业和新就业形态发展，建立促进多渠道灵活就业机制"⟩
theorem rule_496d2491ef89_14 (e : Evidence) (cs : List Claim) :
    review check_496d2491ef89_14 e cs = .matchesText ↔ applies check_496d2491ef89_14 e cs :=
  matches_iff check_496d2491ef89_14 e cs
example : tests check_496d2491ef89_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第六十七条（节选）　鼓励职业院校（含技工院校）、职业培训机构与企业建立校企合作、产教融合等培训机制，采取订单培训、定向培养等方式，扩大培养规模，提升培训的层次和质量，为用人单位培养实用人才和熟练劳动者。
政策表述与事项
-/
def check_496d2491ef89_67 : Rule := ⟨"", [.encourage], .none, "职业院校（含技工院校）、职业培训机构与企业建立校企合作、产教融合等培训机制，采取订单培训、定向培养等方式，扩大培养规模，提升培训的层次和质量，为用人单位培养实用人才和熟练劳动者"⟩
theorem rule_496d2491ef89_67 (e : Evidence) (cs : List Claim) :
    review check_496d2491ef89_67 e cs = .matchesText ↔ applies check_496d2491ef89_67 e cs :=
  matches_iff check_496d2491ef89_67 e cs
example : tests check_496d2491ef89_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十三条（节选）　鼓励开发区创新管理体制，探索建立市场化管理模式。
政策表述与事项
-/
def check_4b9c0512a750_23 : Rule := ⟨"", [.encourage], .none, "开发区创新管理体制，探索建立市场化管理模式"⟩
theorem rule_4b9c0512a750_23 (e : Evidence) (cs : List Claim) :
    review check_4b9c0512a750_23 e cs = .matchesText ↔ applies check_4b9c0512a750_23 e cs :=
  matches_iff check_4b9c0512a750_23 e cs
example : tests check_4b9c0512a750_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十六条（节选）　支持在开发区内设立金融服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_4b9c0512a750_36 : Rule := ⟨"", [.support], .none, "在开发区内设立金融服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_4b9c0512a750_36 (e : Evidence) (cs : List Claim) :
    review check_4b9c0512a750_36 e cs = .matchesText ↔ applies check_4b9c0512a750_36 e cs :=
  matches_iff check_4b9c0512a750_36 e cs
example : tests check_4b9c0512a750_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第十九条（节选）　鼓励开展燃煤锅炉改造、余热余压利用、电机系统节能、能量系统优化，实施能源梯级利用，提高能源利用效率。
政策表述与事项
-/
def check_e3de8dab7a2d_19 : Rule := ⟨"", [.encourage], .none, "开展燃煤锅炉改造、余热余压利用、电机系统节能、能量系统优化，实施能源梯级利用，提高能源利用效率"⟩
theorem rule_e3de8dab7a2d_19 (e : Evidence) (cs : List Claim) :
    review check_e3de8dab7a2d_19 e cs = .matchesText ↔ applies check_e3de8dab7a2d_19 e cs :=
  matches_iff check_e3de8dab7a2d_19 e cs
example : tests check_e3de8dab7a2d_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十条（节选）　鼓励招标投标协会完善招标代理服务标准规范，加强招标代理从业人员培训，依法开展招标代理机构信用评价和从业人员专业技术能力评价，推动提升招标代理服务能力。
政策表述与事项
-/
def check_1f012bf1d8d5_20 : Rule := ⟨"", [.encourage], .none, "招标投标协会完善招标代理服务标准规范，加强招标代理从业人员培训，依法开展招标代理机构信用评价和从业人员专业技术能力评价，推动提升招标代理服务能力"⟩
theorem rule_1f012bf1d8d5_20 (e : Evidence) (cs : List Claim) :
    review check_1f012bf1d8d5_20 e cs = .matchesText ↔ applies check_1f012bf1d8d5_20 e cs :=
  matches_iff check_1f012bf1d8d5_20 e cs
example : tests check_1f012bf1d8d5_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十五条（节选）　鼓励招标人通过市场调研、专家咨询论证等方式，明确招标需求，优化招标方案，提高编制招标文件质量。
政策表述与事项
-/
def check_1f012bf1d8d5_25 : Rule := ⟨"", [.encourage], .none, "招标人通过市场调研、专家咨询论证等方式，明确招标需求，优化招标方案，提高编制招标文件质量"⟩
theorem rule_1f012bf1d8d5_25 (e : Evidence) (cs : List Claim) :
    review check_1f012bf1d8d5_25 e cs = .matchesText ↔ applies check_1f012bf1d8d5_25 e cs :=
  matches_iff check_1f012bf1d8d5_25 e cs
example : tests check_1f012bf1d8d5_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十五条（节选）　鼓励社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务。
政策表述与事项
-/
def check_a0f37e75dc86_15 : Rule := ⟨"", [.encourage], .none, "社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务"⟩
theorem rule_a0f37e75dc86_15 (e : Evidence) (cs : List Claim) :
    review check_a0f37e75dc86_15 e cs = .matchesText ↔ applies check_a0f37e75dc86_15 e cs :=
  matches_iff check_a0f37e75dc86_15 e cs
example : tests check_a0f37e75dc86_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十八条（节选）　鼓励长三角区域各地根据本地实际，积极开展社会保障卡居民服务一卡通服务管理探索创新。
政策表述与事项
-/
def check_a0f37e75dc86_18 : Rule := ⟨"", [.encourage], .none, "长三角区域各地根据本地实际，积极开展社会保障卡居民服务一卡通服务管理探索创新"⟩
theorem rule_a0f37e75dc86_18 (e : Evidence) (cs : List Claim) :
    review check_a0f37e75dc86_18 e cs = .matchesText ↔ applies check_a0f37e75dc86_18 e cs :=
  matches_iff check_a0f37e75dc86_18 e cs
example : tests check_a0f37e75dc86_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第二十二条（节选）　鼓励有条件的地区建设泛在互联、智能感知的物联网，推进基础设施、城乡治理、物流仓储、生产制造、生活服务、生态环境保护、应急管理等领域感知系统的建设应用、互联互通和数据共享。
政策表述与资格
-/
def check_fbaa91550a49_22 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区建设泛在互联、智能感知的物联网，推进基础设施、城乡治理、物流仓储、生产制造、生活服务、生态环境保护、应急管理等领域感知系统的建设应用、互联互通和数据共享"⟩
theorem rule_fbaa91550a49_22 (e : Evidence) (cs : List Claim) :
    review check_fbaa91550a49_22 e cs = .matchesText ↔ applies check_fbaa91550a49_22 e cs :=
  matches_iff check_fbaa91550a49_22 e cs
example : tests check_fbaa91550a49_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第四十一条（节选）　支持装备制造企业研制高端数控机床、工业机器人等数字化装备，加强新型传感器、智能测量仪表、工业控制系统、网络通信模块等智能核心装置的集成应用，提升智能装备供给能力。
政策表述与事项
-/
def check_fbaa91550a49_41 : Rule := ⟨"", [.support], .none, "装备制造企业研制高端数控机床、工业机器人等数字化装备，加强新型传感器、智能测量仪表、工业控制系统、网络通信模块等智能核心装置的集成应用，提升智能装备供给能力"⟩
theorem rule_fbaa91550a49_41 (e : Evidence) (cs : List Claim) :
    review check_fbaa91550a49_41 e cs = .matchesText ↔ applies check_fbaa91550a49_41 e cs :=
  matches_iff check_fbaa91550a49_41 e cs
example : tests check_fbaa91550a49_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十七条（节选）　鼓励企业建立首席数据官制度，由企业相关负责人担任首席数据官，推动企业构建数据驱动的生产方式和管理模式。
政策表述与事项
-/
def check_fbaa91550a49_67 : Rule := ⟨"", [.encourage], .none, "企业建立首席数据官制度，由企业相关负责人担任首席数据官，推动企业构建数据驱动的生产方式和管理模式"⟩
theorem rule_fbaa91550a49_67 (e : Evidence) (cs : List Claim) :
    review check_fbaa91550a49_67 e cs = .matchesText ↔ applies check_fbaa91550a49_67 e cs :=
  matches_iff check_fbaa91550a49_67 e cs
example : tests check_fbaa91550a49_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十八条（节选）　支持社会化数据服务机构发展，依法依规开展公共数据、互联网数据、企业数据的采集、整理、聚合、分析等加工业务，提升数据资源处理能力，培育壮大数据服务产业。
政策表述与事项
-/
def check_fbaa91550a49_68 : Rule := ⟨"", [.support], .none, "社会化数据服务机构发展，依法依规开展公共数据、互联网数据、企业数据的采集、整理、聚合、分析等加工业务，提升数据资源处理能力，培育壮大数据服务产业"⟩
theorem rule_fbaa91550a49_68 (e : Evidence) (cs : List Claim) :
    review check_fbaa91550a49_68 e cs = .matchesText ↔ applies check_fbaa91550a49_68 e cs :=
  matches_iff check_fbaa91550a49_68 e cs
example : tests check_fbaa91550a49_68 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第七十二条（节选）　鼓励和支持数字经济创新型企业通过股权投资、股票债券发行等方式融资，提高直接融资比例，改善融资结构。
政策表述与事项
-/
def check_fbaa91550a49_72 : Rule := ⟨"", [.encourage, .support], .none, "数字经济创新型企业通过股权投资、股票债券发行等方式融资，提高直接融资比例，改善融资结构"⟩
theorem rule_fbaa91550a49_72 (e : Evidence) (cs : List Claim) :
    review check_fbaa91550a49_72 e cs = .matchesText ↔ applies check_fbaa91550a49_72 e cs :=
  matches_iff check_fbaa91550a49_72 e cs
example : tests check_fbaa91550a49_72 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十七条（节选）　鼓励个人汇聚其来源于多个途径的个人信息相关数据，通过授权使用等方式参与数据创新应用，发挥个人信息相关数据的价值。
政策表述与事项
-/
def check_6b8312be9606_27 : Rule := ⟨"", [.encourage], .none, "个人汇聚其来源于多个途径的个人信息相关数据，通过授权使用等方式参与数据创新应用，发挥个人信息相关数据的价值"⟩
theorem rule_6b8312be9606_27 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_27 e cs = .matchesText ↔ applies check_6b8312be9606_27 e cs :=
  matches_iff check_6b8312be9606_27 e cs
example : tests check_6b8312be9606_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十条（节选）　鼓励、支持个人、组织参与数据要素市场建设，依法依规采取开放、合作、交易等方式流通使用数据。
政策表述与事项
-/
def check_6b8312be9606_30 : Rule := ⟨"", [.encourage, .support], .none, "个人、组织参与数据要素市场建设，依法依规采取开放、合作、交易等方式流通使用数据"⟩
theorem rule_6b8312be9606_30 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_30 e cs = .matchesText ↔ applies check_6b8312be9606_30 e cs :=
  matches_iff check_6b8312be9606_30 e cs
example : tests check_6b8312be9606_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十六条（节选）　支持企业等经营主体依法依规进行数据加工，形成数据产品和服务，开展数据交易，促进数据高效流通使用。
政策表述与事项
-/
def check_6b8312be9606_36 : Rule := ⟨"", [.support], .none, "企业等经营主体依法依规进行数据加工，形成数据产品和服务，开展数据交易，促进数据高效流通使用"⟩
theorem rule_6b8312be9606_36 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_36 e cs = .matchesText ↔ applies check_6b8312be9606_36 e cs :=
  matches_iff check_6b8312be9606_36 e cs
example : tests check_6b8312be9606_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十二条（节选）　鼓励数据相关服务商为数据交易双方提供数据产品开发、发布、承销和数据资产合规化、标准化、增值化等服务，促进数据高效流通。
政策表述与事项
-/
def check_6b8312be9606_42 : Rule := ⟨"", [.encourage], .none, "数据相关服务商为数据交易双方提供数据产品开发、发布、承销和数据资产合规化、标准化、增值化等服务，促进数据高效流通"⟩
theorem rule_6b8312be9606_42 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_42 e cs = .matchesText ↔ applies check_6b8312be9606_42 e cs :=
  matches_iff check_6b8312be9606_42 e cs
example : tests check_6b8312be9606_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十五条（节选）　鼓励各地区结合实际优化数据产业布局，推进数据产业发展载体建设，促进数据产业集群化发展。
政策表述与事项
-/
def check_6b8312be9606_45 : Rule := ⟨"", [.encourage], .none, "各地区结合实际优化数据产业布局，推进数据产业发展载体建设，促进数据产业集群化发展"⟩
theorem rule_6b8312be9606_45 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_45 e cs = .matchesText ↔ applies check_6b8312be9606_45 e cs :=
  matches_iff check_6b8312be9606_45 e cs
example : tests check_6b8312be9606_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十八条（节选）　鼓励企业等经营主体、个人发起设立或者参与组建数据企业，创新数据业务与商业模式，提供多元数据产品和服务。
政策表述与事项
-/
def check_6b8312be9606_48 : Rule := ⟨"", [.encourage], .none, "企业等经营主体、个人发起设立或者参与组建数据企业，创新数据业务与商业模式，提供多元数据产品和服务"⟩
theorem rule_6b8312be9606_48 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_48 e cs = .matchesText ↔ applies check_6b8312be9606_48 e cs :=
  matches_iff check_6b8312be9606_48 e cs
example : tests check_6b8312be9606_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十二条（节选）　鼓励企业开发利用数据资源，在研发、生产、销售、服务等全过程应用数据，构建数据驱动的企业管理新模式。
政策表述与事项
-/
def check_6b8312be9606_52 : Rule := ⟨"", [.encourage], .none, "企业开发利用数据资源，在研发、生产、销售、服务等全过程应用数据，构建数据驱动的企业管理新模式"⟩
theorem rule_6b8312be9606_52 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_52 e cs = .matchesText ↔ applies check_6b8312be9606_52 e cs :=
  matches_iff check_6b8312be9606_52 e cs
example : tests check_6b8312be9606_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十三条（节选）　支持构建高质量数据集和语料库，推动人工智能大模型开发和训练。
政策表述与事项
-/
def check_6b8312be9606_53 : Rule := ⟨"", [.support], .none, "构建高质量数据集和语料库，推动人工智能大模型开发和训练"⟩
theorem rule_6b8312be9606_53 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_53 e cs = .matchesText ↔ applies check_6b8312be9606_53 e cs :=
  matches_iff check_6b8312be9606_53 e cs
example : tests check_6b8312be9606_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十九条（节选）　引导和鼓励电子签名、电子印章、电子证照、电子档案社会化应用。
政策表述与事项
-/
def check_6b8312be9606_59 : Rule := ⟨"", [.guide, .encourage], .none, "电子签名、电子印章、电子证照、电子档案社会化应用"⟩
theorem rule_6b8312be9606_59 (e : Evidence) (cs : List Claim) :
    review check_6b8312be9606_59 e cs = .matchesText ↔ applies check_6b8312be9606_59 e cs :=
  matches_iff check_6b8312be9606_59 e cs
example : tests check_6b8312be9606_59 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第二十六条（节选）　鼓励旅游经营者建立旅游电子商务平台，发展旅游电子商务，提供个性化的定制和预约服务，实现信息查询、预订、支付和评价等在线服务功能。
政策表述与事项
-/
def check_744ed1c0d3b9_26 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立旅游电子商务平台，发展旅游电子商务，提供个性化的定制和预约服务，实现信息查询、预订、支付和评价等在线服务功能"⟩
theorem rule_744ed1c0d3b9_26 (e : Evidence) (cs : List Claim) :
    review check_744ed1c0d3b9_26 e cs = .matchesText ↔ applies check_744ed1c0d3b9_26 e cs :=
  matches_iff check_744ed1c0d3b9_26 e cs
example : tests check_744ed1c0d3b9_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十三条（节选）　鼓励业余无线电爱好者在发生重大自然灾害等突发事件时，利用业余无线电台提供应急通信服务，并接受无线电管理部门的指导。
政策表述与事项
-/
def check_e2af60b177f9_13 : Rule := ⟨"", [.encourage], .none, "业余无线电爱好者在发生重大自然灾害等突发事件时，利用业余无线电台提供应急通信服务，并接受无线电管理部门的指导"⟩
theorem rule_e2af60b177f9_13 (e : Evidence) (cs : List Claim) :
    review check_e2af60b177f9_13 e cs = .matchesText ↔ applies check_e2af60b177f9_13 e cs :=
  matches_iff check_e2af60b177f9_13 e cs
example : tests check_e2af60b177f9_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十四条（节选）　鼓励和支持妇女联合会等社会组织通过兴办家长学校等形式开展家庭教育指导，为父母或者其他监护人教育未成年人提供服务。
政策表述与事项
-/
def check_46d6ebc11c89_44 : Rule := ⟨"", [.encourage, .support], .none, "妇女联合会等社会组织通过兴办家长学校等形式开展家庭教育指导，为父母或者其他监护人教育未成年人提供服务"⟩
theorem rule_46d6ebc11c89_44 (e : Evidence) (cs : List Claim) :
    review check_46d6ebc11c89_44 e cs = .matchesText ↔ applies check_46d6ebc11c89_44 e cs :=
  matches_iff check_46d6ebc11c89_44 e cs
example : tests check_46d6ebc11c89_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十七条（节选）　引导、支持在用工程机械安装精准定位系统和远程排放管理车载终端，并与生态环境主管部门联网。
政策表述与事项
-/
def check_8efdf5b0b9d4_17 : Rule := ⟨"", [.guide, .support], .none, "在用工程机械安装精准定位系统和远程排放管理车载终端，并与生态环境主管部门联网"⟩
theorem rule_8efdf5b0b9d4_17 (e : Evidence) (cs : List Claim) :
    review check_8efdf5b0b9d4_17 e cs = .matchesText ↔ applies check_8efdf5b0b9d4_17 e cs :=
  matches_iff check_8efdf5b0b9d4_17 e cs
example : tests check_8efdf5b0b9d4_17 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
