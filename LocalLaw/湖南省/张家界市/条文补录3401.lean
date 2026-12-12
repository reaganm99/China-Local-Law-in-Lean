import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第二十三条（节选）　国家工作人员在城镇绿化工作中违反本条例规定，有下列情形之一的，由其所在单位、监察机关或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自变更城镇绿线、改变城镇绿地性质和用途的；（二）违规核发规划许可的；（三）玩忽职守、滥用职权、徇私舞弊的；（四）包庇、纵容违法当事人，对依法应当处罚的绿化违法当事人不予处罚的;（五）其他在城镇绿化管理过程中应当追究责任的行为。
列举行为行政处分核对
-/
def check_2a96f01a021d_23 : Rule := ⟨"国家工作人员在城镇绿化工作中违反本条例规定，", "由其所在单位、监察机关或者上级主管部门给予行政处分", some "其所在单位、监察机关或者上级主管部门", none, .administrative,
    "擅自变更城镇绿线、改变城镇绿地性质和用途的", ["违规核发规划许可的", "玩忽职守、滥用职权、徇私舞弊的", "包庇、纵容违法当事人，对依法应当处罚的绿化违法当事人不予处罚的", "其他在城镇绿化管理过程中应当追究责任的行为"]⟩
theorem rule_2a96f01a021d_23 (e : Evidence) :
    review check_2a96f01a021d_23 e = .matched ↔ supported check_2a96f01a021d_23 e :=
  matched_iff check_2a96f01a021d_23 e
example : tests check_2a96f01a021d_23 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三十七条（节选）　负有扬尘污染防治监督管理职责部门的工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）扬尘污染信息等应当依法公开而未公开的；（二）对举报和投诉未及时处理或者未按规定及时移交有管辖权的部门处理的；（三）包庇、纵容扬尘污染违法行为的；（四）其他在扬尘污染防治中失职渎职的行为。
列举行为行政处分核对
-/
def check_9cc4ad6b4b80_37 : Rule := ⟨"负有扬尘污染防治监督管理职责部门的工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "扬尘污染信息等应当依法公开而未公开的", ["对举报和投诉未及时处理或者未按规定及时移交有管辖权的部门处理的", "包庇、纵容扬尘污染违法行为的", "其他在扬尘污染防治中失职渎职的行为"]⟩
theorem rule_9cc4ad6b4b80_37 (e : Evidence) :
    review check_9cc4ad6b4b80_37 e = .matched ↔ supported check_9cc4ad6b4b80_37 e :=
  matched_iff check_9cc4ad6b4b80_37 e
example : tests check_9cc4ad6b4b80_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
