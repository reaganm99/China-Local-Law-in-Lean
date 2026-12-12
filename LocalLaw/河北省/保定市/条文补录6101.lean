import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十六条（节选）　档案包括下列资料：（一）普查获取的资料；（二）有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等；
列举前两项归类核对
-/
def check_58cdca8ade8f_16 : Rule :=
  ⟨"档案包括下列资料", .member, "普查获取的资料", "有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等"⟩
theorem rule_58cdca8ade8f_16 (e : Evidence) (i : Position) :
    review check_58cdca8ade8f_16 e i = .listed ↔
    e.applies check_58cdca8ade8f_16 i (words check_58cdca8ade8f_16 i) = .yes ∧
    e.fact check_58cdca8ade8f_16 i (words check_58cdca8ade8f_16 i) = .yes :=
  positive_iff check_58cdca8ade8f_16 e i
example : tests check_58cdca8ade8f_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十六条（节选）　历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区的保护责任人应当按照保护规划和下列要求履行保护责任：（一）保护传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时制止危害保护对象的行为，并告知相关管理部门；
列举前两项分别核对
-/
def check_58cdca8ade8f_26 : Rule :=
  ⟨"历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区的保护责任人应当按照保护规划和下列要求履行保护责任", .must, "保护传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，及时制止危害保护对象的行为，并告知相关管理部门"⟩
theorem rule_58cdca8ade8f_26 (e : Evidence) (i : Position) :
    review check_58cdca8ade8f_26 e i = .fulfilled ↔
    e.applies check_58cdca8ade8f_26 i (words check_58cdca8ade8f_26 i) = .yes ∧
    e.fact check_58cdca8ade8f_26 i (words check_58cdca8ade8f_26 i) = .yes :=
  positive_iff check_58cdca8ade8f_26 e i
example : tests check_58cdca8ade8f_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十条（节选）　审查内容包括：（一）绿地面积是否符合规定标准；（二）绿地布局是否合理；
列举前两项归类核对
-/
def check_c0c1300d0bb2_20 : Rule :=
  ⟨"审查内容包括", .member, "绿地面积是否符合规定标准", "绿地布局是否合理"⟩
theorem rule_c0c1300d0bb2_20 (e : Evidence) (i : Position) :
    review check_c0c1300d0bb2_20 e i = .listed ↔
    e.applies check_c0c1300d0bb2_20 i (words check_c0c1300d0bb2_20 i) = .yes ∧
    e.fact check_c0c1300d0bb2_20 i (words check_c0c1300d0bb2_20 i) = .yes :=
  positive_iff check_c0c1300d0bb2_20 e i
example : tests check_c0c1300d0bb2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第九条（节选）　在维护公共场所秩序方面，应当遵守下列文明行为规范：（一）着装整洁得体，言行举止文明；（二）等候服务依次排队，有序礼让。
列举前两项分别核对
-/
def check_2d968b67fcb9_9 : Rule :=
  ⟨"在维护公共场所秩序方面，应当遵守下列文明行为规范", .must, "着装整洁得体，言行举止文明", "等候服务依次排队，有序礼让"⟩
theorem rule_2d968b67fcb9_9 (e : Evidence) (i : Position) :
    review check_2d968b67fcb9_9 e i = .fulfilled ↔
    e.applies check_2d968b67fcb9_9 i (words check_2d968b67fcb9_9 i) = .yes ∧
    e.fact check_2d968b67fcb9_9 i (words check_2d968b67fcb9_9 i) = .yes :=
  positive_iff check_2d968b67fcb9_9 e i
example : tests check_2d968b67fcb9_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第七条（节选）　禁牧的区域包括下列范围：（一）特种用途林地、防护林地、幼林地、未成林造林地及其按照相关法规、规划实施退耕还林、封山育林的区域；（二）自然保护区、重要湿地、森林公园、地质公园、风景名胜区等重要生态功能区；
列举前两项归类核对
-/
def check_c6b513582776_7 : Rule :=
  ⟨"禁牧的区域包括下列范围", .member, "特种用途林地、防护林地、幼林地、未成林造林地及其按照相关法规、规划实施退耕还林、封山育林的区域", "自然保护区、重要湿地、森林公园、地质公园、风景名胜区等重要生态功能区"⟩
theorem rule_c6b513582776_7 (e : Evidence) (i : Position) :
    review check_c6b513582776_7 e i = .listed ↔
    e.applies check_c6b513582776_7 i (words check_c6b513582776_7 i) = .yes ∧
    e.fact check_c6b513582776_7 i (words check_c6b513582776_7 i) = .yes :=
  positive_iff check_c6b513582776_7 e i
example : tests check_c6b513582776_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第十五条（节选）　禁牧管护人员的主要职责包括：（一）宣传禁牧的法律、法规及政策；（二）巡逻管护；
列举前两项归类核对
-/
def check_c6b513582776_15 : Rule :=
  ⟨"禁牧管护人员的主要职责包括", .member, "宣传禁牧的法律、法规及政策", "巡逻管护"⟩
theorem rule_c6b513582776_15 (e : Evidence) (i : Position) :
    review check_c6b513582776_15 e i = .listed ↔
    e.applies check_c6b513582776_15 i (words check_c6b513582776_15 i) = .yes ∧
    e.fact check_c6b513582776_15 i (words check_c6b513582776_15 i) = .yes :=
  positive_iff check_c6b513582776_15 e i
example : tests check_c6b513582776_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
