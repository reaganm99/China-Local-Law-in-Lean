import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第七条（节选）　支持乡村旅游经营者依法成立行业组织。
支持事项
-/
def check_35e5170346a1_7 : Rule := ⟨.support, "", none, "乡村旅游经营者依法成立行业组织"⟩
theorem rule_35e5170346a1_7 (e : Evidence) (c : Claim) :
    review check_35e5170346a1_7 e c = .matchesText ↔ applies check_35e5170346a1_7 e c :=
  matches_iff check_35e5170346a1_7 e c
example : tests check_35e5170346a1_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十五条（节选）　鼓励和支持乡村旅游志愿者为旅游者提供咨询讲解、文明提醒、秩序维护、应急救援等方面公益服务。
鼓励与支持事项
-/
def check_35e5170346a1_15 : Rule := ⟨.both, "", none, "乡村旅游志愿者为旅游者提供咨询讲解、文明提醒、秩序维护、应急救援等方面公益服务"⟩
theorem rule_35e5170346a1_15 (e : Evidence) (c : Claim) :
    review check_35e5170346a1_15 e c = .matchesText ↔ applies check_35e5170346a1_15 e c :=
  matches_iff check_35e5170346a1_15 e c
example : tests check_35e5170346a1_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十六条（节选）　鼓励使用环保农膜等环保产品。
鼓励事项
-/
def check_b649b4c03e2e_36 : Rule := ⟨.encourage, "", none, "使用环保农膜等环保产品"⟩
theorem rule_b649b4c03e2e_36 (e : Evidence) (c : Claim) :
    review check_b649b4c03e2e_36 e c = .matchesText ↔ applies check_b649b4c03e2e_36 e c :=
  matches_iff check_b649b4c03e2e_36 e c
example : tests check_b649b4c03e2e_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十条（节选）　鼓励城市污水管网向周边村庄延伸覆盖。
鼓励事项
-/
def check_b649b4c03e2e_40 : Rule := ⟨.encourage, "", none, "城市污水管网向周边村庄延伸覆盖"⟩
theorem rule_b649b4c03e2e_40 (e : Evidence) (c : Claim) :
    review check_b649b4c03e2e_40 e c = .matchesText ↔ applies check_b649b4c03e2e_40 e c :=
  matches_iff check_b649b4c03e2e_40 e c
example : tests check_b649b4c03e2e_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十一条（节选）　鼓励餐饮服务经营者通过打折、积分、优惠券等方式引导消费者文明节约用餐。
鼓励事项
-/
def check_771c1fab33d0_11 : Rule := ⟨.encourage, "", none, "餐饮服务经营者通过打折、积分、优惠券等方式引导消费者文明节约用餐"⟩
theorem rule_771c1fab33d0_11 (e : Evidence) (c : Claim) :
    review check_771c1fab33d0_11 e c = .matchesText ↔ applies check_771c1fab33d0_11 e c :=
  matches_iff check_771c1fab33d0_11 e c
example : tests check_771c1fab33d0_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第七条（节选）　鼓励志愿者组织、企业事业单位和公民个人参与养犬宣传教育和监督活动。
鼓励事项
-/
def check_811d9e33df94_7 : Rule := ⟨.encourage, "", none, "志愿者组织、企业事业单位和公民个人参与养犬宣传教育和监督活动"⟩
theorem rule_811d9e33df94_7 (e : Evidence) (c : Claim) :
    review check_811d9e33df94_7 e c = .matchesText ↔ applies check_811d9e33df94_7 e c :=
  matches_iff check_811d9e33df94_7 e c
example : tests check_811d9e33df94_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十二条（节选）　鼓励在行道树下建设具有雨水收集功能的植物种植池。
鼓励事项
-/
def check_4759872cec30_12 : Rule := ⟨.encourage, "", none, "在行道树下建设具有雨水收集功能的植物种植池"⟩
theorem rule_4759872cec30_12 (e : Evidence) (c : Claim) :
    review check_4759872cec30_12 e c = .matchesText ↔ applies check_4759872cec30_12 e c :=
  matches_iff check_4759872cec30_12 e c
