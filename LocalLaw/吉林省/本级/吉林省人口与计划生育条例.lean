import Std

/-!
《吉林省人口与计划生育条例》 · 2021年9月28日修正
https://wsjkw.jl.gov.cn/zfxxgk/fdzdgknr/qtxx/zcfg/202111/t20211129_8302919.html

第42条第三款　女职工本人申请并获单位同意，可延长产假至一年，延长期间按原工资的 75% 发放。

限于已申请、获批且处在延长期间的女职工。原额与发放额使用同一整数货币单位。
用交叉相乘表达百分比，不作分币舍入，也不处理非延长期间的工资。
-/

namespace LocalLaw.«吉林省».«婚育假期»

/- 原文 · 第四十二条（全文）
第四十二条　县级以上人民政府应当建立育儿补贴制度，不断完善促进生育的配套支持措施。省级财政根据各地制度实施情况给予适当补助。
符合法律、法规规定，结婚、生育子女的夫妻，按照下列规定给予奖励或者福利待遇：
（一）依法办理结婚登记手续的职工，享受婚假十五天；
（二）按政策生育子女的夫妻，可以获得延长生育假、护理假奖励，具体办法由省人民政府制定；
（三）支持有条件的地区或企业事业单位设立父母育儿假；
（四）子女十六周岁以前入托（园）、入学、就医等，其费用由父母所在单位根据情况给予适当补助；
（五）对边境线一定范围内有新生儿出生的家庭，按照省有关规定给予奖励；
（六）职工在享受婚假、产假、护理假、育儿假期间，按其正常工作对待，工资、奖金照发，其他福利待遇不变。
女职工经本人申请，单位同意，可延长产假至一年，产假延长期间工资按原额的百分之七十五发放，不影响调整工资、晋升级别、计算工龄。
-/
def exactPay (original paid : Nat) : Prop :=
  100 * paid = 75 * original

theorem exact_pay (original paid : Nat) :
    exactPay original paid ↔ 4 * paid = 3 * original := by
  unfold exactPay
  omega

theorem unique_pay (original a b : Nat)
    (ha : exactPay original a) (hb : exactPay original b) : a = b := by
  unfold exactPay at *
  omega

theorem quarter_pay (quarter : Nat) : exactPay (4 * quarter) (3 * quarter) := by
  unfold exactPay
  omega

example : exactPay 8000 6000 ∧ ¬ exactPay 8000 5999 := by unfold exactPay; decide

end LocalLaw.«吉林省».«婚育假期»
