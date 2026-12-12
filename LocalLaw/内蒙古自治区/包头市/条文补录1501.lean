import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十七条（节选）　鼓励专利权人依法采取专利权入股、转让、许可等方式促进专利实施。
鼓励事项
-/
def check_511dfeb2afa4_17 : Rule := ⟨.encourage, "", none, "专利权人依法采取专利权入股、转让、许可等方式促进专利实施"⟩
theorem rule_511dfeb2afa4_17 (e : Evidence) (c : Claim) :
    review check_511dfeb2afa4_17 e c = .matchesText ↔ applies check_511dfeb2afa4_17 e c :=
  matches_iff check_511dfeb2afa4_17 e c
example : tests check_511dfeb2afa4_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十三条（节选）　鼓励社会各方投资、捐资建设农村牧区集中供水设施。
鼓励事项
-/
def check_dd076b7da067_13 : Rule := ⟨.encourage, "", none, "社会各方投资、捐资建设农村牧区集中供水设施"⟩
theorem rule_dd076b7da067_13 (e : Evidence) (c : Claim) :
    review check_dd076b7da067_13 e c = .matchesText ↔ applies check_dd076b7da067_13 e c :=
  matches_iff check_dd076b7da067_13 e c
example : tests check_dd076b7da067_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第七条（节选）　鼓励研究、开发、推广和有计划地应用供热新能源、新技术、新材料、新设备。
鼓励事项
-/
def check_62d4cfe243e5_7 : Rule := ⟨.encourage, "", none, "研究、开发、推广和有计划地应用供热新能源、新技术、新材料、新设备"⟩
theorem rule_62d4cfe243e5_7 (e : Evidence) (c : Claim) :
    review check_62d4cfe243e5_7 e c = .matchesText ↔ applies check_62d4cfe243e5_7 e c :=
  matches_iff check_62d4cfe243e5_7 e c
example : tests check_62d4cfe243e5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十条（节选）　鼓励社会资本参与城市公共客运服务设施建设。
鼓励事项
-/
def check_843d252c2bb0_10 : Rule := ⟨.encourage, "", none, "社会资本参与城市公共客运服务设施建设"⟩
theorem rule_843d252c2bb0_10 (e : Evidence) (c : Claim) :
    review check_843d252c2bb0_10 e c = .matchesText ↔ applies check_843d252c2bb0_10 e c :=
  matches_iff check_843d252c2bb0_10 e c
example : tests check_843d252c2bb0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十三条（节选）　支持建成年代较早、产权清晰的城镇老旧住房自主更新、原拆原建。
支持事项
-/
def check_ece0151f5db6_23 : Rule := ⟨.support, "", none, "建成年代较早、产权清晰的城镇老旧住房自主更新、原拆原建"⟩
theorem rule_ece0151f5db6_23 (e : Evidence) (c : Claim) :
    review check_ece0151f5db6_23 e c = .matchesText ↔ applies check_ece0151f5db6_23 e c :=
  matches_iff check_ece0151f5db6_23 e c
example : tests check_ece0151f5db6_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十七条（节选）　鼓励对露天停车场地面进行绿化。
鼓励事项
-/
def check_fb6ea4ccd338_17 : Rule := ⟨.encourage, "", none, "对露天停车场地面进行绿化"⟩
theorem rule_fb6ea4ccd338_17 (e : Evidence) (c : Claim) :
    review check_fb6ea4ccd338_17 e c = .matchesText ↔ applies check_fb6ea4ccd338_17 e c :=
  matches_iff check_fb6ea4ccd338_17 e c
example : tests check_fb6ea4ccd338_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第六条（节选）　鼓励和支持社会资本进入大气污染防治领域。
鼓励与支持事项
-/
def check_c5a1cc5473a8_6 : Rule := ⟨.both, "", none, "社会资本进入大气污染防治领域"⟩
theorem rule_c5a1cc5473a8_6 (e : Evidence) (c : Claim) :
    review check_c5a1cc5473a8_6 e c = .matchesText ↔ applies check_c5a1cc5473a8_6 e c :=
  matches_iff check_c5a1cc5473a8_6 e c
