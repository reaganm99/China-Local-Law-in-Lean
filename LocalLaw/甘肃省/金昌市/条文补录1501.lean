import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十一条（节选）　鼓励新建、改建、扩建的农村住房配套建设卫生厕所和粪污处理设施。
鼓励事项
-/
def check_5a0cacbf064b_11 : Rule := ⟨.encourage, "", none, "新建、改建、扩建的农村住房配套建设卫生厕所和粪污处理设施"⟩
theorem rule_5a0cacbf064b_11 (e : Evidence) (c : Claim) :
    review check_5a0cacbf064b_11 e c = .matchesText ↔ applies check_5a0cacbf064b_11 e c :=
  matches_iff check_5a0cacbf064b_11 e c
example : tests check_5a0cacbf064b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第十四条（节选）　支持和鼓励民间犬只救助机构和爱犬人士依法从事犬只救助活动。
鼓励与支持事项
-/
def check_2f4a81e183ee_14 : Rule := ⟨.both, "", none, "民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_2f4a81e183ee_14 (e : Evidence) (c : Claim) :
    review check_2f4a81e183ee_14 e c = .matchesText ↔ applies check_2f4a81e183ee_14 e c :=
  matches_iff check_2f4a81e183ee_14 e c
example : tests check_2f4a81e183ee_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十九条（节选）　鼓励再生资源回收利用企业或者资源综合利用企业对生活垃圾中的废塑料、废玻璃、废竹木、废织物等低附加值可回收物进行回收处理。
鼓励事项
-/
def check_640436e9e365_19 : Rule := ⟨.encourage, "", none, "再生资源回收利用企业或者资源综合利用企业对生活垃圾中的废塑料、废玻璃、废竹木、废织物等低附加值可回收物进行回收处理"⟩
theorem rule_640436e9e365_19 (e : Evidence) (c : Claim) :
    review check_640436e9e365_19 e c = .matchesText ↔ applies check_640436e9e365_19 e c :=
  matches_iff check_640436e9e365_19 e c
example : tests check_640436e9e365_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十二条（节选）　鼓励市政公用设施建设优先使用符合国家质量技术规范的节能环保材料。
鼓励事项
-/
def check_cf855e6c3864_12 : Rule := ⟨.encourage, "", none, "市政公用设施建设优先使用符合国家质量技术规范的节能环保材料"⟩
theorem rule_cf855e6c3864_12 (e : Evidence) (c : Claim) :
    review check_cf855e6c3864_12 e c = .matchesText ↔ applies check_cf855e6c3864_12 e c :=
  matches_iff check_cf855e6c3864_12 e c
example : tests check_cf855e6c3864_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十三条（节选）　鼓励支持开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_50a9c0b106b1_23 : Rule := ⟨.both, "", none, "开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_50a9c0b106b1_23 (e : Evidence) (c : Claim) :
    review check_50a9c0b106b1_23 e c = .matchesText ↔ applies check_50a9c0b106b1_23 e c :=
  matches_iff check_50a9c0b106b1_23 e c
example : tests check_50a9c0b106b1_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十九条（节选）　鼓励有条件的沿街组织向公众开放内部厕所。
鼓励事项
-/
def check_50a9c0b106b1_29 : Rule := ⟨.encourage, "", some "有条件的", "沿街组织向公众开放内部厕所"⟩
theorem rule_50a9c0b106b1_29 (e : Evidence) (c : Claim) :
    review check_50a9c0b106b1_29 e c = .matchesText ↔ applies check_50a9c0b106b1_29 e c :=
  matches_iff check_50a9c0b106b1_29 e c
example : tests check_50a9c0b106b1_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
