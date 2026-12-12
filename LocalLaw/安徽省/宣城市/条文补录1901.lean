import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第十五条（节选）　鼓励原住村民在原址居住，促进村落原有形态、生活方式的传承延续。
政策表述与事项
-/
def check_e9ff96859dd0_15 : Rule := ⟨"", [.encourage], .none, "原住村民在原址居住，促进村落原有形态、生活方式的传承延续"⟩
theorem rule_e9ff96859dd0_15 (e : Evidence) (cs : List Claim) :
    review check_e9ff96859dd0_15 e cs = .matchesText ↔ applies check_e9ff96859dd0_15 e cs :=
  matches_iff check_e9ff96859dd0_15 e cs
example : tests check_e9ff96859dd0_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十二条（节选）　鼓励村民开展传统民俗文化活动，推动传统村落非物质文化遗产活态传承、保护和开发利用。
政策表述与事项
-/
def check_e9ff96859dd0_22 : Rule := ⟨"", [.encourage], .none, "村民开展传统民俗文化活动，推动传统村落非物质文化遗产活态传承、保护和开发利用"⟩
theorem rule_e9ff96859dd0_22 (e : Evidence) (cs : List Claim) :
    review check_e9ff96859dd0_22 e cs = .matchesText ↔ applies check_e9ff96859dd0_22 e cs :=
  matches_iff check_e9ff96859dd0_22 e cs
example : tests check_e9ff96859dd0_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第二十二条（节选）　鼓励利用屋面、坡面、阳台、桥体、墙体等立体空间，发展垂直绿化，增加绿量。
政策表述与事项
-/
def check_48202f8019e7_22 : Rule := ⟨"", [.encourage], .none, "利用屋面、坡面、阳台、桥体、墙体等立体空间，发展垂直绿化，增加绿量"⟩
theorem rule_48202f8019e7_22 (e : Evidence) (cs : List Claim) :
    review check_48202f8019e7_22 e cs = .matchesText ↔ applies check_48202f8019e7_22 e cs :=
  matches_iff check_48202f8019e7_22 e cs
example : tests check_48202f8019e7_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十二条（节选）　鼓励、支持居家养老服务机构投保雇主责任险和养老责任险，扩大居家养老服务机构综合责任保险覆盖范围。
政策表述与事项
-/
def check_045075261cb0_22 : Rule := ⟨"", [.encourage, .support], .none, "居家养老服务机构投保雇主责任险和养老责任险，扩大居家养老服务机构综合责任保险覆盖范围"⟩
theorem rule_045075261cb0_22 (e : Evidence) (cs : List Claim) :
    review check_045075261cb0_22 e cs = .matchesText ↔ applies check_045075261cb0_22 e cs :=
  matches_iff check_045075261cb0_22 e cs
example : tests check_045075261cb0_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
政策表述与事项
-/
def check_ee2f43aacf4d_20 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_ee2f43aacf4d_20 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_20 e cs = .matchesText ↔ applies check_ee2f43aacf4d_20 e cs :=
  matches_iff check_ee2f43aacf4d_20 e cs
example : tests check_ee2f43aacf4d_20 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十一条（节选）　鼓励单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对空巢老人、失独家庭、残疾人、留守妇女和儿童以及外来务工人员的未成年子女等社会群体提供帮助。
政策表述与事项
-/
def check_ee2f43aacf4d_21 : Rule := ⟨"", [.encourage], .none, "单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对空巢老人、失独家庭、残疾人、留守妇女和儿童以及外来务工人员的未成年子女等社会群体提供帮助"⟩
theorem rule_ee2f43aacf4d_21 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_21 e cs = .matchesText ↔ applies check_ee2f43aacf4d_21 e cs :=
  matches_iff check_ee2f43aacf4d_21 e cs
example : tests check_ee2f43aacf4d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十七条（节选）　鼓励单位和个人依法发起、组建文明行为促进社会组织，动员社会力量共同参与精神文明建设。
政策表述与事项
-/
def check_ee2f43aacf4d_27 : Rule := ⟨"", [.encourage], .none, "单位和个人依法发起、组建文明行为促进社会组织，动员社会力量共同参与精神文明建设"⟩
theorem rule_ee2f43aacf4d_27 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_27 e cs = .matchesText ↔ applies check_ee2f43aacf4d_27 e cs :=
  matches_iff check_ee2f43aacf4d_27 e cs
