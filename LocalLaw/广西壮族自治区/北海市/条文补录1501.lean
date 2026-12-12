import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十一条（节选）　鼓励和支持设立展示和传播海丝史迹文化的博物馆、陈列馆等场馆。
鼓励与支持事项
-/
def check_cdb6d0aa831b_21 : Rule := ⟨.both, "", none, "设立展示和传播海丝史迹文化的博物馆、陈列馆等场馆"⟩
theorem rule_cdb6d0aa831b_21 (e : Evidence) (c : Claim) :
    review check_cdb6d0aa831b_21 e c = .matchesText ↔ applies check_cdb6d0aa831b_21 e c :=
  matches_iff check_cdb6d0aa831b_21 e c
example : tests check_cdb6d0aa831b_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十九条（节选）　鼓励和支持非物质文化遗产保护单位、代表性传承人组织开展非物质文化遗产的研究、交流与合作。
鼓励与支持事项
-/
def check_167d3175d0d2_19 : Rule := ⟨.both, "", none, "非物质文化遗产保护单位、代表性传承人组织开展非物质文化遗产的研究、交流与合作"⟩
theorem rule_167d3175d0d2_19 (e : Evidence) (c : Claim) :
    review check_167d3175d0d2_19 e c = .matchesText ↔ applies check_167d3175d0d2_19 e c :=
  matches_iff check_167d3175d0d2_19 e c
example : tests check_167d3175d0d2_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十一条（节选）　鼓励预算单位根据工作需要采购非物质文化遗产相关产品和服务。
鼓励事项
-/
def check_167d3175d0d2_21 : Rule := ⟨.encourage, "", none, "预算单位根据工作需要采购非物质文化遗产相关产品和服务"⟩
theorem rule_167d3175d0d2_21 (e : Evidence) (c : Claim) :
    review check_167d3175d0d2_21 e c = .matchesText ↔ applies check_167d3175d0d2_21 e c :=
  matches_iff check_167d3175d0d2_21 e c
example : tests check_167d3175d0d2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
