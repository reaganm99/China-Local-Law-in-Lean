import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第四十四条（节选）　违反本条例规定，在风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案未经省人民政府有关主管部门核准，县级以上地方人民政府有关部门核发选址意见书的，对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_c261f9d6802e_44 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，在风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案未经省人民政府有关主管部门核准，县级以上地方人民政府有关部门核发选址意见书的", []⟩
theorem rule_c261f9d6802e_44 (e : Evidence) :
    review check_c261f9d6802e_44 e = .matched ↔ supported check_c261f9d6802e_44 e :=
  matched_iff check_c261f9d6802e_44 e
example : tests check_c261f9d6802e_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
