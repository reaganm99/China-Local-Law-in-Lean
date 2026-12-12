import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第七条（节选）　鼓励企业和个人依法参与投资建设公共停车场。
鼓励事项
-/
def check_9fa9361329b2_7 : Rule := ⟨.encourage, "", none, "企业和个人依法参与投资建设公共停车场"⟩
theorem rule_9fa9361329b2_7 (e : Evidence) (c : Claim) :
    review check_9fa9361329b2_7 e c = .matchesText ↔ applies check_9fa9361329b2_7 e c :=
  matches_iff check_9fa9361329b2_7 e c
example : tests check_9fa9361329b2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十三条（节选）　鼓励综合利用地下空间等资源建设公共停车场；
鼓励事项
-/
def check_9fa9361329b2_13 : Rule := ⟨.encourage, "", none, "综合利用地下空间等资源建设公共停车场"⟩
theorem rule_9fa9361329b2_13 (e : Evidence) (c : Claim) :
    review check_9fa9361329b2_13 e c = .matchesText ↔ applies check_9fa9361329b2_13 e c :=
  matches_iff check_9fa9361329b2_13 e c
example : tests check_9fa9361329b2_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第七条（节选）　鼓励支持个人参加市容和环境卫生志愿服务、公益活动。
鼓励与支持事项
-/
def check_1afae8ff2aa6_7 : Rule := ⟨.both, "", none, "个人参加市容和环境卫生志愿服务、公益活动"⟩
theorem rule_1afae8ff2aa6_7 (e : Evidence) (c : Claim) :
    review check_1afae8ff2aa6_7 e c = .matchesText ↔ applies check_1afae8ff2aa6_7 e c :=
  matches_iff check_1afae8ff2aa6_7 e c
example : tests check_1afae8ff2aa6_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十一条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车。
鼓励事项
-/
def check_1663955cf742_11 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车"⟩
theorem rule_1663955cf742_11 (e : Evidence) (c : Claim) :
    review check_1663955cf742_11 e c = .matchesText ↔ applies check_1663955cf742_11 e c :=
  matches_iff check_1663955cf742_11 e c
example : tests check_1663955cf742_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十条（节选）　鼓励和支持学术、艺术团体和个人从事畲族文化的研究和艺术创作。
鼓励与支持事项
-/
def check_d8a11a7b0d59_20 : Rule := ⟨.both, "", none, "学术、艺术团体和个人从事畲族文化的研究和艺术创作"⟩
theorem rule_d8a11a7b0d59_20 (e : Evidence) (c : Claim) :
    review check_d8a11a7b0d59_20 e c = .matchesText ↔ applies check_d8a11a7b0d59_20 e c :=
  matches_iff check_d8a11a7b0d59_20 e c
example : tests check_d8a11a7b0d59_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十六条（节选）　鼓励在医疗卫生、劳动关系、道路交通、物业管理、金融保险、知识产权、快递物流等矛盾纠纷易发、多发领域设立行业性专业性人民调解委员会。
鼓励事项
-/
def check_cc412dd96e5b_16 : Rule := ⟨.encourage, "", none, "在医疗卫生、劳动关系、道路交通、物业管理、金融保险、知识产权、快递物流等矛盾纠纷易发、多发领域设立行业性专业性人民调解委员会"⟩
theorem rule_cc412dd96e5b_16 (e : Evidence) (c : Claim) :
    review check_cc412dd96e5b_16 e c = .matchesText ↔ applies check_cc412dd96e5b_16 e c :=
  matches_iff check_cc412dd96e5b_16 e c
example : tests check_cc412dd96e5b_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十八条（节选）　鼓励单位和个人将收藏的红色文化资料、实物捐赠、出借给政府设立的收藏、研究等文化机构。
鼓励事项
-/
def check_1ba834c66766_18 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色文化资料、实物捐赠、出借给政府设立的收藏、研究等文化机构"⟩
theorem rule_1ba834c66766_18 (e : Evidence) (c : Claim) :
    review check_1ba834c66766_18 e c = .matchesText ↔ applies check_1ba834c66766_18 e c :=
  matches_iff check_1ba834c66766_18 e c
example : tests check_1ba834c66766_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十二条（节选）　鼓励社会各界开展与红色文化遗存有关的理论和应用研究。
鼓励事项
-/
def check_1ba834c66766_22 : Rule := ⟨.encourage, "", none, "社会各界开展与红色文化遗存有关的理论和应用研究"⟩
theorem rule_1ba834c66766_22 (e : Evidence) (c : Claim) :
    review check_1ba834c66766_22 e c = .matchesText ↔ applies check_1ba834c66766_22 e c :=
  matches_iff check_1ba834c66766_22 e c
example : tests check_1ba834c66766_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织参与流域生态环境保护工作。
鼓励与支持事项
-/
def check_7d4f54d272e5_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与流域生态环境保护工作"⟩
theorem rule_7d4f54d272e5_6 (e : Evidence) (c : Claim) :
    review check_7d4f54d272e5_6 e c = .matchesText ↔ applies check_7d4f54d272e5_6 e c :=
  matches_iff check_7d4f54d272e5_6 e c
example : tests check_7d4f54d272e5_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
