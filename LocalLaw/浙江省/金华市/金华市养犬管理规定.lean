import Std

/-
《金华市养犬管理规定》第10条第二款首句（2018年6月29日市人大常委会通过，2018年7月27日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
建模范围　个人在重点管理区养犬，每一户籍和每一固定居住场所分别限养一只。
浙江政务网站所载文本对照 https://zjjcmspublic.oss-cn-hangzhou-zwynet-d01-a.internet.cloud.zj.gov.cn/jcms_files/jcms1/web3549/site/attach/0/617bfb8590d3401d8087c8b197e3bed6.pdf#page=192
对照本的文字提取结果为“每户籍”。下引“每一户籍”取自国家库镜像，二者在本模型中按同一户籍计数。
只讨论适用本规定的个人在重点管理区增加一只计入限额的犬，排除幼犬处理过渡期。
两参数是同一户籍、同一固定居住场所各自的现有计数，可以重叠。未检查犬种、登记等条件。
-/

namespace LocalLaw.«金华市».«限养数量»

/- 原文 · 第十条（全条）
第十条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定居住场所。
个人在重点管理区内饲养犬只的，每一户籍和每一固定居住场所限养一只。个人饲养的母犬繁殖幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只予以处理。
个人办理养犬登记的，应当提供下列材料：
（一）个人身份证明和居民户口簿；
（二）房产证明或者房屋租赁合同;
（三）犬只的狂犬病免疫证明。
因辅助、导盲、导听等需要饲养大型服务犬的，还应当提供残疾证和服务犬的相关专业训练证明或者工作证明。
-/
def withinLimits (byHousehold byResidence : Nat) : Prop :=
  byHousehold ≤ 1 ∧ byResidence ≤ 1

theorem oneMore (household residence : Nat) :
    withinLimits (household + 1) (residence + 1) ↔
      household = 0 ∧ residence = 0 := by
  unfold withinLimits
  omega

example : ¬ withinLimits 1 2 := by unfold withinLimits; omega
example : ¬ withinLimits 2 1 := by unfold withinLimits; omega
example : withinLimits 1 1 := by unfold withinLimits; omega

end LocalLaw.«金华市».«限养数量»
