import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十二条（节选）　志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、环境保护、科普宣传、医疗卫生、文化服务、平安创建、法律援助、应急救援、心理抚慰、社区服务、大型赛（展）会等社会公益服务。
志愿服务领域的明示范围
-/
-- 仅核社会公益服务的列举项。未列明项不作扩大推断。
def volunteerActivity_4981980315b6_22 (socialBenefit : Bool) (item : String) : Bool :=
  socialBenefit && (["扶贫济困", "帮老助幼", "帮残助弱", "支教助学", "环境保护", "科普宣传", "医疗卫生", "文化服务", "平安创建", "法律援助", "应急救援", "心理抚慰", "社区服务", "大型赛（展）会"] : List String).contains item
theorem rule_4981980315b6_22 : volunteerActivity_4981980315b6_22 true "扶贫济困" = true ∧ volunteerActivity_4981980315b6_22 false "扶贫济困" = false := by decide
example : volunteerActivity_4981980315b6_22 true "扶贫济困" = true := by decide
example : volunteerActivity_4981980315b6_22 true "大型赛（展）会" = true := by decide
example : volunteerActivity_4981980315b6_22 false "扶贫济困" = false := by decide
example : volunteerActivity_4981980315b6_22 true "未列项目" = false := by decide

end LocalLaw.Supplement
