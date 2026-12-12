import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第十条（节选）　业主在物业管理活动中享有以下权利：（一）提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议；（二）向业主委员会、物业服务企业提出建议或者质询；
列举前两项归类核对
-/
def check_d5f2004d02a6_10 : Rule :=
  ⟨"业主在物业管理活动中享有以下权利", .member, "提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议", "向业主委员会、物业服务企业提出建议或者质询"⟩
theorem rule_d5f2004d02a6_10 (e : Evidence) (i : Position) :
    review check_d5f2004d02a6_10 e i = .listed ↔
    e.applies check_d5f2004d02a6_10 i (words check_d5f2004d02a6_10 i) = .yes ∧
    e.fact check_d5f2004d02a6_10 i (words check_d5f2004d02a6_10 i) = .yes :=
  positive_iff check_d5f2004d02a6_10 e i
example : tests check_d5f2004d02a6_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第十一条（节选）　业主在物业管理活动中履行以下义务：（一）遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定；（二）遵守物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度；
列举前两项归类核对
-/
def check_d5f2004d02a6_11 : Rule :=
  ⟨"业主在物业管理活动中履行以下义务", .member, "遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定", "遵守物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度"⟩
theorem rule_d5f2004d02a6_11 (e : Evidence) (i : Position) :
    review check_d5f2004d02a6_11 e i = .listed ↔
    e.applies check_d5f2004d02a6_11 i (words check_d5f2004d02a6_11 i) = .yes ∧
    e.fact check_d5f2004d02a6_11 i (words check_d5f2004d02a6_11 i) = .yes :=
  positive_iff check_d5f2004d02a6_11 e i
example : tests check_d5f2004d02a6_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十三条（节选）　物业服务企业享有以下权利：（一）根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）依照有关规定和物业服务合同约定收取物业服务费用；
列举前两项归类核对
-/
def check_d5f2004d02a6_33 : Rule :=
  ⟨"物业服务企业享有以下权利", .member, "根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "依照有关规定和物业服务合同约定收取物业服务费用"⟩
theorem rule_d5f2004d02a6_33 (e : Evidence) (i : Position) :
    review check_d5f2004d02a6_33 e i = .listed ↔
    e.applies check_d5f2004d02a6_33 i (words check_d5f2004d02a6_33 i) = .yes ∧
    e.fact check_d5f2004d02a6_33 i (words check_d5f2004d02a6_33 i) = .yes :=
  positive_iff check_d5f2004d02a6_33 e i
example : tests check_d5f2004d02a6_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十一条（节选）　市场监督管理部门应当对下列住宅电梯实施重点监督检查：（一）近二年内发生过安全事故或者遭受过雷击、火灾、水灾等灾害影响的；（二）使用年限超过十五年的；
列举前两项分别核对
-/
def check_2f5904455293_21 : Rule :=
  ⟨"市场监督管理部门应当对下列住宅电梯实施重点监督检查", .must, "近二年内发生过安全事故或者遭受过雷击、火灾、水灾等灾害影响的", "使用年限超过十五年的"⟩
theorem rule_2f5904455293_21 (e : Evidence) (i : Position) :
    review check_2f5904455293_21 e i = .fulfilled ↔
    e.applies check_2f5904455293_21 i (words check_2f5904455293_21 i) = .yes ∧
    e.fact check_2f5904455293_21 i (words check_2f5904455293_21 i) = .yes :=
  positive_iff check_2f5904455293_21 e i
example : tests check_2f5904455293_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三条（节选）　居家养老服务主要包括下列内容：（一）日间照料、短期托养、助餐、助浴、助洁、助行、助医、代办等生活照料服务；（二）健康指导、卫生护理、康复辅助、体检、家庭病床等健康护理服务；
列举前两项归类核对
-/
def check_a25ae08e6792_3 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .member, "日间照料、短期托养、助餐、助浴、助洁、助行、助医、代办等生活照料服务", "健康指导、卫生护理、康复辅助、体检、家庭病床等健康护理服务"⟩
theorem rule_a25ae08e6792_3 (e : Evidence) (i : Position) :
    review check_a25ae08e6792_3 e i = .listed ↔
    e.applies check_a25ae08e6792_3 i (words check_a25ae08e6792_3 i) = .yes ∧
    e.fact check_a25ae08e6792_3 i (words check_a25ae08e6792_3 i) = .yes :=
  positive_iff check_a25ae08e6792_3 e i
example : tests check_a25ae08e6792_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
