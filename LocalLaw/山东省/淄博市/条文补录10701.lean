import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十七条（节选）　公园建设应当利用现有地形地貌、水体、植被等自然条件，丰富植物种类，突出朴野风格，增加彩叶、变叶、常绿树种以及乡土树种，点缀宿根花卉、时令草花，形成三季有花、四季见绿的城市绿化景观，并规范设置休闲游憩、运动健身、普法宣传、科普教育、文化体验等设施。
主语或事项与履行记录
-/
def check_4e77e667146b_17 : Rule :=
  ⟨"公园建设", .subject, "应当利用现有地形地貌、水体、植被等自然条件，丰富植物种类，突出朴野风格，增加彩叶、变叶、常绿树种以及乡土树种，点缀宿根花卉、时令草花，形成三季有花、四季见绿的城市绿化景观，并规范设置休闲游憩、运动健身、普法宣传、科普教育、文化体验等设施"⟩
theorem rule_4e77e667146b_17 (e : Evidence) :
    review check_4e77e667146b_17 e = .supports ↔ e.scope check_4e77e667146b_17.lead = .yes ∧
      e.subject check_4e77e667146b_17.lead = .yes ∧ frameMatches check_4e77e667146b_17 e = .yes ∧ e.excepted = .no ∧
      found check_4e77e667146b_17 e true = true ∧ found check_4e77e667146b_17 e false = false :=
  support_iff check_4e77e667146b_17 e
set_option maxRecDepth 4096 in
example : tests check_4e77e667146b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十六条（节选）　自然资源和规划部门对符合国土空间规划和全域公园城市建设规划的建设项目，应当按照土地要素跟着项目走的工作机制，做好土地要素保障工作。
主语或事项与履行记录
-/
def check_4e77e667146b_46 : Rule :=
  ⟨"自然资源和规划部门对符合国土空间规划和全域公园城市建设规划的建设项目，", .subject, "应当按照土地要素跟着项目走的工作机制，做好土地要素保障工作"⟩
theorem rule_4e77e667146b_46 (e : Evidence) :
    review check_4e77e667146b_46 e = .supports ↔ e.scope check_4e77e667146b_46.lead = .yes ∧
      e.subject check_4e77e667146b_46.lead = .yes ∧ frameMatches check_4e77e667146b_46 e = .yes ∧ e.excepted = .no ∧
      found check_4e77e667146b_46 e true = true ∧ found check_4e77e667146b_46 e false = false :=
  support_iff check_4e77e667146b_46 e
example : tests check_4e77e667146b_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十五条（节选）　城乡建设档案管理机构对保管的重要珍贵档案，应当用复制品代替原件提供利用。
主语或事项与履行记录
-/
def check_acc2d22a4989_35 : Rule :=
  ⟨"城乡建设档案管理机构对保管的重要珍贵档案，", .subject, "应当用复制品代替原件提供利用"⟩
theorem rule_acc2d22a4989_35 (e : Evidence) :
    review check_acc2d22a4989_35 e = .supports ↔ e.scope check_acc2d22a4989_35.lead = .yes ∧
      e.subject check_acc2d22a4989_35.lead = .yes ∧ frameMatches check_acc2d22a4989_35 e = .yes ∧ e.excepted = .no ∧
      found check_acc2d22a4989_35 e true = true ∧ found check_acc2d22a4989_35 e false = false :=
  support_iff check_acc2d22a4989_35 e
example : tests check_acc2d22a4989_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十二条（节选）　实行志愿者登记注册制度，志愿服务应当统一志愿服务标识。
主语或事项与履行记录
-/
def check_f9c9473f78d8_12 : Rule :=
  ⟨"实行志愿者登记注册制度，志愿服务", .subject, "应当统一志愿服务标识"⟩
theorem rule_f9c9473f78d8_12 (e : Evidence) :
    review check_f9c9473f78d8_12 e = .supports ↔ e.scope check_f9c9473f78d8_12.lead = .yes ∧
      e.subject check_f9c9473f78d8_12.lead = .yes ∧ frameMatches check_f9c9473f78d8_12 e = .yes ∧ e.excepted = .no ∧
      found check_f9c9473f78d8_12 e true = true ∧ found check_f9c9473f78d8_12 e false = false :=
  support_iff check_f9c9473f78d8_12 e
example : tests check_f9c9473f78d8_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十八条（节选）　房地产开发企业和商品房承销机构发布商品房销售广告、发放宣传资料，内容应当真实、合法、准确。
主语或事项与履行记录
-/
def check_a18af50f8859_38 : Rule :=
  ⟨"房地产开发企业和商品房承销机构发布商品房销售广告、发放宣传资料，内容", .subject, "应当真实、合法、准确"⟩
