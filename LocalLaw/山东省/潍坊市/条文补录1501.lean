import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十八条（节选）　支持国内物流龙头企业在本市设立区域性运营机构。
支持事项
-/
def check_a219ed69cdee_28 : Rule := ⟨.support, "", none, "国内物流龙头企业在本市设立区域性运营机构"⟩
theorem rule_a219ed69cdee_28 (e : Evidence) (c : Claim) :
    review check_a219ed69cdee_28 e c = .matchesText ↔ applies check_a219ed69cdee_28 e c :=
  matches_iff check_a219ed69cdee_28 e c
example : tests check_a219ed69cdee_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十四条（节选）　鼓励法律服务机构为中小企业提供法治体检等公益性法律服务。
鼓励事项
-/
def check_a219ed69cdee_34 : Rule := ⟨.encourage, "", none, "法律服务机构为中小企业提供法治体检等公益性法律服务"⟩
theorem rule_a219ed69cdee_34 (e : Evidence) (c : Claim) :
    review check_a219ed69cdee_34 e c = .matchesText ↔ applies check_a219ed69cdee_34 e c :=
  matches_iff check_a219ed69cdee_34 e c
example : tests check_a219ed69cdee_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十五条（节选）　本市支持商事仲裁机构和商事调解机构发展。
支持事项
-/
def check_a219ed69cdee_35 : Rule := ⟨.support, "本市", none, "商事仲裁机构和商事调解机构发展"⟩
theorem rule_a219ed69cdee_35 (e : Evidence) (c : Claim) :
    review check_a219ed69cdee_35 e c = .matchesText ↔ applies check_a219ed69cdee_35 e c :=
  matches_iff check_a219ed69cdee_35 e c
example : tests check_a219ed69cdee_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十七条（节选）　鼓励医疗卫生机构上门为老年人提供康复、护理等服务。
鼓励事项
-/
def check_00a3dc253861_27 : Rule := ⟨.encourage, "", none, "医疗卫生机构上门为老年人提供康复、护理等服务"⟩
theorem rule_00a3dc253861_27 (e : Evidence) (c : Claim) :
    review check_00a3dc253861_27 e c = .matchesText ↔ applies check_00a3dc253861_27 e c :=
  matches_iff check_00a3dc253861_27 e c
example : tests check_00a3dc253861_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十八条（节选）　鼓励志愿服务组织、社会工作者、志愿者为老年人提供基础生活、精神慰藉、个性化需求等相关服务。
鼓励事项
-/
def check_00a3dc253861_28 : Rule := ⟨.encourage, "", none, "志愿服务组织、社会工作者、志愿者为老年人提供基础生活、精神慰藉、个性化需求等相关服务"⟩
theorem rule_00a3dc253861_28 (e : Evidence) (c : Claim) :
    review check_00a3dc253861_28 e c = .matchesText ↔ applies check_00a3dc253861_28 e c :=
  matches_iff check_00a3dc253861_28 e c
example : tests check_00a3dc253861_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十九条（节选）　鼓励律师事务所、公证机构、基层法律服务所和其他法律服务机构为经济困难的老年人提供免费或者优惠服务。
鼓励事项
-/
def check_00a3dc253861_29 : Rule := ⟨.encourage, "", none, "律师事务所、公证机构、基层法律服务所和其他法律服务机构为经济困难的老年人提供免费或者优惠服务"⟩
theorem rule_00a3dc253861_29 (e : Evidence) (c : Claim) :
    review check_00a3dc253861_29 e c = .matchesText ↔ applies check_00a3dc253861_29 e c :=
  matches_iff check_00a3dc253861_29 e c
