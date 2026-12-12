import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第八条（节选）　鼓励养犬人购买犬只相关保险。
鼓励事项
-/
def check_04aa9fbc68e8_8 : Rule := ⟨.encourage, "", none, "养犬人购买犬只相关保险"⟩
theorem rule_04aa9fbc68e8_8 (e : Evidence) (c : Claim) :
    review check_04aa9fbc68e8_8 e c = .matchesText ↔ applies check_04aa9fbc68e8_8 e c :=
  matches_iff check_04aa9fbc68e8_8 e c
example : tests check_04aa9fbc68e8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十一条（节选）　鼓励用人单位在同等条件下优先录用道德模范、文明市民、优秀志愿者等先进人物。
鼓励事项
-/
def check_f4bd6b296c9f_21 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_f4bd6b296c9f_21 (e : Evidence) (c : Claim) :
    review check_f4bd6b296c9f_21 e c = .matchesText ↔ applies check_f4bd6b296c9f_21 e c :=
  matches_iff check_f4bd6b296c9f_21 e c
example : tests check_f4bd6b296c9f_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十三条（节选）　市人民政府鼓励依托自治区交易机构、交易场所开展数据流通场内交易；
鼓励事项
-/
def check_5c48229f8231_13 : Rule := ⟨.encourage, "市人民政府", none, "依托自治区交易机构、交易场所开展数据流通场内交易"⟩
theorem rule_5c48229f8231_13 (e : Evidence) (c : Claim) :
    review check_5c48229f8231_13 e c = .matchesText ↔ applies check_5c48229f8231_13 e c :=
  matches_iff check_5c48229f8231_13 e c
example : tests check_5c48229f8231_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过科研、科普、捐赠、投资等方式参与石油工业遗产保护工作。
鼓励与支持事项
-/
def check_14f25fe57614_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过科研、科普、捐赠、投资等方式参与石油工业遗产保护工作"⟩
theorem rule_14f25fe57614_9 (e : Evidence) (c : Claim) :
    review check_14f25fe57614_9 e c = .matchesText ↔ applies check_14f25fe57614_9 e c :=
  matches_iff check_14f25fe57614_9 e c
example : tests check_14f25fe57614_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