example : tests check_ee2f43aacf4d_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十九条（节选）　鼓励用人单位在招聘时，同等条件下优先录用获得县级以上表彰的道德模范、身边好人、优秀志愿者、文明市民等文明行为先进人物。
政策表述与事项
-/
def check_ee2f43aacf4d_29 : Rule := ⟨"", [.encourage], .none, "用人单位在招聘时，同等条件下优先录用获得县级以上表彰的道德模范、身边好人、优秀志愿者、文明市民等文明行为先进人物"⟩
theorem rule_ee2f43aacf4d_29 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_29 e cs = .matchesText ↔ applies check_ee2f43aacf4d_29 e cs :=
  matches_iff check_ee2f43aacf4d_29 e cs
example : tests check_ee2f43aacf4d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十三条（节选）　鼓励成立村（居）民议事会、道德评议会、红白理事会、禁赌禁毒协会等组织，并充分发挥作用。
政策表述与事项
-/
def check_ee2f43aacf4d_33 : Rule := ⟨"", [.encourage], .none, "成立村（居）民议事会、道德评议会、红白理事会、禁赌禁毒协会等组织，并充分发挥作用"⟩
theorem rule_ee2f43aacf4d_33 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_33 e cs = .matchesText ↔ applies check_ee2f43aacf4d_33 e cs :=
  matches_iff check_ee2f43aacf4d_33 e cs
example : tests check_ee2f43aacf4d_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十四条（节选）　鼓励业主通过共同制定管理规约等形式，约定物业管理区域内文明行为管理的权利和义务，由业主共同遵守。
政策表述与事项
-/
def check_ee2f43aacf4d_34 : Rule := ⟨"", [.encourage], .none, "业主通过共同制定管理规约等形式，约定物业管理区域内文明行为管理的权利和义务，由业主共同遵守"⟩
theorem rule_ee2f43aacf4d_34 (e : Evidence) (cs : List Claim) :
    review check_ee2f43aacf4d_34 e cs = .matchesText ↔ applies check_ee2f43aacf4d_34 e cs :=
  matches_iff check_ee2f43aacf4d_34 e cs
example : tests check_ee2f43aacf4d_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第七条（节选）　鼓励成立民宿行业协会，发挥行业自律和专业服务功能。
政策表述与事项
-/
def check_ceaa559ef4f6_7 : Rule := ⟨"", [.encourage], .none, "成立民宿行业协会，发挥行业自律和专业服务功能"⟩
theorem rule_ceaa559ef4f6_7 (e : Evidence) (cs : List Claim) :
    review check_ceaa559ef4f6_7 e cs = .matchesText ↔ applies check_ceaa559ef4f6_7 e cs :=
  matches_iff check_ceaa559ef4f6_7 e cs
example : tests check_ceaa559ef4f6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十条（节选）　鼓励宣纸生产企业建立完善激励机制，对代表性传承人、宣纸工匠等对宣纸及其主要生产工具制作技艺传承工作做出突出贡献的人员，给予职业津贴等福利待遇。
政策表述与事项
-/
def check_408092141103_20 : Rule := ⟨"", [.encourage], .none, "宣纸生产企业建立完善激励机制，对代表性传承人、宣纸工匠等对宣纸及其主要生产工具制作技艺传承工作做出突出贡献的人员，给予职业津贴等福利待遇"⟩
theorem rule_408092141103_20 (e : Evidence) (cs : List Claim) :
    review check_408092141103_20 e cs = .matchesText ↔ applies check_408092141103_20 e cs :=
  matches_iff check_408092141103_20 e cs
example : tests check_408092141103_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十三条（节选）　鼓励和支持新闻媒体、宣纸生产经营者和社会各界宣传宣纸文化，扩大宣纸知名度，提升宣纸产品形象。
政策表述与事项
-/
def check_408092141103_23 : Rule := ⟨"", [.encourage, .support], .none, "新闻媒体、宣纸生产经营者和社会各界宣传宣纸文化，扩大宣纸知名度，提升宣纸产品形象"⟩
theorem rule_408092141103_23 (e : Evidence) (cs : List Claim) :
    review check_408092141103_23 e cs = .matchesText ↔ applies check_408092141103_23 e cs :=
  matches_iff check_408092141103_23 e cs
example : tests check_408092141103_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十八条（节选）　鼓励和支持宣纸检验检测及科研机构建设，为宣纸生产企业提供公共技术平台，帮助宣纸生产企业提高产品技术水平。
政策表述与事项
-/
def check_408092141103_28 : Rule := ⟨"", [.encourage, .support], .none, "宣纸检验检测及科研机构建设，为宣纸生产企业提供公共技术平台，帮助宣纸生产企业提高产品技术水平"⟩
theorem rule_408092141103_28 (e : Evidence) (cs : List Claim) :
    review check_408092141103_28 e cs = .matchesText ↔ applies check_408092141103_28 e cs :=
  matches_iff check_408092141103_28 e cs
example : tests check_408092141103_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
