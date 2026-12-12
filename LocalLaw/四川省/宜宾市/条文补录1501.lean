import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第七条（节选）　鼓励各类社会组织、环境保护志愿者开展环境保护知识普及。
鼓励事项
-/
def check_b4f1c5c264b9_7 : Rule := ⟨.encourage, "", none, "各类社会组织、环境保护志愿者开展环境保护知识普及"⟩
theorem rule_b4f1c5c264b9_7 (e : Evidence) (c : Claim) :
    review check_b4f1c5c264b9_7 e c = .matchesText ↔ applies check_b4f1c5c264b9_7 e c :=
  matches_iff check_b4f1c5c264b9_7 e c
example : tests check_b4f1c5c264b9_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二十五条（节选）　鼓励有条件的地区发展规模集中供水。
鼓励事项
-/
def check_b4f1c5c264b9_25 : Rule := ⟨.encourage, "", some "有条件的", "地区发展规模集中供水"⟩
theorem rule_b4f1c5c264b9_25 (e : Evidence) (c : Claim) :
    review check_b4f1c5c264b9_25 e c = .matchesText ↔ applies check_b4f1c5c264b9_25 e c :=
  matches_iff check_b4f1c5c264b9_25 e c
example : tests check_b4f1c5c264b9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十四条（节选）　鼓励支持农户合理利用菜园、果园、花园等实现就地消纳无害化处理。
鼓励与支持事项
-/
def check_b4f1c5c264b9_34 : Rule := ⟨.both, "", none, "农户合理利用菜园、果园、花园等实现就地消纳无害化处理"⟩
theorem rule_b4f1c5c264b9_34 (e : Evidence) (c : Claim) :
    review check_b4f1c5c264b9_34 e c = .matchesText ↔ applies check_b4f1c5c264b9_34 e c :=
  matches_iff check_b4f1c5c264b9_34 e c
example : tests check_b4f1c5c264b9_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四十二条（节选）　鼓励支持企业运用市场化模式处理秸秆。
鼓励与支持事项
-/
def check_b4f1c5c264b9_42 : Rule := ⟨.both, "", none, "企业运用市场化模式处理秸秆"⟩
theorem rule_b4f1c5c264b9_42 (e : Evidence) (c : Claim) :
    review check_b4f1c5c264b9_42 e c = .matchesText ↔ applies check_b4f1c5c264b9_42 e c :=
  matches_iff check_b4f1c5c264b9_42 e c
example : tests check_b4f1c5c264b9_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第八条（节选）　鼓励支持单位和个人参与南广河流域生态环境保护和修复、资源合理利用、促进绿色发展的活动。
鼓励与支持事项
-/
def check_3e0cae0666fa_8 : Rule := ⟨.both, "", none, "单位和个人参与南广河流域生态环境保护和修复、资源合理利用、促进绿色发展的活动"⟩
theorem rule_3e0cae0666fa_8 (e : Evidence) (c : Claim) :
    review check_3e0cae0666fa_8 e c = .matchesText ↔ applies check_3e0cae0666fa_8 e c :=
  matches_iff check_3e0cae0666fa_8 e c
example : tests check_3e0cae0666fa_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十五条（节选）　鼓励支持各类农业生产经营者应用农业绿色生产技术。
鼓励与支持事项
-/
def check_3e0cae0666fa_45 : Rule := ⟨.both, "", none, "各类农业生产经营者应用农业绿色生产技术"⟩
theorem rule_3e0cae0666fa_45 (e : Evidence) (c : Claim) :
    review check_3e0cae0666fa_45 e c = .matchesText ↔ applies check_3e0cae0666fa_45 e c :=
  matches_iff check_3e0cae0666fa_45 e c
example : tests check_3e0cae0666fa_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第八条（节选）　鼓励社会资本参与城市地下管线投资和建设。
鼓励事项
-/
def check_5791222809b9_8 : Rule := ⟨.encourage, "", none, "社会资本参与城市地下管线投资和建设"⟩
theorem rule_5791222809b9_8 (e : Evidence) (c : Claim) :
    review check_5791222809b9_8 e c = .matchesText ↔ applies check_5791222809b9_8 e c :=
  matches_iff check_5791222809b9_8 e c
