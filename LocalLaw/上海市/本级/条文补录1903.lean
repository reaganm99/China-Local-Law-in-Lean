import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十八条（节选）　鼓励旅游经营者利用科普资源，开发体验式科普创新项目，开辟优质科普旅游线路。
政策表述与事项
-/
def check_0001d21d3106_28 : Rule := ⟨"", [.encourage], .none, "旅游经营者利用科普资源，开发体验式科普创新项目，开辟优质科普旅游线路"⟩
theorem rule_0001d21d3106_28 (e : Evidence) (cs : List Claim) :
    review check_0001d21d3106_28 e cs = .matchesText ↔ applies check_0001d21d3106_28 e cs :=
  matches_iff check_0001d21d3106_28 e cs
example : tests check_0001d21d3106_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第四十一条（节选）　本市鼓励国内外的组织或者个人以设立科普基金、捐赠财物等方式资助科普活动，推动科普服务和产品开发。
政策表述与事项
-/
def check_0001d21d3106_41 : Rule := ⟨"本市", [.encourage], .none, "国内外的组织或者个人以设立科普基金、捐赠财物等方式资助科普活动，推动科普服务和产品开发"⟩
theorem rule_0001d21d3106_41 (e : Evidence) (cs : List Claim) :
    review check_0001d21d3106_41 e cs = .matchesText ↔ applies check_0001d21d3106_41 e cs :=
  matches_iff check_0001d21d3106_41 e cs
example : tests check_0001d21d3106_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三条（节选）　本市鼓励科学技术研究开发机构、高等学校、企业事业单位、社会组织和个人开展科学探索和技术创新，激发各类创新主体的创新动力和活力。
政策表述与事项
-/
def check_c4b09f2502ad_3 : Rule := ⟨"本市", [.encourage], .none, "科学技术研究开发机构、高等学校、企业事业单位、社会组织和个人开展科学探索和技术创新，激发各类创新主体的创新动力和活力"⟩
theorem rule_c4b09f2502ad_3 (e : Evidence) (cs : List Claim) :
    review check_c4b09f2502ad_3 e cs = .matchesText ↔ applies check_c4b09f2502ad_3 e cs :=
  matches_iff check_c4b09f2502ad_3 e cs
example : tests check_c4b09f2502ad_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十四条（节选）　本市鼓励各类创新主体通过建设国际科技创新合作平台、参与和发起国际科学技术组织或者国际科学活动等方式，参与全球科技创新合作。
政策表述与事项
-/
def check_c4b09f2502ad_34 : Rule := ⟨"本市", [.encourage], .none, "各类创新主体通过建设国际科技创新合作平台、参与和发起国际科学技术组织或者国际科学活动等方式，参与全球科技创新合作"⟩
theorem rule_c4b09f2502ad_34 (e : Evidence) (cs : List Claim) :
    review check_c4b09f2502ad_34 e cs = .matchesText ↔ applies check_c4b09f2502ad_34 e cs :=
  matches_iff check_c4b09f2502ad_34 e cs
example : tests check_c4b09f2502ad_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第七条（节选）　本市引导社会资本投入粮食生产、储备、流通、加工等领域，并依法保障其合法权益。
政策表述与事项
-/
def check_184b7bdb6999_7 : Rule := ⟨"本市", [.guide], .none, "社会资本投入粮食生产、储备、流通、加工等领域，并依法保障其合法权益"⟩
theorem rule_184b7bdb6999_7 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_7 e cs = .matchesText ↔ applies check_184b7bdb6999_7 e cs :=
  matches_iff check_184b7bdb6999_7 e cs
example : tests check_184b7bdb6999_7 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第九条（节选）　本市支持粮食仓储设施历史遗存活化利用，打造粮食安全宣传教育基地，展示粮食发展历史，促进粮食安全知识和粮食文化传播。
政策表述与事项
-/
def check_184b7bdb6999_9 : Rule := ⟨"本市", [.support], .none, "粮食仓储设施历史遗存活化利用，打造粮食安全宣传教育基地，展示粮食发展历史，促进粮食安全知识和粮食文化传播"⟩
theorem rule_184b7bdb6999_9 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_9 e cs = .matchesText ↔ applies check_184b7bdb6999_9 e cs :=
  matches_iff check_184b7bdb6999_9 e cs
example : tests check_184b7bdb6999_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十七条（节选）　本市支持使用绿色、智能、高效的农业机械，推广应用智能农机装备，推动农机农艺融合、机械化信息化融合，促进粮食生产全程机械化，提高粮食生产效率。
政策表述与事项
-/
def check_184b7bdb6999_17 : Rule := ⟨"本市", [.support], .none, "使用绿色、智能、高效的农业机械，推广应用智能农机装备，推动农机农艺融合、机械化信息化融合，促进粮食生产全程机械化，提高粮食生产效率"⟩
theorem rule_184b7bdb6999_17 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_17 e cs = .matchesText ↔ applies check_184b7bdb6999_17 e cs :=
  matches_iff check_184b7bdb6999_17 e cs
example : tests check_184b7bdb6999_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十一条（节选）　鼓励采取在途粮食质量安全监测技术等信息化手段，保障运输过程中粮食质量安全。
政策表述与事项
-/
def check_184b7bdb6999_31 : Rule := ⟨"", [.encourage], .none, "采取在途粮食质量安全监测技术等信息化手段，保障运输过程中粮食质量安全"⟩
theorem rule_184b7bdb6999_31 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_31 e cs = .matchesText ↔ applies check_184b7bdb6999_31 e cs :=
  matches_iff check_184b7bdb6999_31 e cs
example : tests check_184b7bdb6999_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十五条（节选）　本市鼓励粮食经营者与产业链上下游各类经营主体开展合作，共同攻关技术、开发市场等，实现优势互补、协同发展，提高粮食经营者市场竞争力。
政策表述与事项
-/
def check_184b7bdb6999_35 : Rule := ⟨"本市", [.encourage], .none, "粮食经营者与产业链上下游各类经营主体开展合作，共同攻关技术、开发市场等，实现优势互补、协同发展，提高粮食经营者市场竞争力"⟩
theorem rule_184b7bdb6999_35 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_35 e cs = .matchesText ↔ applies check_184b7bdb6999_35 e cs :=
  matches_iff check_184b7bdb6999_35 e cs
