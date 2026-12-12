import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第十条（节选）　符合下列条件之一，业主应当在街道办事处、乡镇人民政府的组织指导下召开首次业主大会会议，成立业主大会：（一）交付的房屋专有部分面积达到建筑物总面积百分之五十以上的；（二）交付的房屋套数达到总套数百分之五十以上的；（三）自首位业主入住之日起满两年且已入住户数比例达到百分之二十的。
列举条件择一核对
-/
def check_9f9e3262f5df_10 : Rule := ⟨"符合", "下列条件之一，业主应当在街道办事处、乡镇人民政府的组织指导下召开首次业主大会会议，成立业主大会",
    "交付的房屋专有部分面积达到建筑物总面积百分之五十以上的", "交付的房屋套数达到总套数百分之五十以上的", ["自首位业主入住之日起满两年且已入住户数比例达到百分之二十的"], none⟩
theorem rule_9f9e3262f5df_10 (e : Evidence) :
    review check_9f9e3262f5df_10 e = .triggered ↔ hit check_9f9e3262f5df_10 e :=
  hit_iff check_9f9e3262f5df_10 e
example : tests check_9f9e3262f5df_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
