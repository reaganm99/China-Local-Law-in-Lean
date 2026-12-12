import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第七条（节选）　鼓励公民、法人和其他组织以捐赠、赞助、志愿者服务等多种方式参与乡村清洁工作。
鼓励事项
-/
def check_c0b764f00d2f_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以捐赠、赞助、志愿者服务等多种方式参与乡村清洁工作"⟩
theorem rule_c0b764f00d2f_7 (e : Evidence) (c : Claim) :
    review check_c0b764f00d2f_7 e c = .matchesText ↔ applies check_c0b764f00d2f_7 e c :=
  matches_iff check_c0b764f00d2f_7 e c
example : tests check_c0b764f00d2f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十六条（节选）　鼓励在农贸市场等场所建设污水集中收集处理设施。
鼓励事项
-/
def check_c0b764f00d2f_16 : Rule := ⟨.encourage, "", none, "在农贸市场等场所建设污水集中收集处理设施"⟩
theorem rule_c0b764f00d2f_16 (e : Evidence) (c : Claim) :
    review check_c0b764f00d2f_16 e c = .matchesText ↔ applies check_c0b764f00d2f_16 e c :=
  matches_iff check_c0b764f00d2f_16 e c
example : tests check_c0b764f00d2f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第九条（节选）　鼓励利用传统建筑设立民俗文化研究、传统技艺传承等文化遗产传习基地。
鼓励事项
-/
def check_01c33a4a831a_9 : Rule := ⟨.encourage, "", none, "利用传统建筑设立民俗文化研究、传统技艺传承等文化遗产传习基地"⟩
theorem rule_01c33a4a831a_9 (e : Evidence) (c : Claim) :
    review check_01c33a4a831a_9 e c = .matchesText ↔ applies check_01c33a4a831a_9 e c :=
  matches_iff check_01c33a4a831a_9 e c
example : tests check_01c33a4a831a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第十二条（节选）　鼓励传统村落较为集中的县（市、区）开展传统村落集中连片保护利用示范工作。
鼓励事项
-/
def check_01c33a4a831a_12 : Rule := ⟨.encourage, "", none, "传统村落较为集中的县（市、区）开展传统村落集中连片保护利用示范工作"⟩
theorem rule_01c33a4a831a_12 (e : Evidence) (c : Claim) :
    review check_01c33a4a831a_12 e c = .matchesText ↔ applies check_01c33a4a831a_12 e c :=
  matches_iff check_01c33a4a831a_12 e c
example : tests check_01c33a4a831a_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第六条（节选）　鼓励和支持制定地方特色食品团体标准和企业标准。
鼓励与支持事项
-/
def check_94c339873187_6 : Rule := ⟨.both, "", none, "制定地方特色食品团体标准和企业标准"⟩
theorem rule_94c339873187_6 (e : Evidence) (c : Claim) :
    review check_94c339873187_6 e c = .matchesText ↔ applies check_94c339873187_6 e c :=
  matches_iff check_94c339873187_6 e c
example : tests check_94c339873187_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十一条（节选）　鼓励和支持立足地域特色、符合商业规律的美食乡（镇）、美食街建设。
鼓励与支持事项
-/
def check_94c339873187_11 : Rule := ⟨.both, "", none, "立足地域特色、符合商业规律的美食乡（镇）、美食街建设"⟩
theorem rule_94c339873187_11 (e : Evidence) (c : Claim) :
    review check_94c339873187_11 e c = .matchesText ↔ applies check_94c339873187_11 e c :=
  matches_iff check_94c339873187_11 e c
example : tests check_94c339873187_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十二条（节选）　鼓励和支持地方特色食品经营者入驻电商集聚区或者电商园。
鼓励与支持事项
-/
def check_94c339873187_12 : Rule := ⟨.both, "", none, "地方特色食品经营者入驻电商集聚区或者电商园"⟩
theorem rule_94c339873187_12 (e : Evidence) (c : Claim) :
    review check_94c339873187_12 e c = .matchesText ↔ applies check_94c339873187_12 e c :=
  matches_iff check_94c339873187_12 e c
example : tests check_94c339873187_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十三条（节选）　鼓励和支持大型物流、快递企业在本市建设仓储、转运、分拣中心。
鼓励与支持事项
-/
def check_94c339873187_13 : Rule := ⟨.both, "", none, "大型物流、快递企业在本市建设仓储、转运、分拣中心"⟩
theorem rule_94c339873187_13 (e : Evidence) (c : Claim) :
    review check_94c339873187_13 e c = .matchesText ↔ applies check_94c339873187_13 e c :=
  matches_iff check_94c339873187_13 e c
example : tests check_94c339873187_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第四条（节选）　鼓励单位和个人以投资、捐资、认建、认养和志愿服务等形式参与城市绿化工作。
鼓励事项
-/
def check_20e99a3c1324_4 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、认建、认养和志愿服务等形式参与城市绿化工作"⟩
theorem rule_20e99a3c1324_4 (e : Evidence) (c : Claim) :
    review check_20e99a3c1324_4 e c = .matchesText ↔ applies check_20e99a3c1324_4 e c :=
  matches_iff check_20e99a3c1324_4 e c
example : tests check_20e99a3c1324_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十六条（节选）　鼓励开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等公益活动。
鼓励事项
-/
def check_e495f8387536_16 : Rule := ⟨.encourage, "", none, "开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等公益活动"⟩
theorem rule_e495f8387536_16 (e : Evidence) (c : Claim) :
    review check_e495f8387536_16 e c = .matchesText ↔ applies check_e495f8387536_16 e c :=
  matches_iff check_e495f8387536_16 e c
example : tests check_e495f8387536_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十九条（节选）　鼓励和支持参加志愿服务和依法设立各类志愿服务组织。
鼓励与支持事项
-/
def check_e495f8387536_19 : Rule := ⟨.both, "", none, "参加志愿服务和依法设立各类志愿服务组织"⟩
theorem rule_e495f8387536_19 (e : Evidence) (c : Claim) :
    review check_e495f8387536_19 e c = .matchesText ↔ applies check_e495f8387536_19 e c :=
  matches_iff check_e495f8387536_19 e c
example : tests check_e495f8387536_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十九条（节选）　鼓励农村集体经济组织及其成员探索以转让、出租、合作等方式盘活利用闲置宅基地和闲置住房。
鼓励事项
-/
def check_d61771679628_19 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员探索以转让、出租、合作等方式盘活利用闲置宅基地和闲置住房"⟩
theorem rule_d61771679628_19 (e : Evidence) (c : Claim) :
    review check_d61771679628_19 e c = .matchesText ↔ applies check_d61771679628_19 e c :=
  matches_iff check_d61771679628_19 e c
example : tests check_d61771679628_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文节选
第十一条（节选）　鼓励社区戒毒社区康复人员自愿到戒毒康复场所戒毒康复、生活、劳动。
鼓励事项
-/
def check_890f385df282_11 : Rule := ⟨.encourage, "", none, "社区戒毒社区康复人员自愿到戒毒康复场所戒毒康复、生活、劳动"⟩
theorem rule_890f385df282_11 (e : Evidence) (c : Claim) :
    review check_890f385df282_11 e c = .matchesText ↔ applies check_890f385df282_11 e c :=
  matches_iff check_890f385df282_11 e c
example : tests check_890f385df282_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
