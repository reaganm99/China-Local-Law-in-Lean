import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十一条（节选）　符合下列条件之一的，业主应当在街道办事处、乡镇人民政府的组织指导下召开首次业主大会会议，成立业主大会：（一）交付的房屋专有部分面积达到建筑物总面积百分之五十以上的；（二）交付的房屋套数达到总套数百分之五十以上的；（三）自首位业主入住之日起满两年且已入住户数比例达到百分之二十的。
列举条件择一核对
-/
def check_f1658a0f6288_11 : Rule := ⟨"符合", "下列条件之一的，业主应当在街道办事处、乡镇人民政府的组织指导下召开首次业主大会会议，成立业主大会",
    "交付的房屋专有部分面积达到建筑物总面积百分之五十以上的", "交付的房屋套数达到总套数百分之五十以上的", ["自首位业主入住之日起满两年且已入住户数比例达到百分之二十的"], none⟩
theorem rule_f1658a0f6288_11 (e : Evidence) :
    review check_f1658a0f6288_11 e = .triggered ↔ hit check_f1658a0f6288_11 e :=
  hit_iff check_f1658a0f6288_11 e
example : tests check_f1658a0f6288_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第三十六条（节选）　城市管理执法部门、其他有关行政主管部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；造成损失的，依法赔偿；构成犯罪的，依法追究刑事责任：（一）未依照法定程序进行行政执法的；（二）违反规定收费、罚款或者依法处罚未出具专用收据的；（三）侮辱、打骂当事人的；（四）故意损坏、擅自处理或者侵占当事人物品的；（五）玩忽职守、滥用职权、徇私舞弊、贪污受贿等行为的；（六）法律、法规规定的其他违法行为。
列举行为择一核对
-/
def check_4a8c5ce4c918_36 : Rule := ⟨"城市管理执法部门、其他有关行政主管部门及其工作人员有", "下列行为之一的，由其所在单位或者上级主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；造成损失的，依法赔偿；构成犯罪的，依法追究刑事责任",
    "未依照法定程序进行行政执法的", "违反规定收费、罚款或者依法处罚未出具专用收据的", ["侮辱、打骂当事人的", "故意损坏、擅自处理或者侵占当事人物品的", "玩忽职守、滥用职权、徇私舞弊、贪污受贿等行为的", "法律、法规规定的其他违法行为"], some "法律、法规规定的其他违法行为"⟩
theorem rule_4a8c5ce4c918_36 (e : Evidence) :
    review check_4a8c5ce4c918_36 e = .triggered ↔ hit check_4a8c5ce4c918_36 e :=
  hit_iff check_4a8c5ce4c918_36 e
example : tests check_4a8c5ce4c918_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
