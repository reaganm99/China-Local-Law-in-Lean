import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第九条（节选）　鼓励社会力量投资或者以其他方式参与伍姓湖的保护与利用。
鼓励事项
-/
def check_20af533136c1_9 : Rule := ⟨.encourage, "", none, "社会力量投资或者以其他方式参与伍姓湖的保护与利用"⟩
theorem rule_20af533136c1_9 (e : Evidence) (c : Claim) :
    review check_20af533136c1_9 e c = .matchesText ↔ applies check_20af533136c1_9 e c :=
  matches_iff check_20af533136c1_9 e c
example : tests check_20af533136c1_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第六条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与国家湿地公园保护活动。
鼓励事项
-/
def check_e4ea228da7ef_6 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与国家湿地公园保护活动"⟩
theorem rule_e4ea228da7ef_6 (e : Evidence) (c : Claim) :
    review check_e4ea228da7ef_6 e c = .matchesText ↔ applies check_e4ea228da7ef_6 e c :=
  matches_iff check_e4ea228da7ef_6 e c
example : tests check_e4ea228da7ef_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第十条（节选）　鼓励物业服务企业、业主和物业使用人投保火灾公众责任保险、家庭财产险等火灾相关保险。
鼓励事项
-/
def check_f236c8fc8fb0_10 : Rule := ⟨.encourage, "", none, "物业服务企业、业主和物业使用人投保火灾公众责任保险、家庭财产险等火灾相关保险"⟩
theorem rule_f236c8fc8fb0_10 (e : Evidence) (c : Claim) :
    review check_f236c8fc8fb0_10 e c = .matchesText ↔ applies check_f236c8fc8fb0_10 e c :=
  matches_iff check_f236c8fc8fb0_10 e c
example : tests check_f236c8fc8fb0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第十七条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等单位的专用停车场在空闲时段向社会开放；
鼓励事项
-/
def check_91f42dcfaf89_17 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等单位的专用停车场在空闲时段向社会开放"⟩
theorem rule_91f42dcfaf89_17 (e : Evidence) (c : Claim) :
    review check_91f42dcfaf89_17 e c = .matchesText ↔ applies check_91f42dcfaf89_17 e c :=
  matches_iff check_91f42dcfaf89_17 e c
example : tests check_91f42dcfaf89_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第八条（节选）　鼓励引导社会资金参与涑水河流域生态修复与保护。
鼓励事项
-/
def check_9e1b5bf1216a_8 : Rule := ⟨.encourage, "", none, "引导社会资金参与涑水河流域生态修复与保护"⟩
theorem rule_9e1b5bf1216a_8 (e : Evidence) (c : Claim) :
    review check_9e1b5bf1216a_8 e c = .matchesText ↔ applies check_9e1b5bf1216a_8 e c :=
  matches_iff check_9e1b5bf1216a_8 e c
example : tests check_9e1b5bf1216a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第十条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_d2a646298fb4_10 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车"⟩
theorem rule_d2a646298fb4_10 (e : Evidence) (c : Claim) :
    review check_d2a646298fb4_10 e c = .matchesText ↔ applies check_d2a646298fb4_10 e c :=
  matches_iff check_d2a646298fb4_10 e c
example : tests check_d2a646298fb4_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十二条（节选）　鼓励电动自行车所有人投保电动自行车第三者责任保险、驾乘人员人身意外伤害保险等险种。
鼓励事项
-/
def check_d2a646298fb4_22 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保电动自行车第三者责任保险、驾乘人员人身意外伤害保险等险种"⟩
theorem rule_d2a646298fb4_22 (e : Evidence) (c : Claim) :
    review check_d2a646298fb4_22 e c = .matchesText ↔ applies check_d2a646298fb4_22 e c :=
  matches_iff check_d2a646298fb4_22 e c
example : tests check_d2a646298fb4_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第八条（节选）　支持和鼓励自然人、法人、非法人组织依法开展盐湖保护和利用的研究工作。
鼓励与支持事项
-/
def check_4e761cd0c6ec_8 : Rule := ⟨.both, "", none, "自然人、法人、非法人组织依法开展盐湖保护和利用的研究工作"⟩
theorem rule_4e761cd0c6ec_8 (e : Evidence) (c : Claim) :
    review check_4e761cd0c6ec_8 e c = .matchesText ↔ applies check_4e761cd0c6ec_8 e c :=
  matches_iff check_4e761cd0c6ec_8 e c
example : tests check_4e761cd0c6ec_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第二十一条（节选）　鼓励发展具有运城盐文化特色、体现盐湖深厚历史文化底蕴的旅游产业。
鼓励事项
-/
def check_4e761cd0c6ec_21 : Rule := ⟨.encourage, "", none, "发展具有运城盐文化特色、体现盐湖深厚历史文化底蕴的旅游产业"⟩
theorem rule_4e761cd0c6ec_21 (e : Evidence) (c : Claim) :
    review check_4e761cd0c6ec_21 e c = .matchesText ↔ applies check_4e761cd0c6ec_21 e c :=
  matches_iff check_4e761cd0c6ec_21 e c
example : tests check_4e761cd0c6ec_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十六条（节选）　鼓励运用数字扫描、人工智能、虚拟现实等现代科技手段对遗址进行数据采集、复原展示、创新利用。
鼓励事项
-/
def check_66cb47dcb11d_26 : Rule := ⟨.encourage, "", none, "运用数字扫描、人工智能、虚拟现实等现代科技手段对遗址进行数据采集、复原展示、创新利用"⟩
theorem rule_66cb47dcb11d_26 (e : Evidence) (c : Claim) :
    review check_66cb47dcb11d_26 e c = .matchesText ↔ applies check_66cb47dcb11d_26 e c :=
  matches_iff check_66cb47dcb11d_26 e c
example : tests check_66cb47dcb11d_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
