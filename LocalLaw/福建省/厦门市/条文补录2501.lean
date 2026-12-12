import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第九条（节选）　编制城乡规划应当依法确定规划的强制性内容。
行动合法性核对
-/
def check_480b70ef33e5_9 : Rule := ⟨"编制城乡规划", .lawful, "依法", "确定规划的强制性内容"⟩
theorem rule_480b70ef33e5_9 (e : Evidence) :
    review check_480b70ef33e5_9 e = .met ↔ fulfilled check_480b70ef33e5_9 e :=
  met_iff check_480b70ef33e5_9 e
example : tests check_480b70ef33e5_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十一条（节选）　过芸溪、瑶山溪、后溪、东西溪、深青溪、官浔溪、埭头溪、龙东溪、九溪等流域，应当严格控制围填流域等改变河道自然属性的活动；
办理程度核对
-/
def check_993539fdd7ec_21 : Rule := ⟨"过芸溪、瑶山溪、后溪、东西溪、深青溪、官浔溪、埭头溪、龙东溪、九溪等流域，", .quality, "严格", "控制围填流域等改变河道自然属性的活动"⟩
theorem rule_993539fdd7ec_21 (e : Evidence) :
    review check_993539fdd7ec_21 e = .met ↔ fulfilled check_993539fdd7ec_21 e :=
  met_iff check_993539fdd7ec_21 e
example : tests check_993539fdd7ec_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四条（节选）　市人民政府应当优先解决低收入家庭住房困难，
行动优先性核对
-/
def check_8714938a5e45_4 : Rule := ⟨"市人民政府", .priority, "优先", "解决低收入家庭住房困难"⟩
theorem rule_8714938a5e45_4 (e : Evidence) :
    review check_8714938a5e45_4 e = .met ↔ fulfilled check_8714938a5e45_4 e :=
  met_iff check_8714938a5e45_4 e
example : tests check_8714938a5e45_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
