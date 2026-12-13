import Std

/- 《南昌市养犬管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612818df2759a4
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市养犬管理条例»

/- 原文
第九条　单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
公安机关等部门应当公布举报、投诉电话，接到举报、投诉后应当登记并及时处理。
-/

/- 违法养犬举报、投诉受理。公安机关等部门应公开举报、投诉电话，收到举报或投诉后还应登记并及时处理。 -/
def complaintHandlingCompliant (phonePublic received recorded handledTimely : Bool) : Bool :=
  phonePublic && (!received || (recorded && handledTimely))

theorem receivedComplaintRequiresRecord (phonePublic handledTimely : Bool) :
    complaintHandlingCompliant phonePublic true false handledTimely = false := by
  cases phonePublic <;> rfl

example : complaintHandlingCompliant true false false false = true := by decide
example : complaintHandlingCompliant true true true false = false := by decide

/- 原文
第三十二条　公园管理单位可以在公园内开设犬只活动的公共区域，该区域应当设立相应的环卫设施以及注明区域范围、开放时间、警示事项等内容的告示牌。
-/

/- 公园内开设犬只活动公共区域。开设犬只活动公共区域的公园须设置环卫设施及告示牌，告示牌须注明区域范围、开放时间和警示事项。 -/
def dogActivityAreaCompliant
    (opened hasSanitation hasSign postsBoundaries postsHours postsWarnings : Bool) : Bool :=
  !opened || (hasSanitation && hasSign && postsBoundaries && postsHours && postsWarnings)

theorem openedAreaRequiresPostedHours
    (hasSanitation hasSign postsBoundaries postsWarnings : Bool) :
    dogActivityAreaCompliant true hasSanitation hasSign postsBoundaries false postsWarnings = false := by
  simp [dogActivityAreaCompliant]

example : dogActivityAreaCompliant true true true true true true = true := by decide
example : dogActivityAreaCompliant true true false true true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市养犬管理条例»


/- 《南昌市养犬管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612818df2759a4
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市养犬管理条例».Extra13

/- 原文
第十三条　办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园禁止养犬。
-/

/- 禁止养犬的场所。办公场所、医院诊疗区、学校教学区、学生及单位集体宿舍和幼儿园禁养犬 -/
def dogKeepingVenueBan (dogKeeping office hospitalTreatmentZone teachingZone studentDormitory unitDormitory kindergarten : Bool) : Bool :=
  dogKeeping && (office || hospitalTreatmentZone || teachingZone || studentDormitory || unitDormitory || kindergarten)

theorem dogKeepingVenueBanBoundary :
    dogKeepingVenueBan true true true true true true true = true ∧ dogKeepingVenueBan false true true true true true true = false := by decide

example : dogKeepingVenueBan true true true true true true true = true := by decide
example : dogKeepingVenueBan false true true true true true true = false := by decide

/- 原文
第二十一条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前一个月内，持犬只免疫证明和养犬登记证到所在地区（县）公安机关指定地点办理养犬登记续期手续。
-/

/- 养犬登记续期的期限和文件。有效期一年，继续养犬须期满前一个月内在指定地点凭免疫证明和登记证办理 -/
def dogRegistrationRenewalRequiredDocuments (continuesDogKeeping inFinalMonthBeforeExpiry designatedDistrictCountyPoliceSite hasImmunizationProof hasDogRegistration : Bool) : Bool :=
  continuesDogKeeping && inFinalMonthBeforeExpiry && designatedDistrictCountyPoliceSite && hasImmunizationProof && hasDogRegistration

theorem dogRegistrationRenewalRequiredDocumentsBoundary :
    dogRegistrationRenewalRequiredDocuments true true true true true = true ∧ dogRegistrationRenewalRequiredDocuments true true true true false = false := by decide

example : dogRegistrationRenewalRequiredDocuments true true true true true = true := by decide
example : dogRegistrationRenewalRequiredDocuments true true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市养犬管理条例».Extra13
