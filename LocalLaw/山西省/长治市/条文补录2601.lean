import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第四十条（节选）　违反本条例规定，使用排放不合格的非道路移动机械的，由市、县（区）人民政府生态环境主管部门责令限期改正，
限期指令核对
-/
def check_7d1c0d672e3e_40 : Rule := ⟨"违反本条例规定，使用排放不合格的非道路移动机械的", "市、县（区）人民政府生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_7d1c0d672e3e_40 (e : Evidence) :
    review check_7d1c0d672e3e_40 e = .matched ↔ matched check_7d1c0d672e3e_40 e :=
  matched_iff check_7d1c0d672e3e_40 e
example : tests check_7d1c0d672e3e_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十一条（节选）　违反本条例规定，携犬外出不系犬绳，不及时清理犬便的，由城市管理执法部门责令改正，
责令事项核对
-/
def check_44829883b391_61 : Rule := ⟨"违反本条例规定，携犬外出不系犬绳，不及时清理犬便的", "城市管理执法部门", "", .unmarked, "改正"⟩
theorem rule_44829883b391_61 (e : Evidence) :
    review check_44829883b391_61 e = .matched ↔ matched check_44829883b391_61 e :=
  matched_iff check_44829883b391_61 e
example : tests check_44829883b391_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十五条（节选）　违反本条例规定，电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域违规停放、充电的，由消防救援机构责令改正，
责令事项核对
-/
def check_f3ddab4cf500_45 : Rule := ⟨"违反本条例规定，电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域违规停放、充电的", "消防救援机构", "", .unmarked, "改正"⟩
theorem rule_f3ddab4cf500_45 (e : Evidence) :
    review check_f3ddab4cf500_45 e = .matched ↔ matched check_f3ddab4cf500_45 e :=
  matched_iff check_f3ddab4cf500_45 e
example : tests check_f3ddab4cf500_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