example : tests check_c5a1cc5473a8_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十一条（节选）　鼓励和支持公民、法人和其他组织关爱空巢老人、留守儿童和外来务工人员未成年子女。
鼓励与支持事项
-/
def check_c2caa68dc84c_21 : Rule := ⟨.both, "", none, "公民、法人和其他组织关爱空巢老人、留守儿童和外来务工人员未成年子女"⟩
theorem rule_c2caa68dc84c_21 (e : Evidence) (c : Claim) :
    review check_c2caa68dc84c_21 e c = .matchesText ↔ applies check_c2caa68dc84c_21 e c :=
  matches_iff check_c2caa68dc84c_21 e c
example : tests check_c2caa68dc84c_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十三条（节选）　鼓励和支持公民、法人和其他组织积极参与扶贫、济困、帮老、救孤、赈灾、恤病、助残助学、医疗救助等公益慈善活动。
鼓励与支持事项
-/
def check_c2caa68dc84c_23 : Rule := ⟨.both, "", none, "公民、法人和其他组织积极参与扶贫、济困、帮老、救孤、赈灾、恤病、助残助学、医疗救助等公益慈善活动"⟩
theorem rule_c2caa68dc84c_23 (e : Evidence) (c : Claim) :
    review check_c2caa68dc84c_23 e c = .matchesText ↔ applies check_c2caa68dc84c_23 e c :=
  matches_iff check_c2caa68dc84c_23 e c
example : tests check_c2caa68dc84c_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第十七条（节选）　鼓励社会资本参与建筑垃圾消纳场、综合利用场的建设和运营。
鼓励事项
-/
def check_93474a5f59a9_17 : Rule := ⟨.encourage, "", none, "社会资本参与建筑垃圾消纳场、综合利用场的建设和运营"⟩
theorem rule_93474a5f59a9_17 (e : Evidence) (c : Claim) :
    review check_93474a5f59a9_17 e c = .matchesText ↔ applies check_93474a5f59a9_17 e c :=
  matches_iff check_93474a5f59a9_17 e c
example : tests check_93474a5f59a9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十三条（节选）　鼓励和支持大中专学生和中学生利用课余时间参加适合自身特点的志愿服务活动。
鼓励与支持事项
-/
def check_194f17f0e88d_33 : Rule := ⟨.both, "", none, "大中专学生和中学生利用课余时间参加适合自身特点的志愿服务活动"⟩
theorem rule_194f17f0e88d_33 (e : Evidence) (c : Claim) :
    review check_194f17f0e88d_33 e c = .matchesText ↔ applies check_194f17f0e88d_33 e c :=
  matches_iff check_194f17f0e88d_33 e c
example : tests check_194f17f0e88d_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第六条（节选）　鼓励、支持节约用水先进技术、工艺、设备、材料的研究、开发、推广和应用。
鼓励与支持事项
-/
def check_58721e56d333_6 : Rule := ⟨.both, "", none, "节约用水先进技术、工艺、设备、材料的研究、开发、推广和应用"⟩
theorem rule_58721e56d333_6 (e : Evidence) (c : Claim) :
    review check_58721e56d333_6 e c = .matchesText ↔ applies check_58721e56d333_6 e c :=
  matches_iff check_58721e56d333_6 e c
example : tests check_58721e56d333_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二十六条（节选）　鼓励慈善组织、志愿者为老年人服务。
鼓励事项
-/
def check_a54a85d9a01c_26 : Rule := ⟨.encourage, "", none, "慈善组织、志愿者为老年人服务"⟩
theorem rule_a54a85d9a01c_26 (e : Evidence) (c : Claim) :
    review check_a54a85d9a01c_26 e c = .matchesText ↔ applies check_a54a85d9a01c_26 e c :=
  matches_iff check_a54a85d9a01c_26 e c
example : tests check_a54a85d9a01c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第六条（节选）　鼓励支持公民、法人和其他组织采取捐助等多种形式参与保护城中草原活动。
鼓励与支持事项
-/
def check_36e36358ffd1_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织采取捐助等多种形式参与保护城中草原活动"⟩
theorem rule_36e36358ffd1_6 (e : Evidence) (c : Claim) :
    review check_36e36358ffd1_6 e c = .matchesText ↔ applies check_36e36358ffd1_6 e c :=
  matches_iff check_36e36358ffd1_6 e c
example : tests check_36e36358ffd1_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