example : tests check_184b7bdb6999_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十六条（节选）　本市支持城郊大仓基地与粮食经营者、物流企业等有效对接，促进现代物流与粮食流通融合发展。
政策表述与事项
-/
def check_184b7bdb6999_36 : Rule := ⟨"本市", [.support], .none, "城郊大仓基地与粮食经营者、物流企业等有效对接，促进现代物流与粮食流通融合发展"⟩
theorem rule_184b7bdb6999_36 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_36 e cs = .matchesText ↔ applies check_184b7bdb6999_36 e cs :=
  matches_iff check_184b7bdb6999_36 e cs
example : tests check_184b7bdb6999_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十七条（节选）　本市引导粮食经营者创新经营服务模式，发展体验式消费、定制化服务等，拓宽销售渠道。
政策表述与事项
-/
def check_184b7bdb6999_37 : Rule := ⟨"本市", [.guide], .none, "粮食经营者创新经营服务模式，发展体验式消费、定制化服务等，拓宽销售渠道"⟩
theorem rule_184b7bdb6999_37 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_37 e cs = .matchesText ↔ applies check_184b7bdb6999_37 e cs :=
  matches_iff check_184b7bdb6999_37 e cs
example : tests check_184b7bdb6999_37 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十条（节选）　本市鼓励粮食生产经营者应用集中育秧、精量播种等技术节约粮食种子，使用高效低损收获机具，改进农机作业方式，减少粮食损失和浪费。
政策表述与事项
-/
def check_184b7bdb6999_50 : Rule := ⟨"本市", [.encourage], .none, "粮食生产经营者应用集中育秧、精量播种等技术节约粮食种子，使用高效低损收获机具，改进农机作业方式，减少粮食损失和浪费"⟩
theorem rule_184b7bdb6999_50 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_50 e cs = .matchesText ↔ applies check_184b7bdb6999_50 e cs :=
  matches_iff check_184b7bdb6999_50 e cs
example : tests check_184b7bdb6999_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十二条（节选）　本市鼓励粮食运输企业优化运输方式，推进散粮运输、集装运输、多式联运等协调发展，提高装卸效率，降低粮食运输损失损耗。
政策表述与事项
-/
def check_184b7bdb6999_52 : Rule := ⟨"本市", [.encourage], .none, "粮食运输企业优化运输方式，推进散粮运输、集装运输、多式联运等协调发展，提高装卸效率，降低粮食运输损失损耗"⟩
theorem rule_184b7bdb6999_52 (e : Evidence) (cs : List Claim) :
    review check_184b7bdb6999_52 e cs = .matchesText ↔ applies check_184b7bdb6999_52 e cs :=
  matches_iff check_184b7bdb6999_52 e cs
example : tests check_184b7bdb6999_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五条（节选）　鼓励和支持工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，以及行业协会、慈善组织、志愿者组织、老龄组织等社会组织和个人，依法开展精神卫生工作。
政策表述与事项
-/
def check_fa1fa3a5574d_5 : Rule := ⟨"", [.encourage, .support], .none, "工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，以及行业协会、慈善组织、志愿者组织、老龄组织等社会组织和个人，依法开展精神卫生工作"⟩
theorem rule_fa1fa3a5574d_5 (e : Evidence) (cs : List Claim) :
    review check_fa1fa3a5574d_5 e cs = .matchesText ↔ applies check_fa1fa3a5574d_5 e cs :=
  matches_iff check_fa1fa3a5574d_5 e cs
example : tests check_fa1fa3a5574d_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十八条（节选）　鼓励各级党组织利用红色资源开展党员理想信念教育，在红色旧址、遗址、纪念设施或者场所组织召开支部党员大会、支部委员会会议、党小组会以及上党课、开展主题党日等活动。
政策表述与事项
-/
def check_37432314a98e_28 : Rule := ⟨"", [.encourage], .none, "各级党组织利用红色资源开展党员理想信念教育，在红色旧址、遗址、纪念设施或者场所组织召开支部党员大会、支部委员会会议、党小组会以及上党课、开展主题党日等活动"⟩
theorem rule_37432314a98e_28 (e : Evidence) (cs : List Claim) :
    review check_37432314a98e_28 e cs = .matchesText ↔ applies check_37432314a98e_28 e cs :=
  matches_iff check_37432314a98e_28 e cs
example : tests check_37432314a98e_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十五条（节选）　鼓励单位和机构利用长三角区域红色资源开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动。
政策表述与事项
-/
def check_37432314a98e_45 : Rule := ⟨"", [.encourage], .none, "单位和机构利用长三角区域红色资源开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动"⟩
theorem rule_37432314a98e_45 (e : Evidence) (cs : List Claim) :
    review check_37432314a98e_45 e cs = .matchesText ↔ applies check_37432314a98e_45 e cs :=
  matches_iff check_37432314a98e_45 e cs
example : tests check_37432314a98e_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十八条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、资助、志愿服务等方式，参与红色资源传承弘扬和保护利用工作。
政策表述与事项
-/
def check_37432314a98e_48 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过捐赠、资助、志愿服务等方式，参与红色资源传承弘扬和保护利用工作"⟩
theorem rule_37432314a98e_48 (e : Evidence) (cs : List Claim) :
    review check_37432314a98e_48 e cs = .matchesText ↔ applies check_37432314a98e_48 e cs :=
  matches_iff check_37432314a98e_48 e cs
example : tests check_37432314a98e_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十九条（节选）　鼓励利用红色资源开发文化创意产品，将取得的收入用于加强红色资源传承弘扬和保护利用、藏品征集、继续投入开发等。
政策表述与事项
-/
def check_37432314a98e_49 : Rule := ⟨"", [.encourage], .none, "利用红色资源开发文化创意产品，将取得的收入用于加强红色资源传承弘扬和保护利用、藏品征集、继续投入开发等"⟩
theorem rule_37432314a98e_49 (e : Evidence) (cs : List Claim) :
    review check_37432314a98e_49 e cs = .matchesText ↔ applies check_37432314a98e_49 e cs :=
  matches_iff check_37432314a98e_49 e cs
example : tests check_37432314a98e_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十一条（节选）　鼓励各级各类学校和教育培训机构充分利用互联网、移动通讯等开放教育课程、提供优质教育资源，促进终身教育发展。
政策表述与事项
-/
def check_8d9c19d30985_21 : Rule := ⟨"", [.encourage], .none, "各级各类学校和教育培训机构充分利用互联网、移动通讯等开放教育课程、提供优质教育资源，促进终身教育发展"⟩
theorem rule_8d9c19d30985_21 (e : Evidence) (cs : List Claim) :
    review check_8d9c19d30985_21 e cs = .matchesText ↔ applies check_8d9c19d30985_21 e cs :=
  matches_iff check_8d9c19d30985_21 e cs
