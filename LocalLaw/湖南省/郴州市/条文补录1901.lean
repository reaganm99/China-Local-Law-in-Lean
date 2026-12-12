import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第八条（节选）　鼓励公民、法人或者其他组织通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，参与历史文化名城、名镇、名村保护和利用工作。
政策表述与事项
-/
def check_4b5aa0d8d87f_8 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，参与历史文化名城、名镇、名村保护和利用工作"⟩
theorem rule_4b5aa0d8d87f_8 (e : Evidence) (cs : List Claim) :
    review check_4b5aa0d8d87f_8 e cs = .matchesText ↔ applies check_4b5aa0d8d87f_8 e cs :=
  matches_iff check_4b5aa0d8d87f_8 e cs
example : tests check_4b5aa0d8d87f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第五条（节选）　鼓励农贸市场开办者、场内经营者依法成立、加入行业组织，加强行业自律，促进行业规范有序发展。
政策表述与事项
-/
def check_c4557adc36ee_5 : Rule := ⟨"", [.encourage], .none, "农贸市场开办者、场内经营者依法成立、加入行业组织，加强行业自律，促进行业规范有序发展"⟩
theorem rule_c4557adc36ee_5 (e : Evidence) (cs : List Claim) :
    review check_c4557adc36ee_5 e cs = .matchesText ↔ applies check_c4557adc36ee_5 e cs :=
  matches_iff check_c4557adc36ee_5 e cs
example : tests check_c4557adc36ee_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十六条（节选）　支持有老年人居住的多层住宅优先加装电梯，并按规定给予补贴。
政策表述与事项
-/
def check_422c45febc0c_16 : Rule := ⟨"", [.support], .none, "有老年人居住的多层住宅优先加装电梯，并按规定给予补贴"⟩
theorem rule_422c45febc0c_16 (e : Evidence) (cs : List Claim) :
    review check_422c45febc0c_16 e cs = .matchesText ↔ applies check_422c45febc0c_16 e cs :=
  matches_iff check_422c45febc0c_16 e cs
example : tests check_422c45febc0c_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十八条（节选）　支持有条件的公立医疗机构转型为老年康复护理机构，做好老年慢性病防治、医疗救助和康复护理等相关工作。
政策表述与资格
-/
def check_422c45febc0c_18 : Rule := ⟨"", [.support], .qualification "有条件的", "公立医疗机构转型为老年康复护理机构，做好老年慢性病防治、医疗救助和康复护理等相关工作"⟩
theorem rule_422c45febc0c_18 (e : Evidence) (cs : List Claim) :
    review check_422c45febc0c_18 e cs = .matchesText ↔ applies check_422c45febc0c_18 e cs :=
  matches_iff check_422c45febc0c_18 e cs
example : tests check_422c45febc0c_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十九条（节选）　鼓励和支持养老机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_422c45febc0c_19 : Rule := ⟨"", [.encourage, .support], .none, "养老机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务"⟩
theorem rule_422c45febc0c_19 (e : Evidence) (cs : List Claim) :
    review check_422c45febc0c_19 e cs = .matchesText ↔ applies check_422c45febc0c_19 e cs :=
  matches_iff check_422c45febc0c_19 e cs
example : tests check_422c45febc0c_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
