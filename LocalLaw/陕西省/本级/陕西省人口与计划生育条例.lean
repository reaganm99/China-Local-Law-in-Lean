import Std

/-
《陕西省人口与计划生育条例》第45条第二、三款（2022年5月25日第三次修订）
https://www.shaanxi.gov.cn/zfxxgk/zcwjk/dfxfg/202402/W020240226365790847100.pdf
建模范围　符合政策生育的职工，男方护理假通常为 15 天，夫妻异地居住时为 20 天。女职工生育三孩时，男方另增 10 天。
前提是已核定第二款适用。apart 表示夫妻异地居住，third 表示第三款所列女职工生育三孩的情形。
20 天替代 15 天基数，额外的 10 天叠加在相应基数上。本例不计算女方产假。
-/

namespace LocalLaw.«陕西省».«护理假»

/- 原文 · 第四十五条（全条）
第四十五条　依法办理结婚登记的夫妻在结婚登记前参加婚前医学检查的，在国家规定婚假的基础上增加假期十天。
职工符合政策生育子女的，在国家规定产假的基础上增加产假六十天，同时给予男方护理假十五天，夫妻异地居住的给予男方护理假二十天。女职工参加孕前检查的，在国家规定产假的基础上增加产假十天。
女职工生育三孩的，在前款规定的产假基础上增加产假十五天，男方增加护理假十天。
女职工生育孩子满一周岁前，所在单位应当严格依照国家和本省女职工劳动保护有关规定保证哺乳时间并提供哺乳条件。所在单位确因特殊情况无法保证哺乳时间并提供哺乳条件的，经单位与本人协商，可以给予三个月到六个月的哺乳假，哺乳假期间比照生育津贴标准发给津贴，不影响晋级、调整工资，并计算工龄。
妇女怀孕、生育和哺乳期间，按照国家和本省有关规定享受特殊劳动保护并可以获得帮助和补偿。保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。
推行父母育儿假制度。符合政策生育或者依法收养子女的，在子女三周岁以内，每年给予父母双方各累计十天的育儿假。
职工在婚假、产假、护理假和育儿假期间按出勤对待，享受相应的工资、福利待遇。
-/
def nursingDays (apart third : Bool) : Nat :=
  (if apart then 20 else 15) + (if third then 10 else 0)

theorem thirtyIff (apart third : Bool) :
    nursingDays apart third = 30 ↔ apart = true ∧ third = true := by
  cases apart <;> cases third <;> decide

example : nursingDays false true = 25 := by decide
example : nursingDays true false = 20 := by decide
example : nursingDays true true = 30 := by decide

end LocalLaw.«陕西省».«护理假»
