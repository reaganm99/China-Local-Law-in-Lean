import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十二条（节选）　违反本条例第十一条规定，未公示备案登记卡、健康证明的，由有关部门责令改正，
责令事项核对
-/
def check_0cfe4cb3aca7_22 : Rule := ⟨"违反本条例第十一条规定，未公示备案登记卡、健康证明的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_0cfe4cb3aca7_22 (e : Evidence) :
    review check_0cfe4cb3aca7_22 e = .matched ↔ matched check_0cfe4cb3aca7_22 e :=
  matched_iff check_0cfe4cb3aca7_22 e
example : tests check_0cfe4cb3aca7_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十三条（节选）　违反本条例第十五条规定，举办者、承办者将食品与有毒、有害物品一同存放的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_0cfe4cb3aca7_23 : Rule := ⟨"违反本条例第十五条规定，举办者、承办者将食品与有毒、有害物品一同存放的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_0cfe4cb3aca7_23 (e : Evidence) :
    review check_0cfe4cb3aca7_23 e = .matched ↔ matched check_0cfe4cb3aca7_23 e :=
  matched_iff check_0cfe4cb3aca7_23 e
example : tests check_0cfe4cb3aca7_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第六十四条（节选）　违反本条例第十四条第一款规定，对主要街道两侧和重点区域的建（构）筑物的外立面造成污染的，由市容市貌主管部门责令限期改正；
限期指令核对
-/
def check_acb4bdf41d93_64 : Rule := ⟨"违反本条例第十四条第一款规定，对主要街道两侧和重点区域的建（构）筑物的外立面造成污染的", "市容市貌主管部门", "", .deadline, "改正"⟩
theorem rule_acb4bdf41d93_64 (e : Evidence) :
    review check_acb4bdf41d93_64 e = .matched ↔ matched check_acb4bdf41d93_64 e :=
  matched_iff check_acb4bdf41d93_64 e
example : tests check_acb4bdf41d93_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
