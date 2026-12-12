import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第七条（节选）　鼓励支持公民、法人和其他组织参与城乡社区治理工作。
鼓励与支持事项
-/
def check_22bdd2e2cd33_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与城乡社区治理工作"⟩
theorem rule_22bdd2e2cd33_7 (e : Evidence) (c : Claim) :
    review check_22bdd2e2cd33_7 e c = .matchesText ↔ applies check_22bdd2e2cd33_7 e c :=
  matches_iff check_22bdd2e2cd33_7 e c
example : tests check_22bdd2e2cd33_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十三条（节选）　鼓励发展沙区特色种植业、养殖业、旅游业和其他沙产业。
鼓励事项
-/
def check_97f37fe3d4c7_13 : Rule := ⟨.encourage, "", none, "发展沙区特色种植业、养殖业、旅游业和其他沙产业"⟩
theorem rule_97f37fe3d4c7_13 (e : Evidence) (c : Claim) :
    review check_97f37fe3d4c7_13 e c = .matchesText ↔ applies check_97f37fe3d4c7_13 e c :=
  matches_iff check_97f37fe3d4c7_13 e c
example : tests check_97f37fe3d4c7_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十条（节选）　鼓励政府以购买服务的方式参与绿化工作经营管护。
鼓励事项
-/
def check_97f37fe3d4c7_20 : Rule := ⟨.encourage, "", none, "政府以购买服务的方式参与绿化工作经营管护"⟩
theorem rule_97f37fe3d4c7_20 (e : Evidence) (c : Claim) :
    review check_97f37fe3d4c7_20 e c = .matchesText ↔ applies check_97f37fe3d4c7_20 e c :=
  matches_iff check_97f37fe3d4c7_20 e c
example : tests check_97f37fe3d4c7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十条（节选）　鼓励单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化。
鼓励事项
-/
def check_97f37fe3d4c7_30 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化"⟩
theorem rule_97f37fe3d4c7_30 (e : Evidence) (c : Claim) :
    review check_97f37fe3d4c7_30 e c = .matchesText ↔ applies check_97f37fe3d4c7_30 e c :=
  matches_iff check_97f37fe3d4c7_30 e c
example : tests check_97f37fe3d4c7_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过研究、展示、宣传、志愿服务等方式参与促进文化旅游融合发展工作。
鼓励事项
-/
def check_1e7beb315855_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过研究、展示、宣传、志愿服务等方式参与促进文化旅游融合发展工作"⟩
theorem rule_1e7beb315855_8 (e : Evidence) (c : Claim) :
    review check_1e7beb315855_8 e c = .matchesText ↔ applies check_1e7beb315855_8 e c :=
  matches_iff check_1e7beb315855_8 e c
example : tests check_1e7beb315855_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十三条（节选）　鼓励有条件的机关、企事业单位和其他组织免费开放停车场所、厕所。
鼓励事项
-/
def check_1e7beb315855_13 : Rule := ⟨.encourage, "", some "有条件的", "机关、企事业单位和其他组织免费开放停车场所、厕所"⟩
theorem rule_1e7beb315855_13 (e : Evidence) (c : Claim) :
    review check_1e7beb315855_13 e c = .matchesText ↔ applies check_1e7beb315855_13 e c :=
  matches_iff check_1e7beb315855_13 e c
example : tests check_1e7beb315855_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第六条（节选）　鼓励村（居）、社区将文明行为规范纳入村规民约、居民公约。
鼓励事项
-/
def check_7e072be06668_6 : Rule := ⟨.encourage, "", none, "村（居）、社区将文明行为规范纳入村规民约、居民公约"⟩
theorem rule_7e072be06668_6 (e : Evidence) (c : Claim) :
    review check_7e072be06668_6 e c = .matchesText ↔ applies check_7e072be06668_6 e c :=
  matches_iff check_7e072be06668_6 e c
example : tests check_7e072be06668_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位和其他组织利用红色文化资源开展爱国主义教育。
鼓励事项
-/
def check_5b6f965d9a34_29 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织利用红色文化资源开展爱国主义教育"⟩
theorem rule_5b6f965d9a34_29 (e : Evidence) (c : Claim) :
    review check_5b6f965d9a34_29 e c = .matchesText ↔ applies check_5b6f965d9a34_29 e c :=
  matches_iff check_5b6f965d9a34_29 e c
example : tests check_5b6f965d9a34_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第五条（节选）　鼓励将雅鲁藏布江生态保护纳入村规民约、居民公约。
鼓励事项
-/
def check_c45053ce1cc2_5 : Rule := ⟨.encourage, "", none, "将雅鲁藏布江生态保护纳入村规民约、居民公约"⟩
theorem rule_c45053ce1cc2_5 (e : Evidence) (c : Claim) :
    review check_c45053ce1cc2_5 e c = .matchesText ↔ applies check_c45053ce1cc2_5 e c :=
  matches_iff check_c45053ce1cc2_5 e c
example : tests check_c45053ce1cc2_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
