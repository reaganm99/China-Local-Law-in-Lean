import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第六条（节选）　市、县级市地名主管部门应当依据国土空间总体规划，结合当地自然地理特征、历史沿革、人文背景和城乡建设现状、特点，会同有关部门编制和调整本行政区域地名规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_38bfce2b8504_6 : Rule := ⟨"市、县级市地名主管部门应当依据国土空间总体规划，结合当地自然地理特征、历史沿革、人文背景和城乡建设现状、特点，会同有关部门编制和调整本行政区域地名规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_38bfce2b8504_6 (e : Evidence) : review check_38bfce2b8504_6 e = .met ↔ inOrder check_38bfce2b8504_6 e :=
  ordered_iff check_38bfce2b8504_6 e
example : tests check_38bfce2b8504_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第九条（节选）　市、县级市城市照明行政主管部门应当依据国民经济和社会发展总体规划、城市总体规划，会同城乡规划、财政等部门编制城市照明专项规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_40e31bcb6950_9 : Rule := ⟨"市、县级市城市照明行政主管部门应当依据国民经济和社会发展总体规划、城市总体规划，会同城乡规划、财政等部门编制城市照明专项规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_40e31bcb6950_9 (e : Evidence) : review check_40e31bcb6950_9 e = .met ↔ inOrder check_40e31bcb6950_9 e :=
  ordered_iff check_40e31bcb6950_9 e
example : tests check_40e31bcb6950_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十一条（节选）　永久性绿地名录由市、县级市城市绿化行政主管部门会同自然资源规划行政主管部门组织编制，报本级人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_de93a6ce8d7a_31 : Rule := ⟨"永久性绿地名录由市、县级市城市绿化行政主管部门会同自然资源规划行政主管部门组织编制，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_de93a6ce8d7a_31 (e : Evidence) : review check_de93a6ce8d7a_31 e = .met ↔ inOrder check_de93a6ce8d7a_31 e :=
  ordered_iff check_de93a6ce8d7a_31 e
example : tests check_de93a6ce8d7a_31 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十六条（节选）　市、县级市、区档案行政管理部门应当根据实际情况定期调整同级综合档案馆进馆单位名册，报同级人民政府审定后予以公布。
报批后单项程序核对
-/
def check_494774c1e335_16 : Rule := ⟨"市、县级市、区档案行政管理部门应当根据实际情况定期调整同级综合档案馆进馆单位名册，", "报", "同级人民政府", .decision, .publish, none⟩
theorem rule_494774c1e335_16 (e : Evidence) : review check_494774c1e335_16 e = .met ↔ inOrder check_494774c1e335_16 e :=
  ordered_iff check_494774c1e335_16 e
example : tests check_494774c1e335_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第九条（节选）　市、县级市住房城乡建设部门应当会同自然资源规划、市政园林、水利、交通运输、生态环境等部门，组织编制海绵城市专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_7af869af640b_9 : Rule := ⟨"市、县级市住房城乡建设部门应当会同自然资源规划、市政园林、水利、交通运输、生态环境等部门，组织编制海绵城市专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_7af869af640b_9 (e : Evidence) : review check_7af869af640b_9 e = .met ↔ inOrder check_7af869af640b_9 e :=
  ordered_iff check_7af869af640b_9 e
example : tests check_7af869af640b_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十七条（节选）　市级重要湿地名录的确定和调整，由市湿地行政主管部门会同有关部门提出，报市人民政府批准后公布，
报批后单项程序核对
-/
def check_11af47361a40_17 : Rule := ⟨"市级重要湿地名录的确定和调整，由市湿地行政主管部门会同有关部门提出，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_11af47361a40_17 (e : Evidence) : review check_11af47361a40_17 e = .met ↔ inOrder check_11af47361a40_17 e :=
  ordered_iff check_11af47361a40_17 e
example : tests check_11af47361a40_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二十七条（节选）　新菜地开发建设基金的使用由市、县级市农业行政部门提出使用计划，报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_94962c93f18d_27 : Rule := ⟨"新菜地开发建设基金的使用由市、县级市农业行政部门提出使用计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_94962c93f18d_27 (e : Evidence) : review check_94962c93f18d_27 e = .met ↔ inOrder check_94962c93f18d_27 e :=
  ordered_iff check_94962c93f18d_27 e
example : tests check_94962c93f18d_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
