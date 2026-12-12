import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十三条（节选）　鼓励运用数字扫描、人工智能、虚拟现实等现代科技手段对仰韶文化遗址进行数据采集、复原展示、创新利用。
鼓励事项
-/
def check_249386732b22_23 : Rule := ⟨.encourage, "", none, "运用数字扫描、人工智能、虚拟现实等现代科技手段对仰韶文化遗址进行数据采集、复原展示、创新利用"⟩
theorem rule_249386732b22_23 (e : Evidence) (c : Claim) :
    review check_249386732b22_23 e c = .matchesText ↔ applies check_249386732b22_23 e c :=
  matches_iff check_249386732b22_23 e c
example : tests check_249386732b22_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十一条（节选）　鼓励和支持传统村落村民、农民专业合作社和农村集体经济组织依法以农村土地的经营权、传统建筑、资金、劳务等入股的方式参与传统村落保护发展。
鼓励与支持事项
-/
def check_f9f1e2a64f0d_21 : Rule := ⟨.both, "", none, "传统村落村民、农民专业合作社和农村集体经济组织依法以农村土地的经营权、传统建筑、资金、劳务等入股的方式参与传统村落保护发展"⟩
theorem rule_f9f1e2a64f0d_21 (e : Evidence) (c : Claim) :
    review check_f9f1e2a64f0d_21 e c = .matchesText ↔ applies check_f9f1e2a64f0d_21 e c :=
  matches_iff check_f9f1e2a64f0d_21 e c
example : tests check_f9f1e2a64f0d_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第七条（节选）　鼓励单位和个人参与古树名木保护的公益宣传、科普教育等活动。
鼓励事项
-/
def check_14725648f1b8_7 : Rule := ⟨.encourage, "", none, "单位和个人参与古树名木保护的公益宣传、科普教育等活动"⟩
theorem rule_14725648f1b8_7 (e : Evidence) (c : Claim) :
    review check_14725648f1b8_7 e c = .matchesText ↔ applies check_14725648f1b8_7 e c :=
  matches_iff check_14725648f1b8_7 e c
example : tests check_14725648f1b8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第八条（节选）　鼓励单位和个人以捐资、认养、志愿服务等形式参与古树名木保护。
鼓励事项
-/
def check_14725648f1b8_8 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认养、志愿服务等形式参与古树名木保护"⟩
theorem rule_14725648f1b8_8 (e : Evidence) (c : Claim) :
    review check_14725648f1b8_8 e c = .matchesText ↔ applies check_14725648f1b8_8 e c :=
  matches_iff check_14725648f1b8_8 e c
example : tests check_14725648f1b8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十五条（节选）　鼓励支持单位、组织和个人为环境卫生作业人员休息、饮水等提供便利。
鼓励与支持事项
-/
def check_82213b7c4ea9_25 : Rule := ⟨.both, "", none, "单位、组织和个人为环境卫生作业人员休息、饮水等提供便利"⟩
theorem rule_82213b7c4ea9_25 (e : Evidence) (c : Claim) :
    review check_82213b7c4ea9_25 e c = .matchesText ↔ applies check_82213b7c4ea9_25 e c :=
  matches_iff check_82213b7c4ea9_25 e c
example : tests check_82213b7c4ea9_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第七条（节选）　鼓励志愿服务组织、社会工作者、志愿者参与居家社区养老服务。
鼓励事项
-/
def check_5af196fa6a08_7 : Rule := ⟨.encourage, "", none, "志愿服务组织、社会工作者、志愿者参与居家社区养老服务"⟩
theorem rule_5af196fa6a08_7 (e : Evidence) (c : Claim) :
    review check_5af196fa6a08_7 e c = .matchesText ↔ applies check_5af196fa6a08_7 e c :=
  matches_iff check_5af196fa6a08_7 e c
