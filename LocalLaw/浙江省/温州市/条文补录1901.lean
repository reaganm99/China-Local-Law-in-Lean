import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十七条（节选）　鼓励非公有制经济组织开展合规管理建设，提升依法合规经营管理水平。
政策表述与事项
-/
def check_9fe79acee7f5_37 : Rule := ⟨"", [.encourage], .none, "非公有制经济组织开展合规管理建设，提升依法合规经营管理水平"⟩
theorem rule_9fe79acee7f5_37 (e : Evidence) (cs : List Claim) :
    review check_9fe79acee7f5_37 e cs = .matchesText ↔ applies check_9fe79acee7f5_37 e cs :=
  matches_iff check_9fe79acee7f5_37 e cs
example : tests check_9fe79acee7f5_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十九条（节选）　鼓励和引导非公有制经济组织、非公有制经济人士主动融入高质量发展建设共同富裕示范区，承担向上向善、推动共同富裕的社会责任，积极兴办社会公益实体、参与公益慈善事业、推进共建共享，让高质量发展成果惠及广大人民群众。
政策表述与事项
-/
def check_9fe79acee7f5_39 : Rule := ⟨"", [.encourage, .guide], .none, "非公有制经济组织、非公有制经济人士主动融入高质量发展建设共同富裕示范区，承担向上向善、推动共同富裕的社会责任，积极兴办社会公益实体、参与公益慈善事业、推进共建共享，让高质量发展成果惠及广大人民群众"⟩
theorem rule_9fe79acee7f5_39 (e : Evidence) (cs : List Claim) :
    review check_9fe79acee7f5_39 e cs = .matchesText ↔ applies check_9fe79acee7f5_39 e cs :=
  matches_iff check_9fe79acee7f5_39 e cs
example : tests check_9fe79acee7f5_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十一条（节选）　鼓励儿童的父母或者其他监护人参与志愿服务，协助维护学校、幼儿园周边重点地段、重点时段的交通秩序。
政策表述与事项
-/
def check_004aaa24975e_21 : Rule := ⟨"", [.encourage], .none, "儿童的父母或者其他监护人参与志愿服务，协助维护学校、幼儿园周边重点地段、重点时段的交通秩序"⟩
theorem rule_004aaa24975e_21 (e : Evidence) (cs : List Claim) :
    review check_004aaa24975e_21 e cs = .matchesText ↔ applies check_004aaa24975e_21 e cs :=
  matches_iff check_004aaa24975e_21 e cs
example : tests check_004aaa24975e_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十五条（节选）　鼓励和支持具有瓯越特色、符合儿童特点的优秀文化作品创作和家庭旅游、亲子研学产品开发以及艺术、体育等赛事活动推广，推进温州特色地域文化浸润童心、传承发扬。
政策表述与事项
-/
def check_004aaa24975e_25 : Rule := ⟨"", [.encourage, .support], .none, "具有瓯越特色、符合儿童特点的优秀文化作品创作和家庭旅游、亲子研学产品开发以及艺术、体育等赛事活动推广，推进温州特色地域文化浸润童心、传承发扬"⟩
theorem rule_004aaa24975e_25 (e : Evidence) (cs : List Claim) :
    review check_004aaa24975e_25 e cs = .matchesText ↔ applies check_004aaa24975e_25 e cs :=
  matches_iff check_004aaa24975e_25 e cs
example : tests check_004aaa24975e_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十七条（节选）　鼓励和支持高等院校、中等职业学校、企业通过组建产教融合联盟、设立产教融合实习实训站点、组织开展产教融合实训活动等方式提高产学合作协同育人能力，培养教育、儿童医学、儿童康复、婴幼儿照护等相关专业人才。
政策表述与事项
-/
def check_004aaa24975e_27 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业学校、企业通过组建产教融合联盟、设立产教融合实习实训站点、组织开展产教融合实训活动等方式提高产学合作协同育人能力，培养教育、儿童医学、儿童康复、婴幼儿照护等相关专业人才"⟩
theorem rule_004aaa24975e_27 (e : Evidence) (cs : List Claim) :
    review check_004aaa24975e_27 e cs = .matchesText ↔ applies check_004aaa24975e_27 e cs :=
  matches_iff check_004aaa24975e_27 e cs
