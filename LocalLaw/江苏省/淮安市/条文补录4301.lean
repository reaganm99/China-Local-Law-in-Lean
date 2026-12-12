import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十四条（节选）　在历史文化街区内进行建设活动，应当符合保护规划确定的建设控制规定并遵守下列要求：（一）在核心保护范围内，除新建、扩建必要的基础设施、公共服务设施外，不得进行新建、扩建活动；（二）在核心保护范围内，拆除历史建筑以外的建（构）筑物或者其他设施的，应当依法履行审批手续；（三）修建道路、地下工程以及其他市政公用设施的，应当采取有效保护措施，不得损害保护对象；（四）设置户外广告、招牌、雨棚、连廊、环境卫生设施等外部设施或者对建（构）筑物外部进行装饰的，应当与街区历史风貌相协调；（五）新建、改造城市管线应当入地埋设，因条件限制无法入地埋设的，应当进行隐蔽或者技术处理，确保符合保护要求。
逐项履行核对
-/
def check_97295f9ae7d5_14 : Rule := ⟨.duty, "在历史文化街区内进行建设活动，应当符合保护规划确定的建设控制规定并遵守下列要求：", ["在核心保护范围内，除新建、扩建必要的基础设施、公共服务设施外，不得进行新建、扩建活动", "在核心保护范围内，拆除历史建筑以外的建（构）筑物或者其他设施的，应当依法履行审批手续", "修建道路、地下工程以及其他市政公用设施的，应当采取有效保护措施，不得损害保护对象", "设置户外广告、招牌、雨棚、连廊、环境卫生设施等外部设施或者对建（构）筑物外部进行装饰的，应当与街区历史风貌相协调", "新建、改造城市管线应当入地埋设，因条件限制无法入地埋设的，应当进行隐蔽或者技术处理，确保符合保护要求"]⟩
theorem rule_97295f9ae7d5_14 (e : Evidence) (k : Nat) (s : String) (h : check_97295f9ae7d5_14.items[k]? = some s) :
    (review check_97295f9ae7d5_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_97295f9ae7d5_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_97295f9ae7d5_14 e k s h, applicable check_97295f9ae7d5_14 e k s h⟩
example : probes check_97295f9ae7d5_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十六条（节选）　业主在住宅物业管理中，享有下列权利：（一）接受物业服务企业按照物业服务合同约定提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会、物业管理委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共用部分、共用设施设备、相关场地使用及收益情况享有知情权和监督权；（九）监督物业共用部分、共用设施设备住宅专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_103ab5ba880e_16 : Rule := ⟨.right, "业主在住宅物业管理中，享有下列权利：", ["接受物业服务企业按照物业服务合同约定提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会、物业管理委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共用部分、共用设施设备、相关场地使用及收益情况享有知情权和监督权", "监督物业共用部分、共用设施设备住宅专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_103ab5ba880e_16 (e : Evidence) (k : Nat) (s : String) (h : check_103ab5ba880e_16.items[k]? = some s) :
    (review check_103ab5ba880e_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_103ab5ba880e_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_103ab5ba880e_16 e k s h, applicable check_103ab5ba880e_16 e k s h⟩
example : probes check_103ab5ba880e_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十五条（节选）　公民应当自觉遵守下列公共秩序行为规范：（一）在公共场所衣着整洁，举止得体，语言文明，讲普通话，用规范字；（二）等候服务自觉排队，使用垂直电梯先下后上，自动扶梯有序上下；（三）在生产、经营、生活、娱乐等活动中不产生超过排放标准的噪声；（四）不得从建筑物、构筑物向外（下）抛掷物品；（五）不得在道路上打谷晒场。
逐项履行核对
-/
def check_da58e444018b_15 : Rule := ⟨.duty, "公民应当自觉遵守下列公共秩序行为规范：", ["在公共场所衣着整洁，举止得体，语言文明，讲普通话，用规范字", "等候服务自觉排队，使用垂直电梯先下后上，自动扶梯有序上下", "在生产、经营、生活、娱乐等活动中不产生超过排放标准的噪声", "不得从建筑物、构筑物向外（下）抛掷物品", "不得在道路上打谷晒场"]⟩
theorem rule_da58e444018b_15 (e : Evidence) (k : Nat) (s : String) (h : check_da58e444018b_15.items[k]? = some s) :
    (review check_da58e444018b_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_da58e444018b_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_da58e444018b_15 e k s h, applicable check_da58e444018b_15 e k s h⟩
example : probes check_da58e444018b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