example : tests check_8d9c19d30985_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第九条（节选）　鼓励外国的公司、企业和其他经济组织或者个人在开发区内投资，举办外商投资企业或者采取我国法律允许的其他形式进行投资、经营。
政策表述与事项
-/
def check_7e9c7fa3b794_9 : Rule := ⟨"", [.encourage], .none, "外国的公司、企业和其他经济组织或者个人在开发区内投资，举办外商投资企业或者采取我国法律允许的其他形式进行投资、经营"⟩
theorem rule_7e9c7fa3b794_9 (e : Evidence) (cs : List Claim) :
    review check_7e9c7fa3b794_9 e cs = .matchesText ↔ applies check_7e9c7fa3b794_9 e cs :=
  matches_iff check_7e9c7fa3b794_9 e cs
example : tests check_7e9c7fa3b794_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第六条（节选）　本市支持运用现代信息技术，赋能绿色建筑数字化发展，推进绿色建筑全过程、全要素数字化转型，提升绿色建筑数字化水平。
政策表述与事项
-/
def check_83b95ecc25f1_6 : Rule := ⟨"本市", [.support], .none, "运用现代信息技术，赋能绿色建筑数字化发展，推进绿色建筑全过程、全要素数字化转型，提升绿色建筑数字化水平"⟩
theorem rule_83b95ecc25f1_6 (e : Evidence) (cs : List Claim) :
    review check_83b95ecc25f1_6 e cs = .matchesText ↔ applies check_83b95ecc25f1_6 e cs :=
  matches_iff check_83b95ecc25f1_6 e cs
example : tests check_83b95ecc25f1_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第四十七条（节选）　本市支持和引导企业参与职业学校专业规划、教材开发、教学设计、课程设置、实习实训等。
政策表述与事项
-/
def check_e2b9ecad8a81_47 : Rule := ⟨"本市", [.support, .guide], .none, "企业参与职业学校专业规划、教材开发、教学设计、课程设置、实习实训等"⟩
theorem rule_e2b9ecad8a81_47 (e : Evidence) (cs : List Claim) :
    review check_e2b9ecad8a81_47 e cs = .matchesText ↔ applies check_e2b9ecad8a81_47 e cs :=
  matches_iff check_e2b9ecad8a81_47 e cs
example : tests check_e2b9ecad8a81_47 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第七条（节选）　本市鼓励和支持船舶污染防治科学技术研究，促进科技成果转化，发挥科学技术在船舶污染防治中的支撑作用。
政策表述与事项
-/
def check_9a97b3fe4cc8_7 : Rule := ⟨"本市", [.encourage, .support], .none, "船舶污染防治科学技术研究，促进科技成果转化，发挥科学技术在船舶污染防治中的支撑作用"⟩
theorem rule_9a97b3fe4cc8_7 (e : Evidence) (cs : List Claim) :
    review check_9a97b3fe4cc8_7 e cs = .matchesText ↔ applies check_9a97b3fe4cc8_7 e cs :=
  matches_iff check_9a97b3fe4cc8_7 e cs
example : tests check_9a97b3fe4cc8_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第七条（节选）　本市支持节水新技术、新工艺、新设备、新材料的推广应用，推动节水产业发展。
政策表述与事项
-/
def check_00e95d6e8d64_7 : Rule := ⟨"本市", [.support], .none, "节水新技术、新工艺、新设备、新材料的推广应用，推动节水产业发展"⟩
theorem rule_00e95d6e8d64_7 (e : Evidence) (cs : List Claim) :
    review check_00e95d6e8d64_7 e cs = .matchesText ↔ applies check_00e95d6e8d64_7 e cs :=
  matches_iff check_00e95d6e8d64_7 e cs
example : tests check_00e95d6e8d64_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十八条（节选）　鼓励污水处理厂与用水单位开展再生水利用供需对接，再生水水价在政府统筹协调下由供需双方协商确定。
政策表述与事项
-/
def check_00e95d6e8d64_28 : Rule := ⟨"", [.encourage], .none, "污水处理厂与用水单位开展再生水利用供需对接，再生水水价在政府统筹协调下由供需双方协商确定"⟩
theorem rule_00e95d6e8d64_28 (e : Evidence) (cs : List Claim) :
    review check_00e95d6e8d64_28 e cs = .matchesText ↔ applies check_00e95d6e8d64_28 e cs :=
  matches_iff check_00e95d6e8d64_28 e cs
example : tests check_00e95d6e8d64_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七条（节选）　本市鼓励单位和个人采用节能技术和使用节能产品，提高用能效率。
政策表述与事项
-/
def check_0ed908e1adff_7 : Rule := ⟨"本市", [.encourage], .none, "单位和个人采用节能技术和使用节能产品，提高用能效率"⟩
theorem rule_0ed908e1adff_7 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_7 e cs = .matchesText ↔ applies check_0ed908e1adff_7 e cs :=
  matches_iff check_0ed908e1adff_7 e cs
example : tests check_0ed908e1adff_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第二十七条（节选）　本市鼓励用能单位以行业内能耗先进水平的量化指标为基准，调整用能结构、加快节能技术改造、强化节能管理，提高能源利用效率。
政策表述与事项
-/
def check_0ed908e1adff_27 : Rule := ⟨"本市", [.encourage], .none, "用能单位以行业内能耗先进水平的量化指标为基准，调整用能结构、加快节能技术改造、强化节能管理，提高能源利用效率"⟩
theorem rule_0ed908e1adff_27 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_27 e cs = .matchesText ↔ applies check_0ed908e1adff_27 e cs :=
  matches_iff check_0ed908e1adff_27 e cs
example : tests check_0ed908e1adff_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十二条（节选）　本市鼓励工业企业采用高效、节能的电动机、风机、锅炉、窑炉、泵类等设备，采用热电联产、余热余压利用、能量系统优化以及先进的用能检测和控制等技术。
政策表述与事项
-/
def check_0ed908e1adff_32 : Rule := ⟨"本市", [.encourage], .none, "工业企业采用高效、节能的电动机、风机、锅炉、窑炉、泵类等设备，采用热电联产、余热余压利用、能量系统优化以及先进的用能检测和控制等技术"⟩
theorem rule_0ed908e1adff_32 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_32 e cs = .matchesText ↔ applies check_0ed908e1adff_32 e cs :=
  matches_iff check_0ed908e1adff_32 e cs
