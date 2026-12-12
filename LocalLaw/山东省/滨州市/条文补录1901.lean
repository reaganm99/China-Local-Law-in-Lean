import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十一条（节选）　鼓励和支持吕剧对外文化交流，提升吕剧的影响力。
政策表述与事项
-/
def check_a942eebba908_21 : Rule := ⟨"", [.encourage, .support], .none, "吕剧对外文化交流，提升吕剧的影响力"⟩
theorem rule_a942eebba908_21 (e : Evidence) (cs : List Claim) :
    review check_a942eebba908_21 e cs = .matchesText ↔ applies check_a942eebba908_21 e cs :=
  matches_iff check_a942eebba908_21 e cs
example : tests check_a942eebba908_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十二条（节选）　鼓励和支持吕剧院团创作适合线上观演的吕剧动漫和影视作品，建设在线剧院、数字剧场，发展吕剧演播新业态。
政策表述与事项
-/
def check_a942eebba908_22 : Rule := ⟨"", [.encourage, .support], .none, "吕剧院团创作适合线上观演的吕剧动漫和影视作品，建设在线剧院、数字剧场，发展吕剧演播新业态"⟩
theorem rule_a942eebba908_22 (e : Evidence) (cs : List Claim) :
    review check_a942eebba908_22 e cs = .matchesText ↔ applies check_a942eebba908_22 e cs :=
  matches_iff check_a942eebba908_22 e cs
example : tests check_a942eebba908_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十三条（节选）　鼓励公民、法人和其他组织在有效保护、合理利用吕剧的基础上，开发具有地方特色和市场潜力的吕剧文化产品和文化服务。
政策表述与事项
-/
def check_a942eebba908_23 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护、合理利用吕剧的基础上，开发具有地方特色和市场潜力的吕剧文化产品和文化服务"⟩
theorem rule_a942eebba908_23 (e : Evidence) (cs : List Claim) :
    review check_a942eebba908_23 e cs = .matchesText ↔ applies check_a942eebba908_23 e cs :=
  matches_iff check_a942eebba908_23 e cs
example : tests check_a942eebba908_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十条（节选）　鼓励冬枣生产经营者采取租赁、互换、股份合作等土地经营权流转方式，集约利用土地，推进规模化种植。
政策表述与事项
-/
def check_e613b7ffa3e3_10 : Rule := ⟨"", [.encourage], .none, "冬枣生产经营者采取租赁、互换、股份合作等土地经营权流转方式，集约利用土地，推进规模化种植"⟩
theorem rule_e613b7ffa3e3_10 (e : Evidence) (cs : List Claim) :
    review check_e613b7ffa3e3_10 e cs = .matchesText ↔ applies check_e613b7ffa3e3_10 e cs :=
  matches_iff check_e613b7ffa3e3_10 e cs
example : tests check_e613b7ffa3e3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十七条（节选）　鼓励和支持冬枣品牌持有者参加品牌价值评估、展销会、博览会、推介会等活动，宣传自有冬枣品牌。
政策表述与事项
-/
def check_e613b7ffa3e3_17 : Rule := ⟨"", [.encourage, .support], .none, "冬枣品牌持有者参加品牌价值评估、展销会、博览会、推介会等活动，宣传自有冬枣品牌"⟩
theorem rule_e613b7ffa3e3_17 (e : Evidence) (cs : List Claim) :
    review check_e613b7ffa3e3_17 e cs = .matchesText ↔ applies check_e613b7ffa3e3_17 e cs :=
  matches_iff check_e613b7ffa3e3_17 e cs
example : tests check_e613b7ffa3e3_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十四条（节选）　鼓励和支持冬枣全产业链与物联网、人工智能、区块链等新一代信息技术融合，激发发展活力。
政策表述与事项
-/
def check_e613b7ffa3e3_34 : Rule := ⟨"", [.encourage, .support], .none, "冬枣全产业链与物联网、人工智能、区块链等新一代信息技术融合，激发发展活力"⟩
theorem rule_e613b7ffa3e3_34 (e : Evidence) (cs : List Claim) :
    review check_e613b7ffa3e3_34 e cs = .matchesText ↔ applies check_e613b7ffa3e3_34 e cs :=
  matches_iff check_e613b7ffa3e3_34 e cs
example : tests check_e613b7ffa3e3_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十五条（节选）　鼓励和支持冬枣生产经营者采取直采直销、连锁经营、精细化定制等方式，拓宽冬枣及其制品销售渠道。
政策表述与事项
-/
def check_e613b7ffa3e3_35 : Rule := ⟨"", [.encourage, .support], .none, "冬枣生产经营者采取直采直销、连锁经营、精细化定制等方式，拓宽冬枣及其制品销售渠道"⟩
theorem rule_e613b7ffa3e3_35 (e : Evidence) (cs : List Claim) :
    review check_e613b7ffa3e3_35 e cs = .matchesText ↔ applies check_e613b7ffa3e3_35 e cs :=
  matches_iff check_e613b7ffa3e3_35 e cs
