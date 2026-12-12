import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第二十四条（节选）　万寿岩遗址保护管理有关部门、机构及其工作人员在遗址保护管理中违反本条例规定，有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依照万寿岩遗址保护规划实施遗址保护的；（二）将遗址保护经费挪作他用的；（三）未采取保护措施导致遗址及其环境遭受破坏的；（四）未履行保护职责造成文物被盗或者损坏的；（五）未制止与遗址保护、利用无关的建设活动的；（六）其他滥用职权、玩忽职守、徇私舞弊的情形。
列举行为处分核对
-/
def check_c289e5bf08d1_24 : Rule := ⟨"万寿岩遗址保护管理有关部门、机构及其工作人员在遗址保护管理中违反本条例规定，", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "未依照万寿岩遗址保护规划实施遗址保护的", ["将遗址保护经费挪作他用的", "未采取保护措施导致遗址及其环境遭受破坏的", "未履行保护职责造成文物被盗或者损坏的", "未制止与遗址保护、利用无关的建设活动的", "其他滥用职权、玩忽职守、徇私舞弊的情形"]⟩
theorem rule_c289e5bf08d1_24 (e : Evidence) :
    review check_c289e5bf08d1_24 e = .matched ↔ supported check_c289e5bf08d1_24 e :=
  matched_iff check_c289e5bf08d1_24 e
example : tests check_c289e5bf08d1_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第三十一条（节选）　有关单位及其工作人员违反本条例的规定，在公共文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_1ad5a704dfeb_31 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "有关单位及其工作人员违反本条例的规定，在公共文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_1ad5a704dfeb_31 (e : Evidence) :
    review check_1ad5a704dfeb_31 e = .matched ↔ supported check_1ad5a704dfeb_31 e :=
  matched_iff check_1ad5a704dfeb_31 e
example : tests check_1ad5a704dfeb_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第三十六条（节选）　城市园林绿化有关部门违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定对城市园林绿化有关事项进行审核、审批的；（二）对依法应当受理的投诉举报不受理的；（三）对依法应当予以制止、处罚的违法行为不予制止、处罚的；（四）法律、法规规定的其他违法情形。
列举行为处分核对
-/
def check_44748d93c05a_36 : Rule := ⟨"城市园林绿化有关部门违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定对城市园林绿化有关事项进行审核、审批的", ["对依法应当受理的投诉举报不受理的", "对依法应当予以制止、处罚的违法行为不予制止、处罚的", "法律、法规规定的其他违法情形"]⟩
theorem rule_44748d93c05a_36 (e : Evidence) :
    review check_44748d93c05a_36 e = .matched ↔ supported check_44748d93c05a_36 e :=
  matched_iff check_44748d93c05a_36 e
example : tests check_44748d93c05a_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