example : tests check_0ed908e1adff_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十九条（节选）　本市鼓励在新建建筑和既有建筑改造中使用新型墙体材料等节能建筑材料和节能设备，推广可再生能源的利用。
政策表述与事项
-/
def check_0ed908e1adff_39 : Rule := ⟨"本市", [.encourage], .none, "在新建建筑和既有建筑改造中使用新型墙体材料等节能建筑材料和节能设备，推广可再生能源的利用"⟩
theorem rule_0ed908e1adff_39 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_39 e cs = .matchesText ↔ applies check_0ed908e1adff_39 e cs :=
  matches_iff check_0ed908e1adff_39 e cs
example : tests check_0ed908e1adff_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十条（节选）　本市支持金融机构完善节能领域的直接融资产品，拓展节能服务机构、企业节能项目的筹资渠道，降低其筹资成本。
政策表述与事项
-/
def check_0ed908e1adff_60 : Rule := ⟨"本市", [.support], .none, "金融机构完善节能领域的直接融资产品，拓展节能服务机构、企业节能项目的筹资渠道，降低其筹资成本"⟩
theorem rule_0ed908e1adff_60 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_60 e cs = .matchesText ↔ applies check_0ed908e1adff_60 e cs :=
  matches_iff check_0ed908e1adff_60 e cs
example : tests check_0ed908e1adff_60 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十二条（节选）　本市鼓励电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷。
政策表述与事项
-/
def check_0ed908e1adff_62 : Rule := ⟨"本市", [.encourage], .none, "电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷"⟩
theorem rule_0ed908e1adff_62 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_62 e cs = .matchesText ↔ applies check_0ed908e1adff_62 e cs :=
  matches_iff check_0ed908e1adff_62 e cs
example : tests check_0ed908e1adff_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十七条（节选）　本市鼓励节能服务机构提供合同能源管理服务，为委托单位的节能改造提供咨询、评估、检测、设计、运行和管理等服务。
政策表述与事项
-/
def check_0ed908e1adff_67 : Rule := ⟨"本市", [.encourage], .none, "节能服务机构提供合同能源管理服务，为委托单位的节能改造提供咨询、评估、检测、设计、运行和管理等服务"⟩
theorem rule_0ed908e1adff_67 (e : Evidence) (cs : List Claim) :
    review check_0ed908e1adff_67 e cs = .matchesText ↔ applies check_0ed908e1adff_67 e cs :=
  matches_iff check_0ed908e1adff_67 e cs
example : tests check_0ed908e1adff_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十一条（节选）　鼓励企业、科研机构、医疗卫生机构、高等学校等开展以临床价值为导向的创新研发，整合和共享资源，促进新技术的转化、推广和运用。
政策表述与事项
-/
def check_0b9a2e7e1cb4_11 : Rule := ⟨"", [.encourage], .none, "企业、科研机构、医疗卫生机构、高等学校等开展以临床价值为导向的创新研发，整合和共享资源，促进新技术的转化、推广和运用"⟩
theorem rule_0b9a2e7e1cb4_11 (e : Evidence) (cs : List Claim) :
    review check_0b9a2e7e1cb4_11 e cs = .matchesText ↔ applies check_0b9a2e7e1cb4_11 e cs :=
  matches_iff check_0b9a2e7e1cb4_11 e cs
example : tests check_0b9a2e7e1cb4_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第八条（节选）　本市支持长三角区域行业协会商会发挥资源集聚优势，通过项目对接、举办展会等方式开展区域技术、产品和服务的交流与合作，联合开展技术攻关、人才培养与市场拓展等活动，推动信息互通、资源共享、标准互认，服务长三角一体化高质量发展。
政策表述与事项
-/
def check_3795c534d58a_8 : Rule := ⟨"本市", [.support], .none, "长三角区域行业协会商会发挥资源集聚优势，通过项目对接、举办展会等方式开展区域技术、产品和服务的交流与合作，联合开展技术攻关、人才培养与市场拓展等活动，推动信息互通、资源共享、标准互认，服务长三角一体化高质量发展"⟩
theorem rule_3795c534d58a_8 (e : Evidence) (cs : List Claim) :
    review check_3795c534d58a_8 e cs = .matchesText ↔ applies check_3795c534d58a_8 e cs :=
  matches_iff check_3795c534d58a_8 e cs
example : tests check_3795c534d58a_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十九条（节选）　鼓励有条件的行业协会商会设立专业调解组织，制定行业内争议处理的规则和程序。
政策表述与资格
-/
def check_3795c534d58a_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "行业协会商会设立专业调解组织，制定行业内争议处理的规则和程序"⟩
theorem rule_3795c534d58a_29 (e : Evidence) (cs : List Claim) :
    review check_3795c534d58a_29 e cs = .matchesText ↔ applies check_3795c534d58a_29 e cs :=
  matches_iff check_3795c534d58a_29 e cs
example : tests check_3795c534d58a_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十五条（节选）　鼓励行业协会商会制定满足市场和创新需要、具有国际先进水平的团体标准，推动技术、服务标准在区域间的互认、互通、共享。
政策表述与事项
-/
def check_3795c534d58a_35 : Rule := ⟨"", [.encourage], .none, "行业协会商会制定满足市场和创新需要、具有国际先进水平的团体标准，推动技术、服务标准在区域间的互认、互通、共享"⟩
theorem rule_3795c534d58a_35 (e : Evidence) (cs : List Claim) :
    review check_3795c534d58a_35 e cs = .matchesText ↔ applies check_3795c534d58a_35 e cs :=
  matches_iff check_3795c534d58a_35 e cs
example : tests check_3795c534d58a_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十九条（节选）　鼓励行业协会商会加强从业人员职业化、专业化建设，优化年龄结构，建立与本市经济发展水平相适应的薪酬体系。
政策表述与事项
-/
def check_3795c534d58a_39 : Rule := ⟨"", [.encourage], .none, "行业协会商会加强从业人员职业化、专业化建设，优化年龄结构，建立与本市经济发展水平相适应的薪酬体系"⟩
theorem rule_3795c534d58a_39 (e : Evidence) (cs : List Claim) :
    review check_3795c534d58a_39 e cs = .matchesText ↔ applies check_3795c534d58a_39 e cs :=
  matches_iff check_3795c534d58a_39 e cs
example : tests check_3795c534d58a_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十条（节选）　本市倡导慢行优先，改善慢行交通环境，保障慢行交通通行空间。
政策表述与事项
-/
def check_6554fedcb342_10 : Rule := ⟨"本市", [.advocate], .none, "慢行优先，改善慢行交通环境，保障慢行交通通行空间"⟩
theorem rule_6554fedcb342_10 (e : Evidence) (cs : List Claim) :
    review check_6554fedcb342_10 e cs = .matchesText ↔ applies check_6554fedcb342_10 e cs :=
  matches_iff check_6554fedcb342_10 e cs
