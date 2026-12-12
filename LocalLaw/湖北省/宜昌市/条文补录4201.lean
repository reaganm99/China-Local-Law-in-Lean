import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第二十九条（节选）　国家机关及其工作人员在电动自行车监督管理工作中滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，由其所在单位、上级主管部门或者监察机关依法处理；构成犯罪的，依法追究刑事责任：（一）未依照规定对电动自行车生产、销售、维修市场进行检查的；（二）未依照本条例规定办理电动自行车登记、行驶证、号牌的；（三）发现违法行为不予查处，或者接到投诉、举报不予处理的；（四）有其他违反本条例规定情形的。
列举情形择一核对
-/
def check_86e94c4effaf_29 : Rule := ⟨"国家机关及其工作人员在电动自行车监督管理工作中滥用职权、玩忽职守、徇私舞弊，有", "下列情形之一的，由其所在单位、上级主管部门或者监察机关依法处理；构成犯罪的，依法追究刑事责任",
    "未依照规定对电动自行车生产、销售、维修市场进行检查的", "未依照本条例规定办理电动自行车登记、行驶证、号牌的", ["发现违法行为不予查处，或者接到投诉、举报不予处理的", "有其他违反本条例规定情形的"], some "有其他违反本条例规定情形的"⟩
theorem rule_86e94c4effaf_29 (e : Evidence) :
    review check_86e94c4effaf_29 e = .triggered ↔ hit check_86e94c4effaf_29 e :=
  hit_iff check_86e94c4effaf_29 e
example : tests check_86e94c4effaf_29 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
