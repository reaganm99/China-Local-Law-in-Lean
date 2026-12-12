import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第七条（节选）　鼓励和支持自然人、法人和其他组织通过文艺创作、项目补助、提供设施、设立基金、成立机构、学术研究等形式，参与传统地方戏剧保护、研究、推介、展示、传播等活动。
政策表述与事项
-/
def check_4b4f180cab7f_7 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和其他组织通过文艺创作、项目补助、提供设施、设立基金、成立机构、学术研究等形式，参与传统地方戏剧保护、研究、推介、展示、传播等活动"⟩
theorem rule_4b4f180cab7f_7 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_7 e cs = .matchesText ↔ applies check_4b4f180cab7f_7 e cs :=
  matches_iff check_4b4f180cab7f_7 e cs
example : tests check_4b4f180cab7f_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第九条（节选）　鼓励依法成立传统地方戏剧相关行业组织，研究、挖掘、宣传传统地方戏剧的历史文化内涵，依法开展行业服务、加强行业自律、维护行业合法权益。
政策表述与事项
-/
def check_4b4f180cab7f_9 : Rule := ⟨"", [.encourage], .none, "依法成立传统地方戏剧相关行业组织，研究、挖掘、宣传传统地方戏剧的历史文化内涵，依法开展行业服务、加强行业自律、维护行业合法权益"⟩
theorem rule_4b4f180cab7f_9 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_9 e cs = .matchesText ↔ applies check_4b4f180cab7f_9 e cs :=
  matches_iff check_4b4f180cab7f_9 e cs
example : tests check_4b4f180cab7f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十二条（节选）　鼓励和支持自然人、法人和其他组织参与抢救保护工作，依法保护相关知识产权等合法权益。
政策表述与事项
-/
def check_4b4f180cab7f_12 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和其他组织参与抢救保护工作，依法保护相关知识产权等合法权益"⟩
theorem rule_4b4f180cab7f_12 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_12 e cs = .matchesText ↔ applies check_4b4f180cab7f_12 e cs :=
  matches_iff check_4b4f180cab7f_12 e cs
example : tests check_4b4f180cab7f_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十八条（节选）　鼓励和支持自然人、法人和其他组织依法合理利用传统地方戏剧文化资源，开发文化产品，提供文化服务。
政策表述与事项
-/
def check_4b4f180cab7f_28 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和其他组织依法合理利用传统地方戏剧文化资源，开发文化产品，提供文化服务"⟩
theorem rule_4b4f180cab7f_28 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_28 e cs = .matchesText ↔ applies check_4b4f180cab7f_28 e cs :=
  matches_iff check_4b4f180cab7f_28 e cs
example : tests check_4b4f180cab7f_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十九条（节选）　鼓励文联、作协、艺术创作研究中心、戏剧院（团、班）、高等院校、民间文艺社团、专家学者等，挖掘、记录、整理和研究传统地方戏剧，开展传统地方戏剧著书立作、影视创作等工作。
政策表述与事项
-/
def check_4b4f180cab7f_29 : Rule := ⟨"", [.encourage], .none, "文联、作协、艺术创作研究中心、戏剧院（团、班）、高等院校、民间文艺社团、专家学者等，挖掘、记录、整理和研究传统地方戏剧，开展传统地方戏剧著书立作、影视创作等工作"⟩
theorem rule_4b4f180cab7f_29 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_29 e cs = .matchesText ↔ applies check_4b4f180cab7f_29 e cs :=
  matches_iff check_4b4f180cab7f_29 e cs
example : tests check_4b4f180cab7f_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十一条（节选）　鼓励和支持地方戏剧院（团、班）与旅游景区（点）合作，开展传统地方戏剧演出、展示等活动，促进文化与旅游融合发展。
政策表述与事项
-/
def check_4b4f180cab7f_31 : Rule := ⟨"", [.encourage, .support], .none, "地方戏剧院（团、班）与旅游景区（点）合作，开展传统地方戏剧演出、展示等活动，促进文化与旅游融合发展"⟩
theorem rule_4b4f180cab7f_31 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_31 e cs = .matchesText ↔ applies check_4b4f180cab7f_31 e cs :=
  matches_iff check_4b4f180cab7f_31 e cs