example : tests check_004aaa24975e_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第九条（节选）　鼓励在文化娱乐、商业服务、旅游休闲等项目综合开发时，同步规划、建设全民健身设施。
政策表述与事项
-/
def check_3a8e44e9d056_9 : Rule := ⟨"", [.encourage], .none, "在文化娱乐、商业服务、旅游休闲等项目综合开发时，同步规划、建设全民健身设施"⟩
theorem rule_3a8e44e9d056_9 (e : Evidence) (cs : List Claim) :
    review check_3a8e44e9d056_9 e cs = .matchesText ↔ applies check_3a8e44e9d056_9 e cs :=
  matches_iff check_3a8e44e9d056_9 e cs
example : tests check_3a8e44e9d056_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十条（节选）　鼓励社会力量投资体育健身产业，推动全民健身与旅游、康养等产业融合发展。
政策表述与事项
-/
def check_3a8e44e9d056_30 : Rule := ⟨"", [.encourage], .none, "社会力量投资体育健身产业，推动全民健身与旅游、康养等产业融合发展"⟩
theorem rule_3a8e44e9d056_30 (e : Evidence) (cs : List Claim) :
    review check_3a8e44e9d056_30 e cs = .matchesText ↔ applies check_3a8e44e9d056_30 e cs :=
  matches_iff check_3a8e44e9d056_30 e cs
example : tests check_3a8e44e9d056_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十六条（节选）　倡导家庭阅读、亲子阅读,未成年人的父母或者其他监护人做好阅读示范和指导,培养未成年人的良好阅读习惯。
政策表述与事项
-/
def check_880459fb8959_26 : Rule := ⟨"", [.advocate], .none, "家庭阅读、亲子阅读,未成年人的父母或者其他监护人做好阅读示范和指导,培养未成年人的良好阅读习惯"⟩
theorem rule_880459fb8959_26 (e : Evidence) (cs : List Claim) :
    review check_880459fb8959_26 e cs = .matchesText ↔ applies check_880459fb8959_26 e cs :=
  matches_iff check_880459fb8959_26 e cs
example : tests check_880459fb8959_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第八条（节选）　支持农村集体经济组织、村民委员会设置居家养老服务设施，为老年人提供就近便利的居家养老服务。
政策表述与事项
-/
def check_bbae76bc49ab_8 : Rule := ⟨"", [.support], .none, "农村集体经济组织、村民委员会设置居家养老服务设施，为老年人提供就近便利的居家养老服务"⟩
theorem rule_bbae76bc49ab_8 (e : Evidence) (cs : List Claim) :
    review check_bbae76bc49ab_8 e cs = .matchesText ↔ applies check_bbae76bc49ab_8 e cs :=
  matches_iff check_bbae76bc49ab_8 e cs
example : tests check_bbae76bc49ab_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十条（节选）　鼓励和支持相关服务机构设置家庭养老床位，提供专业化居家养老照护服务。
政策表述与事项
-/
def check_bbae76bc49ab_20 : Rule := ⟨"", [.encourage, .support], .none, "相关服务机构设置家庭养老床位，提供专业化居家养老照护服务"⟩
theorem rule_bbae76bc49ab_20 (e : Evidence) (cs : List Claim) :
    review check_bbae76bc49ab_20 e cs = .matchesText ↔ applies check_bbae76bc49ab_20 e cs :=
  matches_iff check_bbae76bc49ab_20 e cs
example : tests check_bbae76bc49ab_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十六条（节选）　支持以城镇照明设施杆件为主要载体，推进城镇照明、道路交通、通信、路名路牌、监控监测等设施的杆件（支撑件）合并设置，综合利用设施配套线缆和机箱，实现多杆合一、多缆合一、多箱合一。
政策表述与事项
-/
def check_dc034aa30139_36 : Rule := ⟨"", [.support], .none, "以城镇照明设施杆件为主要载体，推进城镇照明、道路交通、通信、路名路牌、监控监测等设施的杆件（支撑件）合并设置，综合利用设施配套线缆和机箱，实现多杆合一、多缆合一、多箱合一"⟩
theorem rule_dc034aa30139_36 (e : Evidence) (cs : List Claim) :
    review check_dc034aa30139_36 e cs = .matchesText ↔ applies check_dc034aa30139_36 e cs :=
  matches_iff check_dc034aa30139_36 e cs
example : tests check_dc034aa30139_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十五条（节选）　鼓励产业链的主导民营企业提供设施设备、研发场所和专业指导，发挥其技术、人才、资金、数据等优势，推动产业链上中下游、大中小企业融通创新。
政策表述与事项
-/
def check_d245458ab8c0_25 : Rule := ⟨"", [.encourage], .none, "产业链的主导民营企业提供设施设备、研发场所和专业指导，发挥其技术、人才、资金、数据等优势，推动产业链上中下游、大中小企业融通创新"⟩
theorem rule_d245458ab8c0_25 (e : Evidence) (cs : List Claim) :
    review check_d245458ab8c0_25 e cs = .matchesText ↔ applies check_d245458ab8c0_25 e cs :=
  matches_iff check_d245458ab8c0_25 e cs
