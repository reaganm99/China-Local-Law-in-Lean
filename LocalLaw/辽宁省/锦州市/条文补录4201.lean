import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十八条（节选）　违反本条例规定，有下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变海岸带保护与利用规划的；（二）未依法履行海岸带保护、修复职责的；（三）违法批准占用海岸带的；（四）未按照规定建立健全和执行海岸带保护与利用管理巡查制度的；（五）接到投诉、举报，未按照规定及时处理的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_305e53522c2a_18 : Rule := ⟨"违反本条例规定，有", "下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "擅自改变海岸带保护与利用规划的", "未依法履行海岸带保护、修复职责的", ["违法批准占用海岸带的", "未按照规定建立健全和执行海岸带保护与利用管理巡查制度的", "接到投诉、举报，未按照规定及时处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_305e53522c2a_18 (e : Evidence) :
    review check_305e53522c2a_18 e = .triggered ↔ hit check_305e53522c2a_18 e :=
  hit_iff check_305e53522c2a_18 e
example : tests check_305e53522c2a_18 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
