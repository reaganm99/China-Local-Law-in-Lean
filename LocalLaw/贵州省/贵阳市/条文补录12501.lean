import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第三十条（节选）　人民调解员在任职期间有违反人民调解工作原则、纪律和失职行为，情节轻微的，由所在的人民调解委员会给予批评教育；情节严重的，由原选举或者聘任单位罢免或者解聘。
程度条件与前段情形分开核对
-/
def check_619a5241e8c3_30 : Rule :=
  ⟨"人民调解员在任职期间有违反人民调解工作原则、纪律和失职行为，情节轻微的", "由所在的人民调解委员会给予批评教育", "情节严重的", "由原选举或者聘任单位罢免或者解聘", .degree⟩
theorem rule_619a5241e8c3_30 (e : Evidence) :
    ((review check_619a5241e8c3_30 e).1 = .refer check_619a5241e8c3_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_619a5241e8c3_30.first = .yes) ∧
    ((review check_619a5241e8c3_30 e).2 = .refer check_619a5241e8c3_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_619a5241e8c3_30.second = .yes ∧ additional check_619a5241e8c3_30 e = .yes) :=
  review_iff check_619a5241e8c3_30 e
set_option maxRecDepth 4096 in
example : tests check_619a5241e8c3_30 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十六条（节选）　死者有亲属的，亲属是丧事承办人；没有亲属的，死者生前单位或者临终居住地的村（居）民委员会是丧事承办人。
两处明示条件及对应事项核对
-/
def check_db227fe0cec8_16 : Rule :=
  ⟨"死者有亲属的", "亲属是丧事承办人", "没有亲属的", "死者生前单位或者临终居住地的村（居）民委员会是丧事承办人", .independent⟩
theorem rule_db227fe0cec8_16 (e : Evidence) :
    ((review check_db227fe0cec8_16 e).1 = .refer check_db227fe0cec8_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db227fe0cec8_16.first = .yes) ∧
    ((review check_db227fe0cec8_16 e).2 = .refer check_db227fe0cec8_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_db227fe0cec8_16.second = .yes ∧ additional check_db227fe0cec8_16 e = .yes) :=
  review_iff check_db227fe0cec8_16 e
set_option maxRecDepth 4096 in
example : tests check_db227fe0cec8_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第三十五条（节选）　违反本条例第十二条第一项至四项，第十四条第一项、第二项，第十五条第一项、第二项规定的，责令限期改正；逾期不改正的，对直接主管人员和其他责任人员给予警告。
后续条件和初始情形分开核对
-/
def check_cf892b4be120_35 : Rule :=
  ⟨"违反本条例第十二条第一项至四项，第十四条第一项、第二项，第十五条第一项、第二项规定的", "责令限期改正", "逾期不改正的", "对直接主管人员和其他责任人员给予警告", .later⟩
theorem rule_cf892b4be120_35 (e : Evidence) :
    ((review check_cf892b4be120_35 e).1 = .refer check_cf892b4be120_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf892b4be120_35.first = .yes) ∧
    ((review check_cf892b4be120_35 e).2 = .refer check_cf892b4be120_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf892b4be120_35.second = .yes ∧ additional check_cf892b4be120_35 e = .yes) :=
  review_iff check_cf892b4be120_35 e
set_option maxRecDepth 4096 in
example : tests check_cf892b4be120_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十条（节选）　通过拍卖方式取得农村集体所有荒山、荒地使用权，已按照协议开发建设的，保护其合法权益；未按照协议开发建设的，由出让方依法收回用于环城林带建设。
两处明示条件及对应事项核对
-/
def check_3fda07564dcd_10 : Rule :=
  ⟨"通过拍卖方式取得农村集体所有荒山、荒地使用权，已按照协议开发建设的", "保护其合法权益", "未按照协议开发建设的", "由出让方依法收回用于环城林带建设", .independent⟩
theorem rule_3fda07564dcd_10 (e : Evidence) :
    ((review check_3fda07564dcd_10 e).1 = .refer check_3fda07564dcd_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3fda07564dcd_10.first = .yes) ∧
    ((review check_3fda07564dcd_10 e).2 = .refer check_3fda07564dcd_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3fda07564dcd_10.second = .yes ∧ additional check_3fda07564dcd_10 e = .yes) :=
  review_iff check_3fda07564dcd_10 e
set_option maxRecDepth 4096 in
example : tests check_3fda07564dcd_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
