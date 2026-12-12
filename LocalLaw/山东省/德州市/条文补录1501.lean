import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十八条（节选）　鼓励和支持乐陵金丝小枣个体种植户加入农民专业合作社、农业社会化服务组织或者成立家庭农场。
鼓励与支持事项
-/
def check_44f21b9e8bee_18 : Rule := ⟨.both, "", none, "乐陵金丝小枣个体种植户加入农民专业合作社、农业社会化服务组织或者成立家庭农场"⟩
theorem rule_44f21b9e8bee_18 (e : Evidence) (c : Claim) :
    review check_44f21b9e8bee_18 e c = .matchesText ↔ applies check_44f21b9e8bee_18 e c :=
  matches_iff check_44f21b9e8bee_18 e c
example : tests check_44f21b9e8bee_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十六条（节选）　鼓励和支持公民、法人和其他组织开发、制作、推广乐陵金丝小枣盆景盆栽等工艺品和具有乐陵金丝小枣文化特色的文创产品。
鼓励与支持事项
-/
def check_44f21b9e8bee_26 : Rule := ⟨.both, "", none, "公民、法人和其他组织开发、制作、推广乐陵金丝小枣盆景盆栽等工艺品和具有乐陵金丝小枣文化特色的文创产品"⟩
theorem rule_44f21b9e8bee_26 (e : Evidence) (c : Claim) :
    review check_44f21b9e8bee_26 e c = .matchesText ↔ applies check_44f21b9e8bee_26 e c :=
  matches_iff check_44f21b9e8bee_26 e c
example : tests check_44f21b9e8bee_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十一条（节选）　鼓励国家机关、企业事业单位和其他组织的体育场地设施免费或者低收费向公众开放。
鼓励事项
-/
def check_01a8c92a13f5_21 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织的体育场地设施免费或者低收费向公众开放"⟩
theorem rule_01a8c92a13f5_21 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_21 e c = .matchesText ↔ applies check_01a8c92a13f5_21 e c :=
  matches_iff check_01a8c92a13f5_21 e c
example : tests check_01a8c92a13f5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十六条（节选）　鼓励居民委员会结合实际举办覆盖广泛、灵活多样、便于参与的健身操舞、亲子运动会等全民健身活动。
鼓励事项
-/
def check_01a8c92a13f5_26 : Rule := ⟨.encourage, "", none, "居民委员会结合实际举办覆盖广泛、灵活多样、便于参与的健身操舞、亲子运动会等全民健身活动"⟩
theorem rule_01a8c92a13f5_26 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_26 e c = .matchesText ↔ applies check_01a8c92a13f5_26 e c :=
  matches_iff check_01a8c92a13f5_26 e c
example : tests check_01a8c92a13f5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十七条（节选）　鼓励体育社会组织开展全民健身活动、提供全民健身指导。
鼓励事项
-/
def check_01a8c92a13f5_27 : Rule := ⟨.encourage, "", none, "体育社会组织开展全民健身活动、提供全民健身指导"⟩
theorem rule_01a8c92a13f5_27 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_27 e c = .matchesText ↔ applies check_01a8c92a13f5_27 e c :=
  matches_iff check_01a8c92a13f5_27 e c
example : tests check_01a8c92a13f5_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十五条（节选）　鼓励社会力量和社会资本投资建设全民健身场地设施、举办全民健身赛事活动、开展全民健身市场化运营服务。
鼓励事项
-/
def check_01a8c92a13f5_35 : Rule := ⟨.encourage, "", none, "社会力量和社会资本投资建设全民健身场地设施、举办全民健身赛事活动、开展全民健身市场化运营服务"⟩
theorem rule_01a8c92a13f5_35 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_35 e c = .matchesText ↔ applies check_01a8c92a13f5_35 e c :=
  matches_iff check_01a8c92a13f5_35 e c
example : tests check_01a8c92a13f5_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第四十二条（节选）　鼓励大数据、人工智能等新技术在全民健身领域的创新运用。
鼓励事项
-/
def check_01a8c92a13f5_42 : Rule := ⟨.encourage, "", none, "大数据、人工智能等新技术在全民健身领域的创新运用"⟩
theorem rule_01a8c92a13f5_42 (e : Evidence) (c : Claim) :
    review check_01a8c92a13f5_42 e c = .matchesText ↔ applies check_01a8c92a13f5_42 e c :=
  matches_iff check_01a8c92a13f5_42 e c
example : tests check_01a8c92a13f5_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十四条（节选）　支持在各类养老服务机构和设施、社区综合服务设施、社区嵌入式服务设施中增设老年食堂等老年助餐服务设施。
支持事项
-/
def check_ea2533851d58_24 : Rule := ⟨.support, "", none, "在各类养老服务机构和设施、社区综合服务设施、社区嵌入式服务设施中增设老年食堂等老年助餐服务设施"⟩
theorem rule_ea2533851d58_24 (e : Evidence) (c : Claim) :
    review check_ea2533851d58_24 e c = .matchesText ↔ applies check_ea2533851d58_24 e c :=
  matches_iff check_ea2533851d58_24 e c
example : tests check_ea2533851d58_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十五条（节选）　鼓励、支持社会力量参与农村养老服务设施建设。
鼓励与支持事项
-/
def check_ea2533851d58_35 : Rule := ⟨.both, "", none, "社会力量参与农村养老服务设施建设"⟩
theorem rule_ea2533851d58_35 (e : Evidence) (c : Claim) :
    review check_ea2533851d58_35 e c = .matchesText ↔ applies check_ea2533851d58_35 e c :=
  matches_iff check_ea2533851d58_35 e c
