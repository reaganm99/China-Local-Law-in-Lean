import Std

/- 《白城市城市管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城市管理条例»

/- 原文
第十八条　户外广告和牌匾标识的管理，应当达到下列标准和要求：
（1） 设置符合有关规划和技术规范；
（二）使用的文字、商标、图案内容符合有关法律、法规规定，保持准确、规范、工整、美观；
（三）无擅自涂写、刻画、张贴的广告宣传品；
（四）陈旧、损坏的广告设施及时更新、修复，超过审批时限的及时拆除。
-/

/- 第四项的户外广告设施维护和拆除。陈旧、损坏触发更新修复要求，超审批时限独立触发拆除要求。 -/
def advertisingDuties (old damaged expired : Bool) : Bool × Bool :=
  (old || damaged, expired)

theorem outdoor_advertising_damaged_expired (old : Bool) :
    advertisingDuties old true true = (true, true) := by
  cases old <;> rfl

example : advertisingDuties false true true = (true, true) := by decide
example : advertisingDuties true false false = (true, false) := by decide

/- 原文
第三十七条　对正在建设的违法建筑物、构筑物和设施，有关执法部门应当责令违法建设当事人停止建设，限期自行拆除；对不停止建设或者逾期不拆除的，依法查封施工现场，并对违法建设部分依法立即拆除。
-/

/- 正在建设的违法建筑物、构筑物和设施。先责令停建并限期自行拆除，不停建或逾期不拆均触发依法查封施工现场并依法立即拆除违法部分。 -/
def escalationRequired (inScope stillBuilding overdueUndemolished : Bool) : Bool :=
  inScope && (stillBuilding || overdueUndemolished)

theorem unlawful_construction_enforcement_trigger
    (stillBuilding overdueUndemolished : Bool) :
    escalationRequired true stillBuilding overdueUndemolished = true ↔
      stillBuilding = true ∨ overdueUndemolished = true := by
  cases stillBuilding <;> cases overdueUndemolished <;> decide

example : escalationRequired true false true = true := by decide
example : escalationRequired true false false = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市城市管理条例»
