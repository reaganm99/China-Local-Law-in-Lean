import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第九条（节选）　应急备用水源以及开采矿泉水、地热温泉等地下水取水工程项目及其取水量，由具有管辖权的市、县人民政府水行政主管部门经科学论证，报省人民政府水行政主管部门核准后予以公布。
报批后单项程序核对
-/
def check_696461d51eb4_9 : Rule := ⟨"应急备用水源以及开采矿泉水、地热温泉等地下水取水工程项目及其取水量，由具有管辖权的市、县人民政府水行政主管部门经科学论证，", "报", "省人民政府水行政主管部门", .confirmation, .publish, none⟩
theorem rule_696461d51eb4_9 (e : Evidence) : review check_696461d51eb4_9 e = .met ↔ inOrder check_696461d51eb4_9 e :=
  ordered_iff check_696461d51eb4_9 e
example : tests check_696461d51eb4_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第六条（节选）　省教育行政部门负责制定教师资格制度实施办法，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_1f943f699e04_6 : Rule := ⟨"省教育行政部门负责制定教师资格制度实施办法，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_1f943f699e04_6 (e : Evidence) : review check_1f943f699e04_6 e = .met ↔ inOrder check_1f943f699e04_6 e :=
  ordered_iff check_1f943f699e04_6 e
example : tests check_1f943f699e04_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十一条（节选）　本行政区域内的水量分配方案，由当地水行政主管部门制定，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_4f3523a4c652_21 : Rule := ⟨"本行政区域内的水量分配方案，由当地水行政主管部门制定，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_4f3523a4c652_21 (e : Evidence) : review check_4f3523a4c652_21 e = .met ↔ inOrder check_4f3523a4c652_21 e :=
  ordered_iff check_4f3523a4c652_21 e
example : tests check_4f3523a4c652_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第十五条（节选）　乡镇行政区域界线的标准画法图，由省民政部门和省自然资源主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_fa85c2912a87_15 : Rule := ⟨"乡镇行政区域界线的标准画法图，由省民政部门和省自然资源主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_fa85c2912a87_15 (e : Evidence) : review check_fa85c2912a87_15 e = .met ↔ inOrder check_fa85c2912a87_15 e :=
  ordered_iff check_fa85c2912a87_15 e
example : tests check_fa85c2912a87_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三十六条（节选）　本条例规定罚款处罚的具体适用额度，按照省卫生计生行政主管部门制定的行政处罚自由裁量标准，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_cbdfd8f27e8b_36 : Rule := ⟨"本条例规定罚款处罚的具体适用额度，按照省卫生计生行政主管部门制定的行政处罚自由裁量标准，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_cbdfd8f27e8b_36 (e : Evidence) : review check_cbdfd8f27e8b_36 e = .met ↔ inOrder check_cbdfd8f27e8b_36 e :=
  ordered_iff check_cbdfd8f27e8b_36 e
example : tests check_cbdfd8f27e8b_36 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
