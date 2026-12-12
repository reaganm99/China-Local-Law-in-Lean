import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十四条（节选）　鼓励社会力量通过独资、合资、合作等方式，建设经营性体育设施。
政策表述与事项
-/
def check_b331c9de7f92_14 : Rule := ⟨"", [.encourage], .none, "社会力量通过独资、合资、合作等方式，建设经营性体育设施"⟩
theorem rule_b331c9de7f92_14 (e : Evidence) (cs : List Claim) :
    review check_b331c9de7f92_14 e cs = .matchesText ↔ applies check_b331c9de7f92_14 e cs :=
  matches_iff check_b331c9de7f92_14 e cs
example : tests check_b331c9de7f92_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十四条（节选）　鼓励和支持畜禽散养户采取种植和养殖相结合的方式，通过种植业消纳畜禽粪便、污水等废弃物，实现畜禽粪便、污水等废弃物就地就近资源化利用。
政策表述与事项
-/
def check_d2161f2e7789_34 : Rule := ⟨"", [.encourage, .support], .none, "畜禽散养户采取种植和养殖相结合的方式，通过种植业消纳畜禽粪便、污水等废弃物，实现畜禽粪便、污水等废弃物就地就近资源化利用"⟩
theorem rule_d2161f2e7789_34 (e : Evidence) (cs : List Claim) :
    review check_d2161f2e7789_34 e cs = .matchesText ↔ applies check_d2161f2e7789_34 e cs :=
  matches_iff check_d2161f2e7789_34 e cs
example : tests check_d2161f2e7789_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十七条（节选）　鼓励集中建设堆肥场，有效处理农村养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实行垃圾减量化、资源化利用。
政策表述与事项
-/
def check_d2161f2e7789_37 : Rule := ⟨"", [.encourage], .none, "集中建设堆肥场，有效处理农村养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实行垃圾减量化、资源化利用"⟩
theorem rule_d2161f2e7789_37 (e : Evidence) (cs : List Claim) :
    review check_d2161f2e7789_37 e cs = .matchesText ↔ applies check_d2161f2e7789_37 e cs :=
  matches_iff check_d2161f2e7789_37 e cs
example : tests check_d2161f2e7789_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第八条（节选）　鼓励采用先进的技术、标准、工艺、设备、材料和管理措施，通过绿色设计、绿色施工等方式，推进建筑垃圾源头减量。
政策表述与事项
-/
def check_c74753939a5b_8 : Rule := ⟨"", [.encourage], .none, "采用先进的技术、标准、工艺、设备、材料和管理措施，通过绿色设计、绿色施工等方式，推进建筑垃圾源头减量"⟩
theorem rule_c74753939a5b_8 (e : Evidence) (cs : List Claim) :
    review check_c74753939a5b_8 e cs = .matchesText ↔ applies check_c74753939a5b_8 e cs :=
  matches_iff check_c74753939a5b_8 e cs
example : tests check_c74753939a5b_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第二十八条（节选）　鼓励将工程渣土、工程泥浆、工程垃圾、拆除垃圾作为土地整理的填充材料，用于统筹场地平整、生态修复和边坡治理等项目的土石方需求。
政策表述与事项
-/
def check_c74753939a5b_28 : Rule := ⟨"", [.encourage], .none, "将工程渣土、工程泥浆、工程垃圾、拆除垃圾作为土地整理的填充材料，用于统筹场地平整、生态修复和边坡治理等项目的土石方需求"⟩
theorem rule_c74753939a5b_28 (e : Evidence) (cs : List Claim) :
    review check_c74753939a5b_28 e cs = .matchesText ↔ applies check_c74753939a5b_28 e cs :=
  matches_iff check_c74753939a5b_28 e cs
example : tests check_c74753939a5b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第六条（节选）　倡导、支持全社会践行绿色低碳生活方式，减少城市生活垃圾产生。
政策表述与事项
-/
def check_fd6de7a768f1_6 : Rule := ⟨"", [.advocate, .support], .none, "全社会践行绿色低碳生活方式，减少城市生活垃圾产生"⟩
theorem rule_fd6de7a768f1_6 (e : Evidence) (cs : List Claim) :
    review check_fd6de7a768f1_6 e cs = .matchesText ↔ applies check_fd6de7a768f1_6 e cs :=
  matches_iff check_fd6de7a768f1_6 e cs
