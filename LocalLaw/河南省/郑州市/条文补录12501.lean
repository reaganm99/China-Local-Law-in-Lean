import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十四条（节选）　以房屋设定抵押的，该房屋使用范围内的土地使用权同时抵押；以土地使用权设定抵押的，其地上建筑物、其他附着物同时抵押。
两处明示条件及对应事项核对
-/
def check_1f60d6f30c91_24 : Rule :=
  ⟨"以房屋设定抵押的", "该房屋使用范围内的土地使用权同时抵押", "以土地使用权设定抵押的", "其地上建筑物、其他附着物同时抵押", .independent⟩
theorem rule_1f60d6f30c91_24 (e : Evidence) :
    ((review check_1f60d6f30c91_24 e).1 = .refer check_1f60d6f30c91_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1f60d6f30c91_24.first = .yes) ∧
    ((review check_1f60d6f30c91_24 e).2 = .refer check_1f60d6f30c91_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1f60d6f30c91_24.second = .yes ∧ additional check_1f60d6f30c91_24 e = .yes) :=
  review_iff check_1f60d6f30c91_24 e
set_option maxRecDepth 4096 in
example : tests check_1f60d6f30c91_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三十七条（节选）　农民集体经济组织或个人使用的国有土地，经县级以上人民政府批准的，土地使用权确认给现使用者；未经批准的，经市、县（市）人民政府按有关规定处理后，再确认土地使用权。
两处明示条件及对应事项核对
-/
def check_3a24525bf72e_37 : Rule :=
  ⟨"农民集体经济组织或个人使用的国有土地，经县级以上人民政府批准的", "土地使用权确认给现使用者", "未经批准的", "经市、县（市）人民政府按有关规定处理后，再确认土地使用权", .independent⟩
theorem rule_3a24525bf72e_37 (e : Evidence) :
    ((review check_3a24525bf72e_37 e).1 = .refer check_3a24525bf72e_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_37.first = .yes) ∧
    ((review check_3a24525bf72e_37 e).2 = .refer check_3a24525bf72e_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_37.second = .yes ∧ additional check_3a24525bf72e_37 e = .yes) :=
  review_iff check_3a24525bf72e_37 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十七条（节选）　农民集体修建的道路、水利、电力、通讯等设施，占用农民集体所有的土地，有管理部门的，土地使用权确认给管理部门；无管理部门的，土地使用权确认给村民委员会或乡（镇）人民政府。
两处明示条件及对应事项核对
-/
def check_3a24525bf72e_47 : Rule :=
  ⟨"农民集体修建的道路、水利、电力、通讯等设施，占用农民集体所有的土地，有管理部门的", "土地使用权确认给管理部门", "无管理部门的", "土地使用权确认给村民委员会或乡（镇）人民政府", .independent⟩
theorem rule_3a24525bf72e_47 (e : Evidence) :
    ((review check_3a24525bf72e_47 e).1 = .refer check_3a24525bf72e_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_47.first = .yes) ∧
    ((review check_3a24525bf72e_47 e).2 = .refer check_3a24525bf72e_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_47.second = .yes ∧ additional check_3a24525bf72e_47 e = .yes) :=
  review_iff check_3a24525bf72e_47 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_47 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十九条（节选）　户口外迁户或农转非户的宅基地有房屋的，宅基地使用权确认给房屋产权所有者；无房屋的，土地使用权确认给土地所有者。
两处明示条件及对应事项核对
-/
def check_3a24525bf72e_49 : Rule :=
  ⟨"户口外迁户或农转非户的宅基地有房屋的", "宅基地使用权确认给房屋产权所有者", "无房屋的", "土地使用权确认给土地所有者", .independent⟩
theorem rule_3a24525bf72e_49 (e : Evidence) :
    ((review check_3a24525bf72e_49 e).1 = .refer check_3a24525bf72e_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_49.first = .yes) ∧
    ((review check_3a24525bf72e_49 e).2 = .refer check_3a24525bf72e_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_49.second = .yes ∧ additional check_3a24525bf72e_49 e = .yes) :=
  review_iff check_3a24525bf72e_49 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_49 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十二条（节选）　华侨在农村的房屋，自己居住、亲属居住或者委托他人管理的，其宅基地使用权确认给房屋产权所有者；无人居住、管理的，暂不确认宅基地使用权，房屋倒塌后的空地，土地使用权确认给土地所有者。
两处明示条件及对应事项核对
-/
def check_3a24525bf72e_52 : Rule :=
  ⟨"华侨在农村的房屋，自己居住、亲属居住或者委托他人管理的", "其宅基地使用权确认给房屋产权所有者", "无人居住、管理的", "暂不确认宅基地使用权，房屋倒塌后的空地，土地使用权确认给土地所有者", .independent⟩
theorem rule_3a24525bf72e_52 (e : Evidence) :
    ((review check_3a24525bf72e_52 e).1 = .refer check_3a24525bf72e_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_52.first = .yes) ∧
    ((review check_3a24525bf72e_52 e).2 = .refer check_3a24525bf72e_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a24525bf72e_52.second = .yes ∧ additional check_3a24525bf72e_52 e = .yes) :=
  review_iff check_3a24525bf72e_52 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_52 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十六条（节选）　使用自建供水设施供水的计划用水单位，因其未安装计量设施、计量设施发生故障或者其他原因无法计量的，由节约用水管理机构责令其限期安装或更换，并按前三个月平均用水量计量；逾期不安装或不更换的，按水泵额定流量每日运转二十四小时计算水量。
后续条件和初始情形分开核对
-/
def check_93431f97273a_16 : Rule :=
  ⟨"使用自建供水设施供水的计划用水单位，因其未安装计量设施、计量设施发生故障或者其他原因无法计量的", "由节约用水管理机构责令其限期安装或更换，并按前三个月平均用水量计量", "逾期不安装或不更换的", "按水泵额定流量每日运转二十四小时计算水量", .later⟩
theorem rule_93431f97273a_16 (e : Evidence) :
    ((review check_93431f97273a_16 e).1 = .refer check_93431f97273a_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93431f97273a_16.first = .yes) ∧
    ((review check_93431f97273a_16 e).2 = .refer check_93431f97273a_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93431f97273a_16.second = .yes ∧ additional check_93431f97273a_16 e = .yes) :=
  review_iff check_93431f97273a_16 e
set_option maxRecDepth 4096 in
example : tests check_93431f97273a_16 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十七条（节选）　计划用水单位超计划用水的，对超出部分按规定缴纳加价水费；逾期不缴纳的，按日加收超计划用水加价水费千分之五的滞纳金。
后续条件和初始情形分开核对
-/
def check_93431f97273a_17 : Rule :=
  ⟨"计划用水单位超计划用水的", "对超出部分按规定缴纳加价水费", "逾期不缴纳的", "按日加收超计划用水加价水费千分之五的滞纳金", .later⟩
theorem rule_93431f97273a_17 (e : Evidence) :
    ((review check_93431f97273a_17 e).1 = .refer check_93431f97273a_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93431f97273a_17.first = .yes) ∧
    ((review check_93431f97273a_17 e).2 = .refer check_93431f97273a_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93431f97273a_17.second = .yes ∧ additional check_93431f97273a_17 e = .yes) :=
  review_iff check_93431f97273a_17 e
set_option maxRecDepth 4096 in
example : tests check_93431f97273a_17 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
