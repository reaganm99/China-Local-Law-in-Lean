import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第二十二条（节选）　市、县（区）人民政府有关部门和乡（镇）人民政府工作人员有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员，依法依规给予处分；构成犯罪的，依法追究刑事责任：（一）对符合法定条件的建房人拒不受理或者未按照规定受理申请事项；（二）未按照规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故;（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_853157b2be41_22 : Rule := ⟨"市、县（区）人民政府有关部门和乡（镇）人民政府工作人员", "对负有直接责任的主管人员和其他直接责任人员，依法依规给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "对符合法定条件的建房人拒不受理或者未按照规定受理申请事项", ["未按照规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_853157b2be41_22 (e : Evidence) :
    review check_853157b2be41_22 e = .matched ↔ supported check_853157b2be41_22 e :=
  matched_iff check_853157b2be41_22 e
example : tests check_853157b2be41_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四十八条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定不公开大气环境相关信息的；（二）对环境违法行为进行包庇的；（三）对应当查处的违法行为不予查处的；（四）其他滥用职权、玩忽职守、徇私舞弊和弄虚作假的。
列举行为行政处分核对
-/
def check_e7df511470a1_48 : Rule := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反规定不公开大气环境相关信息的", ["对环境违法行为进行包庇的", "对应当查处的违法行为不予查处的", "其他滥用职权、玩忽职守、徇私舞弊和弄虚作假的"]⟩
theorem rule_e7df511470a1_48 (e : Evidence) :
    review check_e7df511470a1_48 e = .matched ↔ supported check_e7df511470a1_48 e :=
  matched_iff check_e7df511470a1_48 e
example : tests check_e7df511470a1_48 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第三十五条（节选）　爱卫会和相关行政主管部门的工作人员在爱国卫生工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_3ae52e018cc5_35 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "爱卫会和相关行政主管部门的工作人员在爱国卫生工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3ae52e018cc5_35 (e : Evidence) :
    review check_3ae52e018cc5_35 e = .matched ↔ supported check_3ae52e018cc5_35 e :=
  matched_iff check_3ae52e018cc5_35 e
example : tests check_3ae52e018cc5_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第三十八条（节选）　供热行政主管部门以及有关部门的工作人员，在集中供热管理工作中玩忽职守、滥用职权、徇私舞弊的，对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分;
履职行为行政处分核对
-/
def check_574e8e95fe28_38 : Rule := ⟨"", "对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "供热行政主管部门以及有关部门的工作人员，在集中供热管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_574e8e95fe28_38 (e : Evidence) :
    review check_574e8e95fe28_38 e = .matched ↔ supported check_574e8e95fe28_38 e :=
  matched_iff check_574e8e95fe28_38 e
example : tests check_574e8e95fe28_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
