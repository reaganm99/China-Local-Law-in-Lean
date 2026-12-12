import Std

/- 《绍兴市城市轨道交通管理条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市城市轨道交通管理条例»

/- 原文
第二十八条　城市轨道交通票价依法实行政府定价。
市场监督管理部门应当对城市轨道交通票价、票价优惠政策等执行情况进行监督检查。
现役军人、消防救援人员、残疾人、老年人、未成年人等特殊群体，按照规定享受乘车优惠。
-/

/- 第三款的乘车优惠。对属于规定所涵盖的特殊群体且满足适用规定条件的情形建模 -/
def article28DiscountApplies (coveredSpecialGroup meetsApplicableTerms : Bool) : Bool :=
  coveredSpecialGroup && meetsApplicableTerms

theorem article28_discount_if_conditions_met (coveredSpecialGroup meetsApplicableTerms : Bool)
    (covered : coveredSpecialGroup = true) (terms : meetsApplicableTerms = true) :
    article28DiscountApplies coveredSpecialGroup meetsApplicableTerms = true := by
  simp [article28DiscountApplies, covered, terms]

example : article28DiscountApplies true true = true := rfl
example : article28DiscountApplies true false = false := rfl

/- 原文
第三十六条　禁止下列影响或者可能影响城市轨道交通公共秩序、公共场所容貌和公共环境卫生的行为：
（一）擅自在车站内摆摊设点；
（二）在车站或者列车内兜售商品或者派发广告单等物品；
（三）在车站或者列车内随地吐痰、便溺，乱扔果皮、纸屑、包装物等废弃物；
（四）在列车内进食（婴儿、病人除外）；
（五）在车站、列车或者其他城市轨道交通设施上任意涂写、刻画、张贴、悬挂物品等；
（六）在车站或者列车内躺卧、乞讨、卖艺及歌舞表演，大声喧哗、吵闹，使用电子设备时外放声音等；
（七）在车站或者列车内骑行平衡车、电动车（不包括残疾人助力车）、自行车，使用滑板、溜冰鞋等；
（八）其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。
-/

/- 第一款第四项的列车内进食。列车内进食属于该项禁止行为，婴儿和病人分别构成例外 -/
def article36EatingProhibited (onTrain eating infant patient : Bool) : Bool :=
  onTrain && eating && !infant && !patient

theorem article36_patient_exception (infant : Bool) :
    article36EatingProhibited true true infant true = false := by
  cases infant <;> rfl

example : article36EatingProhibited true true false false = true := rfl
example : article36EatingProhibited true true true false = false := rfl
example : article36EatingProhibited false true false false = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市城市轨道交通管理条例»
