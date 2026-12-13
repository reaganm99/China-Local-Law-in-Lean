import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第三十五条（节选）　旅游区(点)未编制建设规划，或者旅游建设规划未经旅游行政主管部门和有关行政主管部门审核通过的，由旅游行政主管部门会同有关行政管理部门责令限期改正，
责令限期改正事项核对
-/
def check_664afed4335e_35 : Rule :=
  ⟨"旅游区(点)未编制建设规划，或者旅游建设规划未经旅游行政主管部门和有关行政主管部门审核通过的", "旅游行政主管部门会同有关行政管理部门", "改正", .deadline⟩
theorem rule_664afed4335e_35 (e : Evidence) :
    review check_664afed4335e_35 e = .matched ↔ confirmed check_664afed4335e_35 e :=
  matched_iff check_664afed4335e_35 e
example : tests check_664afed4335e_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第二十一条（节选）　违反本条例规定，建设项目擅自占用一般湿地的，由市、旗县区人民政府林业草原等有关部门按照职责分工责令停止违法行为，
责令停止事项核对
-/
def check_73999f8dd6fe_21 : Rule :=
  ⟨"违反本条例规定，建设项目擅自占用一般湿地的", "市、旗县区人民政府林业草原等有关部门按照职责分工", "停止违法行为", .unspecified⟩
theorem rule_73999f8dd6fe_21 (e : Evidence) :
    review check_73999f8dd6fe_21 e = .matched ↔ confirmed check_73999f8dd6fe_21 e :=
  matched_iff check_73999f8dd6fe_21 e
example : tests check_73999f8dd6fe_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十七条（节选）　街道办事处及其工作人员违反本条例规定，未依法履行职责的，由区人民政府或者街道办事处责令改正，
责令改正事项核对
-/
def check_f0d140b1bfe4_47 : Rule :=
  ⟨"街道办事处及其工作人员违反本条例规定，未依法履行职责的", "区人民政府或者街道办事处", "改正", .unspecified⟩
theorem rule_f0d140b1bfe4_47 (e : Evidence) :
    review check_f0d140b1bfe4_47 e = .matched ↔ confirmed check_f0d140b1bfe4_47 e :=
  matched_iff check_f0d140b1bfe4_47 e
example : tests check_f0d140b1bfe4_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
