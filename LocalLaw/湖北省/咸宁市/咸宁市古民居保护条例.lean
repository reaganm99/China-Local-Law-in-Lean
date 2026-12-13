import Std

/- 《咸宁市古民居保护条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2016-12-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市古民居保护条例»

/- 原文
第八条　古民居所在地村（居）民委员会负责以下工作：
（一）做好古民居保护的宣传和巡查工作；
（二）制定村规民约，指导、督促村（居）民按照古民居保护要求，合理使用古民居；
（三）对损毁严重的古民居进行登记，收集、保护已经坍塌、散落的古民居构件，并及时向乡镇人民政府、街道办事处报告；
（四）根据当地古民居消防工作的需要，建立志愿消防队，开展古民居的火灾预防、扑救等工作；
（五）劝阻、制止违反古民居保护规定和要求的行为。
-/

/- 严重损毁的登记报告。古民居严重损毁时，所在地村居委会应登记并及时向乡镇政府或街道办事处报告。 -/
def registrationAndReportingMet (severelyDamaged registered promptlyReported : Bool) : Bool := !severelyDamaged || (registered && promptlyReported)
theorem registration_alone_is_insufficient : registrationAndReportingMet true true false = false := by decide
example : registrationAndReportingMet true true true = true := by decide
example : registrationAndReportingMet true false true = false := by decide

/- 原文
第二十条　古民居由所有权人或者使用权人负责维护和修缮；所有权不明的古民居由古民居所在地村（居）民委员会负责管理和维护。
-/

/- 所有权不明时的责任主体。所有权不明的古民居由所在地村居委会负责管理和维护。 -/
def committeeResponsible (localCommittee ownershipUnclear : Bool) : Bool := localCommittee && ownershipUnclear
theorem local_committee_handles_unknown_ownership : committeeResponsible true true = true := by decide
example : committeeResponsible true true = true := by decide
example : committeeResponsible false true = false := by decide

/- 原文
第三十四条　古民居的保护资金遵循所有权人或者使用权人承担、政府补助和社会资助的原则。
-/

/- 保护资金筹措原则。保护资金遵循权利人承担、政府补助和社会资助的原则。 -/
inductive Funding34 where
  | rightsHolder | governmentSubsidy | socialSupport | other
def listedFunding : Funding34 → Bool
  | .rightsHolder | .governmentSubsidy | .socialSupport => true
  | .other => false
theorem government_subsidy_is_listed : listedFunding .governmentSubsidy = true := by decide
example : listedFunding .socialSupport = true := by decide
example : listedFunding .other = false := by decide

/- 原文
第三十九条　单位和个人通过公益性社会团体、国家机关对古民居的保护进行捐赠的，依法享受税收方面的优惠。
-/

/- 捐赠适用条件。单位和个人通过公益性社会团体或国家机关捐赠用于古民居保护的，依法享受税收优惠。 -/
def coveredDonation (forProtection viaPublicInterestGroup viaStateOrgan : Bool) : Bool := forProtection && (viaPublicInterestGroup || viaStateOrgan)
theorem state_organ_is_eligible_channel : coveredDonation true false true = true := by decide
example : coveredDonation true true false = true := by decide
example : coveredDonation true false false = false := by decide

/- 原文
第四十一条　违反本条例规定，未经批准在古民居核心保护范围和建设控制地带内进行建设活动的，由乡镇人民政府、县（市、区）城市管理或者城乡规划部门依据职权责令停止违法行为、限期恢复原状；情节严重的，依法予以处罚。
-/

/- 责令停止和恢复原状。在核心保护范围或建设控制地带未经批准开展建设活动的，有关机关按职权责令停止并限期恢复原状。 -/
def triggersRestorationOrder (core control constructing approved : Bool) : Bool := (core || control) && constructing && !approved
theorem control_zone_construction_triggers_order : triggersRestorationOrder false true true false = true := by decide
example : triggersRestorationOrder true false true false = true := by decide
example : triggersRestorationOrder true false true true = false := by decide

/- 原文
第五十三条　本条例自2017年6月1日起施行。
-/

/- 施行日。按年月日编码比较，施行起点为2017年6月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencedOn (yyyymmdd : Nat) : Bool := decide (20170601 ≤ yyyymmdd)
theorem commencement_includes_first_day : commencedOn 20170601 = true := by decide
example : commencedOn 20170602 = true := by decide
example : commencedOn 20170531 = false := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市古民居保护条例»
