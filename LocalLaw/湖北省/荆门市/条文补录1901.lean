import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第二十八条（节选）　鼓励职业学校、高等院校、研究机构与文化主管部门合作开展专题研究、学术交流、田野调查、信息采集、专业人才培训等活动，加强非物质文化遗产保护、保存工作。
政策表述与事项
-/
def check_06aadd6bd363_28 : Rule := ⟨"", [.encourage], .none, "职业学校、高等院校、研究机构与文化主管部门合作开展专题研究、学术交流、田野调查、信息采集、专业人才培训等活动，加强非物质文化遗产保护、保存工作"⟩
theorem rule_06aadd6bd363_28 (e : Evidence) (cs : List Claim) :
    review check_06aadd6bd363_28 e cs = .matchesText ↔ applies check_06aadd6bd363_28 e cs :=
  matches_iff check_06aadd6bd363_28 e cs
example : tests check_06aadd6bd363_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第二十九条（节选）　鼓励非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所，开展传承、传播活动。
政策表述与事项
-/
def check_06aadd6bd363_29 : Rule := ⟨"", [.encourage], .none, "非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所，开展传承、传播活动"⟩
theorem rule_06aadd6bd363_29 (e : Evidence) (cs : List Claim) :
    review check_06aadd6bd363_29 e cs = .matchesText ↔ applies check_06aadd6bd363_29 e cs :=
  matches_iff check_06aadd6bd363_29 e cs
example : tests check_06aadd6bd363_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第八条（节选）　鼓励单位和个人通过开展研究、捐助资金、捐献文物、提供服务等方式，依法参与屈家岭遗址保护工作。
政策表述与事项
-/
def check_7f8ef39a9961_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过开展研究、捐助资金、捐献文物、提供服务等方式，依法参与屈家岭遗址保护工作"⟩
theorem rule_7f8ef39a9961_8 (e : Evidence) (cs : List Claim) :
    review check_7f8ef39a9961_8 e cs = .matchesText ↔ applies check_7f8ef39a9961_8 e cs :=
  matches_iff check_7f8ef39a9961_8 e cs
example : tests check_7f8ef39a9961_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第九条（节选）　鼓励本市中小学校将屈家岭遗址保护常识纳入教育内容，并利用屈家岭考古遗址公园、屈家岭遗址博物馆等场所和设施，组织开展爱国主义、中华优秀传统文化等主题的研学实践教育活动。
政策表述与事项
-/
def check_7f8ef39a9961_9 : Rule := ⟨"", [.encourage], .none, "本市中小学校将屈家岭遗址保护常识纳入教育内容，并利用屈家岭考古遗址公园、屈家岭遗址博物馆等场所和设施，组织开展爱国主义、中华优秀传统文化等主题的研学实践教育活动"⟩
theorem rule_7f8ef39a9961_9 (e : Evidence) (cs : List Claim) :
    review check_7f8ef39a9961_9 e cs = .matchesText ↔ applies check_7f8ef39a9961_9 e cs :=
  matches_iff check_7f8ef39a9961_9 e cs
example : tests check_7f8ef39a9961_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十七条（节选）　鼓励、支持开展文明城市、文明村镇、文明单位、文明家庭、文明校园、文明社区等群众性精神文明创建活动，开展道德模范、身边好人等评选活动，发挥先进典型的示范引领作用。
政策表述与事项
-/
def check_9d27e3a0d5f8_27 : Rule := ⟨"", [.encourage, .support], .none, "开展文明城市、文明村镇、文明单位、文明家庭、文明校园、文明社区等群众性精神文明创建活动，开展道德模范、身边好人等评选活动，发挥先进典型的示范引领作用"⟩
theorem rule_9d27e3a0d5f8_27 (e : Evidence) (cs : List Claim) :
    review check_9d27e3a0d5f8_27 e cs = .matchesText ↔ applies check_9d27e3a0d5f8_27 e cs :=
  matches_iff check_9d27e3a0d5f8_27 e cs
example : tests check_9d27e3a0d5f8_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十一条（节选）　鼓励利用苏家垄遗址、出土文物及其研究成果，开展文艺创作，开发文博创意产品及相关衍生品。
政策表述与事项
-/
def check_4fc121543f21_21 : Rule := ⟨"", [.encourage], .none, "利用苏家垄遗址、出土文物及其研究成果，开展文艺创作，开发文博创意产品及相关衍生品"⟩
theorem rule_4fc121543f21_21 (e : Evidence) (cs : List Claim) :
    review check_4fc121543f21_21 e cs = .matchesText ↔ applies check_4fc121543f21_21 e cs :=
  matches_iff check_4fc121543f21_21 e cs
example : tests check_4fc121543f21_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十三条（节选）　鼓励荆门市中小学校将苏家垄遗址保护常识纳入教育内容，并利用苏家垄考古遗址公园、苏家垄遗址博物院等场所和设施，组织开展爱国主义、中华优秀传统文化等主题的研学实践教育活动。
政策表述与事项
-/
def check_4fc121543f21_23 : Rule := ⟨"", [.encourage], .none, "荆门市中小学校将苏家垄遗址保护常识纳入教育内容，并利用苏家垄考古遗址公园、苏家垄遗址博物院等场所和设施，组织开展爱国主义、中华优秀传统文化等主题的研学实践教育活动"⟩
theorem rule_4fc121543f21_23 (e : Evidence) (cs : List Claim) :
    review check_4fc121543f21_23 e cs = .matchesText ↔ applies check_4fc121543f21_23 e cs :=
  matches_iff check_4fc121543f21_23 e cs
example : tests check_4fc121543f21_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