theorem rule_a18af50f8859_38 (e : Evidence) :
    review check_a18af50f8859_38 e = .supports ↔ e.scope check_a18af50f8859_38.lead = .yes ∧
      e.subject check_a18af50f8859_38.lead = .yes ∧ frameMatches check_a18af50f8859_38 e = .yes ∧ e.excepted = .no ∧
      found check_a18af50f8859_38 e true = true ∧ found check_a18af50f8859_38 e false = false :=
  support_iff check_a18af50f8859_38 e
example : tests check_a18af50f8859_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十二条（节选）　备案材料应当包括本条例第十五条规定事项的证明资料、招标公告（资格预审公告或者投标邀请书）和招标文件（资格预审文件）。
主语或事项与履行记录
-/
def check_c4f65ec0abb4_12 : Rule :=
  ⟨"备案材料", .subject, "应当包括本条例第十五条规定事项的证明资料、招标公告（资格预审公告或者投标邀请书）和招标文件（资格预审文件）"⟩
theorem rule_c4f65ec0abb4_12 (e : Evidence) :
    review check_c4f65ec0abb4_12 e = .supports ↔ e.scope check_c4f65ec0abb4_12.lead = .yes ∧
      e.subject check_c4f65ec0abb4_12.lead = .yes ∧ frameMatches check_c4f65ec0abb4_12 e = .yes ∧ e.excepted = .no ∧
      found check_c4f65ec0abb4_12 e true = true ∧ found check_c4f65ec0abb4_12 e false = false :=
  support_iff check_c4f65ec0abb4_12 e
example : tests check_c4f65ec0abb4_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第七条（节选）　水泥生产企业（包括水泥粉磨站，下同）应当配置散装水泥发放设施和运输设备，提高生产和供应散装水泥的综合配套能力。
主语或事项与履行记录
-/
def check_a452a06586d9_7 : Rule :=
  ⟨"水泥生产企业（包括水泥粉磨站，下同）", .subject, "应当配置散装水泥发放设施和运输设备，提高生产和供应散装水泥的综合配套能力"⟩
theorem rule_a452a06586d9_7 (e : Evidence) :
    review check_a452a06586d9_7 e = .supports ↔ e.scope check_a452a06586d9_7.lead = .yes ∧
      e.subject check_a452a06586d9_7.lead = .yes ∧ frameMatches check_a452a06586d9_7 e = .yes ∧ e.excepted = .no ∧
      found check_a452a06586d9_7 e true = true ∧ found check_a452a06586d9_7 e false = false :=
  support_iff check_a452a06586d9_7 e
example : tests check_a452a06586d9_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十八条（节选）　市、区县人民政府应当保护具有较高历史文化价值或者鲜明地域特色的传统村落、乡土建筑、历史文化街区和名人故居等，编制保护发展规划，确定保护名录，明确保护范围，制定保护措施，促进保护利用。
主语或事项与履行记录
-/
def check_da961abc1585_18 : Rule :=
  ⟨"市、区县人民政府", .subject, "应当保护具有较高历史文化价值或者鲜明地域特色的传统村落、乡土建筑、历史文化街区和名人故居等，编制保护发展规划，确定保护名录，明确保护范围，制定保护措施，促进保护利用"⟩
theorem rule_da961abc1585_18 (e : Evidence) :
    review check_da961abc1585_18 e = .supports ↔ e.scope check_da961abc1585_18.lead = .yes ∧
      e.subject check_da961abc1585_18.lead = .yes ∧ frameMatches check_da961abc1585_18 e = .yes ∧ e.excepted = .no ∧
      found check_da961abc1585_18 e true = true ∧ found check_da961abc1585_18 e false = false :=
  support_iff check_da961abc1585_18 e
example : tests check_da961abc1585_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十七条（节选）　国家机关办公建筑、政府投资的公共建筑，应当率先进行节能改造。
主语或事项与履行记录
-/
def check_9dc7230bb69a_27 : Rule :=
  ⟨"国家机关办公建筑、政府投资的公共建筑，", .subject, "应当率先进行节能改造"⟩
theorem rule_9dc7230bb69a_27 (e : Evidence) :
    review check_9dc7230bb69a_27 e = .supports ↔ e.scope check_9dc7230bb69a_27.lead = .yes ∧
      e.subject check_9dc7230bb69a_27.lead = .yes ∧ frameMatches check_9dc7230bb69a_27 e = .yes ∧ e.excepted = .no ∧
      found check_9dc7230bb69a_27 e true = true ∧ found check_9dc7230bb69a_27 e false = false :=
  support_iff check_9dc7230bb69a_27 e
example : tests check_9dc7230bb69a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第三十一条（节选）　民用建筑照明工程，应当选用节能型产品。
主语或事项与履行记录
-/
def check_9dc7230bb69a_31 : Rule :=
  ⟨"民用建筑照明工程，", .subject, "应当选用节能型产品"⟩
