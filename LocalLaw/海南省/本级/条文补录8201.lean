import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第九条（节选）　对国有农场已经依法确权发证的土地，现使用者没有合法使用依据的，应当退还给国有农场，
条件与行为同案核对
-/
def check_21ef2179a007_9 : Rule :=
  ⟨"对国有农场已经依法确权发证的土地，现使用者没有合法使用依据", .condition, .duty, "退还给国有农场"⟩
theorem rule_21ef2179a007_9 (e : Evidence) :
    review check_21ef2179a007_9 e = present check_21ef2179a007_9.mode ↔ matched check_21ef2179a007_9 e :=
  present_iff check_21ef2179a007_9 e
example : tests check_21ef2179a007_9 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十七条（节选）　各级人民政府及有关部门作出涉及公民、法人和其他组织切身利益且涉及面广、可能对社会稳定产生影响的重大行政决策，根据法律法规和其他规定，需要进行风险评估的，应当事先开展社会稳定风险评估，
条件与行为同案核对
-/
def check_efdd6ec6e3bf_17 : Rule :=
  ⟨"各级人民政府及有关部门作出涉及公民、法人和其他组织切身利益且涉及面广、可能对社会稳定产生影响的重大行政决策，根据法律法规和其他规定，需要进行风险评估", .condition, .duty, "事先开展社会稳定风险评估"⟩
theorem rule_efdd6ec6e3bf_17 (e : Evidence) :
    review check_efdd6ec6e3bf_17 e = present check_efdd6ec6e3bf_17.mode ↔ matched check_efdd6ec6e3bf_17 e :=
  present_iff check_efdd6ec6e3bf_17 e
example : tests check_efdd6ec6e3bf_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十九条（节选）　经人民调解委员会调解达成有给付内容且非即时履行的调解协议的，应当制作人民调解协议书，
条件与行为同案核对
-/
def check_78e0ec4873ab_29 : Rule :=
  ⟨"经人民调解委员会调解达成有给付内容且非即时履行的调解协议", .condition, .duty, "制作人民调解协议书"⟩
theorem rule_78e0ec4873ab_29 (e : Evidence) :
    review check_78e0ec4873ab_29 e = present check_78e0ec4873ab_29.mode ↔ matched check_78e0ec4873ab_29 e :=
  present_iff check_78e0ec4873ab_29 e
example : tests check_78e0ec4873ab_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十条（节选）　审计机关对被审计单位、有关部门和单位拒绝、阻碍、拖延审计整改工作的，可以通报批评，
条件与行为同案核对
-/
def check_c1ad6430e66b_60 : Rule :=
  ⟨"审计机关对被审计单位、有关部门和单位拒绝、阻碍、拖延审计整改工作", .condition, .option, "通报批评"⟩
theorem rule_c1ad6430e66b_60 (e : Evidence) :
    review check_c1ad6430e66b_60 e = present check_c1ad6430e66b_60.mode ↔ matched check_c1ad6430e66b_60 e :=
  present_iff check_c1ad6430e66b_60 e
example : tests check_c1ad6430e66b_60 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十二条（节选）　河长、湖长发现下一级河长、湖长存在河湖水环境监管不严、执法不力，整治过程拖延、推诿以及其他不作为、乱作为等情形的，可以约谈下一级河长、湖长，
条件与行为同案核对
-/
def check_74a952cfd2f9_12 : Rule :=
  ⟨"河长、湖长发现下一级河长、湖长存在河湖水环境监管不严、执法不力，整治过程拖延、推诿以及其他不作为、乱作为等情形", .condition, .option, "约谈下一级河长、湖长"⟩
theorem rule_74a952cfd2f9_12 (e : Evidence) :
    review check_74a952cfd2f9_12 e = present check_74a952cfd2f9_12.mode ↔ matched check_74a952cfd2f9_12 e :=
  present_iff check_74a952cfd2f9_12 e
example : tests check_74a952cfd2f9_12 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十七条（节选）　顾客有异议的，应当重新显示，
条件与行为同案核对
-/
def check_80853f44d315_17 : Rule :=
  ⟨"顾客有异议", .condition, .duty, "重新显示"⟩
theorem rule_80853f44d315_17 (e : Evidence) :
    review check_80853f44d315_17 e = present check_80853f44d315_17.mode ↔ matched check_80853f44d315_17 e :=
  present_iff check_80853f44d315_17 e
example : tests check_80853f44d315_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
