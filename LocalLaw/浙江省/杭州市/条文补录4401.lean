import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十条（节选）　城市供水工程的设计方案，应征求城市公共供水企业意见，由城市供水行政主管部门会同有关部门进行审查。
会同分工核对
-/
def check_0d59ff57251f_20 : Rule := ⟨"城市供水工程的设计方案，应征求城市公共供水企业意见，", "城市供水行政主管部门", .assignment, .joint, "有关部门", "进行审查"⟩
theorem rule_0d59ff57251f_20 (e : Evidence) :
    review check_0d59ff57251f_20 e = outcome .assignment (e check_0d59ff57251f_20).performed ∧
      outcome .assignment (e check_0d59ff57251f_20).performed ≠ .pending ↔
    corresponds check_0d59ff57251f_20 e ∧ outcome .assignment (e check_0d59ff57251f_20).performed ≠ .pending :=
  review_iff check_0d59ff57251f_20 e
example : tests check_0d59ff57251f_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二十一条（节选）　管理规约和业主大会议事规则的示范文本由市房产主管部门会同市民政部门依法制定。
会同分工核对
-/
def check_2b7f3803d975_21 : Rule := ⟨"管理规约和业主大会议事规则的示范文本", "市房产主管部门", .assignment, .joint, "市民政部门", "依法制定"⟩
theorem rule_2b7f3803d975_21 (e : Evidence) :
    review check_2b7f3803d975_21 e = outcome .assignment (e check_2b7f3803d975_21).performed ∧
      outcome .assignment (e check_2b7f3803d975_21).performed ≠ .pending ↔
    corresponds check_2b7f3803d975_21 e ∧ outcome .assignment (e check_2b7f3803d975_21).performed ≠ .pending :=
  review_iff check_2b7f3803d975_21 e
example : tests check_2b7f3803d975_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第六条（节选）　市和区、县（市）商务主管部门应当会同同级市容环卫主管部门，根据本地区生活垃圾治理专项规划，按照城乡统筹、合理布局的原则，推进可回收物的回收网点、分拣中心建设。
会同办理义务核对
-/
def check_29d522835563_6 : Rule := ⟨"", "市和区、县（市）商务主管部门", .duty, .joint, "同级市容环卫主管部门", "根据本地区生活垃圾治理专项规划，按照城乡统筹、合理布局的原则，推进可回收物的回收网点、分拣中心建设"⟩
theorem rule_29d522835563_6 (e : Evidence) :
    review check_29d522835563_6 e = outcome .duty (e check_29d522835563_6).performed ∧
      outcome .duty (e check_29d522835563_6).performed ≠ .pending ↔
    corresponds check_29d522835563_6 e ∧ outcome .duty (e check_29d522835563_6).performed ≠ .pending :=
  review_iff check_29d522835563_6 e
example : tests check_29d522835563_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第十四条（节选）　在公示期间无异议或者异议不成立的，由市商务主管部门会同相关部门认定为杭州老字号，列入杭州老字号名录并向社会公布。
会同分工核对
-/
def check_c161619ed6b6_14 : Rule := ⟨"在公示期间无异议或者异议不成立的，", "市商务主管部门", .assignment, .joint, "相关部门", "认定为杭州老字号，列入杭州老字号名录并向社会公布"⟩
theorem rule_c161619ed6b6_14 (e : Evidence) :
    review check_c161619ed6b6_14 e = outcome .assignment (e check_c161619ed6b6_14).performed ∧
      outcome .assignment (e check_c161619ed6b6_14).performed ≠ .pending ↔
    corresponds check_c161619ed6b6_14 e ∧ outcome .assignment (e check_c161619ed6b6_14).performed ≠ .pending :=
  review_iff check_c161619ed6b6_14 e
example : tests check_c161619ed6b6_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