theorem rule_9dc7230bb69a_31 (e : Evidence) :
    review check_9dc7230bb69a_31 e = .supports ↔ e.scope check_9dc7230bb69a_31.lead = .yes ∧
      e.subject check_9dc7230bb69a_31.lead = .yes ∧ frameMatches check_9dc7230bb69a_31 e = .yes ∧ e.excepted = .no ∧
      found check_9dc7230bb69a_31 e true = true ∧ found check_9dc7230bb69a_31 e false = false :=
  support_iff check_9dc7230bb69a_31 e
example : tests check_9dc7230bb69a_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十八条（节选）　凿井取水应当因地制宜，合理布局，优先开采浅层水，限制开采深层水。
主语或事项与履行记录
-/
def check_dc53312064fc_28 : Rule :=
  ⟨"凿井取水", .subject, "应当因地制宜，合理布局，优先开采浅层水，限制开采深层水"⟩
theorem rule_dc53312064fc_28 (e : Evidence) :
    review check_dc53312064fc_28 e = .supports ↔ e.scope check_dc53312064fc_28.lead = .yes ∧
      e.subject check_dc53312064fc_28.lead = .yes ∧ frameMatches check_dc53312064fc_28 e = .yes ∧ e.excepted = .no ∧
      found check_dc53312064fc_28 e true = true ∧ found check_dc53312064fc_28 e false = false :=
  support_iff check_dc53312064fc_28 e
example : tests check_dc53312064fc_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第九条（节选）　新区建设、旧区改造，应当按照城乡规划和燃气发展规划配套建设燃气设施或者预留燃气设施建设用地。
主语或事项与履行记录
-/
def check_01e3bef050d1_9 : Rule :=
  ⟨"新区建设、旧区改造，", .subject, "应当按照城乡规划和燃气发展规划配套建设燃气设施或者预留燃气设施建设用地"⟩
theorem rule_01e3bef050d1_9 (e : Evidence) :
    review check_01e3bef050d1_9 e = .supports ↔ e.scope check_01e3bef050d1_9.lead = .yes ∧
      e.subject check_01e3bef050d1_9.lead = .yes ∧ frameMatches check_01e3bef050d1_9 e = .yes ∧ e.excepted = .no ∧
      found check_01e3bef050d1_9 e true = true ∧ found check_01e3bef050d1_9 e false = false :=
  support_iff check_01e3bef050d1_9 e
example : tests check_01e3bef050d1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第六条（节选）　在定点屠宰厂（场）设置规划内，市、区（县）人民政府应当鼓励、支持、引导个体屠宰户，在自愿的基础上联合开办定点屠宰厂（场）。
主语或事项与履行记录
-/
def check_6c90f1998add_6 : Rule :=
  ⟨"在定点屠宰厂（场）设置规划内，市、区（县）人民政府", .subject, "应当鼓励、支持、引导个体屠宰户，在自愿的基础上联合开办定点屠宰厂（场）"⟩
theorem rule_6c90f1998add_6 (e : Evidence) :
    review check_6c90f1998add_6 e = .supports ↔ e.scope check_6c90f1998add_6.lead = .yes ∧
      e.subject check_6c90f1998add_6.lead = .yes ∧ frameMatches check_6c90f1998add_6 e = .yes ∧ e.excepted = .no ∧
      found check_6c90f1998add_6 e true = true ∧ found check_6c90f1998add_6 e false = false :=
  support_iff check_6c90f1998add_6 e
example : tests check_6c90f1998add_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第十四条（节选）　人民法院、人民检察院应当坚持司法为民，规范司法公开，落实和完善司法责任制，开展案件评查，加强释法说理、政策解释，通过公正办理案件化解矛盾纠纷，防止因案件办理引发新的矛盾纠纷。
主语或事项与履行记录
-/
def check_20d9fd2edc59_14 : Rule :=
  ⟨"人民法院、人民检察院", .subject, "应当坚持司法为民，规范司法公开，落实和完善司法责任制，开展案件评查，加强释法说理、政策解释，通过公正办理案件化解矛盾纠纷，防止因案件办理引发新的矛盾纠纷"⟩
theorem rule_20d9fd2edc59_14 (e : Evidence) :
    review check_20d9fd2edc59_14 e = .supports ↔ e.scope check_20d9fd2edc59_14.lead = .yes ∧
      e.subject check_20d9fd2edc59_14.lead = .yes ∧ frameMatches check_20d9fd2edc59_14 e = .yes ∧ e.excepted = .no ∧
      found check_20d9fd2edc59_14 e true = true ∧ found check_20d9fd2edc59_14 e false = false :=
  support_iff check_20d9fd2edc59_14 e
example : tests check_20d9fd2edc59_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
