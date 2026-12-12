import Std

/-
《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》第14条第一、二款中的期限（2024年11月28日修订，2025年1月1日起施行）
https://www.xizang.gov.cn/xwzx_406/bmkx/202411/t20241129_449507.html
建模范围　备案审查工作机构收到备案文件后须在 10 日内形式审查。因格式标准和要求不符被退回的，制定机关收到电子指令后须在 10 日内补报或重报。
仅研究因格式问题退回、确已接收指令并补报或重报的流程。两段分别从各自收到之日计期。
两个自然数是外部按适用规则算出的计期日数，不计算文书传递间隔、起算日或节假日顺延。
相加只用于揭示分阶段要求，不能据此设定收到原文件后 20 日的统一期限。
-/

namespace LocalLaw.«西藏自治区».«备案审查»

/- 原文 · 第十四条（全条）
第十四条　备案审查工作机构应当自收到备案文件之日起十日内进行形式审查，对符合本条例规定的备案要求的，予以接收登记；对不符合本条例规定的备案范围或者格式标准和要求的，以电子指令形式予以退回并说明理由。
因备案文件不符合格式标准和要求被退回的，制定机关应当自收到电子指令之日起十日内补充报送或者重新报送。
-/
def timely (review resubmit : Nat) : Prop :=
  review ≤ 10 ∧ resubmit ≤ 10

theorem bothAtLimit (review resubmit : Nat) (sum : review + resubmit = 20) :
    timely review resubmit ↔ review = 10 ∧ resubmit = 10 := by
  unfold timely
  omega

example : timely 10 10 := by unfold timely; omega
example : 9 + 11 = 20 ∧ ¬ timely 9 11 := by unfold timely; omega

end LocalLaw.«西藏自治区».«备案审查»
