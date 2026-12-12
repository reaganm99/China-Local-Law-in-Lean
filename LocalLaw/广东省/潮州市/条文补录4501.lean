import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十一条（节选）　市生态环境主管部门会同发展和改革、自然资源、林业、农业农村、水务等主管部门组织编制凤凰山区域生态环境保护规划，经上一级生态环境主管部门审查后，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_fcdadaa00a97_11 : Rule := ⟨"市生态环境主管部门会同发展和改革、自然资源、林业、农业农村、水务等主管部门组织编制凤凰山区域生态环境保护规划，经上一级生态环境主管部门审查后，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_fcdadaa00a97_11 (e : Evidence) : review check_fcdadaa00a97_11 e = .met ↔ inOrder check_fcdadaa00a97_11 e :=
  ordered_iff check_fcdadaa00a97_11 e
example : tests check_fcdadaa00a97_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第七条（节选）　市文化主管部门会同民族事务等有关部门，组织编制本行政区域畲族文化保护与传承总体规划，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_87f4c2b0d161_7 : Rule := ⟨"市文化主管部门会同民族事务等有关部门，组织编制本行政区域畲族文化保护与传承总体规划，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_87f4c2b0d161_7 (e : Evidence) : review check_87f4c2b0d161_7 e = .met ↔ inOrder check_87f4c2b0d161_7 e :=
  ordered_iff check_87f4c2b0d161_7 e
example : tests check_87f4c2b0d161_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二条（节选）　本条例所称韩江流域是指本市行政区域内韩江干流和东溪、西溪、北溪等河道、分支流的集雨范围以及人工引水工程，具体范围由市水行政主管部门划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_2c098f55f5e7_2 : Rule := ⟨"本条例所称韩江流域是指本市行政区域内韩江干流和东溪、西溪、北溪等河道、分支流的集雨范围以及人工引水工程，具体范围由市水行政主管部门划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_2c098f55f5e7_2 (e : Evidence) : review check_2c098f55f5e7_2 e = .met ↔ inOrder check_2c098f55f5e7_2 e :=
  ordered_iff check_2c098f55f5e7_2 e
example : tests check_2c098f55f5e7_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二条（节选）　本条例所称黄冈河流域是指本市行政区域内黄冈河干流和九村溪、食饭溪、新塘溪、浮滨溪、东山溪、新圩溪、樟溪、联饶溪等所有分支流以及汤溪水库、胜利水库、牛角笼水库、大潭水库等各类水库、山塘的集雨范围以及人工引水工程，具体范围由市水行政主管部门会同饶平县人民政府划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_e2c06bf84c40_2 : Rule := ⟨"本条例所称黄冈河流域是指本市行政区域内黄冈河干流和九村溪、食饭溪、新塘溪、浮滨溪、东山溪、新圩溪、樟溪、联饶溪等所有分支流以及汤溪水库、胜利水库、牛角笼水库、大潭水库等各类水库、山塘的集雨范围以及人工引水工程，具体范围由市水行政主管部门会同饶平县人民政府划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_e2c06bf84c40_2 (e : Evidence) : review check_e2c06bf84c40_2 e = .met ↔ inOrder check_e2c06bf84c40_2 e :=
  ordered_iff check_e2c06bf84c40_2 e
example : tests check_e2c06bf84c40_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
