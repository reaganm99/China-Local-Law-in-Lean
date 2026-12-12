import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第四十八条（节选）　违反本条例规定，城市管理综合执法部门或者其他有关部门有下列情形之一的，对负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照户外广告规划或者行政许可权限、条件、程序等规定办理户外广告设施设置许可的；（二）索取、收受他人财物或者谋取其他利益的；（三）未履行监督检查职责，造成严重后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4e484efeb2e1_48 : Rule := ⟨"违反本条例规定，城市管理综合执法部门或者其他有关部门", "对负责的主管人员和其他直接责任人员依法给予处分", none, some "负责的主管人员和其他直接责任人员", .discipline,
    "未按照户外广告规划或者行政许可权限、条件、程序等规定办理户外广告设施设置许可的", ["索取、收受他人财物或者谋取其他利益的", "未履行监督检查职责，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4e484efeb2e1_48 (e : Evidence) :
    review check_4e484efeb2e1_48 e = .matched ↔ supported check_4e484efeb2e1_48 e :=
  matched_iff check_4e484efeb2e1_48 e
example : tests check_4e484efeb2e1_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十八条（节选）　违反本条例规定，水行政主管部门或者其他有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到举报不予查处的；（三）未按照规定审查水土保持设施设计的；（四）未按规定对水土保持预防和治理情况进行监督检查的；（五）其他未依照本条例规定履行职责的。
列举行为处分核对
-/
def check_de37a1221e66_28 : Rule := ⟨"违反本条例规定，水行政主管部门或者其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到举报不予查处的", "未按照规定审查水土保持设施设计的", "未按规定对水土保持预防和治理情况进行监督检查的", "其他未依照本条例规定履行职责的"]⟩
theorem rule_de37a1221e66_28 (e : Evidence) :
    review check_de37a1221e66_28 e = .matched ↔ supported check_de37a1221e66_28 e :=
  matched_iff check_de37a1221e66_28 e
example : tests check_de37a1221e66_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
