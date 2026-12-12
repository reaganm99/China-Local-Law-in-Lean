import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十二条（节选）　鼓励传统村落保护发展规划与村庄规划合并编制。
鼓励事项
-/
def check_1cb0576e86c9_12 : Rule := ⟨.encourage, "", none, "传统村落保护发展规划与村庄规划合并编制"⟩
theorem rule_1cb0576e86c9_12 (e : Evidence) (c : Claim) :
    review check_1cb0576e86c9_12 e c = .matchesText ↔ applies check_1cb0576e86c9_12 e c :=
  matches_iff check_1cb0576e86c9_12 e c
example : tests check_1cb0576e86c9_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十七条（节选）　鼓励采用传统建造技术、传统建筑材料进行维护和修缮。
鼓励事项
-/
def check_1cb0576e86c9_17 : Rule := ⟨.encourage, "", none, "采用传统建造技术、传统建筑材料进行维护和修缮"⟩
theorem rule_1cb0576e86c9_17 (e : Evidence) (c : Claim) :
    review check_1cb0576e86c9_17 e c = .matchesText ↔ applies check_1cb0576e86c9_17 e c :=
  matches_iff check_1cb0576e86c9_17 e c
example : tests check_1cb0576e86c9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十三条（节选）　鼓励、支持传统村落村民依法以农村土地（林地）经营权、传统建筑、房屋、资金、劳务等入股的方式参与传统村落保护发展。
鼓励与支持事项
-/
def check_1cb0576e86c9_23 : Rule := ⟨.both, "", none, "传统村落村民依法以农村土地（林地）经营权、传统建筑、房屋、资金、劳务等入股的方式参与传统村落保护发展"⟩
theorem rule_1cb0576e86c9_23 (e : Evidence) (c : Claim) :
    review check_1cb0576e86c9_23 e c = .matchesText ↔ applies check_1cb0576e86c9_23 e c :=
  matches_iff check_1cb0576e86c9_23 e c
example : tests check_1cb0576e86c9_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十四条（节选）　鼓励传统村落较为集中的县（市）、区开展传统村落集中连片保护利用工作。
鼓励事项
-/
def check_1cb0576e86c9_24 : Rule := ⟨.encourage, "", none, "传统村落较为集中的县（市）、区开展传统村落集中连片保护利用工作"⟩
theorem rule_1cb0576e86c9_24 (e : Evidence) (c : Claim) :
    review check_1cb0576e86c9_24 e c = .matchesText ↔ applies check_1cb0576e86c9_24 e c :=
  matches_iff check_1cb0576e86c9_24 e c
example : tests check_1cb0576e86c9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十二条（节选）　鼓励、支持社会资本以参与、合作、特许经营等多种模式开展北部矿山生态修复。
鼓励与支持事项
-/
def check_01f1c77c94f8_22 : Rule := ⟨.both, "", none, "社会资本以参与、合作、特许经营等多种模式开展北部矿山生态修复"⟩
theorem rule_01f1c77c94f8_22 (e : Evidence) (c : Claim) :
    review check_01f1c77c94f8_22 e c = .matchesText ↔ applies check_01f1c77c94f8_22 e c :=
  matches_iff check_01f1c77c94f8_22 e c
example : tests check_01f1c77c94f8_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第三十五条（节选）　鼓励开发利用再生水、雨洪水等非常规水资源。
鼓励事项
-/
def check_83843349cb10_35 : Rule := ⟨.encourage, "", none, "开发利用再生水、雨洪水等非常规水资源"⟩
theorem rule_83843349cb10_35 (e : Evidence) (c : Claim) :
    review check_83843349cb10_35 e c = .matchesText ↔ applies check_83843349cb10_35 e c :=
  matches_iff check_83843349cb10_35 e c
example : tests check_83843349cb10_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第五条（节选）　鼓励单位和个人以捐资、认养等形式参与古树名木保护。
鼓励事项
-/
def check_41c80db29a2b_5 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认养等形式参与古树名木保护"⟩
theorem rule_41c80db29a2b_5 (e : Evidence) (c : Claim) :
    review check_41c80db29a2b_5 e c = .matchesText ↔ applies check_41c80db29a2b_5 e c :=
  matches_iff check_41c80db29a2b_5 e c
example : tests check_41c80db29a2b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第六条（节选）　鼓励单位和个人向古树名木主管部门报告发现的古树名木资源信息。
鼓励事项
-/
def check_41c80db29a2b_6 : Rule := ⟨.encourage, "", none, "单位和个人向古树名木主管部门报告发现的古树名木资源信息"⟩
theorem rule_41c80db29a2b_6 (e : Evidence) (c : Claim) :
    review check_41c80db29a2b_6 e c = .matchesText ↔ applies check_41c80db29a2b_6 e c :=
  matches_iff check_41c80db29a2b_6 e c