example : tests check_6554fedcb342_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十九条（节选）　鼓励医院、学校和其他企业、事业单位在满足自身停车需求的情况下，向社会公众开放其专用停车场（库）。
政策表述与事项
-/
def check_6554fedcb342_49 : Rule := ⟨"", [.encourage], .none, "医院、学校和其他企业、事业单位在满足自身停车需求的情况下，向社会公众开放其专用停车场（库）"⟩
theorem rule_6554fedcb342_49 (e : Evidence) (cs : List Claim) :
    review check_6554fedcb342_49 e cs = .matchesText ↔ applies check_6554fedcb342_49 e cs :=
  matches_iff check_6554fedcb342_49 e cs
example : tests check_6554fedcb342_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十二条（节选）　本市鼓励发展以便利、快捷为特点，以机动车常见故障排除和养护为主要内容的机动车维修服务（以下简称机动车快修）。
政策表述与事项
-/
def check_2306ce51d710_22 : Rule := ⟨"本市", [.encourage], .none, "发展以便利、快捷为特点，以机动车常见故障排除和养护为主要内容的机动车维修服务（以下简称机动车快修）"⟩
theorem rule_2306ce51d710_22 (e : Evidence) (cs : List Claim) :
    review check_2306ce51d710_22 e cs = .matchesText ↔ applies check_2306ce51d710_22 e cs :=
  matches_iff check_2306ce51d710_22 e cs
example : tests check_2306ce51d710_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第八条（节选）　本市鼓励遗体捐献行为，树立尊重捐献人的社会风尚。
政策表述与事项
-/
def check_ab8a3b0368e8_8 : Rule := ⟨"本市", [.encourage], .none, "遗体捐献行为，树立尊重捐献人的社会风尚"⟩
theorem rule_ab8a3b0368e8_8 (e : Evidence) (cs : List Claim) :
    review check_ab8a3b0368e8_8 e cs = .matchesText ↔ applies check_ab8a3b0368e8_8 e cs :=
  matches_iff check_ab8a3b0368e8_8 e cs
example : tests check_ab8a3b0368e8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十二条（节选）　鼓励依法种植、养殖非物质文化遗产代表性项目所需的天然原材料，或者开发、推广、应用相关天然原材料的替代品。
政策表述与事项
-/
def check_866ab8169fa6_22 : Rule := ⟨"", [.encourage], .none, "依法种植、养殖非物质文化遗产代表性项目所需的天然原材料，或者开发、推广、应用相关天然原材料的替代品"⟩
theorem rule_866ab8169fa6_22 (e : Evidence) (cs : List Claim) :
    review check_866ab8169fa6_22 e cs = .matchesText ↔ applies check_866ab8169fa6_22 e cs :=
  matches_iff check_866ab8169fa6_22 e cs
example : tests check_866ab8169fa6_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十六条（节选）　鼓励和支持在有效保护的基础上，通过与文化产业发展相融合等方式，合理利用非物质文化遗产代表性项目开发具有地方、民族特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_866ab8169fa6_26 : Rule := ⟨"", [.encourage, .support], .none, "在有效保护的基础上，通过与文化产业发展相融合等方式，合理利用非物质文化遗产代表性项目开发具有地方、民族特色和市场潜力的文化产品和文化服务"⟩
theorem rule_866ab8169fa6_26 (e : Evidence) (cs : List Claim) :
    review check_866ab8169fa6_26 e cs = .matchesText ↔ applies check_866ab8169fa6_26 e cs :=
  matches_iff check_866ab8169fa6_26 e cs
example : tests check_866ab8169fa6_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十一条（节选）　鼓励有条件的企业事业单位、社会组织志愿作为某项非物质文化遗产代表性项目的保护单位，享有相应的权利，承担相应的保护义务。
政策表述与资格
-/
def check_866ab8169fa6_31 : Rule := ⟨"", [.encourage], .qualification "有条件的", "企业事业单位、社会组织志愿作为某项非物质文化遗产代表性项目的保护单位，享有相应的权利，承担相应的保护义务"⟩
theorem rule_866ab8169fa6_31 (e : Evidence) (cs : List Claim) :
    review check_866ab8169fa6_31 e cs = .matchesText ↔ applies check_866ab8169fa6_31 e cs :=
  matches_iff check_866ab8169fa6_31 e cs
example : tests check_866ab8169fa6_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十二条（节选）　鼓励公民学习、传承非物质文化遗产代表性项目技艺，对表现优异的后继人才给予适当资助。
政策表述与事项
-/
def check_866ab8169fa6_42 : Rule := ⟨"", [.encourage], .none, "公民学习、传承非物质文化遗产代表性项目技艺，对表现优异的后继人才给予适当资助"⟩
theorem rule_866ab8169fa6_42 (e : Evidence) (cs : List Claim) :
    review check_866ab8169fa6_42 e cs = .matchesText ↔ applies check_866ab8169fa6_42 e cs :=
  matches_iff check_866ab8169fa6_42 e cs
example : tests check_866ab8169fa6_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十八条（节选）　鼓励单位和个人关心关爱遭受家庭暴力、监护缺失、重大家庭变故等因素影响的未成年人，以及义务教育结束后未能继续就学或者就业的未成年人。
政策表述与事项
-/
def check_861079669184_28 : Rule := ⟨"", [.encourage], .none, "单位和个人关心关爱遭受家庭暴力、监护缺失、重大家庭变故等因素影响的未成年人，以及义务教育结束后未能继续就学或者就业的未成年人"⟩
theorem rule_861079669184_28 (e : Evidence) (cs : List Claim) :
    review check_861079669184_28 e cs = .matchesText ↔ applies check_861079669184_28 e cs :=
  matches_iff check_861079669184_28 e cs
example : tests check_861079669184_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十条（节选）　本市支持食品安全新技术、新工艺的推广应用和产业技术改造升级，推动食品产业高质量发展。
政策表述与事项
-/
def check_aabc3adf7d85_10 : Rule := ⟨"本市", [.support], .none, "食品安全新技术、新工艺的推广应用和产业技术改造升级，推动食品产业高质量发展"⟩
theorem rule_aabc3adf7d85_10 (e : Evidence) (cs : List Claim) :
    review check_aabc3adf7d85_10 e cs = .matchesText ↔ applies check_aabc3adf7d85_10 e cs :=
  matches_iff check_aabc3adf7d85_10 e cs
