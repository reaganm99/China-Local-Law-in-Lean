import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十七条（节选）　鼓励有条件的经营性体育设施配备自动体外除颤仪。
鼓励事项
-/
def check_b5d95046d618_37 : Rule := ⟨.encourage, "", some "有条件的", "经营性体育设施配备自动体外除颤仪"⟩
theorem rule_b5d95046d618_37 (e : Evidence) (c : Claim) :
    review check_b5d95046d618_37 e c = .matchesText ↔ applies check_b5d95046d618_37 e c :=
  matches_iff check_b5d95046d618_37 e c
example : tests check_b5d95046d618_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十九条（节选）　鼓励民办学校向社会开放体育场地设施。
鼓励事项
-/
def check_b5d95046d618_39 : Rule := ⟨.encourage, "", none, "民办学校向社会开放体育场地设施"⟩
theorem rule_b5d95046d618_39 (e : Evidence) (c : Claim) :
    review check_b5d95046d618_39 e c = .matchesText ↔ applies check_b5d95046d618_39 e c :=
  matches_iff check_b5d95046d618_39 e c
example : tests check_b5d95046d618_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第十二条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_9ff6b7dfdd39_12 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_9ff6b7dfdd39_12 (e : Evidence) (c : Claim) :
    review check_9ff6b7dfdd39_12 e c = .matchesText ↔ applies check_9ff6b7dfdd39_12 e c :=
  matches_iff check_9ff6b7dfdd39_12 e c
example : tests check_9ff6b7dfdd39_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十六条（节选）　鼓励养犬人投保犬只责任保险。
鼓励事项
-/
def check_9ff6b7dfdd39_26 : Rule := ⟨.encourage, "", none, "养犬人投保犬只责任保险"⟩
theorem rule_9ff6b7dfdd39_26 (e : Evidence) (c : Claim) :
    review check_9ff6b7dfdd39_26 e c = .matchesText ↔ applies check_9ff6b7dfdd39_26 e c :=
  matches_iff check_9ff6b7dfdd39_26 e c
example : tests check_9ff6b7dfdd39_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第三十三条（节选）　鼓励养犬协会、动物保护组织等社会团体依法参与犬只救助活动。
鼓励事项
-/
def check_9ff6b7dfdd39_33 : Rule := ⟨.encourage, "", none, "养犬协会、动物保护组织等社会团体依法参与犬只救助活动"⟩
theorem rule_9ff6b7dfdd39_33 (e : Evidence) (c : Claim) :
    review check_9ff6b7dfdd39_33 e c = .matchesText ↔ applies check_9ff6b7dfdd39_33 e c :=
  matches_iff check_9ff6b7dfdd39_33 e c
example : tests check_9ff6b7dfdd39_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第八条（节选）　鼓励经营者与消费者签订预付卡书面合同。
鼓励事项
-/
def check_e7de2534f5a9_8 : Rule := ⟨.encourage, "", none, "经营者与消费者签订预付卡书面合同"⟩
theorem rule_e7de2534f5a9_8 (e : Evidence) (c : Claim) :
    review check_e7de2534f5a9_8 e c = .matchesText ↔ applies check_e7de2534f5a9_8 e c :=
  matches_iff check_e7de2534f5a9_8 e c
example : tests check_e7de2534f5a9_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十八条（节选）　鼓励单位和个人以捐资、认养等形式参与古树名木以及古树后备资源的养护。
鼓励事项
-/
def check_2933b2590f2b_18 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认养等形式参与古树名木以及古树后备资源的养护"⟩
theorem rule_2933b2590f2b_18 (e : Evidence) (c : Claim) :
    review check_2933b2590f2b_18 e c = .matchesText ↔ applies check_2933b2590f2b_18 e c :=
  matches_iff check_2933b2590f2b_18 e c
example : tests check_2933b2590f2b_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第五条（节选）　鼓励网格内物业服务企业参与网格化服务管理工作。
鼓励事项
-/
def check_2e5a840703cc_5 : Rule := ⟨.encourage, "", none, "网格内物业服务企业参与网格化服务管理工作"⟩
theorem rule_2e5a840703cc_5 (e : Evidence) (c : Claim) :
    review check_2e5a840703cc_5 e c = .matchesText ↔ applies check_2e5a840703cc_5 e c :=
  matches_iff check_2e5a840703cc_5 e c
example : tests check_2e5a840703cc_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过志愿服务、捐助资金等方式参与大运河文化遗产保护工作。
鼓励事项
-/
def check_3f97e241c666_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过志愿服务、捐助资金等方式参与大运河文化遗产保护工作"⟩
theorem rule_3f97e241c666_7 (e : Evidence) (c : Claim) :
    review check_3f97e241c666_7 e c = .matchesText ↔ applies check_3f97e241c666_7 e c :=
  matches_iff check_3f97e241c666_7 e c
