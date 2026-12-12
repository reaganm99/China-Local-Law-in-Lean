import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十五条（节选）　在二里头遗址保护范围和建设控制地带内开展考古工作应当依法履行报批手续，
行动合法性核对
-/
def check_025ef944d995_15 : Rule := ⟨"在二里头遗址保护范围和建设控制地带内开展考古工作", .lawful, "依法", "履行报批手续"⟩
theorem rule_025ef944d995_15 (e : Evidence) :
    review check_025ef944d995_15 e = .met ↔ fulfilled check_025ef944d995_15 e :=
  met_iff check_025ef944d995_15 e
example : tests check_025ef944d995_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二十条（节选）　市、偃师区人民政府和二里头遗址所在地镇人民政府、街道办事处应当严格落实文物安全责任制，
办理程度核对
-/
def check_025ef944d995_20 : Rule := ⟨"市、偃师区人民政府和二里头遗址所在地镇人民政府、街道办事处", .quality, "严格", "落实文物安全责任制"⟩
theorem rule_025ef944d995_20 (e : Evidence) :
    review check_025ef944d995_20 e = .met ↔ fulfilled check_025ef944d995_20 e :=
  met_iff check_025ef944d995_20 e
example : tests check_025ef944d995_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十五条（节选）　在停车供需矛盾突出、土地资源紧张的区域，应当合理设置与城市风貌相协调的机械式立体停车设施。
办理程度核对
-/
def check_baf0b35fe86c_15 : Rule := ⟨"在停车供需矛盾突出、土地资源紧张的区域，", .quality, "合理", "设置与城市风貌相协调的机械式立体停车设施"⟩
theorem rule_baf0b35fe86c_15 (e : Evidence) :
    review check_baf0b35fe86c_15 e = .met ↔ fulfilled check_baf0b35fe86c_15 e :=
  met_iff check_baf0b35fe86c_15 e
example : tests check_baf0b35fe86c_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六十条（节选）　依法没收的违法建筑物、构筑物，应当依法移交同级财政部门登记处理；
行动合法性核对
-/
def check_a3a759068a4b_60 : Rule := ⟨"依法没收的违法建筑物、构筑物，", .lawful, "依法", "移交同级财政部门登记处理"⟩
theorem rule_a3a759068a4b_60 (e : Evidence) :
    review check_a3a759068a4b_60 e = .met ↔ fulfilled check_a3a759068a4b_60 e :=
  met_iff check_a3a759068a4b_60 e
example : tests check_a3a759068a4b_60 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十一条（节选）　城市轨道交通规划应当合理安排城市轨道交通不同线路之间，
办理程度核对
-/
def check_cbeff2c52096_11 : Rule := ⟨"城市轨道交通规划", .quality, "合理", "安排城市轨道交通不同线路之间"⟩
theorem rule_cbeff2c52096_11 (e : Evidence) :
    review check_cbeff2c52096_11 e = .met ↔ fulfilled check_cbeff2c52096_11 e :=
  met_iff check_cbeff2c52096_11 e
example : tests check_cbeff2c52096_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十条（节选）　监理单位应当依法对工程建设进行监理，
行动合法性核对
-/
def check_7af87f512e5e_20 : Rule := ⟨"监理单位", .lawful, "依法", "对工程建设进行监理"⟩
theorem rule_7af87f512e5e_20 (e : Evidence) :
    review check_7af87f512e5e_20 e = .met ↔ fulfilled check_7af87f512e5e_20 e :=
  met_iff check_7af87f512e5e_20 e
example : tests check_7af87f512e5e_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十三条（节选）　文化、新闻出版、广播电视等部门，应当充分发挥大众传播媒介和文艺团体的作用，
办理程度核对
-/
def check_745bc3093c10_13 : Rule := ⟨"文化、新闻出版、广播电视等部门，", .quality, "充分", "发挥大众传播媒介和文艺团体的作用"⟩
theorem rule_745bc3093c10_13 (e : Evidence) :
    review check_745bc3093c10_13 e = .met ↔ fulfilled check_745bc3093c10_13 e :=
  met_iff check_745bc3093c10_13 e
example : tests check_745bc3093c10_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十五条（节选）　公园的建设应当充分利用原有地形、地势、水体、植被和历史文化遗址等自然、人文条件。
办理程度核对
-/
def check_2c8faa8e105d_15 : Rule := ⟨"公园的建设", .quality, "充分", "利用原有地形、地势、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_2c8faa8e105d_15 (e : Evidence) :
    review check_2c8faa8e105d_15 e = .met ↔ fulfilled check_2c8faa8e105d_15 e :=
  met_iff check_2c8faa8e105d_15 e
example : tests check_2c8faa8e105d_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十八条（节选）　建筑业、园林绿化、环境卫生及住宅小区、单位内部的生态环境用水，应当优先利用中水和其他再生水。
行动优先性核对
-/
def check_e0e9044255aa_28 : Rule := ⟨"建筑业、园林绿化、环境卫生及住宅小区、单位内部的生态环境用水，", .priority, "优先", "利用中水和其他再生水"⟩
theorem rule_e0e9044255aa_28 (e : Evidence) :
    review check_e0e9044255aa_28 e = .met ↔ fulfilled check_e0e9044255aa_28 e :=
  met_iff check_e0e9044255aa_28 e
example : tests check_e0e9044255aa_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