example : tests check_e613b7ffa3e3_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十九条（节选）　支持有条件的大中专院（职）校开设冬枣相关专业（课程），培育冬枣产业人才。
政策表述与资格
-/
def check_e613b7ffa3e3_39 : Rule := ⟨"", [.support], .qualification "有条件的", "大中专院（职）校开设冬枣相关专业（课程），培育冬枣产业人才"⟩
theorem rule_e613b7ffa3e3_39 (e : Evidence) (cs : List Claim) :
    review check_e613b7ffa3e3_39 e cs = .matchesText ↔ applies check_e613b7ffa3e3_39 e cs :=
  matches_iff check_e613b7ffa3e3_39 e cs
example : tests check_e613b7ffa3e3_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第六条（节选）　鼓励单位和个人通过投资捐资、认建认养、绿地冠名、志愿服务等形式，参与城市绿地的建设、保护和管理工作。
政策表述与事项
-/
def check_2047fc9d98bc_6 : Rule := ⟨"", [.encourage], .none, "单位和个人通过投资捐资、认建认养、绿地冠名、志愿服务等形式，参与城市绿地的建设、保护和管理工作"⟩
theorem rule_2047fc9d98bc_6 (e : Evidence) (cs : List Claim) :
    review check_2047fc9d98bc_6 e cs = .matchesText ↔ applies check_2047fc9d98bc_6 e cs :=
  matches_iff check_2047fc9d98bc_6 e cs
example : tests check_2047fc9d98bc_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十九条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
政策表述与事项
-/
def check_381d90849260_19 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_381d90849260_19 (e : Evidence) (cs : List Claim) :
    review check_381d90849260_19 e cs = .matchesText ↔ applies check_381d90849260_19 e cs :=
  matches_iff check_381d90849260_19 e cs
example : tests check_381d90849260_19 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十条（节选）　鼓励单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对社会弱势群体提供帮助。
政策表述与事项
-/
def check_381d90849260_20 : Rule := ⟨"", [.encourage], .none, "单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对社会弱势群体提供帮助"⟩
theorem rule_381d90849260_20 (e : Evidence) (cs : List Claim) :
    review check_381d90849260_20 e cs = .matchesText ↔ applies check_381d90849260_20 e cs :=
  matches_iff check_381d90849260_20 e cs
example : tests check_381d90849260_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十二条（节选）　鼓励海洋牧场经营者拓展海洋牧场功能，建设生产、观光、垂钓、娱乐、文化、科普等融合发展的现代化海洋牧场。
政策表述与事项
-/
def check_32e6baa2528e_12 : Rule := ⟨"", [.encourage], .none, "海洋牧场经营者拓展海洋牧场功能，建设生产、观光、垂钓、娱乐、文化、科普等融合发展的现代化海洋牧场"⟩
theorem rule_32e6baa2528e_12 (e : Evidence) (cs : List Claim) :
    review check_32e6baa2528e_12 e cs = .matchesText ↔ applies check_32e6baa2528e_12 e cs :=
  matches_iff check_32e6baa2528e_12 e cs
example : tests check_32e6baa2528e_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十九条（节选）　鼓励有条件的海洋牧场经营者配备在线监测系统，开展人工鱼礁区生态环境监测和渔业资源调查，及时掌握礁区环境和资源变化情况。
政策表述与资格
-/
def check_32e6baa2528e_19 : Rule := ⟨"", [.encourage], .qualification "有条件的", "海洋牧场经营者配备在线监测系统，开展人工鱼礁区生态环境监测和渔业资源调查，及时掌握礁区环境和资源变化情况"⟩
theorem rule_32e6baa2528e_19 (e : Evidence) (cs : List Claim) :
    review check_32e6baa2528e_19 e cs = .matchesText ↔ applies check_32e6baa2528e_19 e cs :=
  matches_iff check_32e6baa2528e_19 e cs
example : tests check_32e6baa2528e_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第七条（节选）　支持党员、村民代表、居民代表、物业服务人员、心理咨询师及志愿者等人员组成网格服务团队，协助网格员做好网格化服务管理工作。
政策表述与事项
-/
def check_bdce0a67b747_7 : Rule := ⟨"", [.support], .none, "党员、村民代表、居民代表、物业服务人员、心理咨询师及志愿者等人员组成网格服务团队，协助网格员做好网格化服务管理工作"⟩
theorem rule_bdce0a67b747_7 (e : Evidence) (cs : List Claim) :
    review check_bdce0a67b747_7 e cs = .matchesText ↔ applies check_bdce0a67b747_7 e cs :=
  matches_iff check_bdce0a67b747_7 e cs
example : tests check_bdce0a67b747_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
