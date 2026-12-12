import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第八条（节选）　鼓励社会力量设奖对科技特派员进行表彰奖励。
鼓励事项
-/
def check_1337f75b0e61_8 : Rule := ⟨.encourage, "", none, "社会力量设奖对科技特派员进行表彰奖励"⟩
theorem rule_1337f75b0e61_8 (e : Evidence) (c : Claim) :
    review check_1337f75b0e61_8 e c = .matchesText ↔ applies check_1337f75b0e61_8 e c :=
  matches_iff check_1337f75b0e61_8 e c
example : tests check_1337f75b0e61_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十一条（节选）　鼓励知名专家设立以个人名字命名的科技特派员服务团队。
鼓励事项
-/
def check_1337f75b0e61_11 : Rule := ⟨.encourage, "", none, "知名专家设立以个人名字命名的科技特派员服务团队"⟩
theorem rule_1337f75b0e61_11 (e : Evidence) (c : Claim) :
    review check_1337f75b0e61_11 e c = .matchesText ↔ applies check_1337f75b0e61_11 e c :=
  matches_iff check_1337f75b0e61_11 e c
example : tests check_1337f75b0e61_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第五条（节选）　鼓励将廊桥保护管理工作要求纳入村规民约。
鼓励事项
-/
def check_9abaa1212eef_5 : Rule := ⟨.encourage, "", none, "将廊桥保护管理工作要求纳入村规民约"⟩
theorem rule_9abaa1212eef_5 (e : Evidence) (c : Claim) :
    review check_9abaa1212eef_5 e c = .matchesText ↔ applies check_9abaa1212eef_5 e c :=
  matches_iff check_9abaa1212eef_5 e c
example : tests check_9abaa1212eef_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十七条（节选）　鼓励和支持各类历史文化遗产的合理利用和有序开放。
鼓励与支持事项
-/
def check_9db674fea313_37 : Rule := ⟨.both, "", none, "各类历史文化遗产的合理利用和有序开放"⟩
theorem rule_9db674fea313_37 (e : Evidence) (c : Claim) :
    review check_9db674fea313_37 e c = .matchesText ↔ applies check_9db674fea313_37 e c :=
  matches_iff check_9db674fea313_37 e c
example : tests check_9db674fea313_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十八条（节选）　鼓励利用历史建筑开设博物馆、陈列馆、纪念馆、传统作坊或者开办特色民宿等与传统文化相协调的经营活动。
鼓励事项
-/
def check_9db674fea313_38 : Rule := ⟨.encourage, "", none, "利用历史建筑开设博物馆、陈列馆、纪念馆、传统作坊或者开办特色民宿等与传统文化相协调的经营活动"⟩
theorem rule_9db674fea313_38 (e : Evidence) (c : Claim) :
    review check_9db674fea313_38 e c = .matchesText ↔ applies check_9db674fea313_38 e c :=
  matches_iff check_9db674fea313_38 e c
example : tests check_9db674fea313_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第四十条（节选）　鼓励老字号原址、原貌保护。
鼓励事项
-/
def check_9db674fea313_40 : Rule := ⟨.encourage, "", none, "老字号原址、原貌保护"⟩
theorem rule_9db674fea313_40 (e : Evidence) (c : Claim) :
    review check_9db674fea313_40 e c = .matchesText ↔ applies check_9db674fea313_40 e c :=
  matches_iff check_9db674fea313_40 e c
example : tests check_9db674fea313_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第四十一条（节选）　鼓励单位和个人参与建瓯地名文化、方言文化、名人文化、美食文化、茶文化、酒文化、竹文化、特色民俗等传统文化的发掘整理和研究记录。
鼓励事项
-/
def check_9db674fea313_41 : Rule := ⟨.encourage, "", none, "单位和个人参与建瓯地名文化、方言文化、名人文化、美食文化、茶文化、酒文化、竹文化、特色民俗等传统文化的发掘整理和研究记录"⟩
theorem rule_9db674fea313_41 (e : Evidence) (c : Claim) :
    review check_9db674fea313_41 e c = .matchesText ↔ applies check_9db674fea313_41 e c :=
  matches_iff check_9db674fea313_41 e c
example : tests check_9db674fea313_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第四十二条（节选）　鼓励单位和个人将具备开放条件的保护对象免费向公众开放。
鼓励事项
-/
def check_9db674fea313_42 : Rule := ⟨.encourage, "", none, "单位和个人将具备开放条件的保护对象免费向公众开放"⟩
theorem rule_9db674fea313_42 (e : Evidence) (c : Claim) :
    review check_9db674fea313_42 e c = .matchesText ↔ applies check_9db674fea313_42 e c :=
  matches_iff check_9db674fea313_42 e c
example : tests check_9db674fea313_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十三条（节选）　鼓励公民依法开展文明行为宣传和不文明行为劝导等活动。
鼓励事项
-/
def check_f5323bec3bc2_33 : Rule := ⟨.encourage, "", none, "公民依法开展文明行为宣传和不文明行为劝导等活动"⟩
theorem rule_f5323bec3bc2_33 (e : Evidence) (c : Claim) :
    review check_f5323bec3bc2_33 e c = .matchesText ↔ applies check_f5323bec3bc2_33 e c :=
  matches_iff check_f5323bec3bc2_33 e c
example : tests check_f5323bec3bc2_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十八条（节选）　鼓励单位、组织和个人将其所收藏的朱子文化资料和实物捐赠或者出借给政府设立的收藏、研究等文化机构。
鼓励事项
-/
def check_e2baa7a7ae66_28 : Rule := ⟨.encourage, "", none, "单位、组织和个人将其所收藏的朱子文化资料和实物捐赠或者出借给政府设立的收藏、研究等文化机构"⟩
theorem rule_e2baa7a7ae66_28 (e : Evidence) (c : Claim) :
    review check_e2baa7a7ae66_28 e c = .matchesText ↔ applies check_e2baa7a7ae66_28 e c :=
  matches_iff check_e2baa7a7ae66_28 e c
example : tests check_e2baa7a7ae66_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十条（节选）　鼓励社会各界开展与朱子文化遗存有关的理论和应用研究。
鼓励事项
-/
def check_e2baa7a7ae66_30 : Rule := ⟨.encourage, "", none, "社会各界开展与朱子文化遗存有关的理论和应用研究"⟩
theorem rule_e2baa7a7ae66_30 (e : Evidence) (c : Claim) :
    review check_e2baa7a7ae66_30 e c = .matchesText ↔ applies check_e2baa7a7ae66_30 e c :=
  matches_iff check_e2baa7a7ae66_30 e c
example : tests check_e2baa7a7ae66_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
