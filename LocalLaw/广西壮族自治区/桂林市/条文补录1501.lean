import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二十七条（节选）　支持和鼓励有条件的相关行业协会、动物保护组织等社会组织依法设立犬只收容救助场所。
鼓励与支持事项
-/
def check_01e2342ef382_27 : Rule := ⟨.both, "", some "有条件的", "相关行业协会、动物保护组织等社会组织依法设立犬只收容救助场所"⟩
theorem rule_01e2342ef382_27 (e : Evidence) (c : Claim) :
    review check_01e2342ef382_27 e c = .matchesText ↔ applies check_01e2342ef382_27 e c :=
  matches_iff check_01e2342ef382_27 e c
example : tests check_01e2342ef382_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第六条（节选）　鼓励社会投资参与喀斯特景观资源可持续利用工作。
鼓励事项
-/
def check_1b515a7a18f3_6 : Rule := ⟨.encourage, "", none, "社会投资参与喀斯特景观资源可持续利用工作"⟩
theorem rule_1b515a7a18f3_6 (e : Evidence) (c : Claim) :
    review check_1b515a7a18f3_6 e c = .matchesText ↔ applies check_1b515a7a18f3_6 e c :=
  matches_iff check_1b515a7a18f3_6 e c
example : tests check_1b515a7a18f3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十一条（节选）　鼓励利用城乡民俗、古民居、古村落等历史文化和生态农业、生态环境等资源开展旅游经营活动。
鼓励事项
-/
def check_21f5f5333ce7_31 : Rule := ⟨.encourage, "", none, "利用城乡民俗、古民居、古村落等历史文化和生态农业、生态环境等资源开展旅游经营活动"⟩
theorem rule_21f5f5333ce7_31 (e : Evidence) (c : Claim) :
    review check_21f5f5333ce7_31 e c = .matchesText ↔ applies check_21f5f5333ce7_31 e c :=
  matches_iff check_21f5f5333ce7_31 e c
example : tests check_21f5f5333ce7_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十一条（节选）　鼓励和支持符合条件的桂林米粉产业生产经营者申报高新技术企业、创新型企业、专精特新中小企业。
鼓励与支持事项
-/
def check_5b2b4ccb410b_11 : Rule := ⟨.both, "", some "符合条件的", "桂林米粉产业生产经营者申报高新技术企业、创新型企业、专精特新中小企业"⟩
theorem rule_5b2b4ccb410b_11 (e : Evidence) (c : Claim) :
    review check_5b2b4ccb410b_11 e c = .matchesText ↔ applies check_5b2b4ccb410b_11 e c :=
  matches_iff check_5b2b4ccb410b_11 e c
example : tests check_5b2b4ccb410b_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第九条（节选）　鼓励通过社会捐赠等方式筹集灵渠保护资金。
鼓励事项
-/
def check_7d08e748f54f_9 : Rule := ⟨.encourage, "", none, "通过社会捐赠等方式筹集灵渠保护资金"⟩
theorem rule_7d08e748f54f_9 (e : Evidence) (c : Claim) :
    review check_7d08e748f54f_9 e c = .matchesText ↔ applies check_7d08e748f54f_9 e c :=
  matches_iff check_7d08e748f54f_9 e c
example : tests check_7d08e748f54f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三十三条（节选）　鼓励旅游企业、景点、景区、公园推出具有石刻历史文化特色的旅游项目。
鼓励事项
-/
def check_3054a57c1cae_33 : Rule := ⟨.encourage, "", none, "旅游企业、景点、景区、公园推出具有石刻历史文化特色的旅游项目"⟩
theorem rule_3054a57c1cae_33 (e : Evidence) (c : Claim) :
    review check_3054a57c1cae_33 e c = .matchesText ↔ applies check_3054a57c1cae_33 e c :=
  matches_iff check_3054a57c1cae_33 e c
example : tests check_3054a57c1cae_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十六条（节选）　鼓励社会各界积极参与和开展与红军长征湘江战役红色资源有关的学习宣传、理论研究、学术交流等活动。
鼓励事项
-/
def check_dc4a1faa0598_16 : Rule := ⟨.encourage, "", none, "社会各界积极参与和开展与红军长征湘江战役红色资源有关的学习宣传、理论研究、学术交流等活动"⟩
theorem rule_dc4a1faa0598_16 (e : Evidence) (c : Claim) :
    review check_dc4a1faa0598_16 e c = .matchesText ↔ applies check_dc4a1faa0598_16 e c :=
  matches_iff check_dc4a1faa0598_16 e c
example : tests check_dc4a1faa0598_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
