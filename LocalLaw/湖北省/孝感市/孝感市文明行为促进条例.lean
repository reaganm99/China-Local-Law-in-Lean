import Std

/- 《孝感市文明行为促进条例》
孝感市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市文明行为促进条例»

/- 原文
第十条　公民应当维护公共环境卫生，遵守下列行为规范：
（一）按照规定分类投放垃圾，不随意弃置、焚烧；
（二）不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂等废弃物；
（三）文明如厕，保持公共厕所卫生清洁；
（四）不在建筑物、公共设施和地面、树木上刻画、涂写、张贴；
（五）不在室内公共场所、公共交通工具内、禁止吸烟的室外区域等禁烟场所吸烟；
（六）咳嗽、打喷嚏时遮掩口鼻，患有传染性呼吸道疾病外出时佩戴口罩；
（七）不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭品；
（八）其他公共环境卫生方面的行为规范。
-/

/- 第一项垃圾投放。应按规定分类投放垃圾，不得随意弃置或焚烧。 -/
def classifiedWasteRule (classified randomDisposal randomBurning : Bool) : Bool := classified && !randomDisposal && !randomBurning

theorem classifiedWaste : classifiedWasteRule true true false = false := by
  decide

example : classifiedWasteRule true false false = true := by decide
example : classifiedWasteRule false false false = false := by decide

/- 原文
第十六条　公民应当文明就医，遵守下列行为规范：
（一）遵守医疗机构诊疗服务制度，配合医务人员开展诊疗活动；
（二）尊重他人隐私，保持就诊距离，不影响医务人员为他人诊疗；
（三）尊重和理解医务人员，通过合法途径处理医疗纠纷，不扰乱医疗机构正常工作秩序；
（四）其他文明就医方面的行为规范。
-/

/- 第三项合法处理纠纷和机构秩序。通过合法途径处理医疗纠纷，且不得扰乱医疗机构工作秩序。 -/
def orderlyDisputeRule (lawfulChannel disruption : Bool) : Bool := lawfulChannel && !disruption

theorem orderlyDispute : orderlyDisputeRule true true = false := by
  decide

example : orderlyDisputeRule true false = true := by decide
example : orderlyDisputeRule false false = false := by decide

/- 原文
第十九条　提倡助人为乐、守望相助，弘扬社会正气，倡导和鼓励下列行为：
（一）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
（二）无偿献血，捐献造血干细胞、人体组织（器官）、遗体等行为；
（三）参加扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益、志愿服务活动；
（四）其他弘扬社会正气的行为。
-/

/- 第三项中扶老、助残、助学志愿服务。参加扶老、助残或助学等公益志愿服务属于本条倡导事项。 -/
def volunteeringEncouragedRule (elderCare disabilitySupport educationSupport : Bool) : Bool := elderCare || disabilitySupport || educationSupport

theorem volunteeringEncouraged : volunteeringEncouragedRule false false true = true := by
  decide

example : volunteeringEncouragedRule true false false = true := by decide
example : volunteeringEncouragedRule false false false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市文明行为促进条例»