example : tests check_d245458ab8c0_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十九条（节选）　支持开展成果推介会、项目对接会、产品展销会等活动，推进民营企业科技创新成果供给与需求有效对接。
政策表述与事项
-/
def check_d245458ab8c0_29 : Rule := ⟨"", [.support], .none, "开展成果推介会、项目对接会、产品展销会等活动，推进民营企业科技创新成果供给与需求有效对接"⟩
theorem rule_d245458ab8c0_29 (e : Evidence) (cs : List Claim) :
    review check_d245458ab8c0_29 e cs = .matchesText ↔ applies check_d245458ab8c0_29 e cs :=
  matches_iff check_d245458ab8c0_29 e cs
example : tests check_d245458ab8c0_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第三十条（节选）　支持依托创新创业竞赛、职工技术创新成果评选、职业技能赛事等活动，展示群众性创新能力和成果，培育提升创新意识。
政策表述与事项
-/
def check_d245458ab8c0_30 : Rule := ⟨"", [.support], .none, "依托创新创业竞赛、职工技术创新成果评选、职业技能赛事等活动，展示群众性创新能力和成果，培育提升创新意识"⟩
theorem rule_d245458ab8c0_30 (e : Evidence) (cs : List Claim) :
    review check_d245458ab8c0_30 e cs = .matchesText ↔ applies check_d245458ab8c0_30 e cs :=
  matches_iff check_d245458ab8c0_30 e cs
example : tests check_d245458ab8c0_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第七条（节选）　鼓励单位和个人参与气候资源保护和利用，研究、挖掘与气候相关的历史和文化。
政策表述与事项
-/
def check_a4f1dc7cdb2e_7 : Rule := ⟨"", [.encourage], .none, "单位和个人参与气候资源保护和利用，研究、挖掘与气候相关的历史和文化"⟩
theorem rule_a4f1dc7cdb2e_7 (e : Evidence) (cs : List Claim) :
    review check_a4f1dc7cdb2e_7 e cs = .matchesText ↔ applies check_a4f1dc7cdb2e_7 e cs :=
  matches_iff check_a4f1dc7cdb2e_7 e cs
example : tests check_a4f1dc7cdb2e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第八条（节选）　鼓励开展气候资源保护和利用科学技术研究，应用现代信息技术提升科研能力，促进气候资源保护和利用领域的产品研发、信息服务和应用示范，推动产业化发展。
政策表述与事项
-/
def check_a4f1dc7cdb2e_8 : Rule := ⟨"", [.encourage], .none, "开展气候资源保护和利用科学技术研究，应用现代信息技术提升科研能力，促进气候资源保护和利用领域的产品研发、信息服务和应用示范，推动产业化发展"⟩
theorem rule_a4f1dc7cdb2e_8 (e : Evidence) (cs : List Claim) :
    review check_a4f1dc7cdb2e_8 e cs = .matchesText ↔ applies check_a4f1dc7cdb2e_8 e cs :=
  matches_iff check_a4f1dc7cdb2e_8 e cs
example : tests check_a4f1dc7cdb2e_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第二十四条（节选）　鼓励、支持保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力。
政策表述与事项
-/
def check_a4f1dc7cdb2e_24 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力"⟩
theorem rule_a4f1dc7cdb2e_24 (e : Evidence) (cs : List Claim) :
    review check_a4f1dc7cdb2e_24 e cs = .matchesText ↔ applies check_a4f1dc7cdb2e_24 e cs :=
  matches_iff check_a4f1dc7cdb2e_24 e cs
example : tests check_a4f1dc7cdb2e_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十条（节选）　鼓励和支持研究机构、高等院校、相关行业协会、学会、永嘉昆曲演出团体等开展永嘉昆曲表演艺术、剧种历史、发展创新等领域理论研究以及艺术评论，挖掘提炼曲牌、音律、韵白等艺术特质，形成学术理论成果，指导推动保护实践。
政策表述与事项
-/
def check_322ca1b35b72_10 : Rule := ⟨"", [.encourage, .support], .none, "研究机构、高等院校、相关行业协会、学会、永嘉昆曲演出团体等开展永嘉昆曲表演艺术、剧种历史、发展创新等领域理论研究以及艺术评论，挖掘提炼曲牌、音律、韵白等艺术特质，形成学术理论成果，指导推动保护实践"⟩
theorem rule_322ca1b35b72_10 (e : Evidence) (cs : List Claim) :
    review check_322ca1b35b72_10 e cs = .matchesText ↔ applies check_322ca1b35b72_10 e cs :=
  matches_iff check_322ca1b35b72_10 e cs
