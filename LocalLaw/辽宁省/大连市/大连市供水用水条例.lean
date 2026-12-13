import Std

/- 《大连市供水用水条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-06-10
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市供水用水条例»

/- 原文
第二十一条　供水企业应当每六个月通过新闻媒体向社会发布一次公共供水公告，公告内容应当包括公共供水水质综合合格率、管网压力合格率以及其他需要公告的事项等。
-/

/- 公共供水公告的发布周期、方式和内容。按外部核实的每个六个月周期，在供水企业的公告中查找一份发布方式和内容均完整的记录。
只核对是否达到一次的要求，额外发布不消除已满足的记录。不同公告的内容不能拼成一份。
-/
structure Announcement where
  viaNewsMedia : Bool
  toPublic : Bool
  hasWaterQualityRate : Bool
  hasNetworkPressureRate : Bool
  hasOtherRequiredMatters : Bool

def Announcement.complete (notice : Announcement) : Bool :=
  notice.viaNewsMedia && notice.toPublic && notice.hasWaterQualityRate &&
    notice.hasNetworkPressureRate && notice.hasOtherRequiredMatters

def satisfiesWaterAnnouncementRule (noticesInSixMonths : List Announcement) : Bool :=
  noticesInSixMonths.any Announcement.complete

theorem announcementRequiresPressureRate (entries : List Announcement)
    (h : satisfiesWaterAnnouncementRule entries = true) :
    ∃ a ∈ entries, a.complete = true ∧ a.hasNetworkPressureRate = true := by
  obtain ⟨a, ha, good⟩ := List.any_eq_true.mp h
  refine ⟨a, ha, good, ?_⟩
  simp only [Announcement.complete, Bool.and_eq_true] at good
  exact good.1.2

example : satisfiesWaterAnnouncementRule [] = false := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, true, true⟩] = true := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, false, true⟩,
    ⟨true, true, false, true, true⟩] = false := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, true, true⟩,
    ⟨true, true, true, true, true⟩] = true := by decide
example : satisfiesWaterAnnouncementRule [⟨false, true, true, true, true⟩] = false := by decide

/- 原文
第四十六条　供水企业或者二次供水设施管理人有下列情形之一的，由供水用水主管部门责令限期改正；对直接负责的主管人员和其他直接责任人依法给予处分：
违反第十七条规定，未按照规定对供水设施进行巡查和维护的；
违反第二十一条规定，未按照规定向社会发布公共供水公告的；
违反第二十三条规定，二次供水设施的管理人未建立相应清洗消毒制度，未按照规定对蓄水池等设施进行清洗消毒和维护，未按照规定对水质进行检测并向用户公布检测结果的；
违反第三十五条第二款规定，未按照规定抄录水表并向用户发送水费交纳通知书的；
违反第四十四条规定，未在规定时间内处理投诉、举报信息，并向供水用水主管部门报告处理情况，以及不执行供水用水主管部门处理意见的。
-/

/- 第二项关于未按规定公告的处理。供水企业或二次供水设施管理人违反第二十一条规定时，由供水用水主管部门责令限期改正；处分事项未编码 -/
def correctionForAnnouncement
    (isWaterSupplier isSecondaryWaterFacilityManager violatesArticle21 : Bool) : Bool :=
  (isWaterSupplier || isSecondaryWaterFacilityManager) && violatesArticle21

theorem correctionForAnnouncementIffCoveredViolation (supplier manager violation : Bool) :
    correctionForAnnouncement supplier manager violation = true ↔
      (supplier = true ∨ manager = true) ∧ violation = true := by
  cases supplier <;> cases manager <;> cases violation <;> decide

example : correctionForAnnouncement true false true = true := by decide
example : correctionForAnnouncement false false true = false := by decide
example : correctionForAnnouncement true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市供水用水条例»


/- 《大连市供水用水条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-06-10
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市供水用水条例».Extra15

/- 原文
第十五条　禁止下列损害公共供水设施或者影响公共供水设施使用功能的行为：
擅自改装、拆除或者迁移供水设施；
擅自启闭供水阀门；
盗窃、占压供水井盖、阀门、管道；
损坏供水水井、净配水厂、输配水管道及附属设施、加压泵站及输、变、配电设施和机泵设备；
依附供水设施搭建棚厦、修建构筑物；
在供水管道两侧一点五米范围内堆放物料或者进行建设、挖坑取土、植树、倾倒垃圾、架杆、钻探；
违反工程管线综合规划规范铺设管线；
其他损害供水设施或者影响其使用功能的行为。
-/

/- 公共供水设施的擅自处分禁令。未经授权改装拆除迁移公共供水设施禁止 -/
def unauthorizedPublicWaterFacilityAlteration (publicWaterSupplyFacility authorized modification removal relocation : Bool) : Bool :=
  publicWaterSupplyFacility && !authorized && (modification || removal || relocation)

theorem unauthorizedPublicWaterFacilityAlterationBoundary :
    unauthorizedPublicWaterFacilityAlteration true false true true true = true ∧ unauthorizedPublicWaterFacilityAlteration true true true true true = false := by decide

example : unauthorizedPublicWaterFacilityAlteration true false true true true = true := by decide
example : unauthorizedPublicWaterFacilityAlteration true true true true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市供水用水条例».Extra15