example : tests check_00a3dc253861_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十条（节选）　鼓励社会力量开展适合老年人的群众性文体活动。
鼓励事项
-/
def check_00a3dc253861_30 : Rule := ⟨.encourage, "", none, "社会力量开展适合老年人的群众性文体活动"⟩
theorem rule_00a3dc253861_30 (e : Evidence) (c : Claim) :
    review check_00a3dc253861_30 e c = .matchesText ↔ applies check_00a3dc253861_30 e c :=
  matches_iff check_00a3dc253861_30 e c
example : tests check_00a3dc253861_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十八条（节选）　支持养老服务产业与文化、旅游、餐饮、体育、家政、教育、养生、健康、金融、地产等产业融合发展。
支持事项
-/
def check_00a3dc253861_38 : Rule := ⟨.support, "", none, "养老服务产业与文化、旅游、餐饮、体育、家政、教育、养生、健康、金融、地产等产业融合发展"⟩
theorem rule_00a3dc253861_38 (e : Evidence) (c : Claim) :
    review check_00a3dc253861_38 e c = .matchesText ↔ applies check_00a3dc253861_38 e c :=
  matches_iff check_00a3dc253861_38 e c
example : tests check_00a3dc253861_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第六条（节选）　鼓励具备志愿服务条件的单位和个人积极参与志愿服务活动。
鼓励事项
-/
def check_b454a8964a22_6 : Rule := ⟨.encourage, "", none, "具备志愿服务条件的单位和个人积极参与志愿服务活动"⟩
theorem rule_b454a8964a22_6 (e : Evidence) (c : Claim) :
    review check_b454a8964a22_6 e c = .matchesText ↔ applies check_b454a8964a22_6 e c :=
  matches_iff check_b454a8964a22_6 e c
example : tests check_b454a8964a22_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第七条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_b454a8964a22_7 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_b454a8964a22_7 (e : Evidence) (c : Claim) :
    review check_b454a8964a22_7 e c = .matchesText ↔ applies check_b454a8964a22_7 e c :=
  matches_iff check_b454a8964a22_7 e c
example : tests check_b454a8964a22_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第七条（节选）　鼓励行业协会、窗口单位、基层群众性自治组织等将文明行为规范依法纳入行业协会章程、服务规范、村规民约、居民公约等行为准则。
鼓励事项
-/
def check_13f2540452ed_7 : Rule := ⟨.encourage, "", none, "行业协会、窗口单位、基层群众性自治组织等将文明行为规范依法纳入行业协会章程、服务规范、村规民约、居民公约等行为准则"⟩
theorem rule_13f2540452ed_7 (e : Evidence) (c : Claim) :
    review check_13f2540452ed_7 e c = .matchesText ↔ applies check_13f2540452ed_7 e c :=
  matches_iff check_13f2540452ed_7 e c
example : tests check_13f2540452ed_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第九条（节选）　鼓励和支持符合条件的海洋牧场申报创建国家级、省级海洋牧场示范区。
鼓励与支持事项
-/
def check_ffb29b320ede_9 : Rule := ⟨.both, "", some "符合条件的", "海洋牧场申报创建国家级、省级海洋牧场示范区"⟩
theorem rule_ffb29b320ede_9 (e : Evidence) (c : Claim) :
    review check_ffb29b320ede_9 e c = .matchesText ↔ applies check_ffb29b320ede_9 e c :=
  matches_iff check_ffb29b320ede_9 e c
example : tests check_ffb29b320ede_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十条（节选）　鼓励单位和个人投保火灾相关保险。
鼓励事项
-/
def check_7e65bc0b89c6_20 : Rule := ⟨.encourage, "", none, "单位和个人投保火灾相关保险"⟩
theorem rule_7e65bc0b89c6_20 (e : Evidence) (c : Claim) :
    review check_7e65bc0b89c6_20 e c = .matchesText ↔ applies check_7e65bc0b89c6_20 e c :=
  matches_iff check_7e65bc0b89c6_20 e c
