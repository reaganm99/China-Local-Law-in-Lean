import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十一条（节选）　业主在物业管理活动中享有以下权利：（一）提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议；（二）向业主委员会和物业服务企业提出建议或者质询；
列举前两项归类核对
-/
def check_dab41733de86_11 : Rule :=
  ⟨"业主在物业管理活动中享有以下权利", .member, "提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议", "向业主委员会和物业服务企业提出建议或者质询"⟩
theorem rule_dab41733de86_11 (e : Evidence) (i : Position) :
    review check_dab41733de86_11 e i = .listed ↔
    e.applies check_dab41733de86_11 i (words check_dab41733de86_11 i) = .yes ∧
    e.fact check_dab41733de86_11 i (words check_dab41733de86_11 i) = .yes :=
  positive_iff check_dab41733de86_11 e i
example : tests check_dab41733de86_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十六条（节选）　业主共有资金主要包括：（一）共有物业收益；（二）业主依据管理规约或者业主大会决定分摊的费用；
列举前两项归类核对
-/
def check_dab41733de86_16 : Rule :=
  ⟨"业主共有资金主要包括", .member, "共有物业收益", "业主依据管理规约或者业主大会决定分摊的费用"⟩
theorem rule_dab41733de86_16 (e : Evidence) (i : Position) :
    review check_dab41733de86_16 e i = .listed ↔
    e.applies check_dab41733de86_16 i (words check_dab41733de86_16 i) = .yes ∧
    e.fact check_dab41733de86_16 i (words check_dab41733de86_16 i) = .yes :=
  positive_iff check_dab41733de86_16 e i
example : tests check_dab41733de86_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十条（节选）　公民应当遵守旅游文明行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰，不侮辱、诋毁历史文化名人和英雄烈士；（二）服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动；
列举前两项分别核对
-/
def check_ee2f43aacf4d_10 : Rule :=
  ⟨"公民应当遵守旅游文明行为规范", .must, "尊重当地风俗习惯、文化传统和宗教信仰，不侮辱、诋毁历史文化名人和英雄烈士", "服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动"⟩
theorem rule_ee2f43aacf4d_10 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_10 e i = .fulfilled ↔
    e.applies check_ee2f43aacf4d_10 i (words check_ee2f43aacf4d_10 i) = .yes ∧
    e.fact check_ee2f43aacf4d_10 i (words check_ee2f43aacf4d_10 i) = .yes :=
  positive_iff check_ee2f43aacf4d_10 e i
example : tests check_ee2f43aacf4d_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十一条（节选）　公民应当遵守商业文明行为规范：（一）诚信经营，不误导或者强制消费者交易，不销售假冒伪劣商品，不侵害消费者合法权益；（二）不违反规定摆摊设点，不出店经营，保持门前整洁卫生；
列举前两项分别核对
-/
def check_ee2f43aacf4d_11 : Rule :=
  ⟨"公民应当遵守商业文明行为规范", .must, "诚信经营，不误导或者强制消费者交易，不销售假冒伪劣商品，不侵害消费者合法权益", "不违反规定摆摊设点，不出店经营，保持门前整洁卫生"⟩
theorem rule_ee2f43aacf4d_11 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_11 e i = .fulfilled ↔
    e.applies check_ee2f43aacf4d_11 i (words check_ee2f43aacf4d_11 i) = .yes ∧
    e.fact check_ee2f43aacf4d_11 i (words check_ee2f43aacf4d_11 i) = .yes :=
  positive_iff check_ee2f43aacf4d_11 e i
example : tests check_ee2f43aacf4d_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十二条（节选）　公民应当遵守社区文明行为规范：（一）邻里之间和睦共处、互相帮助，不干扰他人正常生活，依法、文明处理矛盾纠纷；（二）不违反规定搭建建筑物或者构筑物，不私拉电线，不在公共楼道内堆放杂物，不在公共设施上晾晒衣物等；
列举前两项分别核对
-/
def check_ee2f43aacf4d_12 : Rule :=
  ⟨"公民应当遵守社区文明行为规范", .must, "邻里之间和睦共处、互相帮助，不干扰他人正常生活，依法、文明处理矛盾纠纷", "不违反规定搭建建筑物或者构筑物，不私拉电线，不在公共楼道内堆放杂物，不在公共设施上晾晒衣物等"⟩
theorem rule_ee2f43aacf4d_12 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_12 e i = .fulfilled ↔
    e.applies check_ee2f43aacf4d_12 i (words check_ee2f43aacf4d_12 i) = .yes ∧
    e.fact check_ee2f43aacf4d_12 i (words check_ee2f43aacf4d_12 i) = .yes :=
  positive_iff check_ee2f43aacf4d_12 e i
example : tests check_ee2f43aacf4d_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十三条（节选）　公民应当遵守乡村文明行为规范：（一）保持房前屋后卫生、整洁；（二）按照规定做好农村污水和生活垃圾的处理；
列举前两项分别核对
-/
def check_ee2f43aacf4d_13 : Rule :=
  ⟨"公民应当遵守乡村文明行为规范", .must, "保持房前屋后卫生、整洁", "按照规定做好农村污水和生活垃圾的处理"⟩
theorem rule_ee2f43aacf4d_13 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_13 e i = .fulfilled ↔
    e.applies check_ee2f43aacf4d_13 i (words check_ee2f43aacf4d_13 i) = .yes ∧
    e.fact check_ee2f43aacf4d_13 i (words check_ee2f43aacf4d_13 i) = .yes :=
  positive_iff check_ee2f43aacf4d_13 e i
example : tests check_ee2f43aacf4d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