example : tests check_4b4f180cab7f_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十四条（节选）　鼓励和支持各类学校将传统地方戏剧纳入校本教材，成立戏剧社团，开设兴趣班（课），并与地方戏剧院（团、班）合作开展校园戏剧普及活动。
政策表述与事项
-/
def check_4b4f180cab7f_34 : Rule := ⟨"", [.encourage, .support], .none, "各类学校将传统地方戏剧纳入校本教材，成立戏剧社团，开设兴趣班（课），并与地方戏剧院（团、班）合作开展校园戏剧普及活动"⟩
theorem rule_4b4f180cab7f_34 (e : Evidence) (cs : List Claim) :
    review check_4b4f180cab7f_34 e cs = .matchesText ↔ applies check_4b4f180cab7f_34 e cs :=
  matches_iff check_4b4f180cab7f_34 e cs
example : tests check_4b4f180cab7f_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十三条（节选）　鼓励开展城市景观风貌保护科学技术研究，推广、应用先进技术，提高城市景观风貌保护智能化、信息化水平。
政策表述与事项
-/
def check_cff42ec3936d_13 : Rule := ⟨"", [.encourage], .none, "开展城市景观风貌保护科学技术研究，推广、应用先进技术，提高城市景观风貌保护智能化、信息化水平"⟩
theorem rule_cff42ec3936d_13 (e : Evidence) (cs : List Claim) :
    review check_cff42ec3936d_13 e cs = .matchesText ↔ applies check_cff42ec3936d_13 e cs :=
  matches_iff check_cff42ec3936d_13 e cs
example : tests check_cff42ec3936d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第七条（节选）　鼓励、支持环境卫生的科学技术研究，推广、运用先进技术，提高城镇环境卫生管理水平。
政策表述与事项
-/
def check_421bb1e539e8_7 : Rule := ⟨"", [.encourage, .support], .none, "环境卫生的科学技术研究，推广、运用先进技术，提高城镇环境卫生管理水平"⟩
theorem rule_421bb1e539e8_7 (e : Evidence) (cs : List Claim) :
    review check_421bb1e539e8_7 e cs = .matchesText ↔ applies check_421bb1e539e8_7 e cs :=
  matches_iff check_421bb1e539e8_7 e cs
example : tests check_421bb1e539e8_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第三十二条（节选）　鼓励车站、公园、广场等公共场所和公共交通工具经营管理者，利用自身广告设施、广告介质传播文明行为，营造文明向上的社会氛围。
政策表述与事项
-/
def check_8d200477b451_32 : Rule := ⟨"", [.encourage], .none, "车站、公园、广场等公共场所和公共交通工具经营管理者，利用自身广告设施、广告介质传播文明行为，营造文明向上的社会氛围"⟩
theorem rule_8d200477b451_32 (e : Evidence) (cs : List Claim) :
    review check_8d200477b451_32 e cs = .matchesText ↔ applies check_8d200477b451_32 e cs :=
  matches_iff check_8d200477b451_32 e cs
example : tests check_8d200477b451_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第三十五条（节选）　鼓励国家机关、企业事业单位、社会组织将文明行为规范纳入职业规范要求，对其职工、会员做出的具有示范表率作用的文明行为进行表扬、奖励。
政策表述与事项
-/
def check_8d200477b451_35 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、社会组织将文明行为规范纳入职业规范要求，对其职工、会员做出的具有示范表率作用的文明行为进行表扬、奖励"⟩
theorem rule_8d200477b451_35 (e : Evidence) (cs : List Claim) :
    review check_8d200477b451_35 e cs = .matchesText ↔ applies check_8d200477b451_35 e cs :=
  matches_iff check_8d200477b451_35 e cs
example : tests check_8d200477b451_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第七条（节选）　鼓励朱德纪念地所在地村民委员会将纪念地保护、风貌管控等内容纳入村规民约，并协助做好朱德纪念地的保护工作。
政策表述与事项
-/
def check_2e0867b974c7_7 : Rule := ⟨"", [.encourage], .none, "朱德纪念地所在地村民委员会将纪念地保护、风貌管控等内容纳入村规民约，并协助做好朱德纪念地的保护工作"⟩
theorem rule_2e0867b974c7_7 (e : Evidence) (cs : List Claim) :
    review check_2e0867b974c7_7 e cs = .matchesText ↔ applies check_2e0867b974c7_7 e cs :=
  matches_iff check_2e0867b974c7_7 e cs
