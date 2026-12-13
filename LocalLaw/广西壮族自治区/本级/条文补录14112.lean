import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十五条（节选）　支持产业园区围绕建设科教创新园区，加强科技教育资源集聚功能，与境内外知名高校和科研机构合作，共建产业园区分校或者研究机构。
政策表述与事项
-/
def check_d28d182bb973_45 : Rule := ⟨"", [.support], .none, "产业园区围绕建设科教创新园区，加强科技教育资源集聚功能，与境内外知名高校和科研机构合作，共建产业园区分校或者研究机构"⟩
theorem rule_d28d182bb973_45 (e : Evidence) (cs : List Claim) :
    review check_d28d182bb973_45 e cs = .matchesText ↔ applies check_d28d182bb973_45 e cs :=
  matches_iff check_d28d182bb973_45 e cs
example : tests check_d28d182bb973_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十五条（节选）　支持依法开展生态环境公益诉讼，对污染乡村生态环境、破坏自然资源等损害公共利益的行为进行监督；
政策表述与事项
-/
def check_0abd633ae6c7_45 : Rule := ⟨"", [.support], .none, "依法开展生态环境公益诉讼，对污染乡村生态环境、破坏自然资源等损害公共利益的行为进行监督"⟩
theorem rule_0abd633ae6c7_45 (e : Evidence) (cs : List Claim) :
    review check_0abd633ae6c7_45 e cs = .matchesText ↔ applies check_0abd633ae6c7_45 e cs :=
  matches_iff check_0abd633ae6c7_45 e cs
example : tests check_0abd633ae6c7_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十四条（节选）　鼓励科研机构、高等院校、林木种苗生产经营单位和个人建立以市场为导向、资本为纽带、利益共享、风险共担的产学研相结合的林木种业技术创新体系。
政策表述与事项
-/
def check_a1748d8fa2ae_14 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、林木种苗生产经营单位和个人建立以市场为导向、资本为纽带、利益共享、风险共担的产学研相结合的林木种业技术创新体系"⟩
theorem rule_a1748d8fa2ae_14 (e : Evidence) (cs : List Claim) :
    review check_a1748d8fa2ae_14 e cs = .matchesText ↔ applies check_a1748d8fa2ae_14 e cs :=
  matches_iff check_a1748d8fa2ae_14 e cs
example : tests check_a1748d8fa2ae_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十二条（节选）　鼓励行业协会商会等社会组织对信用状况良好的会员采取重点推荐、表扬奖励、提高评价等守信激励措施；
政策表述与事项
-/
def check_c7b050c547da_52 : Rule := ⟨"", [.encourage], .none, "行业协会商会等社会组织对信用状况良好的会员采取重点推荐、表扬奖励、提高评价等守信激励措施"⟩
theorem rule_c7b050c547da_52 (e : Evidence) (cs : List Claim) :
    review check_c7b050c547da_52 e cs = .matchesText ↔ applies check_c7b050c547da_52 e cs :=
  matches_iff check_c7b050c547da_52 e cs
example : tests check_c7b050c547da_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十三条（节选）　鼓励市场主体根据信用主体的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施；
政策表述与事项
-/
def check_c7b050c547da_53 : Rule := ⟨"", [.encourage], .none, "市场主体根据信用主体的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_c7b050c547da_53 (e : Evidence) (cs : List Claim) :
    review check_c7b050c547da_53 e cs = .matchesText ↔ applies check_c7b050c547da_53 e cs :=
  matches_iff check_c7b050c547da_53 e cs
example : tests check_c7b050c547da_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十六条（节选）　鼓励成立信用服务行业组织，制定信用服务机构和从业人员基本行为准则和业务规范，加强行业自律管理，提升信用服务机构服务能力和公信力。
政策表述与事项
-/
def check_c7b050c547da_66 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，制定信用服务机构和从业人员基本行为准则和业务规范，加强行业自律管理，提升信用服务机构服务能力和公信力"⟩
theorem rule_c7b050c547da_66 (e : Evidence) (cs : List Claim) :
    review check_c7b050c547da_66 e cs = .matchesText ↔ applies check_c7b050c547da_66 e cs :=
  matches_iff check_c7b050c547da_66 e cs
example : tests check_c7b050c547da_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第六条（节选）　鼓励和支持社会科学普及组织和社会科学普及工作者以及其他社会力量依法自主开展社会科学普及活动，兴办社会科学普及事业，其合法权益受法律保护。
政策表述与事项
-/
def check_9bac753f9712_6 : Rule := ⟨"", [.encourage, .support], .none, "社会科学普及组织和社会科学普及工作者以及其他社会力量依法自主开展社会科学普及活动，兴办社会科学普及事业，其合法权益受法律保护"⟩
theorem rule_9bac753f9712_6 (e : Evidence) (cs : List Claim) :
    review check_9bac753f9712_6 e cs = .matchesText ↔ applies check_9bac753f9712_6 e cs :=
  matches_iff check_9bac753f9712_6 e cs
