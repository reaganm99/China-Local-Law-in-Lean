import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十七条（节选）　鼓励市场主体为老年人提供优先、优惠服务。
鼓励事项
-/
def check_76b65bc62918_17 : Rule := ⟨.encourage, "", none, "市场主体为老年人提供优先、优惠服务"⟩
theorem rule_76b65bc62918_17 (e : Evidence) (c : Claim) :
    review check_76b65bc62918_17 e c = .matchesText ↔ applies check_76b65bc62918_17 e c :=
  matches_iff check_76b65bc62918_17 e c
example : tests check_76b65bc62918_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十一条（节选）　鼓励建设老年医院以及康复、护理、安宁疗护等接续性医疗机构。
鼓励事项
-/
def check_76b65bc62918_41 : Rule := ⟨.encourage, "", none, "建设老年医院以及康复、护理、安宁疗护等接续性医疗机构"⟩
theorem rule_76b65bc62918_41 (e : Evidence) (c : Claim) :
    review check_76b65bc62918_41 e c = .matchesText ↔ applies check_76b65bc62918_41 e c :=
  matches_iff check_76b65bc62918_41 e c
example : tests check_76b65bc62918_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十四条（节选）　鼓励专业性社会组织依法为有需要的老年人担任监护人或者提供相关服务。
鼓励事项
-/
def check_76b65bc62918_54 : Rule := ⟨.encourage, "", none, "专业性社会组织依法为有需要的老年人担任监护人或者提供相关服务"⟩
theorem rule_76b65bc62918_54 (e : Evidence) (c : Claim) :
    review check_76b65bc62918_54 e c = .matchesText ↔ applies check_76b65bc62918_54 e c :=
  matches_iff check_76b65bc62918_54 e c
example : tests check_76b65bc62918_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第五条（节选）　鼓励县、区人民政府在乡镇开展供热许可经营的试点工作。
鼓励事项
-/
def check_428261599381_5 : Rule := ⟨.encourage, "", none, "县、区人民政府在乡镇开展供热许可经营的试点工作"⟩
theorem rule_428261599381_5 (e : Evidence) (c : Claim) :
    review check_428261599381_5 e c = .matchesText ↔ applies check_428261599381_5 e c :=
  matches_iff check_428261599381_5 e c
example : tests check_428261599381_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第十九条（节选）　鼓励和支持单位、组织和个人参加捐赠、扶贫、济困、助残、敬老、救孤、恤病、助学、优抚等慈善活动。
鼓励与支持事项
-/
def check_2de90f02b8fc_19 : Rule := ⟨.both, "", none, "单位、组织和个人参加捐赠、扶贫、济困、助残、敬老、救孤、恤病、助学、优抚等慈善活动"⟩
theorem rule_2de90f02b8fc_19 (e : Evidence) (c : Claim) :
    review check_2de90f02b8fc_19 e c = .matchesText ↔ applies check_2de90f02b8fc_19 e c :=
  matches_iff check_2de90f02b8fc_19 e c
example : tests check_2de90f02b8fc_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十条（节选）　鼓励单位、组织和个人为开展志愿服务提供场所、设备和其他便利条件。
鼓励事项
-/
def check_2de90f02b8fc_20 : Rule := ⟨.encourage, "", none, "单位、组织和个人为开展志愿服务提供场所、设备和其他便利条件"⟩
theorem rule_2de90f02b8fc_20 (e : Evidence) (c : Claim) :
    review check_2de90f02b8fc_20 e c = .matchesText ↔ applies check_2de90f02b8fc_20 e c :=
  matches_iff check_2de90f02b8fc_20 e c
example : tests check_2de90f02b8fc_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十三条（节选）　鼓励和支持有条件的单位、组织向社会开放自有停车场、运动场所和卫生间等内部设施。
鼓励与支持事项
-/
def check_2de90f02b8fc_23 : Rule := ⟨.both, "", some "有条件的", "单位、组织向社会开放自有停车场、运动场所和卫生间等内部设施"⟩
theorem rule_2de90f02b8fc_23 (e : Evidence) (c : Claim) :
    review check_2de90f02b8fc_23 e c = .matchesText ↔ applies check_2de90f02b8fc_23 e c :=
  matches_iff check_2de90f02b8fc_23 e c
example : tests check_2de90f02b8fc_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第六条（节选）　鼓励社会资本投资建设、经营停车设施。
鼓励事项
-/
def check_29cafb5215a4_6 : Rule := ⟨.encourage, "", none, "社会资本投资建设、经营停车设施"⟩
theorem rule_29cafb5215a4_6 (e : Evidence) (c : Claim) :
    review check_29cafb5215a4_6 e c = .matchesText ↔ applies check_29cafb5215a4_6 e c :=
  matches_iff check_29cafb5215a4_6 e c
example : tests check_29cafb5215a4_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第十九条（节选）　鼓励公民、法人和其他组织将收藏的红色资源捐赠或者出借给收藏研究机构。
鼓励事项
-/
def check_c4f8dae6f95c_19 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织将收藏的红色资源捐赠或者出借给收藏研究机构"⟩
theorem rule_c4f8dae6f95c_19 (e : Evidence) (c : Claim) :
    review check_c4f8dae6f95c_19 e c = .matchesText ↔ applies check_c4f8dae6f95c_19 e c :=
  matches_iff check_c4f8dae6f95c_19 e c
example : tests check_c4f8dae6f95c_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第九条（节选）　鼓励和支持保险业金融机构开发适合草莓产业发展的灾害保险、收入保险等保险产品。
鼓励与支持事项
-/
def check_b7136f5f1f43_9 : Rule := ⟨.both, "", none, "保险业金融机构开发适合草莓产业发展的灾害保险、收入保险等保险产品"⟩
theorem rule_b7136f5f1f43_9 (e : Evidence) (c : Claim) :
    review check_b7136f5f1f43_9 e c = .matchesText ↔ applies check_b7136f5f1f43_9 e c :=
  matches_iff check_b7136f5f1f43_9 e c
example : tests check_b7136f5f1f43_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十条（节选）　鼓励丹东草莓种植企业、农民专业合作社、家庭农场、农户等通过土地承包、经营权流转和合作经营等方式开展标准化、规模化、创新化、绿色化种植。
鼓励事项
-/
def check_b7136f5f1f43_20 : Rule := ⟨.encourage, "", none, "丹东草莓种植企业、农民专业合作社、家庭农场、农户等通过土地承包、经营权流转和合作经营等方式开展标准化、规模化、创新化、绿色化种植"⟩
theorem rule_b7136f5f1f43_20 (e : Evidence) (c : Claim) :
    review check_b7136f5f1f43_20 e c = .matchesText ↔ applies check_b7136f5f1f43_20 e c :=
  matches_iff check_b7136f5f1f43_20 e c
example : tests check_b7136f5f1f43_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