example : tests check_3f97e241c666_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第十二条（节选）　鼓励、支持失能老年人亲属参加各种形式的失能老年人家庭照护知识和技能培训。
鼓励与支持事项
-/
def check_ce119d5a9910_12 : Rule := ⟨.both, "", none, "失能老年人亲属参加各种形式的失能老年人家庭照护知识和技能培训"⟩
theorem rule_ce119d5a9910_12 (e : Evidence) (c : Claim) :
    review check_ce119d5a9910_12 e c = .matchesText ↔ applies check_ce119d5a9910_12 e c :=
  matches_iff check_ce119d5a9910_12 e c
example : tests check_ce119d5a9910_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第十三条（节选）　鼓励社会资本投资照护服务机构发展。
鼓励事项
-/
def check_ce119d5a9910_13 : Rule := ⟨.encourage, "", none, "社会资本投资照护服务机构发展"⟩
theorem rule_ce119d5a9910_13 (e : Evidence) (c : Claim) :
    review check_ce119d5a9910_13 e c = .matchesText ↔ applies check_ce119d5a9910_13 e c :=
  matches_iff check_ce119d5a9910_13 e c
example : tests check_ce119d5a9910_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十六条（节选）　鼓励全社会关爱空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员未成年子女。
鼓励事项
-/
def check_fe26c23acc48_26 : Rule := ⟨.encourage, "", none, "全社会关爱空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员未成年子女"⟩
theorem rule_fe26c23acc48_26 (e : Evidence) (c : Claim) :
    review check_fe26c23acc48_26 e c = .matchesText ↔ applies check_fe26c23acc48_26 e c :=
  matches_iff check_fe26c23acc48_26 e c
example : tests check_fe26c23acc48_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十七条（节选）　鼓励和支持制定行业优质服务标准。
鼓励与支持事项
-/
def check_fe26c23acc48_27 : Rule := ⟨.both, "", none, "制定行业优质服务标准"⟩
theorem rule_fe26c23acc48_27 (e : Evidence) (c : Claim) :
    review check_fe26c23acc48_27 e c = .matchesText ↔ applies check_fe26c23acc48_27 e c :=
  matches_iff check_fe26c23acc48_27 e c
example : tests check_fe26c23acc48_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十一条（节选）　鼓励社会资本参与城镇污水集中处理设施以及配套管网的建设和运营。
鼓励事项
-/
def check_c05b328b2e02_21 : Rule := ⟨.encourage, "", none, "社会资本参与城镇污水集中处理设施以及配套管网的建设和运营"⟩
theorem rule_c05b328b2e02_21 (e : Evidence) (c : Claim) :
    review check_c05b328b2e02_21 e c = .matchesText ↔ applies check_c05b328b2e02_21 e c :=
  matches_iff check_c05b328b2e02_21 e c
example : tests check_c05b328b2e02_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第八条（节选）　鼓励社会力量开展消防公益宣传、火灾预防和消防安全救助等志愿服务活动。
鼓励事项
-/
def check_3c46f8904565_8 : Rule := ⟨.encourage, "", none, "社会力量开展消防公益宣传、火灾预防和消防安全救助等志愿服务活动"⟩
theorem rule_3c46f8904565_8 (e : Evidence) (c : Claim) :
    review check_3c46f8904565_8 e c = .matchesText ↔ applies check_3c46f8904565_8 e c :=
  matches_iff check_3c46f8904565_8 e c
example : tests check_3c46f8904565_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十二条（节选）　鼓励高层住宅小区的物业服务人根据消防安全工作需要建立微型消防站。
鼓励事项
-/
def check_3c46f8904565_32 : Rule := ⟨.encourage, "", none, "高层住宅小区的物业服务人根据消防安全工作需要建立微型消防站"⟩
theorem rule_3c46f8904565_32 (e : Evidence) (c : Claim) :
    review check_3c46f8904565_32 e c = .matchesText ↔ applies check_3c46f8904565_32 e c :=
  matches_iff check_3c46f8904565_32 e c
example : tests check_3c46f8904565_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十二条（节选）　鼓励志愿者参与道路交通安全相关工作。
鼓励事项
-/
def check_c558358b5288_52 : Rule := ⟨.encourage, "", none, "志愿者参与道路交通安全相关工作"⟩
theorem rule_c558358b5288_52 (e : Evidence) (c : Claim) :
    review check_c558358b5288_52 e c = .matchesText ↔ applies check_c558358b5288_52 e c :=
  matches_iff check_c558358b5288_52 e c
example : tests check_c558358b5288_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
