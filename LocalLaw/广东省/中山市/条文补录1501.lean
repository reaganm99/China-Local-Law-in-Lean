import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第十四条（节选）　鼓励和支持特色食材种植养殖基地实行标准化生产。
鼓励与支持事项
-/
def check_684f81028ada_14 : Rule := ⟨.both, "", none, "特色食材种植养殖基地实行标准化生产"⟩
theorem rule_684f81028ada_14 (e : Evidence) (c : Claim) :
    review check_684f81028ada_14 e c = .matchesText ↔ applies check_684f81028ada_14 e c :=
  matches_iff check_684f81028ada_14 e c
example : tests check_684f81028ada_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第十八条（节选）　支持符合条件的中山特色菜相关企业享受工业企业扶持政策。
支持事项
-/
def check_684f81028ada_18 : Rule := ⟨.support, "", some "符合条件的", "中山特色菜相关企业享受工业企业扶持政策"⟩
theorem rule_684f81028ada_18 (e : Evidence) (c : Claim) :
    review check_684f81028ada_18 e c = .matchesText ↔ applies check_684f81028ada_18 e c :=
  matches_iff check_684f81028ada_18 e c
example : tests check_684f81028ada_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十四条（节选）　鼓励和支持符合条件的中山特色菜传统制作技艺、民俗申报各级非物质文化遗产代表性项目。
鼓励与支持事项
-/
def check_684f81028ada_24 : Rule := ⟨.both, "", some "符合条件的", "中山特色菜传统制作技艺、民俗申报各级非物质文化遗产代表性项目"⟩
theorem rule_684f81028ada_24 (e : Evidence) (c : Claim) :
    review check_684f81028ada_24 e c = .matchesText ↔ applies check_684f81028ada_24 e c :=
  matches_iff check_684f81028ada_24 e c
example : tests check_684f81028ada_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第九条（节选）　鼓励社会团体、志愿者开展依法排水和保护排水设施的宣传、监督活动。
鼓励事项
-/
def check_90f6773ccffc_9 : Rule := ⟨.encourage, "", none, "社会团体、志愿者开展依法排水和保护排水设施的宣传、监督活动"⟩
theorem rule_90f6773ccffc_9 (e : Evidence) (c : Claim) :
    review check_90f6773ccffc_9 e c = .matchesText ↔ applies check_90f6773ccffc_9 e c :=
  matches_iff check_90f6773ccffc_9 e c
example : tests check_90f6773ccffc_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十条（节选）　鼓励建立运营维护范围界限明确、运营维护单位长期稳定、运营维护权责清晰的排水设施一体化管理体系。
鼓励事项
-/
def check_90f6773ccffc_10 : Rule := ⟨.encourage, "", none, "建立运营维护范围界限明确、运营维护单位长期稳定、运营维护权责清晰的排水设施一体化管理体系"⟩
theorem rule_90f6773ccffc_10 (e : Evidence) (c : Claim) :
    review check_90f6773ccffc_10 e c = .matchesText ↔ applies check_90f6773ccffc_10 e c :=
  matches_iff check_90f6773ccffc_10 e c
example : tests check_90f6773ccffc_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三十四条（节选）　鼓励本市商用建筑设置用于文明行为宣传的公益广告。
鼓励事项
-/
def check_26b1e29f03cf_34 : Rule := ⟨.encourage, "", none, "本市商用建筑设置用于文明行为宣传的公益广告"⟩
theorem rule_26b1e29f03cf_34 (e : Evidence) (c : Claim) :
    review check_26b1e29f03cf_34 e c = .matchesText ↔ applies check_26b1e29f03cf_34 e c :=
  matches_iff check_26b1e29f03cf_34 e c
example : tests check_26b1e29f03cf_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十一条（节选）　鼓励促进工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工和生态景观等优先使用再生水。
鼓励事项
-/
def check_a0789d8a85d8_21 : Rule := ⟨.encourage, "", none, "促进工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工和生态景观等优先使用再生水"⟩
theorem rule_a0789d8a85d8_21 (e : Evidence) (c : Claim) :
    review check_a0789d8a85d8_21 e c = .matchesText ↔ applies check_a0789d8a85d8_21 e c :=
  matches_iff check_a0789d8a85d8_21 e c
example : tests check_a0789d8a85d8_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
