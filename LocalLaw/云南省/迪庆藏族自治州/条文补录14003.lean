import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十一条（节选）　国家机关及其工作人员有下列行为之一的，由其所在单位或者上级主管部门、监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定程序实施行政管理和执法的；（二）违规收费或者收缴罚款后不出具专用票据的；（三）侵犯当事人合法权益的；（四）其他违反法律、法规规定的行为。
列举行为择一核对
-/
def check_1d9ccb0f1607_41 : Rule := ⟨"国家机关及其工作人员有", "下列行为之一的，由其所在单位或者上级主管部门、监察机关依法给予处分；构成犯罪的，依法追究刑事责任",
    "未按照法定程序实施行政管理和执法的", "违规收费或者收缴罚款后不出具专用票据的", ["侵犯当事人合法权益的", "其他违反法律、法规规定的行为"], some "其他违反法律、法规规定的行为"⟩
theorem rule_1d9ccb0f1607_41 (e : Evidence) :
    review check_1d9ccb0f1607_41 e = .triggered ↔ hit check_1d9ccb0f1607_41 e :=
  hit_iff check_1d9ccb0f1607_41 e
example : tests check_1d9ccb0f1607_41 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