example : tests check_4759872cec30_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十四条（节选）　鼓励在新建的公共建筑发展屋顶绿化、垂直绿化等多种形式的立体绿化。
鼓励事项
-/
def check_4759872cec30_14 : Rule := ⟨.encourage, "", none, "在新建的公共建筑发展屋顶绿化、垂直绿化等多种形式的立体绿化"⟩
theorem rule_4759872cec30_14 (e : Evidence) (c : Claim) :
    review check_4759872cec30_14 e c = .matchesText ↔ applies check_4759872cec30_14 e c :=
  matches_iff check_4759872cec30_14 e c
example : tests check_4759872cec30_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十八条（节选）　鼓励医疗机构、医养结合机构和具备条件的养老机构承接需要长期照护的失能老年人。
鼓励事项
-/
def check_9cdedb8abc3d_18 : Rule := ⟨.encourage, "", none, "医疗机构、医养结合机构和具备条件的养老机构承接需要长期照护的失能老年人"⟩
theorem rule_9cdedb8abc3d_18 (e : Evidence) (c : Claim) :
    review check_9cdedb8abc3d_18 e c = .matchesText ↔ applies check_9cdedb8abc3d_18 e c :=
  matches_iff check_9cdedb8abc3d_18 e c
example : tests check_9cdedb8abc3d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十二条（节选）　鼓励物业服务、家政服务等企业为居家老年人提供送餐助餐、助浴、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_9cdedb8abc3d_22 : Rule := ⟨.encourage, "", none, "物业服务、家政服务等企业为居家老年人提供送餐助餐、助浴、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_9cdedb8abc3d_22 (e : Evidence) (c : Claim) :
    review check_9cdedb8abc3d_22 e c = .matchesText ↔ applies check_9cdedb8abc3d_22 e c :=
  matches_iff check_9cdedb8abc3d_22 e c
example : tests check_9cdedb8abc3d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十四条（节选）　鼓励居家养老服务机构与周边医疗卫生机构开展多种形式的签约合作。
鼓励事项
-/
def check_9cdedb8abc3d_24 : Rule := ⟨.encourage, "", none, "居家养老服务机构与周边医疗卫生机构开展多种形式的签约合作"⟩
theorem rule_9cdedb8abc3d_24 (e : Evidence) (c : Claim) :
    review check_9cdedb8abc3d_24 e c = .matchesText ↔ applies check_9cdedb8abc3d_24 e c :=
  matches_iff check_9cdedb8abc3d_24 e c
example : tests check_9cdedb8abc3d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十八条（节选）　鼓励国家机关工作人员和企事业单位职工、健康低龄老年人、在校学生参加居家养老志愿服务活动。
鼓励事项
-/
def check_9cdedb8abc3d_28 : Rule := ⟨.encourage, "", none, "国家机关工作人员和企事业单位职工、健康低龄老年人、在校学生参加居家养老志愿服务活动"⟩
theorem rule_9cdedb8abc3d_28 (e : Evidence) (c : Claim) :
    review check_9cdedb8abc3d_28 e c = .matchesText ↔ applies check_9cdedb8abc3d_28 e c :=
  matches_iff check_9cdedb8abc3d_28 e c
example : tests check_9cdedb8abc3d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第六条（节选）　鼓励、支持单位和个人向需要帮助的环卫工人提供便利服务。
鼓励与支持事项
-/
def check_0a0afbdea6a5_6 : Rule := ⟨.both, "", none, "单位和个人向需要帮助的环卫工人提供便利服务"⟩
theorem rule_0a0afbdea6a5_6 (e : Evidence) (c : Claim) :
    review check_0a0afbdea6a5_6 e c = .matchesText ↔ applies check_0a0afbdea6a5_6 e c :=
  matches_iff check_0a0afbdea6a5_6 e c
example : tests check_0a0afbdea6a5_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
