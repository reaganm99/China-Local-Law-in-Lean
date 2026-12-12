import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第八条（节选）　支持广播、电视、报刊、网络等媒体对农村人居环境治理开展公益宣传和舆论监督。
支持事项
-/
def check_2d4b794c1475_8 : Rule := ⟨.support, "", none, "广播、电视、报刊、网络等媒体对农村人居环境治理开展公益宣传和舆论监督"⟩
theorem rule_2d4b794c1475_8 (e : Evidence) (c : Claim) :
    review check_2d4b794c1475_8 e c = .matchesText ↔ applies check_2d4b794c1475_8 e c :=
  matches_iff check_2d4b794c1475_8 e c
example : tests check_2d4b794c1475_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第六条（节选）　鼓励社会资本参与城市更新活动、投资建设运营城市更新项目；
鼓励事项
-/
def check_bf961083adc0_6 : Rule := ⟨.encourage, "", none, "社会资本参与城市更新活动、投资建设运营城市更新项目"⟩
theorem rule_bf961083adc0_6 (e : Evidence) (c : Claim) :
    review check_bf961083adc0_6 e c = .matchesText ↔ applies check_bf961083adc0_6 e c :=
  matches_iff check_bf961083adc0_6 e c
example : tests check_bf961083adc0_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第七条（节选）　鼓励村民委员会、居民委员会将文明行为规范纳入村规民约、居民公约。
鼓励事项
-/
def check_ebc49b155cab_7 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会将文明行为规范纳入村规民约、居民公约"⟩
theorem rule_ebc49b155cab_7 (e : Evidence) (c : Claim) :
    review check_ebc49b155cab_7 e c = .matchesText ↔ applies check_ebc49b155cab_7 e c :=
  matches_iff check_ebc49b155cab_7 e c
example : tests check_ebc49b155cab_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第七条（节选）　鼓励村（居）民委员会将革命遗址的保护纳入村规民约或者居民公约。
鼓励事项
-/
def check_5db6512e4cd0_7 : Rule := ⟨.encourage, "", none, "村（居）民委员会将革命遗址的保护纳入村规民约或者居民公约"⟩
theorem rule_5db6512e4cd0_7 (e : Evidence) (c : Claim) :
    review check_5db6512e4cd0_7 e c = .matchesText ↔ applies check_5db6512e4cd0_7 e c :=
  matches_iff check_5db6512e4cd0_7 e c
example : tests check_5db6512e4cd0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十四条（节选）　鼓励单位和个人将收藏的革命遗物、实物捐赠或者出借给政府设立的收藏、研究等机构。
鼓励事项
-/
def check_5db6512e4cd0_34 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的革命遗物、实物捐赠或者出借给政府设立的收藏、研究等机构"⟩
theorem rule_5db6512e4cd0_34 (e : Evidence) (c : Claim) :
    review check_5db6512e4cd0_34 e c = .matchesText ↔ applies check_5db6512e4cd0_34 e c :=
  matches_iff check_5db6512e4cd0_34 e c
example : tests check_5db6512e4cd0_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十七条（节选）　鼓励集体和个人所有的革命遗址对社会公众免费开放。
鼓励事项
-/
def check_5db6512e4cd0_37 : Rule := ⟨.encourage, "", none, "集体和个人所有的革命遗址对社会公众免费开放"⟩
theorem rule_5db6512e4cd0_37 (e : Evidence) (c : Claim) :
    review check_5db6512e4cd0_37 e c = .matchesText ↔ applies check_5db6512e4cd0_37 e c :=
  matches_iff check_5db6512e4cd0_37 e c
example : tests check_5db6512e4cd0_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
