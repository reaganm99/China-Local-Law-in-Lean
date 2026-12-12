import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第十八条（节选）　主办单位和协办单位应当积极协调沟通，
办理程度核对
-/
def check_abd9cb42a643_18 : Rule := ⟨"主办单位和协办单位", .quality, "积极", "协调沟通"⟩
theorem rule_abd9cb42a643_18 (e : Evidence) :
    review check_abd9cb42a643_18 e = .met ↔ fulfilled check_abd9cb42a643_18 e :=
  met_iff check_abd9cb42a643_18 e
example : tests check_abd9cb42a643_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十五条（节选）　编制立法规划、拟订立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_eed50226ea34_15 : Rule := ⟨"编制立法规划、拟订立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_eed50226ea34_15 (e : Evidence) :
    review check_eed50226ea34_15 e = .met ↔ fulfilled check_eed50226ea34_15 e :=
  met_iff check_eed50226ea34_15 e
example : tests check_eed50226ea34_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十一条（节选）　用人单位实行承包经营，承包方拖欠员工工资的，发包方应当依法承担相应的法律责任。
行动合法性核对
-/
def check_6ddc9235b69d_51 : Rule := ⟨"用人单位实行承包经营，承包方拖欠员工工资的，发包方", .lawful, "依法", "承担相应的法律责任"⟩
theorem rule_6ddc9235b69d_51 (e : Evidence) :
    review check_6ddc9235b69d_51 e = .met ↔ fulfilled check_6ddc9235b69d_51 e :=
  met_iff check_6ddc9235b69d_51 e
example : tests check_6ddc9235b69d_51 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四条（节选）　国家机关、社会团体、行业协会和其他组织应当积极支持工会依法开展活动，
办理程度核对
-/
def check_9e380eab44db_4 : Rule := ⟨"国家机关、社会团体、行业协会和其他组织", .quality, "积极", "支持工会依法开展活动"⟩
theorem rule_9e380eab44db_4 (e : Evidence) :
    review check_9e380eab44db_4 e = .met ↔ fulfilled check_9e380eab44db_4 e :=
  met_iff check_9e380eab44db_4 e
example : tests check_9e380eab44db_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十一条（节选）　街道、社区应当积极创造条件，
办理程度核对
-/
def check_9e380eab44db_21 : Rule := ⟨"街道、社区", .quality, "积极", "创造条件"⟩
theorem rule_9e380eab44db_21 (e : Evidence) :
    review check_9e380eab44db_21 e = .met ↔ fulfilled check_9e380eab44db_21 e :=
  met_iff check_9e380eab44db_21 e
example : tests check_9e380eab44db_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十九条（节选）　施工单位应当按照经审查批准的施工图设计文件和工程建设强制性标准进行施工，
行动与明示依据核对
-/
def check_0fff5969e256_29 : Rule := ⟨"施工单位", .reference, "按照经审查批准的施工图设计文件和工程建设强制性标准", "进行施工"⟩
theorem rule_0fff5969e256_29 (e : Evidence) :
    review check_0fff5969e256_29 e = .met ↔ fulfilled check_0fff5969e256_29 e :=
  met_iff check_0fff5969e256_29 e
example : tests check_0fff5969e256_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十八条（节选）　违法从事职业训练活动，给劳动者造成损失的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_7dfff63d680e_38 : Rule := ⟨"违法从事职业训练活动，给劳动者造成损失的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_7dfff63d680e_38 (e : Evidence) :
    review check_7dfff63d680e_38 e = .met ↔ fulfilled check_7dfff63d680e_38 e :=
  met_iff check_7dfff63d680e_38 e
example : tests check_7dfff63d680e_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十八条（节选）　凡具备粉煤灰综合利用条件的建设工程，应当充分利用粉煤灰及其制品；
办理程度核对
-/
def check_b8df6aa54308_28 : Rule := ⟨"凡具备粉煤灰综合利用条件的建设工程，", .quality, "充分", "利用粉煤灰及其制品"⟩
theorem rule_b8df6aa54308_28 (e : Evidence) :
    review check_b8df6aa54308_28 e = .met ↔ fulfilled check_b8df6aa54308_28 e :=
  met_iff check_b8df6aa54308_28 e
example : tests check_b8df6aa54308_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
