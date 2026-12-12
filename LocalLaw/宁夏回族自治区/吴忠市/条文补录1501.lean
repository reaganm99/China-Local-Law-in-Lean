import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第二十七条（节选）　鼓励实行市场调节价的停车场对停放时间不满30分钟的车辆免收停车服务费。
鼓励事项
-/
def check_566527715ce2_27 : Rule := ⟨.encourage, "", none, "实行市场调节价的停车场对停放时间不满30分钟的车辆免收停车服务费"⟩
theorem rule_566527715ce2_27 (e : Evidence) (c : Claim) :
    review check_566527715ce2_27 e c = .matchesText ↔ applies check_566527715ce2_27 e c :=
  matches_iff check_566527715ce2_27 e c
example : tests check_566527715ce2_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第八条（节选）　鼓励、支持公民参加城乡容貌和环境卫生治理志愿服务活动。
鼓励与支持事项
-/
def check_0ed34c737008_8 : Rule := ⟨.both, "", none, "公民参加城乡容貌和环境卫生治理志愿服务活动"⟩
theorem rule_0ed34c737008_8 (e : Evidence) (c : Claim) :
    review check_0ed34c737008_8 e c = .matchesText ↔ applies check_0ed34c737008_8 e c :=
  matches_iff check_0ed34c737008_8 e c
example : tests check_0ed34c737008_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十条（节选）　鼓励社会投资参与城乡容貌和环境卫生治理活动。
鼓励事项
-/
def check_0ed34c737008_10 : Rule := ⟨.encourage, "", none, "社会投资参与城乡容貌和环境卫生治理活动"⟩
theorem rule_0ed34c737008_10 (e : Evidence) (c : Claim) :
    review check_0ed34c737008_10 e c = .matchesText ↔ applies check_0ed34c737008_10 e c :=
  matches_iff check_0ed34c737008_10 e c
example : tests check_0ed34c737008_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十六条（节选）　鼓励国家机关、企事业单位、社会组织利用本单位场所、设施为志愿者、保洁人员以及其他从事公益活动、户外劳动的人员提供饮用水、遮风避雨等帮助。
鼓励事项
-/
def check_04fb399c6b68_36 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会组织利用本单位场所、设施为志愿者、保洁人员以及其他从事公益活动、户外劳动的人员提供饮用水、遮风避雨等帮助"⟩
theorem rule_04fb399c6b68_36 (e : Evidence) (c : Claim) :
    review check_04fb399c6b68_36 e c = .matchesText ↔ applies check_04fb399c6b68_36 e c :=
  matches_iff check_04fb399c6b68_36 e c
example : tests check_04fb399c6b68_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第七条（节选）　鼓励和支持公益性社会组织、志愿者队伍有序参与极端天气应急演练、灾情收集、灾害救援、灾后重建等活动。
鼓励与支持事项
-/
def check_bc29fc91a236_7 : Rule := ⟨.both, "", none, "公益性社会组织、志愿者队伍有序参与极端天气应急演练、灾情收集、灾害救援、灾后重建等活动"⟩
theorem rule_bc29fc91a236_7 (e : Evidence) (c : Claim) :
    review check_bc29fc91a236_7 e c = .matchesText ↔ applies check_bc29fc91a236_7 e c :=
  matches_iff check_bc29fc91a236_7 e c
example : tests check_bc29fc91a236_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第九条（节选）　鼓励单位和个人以投资、捐助、捐赠等方式参与红色文化遗址的保护利用。
鼓励事项
-/
def check_7dbe70dc532a_9 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐助、捐赠等方式参与红色文化遗址的保护利用"⟩
theorem rule_7dbe70dc532a_9 (e : Evidence) (c : Claim) :
    review check_7dbe70dc532a_9 e c = .matchesText ↔ applies check_7dbe70dc532a_9 e c :=
  matches_iff check_7dbe70dc532a_9 e c
example : tests check_7dbe70dc532a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
