import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十九条（节选）　鼓励和支持农村村民建房使用节能环保的新技术、新工艺和新材料。
鼓励与支持事项
-/
def check_3b9c2e28eaf3_29 : Rule := ⟨.both, "", none, "农村村民建房使用节能环保的新技术、新工艺和新材料"⟩
theorem rule_3b9c2e28eaf3_29 (e : Evidence) (c : Claim) :
    review check_3b9c2e28eaf3_29 e c = .matchesText ↔ applies check_3b9c2e28eaf3_29 e c :=
  matches_iff check_3b9c2e28eaf3_29 e c
example : tests check_3b9c2e28eaf3_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十八条（节选）　鼓励村民对未列入名录管理的原用水井、山泉等可作为备用的农村饮用水水源及其周边环境进行保护。
鼓励事项
-/
def check_8221f45b0d5c_18 : Rule := ⟨.encourage, "", none, "村民对未列入名录管理的原用水井、山泉等可作为备用的农村饮用水水源及其周边环境进行保护"⟩
theorem rule_8221f45b0d5c_18 (e : Evidence) (c : Claim) :
    review check_8221f45b0d5c_18 e c = .matchesText ↔ applies check_8221f45b0d5c_18 e c :=
  matches_iff check_8221f45b0d5c_18 e c
example : tests check_8221f45b0d5c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第六条（节选）　鼓励、支持单位和个人通过投资捐资、认建认养、志愿服务等形式参与城市绿地的建设和养护管理。
鼓励与支持事项
-/
def check_381d4f5ef043_6 : Rule := ⟨.both, "", none, "单位和个人通过投资捐资、认建认养、志愿服务等形式参与城市绿地的建设和养护管理"⟩
theorem rule_381d4f5ef043_6 (e : Evidence) (c : Claim) :
    review check_381d4f5ef043_6 e c = .matchesText ↔ applies check_381d4f5ef043_6 e c :=
  matches_iff check_381d4f5ef043_6 e c
example : tests check_381d4f5ef043_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十三条（节选）　鼓励公民无偿献血和自愿捐献骨髓、角膜、器官、遗体。
鼓励事项
-/
def check_f2c5ccbe066d_23 : Rule := ⟨.encourage, "", none, "公民无偿献血和自愿捐献骨髓、角膜、器官、遗体"⟩
theorem rule_f2c5ccbe066d_23 (e : Evidence) (c : Claim) :
    review check_f2c5ccbe066d_23 e c = .matchesText ↔ applies check_f2c5ccbe066d_23 e c :=
  matches_iff check_f2c5ccbe066d_23 e c
example : tests check_f2c5ccbe066d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十四条（节选）　鼓励社会各方力量在人员密集的公共场所设置自动体外除颤器等急救设备。
鼓励事项
-/
def check_f2c5ccbe066d_24 : Rule := ⟨.encourage, "", none, "社会各方力量在人员密集的公共场所设置自动体外除颤器等急救设备"⟩
theorem rule_f2c5ccbe066d_24 (e : Evidence) (c : Claim) :
    review check_f2c5ccbe066d_24 e c = .matchesText ↔ applies check_f2c5ccbe066d_24 e c :=
  matches_iff check_f2c5ccbe066d_24 e c
example : tests check_f2c5ccbe066d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十六条（节选）　鼓励有条件的单位和组织设立风度书房、农家书屋、书刊阅读点、漂流书箱等公益性学习场所。
鼓励事项
-/
def check_f2c5ccbe066d_26 : Rule := ⟨.encourage, "", some "有条件的", "单位和组织设立风度书房、农家书屋、书刊阅读点、漂流书箱等公益性学习场所"⟩
theorem rule_f2c5ccbe066d_26 (e : Evidence) (c : Claim) :
    review check_f2c5ccbe066d_26 e c = .matchesText ↔ applies check_f2c5ccbe066d_26 e c :=
  matches_iff check_f2c5ccbe066d_26 e c
example : tests check_f2c5ccbe066d_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十七条（节选）　鼓励公民、法人和非法人组织传承、利用珠玑古巷历史文化资源。
鼓励事项
-/
def check_53ddcadd0308_27 : Rule := ⟨.encourage, "", none, "公民、法人和非法人组织传承、利用珠玑古巷历史文化资源"⟩
theorem rule_53ddcadd0308_27 (e : Evidence) (c : Claim) :
    review check_53ddcadd0308_27 e c = .matchesText ↔ applies check_53ddcadd0308_27 e c :=
  matches_iff check_53ddcadd0308_27 e c
example : tests check_53ddcadd0308_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
