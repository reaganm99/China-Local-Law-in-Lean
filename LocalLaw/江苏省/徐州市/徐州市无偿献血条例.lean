import Std

/- 《徐州市无偿献血条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例»

/- 原文
第四条　市、县（市）、区人民政府领导本行政区域内的献血工作，将献血工作纳入精神文明建设内容，保证献血工作经费，建立献血工作联席会议制度，组织开展献血宣传教育，协调有关部门共同做好献血工作。
市人民政府以及设立采供血分支机构的县（市）、区人民政府应当根据采供血服务规模合理配备人员、设施和设备。
-/

/- 第二款的人员、设施和设备配置职责。市人民政府和设立采供血分支机构的县（市）、区人民政府承担按服务规模合理配置的职责 -/
def hasAllocationDuty (isMunicipalGovernment hasBranch : Bool) : Bool :=
  isMunicipalGovernment || hasBranch

theorem cityGovernmentAlwaysHasAllocationDuty (hasBranch : Bool) :
    hasAllocationDuty true hasBranch = true := by
  rfl

example : hasAllocationDuty false true = true := by decide
example : hasAllocationDuty false false = false := by decide

/- 原文
第九条　报刊、广播、电视、网络等媒体单位应当每年有计划地做好献血公益宣传，免费发布献血公益广告，普及献血法律、法规和科学知识，并积极宣传献血先进事迹。
车站、机场、广场、公园、旅游景区、医院等公共场所的管理单位，应当利用其设置的宣传栏、公共视听载体开展献血公益宣传。
-/

/- 第二款列举的公共场所公益宣传。公共场所管理单位应利用其设置的宣传栏和公共视听载体开展宣传，按两类载体各自是否已经设置判断 -/
inductive PublicityMedium where
  | noticeboard
  | audiovisual

def coveredPublicityMedium (managesPublicVenue hasNoticeboard hasAudiovisual : Bool) :
    PublicityMedium → Bool
  | .noticeboard => managesPublicVenue && hasNoticeboard
  | .audiovisual => managesPublicVenue && hasAudiovisual

theorem installedNoticeboardIsCovered (hasAudiovisual : Bool) :
    coveredPublicityMedium true true hasAudiovisual .noticeboard = true := by
  rfl

example : coveredPublicityMedium true false true .audiovisual = true := by decide
example : coveredPublicityMedium true true false .audiovisual = false := by decide
example : coveredPublicityMedium false true true .noticeboard = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例»
