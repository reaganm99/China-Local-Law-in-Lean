import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第三十四条（节选）　城市管理主管部门和相关部门工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的申请人核发建筑垃圾处置核准文件的；（二）对符合条件的申请人不予核发建筑垃圾处置核准文件或者未在法定期限内核发建筑垃圾处置核准文件的；（三）对违反本条例的行为未依法及时处理的；（四）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_72e9a35c3025_34 : Rule := ⟨"城市管理主管部门和相关部门工作人员", "依法给予处分", none, none, .discipline,
    "对不符合条件的申请人核发建筑垃圾处置核准文件的", ["对符合条件的申请人不予核发建筑垃圾处置核准文件或者未在法定期限内核发建筑垃圾处置核准文件的", "对违反本条例的行为未依法及时处理的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_72e9a35c3025_34 (e : Evidence) :
    review check_72e9a35c3025_34 e = .matched ↔ supported check_72e9a35c3025_34 e :=
  matched_iff check_72e9a35c3025_34 e
example : tests check_72e9a35c3025_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第三十四条（节选）　建设行政主管部门和其他行政机关的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊、失职渎职的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分；
履职行为行政处分核对
-/
def check_77217e2e99d3_34 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员，依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "建设行政主管部门和其他行政机关的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊、失职渎职的", []⟩
theorem rule_77217e2e99d3_34 (e : Evidence) :
    review check_77217e2e99d3_34 e = .matched ↔ supported check_77217e2e99d3_34 e :=
  matched_iff check_77217e2e99d3_34 e
example : tests check_77217e2e99d3_34 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十七条（节选）　水行政主管部门、水网管理单位及其工作人员不履行监督管理职责，或者发现违法行为不予查处的，依法给予行政处分。
履职行为行政处分核对
-/
def check_f6018a5a9fe2_37 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "水行政主管部门、水网管理单位及其工作人员不履行监督管理职责，或者发现违法行为不予查处的", []⟩
theorem rule_f6018a5a9fe2_37 (e : Evidence) :
    review check_f6018a5a9fe2_37 e = .matched ↔ supported check_f6018a5a9fe2_37 e :=
  matched_iff check_f6018a5a9fe2_37 e
example : tests check_f6018a5a9fe2_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