example : tests check_5791222809b9_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第二十条（节选）　鼓励支持城镇更新改造腾出的小面积土地建设街头城镇绿地。
鼓励与支持事项
-/
def check_861b96fa9ff0_20 : Rule := ⟨.both, "", none, "城镇更新改造腾出的小面积土地建设街头城镇绿地"⟩
theorem rule_861b96fa9ff0_20 (e : Evidence) (c : Claim) :
    review check_861b96fa9ff0_20 e c = .matchesText ↔ applies check_861b96fa9ff0_20 e c :=
  matches_iff check_861b96fa9ff0_20 e c
example : tests check_861b96fa9ff0_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十三条（节选）　鼓励支持公民参加志愿服务活动和注册成为志愿者。
鼓励与支持事项
-/
def check_614c6c0a2801_13 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和注册成为志愿者"⟩
theorem rule_614c6c0a2801_13 (e : Evidence) (c : Claim) :
    review check_614c6c0a2801_13 e c = .matchesText ↔ applies check_614c6c0a2801_13 e c :=
  matches_iff check_614c6c0a2801_13 e c
example : tests check_614c6c0a2801_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十二条（节选）　鼓励支持机关、社会团体、企业事业单位和其他组织将文明行为规范纳入本单位职业规范要求和岗位培训内容。
鼓励与支持事项
-/
def check_614c6c0a2801_32 : Rule := ⟨.both, "", none, "机关、社会团体、企业事业单位和其他组织将文明行为规范纳入本单位职业规范要求和岗位培训内容"⟩
theorem rule_614c6c0a2801_32 (e : Evidence) (c : Claim) :
    review check_614c6c0a2801_32 e c = .matchesText ↔ applies check_614c6c0a2801_32 e c :=
  matches_iff check_614c6c0a2801_32 e c
example : tests check_614c6c0a2801_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十五条（节选）　鼓励支持公民积极参加文明创建活动。
鼓励与支持事项
-/
def check_614c6c0a2801_35 : Rule := ⟨.both, "", none, "公民积极参加文明创建活动"⟩
theorem rule_614c6c0a2801_35 (e : Evidence) (c : Claim) :
    review check_614c6c0a2801_35 e c = .matchesText ↔ applies check_614c6c0a2801_35 e c :=
  matches_iff check_614c6c0a2801_35 e c
example : tests check_614c6c0a2801_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十九条（节选）　鼓励机关、社会团体、企业事业单位和其他组织办公场所的机动车停车设施在非工作时间向社会提供停车服务。
鼓励事项
-/
def check_2cebf5a3fb07_19 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业单位和其他组织办公场所的机动车停车设施在非工作时间向社会提供停车服务"⟩
theorem rule_2cebf5a3fb07_19 (e : Evidence) (c : Claim) :
    review check_2cebf5a3fb07_19 e c = .matchesText ↔ applies check_2cebf5a3fb07_19 e c :=
  matches_iff check_2cebf5a3fb07_19 e c
example : tests check_2cebf5a3fb07_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十三条（节选）　鼓励实行市场调节价的机动车停车设施对公众适当减收、免收停车费。
鼓励事项
-/
def check_2cebf5a3fb07_23 : Rule := ⟨.encourage, "", none, "实行市场调节价的机动车停车设施对公众适当减收、免收停车费"⟩
theorem rule_2cebf5a3fb07_23 (e : Evidence) (c : Claim) :
    review check_2cebf5a3fb07_23 e c = .matchesText ↔ applies check_2cebf5a3fb07_23 e c :=
  matches_iff check_2cebf5a3fb07_23 e c
example : tests check_2cebf5a3fb07_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第六条（节选）　鼓励社会资本参与海绵城市投资、建设和运行管理。
鼓励事项
-/
def check_bc812ecb41d5_6 : Rule := ⟨.encourage, "", none, "社会资本参与海绵城市投资、建设和运行管理"⟩
theorem rule_bc812ecb41d5_6 (e : Evidence) (c : Claim) :
    review check_bc812ecb41d5_6 e c = .matchesText ↔ applies check_bc812ecb41d5_6 e c :=
  matches_iff check_bc812ecb41d5_6 e c
