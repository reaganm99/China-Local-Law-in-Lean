import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第二十三条（节选）　有关公职人员在城市市容和环境卫生管理工作中不依法履行职责的，由有关机关依法给予处分。
履职行为处分核对
-/
def check_7e4537d1923e_23 : Rule := ⟨"", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "有关公职人员在城市市容和环境卫生管理工作中不依法履行职责的", []⟩
theorem rule_7e4537d1923e_23 (e : Evidence) :
    review check_7e4537d1923e_23 e = .matched ↔ supported check_7e4537d1923e_23 e :=
  matched_iff check_7e4537d1923e_23 e
example : tests check_7e4537d1923e_23 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十六条（节选）　违反本条例规定，公职人员玩忽职守、滥用职权、徇私舞弊的，由有关机关依法给予处分。
履职行为处分核对
-/
def check_272fcc10bcc2_16 : Rule := ⟨"", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "违反本条例规定，公职人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_272fcc10bcc2_16 (e : Evidence) :
    review check_272fcc10bcc2_16 e = .matched ↔ supported check_272fcc10bcc2_16 e :=
  matched_iff check_272fcc10bcc2_16 e
example : tests check_272fcc10bcc2_16 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