example : tests check_aabc3adf7d85_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十八条（节选）　鼓励食品生产企业制定严于食品安全国家标准或者地方标准的企业标准，在本企业适用，并报卫生健康部门备案。
政策表述与事项
-/
def check_aabc3adf7d85_18 : Rule := ⟨"", [.encourage], .none, "食品生产企业制定严于食品安全国家标准或者地方标准的企业标准，在本企业适用，并报卫生健康部门备案"⟩
theorem rule_aabc3adf7d85_18 (e : Evidence) (cs : List Claim) :
    review check_aabc3adf7d85_18 e cs = .matchesText ↔ applies check_aabc3adf7d85_18 e cs :=
  matches_iff check_aabc3adf7d85_18 e cs
example : tests check_aabc3adf7d85_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十二条（节选）　鼓励食品、食品添加剂生产企业建立从原料采购到成品销售的全过程食品安全信息追溯体系，并与统一的食品安全信息追溯平台对接。
政策表述与事项
-/
def check_aabc3adf7d85_82 : Rule := ⟨"", [.encourage], .none, "食品、食品添加剂生产企业建立从原料采购到成品销售的全过程食品安全信息追溯体系，并与统一的食品安全信息追溯平台对接"⟩
theorem rule_aabc3adf7d85_82 (e : Evidence) (cs : List Claim) :
    review check_aabc3adf7d85_82 e cs = .matchesText ↔ applies check_aabc3adf7d85_82 e cs :=
  matches_iff check_aabc3adf7d85_82 e cs
example : tests check_aabc3adf7d85_82 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十二条（节选）　鼓励饮用水水源保护区内的企业，以及运输危险品的船舶投保有关环境污染责任保险。
政策表述与事项
-/
def check_7cffcf441d6c_22 : Rule := ⟨"", [.encourage], .none, "饮用水水源保护区内的企业，以及运输危险品的船舶投保有关环境污染责任保险"⟩
theorem rule_7cffcf441d6c_22 (e : Evidence) (cs : List Claim) :
    review check_7cffcf441d6c_22 e cs = .matchesText ↔ applies check_7cffcf441d6c_22 e cs :=
  matches_iff check_7cffcf441d6c_22 e cs
example : tests check_7cffcf441d6c_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十九条（节选）　本市鼓励、支持和引导高等学校加强产学研合作和协同创新，促进科技成果转移转化，提高高等学校对产业转型升级的贡献力。
政策表述与事项
-/
def check_5afeaa5b644d_29 : Rule := ⟨"本市", [.encourage, .support, .guide], .none, "高等学校加强产学研合作和协同创新，促进科技成果转移转化，提高高等学校对产业转型升级的贡献力"⟩
theorem rule_5afeaa5b644d_29 (e : Evidence) (cs : List Claim) :
    review check_5afeaa5b644d_29 e cs = .matchesText ↔ applies check_5afeaa5b644d_29 e cs :=
  matches_iff check_5afeaa5b644d_29 e cs
example : tests check_5afeaa5b644d_29 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十四条（节选）　本市鼓励行业组织参与制定学科专业建设和人才培养的方案和标准，定期发布人才需求预测，参与对学科专业的评估活动。
政策表述与事项
-/
def check_5afeaa5b644d_34 : Rule := ⟨"本市", [.encourage], .none, "行业组织参与制定学科专业建设和人才培养的方案和标准，定期发布人才需求预测，参与对学科专业的评估活动"⟩
theorem rule_5afeaa5b644d_34 (e : Evidence) (cs : List Claim) :
    review check_5afeaa5b644d_34 e cs = .matchesText ↔ applies check_5afeaa5b644d_34 e cs :=
  matches_iff check_5afeaa5b644d_34 e cs
example : tests check_5afeaa5b644d_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十五条（节选）　本市鼓励企业、科学研究机构、社会组织等与高等学校开展产学研合作，开展教师和科研人员的双向柔性流动，共同开展人才培养和科学研究。
政策表述与事项
-/
def check_5afeaa5b644d_35 : Rule := ⟨"本市", [.encourage], .none, "企业、科学研究机构、社会组织等与高等学校开展产学研合作，开展教师和科研人员的双向柔性流动，共同开展人才培养和科学研究"⟩
theorem rule_5afeaa5b644d_35 (e : Evidence) (cs : List Claim) :
    review check_5afeaa5b644d_35 e cs = .matchesText ↔ applies check_5afeaa5b644d_35 e cs :=
  matches_iff check_5afeaa5b644d_35 e cs
example : tests check_5afeaa5b644d_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十条（节选）　本市鼓励高等学校通过社会捐赠、政府竞争性项目经费、企业事业单位和其他社会组织的委托性项目经费、科技成果转化收益等多种渠道，筹措办学经费。
政策表述与事项
-/
def check_5afeaa5b644d_40 : Rule := ⟨"本市", [.encourage], .none, "高等学校通过社会捐赠、政府竞争性项目经费、企业事业单位和其他社会组织的委托性项目经费、科技成果转化收益等多种渠道，筹措办学经费"⟩
theorem rule_5afeaa5b644d_40 (e : Evidence) (cs : List Claim) :
    review check_5afeaa5b644d_40 e cs = .matchesText ↔ applies check_5afeaa5b644d_40 e cs :=
  matches_iff check_5afeaa5b644d_40 e cs
example : tests check_5afeaa5b644d_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十七条（节选）　本市鼓励高等学校采取措施引进高层次人才，促进国际人才高地建设。
政策表述与事项
-/
def check_5afeaa5b644d_47 : Rule := ⟨"本市", [.encourage], .none, "高等学校采取措施引进高层次人才，促进国际人才高地建设"⟩
theorem rule_5afeaa5b644d_47 (e : Evidence) (cs : List Claim) :
    review check_5afeaa5b644d_47 e cs = .matchesText ↔ applies check_5afeaa5b644d_47 e cs :=
  matches_iff check_5afeaa5b644d_47 e cs
example : tests check_5afeaa5b644d_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十四条（节选）　鼓励滨水公共空间内及相邻的交通枢纽，合理布局集商业、休闲、旅游等功能的综合体。
政策表述与事项
-/
def check_4eb9d9312d05_24 : Rule := ⟨"", [.encourage], .none, "滨水公共空间内及相邻的交通枢纽，合理布局集商业、休闲、旅游等功能的综合体"⟩
theorem rule_4eb9d9312d05_24 (e : Evidence) (cs : List Claim) :
    review check_4eb9d9312d05_24 e cs = .matchesText ↔ applies check_4eb9d9312d05_24 e cs :=
  matches_iff check_4eb9d9312d05_24 e cs
