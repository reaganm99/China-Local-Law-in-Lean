import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十六条（节选）　鼓励和支持高新技术产业领域科技成果转化。
政策表述与事项
-/
def check_5b27dbb86639_16 : Rule := ⟨"", [.encourage, .support], .none, "高新技术产业领域科技成果转化"⟩
theorem rule_5b27dbb86639_16 (e : Evidence) (cs : List Claim) :
    review check_5b27dbb86639_16 e cs = .matchesText ↔ applies check_5b27dbb86639_16 e cs :=
  matches_iff check_5b27dbb86639_16 e cs
example : tests check_5b27dbb86639_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十八条（节选）　鼓励、支持社会各类投资主体参与固体废物收集、转运、集中处置设施、场所和项目的建设、投资运营，促进固体废物污染环境防治产业发展。
政策表述与事项
-/
def check_81eb94a0b204_18 : Rule := ⟨"", [.encourage, .support], .none, "社会各类投资主体参与固体废物收集、转运、集中处置设施、场所和项目的建设、投资运营，促进固体废物污染环境防治产业发展"⟩
theorem rule_81eb94a0b204_18 (e : Evidence) (cs : List Claim) :
    review check_81eb94a0b204_18 e cs = .matchesText ↔ applies check_81eb94a0b204_18 e cs :=
  matches_iff check_81eb94a0b204_18 e cs
example : tests check_81eb94a0b204_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十六条（节选）　鼓励和支持高排放机动车提前报废。
政策表述与事项
-/
def check_693667c12bda_16 : Rule := ⟨"", [.encourage, .support], .none, "高排放机动车提前报废"⟩
theorem rule_693667c12bda_16 (e : Evidence) (cs : List Claim) :
    review check_693667c12bda_16 e cs = .matchesText ↔ applies check_693667c12bda_16 e cs :=
  matches_iff check_693667c12bda_16 e cs
example : tests check_693667c12bda_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十二条（节选）　各级人民政府鼓励和支持发展民办民营农业技术推广组织，其合法权益受法律保护。
政策表述与事项
-/
def check_70da0b228b39_12 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "发展民办民营农业技术推广组织，其合法权益受法律保护"⟩
theorem rule_70da0b228b39_12 (e : Evidence) (cs : List Claim) :
    review check_70da0b228b39_12 e cs = .matchesText ↔ applies check_70da0b228b39_12 e cs :=
  matches_iff check_70da0b228b39_12 e cs
example : tests check_70da0b228b39_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十八条（节选）　鼓励和支持枸杞生产经营者安装、使用自动监测设施设备，对生产、加工的枸杞及其制品质量安全实施全过程监测，并保存原始监测记录。
政策表述与事项
-/
def check_acb9fa39af93_28 : Rule := ⟨"", [.encourage, .support], .none, "枸杞生产经营者安装、使用自动监测设施设备，对生产、加工的枸杞及其制品质量安全实施全过程监测，并保存原始监测记录"⟩
theorem rule_acb9fa39af93_28 (e : Evidence) (cs : List Claim) :
    review check_acb9fa39af93_28 e cs = .matchesText ↔ applies check_acb9fa39af93_28 e cs :=
  matches_iff check_acb9fa39af93_28 e cs
example : tests check_acb9fa39af93_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十二条（节选）　鼓励行业组织为成员提供知识产权信息咨询、业务培训、维权援助、纠纷解决、风险提示等服务，建立知识产权保护自律和信息沟通机制，对有违反知识产权行业自律规范的会员进行规劝、惩戒。
政策表述与事项
-/
def check_34823ee79c50_32 : Rule := ⟨"", [.encourage], .none, "行业组织为成员提供知识产权信息咨询、业务培训、维权援助、纠纷解决、风险提示等服务，建立知识产权保护自律和信息沟通机制，对有违反知识产权行业自律规范的会员进行规劝、惩戒"⟩
theorem rule_34823ee79c50_32 (e : Evidence) (cs : List Claim) :
    review check_34823ee79c50_32 e cs = .matchesText ↔ applies check_34823ee79c50_32 e cs :=
  matches_iff check_34823ee79c50_32 e cs
example : tests check_34823ee79c50_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十八条（节选）　鼓励市场主体在社会经济活动中，根据信用主体的信用状况，对守信激励对象采取优惠便利、增加交易机会等降低市场交易成本的措施；
政策表述与事项
-/
def check_54615066a49c_48 : Rule := ⟨"", [.encourage], .none, "市场主体在社会经济活动中，根据信用主体的信用状况，对守信激励对象采取优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_54615066a49c_48 (e : Evidence) (cs : List Claim) :
    review check_54615066a49c_48 e cs = .matchesText ↔ applies check_54615066a49c_48 e cs :=
  matches_iff check_54615066a49c_48 e cs
example : tests check_54615066a49c_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十三条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，制定行业规范、信用服务机构和从业人员行为准则，开展宣传培训和行业信息发布等活动，提升信用服务机构服务能力和公信力。
政策表述与事项
-/
def check_54615066a49c_63 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，制定行业规范、信用服务机构和从业人员行为准则，开展宣传培训和行业信息发布等活动，提升信用服务机构服务能力和公信力"⟩
theorem rule_54615066a49c_63 (e : Evidence) (cs : List Claim) :
    review check_54615066a49c_63 e cs = .matchesText ↔ applies check_54615066a49c_63 e cs :=
  matches_iff check_54615066a49c_63 e cs
example : tests check_54615066a49c_63 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