example : tests check_2e0867b974c7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第四条（节选）　鼓励社区内的机关、企事业单位、社会组织、志愿者依法参与物业服务活动，共同构建和谐社区。
政策表述与事项
-/
def check_9f4dbcbcf9e2_4 : Rule := ⟨"", [.encourage], .none, "社区内的机关、企事业单位、社会组织、志愿者依法参与物业服务活动，共同构建和谐社区"⟩
theorem rule_9f4dbcbcf9e2_4 (e : Evidence) (cs : List Claim) :
    review check_9f4dbcbcf9e2_4 e cs = .matchesText ↔ applies check_9f4dbcbcf9e2_4 e cs :=
  matches_iff check_9f4dbcbcf9e2_4 e cs
example : tests check_9f4dbcbcf9e2_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十五条（节选）　鼓励物业服务人依法提供维修、家政、养老、托幼、文化、健康等便民服务和特约服务，并与业主协商确定合理服务价格，在物业服务区域内显著位置公示。
政策表述与事项
-/
def check_9f4dbcbcf9e2_35 : Rule := ⟨"", [.encourage], .none, "物业服务人依法提供维修、家政、养老、托幼、文化、健康等便民服务和特约服务，并与业主协商确定合理服务价格，在物业服务区域内显著位置公示"⟩
theorem rule_9f4dbcbcf9e2_35 (e : Evidence) (cs : List Claim) :
    review check_9f4dbcbcf9e2_35 e cs = .matchesText ↔ applies check_9f4dbcbcf9e2_35 e cs :=
  matches_iff check_9f4dbcbcf9e2_35 e cs
example : tests check_9f4dbcbcf9e2_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第十八条（节选）　倡导单位、家庭和个人践行绿色低碳生产生活方式，减少一次性用品、塑料制品使用，推广使用可循环、易回收、可降解、可替代产品，通过买卖、租赁、互换、赠与、出借等方式，促进闲置物品再利用。
政策表述与事项
-/
def check_5c8363c90964_18 : Rule := ⟨"", [.advocate], .none, "单位、家庭和个人践行绿色低碳生产生活方式，减少一次性用品、塑料制品使用，推广使用可循环、易回收、可降解、可替代产品，通过买卖、租赁、互换、赠与、出借等方式，促进闲置物品再利用"⟩
theorem rule_5c8363c90964_18 (e : Evidence) (cs : List Claim) :
    review check_5c8363c90964_18 e cs = .matchesText ↔ applies check_5c8363c90964_18 e cs :=
  matches_iff check_5c8363c90964_18 e cs
example : tests check_5c8363c90964_18 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十九条（节选）　鼓励编辑出版红色资源通俗读物和宣传资料，推动红色资源宣传进机关、进学校、进社区、进乡村、进企业、进单位等。
政策表述与事项
-/
def check_fc50e20508c1_29 : Rule := ⟨"", [.encourage], .none, "编辑出版红色资源通俗读物和宣传资料，推动红色资源宣传进机关、进学校、进社区、进乡村、进企业、进单位等"⟩
theorem rule_fc50e20508c1_29 (e : Evidence) (cs : List Claim) :
    review check_fc50e20508c1_29 e cs = .matchesText ↔ applies check_fc50e20508c1_29 e cs :=
  matches_iff check_fc50e20508c1_29 e cs
example : tests check_fc50e20508c1_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十五条（节选）　鼓励档案馆、博物馆、纪念馆、科技馆、方志馆、图书馆等收藏研究单位开展红色资源保护传承的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作。
政策表述与事项
-/
def check_fc50e20508c1_35 : Rule := ⟨"", [.encourage], .none, "档案馆、博物馆、纪念馆、科技馆、方志馆、图书馆等收藏研究单位开展红色资源保护传承的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作"⟩
theorem rule_fc50e20508c1_35 (e : Evidence) (cs : List Claim) :
    review check_fc50e20508c1_35 e cs = .matchesText ↔ applies check_fc50e20508c1_35 e cs :=
  matches_iff check_fc50e20508c1_35 e cs
example : tests check_fc50e20508c1_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