example : tests check_4eb9d9312d05_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五十条（节选）　鼓励沿岸企事业单位、社会团体和社会公众，通过成立共治平台、制定共治规约等方式，健全滨水公共空间社会共治机制，提升滨水公共空间社会共治能级。
政策表述与事项
-/
def check_4eb9d9312d05_50 : Rule := ⟨"", [.encourage], .none, "沿岸企事业单位、社会团体和社会公众，通过成立共治平台、制定共治规约等方式，健全滨水公共空间社会共治机制，提升滨水公共空间社会共治能级"⟩
theorem rule_4eb9d9312d05_50 (e : Evidence) (cs : List Claim) :
    review check_4eb9d9312d05_50 e cs = .matchesText ↔ applies check_4eb9d9312d05_50 e cs :=
  matches_iff check_4eb9d9312d05_50 e cs
example : tests check_4eb9d9312d05_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第七条（节选）　本市鼓励企业与科研单位、高等院校开展吸收与创新的联合研究、联合开发，或者联合建立技术开发机构。
政策表述与事项
-/
def check_c7d5c65f8696_7 : Rule := ⟨"本市", [.encourage], .none, "企业与科研单位、高等院校开展吸收与创新的联合研究、联合开发，或者联合建立技术开发机构"⟩
theorem rule_c7d5c65f8696_7 (e : Evidence) (cs : List Claim) :
    review check_c7d5c65f8696_7 e cs = .matchesText ↔ applies check_c7d5c65f8696_7 e cs :=
  matches_iff check_c7d5c65f8696_7 e cs
example : tests check_c7d5c65f8696_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十四条（节选）　本市支持临港新片区推进国际数据产业发展，培育发展数据经纪、数据运营、数据质量评估等新业态，建立数据跨境流动、数据合规咨询服务、政企数据融合开发等公共服务平台。
政策表述与事项
-/
def check_cfdad18b2283_34 : Rule := ⟨"本市", [.support], .none, "临港新片区推进国际数据产业发展，培育发展数据经纪、数据运营、数据质量评估等新业态，建立数据跨境流动、数据合规咨询服务、政企数据融合开发等公共服务平台"⟩
theorem rule_cfdad18b2283_34 (e : Evidence) (cs : List Claim) :
    review check_cfdad18b2283_34 e cs = .matchesText ↔ applies check_cfdad18b2283_34 e cs :=
  matches_iff check_cfdad18b2283_34 e cs
example : tests check_cfdad18b2283_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十五条（节选）　本市支持在临港新片区建立与数字贸易相关的知识产权综合服务平台、数字贸易跨境支付结算平台等公共服务平台，建设数据服务出口基地、文化产品出口基地等数字贸易领域国家级基地、数字贸易人才培养实践基地，探索推进数字贸易规则制度建设，培育国际化的数字贸易品牌。
政策表述与事项
-/
def check_cfdad18b2283_35 : Rule := ⟨"本市", [.support], .none, "在临港新片区建立与数字贸易相关的知识产权综合服务平台、数字贸易跨境支付结算平台等公共服务平台，建设数据服务出口基地、文化产品出口基地等数字贸易领域国家级基地、数字贸易人才培养实践基地，探索推进数字贸易规则制度建设，培育国际化的数字贸易品牌"⟩
theorem rule_cfdad18b2283_35 (e : Evidence) (cs : List Claim) :
    review check_cfdad18b2283_35 e cs = .matchesText ↔ applies check_cfdad18b2283_35 e cs :=
  matches_iff check_cfdad18b2283_35 e cs
example : tests check_cfdad18b2283_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十七条（节选）　鼓励区内企业开放应用场景，将人工智能创新产品和技术的应用列入研发费用的，按照国家规定实行加计扣除。
政策表述与事项
-/
def check_cfdad18b2283_37 : Rule := ⟨"", [.encourage], .none, "区内企业开放应用场景，将人工智能创新产品和技术的应用列入研发费用的，按照国家规定实行加计扣除"⟩
theorem rule_cfdad18b2283_37 (e : Evidence) (cs : List Claim) :
    review check_cfdad18b2283_37 e cs = .matchesText ↔ applies check_cfdad18b2283_37 e cs :=
  matches_iff check_cfdad18b2283_37 e cs
example : tests check_cfdad18b2283_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十五条（节选）　本市支持临港新片区推动将产生于区内的市场监管、公安、海关、海事、税务、商务、教育、金融、应急管理等领域的公共数据接入一体化信息管理服务平台，推动电子证照等各类数据资源的共享和应用。
政策表述与事项
-/
def check_cfdad18b2283_45 : Rule := ⟨"本市", [.support], .none, "临港新片区推动将产生于区内的市场监管、公安、海关、海事、税务、商务、教育、金融、应急管理等领域的公共数据接入一体化信息管理服务平台，推动电子证照等各类数据资源的共享和应用"⟩
theorem rule_cfdad18b2283_45 (e : Evidence) (cs : List Claim) :
    review check_cfdad18b2283_45 e cs = .matchesText ↔ applies check_cfdad18b2283_45 e cs :=
  matches_iff check_cfdad18b2283_45 e cs
example : tests check_cfdad18b2283_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十七条（节选）　鼓励临港新片区内企业申请国际通行的环境和能源管理体系标准认证，自愿与管委会签订高于法定要求的环境保护协议，采用先进技术和生产工艺节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_cfdad18b2283_47 : Rule := ⟨"", [.encourage], .none, "临港新片区内企业申请国际通行的环境和能源管理体系标准认证，自愿与管委会签订高于法定要求的环境保护协议，采用先进技术和生产工艺节约能源，减少污染物和温室气体排放"⟩
theorem rule_cfdad18b2283_47 (e : Evidence) (cs : List Claim) :
    review check_cfdad18b2283_47 e cs = .matchesText ↔ applies check_cfdad18b2283_47 e cs :=
  matches_iff check_cfdad18b2283_47 e cs
example : tests check_cfdad18b2283_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十二条（节选）　本市支持自贸试验区内企业提升科技创新能力，强化科技创新主体地位。
政策表述与事项
-/
def check_61edc11408c6_32 : Rule := ⟨"本市", [.support], .none, "自贸试验区内企业提升科技创新能力，强化科技创新主体地位"⟩
theorem rule_61edc11408c6_32 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_32 e cs = .matchesText ↔ applies check_61edc11408c6_32 e cs :=
  matches_iff check_61edc11408c6_32 e cs