example : tests check_9bac753f9712_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十六条（节选）　鼓励企业注册所在地人民政府，对科技成果在辖区内实现产业化的，给予成果研究开发团队奖励补助。
政策表述与事项
-/
def check_54b7a84fb807_46 : Rule := ⟨"", [.encourage], .none, "企业注册所在地人民政府，对科技成果在辖区内实现产业化的，给予成果研究开发团队奖励补助"⟩
theorem rule_54b7a84fb807_46 (e : Evidence) (cs : List Claim) :
    review check_54b7a84fb807_46 e cs = .matchesText ↔ applies check_54b7a84fb807_46 e cs :=
  matches_iff check_54b7a84fb807_46 e cs
example : tests check_54b7a84fb807_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十条（节选）　支持国际国内知名科学技术研究开发机构、高等院校在我区设立研究开发平台和科技成果转化基地，借力发展产业和吸纳创新人才。
政策表述与事项
-/
def check_54b7a84fb807_60 : Rule := ⟨"", [.support], .none, "国际国内知名科学技术研究开发机构、高等院校在我区设立研究开发平台和科技成果转化基地，借力发展产业和吸纳创新人才"⟩
theorem rule_54b7a84fb807_60 (e : Evidence) (cs : List Claim) :
    review check_54b7a84fb807_60 e cs = .matchesText ↔ applies check_54b7a84fb807_60 e cs :=
  matches_iff check_54b7a84fb807_60 e cs
example : tests check_54b7a84fb807_60 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十条（节选）　支持通过强制采购、预留份额、优先采购等措施，加大创新产品采购力度。
政策表述与事项
-/
def check_54b7a84fb807_80 : Rule := ⟨"", [.support], .none, "通过强制采购、预留份额、优先采购等措施，加大创新产品采购力度"⟩
theorem rule_54b7a84fb807_80 (e : Evidence) (cs : List Claim) :
    review check_54b7a84fb807_80 e cs = .matchesText ↔ applies check_54b7a84fb807_80 e cs :=
  matches_iff check_54b7a84fb807_80 e cs
example : tests check_54b7a84fb807_80 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第八条（节选）　鼓励有条件的地方、单位将心理健康评估纳入健康体检项目范围。
政策表述与资格
-/
def check_84890e31113d_8 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方、单位将心理健康评估纳入健康体检项目范围"⟩
theorem rule_84890e31113d_8 (e : Evidence) (cs : List Claim) :
    review check_84890e31113d_8 e cs = .matchesText ↔ applies check_84890e31113d_8 e cs :=
  matches_iff check_84890e31113d_8 e cs
example : tests check_84890e31113d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十条（节选）　鼓励单位和个人依法开展符合红树林资源保护要求的生态旅游、生态农业、生态教育、自然体验等活动。
政策表述与事项
-/
def check_22f85990662f_20 : Rule := ⟨"", [.encourage], .none, "单位和个人依法开展符合红树林资源保护要求的生态旅游、生态农业、生态教育、自然体验等活动"⟩
theorem rule_22f85990662f_20 (e : Evidence) (cs : List Claim) :
    review check_22f85990662f_20 e cs = .matchesText ↔ applies check_22f85990662f_20 e cs :=
  matches_iff check_22f85990662f_20 e cs
example : tests check_22f85990662f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十六条（节选）　鼓励和支持学校聘请专职或者兼职的社会工作者长期或者定期进驻学校，协助开展道德教育、法治教育、生命教育和心理健康教育，参与学校预防未成年人犯罪工作，提供心理疏导、行为矫治等专业服务。
政策表述与事项
-/
def check_7fb4ee274020_16 : Rule := ⟨"", [.encourage, .support], .none, "学校聘请专职或者兼职的社会工作者长期或者定期进驻学校，协助开展道德教育、法治教育、生命教育和心理健康教育，参与学校预防未成年人犯罪工作，提供心理疏导、行为矫治等专业服务"⟩
theorem rule_7fb4ee274020_16 (e : Evidence) (cs : List Claim) :
    review check_7fb4ee274020_16 e cs = .matchesText ↔ applies check_7fb4ee274020_16 e cs :=
  matches_iff check_7fb4ee274020_16 e cs
example : tests check_7fb4ee274020_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十五条（节选）　鼓励、支持从事法律服务、心理服务等活动的公民、法人或者其他组织，发挥自身优势，为涉及刑事犯罪的未成年人在诉讼期间、刑罚执行期间和刑罚执行完毕后，提供帮教矫正、预防重新犯罪的社会化服务。
政策表述与事项
-/
def check_7fb4ee274020_45 : Rule := ⟨"", [.encourage, .support], .none, "从事法律服务、心理服务等活动的公民、法人或者其他组织，发挥自身优势，为涉及刑事犯罪的未成年人在诉讼期间、刑罚执行期间和刑罚执行完毕后，提供帮教矫正、预防重新犯罪的社会化服务"⟩
theorem rule_7fb4ee274020_45 (e : Evidence) (cs : List Claim) :
    review check_7fb4ee274020_45 e cs = .matchesText ↔ applies check_7fb4ee274020_45 e cs :=
  matches_iff check_7fb4ee274020_45 e cs
example : tests check_7fb4ee274020_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
