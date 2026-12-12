import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二十二条（节选）　支持集体经济组织和当地居民利用古香榧群资源发展林下经济和健康养生、休闲观光等业态。
支持事项
-/
def check_f2245953167f_22 : Rule := ⟨.support, "", none, "集体经济组织和当地居民利用古香榧群资源发展林下经济和健康养生、休闲观光等业态"⟩
theorem rule_f2245953167f_22 (e : Evidence) (c : Claim) :
    review check_f2245953167f_22 e c = .matchesText ↔ applies check_f2245953167f_22 e c :=
  matches_iff check_f2245953167f_22 e c
example : tests check_f2245953167f_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十五条（节选）　鼓励利用历史建筑开设博物馆、陈列馆、纪念馆和传统商铺等,对历史文化遗产进行展示。
鼓励事项
-/
def check_d94837381a7b_35 : Rule := ⟨.encourage, "", none, "利用历史建筑开设博物馆、陈列馆、纪念馆和传统商铺等,对历史文化遗产进行展示"⟩
theorem rule_d94837381a7b_35 (e : Evidence) (c : Claim) :
    review check_d94837381a7b_35 e c = .matchesText ↔ applies check_d94837381a7b_35 e c :=
  matches_iff check_d94837381a7b_35 e c
example : tests check_d94837381a7b_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十条（节选）　鼓励公民、法人和其他组织向市、县（市、区）相关部门提供名人文化资源线索和资料。
鼓励事项
-/
def check_2a953d9968cd_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向市、县（市、区）相关部门提供名人文化资源线索和资料"⟩
theorem rule_2a953d9968cd_10 (e : Evidence) (c : Claim) :
    review check_2a953d9968cd_10 e c = .matchesText ↔ applies check_2a953d9968cd_10 e c :=
  matches_iff check_2a953d9968cd_10 e c
example : tests check_2a953d9968cd_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十九条（节选）　支持档案馆、博物馆、纪念馆、方志馆、艺术馆、图书馆、文史馆等收藏、研究单位对名人文化资源中的重要档案、文献、手稿、声像资料和实物等进行征集、收购。
支持事项
-/
def check_2a953d9968cd_19 : Rule := ⟨.support, "", none, "档案馆、博物馆、纪念馆、方志馆、艺术馆、图书馆、文史馆等收藏、研究单位对名人文化资源中的重要档案、文献、手稿、声像资料和实物等进行征集、收购"⟩
theorem rule_2a953d9968cd_19 (e : Evidence) (c : Claim) :
    review check_2a953d9968cd_19 e c = .matchesText ↔ applies check_2a953d9968cd_19 e c :=
  matches_iff check_2a953d9968cd_19 e c
example : tests check_2a953d9968cd_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十四条（节选）　鼓励档案馆、博物馆、纪念馆、方志馆、艺术馆、图书馆、文史馆等收藏、研究单位开展名人文化资源专题展览、公益讲座、媒体宣传、阅读推广等活动。
鼓励事项
-/
def check_2a953d9968cd_24 : Rule := ⟨.encourage, "", none, "档案馆、博物馆、纪念馆、方志馆、艺术馆、图书馆、文史馆等收藏、研究单位开展名人文化资源专题展览、公益讲座、媒体宣传、阅读推广等活动"⟩
theorem rule_2a953d9968cd_24 (e : Evidence) (c : Claim) :
    review check_2a953d9968cd_24 e c = .matchesText ↔ applies check_2a953d9968cd_24 e c :=
  matches_iff check_2a953d9968cd_24 e c
example : tests check_2a953d9968cd_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十九条（节选）　鼓励和支持公民参加志愿服务活动和依法设立志愿服务组织。
鼓励与支持事项
-/
def check_77715e9478cf_19 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_77715e9478cf_19 (e : Evidence) (c : Claim) :
    review check_77715e9478cf_19 e c = .matchesText ↔ applies check_77715e9478cf_19 e c :=
  matches_iff check_77715e9478cf_19 e c
example : tests check_77715e9478cf_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十九条（节选）　鼓励公民依法开展文明行为宣传和不文明行为劝导等活动。
鼓励事项
-/
def check_77715e9478cf_29 : Rule := ⟨.encourage, "", none, "公民依法开展文明行为宣传和不文明行为劝导等活动"⟩
theorem rule_77715e9478cf_29 (e : Evidence) (c : Claim) :
    review check_77715e9478cf_29 e c = .matchesText ↔ applies check_77715e9478cf_29 e c :=
  matches_iff check_77715e9478cf_29 e c
example : tests check_77715e9478cf_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十六条（节选）　鼓励和支持金融机构提供知识产权质押融资、资产证券化、保险等金融服务。
鼓励与支持事项
-/
def check_aeebc9a1b2d1_26 : Rule := ⟨.both, "", none, "金融机构提供知识产权质押融资、资产证券化、保险等金融服务"⟩
theorem rule_aeebc9a1b2d1_26 (e : Evidence) (c : Claim) :
    review check_aeebc9a1b2d1_26 e c = .matchesText ↔ applies check_aeebc9a1b2d1_26 e c :=
  matches_iff check_aeebc9a1b2d1_26 e c
example : tests check_aeebc9a1b2d1_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十七条（节选）　鼓励国家机关、企事业单位等各类组织为越剧公益性活动提供自有场所、设施、设备、媒介资源。
鼓励事项
-/
def check_da67583dbcee_27 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位等各类组织为越剧公益性活动提供自有场所、设施、设备、媒介资源"⟩
theorem rule_da67583dbcee_27 (e : Evidence) (c : Claim) :
    review check_da67583dbcee_27 e c = .matchesText ↔ applies check_da67583dbcee_27 e c :=
  matches_iff check_da67583dbcee_27 e c
example : tests check_da67583dbcee_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十一条（节选）　鼓励绍兴老字号市场主体建立和完善适应社会主义市场经济发展要求的现代企业制度。
鼓励事项
-/
def check_bb72ebc40a63_21 : Rule := ⟨.encourage, "", none, "绍兴老字号市场主体建立和完善适应社会主义市场经济发展要求的现代企业制度"⟩
theorem rule_bb72ebc40a63_21 (e : Evidence) (c : Claim) :
    review check_bb72ebc40a63_21 e c = .matchesText ↔ applies check_bb72ebc40a63_21 e c :=
  matches_iff check_bb72ebc40a63_21 e c
example : tests check_bb72ebc40a63_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
