import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第七条（节选）　鼓励乡村民宿经营者加入乡村民宿行业协会。
鼓励事项
-/
def check_f379102c28b8_7 : Rule := ⟨.encourage, "", none, "乡村民宿经营者加入乡村民宿行业协会"⟩
theorem rule_f379102c28b8_7 (e : Evidence) (c : Claim) :
    review check_f379102c28b8_7 e c = .matchesText ↔ applies check_f379102c28b8_7 e c :=
  matches_iff check_f379102c28b8_7 e c
example : tests check_f379102c28b8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四十三条（节选）　鼓励和支持各级人民政府及其有关部门工作人员在优化营商环境工作中积极探索原创性、差异化的优化营商环境具体措施；
鼓励与支持事项
-/
def check_7cdc6358b6c6_43 : Rule := ⟨.both, "", none, "各级人民政府及其有关部门工作人员在优化营商环境工作中积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_7cdc6358b6c6_43 (e : Evidence) (c : Claim) :
    review check_7cdc6358b6c6_43 e c = .matchesText ↔ applies check_7cdc6358b6c6_43 e c :=
  matches_iff check_7cdc6358b6c6_43 e c
example : tests check_7cdc6358b6c6_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第七条（节选）　鼓励志愿者、公益组织等开展村史研究、传统文化整理、传统建筑修缮维护、政策宣传等志愿服务工作。
鼓励事项
-/
def check_1e79e6de61e2_7 : Rule := ⟨.encourage, "", none, "志愿者、公益组织等开展村史研究、传统文化整理、传统建筑修缮维护、政策宣传等志愿服务工作"⟩
theorem rule_1e79e6de61e2_7 (e : Evidence) (c : Claim) :
    review check_1e79e6de61e2_7 e c = .matchesText ↔ applies check_1e79e6de61e2_7 e c :=
  matches_iff check_1e79e6de61e2_7 e c
example : tests check_1e79e6de61e2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十四条（节选）　鼓励和支持农村传统建筑工匠、传统建筑施工企业开展技艺传承活动。
鼓励与支持事项
-/
def check_1e79e6de61e2_24 : Rule := ⟨.both, "", none, "农村传统建筑工匠、传统建筑施工企业开展技艺传承活动"⟩
theorem rule_1e79e6de61e2_24 (e : Evidence) (c : Claim) :
    review check_1e79e6de61e2_24 e c = .matchesText ↔ applies check_1e79e6de61e2_24 e c :=
  matches_iff check_1e79e6de61e2_24 e c
example : tests check_1e79e6de61e2_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十二条（节选）　鼓励和支持符合条件的中国共产党党员、人大代表、政协委员、民主党派人士等业主积极参选业主委员会委员。
鼓励与支持事项
-/
def check_469875f9e9c1_12 : Rule := ⟨.both, "", some "符合条件的", "中国共产党党员、人大代表、政协委员、民主党派人士等业主积极参选业主委员会委员"⟩
theorem rule_469875f9e9c1_12 (e : Evidence) (c : Claim) :
    review check_469875f9e9c1_12 e c = .matchesText ↔ applies check_469875f9e9c1_12 e c :=
  matches_iff check_469875f9e9c1_12 e c
example : tests check_469875f9e9c1_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十二条（节选）　鼓励行业协会、基层群众性自治组织等将文明行为规范依法纳入行业协会章程、服务规范、村规民约、居民公约等行为准则。
鼓励事项
-/
def check_85609d084b91_32 : Rule := ⟨.encourage, "", none, "行业协会、基层群众性自治组织等将文明行为规范依法纳入行业协会章程、服务规范、村规民约、居民公约等行为准则"⟩
theorem rule_85609d084b91_32 (e : Evidence) (c : Claim) :
    review check_85609d084b91_32 e c = .matchesText ↔ applies check_85609d084b91_32 e c :=
  matches_iff check_85609d084b91_32 e c
