import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过投资、捐赠、志愿服务等方式参与传统村落保护，建立健全传统村落保护志愿者服务机制。
政策表述与事项
-/
def check_6bd8705c5241_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过投资、捐赠、志愿服务等方式参与传统村落保护，建立健全传统村落保护志愿者服务机制"⟩
theorem rule_6bd8705c5241_7 (e : Evidence) (cs : List Claim) :
    review check_6bd8705c5241_7 e cs = .matchesText ↔ applies check_6bd8705c5241_7 e cs :=
  matches_iff check_6bd8705c5241_7 e cs
example : tests check_6bd8705c5241_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十九条（节选）　鼓励村（居）民依法以房屋、资金和农村土地经营权等入股的方式，从事生态旅游、民宿、农耕体验、文化创意等特色经营活动，参与传统村落保护利用。
政策表述与事项
-/
def check_6bd8705c5241_29 : Rule := ⟨"", [.encourage], .none, "村（居）民依法以房屋、资金和农村土地经营权等入股的方式，从事生态旅游、民宿、农耕体验、文化创意等特色经营活动，参与传统村落保护利用"⟩
theorem rule_6bd8705c5241_29 (e : Evidence) (cs : List Claim) :
    review check_6bd8705c5241_29 e cs = .matchesText ↔ applies check_6bd8705c5241_29 e cs :=
  matches_iff check_6bd8705c5241_29 e cs
example : tests check_6bd8705c5241_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十六条（节选）　鼓励开展全民健身科学研究，运用互联网、大数据、人工智能等数字化技术在全民健身服务领域的应用，提升全民健康服务保障水平。
政策表述与事项
-/
def check_c77e3f17aa62_16 : Rule := ⟨"", [.encourage], .none, "开展全民健身科学研究，运用互联网、大数据、人工智能等数字化技术在全民健身服务领域的应用，提升全民健康服务保障水平"⟩
theorem rule_c77e3f17aa62_16 (e : Evidence) (cs : List Claim) :
    review check_c77e3f17aa62_16 e cs = .matchesText ↔ applies check_c77e3f17aa62_16 e cs :=
  matches_iff check_c77e3f17aa62_16 e cs
example : tests check_c77e3f17aa62_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十六条（节选）　鼓励将二次供水设施移交供水单位管理，实行与城镇公共供水管网一体化、专业化运行维护。
政策表述与事项
-/
def check_ce0b0a05f96d_16 : Rule := ⟨"", [.encourage], .none, "将二次供水设施移交供水单位管理，实行与城镇公共供水管网一体化、专业化运行维护"⟩
theorem rule_ce0b0a05f96d_16 (e : Evidence) (cs : List Claim) :
    review check_ce0b0a05f96d_16 e cs = .matchesText ↔ applies check_ce0b0a05f96d_16 e cs :=
  matches_iff check_ce0b0a05f96d_16 e cs
example : tests check_ce0b0a05f96d_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第八条（节选）　鼓励、支持有关企业和行业协会制定、实施建筑工地扬尘污染防治规范，加强自律管理。
政策表述与事项
-/
def check_f964e7431002_8 : Rule := ⟨"", [.encourage, .support], .none, "有关企业和行业协会制定、实施建筑工地扬尘污染防治规范，加强自律管理"⟩
theorem rule_f964e7431002_8 (e : Evidence) (cs : List Claim) :
    review check_f964e7431002_8 e cs = .matchesText ↔ applies check_f964e7431002_8 e cs :=
  matches_iff check_f964e7431002_8 e cs
example : tests check_f964e7431002_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第二十七条（节选）　鼓励企业和科研机构开展潼关肉夹馍技术创新、产品创新、经营模式创新，开发适应市场需求的新产品、新业态。
政策表述与事项
-/
def check_8836b28851b8_27 : Rule := ⟨"", [.encourage], .none, "企业和科研机构开展潼关肉夹馍技术创新、产品创新、经营模式创新，开发适应市场需求的新产品、新业态"⟩
theorem rule_8836b28851b8_27 (e : Evidence) (cs : List Claim) :
    review check_8836b28851b8_27 e cs = .matchesText ↔ applies check_8836b28851b8_27 e cs :=
  matches_iff check_8836b28851b8_27 e cs
example : tests check_8836b28851b8_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第三十七条（节选）　支持社会力量依法依规合理利用古城文物资源，提供多样化多层次的文化产品与服务。
政策表述与事项
-/
def check_8710586137b1_37 : Rule := ⟨"", [.support], .none, "社会力量依法依规合理利用古城文物资源，提供多样化多层次的文化产品与服务"⟩
theorem rule_8710586137b1_37 (e : Evidence) (cs : List Claim) :
    review check_8710586137b1_37 e cs = .matchesText ↔ applies check_8710586137b1_37 e cs :=
  matches_iff check_8710586137b1_37 e cs
example : tests check_8710586137b1_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十九条（节选）　鼓励支持社会组织和个人设立魏长城文化展览馆，开发魏长城历史文化讲解、数字展示等内容，宣传展示魏长城文化。
政策表述与事项
-/
def check_96824477e22c_19 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人设立魏长城文化展览馆，开发魏长城历史文化讲解、数字展示等内容，宣传展示魏长城文化"⟩
theorem rule_96824477e22c_19 (e : Evidence) (cs : List Claim) :
    review check_96824477e22c_19 e cs = .matchesText ↔ applies check_96824477e22c_19 e cs :=
  matches_iff check_96824477e22c_19 e cs
example : tests check_96824477e22c_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十一条（节选）　鼓励开发与魏长城文化相关的文创产品、旅游线路，推动魏长城保护与旅游业融合发展。
政策表述与事项
-/
def check_96824477e22c_21 : Rule := ⟨"", [.encourage], .none, "开发与魏长城文化相关的文创产品、旅游线路，推动魏长城保护与旅游业融合发展"⟩
theorem rule_96824477e22c_21 (e : Evidence) (cs : List Claim) :
    review check_96824477e22c_21 e cs = .matchesText ↔ applies check_96824477e22c_21 e cs :=
  matches_iff check_96824477e22c_21 e cs
example : tests check_96824477e22c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
