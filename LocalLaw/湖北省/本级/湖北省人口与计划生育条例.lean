import Std

/-!
《湖北省人口与计划生育条例》 · 2022年5月26日第七次修正
https://www.hbqj.gov.cn/srlzyhshbzj/zfxxgk/zc/bbmwj_1/202511/t20251105_5805442.html

第31条第一款（育儿假）　三岁以下婴幼儿的父母每人每年累计享受 10 天育儿假。

假定已确认本款的生育与年龄条件。仅核算单人、单一年度、一个孩子的余额。
扣减按零截断。剩余 0 天可能是刚好用完，也可能是输入已经超额，故另列超额判定。
-/

namespace LocalLaw.«湖北省».«婚育假期»

/- 原文 · 第三十一条（全文）
第三十一条　符合法律法规规定生育的妇女，除享受国家规定的产假外，增加产假60天，其配偶享受15天护理假；3岁以下婴幼儿父母每人每年享受累计10天育儿假。
符合法律规定结婚的夫妻，可以在享受国家规定的婚假外延长婚假，具体办法由省人民政府制定。
接受节育手术的，其工作单位应当凭节育手术证明，按照有关规定给予假期，并发给假期期间的工资、奖金。
婚假、产假、护理假和育儿假视同出勤，工资、奖金照发。
县级以上人民政府应当保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。妇女怀孕、生育和哺乳期间，按照国家有关规定享受特殊劳动保护并可以获得帮助和补偿。
鼓励建立政府、企业、个人共同承担的企业假期用工成本分担机制。
-/
def balance (used : Nat) : Nat := 10 - used

def exceeds (used : Nat) : Bool := decide (10 < used)

theorem split_balance (first second : Nat) :
    balance first - second = balance (first + second) := by
  unfold balance
  omega

example : balance 10 = 0 ∧ exceeds 10 = false := by decide
example : balance 11 = 0 ∧ exceeds 11 = true := by decide

end LocalLaw.«湖北省».«婚育假期»
