import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第二十五条（节选）　对餐厨垃圾负有监督管理职责的部门及其工作人员，有下列行为之一的，由其主管部门或者上级机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定的职权和程序，核发餐厨垃圾收集、运输和处置服务许可证的；（二）不履行监督管理职责，发现违法行为或者接到违法行为举报，未依法查处的；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为择一核对
-/
def check_5d81d5b50af1_25 : Rule := ⟨"对餐厨垃圾负有监督管理职责的部门及其工作人员，有", "下列行为之一的，由其主管部门或者上级机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "违反规定的职权和程序，核发餐厨垃圾收集、运输和处置服务许可证的", "不履行监督管理职责，发现违法行为或者接到违法行为举报，未依法查处的", ["其他玩忽职守、滥用职权、徇私舞弊的行为"], some "其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_5d81d5b50af1_25 (e : Evidence) :
    review check_5d81d5b50af1_25 e = .triggered ↔ hit check_5d81d5b50af1_25 e :=
  hit_iff check_5d81d5b50af1_25 e
example : tests check_5d81d5b50af1_25 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
