import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文
第十条　开发区管委会履行下列职责：
（一）贯彻实施法律法规及相关政策，制定各项管理制度；
（二）行使国家、自治区赋予的经济管理和审批权限；
（三）编制和组织实施总体发展规划、土地利用总体规划和各专项发展规划；
（四）负责招商引资工作，按规定权限审批、审定、申报各类投资项目；
（五）负责区域内基础设施和公共服务设施的规划、建设和管理工作；
（六）负责财政预决算、国有资产管理、投融资和金融管理工作；
（七）负责开发区的项目申报、基础经济数据统计；
（八）负责各类进出口行政事务；
（九）负责开发区文化广播影视管理工作，按照规定权限审核、审批文化广播影视业务；
（十）负责中哈霍尔果斯国际边境合作中心及其配套区的管理协调工作；
（十一）协调金融、海关、检验检疫、边境检查、道路运输等相关部门的工作；
（十二）负责开发区相应社会管理和社会服务工作；
（十三）行使自治区人民政府委托的其他职权。
分项义务 · 「开发区管委会履行下列职责：」
-/
def check_8dbf4e1cf7ea_10 := review .obligation 13
theorem rule_8dbf4e1cf7ea_10 (xs : List Item) :
    check_8dbf4e1cf7ea_10 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_8dbf4e1cf7ea_10 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_8dbf4e1cf7ea_10 (List.replicate 13 .yes) = .clear := by decide
example : check_8dbf4e1cf7ea_10 (List.replicate 13 .unknown) = .pending := by decide
example : check_8dbf4e1cf7ea_10 (List.replicate 12 .no) = .wrongCount := by decide

end LocalLaw.Supplement
