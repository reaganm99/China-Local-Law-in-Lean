import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十二条（节选）　鼓励按照法律法规的规定利用古城进行影视摄制或者举办大型群众性活动。
鼓励事项
-/
def check_be6abbd573cf_32 : Rule := ⟨.encourage, "", none, "按照法律法规的规定利用古城进行影视摄制或者举办大型群众性活动"⟩
theorem rule_be6abbd573cf_32 (e : Evidence) (c : Claim) :
    review check_be6abbd573cf_32 e c = .matchesText ↔ applies check_be6abbd573cf_32 e c :=
  matches_iff check_be6abbd573cf_32 e c
example : tests check_be6abbd573cf_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十二条（节选）　鼓励公民积极参与扶老、助残、救急、济困、助学、赈灾、医疗救助等慈善公益活动。
鼓励事项
-/
def check_de46115e1705_12 : Rule := ⟨.encourage, "", none, "公民积极参与扶老、助残、救急、济困、助学、赈灾、医疗救助等慈善公益活动"⟩
theorem rule_de46115e1705_12 (e : Evidence) (c : Claim) :
    review check_de46115e1705_12 e c = .matchesText ↔ applies check_de46115e1705_12 e c :=
  matches_iff check_de46115e1705_12 e c
example : tests check_de46115e1705_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第三十四条（节选）　鼓励单位和个人对正在实施见义勇为的人员及时予以援助和保护。
鼓励事项
-/
def check_de46115e1705_34 : Rule := ⟨.encourage, "", none, "单位和个人对正在实施见义勇为的人员及时予以援助和保护"⟩
theorem rule_de46115e1705_34 (e : Evidence) (c : Claim) :
    review check_de46115e1705_34 e c = .matchesText ↔ applies check_de46115e1705_34 e c :=
  matches_iff check_de46115e1705_34 e c
example : tests check_de46115e1705_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十条（节选）　鼓励电动自行车所有人投保第三者责任险、人身意外伤害险等险种；
鼓励事项
-/
def check_158a42322335_20 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、人身意外伤害险等险种"⟩
theorem rule_158a42322335_20 (e : Evidence) (c : Claim) :
    review check_158a42322335_20 e c = .matchesText ↔ applies check_158a42322335_20 e c :=
  matches_iff check_158a42322335_20 e c
example : tests check_158a42322335_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
