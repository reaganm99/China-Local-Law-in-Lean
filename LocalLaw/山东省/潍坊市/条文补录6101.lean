import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第八条（节选）　市12345热线工作机构负责全市12345热线工作的指导、协调、监督、考核，履行下列职责：（一）拟订12345热线工作发展规划和年度计划；（二）受理、转办、督办热线事项；
列举前两项归类核对
-/
def check_fd39b590c43e_8 : Rule :=
  ⟨"市12345热线工作机构负责全市12345热线工作的指导、协调、监督、考核，履行下列职责", .member, "拟订12345热线工作发展规划和年度计划", "受理、转办、督办热线事项"⟩
theorem rule_fd39b590c43e_8 (e : Evidence) (i : Position) :
    review check_fd39b590c43e_8 e i = .listed ↔
    e.applies check_fd39b590c43e_8 i (words check_fd39b590c43e_8 i) = .yes ∧
    e.fact check_fd39b590c43e_8 i (words check_fd39b590c43e_8 i) = .yes :=
  positive_iff check_fd39b590c43e_8 e i
example : tests check_fd39b590c43e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十条（节选）　历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段的保护责任人应当按照保护规划和下列要求履行保护责任：（一）保持传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，发现危害历史文化遗产行为及时制止，依法处理或者告知相关行政管理部门；
列举前两项分别核对
-/
def check_25ca18dd5896_20 : Rule :=
  ⟨"历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段的保护责任人应当按照保护规划和下列要求履行保护责任", .must, "保持传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，发现危害历史文化遗产行为及时制止，依法处理或者告知相关行政管理部门"⟩
theorem rule_25ca18dd5896_20 (e : Evidence) (i : Position) :
    review check_25ca18dd5896_20 e i = .fulfilled ↔
    e.applies check_25ca18dd5896_20 i (words check_25ca18dd5896_20 i) = .yes ∧
    e.fact check_25ca18dd5896_20 i (words check_25ca18dd5896_20 i) = .yes :=
  positive_iff check_25ca18dd5896_20 e i
example : tests check_25ca18dd5896_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十六条（节选）　审查内容包括：（一）绿地面积是否符合规定标准；（二）绿地布局是否合理；
列举前两项归类核对
-/
def check_4dd4e4997210_16 : Rule :=
  ⟨"审查内容包括", .member, "绿地面积是否符合规定标准", "绿地布局是否合理"⟩
theorem rule_4dd4e4997210_16 (e : Evidence) (i : Position) :
    review check_4dd4e4997210_16 e i = .listed ↔
    e.applies check_4dd4e4997210_16 i (words check_4dd4e4997210_16 i) = .yes ∧
    e.fact check_4dd4e4997210_16 i (words check_4dd4e4997210_16 i) = .yes :=
  positive_iff check_4dd4e4997210_16 e i
example : tests check_4dd4e4997210_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
