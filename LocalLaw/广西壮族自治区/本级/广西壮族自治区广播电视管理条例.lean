import Std

/- 《广西壮族自治区广播电视管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区广播电视管理条例»

/- 原文
第十二条　从事互联网视听节目服务的单位应当依照法律、行政法规等规定，取得网上传播视听节目许可证或者履行备案手续。
已经取得网上传播视听节目许可证或者履行备案手续的互联网视听节目服务单位设立分支机构的，其分支机构不再需要取得网上传播视听节目许可证或者履行备案手续。
-/

/- 互联网视听节目服务许可或备案及分支机构例外。服务单位须有网上传播视听节目许可或完成备案；已办手续的服务单位所设分支机构免于另办。 -/
def onlineServiceAuthorization (ownLicense ownFiling isBranch parentLicense
    parentFiling : Bool) : Bool :=
  ownLicense || ownFiling || (isBranch && (parentLicense || parentFiling))

theorem branchOfFiledProviderQualifies (ownLicense ownFiling parentLicense : Bool) :
    onlineServiceAuthorization ownLicense ownFiling true parentLicense true = true := by
  simp [onlineServiceAuthorization]

example : onlineServiceAuthorization false false true true false = true := by decide
example : onlineServiceAuthorization false false false true true = false := by decide

/- 原文
第十五条　公共视听载体运营单位或者个人应当建立健全下列管理制度：
（一）节目审查制度，对播放的节目进行播前审查;
（二）安全播放制度，防止错误播放或者非法信息侵入;
（三）播放备份保存制度，对已播放的内容予以备份并保存，保存期限不得少于三十日。
-/

/- 公共视听载体运营管理制度及备份保存。节目须有播前审查制度和安全播放制度，已播内容须备份并保存至少三十日。 -/
def publicCarrierManagement (preBroadcastReview safePlayback backup : Bool)
    (retentionDays : Nat) : Prop :=
  preBroadcastReview = true ∧ safePlayback = true ∧ backup = true ∧ 30 ≤ retentionDays

theorem twentyNineDaysInsufficient :
    ¬ publicCarrierManagement true true true 29 := by
  unfold publicCarrierManagement
  decide

example : publicCarrierManagement true true true 30 := by unfold publicCarrierManagement; decide
example : ¬ publicCarrierManagement true false true 40 := by unfold publicCarrierManagement; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区广播电视管理条例»
