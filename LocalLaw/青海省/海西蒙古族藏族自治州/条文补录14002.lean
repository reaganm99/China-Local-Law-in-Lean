import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十七条（节选）　县级以上人民政府及有关部门的公职人员或者其他有关工作人员，有下列行为之一的，由其主管部门或者上级机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定的职权和程序，核发餐厨垃圾收集、运输和处置服务许可证的；（二）不履行监督管理职责，发现违法行为或者接到违法行为举报，未依法查处的；（三）其他在管理工作中玩忽职守、滥用职权、徇私舞弊的行为。
列举行为择一核对
-/
def check_bbb4d94bbf9f_27 : Rule := ⟨"县级以上人民政府及有关部门的公职人员或者其他有关工作人员，有", "下列行为之一的，由其主管部门或者上级机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "违反规定的职权和程序，核发餐厨垃圾收集、运输和处置服务许可证的", "不履行监督管理职责，发现违法行为或者接到违法行为举报，未依法查处的", ["其他在管理工作中玩忽职守、滥用职权、徇私舞弊的行为"], some "其他在管理工作中玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_bbb4d94bbf9f_27 (e : Evidence) :
    review check_bbb4d94bbf9f_27 e = .triggered ↔ hit check_bbb4d94bbf9f_27 e :=
  hit_iff check_bbb4d94bbf9f_27 e
example : tests check_bbb4d94bbf9f_27 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
