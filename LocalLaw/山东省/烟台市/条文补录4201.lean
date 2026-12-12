import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十七条（节选）　违反本条例规定，市、县（市、区）人民政府及其有关部门以及乡、镇人民政府和街道办事处，有下列行为之一的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）侵占、挪用全民阅读工作资金的；（二）擅自拆除、侵占、挪用公共阅读设施，或者改变其功能、用途，或者妨碍其正常运行的；（三）未依照本条例规定重建公共阅读设施的；（四）存在其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为择一核对
-/
def check_0c6c2b6f14c4_47 : Rule := ⟨"违反本条例规定，市、县（市、区）人民政府及其有关部门以及乡、镇人民政府和街道办事处，有", "下列行为之一的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "侵占、挪用全民阅读工作资金的", "擅自拆除、侵占、挪用公共阅读设施，或者改变其功能、用途，或者妨碍其正常运行的", ["未依照本条例规定重建公共阅读设施的", "存在其他滥用职权、玩忽职守、徇私舞弊行为的"], some "存在其他滥用职权、玩忽职守、徇私舞弊行为的"⟩
theorem rule_0c6c2b6f14c4_47 (e : Evidence) :
    review check_0c6c2b6f14c4_47 e = .triggered ↔ hit check_0c6c2b6f14c4_47 e :=
  hit_iff check_0c6c2b6f14c4_47 e
example : tests check_0c6c2b6f14c4_47 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十八条（节选）　违反本条例规定，公共阅读设施管理单位有下列情形之一的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定对公众开放的；（二）未公示服务项目和开放时间的；（三）未建立安全管理制度的；（四）因管理不善造成损失的。
列举情形择一核对
-/
def check_0c6c2b6f14c4_48 : Rule := ⟨"违反本条例规定，公共阅读设施管理单位有", "下列情形之一的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "未按照规定对公众开放的", "未公示服务项目和开放时间的", ["未建立安全管理制度的", "因管理不善造成损失的"], none⟩
theorem rule_0c6c2b6f14c4_48 (e : Evidence) :
    review check_0c6c2b6f14c4_48 e = .triggered ↔ hit check_0c6c2b6f14c4_48 e :=
  hit_iff check_0c6c2b6f14c4_48 e
example : tests check_0c6c2b6f14c4_48 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十一条（节选）　符合下列条件之一的山体，应当列入重点保护名录：（一）风景名胜区、自然保护区、森林公园、湿地公园、地质公园、国有林场、饮用水水源保护区内的；（二）自然形态完整、景观原生独特的；（三）重要交通干线两侧的；（四）具有历史文化保护价值的；（五）对生态、景观或者居民生活具有重要影响的；（六）经评估确定应当重点保护的其他山体。
列举条件择一核对
-/
def check_7fc810291c8b_11 : Rule := ⟨"符合", "下列条件之一的山体，应当列入重点保护名录",
    "风景名胜区、自然保护区、森林公园、湿地公园、地质公园、国有林场、饮用水水源保护区内的", "自然形态完整、景观原生独特的", ["重要交通干线两侧的", "具有历史文化保护价值的", "对生态、景观或者居民生活具有重要影响的", "经评估确定应当重点保护的其他山体"], none⟩
theorem rule_7fc810291c8b_11 (e : Evidence) :
    review check_7fc810291c8b_11 e = .triggered ↔ hit check_7fc810291c8b_11 e :=
  hit_iff check_7fc810291c8b_11 e
example : tests check_7fc810291c8b_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