example : tests check_5af196fa6a08_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十八条（节选）　支持执业医师到居家社区养老服务组织内设置的医疗机构开展多机构执业活动。
支持事项
-/
def check_5af196fa6a08_18 : Rule := ⟨.support, "", none, "执业医师到居家社区养老服务组织内设置的医疗机构开展多机构执业活动"⟩
theorem rule_5af196fa6a08_18 (e : Evidence) (c : Claim) :
    review check_5af196fa6a08_18 e c = .matchesText ↔ applies check_5af196fa6a08_18 e c :=
  matches_iff check_5af196fa6a08_18 e c
example : tests check_5af196fa6a08_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十二条（节选）　支持和鼓励餐饮企业、物业服务企业、单位食堂等社会力量为有需求的老年人提供营养配餐、集中用餐或者上门送餐服务。
鼓励与支持事项
-/
def check_5af196fa6a08_22 : Rule := ⟨.both, "", none, "餐饮企业、物业服务企业、单位食堂等社会力量为有需求的老年人提供营养配餐、集中用餐或者上门送餐服务"⟩
theorem rule_5af196fa6a08_22 (e : Evidence) (c : Claim) :
    review check_5af196fa6a08_22 e c = .matchesText ↔ applies check_5af196fa6a08_22 e c :=
  matches_iff check_5af196fa6a08_22 e c
example : tests check_5af196fa6a08_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十二条（节选）　鼓励参与志愿者服务活动和依法建立各类志愿服务组织。
鼓励事项
-/
def check_dfe6c882ef56_22 : Rule := ⟨.encourage, "", none, "参与志愿者服务活动和依法建立各类志愿服务组织"⟩
theorem rule_dfe6c882ef56_22 (e : Evidence) (c : Claim) :
    review check_dfe6c882ef56_22 e c = .matchesText ↔ applies check_dfe6c882ef56_22 e c :=
  matches_iff check_dfe6c882ef56_22 e c
example : tests check_dfe6c882ef56_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十六条（节选）　鼓励具备急救技能的公民对需要急救的人员实施紧急现场救护。
鼓励事项
-/
def check_dfe6c882ef56_26 : Rule := ⟨.encourage, "", none, "具备急救技能的公民对需要急救的人员实施紧急现场救护"⟩
theorem rule_dfe6c882ef56_26 (e : Evidence) (c : Claim) :
    review check_dfe6c882ef56_26 e c = .matchesText ↔ applies check_dfe6c882ef56_26 e c :=
  matches_iff check_dfe6c882ef56_26 e c
example : tests check_dfe6c882ef56_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十九条（节选）　鼓励单位和个人将收藏的红色资源捐赠或者出借给收藏单位。
鼓励事项
-/
def check_481235dcac19_19 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色资源捐赠或者出借给收藏单位"⟩
theorem rule_481235dcac19_19 (e : Evidence) (c : Claim) :
    review check_481235dcac19_19 e c = .matchesText ↔ applies check_481235dcac19_19 e c :=
  matches_iff check_481235dcac19_19 e c
example : tests check_481235dcac19_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十三条（节选）　鼓励文艺工作者、文艺团体、演出经营单位和各类媒体开展红色主题文艺作品创作、展演展映展播等活动。
鼓励事项
-/
def check_481235dcac19_23 : Rule := ⟨.encourage, "", none, "文艺工作者、文艺团体、演出经营单位和各类媒体开展红色主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_481235dcac19_23 (e : Evidence) (c : Claim) :
    review check_481235dcac19_23 e c = .matchesText ↔ applies check_481235dcac19_23 e c :=
  matches_iff check_481235dcac19_23 e c
example : tests check_481235dcac19_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十五条（节选）　鼓励依托红色资源创建社会主义核心价值观教育、爱国主义教育、党性教育、廉政教育、国防教育、文明创建、社会实践教育等基地。
鼓励事项
-/
def check_481235dcac19_25 : Rule := ⟨.encourage, "", none, "依托红色资源创建社会主义核心价值观教育、爱国主义教育、党性教育、廉政教育、国防教育、文明创建、社会实践教育等基地"⟩
theorem rule_481235dcac19_25 (e : Evidence) (c : Claim) :
    review check_481235dcac19_25 e c = .matchesText ↔ applies check_481235dcac19_25 e c :=
  matches_iff check_481235dcac19_25 e c
example : tests check_481235dcac19_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