example : tests check_61edc11408c6_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十七条（节选）　本市支持在自贸试验区实施外国人工作许可证与社会保障卡功能融合，提供外国人工作、居留并联审批等服务。
政策表述与事项
-/
def check_61edc11408c6_37 : Rule := ⟨"本市", [.support], .none, "在自贸试验区实施外国人工作许可证与社会保障卡功能融合，提供外国人工作、居留并联审批等服务"⟩
theorem rule_61edc11408c6_37 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_37 e cs = .matchesText ↔ applies check_61edc11408c6_37 e cs :=
  matches_iff check_61edc11408c6_37 e cs
example : tests check_61edc11408c6_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十条（节选）　本市支持自贸试验区按照国家规划布局，引进集成电路重大生产线项目。
政策表述与事项
-/
def check_61edc11408c6_40 : Rule := ⟨"本市", [.support], .none, "自贸试验区按照国家规划布局，引进集成电路重大生产线项目"⟩
theorem rule_61edc11408c6_40 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_40 e cs = .matchesText ↔ applies check_61edc11408c6_40 e cs :=
  matches_iff check_61edc11408c6_40 e cs
example : tests check_61edc11408c6_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十二条（节选）　本市支持自贸试验区建设人工智能产业集群，开展涵盖基础硬件、智能算力集群、高质量训练数据集与基础模型、前沿技术研究、垂直领域应用的全链条系统性布局。
政策表述与事项
-/
def check_61edc11408c6_42 : Rule := ⟨"本市", [.support], .none, "自贸试验区建设人工智能产业集群，开展涵盖基础硬件、智能算力集群、高质量训练数据集与基础模型、前沿技术研究、垂直领域应用的全链条系统性布局"⟩
theorem rule_61edc11408c6_42 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_42 e cs = .matchesText ↔ applies check_61edc11408c6_42 e cs :=
  matches_iff check_61edc11408c6_42 e cs
example : tests check_61edc11408c6_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十四条（节选）　本市支持自贸试验区构建民用航空产业创新生态，服务大飞机规模化、系列化发展，重点引育结构大部段和复合材料、机载系统、发动机、制造装备等产业链关键环节企业和项目。
政策表述与事项
-/
def check_61edc11408c6_44 : Rule := ⟨"本市", [.support], .none, "自贸试验区构建民用航空产业创新生态，服务大飞机规模化、系列化发展，重点引育结构大部段和复合材料、机载系统、发动机、制造装备等产业链关键环节企业和项目"⟩
theorem rule_61edc11408c6_44 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_44 e cs = .matchesText ↔ applies check_61edc11408c6_44 e cs :=
  matches_iff check_61edc11408c6_44 e cs
example : tests check_61edc11408c6_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十九条（节选）　本市支持自贸试验区内经营主体依据公共数据授权运营规定，开展公共数据开发利用。
政策表述与事项
-/
def check_61edc11408c6_49 : Rule := ⟨"本市", [.support], .none, "自贸试验区内经营主体依据公共数据授权运营规定，开展公共数据开发利用"⟩
theorem rule_61edc11408c6_49 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_49 e cs = .matchesText ↔ applies check_61edc11408c6_49 e cs :=
  matches_iff check_61edc11408c6_49 e cs
example : tests check_61edc11408c6_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十一条（节选）　支持在自贸试验区探索建立算法评价机制，推动算法知识产权保护。
政策表述与事项
-/
def check_61edc11408c6_51 : Rule := ⟨"", [.support], .none, "在自贸试验区探索建立算法评价机制，推动算法知识产权保护"⟩
theorem rule_61edc11408c6_51 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_51 e cs = .matchesText ↔ applies check_61edc11408c6_51 e cs :=
  matches_iff check_61edc11408c6_51 e cs
example : tests check_61edc11408c6_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十二条（节选）　本市支持数字企业依托自贸试验区开展国际数据合作，建设企业国际化数字服务园区与基地，参与跨境数据流动、数据安全等国际规则和数字技术标准的制定，提升国际化经营能力。
政策表述与事项
-/
def check_61edc11408c6_52 : Rule := ⟨"本市", [.support], .none, "数字企业依托自贸试验区开展国际数据合作，建设企业国际化数字服务园区与基地，参与跨境数据流动、数据安全等国际规则和数字技术标准的制定，提升国际化经营能力"⟩
theorem rule_61edc11408c6_52 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_52 e cs = .matchesText ↔ applies check_61edc11408c6_52 e cs :=
  matches_iff check_61edc11408c6_52 e cs
example : tests check_61edc11408c6_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十七条（节选）　鼓励自贸试验区内企业等经营主体申请国际通行的环境和能源管理体系标准认证，参与绿色低碳供应链建设试点，节约能源资源，采用先进生产工艺和技术减少污染物和温室气体排放。
政策表述与事项
-/
def check_61edc11408c6_57 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业等经营主体申请国际通行的环境和能源管理体系标准认证，参与绿色低碳供应链建设试点，节约能源资源，采用先进生产工艺和技术减少污染物和温室气体排放"⟩
theorem rule_61edc11408c6_57 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_57 e cs = .matchesText ↔ applies check_61edc11408c6_57 e cs :=
  matches_iff check_61edc11408c6_57 e cs
example : tests check_61edc11408c6_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十六条（节选）　本市支持自贸试验区的涉外公证机构、域外法律查明机构创新发展，为当事人提供专业、高效的跨境公证、域外法律查明等涉外法律服务。
政策表述与事项
-/
def check_61edc11408c6_66 : Rule := ⟨"本市", [.support], .none, "自贸试验区的涉外公证机构、域外法律查明机构创新发展，为当事人提供专业、高效的跨境公证、域外法律查明等涉外法律服务"⟩
theorem rule_61edc11408c6_66 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_66 e cs = .matchesText ↔ applies check_61edc11408c6_66 e cs :=
  matches_iff check_61edc11408c6_66 e cs
example : tests check_61edc11408c6_66 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十七条（节选）　本市支持依法设立的商事调解组织在自贸试验区按照市场化方式提供服务，加强商事调解与仲裁、公证、鉴定联动，提升商事调解服务的专业性、可及性，及时有效化解商事纠纷。
政策表述与事项
-/
def check_61edc11408c6_67 : Rule := ⟨"本市", [.support], .none, "依法设立的商事调解组织在自贸试验区按照市场化方式提供服务，加强商事调解与仲裁、公证、鉴定联动，提升商事调解服务的专业性、可及性，及时有效化解商事纠纷"⟩
theorem rule_61edc11408c6_67 (e : Evidence) (cs : List Claim) :
    review check_61edc11408c6_67 e cs = .matchesText ↔ applies check_61edc11408c6_67 e cs :=
  matches_iff check_61edc11408c6_67 e cs
example : tests check_61edc11408c6_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
