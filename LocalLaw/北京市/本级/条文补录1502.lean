import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十四条（节选）　鼓励非食用农产品生产使用再生水；
鼓励事项
-/
def check_a06122e15e49_34 : Rule := ⟨.encourage, "", none, "非食用农产品生产使用再生水"⟩
theorem rule_a06122e15e49_34 (e : Evidence) (c : Claim) :
    review check_a06122e15e49_34 e c = .matchesText ↔ applies check_a06122e15e49_34 e c :=
  matches_iff check_a06122e15e49_34 e c
example : tests check_a06122e15e49_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十五条（节选）　鼓励已建成的工程项目补建雨水收集利用设施。
鼓励事项
-/
def check_a06122e15e49_45 : Rule := ⟨.encourage, "", none, "已建成的工程项目补建雨水收集利用设施"⟩
theorem rule_a06122e15e49_45 (e : Evidence) (c : Claim) :
    review check_a06122e15e49_45 e c = .matchesText ↔ applies check_a06122e15e49_45 e c :=
  matches_iff check_a06122e15e49_45 e c
example : tests check_a06122e15e49_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第七条（节选）　本市鼓励单位和个人向见义勇为基金会捐赠。
鼓励事项
-/
def check_3a47361a5cba_7 : Rule := ⟨.encourage, "本市", none, "单位和个人向见义勇为基金会捐赠"⟩
theorem rule_3a47361a5cba_7 (e : Evidence) (c : Claim) :
    review check_3a47361a5cba_7 e c = .matchesText ↔ applies check_3a47361a5cba_7 e c :=
  matches_iff check_3a47361a5cba_7 e c
example : tests check_3a47361a5cba_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十一条（节选）　鼓励医学科研机构、高等院校和医疗机构开展医疗急救技术方法、设施设备等研究和急诊医学相关研究；
鼓励事项
-/
def check_07bdbb0617bb_11 : Rule := ⟨.encourage, "", none, "医学科研机构、高等院校和医疗机构开展医疗急救技术方法、设施设备等研究和急诊医学相关研究"⟩
theorem rule_07bdbb0617bb_11 (e : Evidence) (c : Claim) :
    review check_07bdbb0617bb_11 e c = .matchesText ↔ applies check_07bdbb0617bb_11 e c :=
  matches_iff check_07bdbb0617bb_11 e c
example : tests check_07bdbb0617bb_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十四条（节选）　鼓励医学行业协会、医学科研机构、医疗机构等具备专业能力的组织开展社会医疗急救培训活动。
鼓励事项
-/
def check_07bdbb0617bb_44 : Rule := ⟨.encourage, "", none, "医学行业协会、医学科研机构、医疗机构等具备专业能力的组织开展社会医疗急救培训活动"⟩
theorem rule_07bdbb0617bb_44 (e : Evidence) (c : Claim) :
    review check_07bdbb0617bb_44 e c = .matchesText ↔ applies check_07bdbb0617bb_44 e c :=
  matches_iff check_07bdbb0617bb_44 e c
example : tests check_07bdbb0617bb_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十八条（节选）　鼓励停车和充电设施一体化建设。
鼓励事项
-/
def check_3b6d4c5db074_28 : Rule := ⟨.encourage, "", none, "停车和充电设施一体化建设"⟩
theorem rule_3b6d4c5db074_28 (e : Evidence) (c : Claim) :
    review check_3b6d4c5db074_28 e c = .matchesText ↔ applies check_3b6d4c5db074_28 e c :=
  matches_iff check_3b6d4c5db074_28 e c
example : tests check_3b6d4c5db074_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十条（节选）　本市鼓励和支持在非物质文化遗产保护领域开展国内外的合作与交流。
鼓励与支持事项
-/
def check_b5d83e6244aa_10 : Rule := ⟨.both, "本市", none, "在非物质文化遗产保护领域开展国内外的合作与交流"⟩
theorem rule_b5d83e6244aa_10 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_10 e c = .matchesText ↔ applies check_b5d83e6244aa_10 e c :=
  matches_iff check_b5d83e6244aa_10 e c
