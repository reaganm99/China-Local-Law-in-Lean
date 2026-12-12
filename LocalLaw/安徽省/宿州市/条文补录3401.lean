import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十八条（节选）　市、县（区）人民政府有关部门在制止餐饮浪费行为监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a359bb679691_28 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府有关部门在制止餐饮浪费行为监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a359bb679691_28 (e : Evidence) :
    review check_a359bb679691_28 e = .matched ↔ supported check_a359bb679691_28 e :=
  matched_iff check_a359bb679691_28 e
example : tests check_a359bb679691_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十七条（节选）　负有监督管理职责的有关部门及其工作人员在夹沟香稻米保护和发展工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_5457261f9b26_17 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有监督管理职责的有关部门及其工作人员在夹沟香稻米保护和发展工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5457261f9b26_17 (e : Evidence) :
    review check_5457261f9b26_17 e = .matched ↔ supported check_5457261f9b26_17 e :=
  matched_iff check_5457261f9b26_17 e
example : tests check_5457261f9b26_17 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第二十条（节选）　市、县（区）人民政府有关部门及其工作人员在高标准农田建设和保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_0245da39adc3_20 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府有关部门及其工作人员在高标准农田建设和保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_0245da39adc3_20 (e : Evidence) :
    review check_0245da39adc3_20 e = .matched ↔ supported check_0245da39adc3_20 e :=
  matched_iff check_0245da39adc3_20 e
example : tests check_0245da39adc3_20 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
