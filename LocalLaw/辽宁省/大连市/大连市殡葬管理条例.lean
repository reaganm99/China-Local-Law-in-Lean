import Std

/- 《大连市殡葬管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-04-08
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市殡葬管理条例»

/- 原文
第十五条　建设公墓应当选用荒山瘠地，禁止在下列区域新建公墓：
（一）耕地、林地；
（二）城市公园、风景名胜区和文物保护区；
（三）水库管理和保护范围内、河道管理范围内和水源保护区；
（四）铁路、公路主干线两侧五百米以内；
（五）法律、法规禁止的其他区域。
-/

/- 新建公墓涉及铁路和公路主干线的选址禁令。铁路或公路主干线任一侧距离五百米以内即触发该项禁令 -/
def cemeteryTransportBufferBar (railwayMeters mainRoadMeters : Nat) : Bool :=
  decide (railwayMeters ≤ 500 ∨ mainRoadMeters ≤ 500)

theorem railwayDistanceBarsCemetery (railwayMeters mainRoadMeters : Nat)
    (h : railwayMeters ≤ 500) : cemeteryTransportBufferBar railwayMeters mainRoadMeters = true := by
  simp [cemeteryTransportBufferBar, h]

example : cemeteryTransportBufferBar 500 501 = true := by decide
example : cemeteryTransportBufferBar 501 500 = true := by decide
example : cemeteryTransportBufferBar 501 501 = false := by decide

/- 原文
第十八条　因建设需要迁移坟墓的，建设单位应当依据相关法律、法规和公平、公正原则制定迁移补偿方案，并按照下列方式处理：
（一）有联系人的，直接通知相关联系人；无联系人的，在本市主要媒体和坟墓所在地发布、张贴迁坟公告，通知相关联系人在六十日内认领，办理迁移手续；
（二）公告期满无人认领的，由建设单位绘图、摄影摄像、建档立册后起葬，并与殡仪馆、骨灰堂、公墓等殡葬服务单位签订协议，将骨灰和档案交其保管；
（三）超过两年仍无人认领的，由保管单位公告六十日后，按照节地生态方式安葬。
迁移补偿等相关费用由建设单位承担。本条例实施后违法新建坟墓以及扩建坟墓增加的部分，不纳入补偿范围。
殡葬活动管理
-/

/- 建设迁坟的通知与公告路径。有联系人直接通知，无联系人须在主要媒体和坟墓所在地公告，通知六十日内认领 -/
def relocationNotice (hasContact direct mainMedia atGrave : Bool) (claimDays : Nat) : Bool :=
  if hasContact then direct
  else mainMedia && atGrave && decide (claimDays = 60)

theorem noContactNoticeRequiresBothChannels (direct media site : Bool) (days : Nat)
    (h : relocationNotice false direct media site days = true) :
    media = true ∧ site = true ∧ days = 60 := by
  simp [relocationNotice, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : relocationNotice false false true true 60 = true := by decide
example : relocationNotice false true true false 60 = false := by decide
example : relocationNotice true true false false 0 = true := by decide

end LocalLaw.«辽宁省».«大连市».«大连市殡葬管理条例»
