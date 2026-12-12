import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十六条（节选）　市、县(区)人民政府应当依照有关规定，对见义勇为人员予以表彰、奖励并给予相关保障待遇。
并列行为核对
-/
def check_4bd7faafca9d_16 : Rule := ⟨"市、县(区)人民政府", "依照有关规定，对见义勇为人员予以表彰、奖励", .none, "给予相关保障待遇"⟩
theorem rule_4bd7faafca9d_16 (e : Evidence) :
    review check_4bd7faafca9d_16 e = .met ↔ fulfilled check_4bd7faafca9d_16 e :=
  met_iff check_4bd7faafca9d_16 e
example : tests check_4bd7faafca9d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十八条（节选）　市、县人民政府生态环境主管部门应当会同水行政部门，定期组织开展对水源水环境质量、水量和保护情况的综合评估，并将评估结果报告本级人民政府。
并列行为核对
-/
def check_84ac870ae1df_28 : Rule := ⟨"市、县人民政府生态环境主管部门", "会同水行政部门，定期组织开展对水源水环境质量、水量和保护情况的综合评估", .none, "将评估结果报告本级人民政府"⟩
theorem rule_84ac870ae1df_28 (e : Evidence) :
    review check_84ac870ae1df_28 e = .met ↔ fulfilled check_84ac870ae1df_28 e :=
  met_iff check_84ac870ae1df_28 e
example : tests check_84ac870ae1df_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十五条（节选）　依法取得地理标志使用权的单位和个人，应当按照相应标准和管理规范组织生产，并在产品、场所、广告宣传中规范使用地理标志。
并列行为核对
-/
def check_4376fc22870e_25 : Rule := ⟨"依法取得地理标志使用权的单位和个人，", "按照相应标准和管理规范组织生产", .none, "在产品、场所、广告宣传中规范使用地理标志"⟩
theorem rule_4376fc22870e_25 (e : Evidence) :
    review check_4376fc22870e_25 e = .met ↔ fulfilled check_4376fc22870e_25 e :=
  met_iff check_4376fc22870e_25 e
example : tests check_4376fc22870e_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
