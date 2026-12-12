import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过捐赠、资助、志愿服务等方式参与国家湿地公园的宣传、保护和建设工作。
鼓励事项
-/
def check_0cf21354c052_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过捐赠、资助、志愿服务等方式参与国家湿地公园的宣传、保护和建设工作"⟩
theorem rule_0cf21354c052_7 (e : Evidence) (c : Claim) :
    review check_0cf21354c052_7 e c = .matchesText ↔ applies check_0cf21354c052_7 e c :=
  matches_iff check_0cf21354c052_7 e c
example : tests check_0cf21354c052_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十二条（节选）　鼓励社会组织、志愿服务组织和志愿者开展城市生活垃圾分类的宣传等活动。
鼓励事项
-/
def check_fd6de7a768f1_22 : Rule := ⟨.encourage, "", none, "社会组织、志愿服务组织和志愿者开展城市生活垃圾分类的宣传等活动"⟩
theorem rule_fd6de7a768f1_22 (e : Evidence) (c : Claim) :
    review check_fd6de7a768f1_22 e c = .matchesText ↔ applies check_fd6de7a768f1_22 e c :=
  matches_iff check_fd6de7a768f1_22 e c
example : tests check_fd6de7a768f1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十三条（节选）　鼓励社会力量通过投资、捐赠等方式参与城市生活垃圾的分类、收集、运输及处理工作。
鼓励事项
-/
def check_fd6de7a768f1_23 : Rule := ⟨.encourage, "", none, "社会力量通过投资、捐赠等方式参与城市生活垃圾的分类、收集、运输及处理工作"⟩
theorem rule_fd6de7a768f1_23 (e : Evidence) (c : Claim) :
    review check_fd6de7a768f1_23 e c = .matchesText ↔ applies check_fd6de7a768f1_23 e c :=
  matches_iff check_fd6de7a768f1_23 e c
example : tests check_fd6de7a768f1_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十八条（节选）　鼓励单位和个人利用煤矸石进行井下充填、发电、筑路、土地复垦、生产建筑材料、回收矿产品、制取化工产品等综合利用活动。
鼓励事项
-/
def check_d442be7e0010_28 : Rule := ⟨.encourage, "", none, "单位和个人利用煤矸石进行井下充填、发电、筑路、土地复垦、生产建筑材料、回收矿产品、制取化工产品等综合利用活动"⟩
theorem rule_d442be7e0010_28 (e : Evidence) (c : Claim) :
    review check_d442be7e0010_28 e c = .matchesText ↔ applies check_d442be7e0010_28 e c :=
  matches_iff check_d442be7e0010_28 e c
example : tests check_d442be7e0010_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十一条（节选）　鼓励生产、销售和使用低（无）挥发性有机物含量的原材料和产品。
鼓励事项
-/
def check_d442be7e0010_31 : Rule := ⟨.encourage, "", none, "生产、销售和使用低（无）挥发性有机物含量的原材料和产品"⟩
theorem rule_d442be7e0010_31 (e : Evidence) (c : Claim) :
    review check_d442be7e0010_31 e c = .matchesText ↔ applies check_d442be7e0010_31 e c :=
  matches_iff check_d442be7e0010_31 e c
example : tests check_d442be7e0010_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十五条（节选）　鼓励政府机关公务用车以及公交、出租、邮政、物流、市容环境卫生、机场铁路通勤等行业用车优先推广使用新能源或者清洁能源汽车。
鼓励事项
-/
def check_d442be7e0010_35 : Rule := ⟨.encourage, "", none, "政府机关公务用车以及公交、出租、邮政、物流、市容环境卫生、机场铁路通勤等行业用车优先推广使用新能源或者清洁能源汽车"⟩
theorem rule_d442be7e0010_35 (e : Evidence) (c : Claim) :
    review check_d442be7e0010_35 e c = .matchesText ↔ applies check_d442be7e0010_35 e c :=
  matches_iff check_d442be7e0010_35 e c
