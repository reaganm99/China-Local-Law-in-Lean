import Std

/-
《上海市老年人权益保障条例》 · 2016年1月29日市人大通过，2025年9月25日市人大常委会修正
https://mzj.sh.gov.cn/MZ_zhuzhan247_0-2-8-15-55-231/20260818/48241595d6734afdaddbde7c69c8322b.html
-/

namespace LocalLaw.«上海市».«老年优待»

/- 原文 · 第四十三条
第四十三条　各级人民政府和有关部门应当完善线上线下服务流程，为老年人办理相关事项提供咨询引导、操作指导、优先办理等服务，推广“免申即享”、代办帮办等便利服务方式。不动产登记机构或者公安机关在办理老年人自有或者承租的住房转移、抵押、变更等不动产登记和更改户主、户口迁入等涉及老年人权益的重大事项时，应当核实老年人的真实意思表示；未经核实改变老年人的房屋产权、租赁关系或者更改户主、迁入户口的，老年人投诉后，经查证属实的，不动产登记机构、公安机关应当及时依法纠正。
公安机关为老年人办理居民身份证时，对行动不便的老年人，应当提供上门采集指纹、拍照、送证等便利服务。
-/

/- 第四十三条第一款后段。假定主体为所涉不动产登记机构或公安机关。
changed 仅涵盖文中所指的产权、租赁关系、户主或户口迁入变动。
confirmedAfter 指投诉后经查证属实。没有触发此款，不能推出机关无需纠正。 -/
def correctionDue (changed verified complained confirmedAfter : Prop) : Prop :=
  changed ∧ ¬ verified ∧ complained ∧ confirmedAfter

theorem afterUnverifiedChange (changed verified complained confirmedAfter : Prop)
    (hc : changed) (hv : ¬ verified) :
    correctionDue changed verified complained confirmedAfter ↔ complained ∧ confirmedAfter := by
  simp [correctionDue, hc, hv]

example : ¬ correctionDue True False True False := by simp [correctionDue]

/- 原文 · 第四十七条
第四十七条　实行政府定价或者政府指导价管理的公园、旅游景点等游览参观点的门票价格应当对老年人实行优惠；鼓励实行市场调节价的游览参观点参照执行。
博物馆、美术馆、科技馆、纪念馆、图书馆、文化馆、群艺馆、影剧院、体育场馆等公共文化体育设施，应当向老年人免费或者优惠开放，并提供便利服务。
公共体育场馆应当设置适合老年人体育健身活动的设施，加强科学健身指导，设立安全警示标志，并采取相应的安全防护措施；实行收费的体育健身项目，应当给予老年人价格优惠。
-/

/- 第四十七条第一款。假定游客属于老年人，且为本款所列游览参观点门票。
不确定具体优待额度，也不推断同条其他款或其他规定下的义务。 -/
inductive Pricing where
  | government
  | guided
  | market
  deriving DecidableEq

inductive Force where
  | required
  | encouraged
  deriving DecidableEq

def discount : Pricing → Force
  | .government | .guided => .required
  | .market => .encouraged

theorem dutyPriceModes (mode : Pricing) :
    discount mode = .required ↔ mode = .government ∨ mode = .guided := by
  cases mode <;> decide

example : discount .market = .encouraged := rfl

end LocalLaw.«上海市».«老年优待»
