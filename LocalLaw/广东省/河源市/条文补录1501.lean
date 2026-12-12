import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十四条（节选）　鼓励行业协会、商会等社会组织搭建企业家和职业经理人交流学习合作平台。
鼓励事项
-/
def check_f33efc3ecf96_14 : Rule := ⟨.encourage, "", none, "行业协会、商会等社会组织搭建企业家和职业经理人交流学习合作平台"⟩
theorem rule_f33efc3ecf96_14 (e : Evidence) (c : Claim) :
    review check_f33efc3ecf96_14 e c = .matchesText ↔ applies check_f33efc3ecf96_14 e c :=
  matches_iff check_f33efc3ecf96_14 e c
example : tests check_f33efc3ecf96_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十六条（节选）　鼓励支持用人单位通过项目合作、技术引进、联合研发、顾问指导、兼职返聘等方式柔性引进人才。
鼓励与支持事项
-/
def check_f33efc3ecf96_26 : Rule := ⟨.both, "", none, "用人单位通过项目合作、技术引进、联合研发、顾问指导、兼职返聘等方式柔性引进人才"⟩
theorem rule_f33efc3ecf96_26 (e : Evidence) (c : Claim) :
    review check_f33efc3ecf96_26 e c = .matchesText ↔ applies check_f33efc3ecf96_26 e c :=
  matches_iff check_f33efc3ecf96_26 e c
example : tests check_f33efc3ecf96_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十六条（节选）　鼓励和支持开发与鹰嘴蜜桃、猕猴桃、油茶、茶叶、板栗、丝苗米等特色农产品相关的气象指数保险。
鼓励与支持事项
-/
def check_efb98bcf45d6_16 : Rule := ⟨.both, "", none, "开发与鹰嘴蜜桃、猕猴桃、油茶、茶叶、板栗、丝苗米等特色农产品相关的气象指数保险"⟩
theorem rule_efb98bcf45d6_16 (e : Evidence) (c : Claim) :
    review check_efb98bcf45d6_16 e c = .matchesText ↔ applies check_efb98bcf45d6_16 e c :=
  matches_iff check_efb98bcf45d6_16 e c
example : tests check_efb98bcf45d6_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第八条（节选）　鼓励引导社会资本参与农村生活垃圾的清扫、收集、运输和处理。
鼓励事项
-/
def check_c1ef0ed3419a_8 : Rule := ⟨.encourage, "", none, "引导社会资本参与农村生活垃圾的清扫、收集、运输和处理"⟩
theorem rule_c1ef0ed3419a_8 (e : Evidence) (c : Claim) :
    review check_c1ef0ed3419a_8 e c = .matchesText ↔ applies check_c1ef0ed3419a_8 e c :=
  matches_iff check_c1ef0ed3419a_8 e c
example : tests check_c1ef0ed3419a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第十二条（节选）　鼓励单位和个人通过设立社会基金、捐赠、开展志愿服务活动等形式参与恐龙地质遗迹保护、管理与利用工作。
鼓励事项
-/
def check_ba3344b437b2_12 : Rule := ⟨.encourage, "", none, "单位和个人通过设立社会基金、捐赠、开展志愿服务活动等形式参与恐龙地质遗迹保护、管理与利用工作"⟩
theorem rule_ba3344b437b2_12 (e : Evidence) (c : Claim) :
    review check_ba3344b437b2_12 e c = .matchesText ↔ applies check_ba3344b437b2_12 e c :=
  matches_iff check_ba3344b437b2_12 e c
example : tests check_ba3344b437b2_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十九条（节选）　鼓励市场主体参与恐龙地质遗迹科学研究、科学普及、文化交流和宣传教育等活动。
鼓励事项
-/
def check_ba3344b437b2_29 : Rule := ⟨.encourage, "", none, "市场主体参与恐龙地质遗迹科学研究、科学普及、文化交流和宣传教育等活动"⟩
theorem rule_ba3344b437b2_29 (e : Evidence) (c : Claim) :
    review check_ba3344b437b2_29 e c = .matchesText ↔ applies check_ba3344b437b2_29 e c :=
  matches_iff check_ba3344b437b2_29 e c
example : tests check_ba3344b437b2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第七条（节选）　鼓励基层群众性自治组织、企业事业单位、社会组织、环境保护志愿者等宣传扬尘污染防治法律法规和科学防治知识。
鼓励事项
-/
def check_e5f345f5d0d8_7 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、企业事业单位、社会组织、环境保护志愿者等宣传扬尘污染防治法律法规和科学防治知识"⟩
theorem rule_e5f345f5d0d8_7 (e : Evidence) (c : Claim) :
    review check_e5f345f5d0d8_7 e c = .matchesText ↔ applies check_e5f345f5d0d8_7 e c :=
  matches_iff check_e5f345f5d0d8_7 e c
example : tests check_e5f345f5d0d8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第九条（节选）　鼓励社会力量通过投资、捐助等方式积极参与新丰江水库水质保护工作；
鼓励事项
-/
def check_55b6f8f85cc9_9 : Rule := ⟨.encourage, "", none, "社会力量通过投资、捐助等方式积极参与新丰江水库水质保护工作"⟩
theorem rule_55b6f8f85cc9_9 (e : Evidence) (c : Claim) :
    review check_55b6f8f85cc9_9 e c = .matchesText ↔ applies check_55b6f8f85cc9_9 e c :=
  matches_iff check_55b6f8f85cc9_9 e c
