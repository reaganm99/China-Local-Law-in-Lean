import Std

/- 《怀化市机动车停车条例》
怀化市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市机动车停车条例»

/- 原文
第十条　下列公共建筑停车设施未达到停车设施配建标准的，应当在改建、扩建时补建：
（一）火车站、机场、客运站等交通枢纽；
（二）学校、幼儿园、医院、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆；
（三）公园、旅游景点；
（四）集贸市场、商业街区和大中型商场、宾馆、饭店、休闲娱乐场所、商务办公场所;
（五）承担行政、司法事务的办公场所；
（六）应当补建停车设施的其他场所。
-/

/- 列举或依法应当补建的公共建筑停车设施。此类设施未达配建标准且公共建筑改建或扩建时应补建。 -/
def supplementDue (covered belowStandard rebuild expand : Bool) : Bool :=
  covered && belowStandard && (rebuild || expand)
theorem noWorkNoSupplement (covered belowStandard : Bool) :
    supplementDue covered belowStandard false false = false := by
  cases covered <;> cases belowStandard <;> decide
example : supplementDue true true false true = true := by decide
example : supplementDue true false true false = false := by decide

/- 原文
第十八条　鼓励单位或者个人开展停车泊位错时共享，停车设施管理者应当予以支持和配合。
具备条件的国家机关、企业事业单位、社会团体办公场所的专用停车场应当向社会开放。
住宅小区在满足本小区居民停车需求的情况下，可以将专用停车场有偿向社会开放。住宅小区内部无法满足停车需求的，公安机关交通管理部门可以协调周边停车设施，实行居住时段停车议价收费。
-/

/- 住宅小区专用停车场对社会有偿开放。满足本小区居民停车需求时，可有偿向社会开放。 -/
def permitsPaidOpening (residentialDedicated demandMet : Bool) : Bool :=
  residentialDedicated && demandMet
theorem paidOpeningWhenDemandMet (demandMet : Bool) :
    permitsPaidOpening true demandMet = demandMet := rfl
example : permitsPaidOpening true true = true := by decide
example : permitsPaidOpening true false = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市机动车停车条例»
