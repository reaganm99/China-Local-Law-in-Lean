import Std

/-!
《烟台市停车管理条例》 · 2025年8月25日通过，2025年9月26日山东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
对照文本 https://renda.yantai.gov.cn/art/2025/10/9/art_106925_4771.html

第38条第一款第一句　实行政府定价或政府指导价的公共停车场应给予机动车至少三十分钟免费停放时长，交通场站停车场、停车楼、机械式立体停车场等场所除外。

模型适用于机动车在公共停车场停放的情形，免费时长以秒计。定价方式及场所是否适用例外由外部核定。
-/

namespace LocalLaw.«山东省».«烟台市».«停车管理»

/- 原文 · 第三十八条（全文）
第三十八条　除交通场站停车场、停车楼、机械式立体停车场等场所外，实行政府定价、政府指导价的公共停车场应当给予机动车不少于三十分钟的免费停放时长。鼓励实行市场调节价的公共停车场参照执行。
军车以及执行公务的警车、消防车、救护车、工程抢险车、市政服务车等实行免费停放。
-/
def meetsFreeParkingMinimum (freeSeconds : Nat) (regulatedPricing exemptSite : Bool) : Prop :=
  regulatedPricing = false ∨ exemptSite = true ∨ 1800 ≤ freeSeconds

theorem short_duration_iff_scope_exception (freeSeconds : Nat) (regulatedPricing exemptSite : Bool)
    (belowMinimum : freeSeconds < 1800) :
    meetsFreeParkingMinimum freeSeconds regulatedPricing exemptSite ↔
      regulatedPricing = false ∨ exemptSite = true := by
  simp [meetsFreeParkingMinimum, Nat.not_le_of_gt belowMinimum]

example : meetsFreeParkingMinimum 1800 true false := by unfold meetsFreeParkingMinimum; decide
example : ¬ meetsFreeParkingMinimum 1799 true false := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 true true := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 false false := by unfold meetsFreeParkingMinimum; decide

end LocalLaw.«山东省».«烟台市».«停车管理»
