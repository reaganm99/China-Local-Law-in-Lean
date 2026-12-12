import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十三条（节选）　鼓励有条件的传统村落编纂村志、村史。
鼓励事项
-/
def check_26db3c0682d0_23 : Rule := ⟨.encourage, "", some "有条件的", "传统村落编纂村志、村史"⟩
theorem rule_26db3c0682d0_23 (e : Evidence) (c : Claim) :
    review check_26db3c0682d0_23 e c = .matchesText ↔ applies check_26db3c0682d0_23 e c :=
  matches_iff check_26db3c0682d0_23 e c
example : tests check_26db3c0682d0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十七条（节选）　鼓励传统村落村（居）民穿戴传统民族服饰。
鼓励事项
-/
def check_26db3c0682d0_37 : Rule := ⟨.encourage, "", none, "传统村落村（居）民穿戴传统民族服饰"⟩
theorem rule_26db3c0682d0_37 (e : Evidence) (c : Claim) :
    review check_26db3c0682d0_37 e c = .matchesText ↔ applies check_26db3c0682d0_37 e c :=
  matches_iff check_26db3c0682d0_37 e c
example : tests check_26db3c0682d0_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十五条（节选）　鼓励社会各类投资主体积极参与充电基础设施建设运营活动。
鼓励事项
-/
def check_3d6189a46710_25 : Rule := ⟨.encourage, "", none, "社会各类投资主体积极参与充电基础设施建设运营活动"⟩
theorem rule_3d6189a46710_25 (e : Evidence) (c : Claim) :
    review check_3d6189a46710_25 e c = .matchesText ↔ applies check_3d6189a46710_25 e c :=
  matches_iff check_3d6189a46710_25 e c
example : tests check_3d6189a46710_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十七条（节选）　鼓励在城市公交、出租、物流等公共领域推广应用换电模式。
鼓励事项
-/
def check_3d6189a46710_27 : Rule := ⟨.encourage, "", none, "在城市公交、出租、物流等公共领域推广应用换电模式"⟩
theorem rule_3d6189a46710_27 (e : Evidence) (c : Claim) :
    review check_3d6189a46710_27 e c = .matchesText ↔ applies check_3d6189a46710_27 e c :=
  matches_iff check_3d6189a46710_27 e c
example : tests check_3d6189a46710_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十九条（节选）　鼓励充电服务企业为其建设运营的充电基础设施购买安全责任保险。
鼓励事项
-/
def check_3d6189a46710_29 : Rule := ⟨.encourage, "", none, "充电服务企业为其建设运营的充电基础设施购买安全责任保险"⟩
theorem rule_3d6189a46710_29 (e : Evidence) (c : Claim) :
    review check_3d6189a46710_29 e c = .matchesText ↔ applies check_3d6189a46710_29 e c :=
  matches_iff check_3d6189a46710_29 e c
example : tests check_3d6189a46710_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第四条（节选）　鼓励和支持村民委员会、村民小组以及个人自愿出资建设消防基础设施和资助村寨的消防组织建设。
鼓励与支持事项
-/
def check_adef084d0f67_4 : Rule := ⟨.both, "", none, "村民委员会、村民小组以及个人自愿出资建设消防基础设施和资助村寨的消防组织建设"⟩
theorem rule_adef084d0f67_4 (e : Evidence) (c : Claim) :
    review check_adef084d0f67_4 e c = .matchesText ↔ applies check_adef084d0f67_4 e c :=
  matches_iff check_adef084d0f67_4 e c
example : tests check_adef084d0f67_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十五条（节选）　鼓励和支持达到一定规模并符合相关标准的柳州螺蛳粉原材料种植养殖基地创建、申报柳州螺蛳粉原材料种植养殖示范基地。
鼓励与支持事项
-/
def check_5515cb2c5de3_15 : Rule := ⟨.both, "", none, "达到一定规模并符合相关标准的柳州螺蛳粉原材料种植养殖基地创建、申报柳州螺蛳粉原材料种植养殖示范基地"⟩
theorem rule_5515cb2c5de3_15 (e : Evidence) (c : Claim) :
    review check_5515cb2c5de3_15 e c = .matchesText ↔ applies check_5515cb2c5de3_15 e c :=
  matches_iff check_5515cb2c5de3_15 e c
example : tests check_5515cb2c5de3_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十五条（节选）　鼓励和支持建设柳州螺蛳粉主题公园、特色村镇、特色街区等。
鼓励与支持事项
-/
def check_5515cb2c5de3_45 : Rule := ⟨.both, "", none, "建设柳州螺蛳粉主题公园、特色村镇、特色街区等"⟩
theorem rule_5515cb2c5de3_45 (e : Evidence) (c : Claim) :
    review check_5515cb2c5de3_45 e c = .matchesText ↔ applies check_5515cb2c5de3_45 e c :=
  matches_iff check_5515cb2c5de3_45 e c
example : tests check_5515cb2c5de3_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第六条（节选）　鼓励电动车充电服务经营者降低充电综合服务费用。
鼓励事项
-/
def check_75b5ee52b50e_6 : Rule := ⟨.encourage, "", none, "电动车充电服务经营者降低充电综合服务费用"⟩
theorem rule_75b5ee52b50e_6 (e : Evidence) (c : Claim) :
    review check_75b5ee52b50e_6 e c = .matchesText ↔ applies check_75b5ee52b50e_6 e c :=
  matches_iff check_75b5ee52b50e_6 e c
example : tests check_75b5ee52b50e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第十四条（节选）　鼓励有条件的企业申报产教融合型企业。
鼓励事项
-/
def check_e7f245f3fbe7_14 : Rule := ⟨.encourage, "", some "有条件的", "企业申报产教融合型企业"⟩
theorem rule_e7f245f3fbe7_14 (e : Evidence) (c : Claim) :
    review check_e7f245f3fbe7_14 e c = .matchesText ↔ applies check_e7f245f3fbe7_14 e c :=
  matches_iff check_e7f245f3fbe7_14 e c
example : tests check_e7f245f3fbe7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十五条（节选）　鼓励企业以出让、租赁方式取得土地使用权。
鼓励事项
-/
def check_e7f245f3fbe7_25 : Rule := ⟨.encourage, "", none, "企业以出让、租赁方式取得土地使用权"⟩
theorem rule_e7f245f3fbe7_25 (e : Evidence) (c : Claim) :
    review check_e7f245f3fbe7_25 e c = .matchesText ↔ applies check_e7f245f3fbe7_25 e c :=
  matches_iff check_e7f245f3fbe7_25 e c
example : tests check_e7f245f3fbe7_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十九条（节选）　鼓励企业以独资、合资、合作等方式依法参与举办职业教育。
鼓励事项
-/
def check_e7f245f3fbe7_29 : Rule := ⟨.encourage, "", none, "企业以独资、合资、合作等方式依法参与举办职业教育"⟩
theorem rule_e7f245f3fbe7_29 (e : Evidence) (c : Claim) :
    review check_e7f245f3fbe7_29 e c = .matchesText ↔ applies check_e7f245f3fbe7_29 e c :=
  matches_iff check_e7f245f3fbe7_29 e c
example : tests check_e7f245f3fbe7_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与莲花山生态环境保护。
鼓励事项
-/
def check_eea38aadb2d2_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与莲花山生态环境保护"⟩
theorem rule_eea38aadb2d2_8 (e : Evidence) (c : Claim) :
    review check_eea38aadb2d2_8 e c = .matchesText ↔ applies check_eea38aadb2d2_8 e c :=
  matches_iff check_eea38aadb2d2_8 e c
example : tests check_eea38aadb2d2_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