example : tests check_7e65bc0b89c6_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十九条（节选）　鼓励、支持运用大数据、物联网、云计算、人工智能等先进技术提升火灾预防、扑救和应急救援能力。
鼓励与支持事项
-/
def check_7e65bc0b89c6_39 : Rule := ⟨.both, "", none, "运用大数据、物联网、云计算、人工智能等先进技术提升火灾预防、扑救和应急救援能力"⟩
theorem rule_7e65bc0b89c6_39 (e : Evidence) (c : Claim) :
    review check_7e65bc0b89c6_39 e c = .matchesText ↔ applies check_7e65bc0b89c6_39 e c :=
  matches_iff check_7e65bc0b89c6_39 e c
example : tests check_7e65bc0b89c6_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第四条（节选）　本市鼓励、支持推广使用掺氢天然气等安全、节能、高效、环保的燃气新技术、新工艺和新产品。
鼓励与支持事项
-/
def check_bfa8c2f07ff7_4 : Rule := ⟨.both, "本市", none, "推广使用掺氢天然气等安全、节能、高效、环保的燃气新技术、新工艺和新产品"⟩
theorem rule_bfa8c2f07ff7_4 (e : Evidence) (c : Claim) :
    review check_bfa8c2f07ff7_4 e c = .matchesText ↔ applies check_bfa8c2f07ff7_4 e c :=
  matches_iff check_bfa8c2f07ff7_4 e c
example : tests check_bfa8c2f07ff7_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第九条（节选）　鼓励单位和个人向文化和旅游行政主管部门或者退役军人工作主管部门提供红色文化资源相关线索。
鼓励事项
-/
def check_0aed0c475d80_9 : Rule := ⟨.encourage, "", none, "单位和个人向文化和旅游行政主管部门或者退役军人工作主管部门提供红色文化资源相关线索"⟩
theorem rule_0aed0c475d80_9 (e : Evidence) (c : Claim) :
    review check_0aed0c475d80_9 e c = .matchesText ↔ applies check_0aed0c475d80_9 e c :=
  matches_iff check_0aed0c475d80_9 e c
example : tests check_0aed0c475d80_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十六条（节选）　鼓励非国有红色文化资源所有人将红色文化资源捐赠或者出借给财政投资设立的收藏单位。
鼓励事项
-/
def check_0aed0c475d80_16 : Rule := ⟨.encourage, "", none, "非国有红色文化资源所有人将红色文化资源捐赠或者出借给财政投资设立的收藏单位"⟩
theorem rule_0aed0c475d80_16 (e : Evidence) (c : Claim) :
    review check_0aed0c475d80_16 e c = .matchesText ↔ applies check_0aed0c475d80_16 e c :=
  matches_iff check_0aed0c475d80_16 e c
example : tests check_0aed0c475d80_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十五条（节选）　鼓励和支持符合条件的风筝文化产业从业人员申报各级非物质文化遗产代表性传承人。
鼓励与支持事项
-/
def check_167b85096c28_15 : Rule := ⟨.both, "", some "符合条件的", "风筝文化产业从业人员申报各级非物质文化遗产代表性传承人"⟩
theorem rule_167b85096c28_15 (e : Evidence) (c : Claim) :
    review check_167b85096c28_15 e c = .matchesText ↔ applies check_167b85096c28_15 e c :=
  matches_iff check_167b85096c28_15 e c
example : tests check_167b85096c28_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十六条（节选）　鼓励风筝类非物质文化遗产代表性传承人、工艺美术大师参与学校授课和教学科研。
鼓励事项
-/
def check_167b85096c28_16 : Rule := ⟨.encourage, "", none, "风筝类非物质文化遗产代表性传承人、工艺美术大师参与学校授课和教学科研"⟩
theorem rule_167b85096c28_16 (e : Evidence) (c : Claim) :
    review check_167b85096c28_16 e c = .matchesText ↔ applies check_167b85096c28_16 e c :=
  matches_iff check_167b85096c28_16 e c
example : tests check_167b85096c28_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