example : tests check_41c80db29a2b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十一条（节选）　鼓励实行市场调节价的停车场对短时间停车和新能源汽车停车实行收费减免优惠。
鼓励事项
-/
def check_c7acdcf67786_21 : Rule := ⟨.encourage, "", none, "实行市场调节价的停车场对短时间停车和新能源汽车停车实行收费减免优惠"⟩
theorem rule_c7acdcf67786_21 (e : Evidence) (c : Claim) :
    review check_c7acdcf67786_21 e c = .matchesText ↔ applies check_c7acdcf67786_21 e c :=
  matches_iff check_c7acdcf67786_21 e c
example : tests check_c7acdcf67786_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十条（节选）　鼓励商业服务窗口单位、宾馆饭店以及国家机关、企业事业单位附设的内部厕所在工作（营业）时间内免费对外开放。
鼓励事项
-/
def check_c7acdcf67786_30 : Rule := ⟨.encourage, "", none, "商业服务窗口单位、宾馆饭店以及国家机关、企业事业单位附设的内部厕所在工作（营业）时间内免费对外开放"⟩
theorem rule_c7acdcf67786_30 (e : Evidence) (c : Claim) :
    review check_c7acdcf67786_30 e c = .matchesText ↔ applies check_c7acdcf67786_30 e c :=
  matches_iff check_c7acdcf67786_30 e c
example : tests check_c7acdcf67786_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四条（节选）　鼓励单位和个人利用自有空间开展绿化。
鼓励事项
-/
def check_bb090d543ca6_4 : Rule := ⟨.encourage, "", none, "单位和个人利用自有空间开展绿化"⟩
theorem rule_bb090d543ca6_4 (e : Evidence) (c : Claim) :
    review check_bb090d543ca6_4 e c = .matchesText ↔ applies check_bb090d543ca6_4 e c :=
  matches_iff check_bb090d543ca6_4 e c
example : tests check_bb090d543ca6_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第七条（节选）　鼓励全市各级人民政府建立完善保险经济补偿机制。
鼓励事项
-/
def check_589576e42ca4_7 : Rule := ⟨.encourage, "", none, "全市各级人民政府建立完善保险经济补偿机制"⟩
theorem rule_589576e42ca4_7 (e : Evidence) (c : Claim) :
    review check_589576e42ca4_7 e c = .matchesText ↔ applies check_589576e42ca4_7 e c :=
  matches_iff check_589576e42ca4_7 e c
example : tests check_589576e42ca4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十六条（节选）　鼓励采用互联网、物联网等信息化、智能化技术提升居民住宅区消防安全管理水平。
鼓励事项
-/
def check_589576e42ca4_26 : Rule := ⟨.encourage, "", none, "采用互联网、物联网等信息化、智能化技术提升居民住宅区消防安全管理水平"⟩
theorem rule_589576e42ca4_26 (e : Evidence) (c : Claim) :
    review check_589576e42ca4_26 e c = .matchesText ↔ applies check_589576e42ca4_26 e c :=
  matches_iff check_589576e42ca4_26 e c
example : tests check_589576e42ca4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十四条（节选）　鼓励和支持红十字会、急救中心及其他各类应急救援组织依法开展急救知识和技能普及培训。
鼓励与支持事项
-/
def check_7455332e5ef5_14 : Rule := ⟨.both, "", none, "红十字会、急救中心及其他各类应急救援组织依法开展急救知识和技能普及培训"⟩
theorem rule_7455332e5ef5_14 (e : Evidence) (c : Claim) :
    review check_7455332e5ef5_14 e c = .matchesText ↔ applies check_7455332e5ef5_14 e c :=
  matches_iff check_7455332e5ef5_14 e c
example : tests check_7455332e5ef5_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十五条（节选）　鼓励开展新乡先进群体精神的理论和应用研究。
鼓励事项
-/
def check_7455332e5ef5_15 : Rule := ⟨.encourage, "", none, "开展新乡先进群体精神的理论和应用研究"⟩
theorem rule_7455332e5ef5_15 (e : Evidence) (c : Claim) :
    review check_7455332e5ef5_15 e c = .matchesText ↔ applies check_7455332e5ef5_15 e c :=
  matches_iff check_7455332e5ef5_15 e c
example : tests check_7455332e5ef5_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第五条（节选）　鼓励和支持村（居）民委员会将网格化服务管理相关内容纳入村规民约、居民公约。
鼓励与支持事项
-/
def check_b000c7a555cc_5 : Rule := ⟨.both, "", none, "村（居）民委员会将网格化服务管理相关内容纳入村规民约、居民公约"⟩
theorem rule_b000c7a555cc_5 (e : Evidence) (c : Claim) :
    review check_b000c7a555cc_5 e c = .matchesText ↔ applies check_b000c7a555cc_5 e c :=
  matches_iff check_b000c7a555cc_5 e c
example : tests check_b000c7a555cc_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
