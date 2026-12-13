import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第三十二条（节选）　承办单位及其工作人员违反本办法规定，不履行法定职责，对办理代表建议、批评和意见相互推诿、敷衍塞责的，由所在单位或者上级机关给予批评教育并责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_880eefcdc7c9_32 : Rule :=
  ⟨"承办单位及其工作人员违反本办法规定，不履行法定职责，对办理代表建议、批评和意见相互推诿、敷衍塞责的", "由所在单位或者上级机关给予批评教育并责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_880eefcdc7c9_32 (e : Evidence) :
    ((review check_880eefcdc7c9_32 e).1 = .refer check_880eefcdc7c9_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_880eefcdc7c9_32.first = .yes) ∧
    ((review check_880eefcdc7c9_32 e).2 = .refer check_880eefcdc7c9_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_880eefcdc7c9_32.second = .yes ∧ additional check_880eefcdc7c9_32 e = .yes) :=
  review_iff check_880eefcdc7c9_32 e
set_option maxRecDepth 4096 in
example : tests check_880eefcdc7c9_32 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
