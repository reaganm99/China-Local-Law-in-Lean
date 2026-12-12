import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第六条（节选）　居民委员会、村民委员会和业主委员会、物业服务企业应当做好下列工作：（一）开展依法养犬、文明养犬的宣传教育；（二）协助收集有关养犬的信息；（三）就本区域内养犬管理有关事项制定公约并监督执行；（四）劝阻、制止违法养犬行为，劝阻、制止无效的，及时向有关部门报告；（五）依法调解因养犬引起的纠纷；（六）其他养犬管理相关工作。
清单义务适用
-/
def check_eca105f5abf1_6 : Rule := ⟨.duty, "居民委员会、村民委员会和业主委员会、物业服务企业应当做好下列工作：", ["开展依法养犬、文明养犬的宣传教育", "协助收集有关养犬的信息", "就本区域内养犬管理有关事项制定公约并监督执行", "劝阻、制止违法养犬行为，劝阻、制止无效的，及时向有关部门报告", "依法调解因养犬引起的纠纷", "其他养犬管理相关工作"]⟩
theorem rule_eca105f5abf1_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_eca105f5abf1_6.items[k]? = some s) (a : eligible e s) :
    review check_eca105f5abf1_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eca105f5abf1_6 e k s h a
example : tests check_eca105f5abf1_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十五条（节选）　物业服务企业应当履行以下义务：（一）按照物业服务合同约定，提供物业服务；（二）按照规定每年公布物业服务费收支情况；（三）及时向业主、物业使用人告知安全合理使用物业的注意事项；（四）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；（五）协助有关部门提供社区服务，开展社区文化活动；（六）法律、法规规定或者物业服务合同约定的其他义务。
清单义务适用
-/
def check_f884e4c798b8_25 : Rule := ⟨.duty, "物业服务企业应当履行以下义务：", ["按照物业服务合同约定，提供物业服务", "按照规定每年公布物业服务费收支情况", "及时向业主、物业使用人告知安全合理使用物业的注意事项", "接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务", "协助有关部门提供社区服务，开展社区文化活动", "法律、法规规定或者物业服务合同约定的其他义务"]⟩
theorem rule_f884e4c798b8_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f884e4c798b8_25.items[k]? = some s) (a : eligible e s) :
    review check_f884e4c798b8_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f884e4c798b8_25 e k s h a
example : tests check_f884e4c798b8_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第二十条（节选）　环境保护行政主管部门应当做好下列工作：（一）拟定或者审查饮用水水源保护区和准保护区划定方案；（二）会同水行政等部门编制饮用水水源环境保护规划，经本级人民政府批准后组织实施；（三）组织对本行政区域内饮用水水源保护区的水环境质量进行监测，定期发布饮用水水源水质信息；（四）对本行政区域内影响饮用水水源环境的污染物排放行为进行调查、处理；（五）督促重点水污染物排放单位、供水单位编制饮用水水源污染事故应急方案，指导应急演练；（六）组织实施本行政区域饮用水水源环境保护目标责任制考核评价工作。
清单义务适用
-/
def check_6db625576631_20 : Rule := ⟨.duty, "环境保护行政主管部门应当做好下列工作：", ["拟定或者审查饮用水水源保护区和准保护区划定方案", "会同水行政等部门编制饮用水水源环境保护规划，经本级人民政府批准后组织实施", "组织对本行政区域内饮用水水源保护区的水环境质量进行监测，定期发布饮用水水源水质信息", "对本行政区域内影响饮用水水源环境的污染物排放行为进行调查、处理", "督促重点水污染物排放单位、供水单位编制饮用水水源污染事故应急方案，指导应急演练", "组织实施本行政区域饮用水水源环境保护目标责任制考核评价工作"]⟩
theorem rule_6db625576631_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_6db625576631_20.items[k]? = some s) (a : eligible e s) :
    review check_6db625576631_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6db625576631_20 e k s h a
example : tests check_6db625576631_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
