import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十五条（节选）　网络产品和服务提供者应当完善网络社区规则和用户公约，对客户群进行明确区分、身份识别、实名认证，防止未成年人登录、浏览、沉迷网络游戏和低俗短视频，规范引导未成年人的网络行为，预防和制止未成年人参与网络低俗表演、网络不良社交等活动，不得以打赏排名、虚假宣传等方式诱导未成年人沉迷网络、盲目追星、盲目消费。
对应履行行为与禁止行为
-/
def check_fdb00678f43a_35 : Rule :=
  ⟨"网络产品和服务提供者", "完善网络社区规则和用户公约，对客户群进行明确区分、身份识别、实名认证，防止未成年人登录、浏览、沉迷网络游戏和低俗短视频，规范引导未成年人的网络行为，预防和制止未成年人参与网络低俗表演、网络不良社交等活动", "以打赏排名、虚假宣传等方式诱导未成年人沉迷网络、盲目追星、盲目消费"⟩
theorem rule_fdb00678f43a_35 (e : Evidence) :
    (review check_fdb00678f43a_35 e = .bothMet ↔
      e.scope check_fdb00678f43a_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fdb00678f43a_35.required = .yes ∧ e.occurred check_fdb00678f43a_35.forbidden = .no) ∧
    (review check_fdb00678f43a_35 e = .bothFailed ↔
      e.scope check_fdb00678f43a_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fdb00678f43a_35.required = .no ∧ e.occurred check_fdb00678f43a_35.forbidden = .yes) :=
  outcomes check_fdb00678f43a_35 e
example : tests check_fdb00678f43a_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
