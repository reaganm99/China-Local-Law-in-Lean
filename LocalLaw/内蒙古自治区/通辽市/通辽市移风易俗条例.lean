import Std

/- 《通辽市移风易俗条例》
通辽市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市移风易俗条例»

/- 原文
第二十五条　对拒不执行本条例有关规定的，或者以暴力抗拒监督、检查的，或者打击报复投诉人、举报人的，依照相关法律法规规定处理。
-/

/- 第二十五条。分别记录拒不执行、以暴力抗拒监督或检查、打击报复投诉人或举报人三类转按相关法律法规处理的情形 -/
def article25Referral (refusal violence opposesSupervision opposesInspection
    retaliationAgainstComplainant retaliationAgainstInformant : Bool) : Bool :=
  refusal || (violence && (opposesSupervision || opposesInspection)) ||
    retaliationAgainstComplainant || retaliationAgainstInformant

theorem retaliationAgainstInformantTriggersReferral :
    article25Referral false false false false false true = true := by decide

example : article25Referral false true false true false false = true := by decide
example : article25Referral false false true true false false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市移风易俗条例»
