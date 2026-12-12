import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十八条（节选）　大同古城内不得擅自进行下列建设行为：（一）新建、扩建、改建、翻建建筑物；（二）进行建筑物立面装修；（三）设置店名牌匾，设立户外广告设施；（四）其他影响大同古城整体环境和传统风貌的建设行为。
逐项禁令核对
-/
def check_f61218c63b89_28 : Rule := ⟨.prohibition, "大同古城内不得擅自进行下列建设行为：", ["新建、扩建、改建、翻建建筑物", "进行建筑物立面装修", "设置店名牌匾，设立户外广告设施", "其他影响大同古城整体环境和传统风貌的建设行为"]⟩
theorem rule_f61218c63b89_28 (e : Evidence) (k : Nat) (s : String) (h : check_f61218c63b89_28.items[k]? = some s) :
    (review check_f61218c63b89_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f61218c63b89_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f61218c63b89_28 e k s h, applicable check_f61218c63b89_28 e k s h⟩
example : probes check_f61218c63b89_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十二条（节选）　市规划和自然资源主管部门应当组织下列人员进行矿产资源法律、法规和煤炭储量管理业务知识培训：（一）煤矿采矿权人的法定代表人；（二）煤炭矿山企业主管地质测量工作的主要负责人；（三）从事地质测量工作的专业技术人员；（四）其他有关人员。
逐项履行核对
-/
def check_a58592d3c24a_32 : Rule := ⟨.duty, "市规划和自然资源主管部门应当组织下列人员进行矿产资源法律、法规和煤炭储量管理业务知识培训：", ["煤矿采矿权人的法定代表人", "煤炭矿山企业主管地质测量工作的主要负责人", "从事地质测量工作的专业技术人员", "其他有关人员"]⟩
theorem rule_a58592d3c24a_32 (e : Evidence) (k : Nat) (s : String) (h : check_a58592d3c24a_32.items[k]? = some s) :
    (review check_a58592d3c24a_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a58592d3c24a_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a58592d3c24a_32 e k s h, applicable check_a58592d3c24a_32 e k s h⟩
example : probes check_a58592d3c24a_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十八条（节选）　在办理交接查验手续时，建设单位应当向物业服务企业移交下列资料：（一）物业移交明细表；（二）物业规划图、竣工总平面图；（三）单体建筑、结构、设备竣工图；（四）共用配套设施、地下管网工程竣工图；（五）设施设备的安装、使用和维护保养说明书、电路示意图等技术资料；（六）物业及配套设施的产权清单；（七）经审核验收的物业管理用房资料；（八）环保、绿化等相关工程的综合验收资料；（九）物业质量保修文件和物业使用说明书；（十）物业管理所必需的其他资料。
逐项履行核对
-/
def check_e3545483c009_28 : Rule := ⟨.duty, "在办理交接查验手续时，建设单位应当向物业服务企业移交下列资料：", ["物业移交明细表", "物业规划图、竣工总平面图", "单体建筑、结构、设备竣工图", "共用配套设施、地下管网工程竣工图", "设施设备的安装、使用和维护保养说明书、电路示意图等技术资料", "物业及配套设施的产权清单", "经审核验收的物业管理用房资料", "环保、绿化等相关工程的综合验收资料", "物业质量保修文件和物业使用说明书", "物业管理所必需的其他资料"]⟩
theorem rule_e3545483c009_28 (e : Evidence) (k : Nat) (s : String) (h : check_e3545483c009_28.items[k]? = some s) :
    (review check_e3545483c009_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e3545483c009_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e3545483c009_28 e k s h, applicable check_e3545483c009_28 e k s h⟩
example : probes check_e3545483c009_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十二条（节选）　物业服务企业在物业管理活动中享有下列权利：（一）根据法律、法规的规定和物业服务合同的约定，制定相关工作制度；（二）根据物业服务合同实施物业管理，收取物业服务费用；（三）选择专业性服务企业承担专项服务；（四）制止损害物业或者其他侵害业主公共利益的行为；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_e3545483c009_32 : Rule := ⟨.right, "物业服务企业在物业管理活动中享有下列权利：", ["根据法律、法规的规定和物业服务合同的约定，制定相关工作制度", "根据物业服务合同实施物业管理，收取物业服务费用", "选择专业性服务企业承担专项服务", "制止损害物业或者其他侵害业主公共利益的行为", "法律、法规规定的其他权利"]⟩
theorem rule_e3545483c009_32 (e : Evidence) (k : Nat) (s : String) (h : check_e3545483c009_32.items[k]? = some s) :
    (review check_e3545483c009_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e3545483c009_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e3545483c009_32 e k s h, applicable check_e3545483c009_32 e k s h⟩
example : probes check_e3545483c009_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
