import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十九条（节选）　在保护对象保护范围内禁止进行下列活动：（一）损毁保护规划确定保护的建筑物、构筑物及其他设施；（二）擅自对保护规划确定保护的建筑物、构筑物进行改变原风貌的维修或者装饰；（三）设置破坏或者影响风貌的广告、标牌、招贴；（四）随意倾倒垃圾、排放污水；（五）损毁属于非物质文化遗产组成部分的实物和场所；（六）法律、法规禁止和违反保护规划的其他行为。
逐项禁令核对
-/
def check_58cdca8ade8f_29 : Rule := ⟨.prohibition, "在保护对象保护范围内禁止进行下列活动：", ["损毁保护规划确定保护的建筑物、构筑物及其他设施", "擅自对保护规划确定保护的建筑物、构筑物进行改变原风貌的维修或者装饰", "设置破坏或者影响风貌的广告、标牌、招贴", "随意倾倒垃圾、排放污水", "损毁属于非物质文化遗产组成部分的实物和场所", "法律、法规禁止和违反保护规划的其他行为"]⟩
theorem rule_58cdca8ade8f_29 (e : Evidence) (k : Nat) (s : String) (h : check_58cdca8ade8f_29.items[k]? = some s) :
    (review check_58cdca8ade8f_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_58cdca8ade8f_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_58cdca8ade8f_29 e k s h, applicable check_58cdca8ade8f_29 e k s h⟩
example : probes check_58cdca8ade8f_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十一条（节选）　市、县级人民政府可以采取下列措施促进保护对象的合理利用：（一）依法设立管理运营组织，对历史文化资源进行整合、挖掘、宣传和合理利用；（二）通过公开招标等方式，选择符合保护和利用要求的单位和个人对保护对象进行合理利用；（三）采取租赁、托管等方式取得非国有不可移动文物、国有历史建筑的使用权，开展合理利用；（四）通过简化手续、资金扶助、减免费用、开发权益奖励等措施支持合理利用。
逐项权限核对
-/
def check_58cdca8ade8f_51 : Rule := ⟨.option, "市、县级人民政府可以采取下列措施促进保护对象的合理利用：", ["依法设立管理运营组织，对历史文化资源进行整合、挖掘、宣传和合理利用", "通过公开招标等方式，选择符合保护和利用要求的单位和个人对保护对象进行合理利用", "采取租赁、托管等方式取得非国有不可移动文物、国有历史建筑的使用权，开展合理利用", "通过简化手续、资金扶助、减免费用、开发权益奖励等措施支持合理利用"]⟩
theorem rule_58cdca8ade8f_51 (e : Evidence) (k : Nat) (s : String) (h : check_58cdca8ade8f_51.items[k]? = some s) :
    (review check_58cdca8ade8f_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_58cdca8ade8f_51 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_58cdca8ade8f_51 e k s h, applicable check_58cdca8ade8f_51 e k s h⟩
example : probes check_58cdca8ade8f_51 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十九条（节选）　禁止下列危害城市公共汽车客运服务设施的行为:（一）破坏、盗窃城市公共汽车客运服务设施；（二）擅自拆除、迁移、占用、关闭城市公共汽车客运服务设施；（三）在电车架线杆、馈线安全保护范围内修建建筑物、构筑物或者堆放、悬挂物品，搭设管线、电（光）缆等；（四）擅自覆盖、涂改、污损站牌和供电设施保护标识；（五）其他危害城市公共汽车客运服务设施的行为。
逐项禁令核对
-/
def check_5d78b5f33c4b_19 : Rule := ⟨.prohibition, "禁止下列危害城市公共汽车客运服务设施的行为:", ["破坏、盗窃城市公共汽车客运服务设施", "擅自拆除、迁移、占用、关闭城市公共汽车客运服务设施", "在电车架线杆、馈线安全保护范围内修建建筑物、构筑物或者堆放、悬挂物品，搭设管线、电（光）缆等", "擅自覆盖、涂改、污损站牌和供电设施保护标识", "其他危害城市公共汽车客运服务设施的行为"]⟩
theorem rule_5d78b5f33c4b_19 (e : Evidence) (k : Nat) (s : String) (h : check_5d78b5f33c4b_19.items[k]? = some s) :
    (review check_5d78b5f33c4b_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5d78b5f33c4b_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_5d78b5f33c4b_19 e k s h, applicable check_5d78b5f33c4b_19 e k s h⟩
example : probes check_5d78b5f33c4b_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十一条（节选）　诉求人可以通过热线提出下列诉求：（一）对政务信息、公共服务信息等方面的咨询；（二）需要行政机关、部门或者单位解决的求助；（三）对经济发展、城市建设、社会管理、公共服务、民生需求、生态环境保护等方面提出的意见、建议；（四）对行政机关和承担公共服务职能的企业事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报；（五）其他需要反映的问题。
逐项权限核对
-/
def check_4ef4e43f5313_11 : Rule := ⟨.option, "诉求人可以通过热线提出下列诉求：", ["对政务信息、公共服务信息等方面的咨询", "需要行政机关、部门或者单位解决的求助", "对经济发展、城市建设、社会管理、公共服务、民生需求、生态环境保护等方面提出的意见、建议", "对行政机关和承担公共服务职能的企业事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报", "其他需要反映的问题"]⟩
theorem rule_4ef4e43f5313_11 (e : Evidence) (k : Nat) (s : String) (h : check_4ef4e43f5313_11.items[k]? = some s) :
    (review check_4ef4e43f5313_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4ef4e43f5313_11 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_4ef4e43f5313_11 e k s h, applicable check_4ef4e43f5313_11 e k s h⟩
example : probes check_4ef4e43f5313_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十九条（节选）　在河道管理范围内，禁止下列行为:（一）建设住宅、商业用房、办公用房、厂房等与河道保护和水工程运行管理无关的建筑物;（二）弃置或者倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物;（三）堆放阻碍行洪或者影响堤防安全的物料;（四）种植阻碍行洪的林木或者高秆作物;（五）设置拦河渔具;（六）法律法规规定的其他情形。
逐项禁令核对
-/
def check_75e68386fdae_19 : Rule := ⟨.prohibition, "在河道管理范围内，禁止下列行为:", ["建设住宅、商业用房、办公用房、厂房等与河道保护和水工程运行管理无关的建筑物", "弃置或者倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物", "堆放阻碍行洪或者影响堤防安全的物料", "种植阻碍行洪的林木或者高秆作物", "设置拦河渔具", "法律法规规定的其他情形"]⟩
theorem rule_75e68386fdae_19 (e : Evidence) (k : Nat) (s : String) (h : check_75e68386fdae_19.items[k]? = some s) :
    (review check_75e68386fdae_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_75e68386fdae_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_75e68386fdae_19 e k s h, applicable check_75e68386fdae_19 e k s h⟩
example : probes check_75e68386fdae_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