example : tests check_d442be7e0010_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十四条（节选）　鼓励国家机关、企业事业单位、社会组织和个人开展先进文化传播和科学知识普及活动。
鼓励事项
-/
def check_f2d790909ac1_34 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织和个人开展先进文化传播和科学知识普及活动"⟩
theorem rule_f2d790909ac1_34 (e : Evidence) (c : Claim) :
    review check_f2d790909ac1_34 e c = .matchesText ↔ applies check_f2d790909ac1_34 e c :=
  matches_iff check_f2d790909ac1_34 e c
example : tests check_f2d790909ac1_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十一条（节选）　鼓励公民依法对不文明行为进行劝导。
鼓励事项
-/
def check_f2d790909ac1_41 : Rule := ⟨.encourage, "", none, "公民依法对不文明行为进行劝导"⟩
theorem rule_f2d790909ac1_41 (e : Evidence) (c : Claim) :
    review check_f2d790909ac1_41 e c = .matchesText ↔ applies check_f2d790909ac1_41 e c :=
  matches_iff check_f2d790909ac1_41 e c
example : tests check_f2d790909ac1_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十一条（节选）　鼓励为文物建筑投保火灾公众责任保险等商业保险。
鼓励事项
-/
def check_ba257292c685_41 : Rule := ⟨.encourage, "", none, "为文物建筑投保火灾公众责任保险等商业保险"⟩
theorem rule_ba257292c685_41 (e : Evidence) (c : Claim) :
    review check_ba257292c685_41 e c = .matchesText ↔ applies check_ba257292c685_41 e c :=
  matches_iff check_ba257292c685_41 e c
example : tests check_ba257292c685_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第九条（节选）　鼓励开发历史文化、革命传统、民俗风情、森林生态等具有临汾特色的人文资源和自然资源。
鼓励事项
-/
def check_02a3183be6c9_9 : Rule := ⟨.encourage, "", none, "开发历史文化、革命传统、民俗风情、森林生态等具有临汾特色的人文资源和自然资源"⟩
theorem rule_02a3183be6c9_9 (e : Evidence) (c : Claim) :
    review check_02a3183be6c9_9 e c = .matchesText ↔ applies check_02a3183be6c9_9 e c :=
  matches_iff check_02a3183be6c9_9 e c
example : tests check_02a3183be6c9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第十四条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合国家标准的电动自行车。
鼓励事项
-/
def check_b2dfcd624314_14 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合国家标准的电动自行车"⟩
theorem rule_b2dfcd624314_14 (e : Evidence) (c : Claim) :
    review check_b2dfcd624314_14 e c = .matchesText ↔ applies check_b2dfcd624314_14 e c :=
  matches_iff check_b2dfcd624314_14 e c
example : tests check_b2dfcd624314_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十四条（节选）　鼓励电动自行车所有人投保第三者责任险、人身伤害险和财产损失险。
鼓励事项
-/
def check_b2dfcd624314_34 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、人身伤害险和财产损失险"⟩
theorem rule_b2dfcd624314_34 (e : Evidence) (c : Claim) :
    review check_b2dfcd624314_34 e c = .matchesText ↔ applies check_b2dfcd624314_34 e c :=
  matches_iff check_b2dfcd624314_34 e c
example : tests check_b2dfcd624314_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十九条（节选）　鼓励单位和个人将收藏的红色文化资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_91d93685b12e_19 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色文化资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_91d93685b12e_19 (e : Evidence) (c : Claim) :
    review check_91d93685b12e_19 e c = .matchesText ↔ applies check_91d93685b12e_19 e c :=
  matches_iff check_91d93685b12e_19 e c
example : tests check_91d93685b12e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十六条（节选）　鼓励和支持文艺工作者、文艺创作团体、文创企业创作以传承和弘扬红色文化资源为主题的文艺作品。
鼓励与支持事项
-/
def check_91d93685b12e_26 : Rule := ⟨.both, "", none, "文艺工作者、文艺创作团体、文创企业创作以传承和弘扬红色文化资源为主题的文艺作品"⟩
theorem rule_91d93685b12e_26 (e : Evidence) (c : Claim) :
    review check_91d93685b12e_26 e c = .matchesText ↔ applies check_91d93685b12e_26 e c :=
  matches_iff check_91d93685b12e_26 e c
example : tests check_91d93685b12e_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
