import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十三条（节选）　城市更新项目符合下列情形之一的，可以不计入容积率、建筑密度指标核算：（一）建筑底层架空部分作为公共绿地、停车位、通道等，跨越城市公共空间向公众开放的公共连廊，规划确定保留的文保单位、文物建筑、历史建筑和工业遗产建筑等对公众开放使用的，其建筑面积不计入容积率；（二）为满足安全、环保、无障碍标准而增设必要的消防楼梯、交通连廊、管道井、无障碍设施、电梯、室外停车棚、立体停车设施等附属设施的，增加的建筑规模可以不计入建筑密度。
列举情形择一核对
-/
def check_bf961083adc0_33 : Rule := ⟨"城市更新项目符合", "下列情形之一的，可以不计入容积率、建筑密度指标核算",
    "建筑底层架空部分作为公共绿地、停车位、通道等，跨越城市公共空间向公众开放的公共连廊，规划确定保留的文保单位、文物建筑、历史建筑和工业遗产建筑等对公众开放使用的，其建筑面积不计入容积率", "为满足安全、环保、无障碍标准而增设必要的消防楼梯、交通连廊、管道井、无障碍设施、电梯、室外停车棚、立体停车设施等附属设施的，增加的建筑规模可以不计入建筑密度", [], none⟩
theorem rule_bf961083adc0_33 (e : Evidence) :
    review check_bf961083adc0_33 e = .triggered ↔ hit check_bf961083adc0_33 e :=
  hit_iff check_bf961083adc0_33 e
example : tests check_bf961083adc0_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