example : tests check_b5d83e6244aa_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十一条（节选）　本市鼓励和支持公民、法人和其他组织依法参与非物质文化遗产保护、保存工作。
鼓励与支持事项
-/
def check_b5d83e6244aa_11 : Rule := ⟨.both, "本市", none, "公民、法人和其他组织依法参与非物质文化遗产保护、保存工作"⟩
theorem rule_b5d83e6244aa_11 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_11 e c = .matchesText ↔ applies check_b5d83e6244aa_11 e c :=
  matches_iff check_b5d83e6244aa_11 e c
example : tests check_b5d83e6244aa_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十九条（节选）　鼓励依法种植、养殖与代表性项目密切相关的植物、动物。
鼓励事项
-/
def check_b5d83e6244aa_39 : Rule := ⟨.encourage, "", none, "依法种植、养殖与代表性项目密切相关的植物、动物"⟩
theorem rule_b5d83e6244aa_39 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_39 e c = .matchesText ↔ applies check_b5d83e6244aa_39 e c :=
  matches_iff check_b5d83e6244aa_39 e c
example : tests check_b5d83e6244aa_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十六条（节选）　本市鼓励行业协会等社会组织、项目保护单位在社区开展非物质文化遗产宣传、展示、交流等活动。
鼓励事项
-/
def check_b5d83e6244aa_46 : Rule := ⟨.encourage, "本市", none, "行业协会等社会组织、项目保护单位在社区开展非物质文化遗产宣传、展示、交流等活动"⟩
theorem rule_b5d83e6244aa_46 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_46 e c = .matchesText ↔ applies check_b5d83e6244aa_46 e c :=
  matches_iff check_b5d83e6244aa_46 e c
example : tests check_b5d83e6244aa_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十条（节选）　本市鼓励旅游业经营者利用非物质文化遗产资源开发旅游线路、旅游项目和旅游商品。
鼓励事项
-/
def check_b5d83e6244aa_50 : Rule := ⟨.encourage, "本市", none, "旅游业经营者利用非物质文化遗产资源开发旅游线路、旅游项目和旅游商品"⟩
theorem rule_b5d83e6244aa_50 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_50 e c = .matchesText ↔ applies check_b5d83e6244aa_50 e c :=
  matches_iff check_b5d83e6244aa_50 e c
example : tests check_b5d83e6244aa_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十四条（节选）　本市支持非物质文化遗产相关行业组织依法为代表性传承人、项目保护单位的知识产权保护提供指导、咨询、信息等服务。
支持事项
-/
def check_b5d83e6244aa_54 : Rule := ⟨.support, "本市", none, "非物质文化遗产相关行业组织依法为代表性传承人、项目保护单位的知识产权保护提供指导、咨询、信息等服务"⟩
theorem rule_b5d83e6244aa_54 (e : Evidence) (c : Claim) :
    review check_b5d83e6244aa_54 e c = .matchesText ↔ applies check_b5d83e6244aa_54 e c :=
  matches_iff check_b5d83e6244aa_54 e c
example : tests check_b5d83e6244aa_54 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第三条（节选）　本市鼓励国内外企业事业单位、其他经济组织和个人（以下统称投资者）在开发区投资兴办高新技术企业、先进技术企业和产品出口企业。
鼓励事项
-/
def check_a4db9d566f2a_3 : Rule := ⟨.encourage, "本市", none, "国内外企业事业单位、其他经济组织和个人（以下统称投资者）在开发区投资兴办高新技术企业、先进技术企业和产品出口企业"⟩
theorem rule_a4db9d566f2a_3 (e : Evidence) (c : Claim) :
    review check_a4db9d566f2a_3 e c = .matchesText ↔ applies check_a4db9d566f2a_3 e c :=
  matches_iff check_a4db9d566f2a_3 e c
example : tests check_a4db9d566f2a_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