example : tests check_bc812ecb41d5_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二十一条（节选）　鼓励海绵城市设施运行维护责任人运用数字化、智能化技术进行运行维护。
鼓励事项
-/
def check_bc812ecb41d5_21 : Rule := ⟨.encourage, "", none, "海绵城市设施运行维护责任人运用数字化、智能化技术进行运行维护"⟩
theorem rule_bc812ecb41d5_21 (e : Evidence) (c : Claim) :
    review check_bc812ecb41d5_21 e c = .matchesText ↔ applies check_bc812ecb41d5_21 e c :=
  matches_iff check_bc812ecb41d5_21 e c
example : tests check_bc812ecb41d5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十三条（节选）　鼓励电动自行车所有人、驾驶人投保人身伤害保险、第三者责任保险等险种。
鼓励事项
-/
def check_9c7c73fd3ca0_13 : Rule := ⟨.encourage, "", none, "电动自行车所有人、驾驶人投保人身伤害保险、第三者责任保险等险种"⟩
theorem rule_9c7c73fd3ca0_13 (e : Evidence) (c : Claim) :
    review check_9c7c73fd3ca0_13 e c = .matchesText ↔ applies check_9c7c73fd3ca0_13 e c :=
  matches_iff check_9c7c73fd3ca0_13 e c
example : tests check_9c7c73fd3ca0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十一条（节选）　鼓励已建成住宅小区根据实际情况合理设置电动自行车停放场所和充电场所、充电设施。
鼓励事项
-/
def check_9c7c73fd3ca0_21 : Rule := ⟨.encourage, "", none, "已建成住宅小区根据实际情况合理设置电动自行车停放场所和充电场所、充电设施"⟩
theorem rule_9c7c73fd3ca0_21 (e : Evidence) (c : Claim) :
    review check_9c7c73fd3ca0_21 e c = .matchesText ↔ applies check_9c7c73fd3ca0_21 e c :=
  matches_iff check_9c7c73fd3ca0_21 e c
example : tests check_9c7c73fd3ca0_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第十条（节选）　鼓励和支持公民、法人和其他组织依法参与白酒历史文化保护工作。
鼓励与支持事项
-/
def check_bfd71880517c_10 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与白酒历史文化保护工作"⟩
theorem rule_bfd71880517c_10 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_10 e c = .matchesText ↔ applies check_bfd71880517c_10 e c :=
  matches_iff check_bfd71880517c_10 e c
example : tests check_bfd71880517c_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第十二条（节选）　鼓励公民、法人和其他组织积极申报或者向所在地县级人民政府文化旅游主管部门提供白酒历史文化的线索和物品等。
鼓励事项
-/
def check_bfd71880517c_12 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织积极申报或者向所在地县级人民政府文化旅游主管部门提供白酒历史文化的线索和物品等"⟩
theorem rule_bfd71880517c_12 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_12 e c = .matchesText ↔ applies check_bfd71880517c_12 e c :=
  matches_iff check_bfd71880517c_12 e c
example : tests check_bfd71880517c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第二十四条（节选）　鼓励和支持公民、法人和其他组织对白酒历史文化文物藏品、重要实物、艺术品、工艺品、文献、手稿和图书影像资料等建立档案、妥善保存、展示利用。
鼓励与支持事项
-/
def check_bfd71880517c_24 : Rule := ⟨.both, "", none, "公民、法人和其他组织对白酒历史文化文物藏品、重要实物、艺术品、工艺品、文献、手稿和图书影像资料等建立档案、妥善保存、展示利用"⟩
theorem rule_bfd71880517c_24 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_24 e c = .matchesText ↔ applies check_bfd71880517c_24 e c :=
  matches_iff check_bfd71880517c_24 e c
example : tests check_bfd71880517c_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十六条（节选）　鼓励和支持公民、法人和其他组织依法开展白酒历史文化研究、展示、传播和推广等保护活动。
鼓励与支持事项
-/
def check_bfd71880517c_36 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法开展白酒历史文化研究、展示、传播和推广等保护活动"⟩
theorem rule_bfd71880517c_36 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_36 e c = .matchesText ↔ applies check_bfd71880517c_36 e c :=
  matches_iff check_bfd71880517c_36 e c
