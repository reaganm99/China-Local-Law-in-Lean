import Std

/- 《呼和浩特市文明行为促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市文明行为促进条例»

/- 原文
第八条　维护公共秩序，遵守下列规定：
升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆；
在公共场所，衣着整洁，言行举止文明得当，不喧哗、滋扰他人；
观看展览、体育比赛、文艺演出、电影等，服从现场管理，遵守场馆秩序，文明观演；
商业促销和组织娱乐、健身等活动合理选择时间和场地，使用音响设备的，应当控制音量，不得干扰他人正常生产生活；
等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队，乘坐公共交通工具时有序上下，主动为老弱病残孕和其他有需要的乘客让座；
文明就医，不得在医疗场所聚众滋事；
（七）文明旅游，尊重当地习俗、传统文化和宗教信仰，爱护文物古迹和旅游设施，保持环境卫生；
（八）携犬出户用犬绳牵领、戴嘴套，不得危害他人人身安全；
（九）维护网络秩序，理性表达、文明互动，拒绝网络暴力；抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（十）其他维护公共秩序的规定。
-/

/- 商业促销和组织娱乐、健身等活动使用音响。使用音响时应控制音量并避免干扰他人正常生产生活 -/
def amplifiedEventMeetsNoiseRule (usesAudio controlsVolume disrupts : Bool) : Bool :=
  !usesAudio || (controlsVolume && !disrupts)

theorem amplifiedEventFailsIfDisruptive (controlsVolume : Bool) :
    amplifiedEventMeetsNoiseRule true controlsVolume true = false := by
  cases controlsVolume <;> decide

example : amplifiedEventMeetsNoiseRule true true false = true := by decide
example : amplifiedEventMeetsNoiseRule true false false = false := by decide

/- 原文
第九条　维护公共环境卫生，遵守下列规定：
（一）不得随地吐痰、便溺，乱扔果皮、烟蒂、纸屑、口香糖、包装盒（袋）等废弃物；
（二）文明如厕，保持公厕卫生，爱护公厕设施；
维护公共场所和公共设施整洁，不违反规定涂写、刻划、张贴；
（四）不得从建筑物、构筑物向外抛掷物品；
（五）不得在道路、居民区和其他公共区域搭设灵棚，焚烧、抛撒丧葬祭奠物品；
（六）不得在室内公共场所和公共交通工具内吸烟；
在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（八）患有传染病时，配合相关检验、隔离治疗等措施，如实提供有关情况;
集贸市场、便民网点和流动摊位商户保持摊位周边清洁；
不得在景观河道、湖泊内游泳、捕鱼及实施其他危害水体、妨碍景观的行为；
（十一）其他维护公共环境卫生的规定。
-/

/- 市场、网点和流动摊位商户的周边清洁。集贸市场、便民网点和流动摊位商户应保持摊位周边清洁 -/
inductive VendorSite where
  | market | convenienceOutlet | mobileStall | other

def vendorMeetsSurroundingsRule (site : VendorSite) (keepsSurroundingsClean : Bool) : Bool :=
  match site with
  | .market | .convenienceOutlet | .mobileStall => keepsSurroundingsClean
  | .other => true

theorem convenienceVendorFailsIfSurroundingsUnclean :
    vendorMeetsSurroundingsRule .convenienceOutlet false = false := by decide

example : vendorMeetsSurroundingsRule .market true = true := by decide
example : vendorMeetsSurroundingsRule .mobileStall false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市文明行为促进条例»
