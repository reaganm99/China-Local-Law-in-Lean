import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第十九条（节选）　新建、改建和扩建居民住宅区应当按照国家有关规划设计规范要求，配套建设全民健身设施。
同一义务下的连续要求记录
-/
def check_b53a8b4113ec_19 : Rule :=
  ⟨"新建、改建和扩建居民住宅区", ["按照国家有关规划设计规范要求", "配套建设全民健身设施"]⟩
theorem rule_b53a8b4113ec_19 (e : Evidence) :
    complete check_b53a8b4113ec_19 e = true ↔ e.sameCase = true ∧ e.context check_b53a8b4113ec_19.subject = .yes ∧
      (∃ a ∈ check_b53a8b4113ec_19.actions, documented check_b53a8b4113ec_19 e a = true) ∧
      ∀ a ∈ check_b53a8b4113ec_19.actions, e.applicable a = .no ∨ documented check_b53a8b4113ec_19 e a = true :=
  complete_iff check_b53a8b4113ec_19 e
set_option maxRecDepth 4096 in
example : tests check_b53a8b4113ec_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十一条（节选）　景区应当合理布局旅游商品销售、餐饮、住宿、演艺等经营服务网点，引导经营者依法经营。
同一义务下的连续要求记录
-/
def check_bfc04408d493_21 : Rule :=
  ⟨"景区", ["合理布局旅游商品销售、餐饮、住宿、演艺等经营服务网点", "引导经营者依法经营"]⟩
theorem rule_bfc04408d493_21 (e : Evidence) :
    complete check_bfc04408d493_21 e = true ↔ e.sameCase = true ∧ e.context check_bfc04408d493_21.subject = .yes ∧
      (∃ a ∈ check_bfc04408d493_21.actions, documented check_bfc04408d493_21 e a = true) ∧
      ∀ a ∈ check_bfc04408d493_21.actions, e.applicable a = .no ∨ documented check_bfc04408d493_21 e a = true :=
  complete_iff check_bfc04408d493_21 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第六条（节选）　涉案物价格鉴证应当遵循客观、公正、科学、效率的原则，执行国家规定的计价标准、程序和方法。
同一义务下的连续要求记录
-/
def check_1e5077812212_6 : Rule :=
  ⟨"涉案物价格鉴证", ["遵循客观、公正、科学、效率的原则", "执行国家规定的计价标准、程序和方法"]⟩
theorem rule_1e5077812212_6 (e : Evidence) :
    complete check_1e5077812212_6 e = true ↔ e.sameCase = true ∧ e.context check_1e5077812212_6.subject = .yes ∧
      (∃ a ∈ check_1e5077812212_6.actions, documented check_1e5077812212_6 e a = true) ∧
      ∀ a ∈ check_1e5077812212_6.actions, e.applicable a = .no ∨ documented check_1e5077812212_6 e a = true :=
  complete_iff check_1e5077812212_6 e
set_option maxRecDepth 4096 in
example : tests check_1e5077812212_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