example : tests check_85609d084b91_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十条（节选）　支持化工、医药等危险废物产生量大的企业研发、推广减少工业危险废物产生量的生产工艺和技术设备。
支持事项
-/
def check_2460bbe74fb5_10 : Rule := ⟨.support, "", none, "化工、医药等危险废物产生量大的企业研发、推广减少工业危险废物产生量的生产工艺和技术设备"⟩
theorem rule_2460bbe74fb5_10 (e : Evidence) (c : Claim) :
    review check_2460bbe74fb5_10 e c = .matchesText ↔ applies check_2460bbe74fb5_10 e c :=
  matches_iff check_2460bbe74fb5_10 e c
example : tests check_2460bbe74fb5_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十一条（节选）　鼓励实施催化剂提取加工、废盐综合利用、飞灰利用、废活性炭再生等项目。
鼓励事项
-/
def check_2460bbe74fb5_21 : Rule := ⟨.encourage, "", none, "实施催化剂提取加工、废盐综合利用、飞灰利用、废活性炭再生等项目"⟩
theorem rule_2460bbe74fb5_21 (e : Evidence) (c : Claim) :
    review check_2460bbe74fb5_21 e c = .matchesText ↔ applies check_2460bbe74fb5_21 e c :=
  matches_iff check_2460bbe74fb5_21 e c
example : tests check_2460bbe74fb5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十三条（节选）　鼓励有条件的农贸市场、农产品批发市场、商业综合体、餐饮服务聚集区等建设符合规定的厨余垃圾处理设施。
鼓励事项
-/
def check_2460bbe74fb5_23 : Rule := ⟨.encourage, "", some "有条件的", "农贸市场、农产品批发市场、商业综合体、餐饮服务聚集区等建设符合规定的厨余垃圾处理设施"⟩
theorem rule_2460bbe74fb5_23 (e : Evidence) (c : Claim) :
    review check_2460bbe74fb5_23 e c = .matchesText ↔ applies check_2460bbe74fb5_23 e c :=
  matches_iff check_2460bbe74fb5_23 e c
example : tests check_2460bbe74fb5_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三十三条（节选）　鼓励和支持符合法律规定的社会组织依法提起生态环境公益诉讼。
鼓励与支持事项
-/
def check_2460bbe74fb5_33 : Rule := ⟨.both, "", none, "符合法律规定的社会组织依法提起生态环境公益诉讼"⟩
theorem rule_2460bbe74fb5_33 (e : Evidence) (c : Claim) :
    review check_2460bbe74fb5_33 e c = .matchesText ↔ applies check_2460bbe74fb5_33 e c :=
  matches_iff check_2460bbe74fb5_33 e c
example : tests check_2460bbe74fb5_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第六条（节选）　鼓励公众及社会各界参与长江江豚保护和长江水域生态环境修复行动。
鼓励事项
-/
def check_e3b24f71ce2e_6 : Rule := ⟨.encourage, "", none, "公众及社会各界参与长江江豚保护和长江水域生态环境修复行动"⟩
theorem rule_e3b24f71ce2e_6 (e : Evidence) (c : Claim) :
    review check_e3b24f71ce2e_6 e c = .matchesText ↔ applies check_e3b24f71ce2e_6 e c :=
  matches_iff check_e3b24f71ce2e_6 e c
example : tests check_e3b24f71ce2e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十二条（节选）　支持民营黄梅戏表演团体、戏迷票友组织规范健康发展。
支持事项
-/
def check_73100aae5da5_12 : Rule := ⟨.support, "", none, "民营黄梅戏表演团体、戏迷票友组织规范健康发展"⟩
theorem rule_73100aae5da5_12 (e : Evidence) (c : Claim) :
    review check_73100aae5da5_12 e c = .matchesText ↔ applies check_73100aae5da5_12 e c :=
  matches_iff check_73100aae5da5_12 e c
example : tests check_73100aae5da5_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