example : tests check_fd6de7a768f1_6 =
    [.notStated, .matchesText, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十一条（节选）　鼓励企业事业单位、社会团体和户外广告设施经营管理单位在显著位置悬挂、张贴公益广告，利用电子屏、网站、公众号播出公益广告，褒扬和宣传文明行为。
政策表述与事项
-/
def check_f2d790909ac1_31 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体和户外广告设施经营管理单位在显著位置悬挂、张贴公益广告，利用电子屏、网站、公众号播出公益广告，褒扬和宣传文明行为"⟩
theorem rule_f2d790909ac1_31 (e : Evidence) (cs : List Claim) :
    review check_f2d790909ac1_31 e cs = .matchesText ↔ applies check_f2d790909ac1_31 e cs :=
  matches_iff check_f2d790909ac1_31 e cs
example : tests check_f2d790909ac1_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十二条（节选）　鼓励和支持国家机关、企业事业单位、社会团体和其他组织积极开展各种文明实践活动，并对文明行为进行表彰和奖励。
政策表述与事项
-/
def check_f2d790909ac1_32 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会团体和其他组织积极开展各种文明实践活动，并对文明行为进行表彰和奖励"⟩
theorem rule_f2d790909ac1_32 (e : Evidence) (cs : List Claim) :
    review check_f2d790909ac1_32 e cs = .matchesText ↔ applies check_f2d790909ac1_32 e cs :=
  matches_iff check_f2d790909ac1_32 e cs
example : tests check_f2d790909ac1_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十三条（节选）　鼓励企业事业单位在招聘工作人员时，按照国家、省有关规定优先录用、聘用道德模范、文明市民、优秀志愿者等文明行为先进人物。
政策表述与事项
-/
def check_f2d790909ac1_33 : Rule := ⟨"", [.encourage], .none, "企业事业单位在招聘工作人员时，按照国家、省有关规定优先录用、聘用道德模范、文明市民、优秀志愿者等文明行为先进人物"⟩
theorem rule_f2d790909ac1_33 (e : Evidence) (cs : List Claim) :
    review check_f2d790909ac1_33 e cs = .matchesText ↔ applies check_f2d790909ac1_33 e cs :=
  matches_iff check_f2d790909ac1_33 e cs
example : tests check_f2d790909ac1_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十五条（节选）　鼓励农村、社区在中华民族传统节日期间，开展丰富多彩的民俗活动，继承和弘扬优秀文化传统。
政策表述与事项
-/
def check_f2d790909ac1_35 : Rule := ⟨"", [.encourage], .none, "农村、社区在中华民族传统节日期间，开展丰富多彩的民俗活动，继承和弘扬优秀文化传统"⟩
theorem rule_f2d790909ac1_35 (e : Evidence) (cs : List Claim) :
    review check_f2d790909ac1_35 e cs = .matchesText ↔ applies check_f2d790909ac1_35 e cs :=
  matches_iff check_f2d790909ac1_35 e cs
example : tests check_f2d790909ac1_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第六条（节选）　鼓励、支持文物建筑消防科学研究和技术创新，推广使用远程监管、智能监控、安全用电、高效防火灭火、智能巡查等先进设施设备和技术。
政策表述与事项
-/
def check_ba257292c685_6 : Rule := ⟨"", [.encourage, .support], .none, "文物建筑消防科学研究和技术创新，推广使用远程监管、智能监控、安全用电、高效防火灭火、智能巡查等先进设施设备和技术"⟩
theorem rule_ba257292c685_6 (e : Evidence) (cs : List Claim) :
    review check_ba257292c685_6 e cs = .matchesText ↔ applies check_ba257292c685_6 e cs :=
  matches_iff check_ba257292c685_6 e cs
example : tests check_ba257292c685_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第六条（节选）　鼓励、引导社会力量参与旅游资源保护和开发。
政策表述与事项
-/
def check_02a3183be6c9_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量参与旅游资源保护和开发"⟩
theorem rule_02a3183be6c9_6 (e : Evidence) (cs : List Claim) :
    review check_02a3183be6c9_6 e cs = .matchesText ↔ applies check_02a3183be6c9_6 e cs :=
  matches_iff check_02a3183be6c9_6 e cs
example : tests check_02a3183be6c9_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十五条（节选）　鼓励和支持工艺美术工作者将红色文化元素融入工艺品的创作、设计和研发，推进红色文化资源与工艺美术产业融合发展。
政策表述与事项
-/
def check_91d93685b12e_25 : Rule := ⟨"", [.encourage, .support], .none, "工艺美术工作者将红色文化元素融入工艺品的创作、设计和研发，推进红色文化资源与工艺美术产业融合发展"⟩
theorem rule_91d93685b12e_25 (e : Evidence) (cs : List Claim) :
    review check_91d93685b12e_25 e cs = .matchesText ↔ applies check_91d93685b12e_25 e cs :=
  matches_iff check_91d93685b12e_25 e cs
example : tests check_91d93685b12e_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十条（节选）　鼓励和支持公共教育机构设立非物质文化遗产传承教学基地，开展非物质文化遗产知识普及。
政策表述与事项
-/
def check_b15b918371c3_20 : Rule := ⟨"", [.encourage, .support], .none, "公共教育机构设立非物质文化遗产传承教学基地，开展非物质文化遗产知识普及"⟩
theorem rule_b15b918371c3_20 (e : Evidence) (cs : List Claim) :
    review check_b15b918371c3_20 e cs = .matchesText ↔ applies check_b15b918371c3_20 e cs :=
  matches_iff check_b15b918371c3_20 e cs
example : tests check_b15b918371c3_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十一条（节选）　鼓励和支持非物质文化遗产代表性项目单位和其他组织设立展示场所和传承基地，传承非物质文化遗产。
政策表述与事项
-/
def check_b15b918371c3_21 : Rule := ⟨"", [.encourage, .support], .none, "非物质文化遗产代表性项目单位和其他组织设立展示场所和传承基地，传承非物质文化遗产"⟩
theorem rule_b15b918371c3_21 (e : Evidence) (cs : List Claim) :
    review check_b15b918371c3_21 e cs = .matchesText ↔ applies check_b15b918371c3_21 e cs :=
  matches_iff check_b15b918371c3_21 e cs
example : tests check_b15b918371c3_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
