import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第九条（节选）　鼓励和支持农村集体经济组织及其依法出资设立或者参与设立的公司、农民专业合作社等市场主体，依法参与改善农村人居环境项目，吸纳农民承接当地农村人居环境改善和后续管护工作。
政策表述与事项
-/
def check_6b618fdf92f3_9 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织及其依法出资设立或者参与设立的公司、农民专业合作社等市场主体，依法参与改善农村人居环境项目，吸纳农民承接当地农村人居环境改善和后续管护工作"⟩
theorem rule_6b618fdf92f3_9 (e : Evidence) (cs : List Claim) :
    review check_6b618fdf92f3_9 e cs = .matchesText ↔ applies check_6b618fdf92f3_9 e cs :=
  matches_iff check_6b618fdf92f3_9 e cs
example : tests check_6b618fdf92f3_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十二条（节选）　鼓励企业事业单位、社会组织和个人开展农村人居环境治理的相关科学技术研究，推广、应用先进技术，提高农村人居环境治理水平。
政策表述与事项
-/
def check_6b618fdf92f3_12 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织和个人开展农村人居环境治理的相关科学技术研究，推广、应用先进技术，提高农村人居环境治理水平"⟩
theorem rule_6b618fdf92f3_12 (e : Evidence) (cs : List Claim) :
    review check_6b618fdf92f3_12 e cs = .matchesText ↔ applies check_6b618fdf92f3_12 e cs :=
  matches_iff check_6b618fdf92f3_12 e cs
example : tests check_6b618fdf92f3_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第七条（节选）　鼓励单位、个人以及其他组织通过捐赠、资助、投资、提供技术服务等方式，依法参与对历史建筑和历史文化街区的保护。
政策表述与事项
-/
def check_08d775fd3901_7 : Rule := ⟨"", [.encourage], .none, "单位、个人以及其他组织通过捐赠、资助、投资、提供技术服务等方式，依法参与对历史建筑和历史文化街区的保护"⟩
theorem rule_08d775fd3901_7 (e : Evidence) (cs : List Claim) :
    review check_08d775fd3901_7 e cs = .matchesText ↔ applies check_08d775fd3901_7 e cs :=
  matches_iff check_08d775fd3901_7 e cs
example : tests check_08d775fd3901_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十六条（节选）　鼓励依托历史文化遗址建设旅游景区、主题研学基地，开展文化产业和旅游产业融合发展园区建设。
政策表述与事项
-/
def check_c2bddb678f07_26 : Rule := ⟨"", [.encourage], .none, "依托历史文化遗址建设旅游景区、主题研学基地，开展文化产业和旅游产业融合发展园区建设"⟩
theorem rule_c2bddb678f07_26 (e : Evidence) (cs : List Claim) :
    review check_c2bddb678f07_26 e cs = .matchesText ↔ applies check_c2bddb678f07_26 e cs :=
  matches_iff check_c2bddb678f07_26 e cs
example : tests check_c2bddb678f07_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十八条（节选）　鼓励单位、个人和其他组织通过捐赠、资助、投资、提供技术服务等方式，依法参与历史文化遗址的传承与利用。
政策表述与事项
-/
def check_c2bddb678f07_28 : Rule := ⟨"", [.encourage], .none, "单位、个人和其他组织通过捐赠、资助、投资、提供技术服务等方式，依法参与历史文化遗址的传承与利用"⟩
theorem rule_c2bddb678f07_28 (e : Evidence) (cs : List Claim) :
    review check_c2bddb678f07_28 e cs = .matchesText ↔ applies check_c2bddb678f07_28 e cs :=
  matches_iff check_c2bddb678f07_28 e cs
example : tests check_c2bddb678f07_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十四条（节选）　鼓励企业事业单位和其他生产经营者进行技术改造，采用资源利用率高以及污染物产生量少的清洁生产技术、工艺和设备，减少或者避免水污染物的产生和排放。
政策表述与事项
-/
def check_958467b713fd_14 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他生产经营者进行技术改造，采用资源利用率高以及污染物产生量少的清洁生产技术、工艺和设备，减少或者避免水污染物的产生和排放"⟩
theorem rule_958467b713fd_14 (e : Evidence) (cs : List Claim) :
    review check_958467b713fd_14 e cs = .matchesText ↔ applies check_958467b713fd_14 e cs :=
  matches_iff check_958467b713fd_14 e cs
example : tests check_958467b713fd_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十二条（节选）　鼓励和支持运行维护责任人利用智能化手段，对海绵城市设施进行监测评估。
政策表述与事项
-/
def check_660871b695af_22 : Rule := ⟨"", [.encourage, .support], .none, "运行维护责任人利用智能化手段，对海绵城市设施进行监测评估"⟩
theorem rule_660871b695af_22 (e : Evidence) (cs : List Claim) :
    review check_660871b695af_22 e cs = .matchesText ↔ applies check_660871b695af_22 e cs :=
  matches_iff check_660871b695af_22 e cs
example : tests check_660871b695af_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三条（节选）　鼓励社区内的机关、企事业单位、社区社会组织、社区志愿者等依法参与物业管理活动，共同构建和谐社区。
政策表述与事项
-/
def check_f64256987074_3 : Rule := ⟨"", [.encourage], .none, "社区内的机关、企事业单位、社区社会组织、社区志愿者等依法参与物业管理活动，共同构建和谐社区"⟩
theorem rule_f64256987074_3 (e : Evidence) (cs : List Claim) :
    review check_f64256987074_3 e cs = .matchesText ↔ applies check_f64256987074_3 e cs :=
  matches_iff check_f64256987074_3 e cs
example : tests check_f64256987074_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十一条（节选）　鼓励居民委员会根据居民兴趣爱好，组织开展音乐、舞蹈、绘画、书法、健身等文体活动。
政策表述与事项
-/
def check_e431ec3760cc_21 : Rule := ⟨"", [.encourage], .none, "居民委员会根据居民兴趣爱好，组织开展音乐、舞蹈、绘画、书法、健身等文体活动"⟩
theorem rule_e431ec3760cc_21 (e : Evidence) (cs : List Claim) :
    review check_e431ec3760cc_21 e cs = .matchesText ↔ applies check_e431ec3760cc_21 e cs :=
  matches_iff check_e431ec3760cc_21 e cs
example : tests check_e431ec3760cc_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