example : tests check_55b6f8f85cc9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十七条（节选）　鼓励和支持单位和个人通过植树造林、抚育管护、认建认养等方式造林绿化。
鼓励与支持事项
-/
def check_55b6f8f85cc9_27 : Rule := ⟨.both, "", none, "单位和个人通过植树造林、抚育管护、认建认养等方式造林绿化"⟩
theorem rule_55b6f8f85cc9_27 (e : Evidence) (c : Claim) :
    review check_55b6f8f85cc9_27 e c = .matchesText ↔ applies check_55b6f8f85cc9_27 e c :=
  matches_iff check_55b6f8f85cc9_27 e c
example : tests check_55b6f8f85cc9_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第八条（节选）　鼓励和支持社会力量开展与暴雨灾害预警与响应活动相关的科技创新、产品研发、成果运用。
鼓励与支持事项
-/
def check_6d983bd94006_8 : Rule := ⟨.both, "", none, "社会力量开展与暴雨灾害预警与响应活动相关的科技创新、产品研发、成果运用"⟩
theorem rule_6d983bd94006_8 (e : Evidence) (c : Claim) :
    review check_6d983bd94006_8 e c = .matchesText ↔ applies check_6d983bd94006_8 e c :=
  matches_iff check_6d983bd94006_8 e c
example : tests check_6d983bd94006_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第六条（节选）　鼓励社会公众、新闻媒体、行业协会等对电力设施保护、供用电公共安全、供电服务质量等进行监督。
鼓励事项
-/
def check_b7c49c099cb0_6 : Rule := ⟨.encourage, "", none, "社会公众、新闻媒体、行业协会等对电力设施保护、供用电公共安全、供电服务质量等进行监督"⟩
theorem rule_b7c49c099cb0_6 (e : Evidence) (c : Claim) :
    review check_b7c49c099cb0_6 e c = .matchesText ↔ applies check_b7c49c099cb0_6 e c :=
  matches_iff check_b7c49c099cb0_6 e c
example : tests check_b7c49c099cb0_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第七条（节选）　鼓励村民委员会、居民委员会制定有关保护革命旧址的村规民约、居民公约。
鼓励事项
-/
def check_3639ae57cd04_7 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会制定有关保护革命旧址的村规民约、居民公约"⟩
theorem rule_3639ae57cd04_7 (e : Evidence) (c : Claim) :
    review check_3639ae57cd04_7 e c = .matchesText ↔ applies check_3639ae57cd04_7 e c :=
  matches_iff check_3639ae57cd04_7 e c
example : tests check_3639ae57cd04_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十四条（节选）　鼓励单位和个人向文化行政主管部门提供革命旧址线索。
鼓励事项
-/
def check_3639ae57cd04_14 : Rule := ⟨.encourage, "", none, "单位和个人向文化行政主管部门提供革命旧址线索"⟩
theorem rule_3639ae57cd04_14 (e : Evidence) (c : Claim) :
    review check_3639ae57cd04_14 e c = .matchesText ↔ applies check_3639ae57cd04_14 e c :=
  matches_iff check_3639ae57cd04_14 e c
example : tests check_3639ae57cd04_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十四条（节选）　鼓励社会各界开展与革命旧址有关的学习宣传、理论研究和学术交流等活动。
鼓励事项
-/
def check_3639ae57cd04_34 : Rule := ⟨.encourage, "", none, "社会各界开展与革命旧址有关的学习宣传、理论研究和学术交流等活动"⟩
theorem rule_3639ae57cd04_34 (e : Evidence) (c : Claim) :
    review check_3639ae57cd04_34 e c = .matchesText ↔ applies check_3639ae57cd04_34 e c :=
  matches_iff check_3639ae57cd04_34 e c
example : tests check_3639ae57cd04_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十七条（节选）　鼓励革命旧址向社会公众开放。
鼓励事项
-/
def check_3639ae57cd04_37 : Rule := ⟨.encourage, "", none, "革命旧址向社会公众开放"⟩
theorem rule_3639ae57cd04_37 (e : Evidence) (c : Claim) :
    review check_3639ae57cd04_37 e c = .matchesText ↔ applies check_3639ae57cd04_37 e c :=
  matches_iff check_3639ae57cd04_37 e c
example : tests check_3639ae57cd04_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第四十条（节选）　鼓励、支持单位和个人以各种形式投资与革命旧址保护利用相适应的旅游业和相关产业。
鼓励与支持事项
-/
def check_3639ae57cd04_40 : Rule := ⟨.both, "", none, "单位和个人以各种形式投资与革命旧址保护利用相适应的旅游业和相关产业"⟩
theorem rule_3639ae57cd04_40 (e : Evidence) (c : Claim) :
    review check_3639ae57cd04_40 e c = .matchesText ↔ applies check_3639ae57cd04_40 e c :=
  matches_iff check_3639ae57cd04_40 e c
example : tests check_3639ae57cd04_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
