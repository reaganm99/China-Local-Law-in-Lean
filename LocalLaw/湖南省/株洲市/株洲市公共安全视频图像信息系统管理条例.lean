import Std

/- 《株洲市公共安全视频图像信息系统管理条例》
株洲市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市公共安全视频图像信息系统管理条例»

/- 原文
第七条　公共安全视频图像信息系统的建设范围，根据相关法律、法规和《公共安全重点区域视频图像信息采集规范》等国家强制性标准确定。
公共安全视频图像信息系统建成后，公安机关应当登记造册，告知其所有权人或者管理人相关权利和义务。
-/

/- 建设完成后登记告知。公安机关应在系统建成后登记造册并告知所有权人或管理人相关权利义务。 -/
def article7 (systemCompleted registeredAndNotified : Bool) : Bool :=
  !systemCompleted || registeredAndNotified

theorem completedSystemRequiresRegistrationAndNotice : article7 true false = false := by
  simp [article7]

example : article7 true true = true := by decide
example : article7 false false = true := by decide

/- 原文
第八条　禁止在公共区域内的下列私密空间安装视频图像采集设备，但是法律另有规定的除外：
（一）旅馆业客房；
（二）集体宿舍；
（三）公共浴室、母婴室、试衣间、更衣室、化妆间和卫生间；
（四）其他可能侵犯个人隐私的私密空间。
对前款规定的私密空间负有经营管理义务的单位或者个人，应当采取必要的安全保障措施，防止在该私密空间内非法安装视频图像采集设备。
-/

/- 私密空间的隐私保护。公共区域内受保护私密空间禁止安装采集设备，但法律另有规定时适用例外。 -/
def article8 (protectedPrivateSpace statutoryException : Bool) : Bool :=
  protectedPrivateSpace && !statutoryException

theorem protectedSpaceWithoutExceptionProhibitsInstallation : article8 true false = true := by
  simp [article8]

example : article8 true true = false := by decide
example : article8 false false = false := by decide

/- 原文
第十条　公共安全视频图像采集设备，应当设置显著的提示标识。
提示标识的设置规范由市公安机关制定。
-/

/- 提示标识。公共安全视频图像采集设备应设显著提示标识。 -/
def article10 (coveredCollectionDevice visibleNoticePresent : Bool) : Bool :=
  !coveredCollectionDevice || visibleNoticePresent

theorem collectionDeviceRequiresVisibleNotice : article10 true false = false := by
  simp [article10]

example : article10 true true = true := by decide
example : article10 false false = true := by decide

/- 原文
第十四条　因老人、儿童、智力障碍者等特殊群体人员走失，其监护人、近亲属可以申请公安机关查阅公共安全视频图像信息。
公安机关应当制定并公开申请查阅公共安全视频图像信息的条件和程序，符合条件的，公安机关应当查阅并将结果告知申请人。
-/

/- 申请处理程序。符合条件的走失查阅申请，公安机关应查阅并告知结果。 -/
def article14 (eligibleMissingPersonRequest reviewedAndNotifiedApplicant : Bool) : Bool :=
  !eligibleMissingPersonRequest || reviewedAndNotifiedApplicant

theorem eligibleRequestRequiresReviewAndNotice : article14 true false = false := by
  simp [article14]

example : article14 true true = true := by decide
example : article14 false false = true := by decide

end LocalLaw.«湖南省».«株洲市».«株洲市公共安全视频图像信息系统管理条例»
