import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十三条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_9526c430861e_23 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_9526c430861e_23 (e : Evidence) (c : Claim) :
    review check_9526c430861e_23 e c = .matchesText ↔ applies check_9526c430861e_23 e c :=
  matches_iff check_9526c430861e_23 e c
example : tests check_9526c430861e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第七条（节选）　鼓励入廊管线单位参与管廊投资建设、运营和管理。
鼓励事项
-/
def check_34e5a026d9a4_7 : Rule := ⟨.encourage, "", none, "入廊管线单位参与管廊投资建设、运营和管理"⟩
theorem rule_34e5a026d9a4_7 (e : Evidence) (c : Claim) :
    review check_34e5a026d9a4_7 e c = .matchesText ↔ applies check_34e5a026d9a4_7 e c :=
  matches_iff check_34e5a026d9a4_7 e c
example : tests check_34e5a026d9a4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第八条（节选）　鼓励和支持城市绿化科学技术的基础研究和转化应用。
鼓励与支持事项
-/
def check_ac4ce39fa7fc_8 : Rule := ⟨.both, "", none, "城市绿化科学技术的基础研究和转化应用"⟩
theorem rule_ac4ce39fa7fc_8 (e : Evidence) (c : Claim) :
    review check_ac4ce39fa7fc_8 e c = .matchesText ↔ applies check_ac4ce39fa7fc_8 e c :=
  matches_iff check_ac4ce39fa7fc_8 e c
example : tests check_ac4ce39fa7fc_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十五条（节选）　鼓励对具备条件的建筑物、构筑物、围栏、墙体、高架道路等采取垂直绿化、屋顶绿化等形式的立体绿化。
鼓励事项
-/
def check_ac4ce39fa7fc_15 : Rule := ⟨.encourage, "", none, "对具备条件的建筑物、构筑物、围栏、墙体、高架道路等采取垂直绿化、屋顶绿化等形式的立体绿化"⟩
theorem rule_ac4ce39fa7fc_15 (e : Evidence) (c : Claim) :
    review check_ac4ce39fa7fc_15 e c = .matchesText ↔ applies check_ac4ce39fa7fc_15 e c :=
  matches_iff check_ac4ce39fa7fc_15 e c
example : tests check_ac4ce39fa7fc_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第九条（节选）　鼓励老年人开展互助养老。
鼓励事项
-/
def check_8bd8b17d80c3_9 : Rule := ⟨.encourage, "", none, "老年人开展互助养老"⟩
theorem rule_8bd8b17d80c3_9 (e : Evidence) (c : Claim) :
    review check_8bd8b17d80c3_9 e c = .matchesText ↔ applies check_8bd8b17d80c3_9 e c :=
  matches_iff check_8bd8b17d80c3_9 e c
example : tests check_8bd8b17d80c3_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第七条（节选）　鼓励投资者以多种形式参与建筑节能的建设和改造。
鼓励事项
-/
def check_fcff33f0bec0_7 : Rule := ⟨.encourage, "", none, "投资者以多种形式参与建筑节能的建设和改造"⟩
theorem rule_fcff33f0bec0_7 (e : Evidence) (c : Claim) :
    review check_fcff33f0bec0_7 e c = .matchesText ↔ applies check_fcff33f0bec0_7 e c :=
  matches_iff check_fcff33f0bec0_7 e c
example : tests check_fcff33f0bec0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十一条（节选）　鼓励未达到国家现行排放标准的老旧机动车提前报废。
鼓励事项
-/
def check_bb0aee8de5a2_11 : Rule := ⟨.encourage, "", none, "未达到国家现行排放标准的老旧机动车提前报废"⟩
theorem rule_bb0aee8de5a2_11 (e : Evidence) (c : Claim) :
    review check_bb0aee8de5a2_11 e c = .matchesText ↔ applies check_bb0aee8de5a2_11 e c :=
  matches_iff check_bb0aee8de5a2_11 e c
example : tests check_bb0aee8de5a2_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十二条（节选）　鼓励生产、销售、使用节能环保型机动车和新能源机动车。
鼓励事项
-/
def check_bb0aee8de5a2_12 : Rule := ⟨.encourage, "", none, "生产、销售、使用节能环保型机动车和新能源机动车"⟩
theorem rule_bb0aee8de5a2_12 (e : Evidence) (c : Claim) :
    review check_bb0aee8de5a2_12 e c = .matchesText ↔ applies check_bb0aee8de5a2_12 e c :=
  matches_iff check_bb0aee8de5a2_12 e c
example : tests check_bb0aee8de5a2_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十三条（节选）　鼓励文物建筑的所有人或者使用人为文物建筑的非消防用电负荷设置电气火灾监控系统。
鼓励事项
-/
def check_1750f1c76530_13 : Rule := ⟨.encourage, "", none, "文物建筑的所有人或者使用人为文物建筑的非消防用电负荷设置电气火灾监控系统"⟩
theorem rule_1750f1c76530_13 (e : Evidence) (c : Claim) :
    review check_1750f1c76530_13 e c = .matchesText ↔ applies check_1750f1c76530_13 e c :=
  matches_iff check_1750f1c76530_13 e c
example : tests check_1750f1c76530_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十一条（节选）　鼓励单位和个人投资建设再生水利用系统和从事再生水经营活动。
鼓励事项
-/
def check_6ecc7719b904_31 : Rule := ⟨.encourage, "", none, "单位和个人投资建设再生水利用系统和从事再生水经营活动"⟩
theorem rule_6ecc7719b904_31 (e : Evidence) (c : Claim) :
    review check_6ecc7719b904_31 e c = .matchesText ↔ applies check_6ecc7719b904_31 e c :=
  matches_iff check_6ecc7719b904_31 e c
example : tests check_6ecc7719b904_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十五条（节选）　鼓励孵化器和加速器为在孵企业提供优质服务。
鼓励事项
-/
def check_b3838dfe8653_15 : Rule := ⟨.encourage, "", none, "孵化器和加速器为在孵企业提供优质服务"⟩
theorem rule_b3838dfe8653_15 (e : Evidence) (c : Claim) :
    review check_b3838dfe8653_15 e c = .matchesText ↔ applies check_b3838dfe8653_15 e c :=
  matches_iff check_b3838dfe8653_15 e c
example : tests check_b3838dfe8653_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
