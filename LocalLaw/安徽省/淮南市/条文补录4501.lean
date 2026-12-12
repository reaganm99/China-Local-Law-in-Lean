import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第六条（节选）　市、县地名主管部门应当依据城乡规划，结合当地自然地理特征、人文历史和城乡建设现状、特点，会同有关部门编制本行政区域地名规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_d817c29c4d9b_6 : Rule := ⟨"市、县地名主管部门应当依据城乡规划，结合当地自然地理特征、人文历史和城乡建设现状、特点，会同有关部门编制本行政区域地名规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_d817c29c4d9b_6 (e : Evidence) : review check_d817c29c4d9b_6 e = .met ↔ inOrder check_d817c29c4d9b_6 e :=
  ordered_iff check_d817c29c4d9b_6 e
example : tests check_d817c29c4d9b_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第五条（节选）　市、县城乡规划主管部门应当会同有关部门，依据有关法律、法规和国家、省有关规范、标准，结合实际，制定本地城乡规划有关技术规定，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_52f23aa4c87d_5 : Rule := ⟨"市、县城乡规划主管部门应当会同有关部门，依据有关法律、法规和国家、省有关规范、标准，结合实际，制定本地城乡规划有关技术规定，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_52f23aa4c87d_5 (e : Evidence) : review check_52f23aa4c87d_5 e = .met ↔ inOrder check_52f23aa4c87d_5 e :=
  ordered_iff check_52f23aa4c87d_5 e
example : tests check_52f23aa4c87d_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十九条（节选）　保障性住房的轮候、分配、收回、回购的具体办法，由市房地产行政主管部门会同有关部门制定，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_9e2aeb89dcff_39 : Rule := ⟨"保障性住房的轮候、分配、收回、回购的具体办法，由市房地产行政主管部门会同有关部门制定，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_9e2aeb89dcff_39 (e : Evidence) : review check_9e2aeb89dcff_39 e = .met ↔ inOrder check_9e2aeb89dcff_39 e :=
  ordered_iff check_9e2aeb89dcff_39 e
example : tests check_9e2aeb89dcff_39 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
