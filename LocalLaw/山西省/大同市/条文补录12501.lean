import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二十条（节选）　因履行集体合同发生争议，协商不能解决的，集体合同双方可以向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可依法向人民法院起诉。
两处明示条件及对应事项核对
-/
def check_2c095083ca06_20 : Rule :=
  ⟨"因履行集体合同发生争议，协商不能解决的", "集体合同双方可以向劳动争议仲裁委员会申请仲裁", "对仲裁裁决不服的", "可依法向人民法院起诉", .independent⟩
theorem rule_2c095083ca06_20 (e : Evidence) :
    ((review check_2c095083ca06_20 e).1 = .refer check_2c095083ca06_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2c095083ca06_20.first = .yes) ∧
    ((review check_2c095083ca06_20 e).2 = .refer check_2c095083ca06_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2c095083ca06_20.second = .yes ∧ additional check_2c095083ca06_20 e = .yes) :=
  review_iff check_2c095083ca06_20 e
set_option maxRecDepth 4096 in
example : tests check_2c095083ca06_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十三条（节选）　在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由镇、乡人民政府责令停止建设、限期改正；逾期不改正的，责令拆除。
后续条件和初始情形分开核对
-/
def check_f61218c63b89_83 : Rule :=
  ⟨"在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由镇、乡人民政府责令停止建设、限期改正", "逾期不改正的", "责令拆除", .later⟩
theorem rule_f61218c63b89_83 (e : Evidence) :
    ((review check_f61218c63b89_83 e).1 = .refer check_f61218c63b89_83.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f61218c63b89_83.first = .yes) ∧
    ((review check_f61218c63b89_83 e).2 = .refer check_f61218c63b89_83.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f61218c63b89_83.second = .yes ∧ additional check_f61218c63b89_83 e = .yes) :=
  review_iff check_f61218c63b89_83 e
set_option maxRecDepth 4096 in
example : tests check_f61218c63b89_83 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
