import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第六条（节选）　鼓励单位和个人开展供热科学技术研究，推广先进供热节能环保技术，促进供热智能化、信息化建设，提高供热科学技术和管理水平。
政策表述与事项
-/
def check_6b3f4aedbbce_6 : Rule := ⟨"", [.encourage], .none, "单位和个人开展供热科学技术研究，推广先进供热节能环保技术，促进供热智能化、信息化建设，提高供热科学技术和管理水平"⟩
theorem rule_6b3f4aedbbce_6 (e : Evidence) (cs : List Claim) :
    review check_6b3f4aedbbce_6 e cs = .matchesText ↔ applies check_6b3f4aedbbce_6 e cs :=
  matches_iff check_6b3f4aedbbce_6 e cs
example : tests check_6b3f4aedbbce_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第七条（节选）　鼓励经营主体通过投资、建设、运营城市更新项目等方式参与城市更新活动，依法保障其合法权益。
政策表述与事项
-/
def check_cf8fad24ff9a_7 : Rule := ⟨"", [.encourage], .none, "经营主体通过投资、建设、运营城市更新项目等方式参与城市更新活动，依法保障其合法权益"⟩
theorem rule_cf8fad24ff9a_7 (e : Evidence) (cs : List Claim) :
    review check_cf8fad24ff9a_7 e cs = .matchesText ↔ applies check_cf8fad24ff9a_7 e cs :=
  matches_iff check_cf8fad24ff9a_7 e cs
example : tests check_cf8fad24ff9a_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十九条（节选）　鼓励地方金融机构创新金融产品与服务，满足城市更新项目融资需求。
政策表述与事项
-/
def check_cf8fad24ff9a_29 : Rule := ⟨"", [.encourage], .none, "地方金融机构创新金融产品与服务，满足城市更新项目融资需求"⟩
theorem rule_cf8fad24ff9a_29 (e : Evidence) (cs : List Claim) :
    review check_cf8fad24ff9a_29 e cs = .matchesText ↔ applies check_cf8fad24ff9a_29 e cs :=
  matches_iff check_cf8fad24ff9a_29 e cs
example : tests check_cf8fad24ff9a_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_794d13e6434f_10 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_794d13e6434f_10 (e : Evidence) (cs : List Claim) :
    review check_794d13e6434f_10 e cs = .matchesText ↔ applies check_794d13e6434f_10 e cs :=
  matches_iff check_794d13e6434f_10 e cs
example : tests check_794d13e6434f_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十三条（节选）　鼓励社区卫生服务中心、乡镇卫生院等医疗机构以及具备服务能力的居家养老服务机构，为失能老年人提供长期照护服务。
政策表述与事项
-/
def check_794d13e6434f_23 : Rule := ⟨"", [.encourage], .none, "社区卫生服务中心、乡镇卫生院等医疗机构以及具备服务能力的居家养老服务机构，为失能老年人提供长期照护服务"⟩
theorem rule_794d13e6434f_23 (e : Evidence) (cs : List Claim) :
    review check_794d13e6434f_23 e cs = .matchesText ↔ applies check_794d13e6434f_23 e cs :=
  matches_iff check_794d13e6434f_23 e cs
example : tests check_794d13e6434f_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十四条（节选）　鼓励和支持居家养老服务机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_794d13e6434f_24 : Rule := ⟨"", [.encourage, .support], .none, "居家养老服务机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务"⟩
theorem rule_794d13e6434f_24 (e : Evidence) (cs : List Claim) :
    review check_794d13e6434f_24 e cs = .matchesText ↔ applies check_794d13e6434f_24 e cs :=
  matches_iff check_794d13e6434f_24 e cs
example : tests check_794d13e6434f_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第二十三条（节选）　鼓励有条件的场所和单位设立爱心服务点，配备自动体外除颤仪等急救设备，为需要帮助的公民提供便利服务。
政策表述与资格
-/
def check_6dfdd79723ff_23 : Rule := ⟨"", [.encourage], .qualification "有条件的", "场所和单位设立爱心服务点，配备自动体外除颤仪等急救设备，为需要帮助的公民提供便利服务"⟩
theorem rule_6dfdd79723ff_23 (e : Evidence) (cs : List Claim) :
    review check_6dfdd79723ff_23 e cs = .matchesText ↔ applies check_6dfdd79723ff_23 e cs :=
  matches_iff check_6dfdd79723ff_23 e cs
example : tests check_6dfdd79723ff_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
