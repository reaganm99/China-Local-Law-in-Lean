import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十五条（节选）　网格化服务管理事项清单的编制和调整，由县（区）网格化工作机构组织有关主管部门（单位）、专家开展调研论证、评估审核，报县（区）人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_d6dd2227706e_15 : Rule := ⟨"网格化服务管理事项清单的编制和调整，由县（区）网格化工作机构组织有关主管部门（单位）、专家开展调研论证、评估审核，", "报", "县（区）人民政府", .approval, .publicNotice, none⟩
theorem rule_d6dd2227706e_15 (e : Evidence) : review check_d6dd2227706e_15 e = .met ↔ inOrder check_d6dd2227706e_15 e :=
  ordered_iff check_d6dd2227706e_15 e
example : tests check_d6dd2227706e_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十条（节选）　早市、夜市、摊区、临时农副产品交易点的经营时间和场地由县（区）人民政府市容环境卫生行政主管部门确定，报同级人民政府批准后公布。
报批后单项程序核对
-/
def check_e4c724de63d9_30 : Rule := ⟨"早市、夜市、摊区、临时农副产品交易点的经营时间和场地由县（区）人民政府市容环境卫生行政主管部门确定，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_e4c724de63d9_30 (e : Evidence) : review check_e4c724de63d9_30 e = .met ↔ inOrder check_e4c724de63d9_30 e :=
  ordered_iff check_e4c724de63d9_30 e
example : tests check_e4c724de63d9_30 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十七条（节选）　分类投放、收集、运输和处置的范围、标准和方法，由市、县人民政府市容环境卫生行政主管部门制定，报同级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_e4c724de63d9_37 : Rule := ⟨"分类投放、收集、运输和处置的范围、标准和方法，由市、县人民政府市容环境卫生行政主管部门制定，", "报", "同级人民政府", .approval, .publish, some .implement⟩
theorem rule_e4c724de63d9_37 (e : Evidence) : review check_e4c724de63d9_37 e = .met ↔ inOrder check_e4c724de63d9_37 e :=
  ordered_iff check_e4c724de63d9_37 e
example : tests check_e4c724de63d9_37 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二条（节选）　农村地区的生活垃圾分类具体管理办法，由县（区）人民政府根据实际制定，报市人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_9ddc0d9a03f8_2 : Rule := ⟨"农村地区的生活垃圾分类具体管理办法，由县（区）人民政府根据实际制定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_9ddc0d9a03f8_2 (e : Evidence) : review check_9ddc0d9a03f8_2 e = .met ↔ inOrder check_9ddc0d9a03f8_2 e :=
  ordered_iff check_9ddc0d9a03f8_2 e
example : tests check_9ddc0d9a03f8_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
