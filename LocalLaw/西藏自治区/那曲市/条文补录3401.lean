import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三十五条（节选）　违反本条例规定，各级人民政府、有关部门在那曲冬虫夏草保护和管理工作中不依法履行职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5972f075a288_35 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府、有关部门在那曲冬虫夏草保护和管理工作中不依法履行职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_5972f075a288_35 (e : Evidence) :
    review check_5972f075a288_35 e = .matched ↔ supported check_5972f075a288_35 e :=
  matched_iff check_5972f075a288_35 e
example : tests check_5972f075a288_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第三十二条（节选）　各级人民政府、有关部门在饮用水水源地保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_fad54f77c27e_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、有关部门在饮用水水源地保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_fad54f77c27e_32 (e : Evidence) :
    review check_fad54f77c27e_32 e = .matched ↔ supported check_fad54f77c27e_32 e :=
  matched_iff check_fad54f77c27e_32 e
example : tests check_fad54f77c27e_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
