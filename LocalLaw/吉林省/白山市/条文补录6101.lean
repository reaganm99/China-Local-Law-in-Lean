import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二十六条（节选）　本条例所称户外广告设置，是指以介绍商品、发布商业性、公益性广告等为目的，利用户外场地、户外载体等设置广告的行为，具体包括：（一）利用建筑物、构筑物、道路、户外场地等，以展示牌、霓虹灯、电子显示牌（屏）、电子翻板装置、灯箱、实物实体造型等方式设置的广告；（二）利用建筑物、构筑物、水上漂浮物、升空器具、充气物、模型等，以表面绘制、张贴、悬挂等方式设置的广告；
列举前两项归类核对
-/
def check_966d6c2c0b57_26 : Rule :=
  ⟨"本条例所称户外广告设置，是指以介绍商品、发布商业性、公益性广告等为目的，利用户外场地、户外载体等设置广告的行为，具体包括", .member, "利用建筑物、构筑物、道路、户外场地等，以展示牌、霓虹灯、电子显示牌（屏）、电子翻板装置、灯箱、实物实体造型等方式设置的广告", "利用建筑物、构筑物、水上漂浮物、升空器具、充气物、模型等，以表面绘制、张贴、悬挂等方式设置的广告"⟩
theorem rule_966d6c2c0b57_26 (e : Evidence) (i : Position) :
    review check_966d6c2c0b57_26 e i = .listed ↔
    e.applies check_966d6c2c0b57_26 i (words check_966d6c2c0b57_26 i) = .yes ∧
    e.fact check_966d6c2c0b57_26 i (words check_966d6c2c0b57_26 i) = .yes :=
  positive_iff check_966d6c2c0b57_26 e i
example : tests check_966d6c2c0b57_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十一条（节选）　公民应当遵守下列交通文明行为规范：（一）驾驶机动车不得以手持方式使用电话或者其他电子产品，按规定使用灯光、喇叭，不得强行变道，遇有警车、消防车、救护车、工程救险车等正在执行紧急任务时应当主动让行，经过积水路段时减速行驶，遇有人行横道时应当礼让行人；（二）公共汽车、出租汽车驾驶人应当安全行驶、文明待客、规范服务，保持车辆干净整洁，上下客时不得违规停靠，不得甩客、欺客和无故拒载，出租汽车驾驶人不得拒绝出具发票；
列举前两项分别核对
-/
def check_bc323a212755_11 : Rule :=
  ⟨"公民应当遵守下列交通文明行为规范", .must, "驾驶机动车不得以手持方式使用电话或者其他电子产品，按规定使用灯光、喇叭，不得强行变道，遇有警车、消防车、救护车、工程救险车等正在执行紧急任务时应当主动让行，经过积水路段时减速行驶，遇有人行横道时应当礼让行人", "公共汽车、出租汽车驾驶人应当安全行驶、文明待客、规范服务，保持车辆干净整洁，上下客时不得违规停靠，不得甩客、欺客和无故拒载，出租汽车驾驶人不得拒绝出具发票"⟩
theorem rule_bc323a212755_11 (e : Evidence) (i : Position) :
    review check_bc323a212755_11 e i = .fulfilled ↔
    e.applies check_bc323a212755_11 i (words check_bc323a212755_11 i) = .yes ∧
    e.fact check_bc323a212755_11 i (words check_bc323a212755_11 i) = .yes :=
  positive_iff check_bc323a212755_11 e i
example : tests check_bc323a212755_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十四条（节选）　公民应当遵守下列旅游文明行为规范：（一）遵守景区安全管理规定，不得扰乱正常旅游秩序，不得擅自进入未向游人开放的区域；（二）尊重当地的风俗习惯、文化传统和宗教信仰；
列举前两项分别核对
-/
def check_bc323a212755_14 : Rule :=
  ⟨"公民应当遵守下列旅游文明行为规范", .must, "遵守景区安全管理规定，不得扰乱正常旅游秩序，不得擅自进入未向游人开放的区域", "尊重当地的风俗习惯、文化传统和宗教信仰"⟩
theorem rule_bc323a212755_14 (e : Evidence) (i : Position) :
    review check_bc323a212755_14 e i = .fulfilled ↔
    e.applies check_bc323a212755_14 i (words check_bc323a212755_14 i) = .yes ∧
    e.fact check_bc323a212755_14 i (words check_bc323a212755_14 i) = .yes :=
  positive_iff check_bc323a212755_14 e i
example : tests check_bc323a212755_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
