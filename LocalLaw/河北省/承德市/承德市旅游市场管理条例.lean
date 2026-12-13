import Std

/- 《承德市旅游市场管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2022-08-04，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
-/

namespace LocalLaw.«河北省».«承德市».«承德市旅游市场管理条例»

/- 原文
第十五条　任何单位和个人未取得旅行社业务经营许可，不得以购物（会员）送旅游、旅游赠礼品和康养活动等名义，或者以宾馆酒店、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社业务。
-/

/- 无证旅行社业务。以所列名义或形式经营旅行社业务而未取得许可的，触发本条禁止 -/
def article15Prohibited (licensed operates listedName listedForm : Bool) : Bool :=
  !licensed && operates && (listedName || listedForm)

theorem unlicensedBusinessUnderListedCover (listedName listedForm : Bool) :
    article15Prohibited false true listedName listedForm = (listedName || listedForm) := by
  rfl

example : article15Prohibited false true false true = true := by decide
example : article15Prohibited true true false true = false := by decide
example : article15Prohibited false false true true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市旅游市场管理条例»
