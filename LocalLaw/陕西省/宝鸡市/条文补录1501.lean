import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第八条（节选）　鼓励单位及个人参与市容环卫志愿服务活动。
鼓励事项
-/
def check_17caea9dfeb5_8 : Rule := ⟨.encourage, "", none, "单位及个人参与市容环卫志愿服务活动"⟩
theorem rule_17caea9dfeb5_8 (e : Evidence) (c : Claim) :
    review check_17caea9dfeb5_8 e c = .matchesText ↔ applies check_17caea9dfeb5_8 e c :=
  matches_iff check_17caea9dfeb5_8 e c
example : tests check_17caea9dfeb5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第七条（节选）　鼓励广播、电视、报刊、互联网站等新闻媒体对大气环境违法行为进行舆论监督。
鼓励事项
-/
def check_0af3265117b0_7 : Rule := ⟨.encourage, "", none, "广播、电视、报刊、互联网站等新闻媒体对大气环境违法行为进行舆论监督"⟩
theorem rule_0af3265117b0_7 (e : Evidence) (c : Claim) :
    review check_0af3265117b0_7 e c = .matchesText ↔ applies check_0af3265117b0_7 e c :=
  matches_iff check_0af3265117b0_7 e c
example : tests check_0af3265117b0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十一条（节选）　鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品。
鼓励事项
-/
def check_0af3265117b0_41 : Rule := ⟨.encourage, "", none, "生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_0af3265117b0_41 (e : Evidence) (c : Claim) :
    review check_0af3265117b0_41 e c = .matchesText ↔ applies check_0af3265117b0_41 e c :=
  matches_iff check_0af3265117b0_41 e c
example : tests check_0af3265117b0_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十条（节选）　鼓励公民和组织依法捐赠非物质文化遗产相关实物和资料。
鼓励事项
-/
def check_9ccd462ab41d_10 : Rule := ⟨.encourage, "", none, "公民和组织依法捐赠非物质文化遗产相关实物和资料"⟩
theorem rule_9ccd462ab41d_10 (e : Evidence) (c : Claim) :
    review check_9ccd462ab41d_10 e c = .matchesText ↔ applies check_9ccd462ab41d_10 e c :=
  matches_iff check_9ccd462ab41d_10 e c
example : tests check_9ccd462ab41d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十七条（节选）　鼓励和支持公民、法人和其他组织依法建立非物质文化遗产传承体验设施。
鼓励与支持事项
-/
def check_9ccd462ab41d_17 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法建立非物质文化遗产传承体验设施"⟩
theorem rule_9ccd462ab41d_17 (e : Evidence) (c : Claim) :
    review check_9ccd462ab41d_17 e c = .matchesText ↔ applies check_9ccd462ab41d_17 e c :=
  matches_iff check_9ccd462ab41d_17 e c
example : tests check_9ccd462ab41d_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
