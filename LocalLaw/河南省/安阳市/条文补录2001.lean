import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十六条（节选）　物业权利人在城市更新中，享有以下权利：（一）向城市更新主管部门提出更新需求和建议，在项目规划编制、方案论证等环节表达意见；（二）自行实施更新，委托专业机构实施更新或者与市场主体合作推进更新；（三）依法或者根据协议享有城市更新项目的经营权、收益权和相关权益；（四）法律、法规规定的其他权利。
清单权利适用
-/
def check_5c2b80da91fe_16 : Rule := ⟨.right, "物业权利人在城市更新中，享有以下权利：", ["向城市更新主管部门提出更新需求和建议，在项目规划编制、方案论证等环节表达意见", "自行实施更新，委托专业机构实施更新或者与市场主体合作推进更新", "依法或者根据协议享有城市更新项目的经营权、收益权和相关权益", "法律、法规规定的其他权利"]⟩
theorem rule_5c2b80da91fe_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c2b80da91fe_16.items[k]? = some s) (a : eligible e s) :
    review check_5c2b80da91fe_16 e (k+1) = resolve .right (e.acted s) :=
  applicable check_5c2b80da91fe_16 e k s h a
example : tests check_5c2b80da91fe_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十七条（节选）　物业权利人在城市更新活动中，应当遵守以下规定：（一）履行既有建筑安全使用主体责任；（二）积极配合现状调查、意愿征询等工作，提供真实信息；（三）参与城市更新项目实施方案制定，履行出资以及其他合同义务；（四）执行经本人同意或者业主共同表决通过的城市更新项目实施方案；（五）遵守城市更新相关法律、法规以及政策要求。
清单义务适用
-/
def check_5c2b80da91fe_17 : Rule := ⟨.duty, "物业权利人在城市更新活动中，应当遵守以下规定：", ["履行既有建筑安全使用主体责任", "积极配合现状调查、意愿征询等工作，提供真实信息", "参与城市更新项目实施方案制定，履行出资以及其他合同义务", "执行经本人同意或者业主共同表决通过的城市更新项目实施方案", "遵守城市更新相关法律、法规以及政策要求"]⟩
theorem rule_5c2b80da91fe_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c2b80da91fe_17.items[k]? = some s) (a : eligible e s) :
    review check_5c2b80da91fe_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5c2b80da91fe_17 e k s h a
example : tests check_5c2b80da91fe_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十八条（节选）　开展城市更新活动，应当遵循以下要求：（一）建立房屋使用全生命周期安全管理制度，加强房屋安全日常巡查和安全体检，及时发现和处置安全隐患；（二）以生活圈建设为重点，以完整社区建设和创新型产业社区、商务社区建设为主，提升社区宜居和街区经济圈水平；（三）落实无障碍环境建设要求，推进适老化、适儿化改造；（四）综合统筹地上地下空间，实施一体化提升改造，提高城市空间资源利用效率；（五）以微改造、拆改结合为主，盘活低效产业空间，提升经济效益，提高资产价值；（六）完善市政基础设施、公共服务设施，加强动态巡查、维护，提升城市功能品质；（七）按照海绵城市、韧性城市建设要求综合施策，提高城市排水、节水、防涝、防洪和防灾减灾能力；（八）优化绿化空间体系，进行绿色建筑建设改造，推动超低能耗建筑、低碳建筑规模化发展，提升城市生态环境品质；（九）尊重城市发展历史，有效保护和合理利用历史文化资源，延续城市特色风貌；（十）集成运用数字技术，推动形成城市智慧高效治理新体系；（十一）国家和省、市规定的其他要求。
清单义务适用
-/
def check_5c2b80da91fe_18 : Rule := ⟨.duty, "开展城市更新活动，应当遵循以下要求：", ["建立房屋使用全生命周期安全管理制度，加强房屋安全日常巡查和安全体检，及时发现和处置安全隐患", "以生活圈建设为重点，以完整社区建设和创新型产业社区、商务社区建设为主，提升社区宜居和街区经济圈水平", "落实无障碍环境建设要求，推进适老化、适儿化改造", "综合统筹地上地下空间，实施一体化提升改造，提高城市空间资源利用效率", "以微改造、拆改结合为主，盘活低效产业空间，提升经济效益，提高资产价值", "完善市政基础设施、公共服务设施，加强动态巡查、维护，提升城市功能品质", "按照海绵城市、韧性城市建设要求综合施策，提高城市排水、节水、防涝、防洪和防灾减灾能力", "优化绿化空间体系，进行绿色建筑建设改造，推动超低能耗建筑、低碳建筑规模化发展，提升城市生态环境品质", "尊重城市发展历史，有效保护和合理利用历史文化资源，延续城市特色风貌", "集成运用数字技术，推动形成城市智慧高效治理新体系", "国家和省、市规定的其他要求"]⟩
theorem rule_5c2b80da91fe_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c2b80da91fe_18.items[k]? = some s) (a : eligible e s) :
    review check_5c2b80da91fe_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5c2b80da91fe_18 e k s h a
example : tests check_5c2b80da91fe_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十六条（节选）　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：（一）在燃气设施上牵挂电线、设置广告标牌等；（二）在架空、桥下过河明设的燃气管道及附属设施上架设、悬空其他管道或者设施；（三）在地面管道线路、架空管道线路和管桥上行走、放置重物；（四）开挖沟渠、挖坑取土；（五）其他损坏或者危及燃气设施安全的行为。
清单禁止适用
-/
def check_d80167cab51c_26 : Rule := ⟨.prohibition, "在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：", ["在燃气设施上牵挂电线、设置广告标牌等", "在架空、桥下过河明设的燃气管道及附属设施上架设、悬空其他管道或者设施", "在地面管道线路、架空管道线路和管桥上行走、放置重物", "开挖沟渠、挖坑取土", "其他损坏或者危及燃气设施安全的行为"]⟩
theorem rule_d80167cab51c_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_d80167cab51c_26.items[k]? = some s) (a : eligible e s) :
    review check_d80167cab51c_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d80167cab51c_26 e k s h a
example : tests check_d80167cab51c_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