example : tests check_322ca1b35b72_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十五条（节选）　鼓励推出融合永嘉昆曲文化元素的旅游演艺项目和主题旅游线路，开发设计、生产销售永嘉昆曲文化衍生产品，并将永嘉昆曲元素融入本市其他非物质文化遗产传承传播。
政策表述与事项
-/
def check_322ca1b35b72_15 : Rule := ⟨"", [.encourage], .none, "推出融合永嘉昆曲文化元素的旅游演艺项目和主题旅游线路，开发设计、生产销售永嘉昆曲文化衍生产品，并将永嘉昆曲元素融入本市其他非物质文化遗产传承传播"⟩
theorem rule_322ca1b35b72_15 (e : Evidence) (cs : List Claim) :
    review check_322ca1b35b72_15 e cs = .matchesText ↔ applies check_322ca1b35b72_15 e cs :=
  matches_iff check_322ca1b35b72_15 e cs
example : tests check_322ca1b35b72_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十九条（节选）　鼓励和支持永嘉昆曲演出团体、代表性传承人以及优秀创作、演职人员等利用传统戏剧展演赛事、跨区域联动集训等平台和机制，开展国内外展演、艺术研讨等文化交流活动。
政策表述与事项
-/
def check_322ca1b35b72_19 : Rule := ⟨"", [.encourage, .support], .none, "永嘉昆曲演出团体、代表性传承人以及优秀创作、演职人员等利用传统戏剧展演赛事、跨区域联动集训等平台和机制，开展国内外展演、艺术研讨等文化交流活动"⟩
theorem rule_322ca1b35b72_19 (e : Evidence) (cs : List Claim) :
    review check_322ca1b35b72_19 e cs = .matchesText ↔ applies check_322ca1b35b72_19 e cs :=
  matches_iff check_322ca1b35b72_19 e cs
example : tests check_322ca1b35b72_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十一条（节选）　鼓励和支持农民专业合作社等瓯柑社会化服务组织建设，推动建立全产业链社会化服务体系。
政策表述与事项
-/
def check_0c1985eb45d7_31 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社等瓯柑社会化服务组织建设，推动建立全产业链社会化服务体系"⟩
theorem rule_0c1985eb45d7_31 (e : Evidence) (cs : List Claim) :
    review check_0c1985eb45d7_31 e cs = .matchesText ↔ applies check_0c1985eb45d7_31 e cs :=
  matches_iff check_0c1985eb45d7_31 e cs
example : tests check_0c1985eb45d7_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第九条（节选）　鼓励和支持青年乐于学习、勤于学习、善于学习，树立终身学习理念，提高终身学习能力，养成终身学习习惯。
政策表述与事项
-/
def check_6ea74613f973_9 : Rule := ⟨"", [.encourage, .support], .none, "青年乐于学习、勤于学习、善于学习，树立终身学习理念，提高终身学习能力，养成终身学习习惯"⟩
theorem rule_6ea74613f973_9 (e : Evidence) (cs : List Claim) :
    review check_6ea74613f973_9 e cs = .matchesText ↔ applies check_6ea74613f973_9 e cs :=
  matches_iff check_6ea74613f973_9 e cs
example : tests check_6ea74613f973_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十八条（节选）　鼓励普通高等学校、职业学校、投融资机构、科研机构、行业领军企业等单位建设专业孵化载体，为青年初创企业提供创业服务或者低成本的生产经营场所。
政策表述与事项
-/
def check_6ea74613f973_18 : Rule := ⟨"", [.encourage], .none, "普通高等学校、职业学校、投融资机构、科研机构、行业领军企业等单位建设专业孵化载体，为青年初创企业提供创业服务或者低成本的生产经营场所"⟩
theorem rule_6ea74613f973_18 (e : Evidence) (cs : List Claim) :
    review check_6ea74613f973_18 e cs = .matchesText ↔ applies check_6ea74613f973_18 e cs :=
  matches_iff check_6ea74613f973_18 e cs
example : tests check_6ea74613f973_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
