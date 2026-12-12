import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第十条（节选）　鼓励具备条件的机关、企事业单位将内部停车设施在夜间、休息日、节假日等非集中使用时段向社会开放。
鼓励事项
-/
def check_f8e95ad0b481_10 : Rule := ⟨.encourage, "", some "具备条件的", "机关、企事业单位将内部停车设施在夜间、休息日、节假日等非集中使用时段向社会开放"⟩
theorem rule_f8e95ad0b481_10 (e : Evidence) (c : Claim) :
    review check_f8e95ad0b481_10 e c = .matchesText ↔ applies check_f8e95ad0b481_10 e c :=
  matches_iff check_f8e95ad0b481_10 e c
example : tests check_f8e95ad0b481_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十三条（节选）　鼓励关爱残疾人、空巢老人、留守儿童等特殊群体。
鼓励事项
-/
def check_bfd708fa97c9_23 : Rule := ⟨.encourage, "", none, "关爱残疾人、空巢老人、留守儿童等特殊群体"⟩
theorem rule_bfd708fa97c9_23 (e : Evidence) (c : Claim) :
    review check_bfd708fa97c9_23 e c = .matchesText ↔ applies check_bfd708fa97c9_23 e c :=
  matches_iff check_bfd708fa97c9_23 e c
example : tests check_bfd708fa97c9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十六条（节选）　鼓励用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者、见义勇为等先进人物。
鼓励事项
-/
def check_bfd708fa97c9_26 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者、见义勇为等先进人物"⟩
theorem rule_bfd708fa97c9_26 (e : Evidence) (c : Claim) :
    review check_bfd708fa97c9_26 e c = .matchesText ↔ applies check_bfd708fa97c9_26 e c :=
  matches_iff check_bfd708fa97c9_26 e c
example : tests check_bfd708fa97c9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十三条（节选）　鼓励单位和个人购买、使用煤矸石综合利用产品。
鼓励事项
-/
def check_b9de4df9ca9e_23 : Rule := ⟨.encourage, "", none, "单位和个人购买、使用煤矸石综合利用产品"⟩
theorem rule_b9de4df9ca9e_23 (e : Evidence) (c : Claim) :
    review check_b9de4df9ca9e_23 e c = .matchesText ↔ applies check_b9de4df9ca9e_23 e c :=
  matches_iff check_b9de4df9ca9e_23 e c
example : tests check_b9de4df9ca9e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第八条（节选）　鼓励成立赫哲族鱼皮技艺行业协会。
鼓励事项
-/
def check_deaf38dfb11d_8 : Rule := ⟨.encourage, "", none, "成立赫哲族鱼皮技艺行业协会"⟩
theorem rule_deaf38dfb11d_8 (e : Evidence) (c : Claim) :
    review check_deaf38dfb11d_8 e c = .matchesText ↔ applies check_deaf38dfb11d_8 e c :=
  matches_iff check_deaf38dfb11d_8 e c
example : tests check_deaf38dfb11d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第二十一条（节选）　鼓励支持公民、法人和其他组织通过捐赠、捐助、设立基金、志愿服务等方式参与赫哲族鱼皮技艺保护传承。
鼓励与支持事项
-/
def check_deaf38dfb11d_21 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过捐赠、捐助、设立基金、志愿服务等方式参与赫哲族鱼皮技艺保护传承"⟩
theorem rule_deaf38dfb11d_21 (e : Evidence) (c : Claim) :
    review check_deaf38dfb11d_21 e c = .matchesText ↔ applies check_deaf38dfb11d_21 e c :=
  matches_iff check_deaf38dfb11d_21 e c
example : tests check_deaf38dfb11d_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
