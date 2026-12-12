import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第九条（节选）　市、县（区）级公益林，分别由市、县（区）林业行政主管部门会同财政部门根据公益林建设发展规划组织区划，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_849f0217b32c_9 : Rule := ⟨"市、县（区）级公益林，分别由市、县（区）林业行政主管部门会同财政部门根据公益林建设发展规划组织区划，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_849f0217b32c_9 (e : Evidence) : review check_849f0217b32c_9 e = .met ↔ inOrder check_849f0217b32c_9 e :=
  ordered_iff check_849f0217b32c_9 e
example : tests check_849f0217b32c_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十五条（节选）　自历史建筑确定公布之日起一年内，会同同级文化广电和旅游、自然资源等部门完成历史建筑保护方案（图则）编制工作，报本级人民政府批准后公布施行。
报批后两项程序核对
-/
def check_341b2698eb44_25 : Rule := ⟨"自历史建筑确定公布之日起一年内，会同同级文化广电和旅游、自然资源等部门完成历史建筑保护方案（图则）编制工作，", "报", "本级人民政府", .approval, .publish, some .commence⟩
theorem rule_341b2698eb44_25 (e : Evidence) : review check_341b2698eb44_25 e = .met ↔ inOrder check_341b2698eb44_25 e :=
  ordered_iff check_341b2698eb44_25 e
example : tests check_341b2698eb44_25 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第三条（节选）　市人民政府水行政主管部门会同住房和城乡建设、生态环境等有关部门结合本市水生态、水环境保护需要，按照应保必保的原则编制城市内河湖泊保护管理名录，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_fc0bdabb3c50_3 : Rule := ⟨"市人民政府水行政主管部门会同住房和城乡建设、生态环境等有关部门结合本市水生态、水环境保护需要，按照应保必保的原则编制城市内河湖泊保护管理名录，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_fc0bdabb3c50_3 (e : Evidence) : review check_fc0bdabb3c50_3 e = .met ↔ inOrder check_fc0bdabb3c50_3 e :=
  ordered_iff check_fc0bdabb3c50_3 e
example : tests check_fc0bdabb3c50_3 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