example : tests check_ea2533851d58_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十五条（节选）　支持符合条件的执业医师到医养结合机构执业。
支持事项
-/
def check_ea2533851d58_45 : Rule := ⟨.support, "", some "符合条件的", "执业医师到医养结合机构执业"⟩
theorem rule_ea2533851d58_45 (e : Evidence) (c : Claim) :
    review check_ea2533851d58_45 e c = .matchesText ↔ applies check_ea2533851d58_45 e c :=
  matches_iff check_ea2533851d58_45 e c
example : tests check_ea2533851d58_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第七条（节选）　鼓励通过社会捐赠、设立公益基金等方式筹集大运河文化遗产保护资金。
鼓励事项
-/
def check_c277aa3a10cc_7 : Rule := ⟨.encourage, "", none, "通过社会捐赠、设立公益基金等方式筹集大运河文化遗产保护资金"⟩
theorem rule_c277aa3a10cc_7 (e : Evidence) (c : Claim) :
    review check_c277aa3a10cc_7 e c = .matchesText ↔ applies check_c277aa3a10cc_7 e c :=
  matches_iff check_c277aa3a10cc_7 e c
example : tests check_c277aa3a10cc_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十八条（节选）　鼓励扒鸡生产企业申请质量管理体系认证、环境管理体系认证以及产品认证等。
鼓励事项
-/
def check_5203a01d21d4_18 : Rule := ⟨.encourage, "", none, "扒鸡生产企业申请质量管理体系认证、环境管理体系认证以及产品认证等"⟩
theorem rule_5203a01d21d4_18 (e : Evidence) (c : Claim) :
    review check_5203a01d21d4_18 e c = .matchesText ↔ applies check_5203a01d21d4_18 e c :=
  matches_iff check_5203a01d21d4_18 e c
example : tests check_5203a01d21d4_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十五条（节选）　鼓励公民为需要帮助的人员拨打急救、报警等紧急服务电话呼救。
鼓励事项
-/
def check_ca88c5c4a100_25 : Rule := ⟨.encourage, "", none, "公民为需要帮助的人员拨打急救、报警等紧急服务电话呼救"⟩
theorem rule_ca88c5c4a100_25 (e : Evidence) (c : Claim) :
    review check_ca88c5c4a100_25 e c = .matchesText ↔ applies check_ca88c5c4a100_25 e c :=
  matches_iff check_ca88c5c4a100_25 e c
example : tests check_ca88c5c4a100_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位和社会组织所属的体育健身设施、停车场、厕所向公众开放。
鼓励事项
-/
def check_ca88c5c4a100_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织所属的体育健身设施、停车场、厕所向公众开放"⟩
theorem rule_ca88c5c4a100_30 (e : Evidence) (c : Claim) :
    review check_ca88c5c4a100_30 e c = .matchesText ↔ applies check_ca88c5c4a100_30 e c :=
  matches_iff check_ca88c5c4a100_30 e c
example : tests check_ca88c5c4a100_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十六条（节选）　鼓励自媒体刊发、传播积极向上的文明用语、视频等宣传品。
鼓励事项
-/
def check_ca88c5c4a100_36 : Rule := ⟨.encourage, "", none, "自媒体刊发、传播积极向上的文明用语、视频等宣传品"⟩
theorem rule_ca88c5c4a100_36 (e : Evidence) (c : Claim) :
    review check_ca88c5c4a100_36 e c = .matchesText ↔ applies check_ca88c5c4a100_36 e c :=
  matches_iff check_ca88c5c4a100_36 e c
example : tests check_ca88c5c4a100_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十四条（节选）　鼓励和支持燃气经营企业以市场化方式推进规模化发展。
鼓励与支持事项
-/
def check_02cc5790fb53_14 : Rule := ⟨.both, "", none, "燃气经营企业以市场化方式推进规模化发展"⟩
theorem rule_02cc5790fb53_14 (e : Evidence) (c : Claim) :
    review check_02cc5790fb53_14 e c = .matchesText ↔ applies check_02cc5790fb53_14 e c :=
  matches_iff check_02cc5790fb53_14 e c
example : tests check_02cc5790fb53_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第八条（节选）　鼓励、支持企业事业单位、社会组织等社会各方面参与粮食生产相关活动。
鼓励与支持事项
-/
def check_26e356267ebd_8 : Rule := ⟨.both, "", none, "企业事业单位、社会组织等社会各方面参与粮食生产相关活动"⟩
theorem rule_26e356267ebd_8 (e : Evidence) (c : Claim) :
    review check_26e356267ebd_8 e c = .matchesText ↔ applies check_26e356267ebd_8 e c :=
  matches_iff check_26e356267ebd_8 e c
example : tests check_26e356267ebd_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第二十九条（节选）　鼓励和支持粮食生产者参与农业技术推广。
鼓励与支持事项
-/
def check_26e356267ebd_29 : Rule := ⟨.both, "", none, "粮食生产者参与农业技术推广"⟩
theorem rule_26e356267ebd_29 (e : Evidence) (c : Claim) :
    review check_26e356267ebd_29 e c = .matchesText ↔ applies check_26e356267ebd_29 e c :=
  matches_iff check_26e356267ebd_29 e c
example : tests check_26e356267ebd_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