example : tests check_bfd71880517c_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十七条（节选）　鼓励和支持白酒历史文化区域品牌创建。
鼓励与支持事项
-/
def check_bfd71880517c_37 : Rule := ⟨.both, "", none, "白酒历史文化区域品牌创建"⟩
theorem rule_bfd71880517c_37 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_37 e c = .matchesText ↔ applies check_bfd71880517c_37 e c :=
  matches_iff check_bfd71880517c_37 e c
example : tests check_bfd71880517c_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十九条（节选）　鼓励和支持白酒传统酿造技艺代表人设立大师工作室和传习所（室）。
鼓励与支持事项
-/
def check_bfd71880517c_39 : Rule := ⟨.both, "", none, "白酒传统酿造技艺代表人设立大师工作室和传习所（室）"⟩
theorem rule_bfd71880517c_39 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_39 e c = .matchesText ↔ applies check_bfd71880517c_39 e c :=
  matches_iff check_bfd71880517c_39 e c
example : tests check_bfd71880517c_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十一条（节选）　鼓励和支持公民、法人和其他组织采取多种形式参与白酒历史文化资源的保护、利用。
鼓励与支持事项
-/
def check_bfd71880517c_41 : Rule := ⟨.both, "", none, "公民、法人和其他组织采取多种形式参与白酒历史文化资源的保护、利用"⟩
theorem rule_bfd71880517c_41 (e : Evidence) (c : Claim) :
    review check_bfd71880517c_41 e c = .matchesText ↔ applies check_bfd71880517c_41 e c :=
  matches_iff check_bfd71880517c_41 e c
example : tests check_bfd71880517c_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第三条（节选）　鼓励村（居）民委员会将茶文化保护纳入村规民约、居民公约。
鼓励事项
-/
def check_e092c89d0bea_3 : Rule := ⟨.encourage, "", none, "村（居）民委员会将茶文化保护纳入村规民约、居民公约"⟩
theorem rule_e092c89d0bea_3 (e : Evidence) (c : Claim) :
    review check_e092c89d0bea_3 e c = .matchesText ↔ applies check_e092c89d0bea_3 e c :=
  matches_iff check_e092c89d0bea_3 e c
example : tests check_e092c89d0bea_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第六条（节选）　鼓励支持公民、法人和其他组织依法参与茶文化保护工作。
鼓励与支持事项
-/
def check_e092c89d0bea_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与茶文化保护工作"⟩
theorem rule_e092c89d0bea_6 (e : Evidence) (c : Claim) :
    review check_e092c89d0bea_6 e c = .matchesText ↔ applies check_e092c89d0bea_6 e c :=
  matches_iff check_e092c89d0bea_6 e c
example : tests check_e092c89d0bea_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第十七条（节选）　鼓励支持蜀南竹海风景名胜区内村（居）民按照风景名胜区规划聚居。
鼓励与支持事项
-/
def check_f07a1a038f03_17 : Rule := ⟨.both, "", none, "蜀南竹海风景名胜区内村（居）民按照风景名胜区规划聚居"⟩
theorem rule_f07a1a038f03_17 (e : Evidence) (c : Claim) :
    review check_f07a1a038f03_17 e c = .matchesText ↔ applies check_f07a1a038f03_17 e c :=
  matches_iff check_f07a1a038f03_17 e c
example : tests check_f07a1a038f03_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十三条（节选）　鼓励业主委员会依照法律、法规以及管理规约参与本小区违法建设治理活动。
鼓励事项
-/
def check_dbf9364c4ded_13 : Rule := ⟨.encourage, "", none, "业主委员会依照法律、法规以及管理规约参与本小区违法建设治理活动"⟩
theorem rule_dbf9364c4ded_13 (e : Evidence) (c : Claim) :
    review check_dbf9364c4ded_13 e c = .matchesText ↔ applies check_dbf9364c4ded_13 e c :=
  matches_iff check_dbf9364c4ded_13 e c
example : tests check_dbf9364c4ded_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
