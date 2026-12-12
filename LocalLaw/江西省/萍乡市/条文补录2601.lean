import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第十八条（节选）　违反本条例第八条第三款规定，施工单位使用未经信息编码登记的非道路移动机械进行作业的，由生态环境主管部门责令限期改正；
限期指令核对
-/
def check_a1b2cdf143f9_18 : Rule := ⟨"违反本条例第八条第三款规定，施工单位使用未经信息编码登记的非道路移动机械进行作业的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_a1b2cdf143f9_18 (e : Evidence) :
    review check_a1b2cdf143f9_18 e = .matched ↔ matched check_a1b2cdf143f9_18 e :=
  matched_iff check_a1b2cdf143f9_18 e
example : tests check_a1b2cdf143f9_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四十八条（节选）　违反本条例第十九条第一项规定，未对自有气瓶设置权属单位标记的，由燃气主管部门责令限期改正，
限期指令核对
-/
def check_481862debaf4_48 : Rule := ⟨"违反本条例第十九条第一项规定，未对自有气瓶设置权属单位标记的", "燃气主管部门", "", .deadline, "改正"⟩
theorem rule_481862debaf4_48 (e : Evidence) :
    review check_481862debaf4_48 e = .matched ↔ matched check_481862debaf4_48 e :=
  matched_iff check_481862debaf4_48 e
example : tests check_481862debaf4_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十八条（节选）　违反本条例第十三条第四项规定，在步行街、人行道等专属行人步行道路驾驶电动自行车的，由城市管理部门责令改正，
责令事项核对
-/
def check_4128eb28702e_28 : Rule := ⟨"违反本条例第十三条第四项规定，在步行街、人行道等专属行人步行道路驾驶电动自行车的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_4128eb28702e_28 (e : Evidence) :
    review check_4128eb28702e_28 e = .matched ↔ matched check_4128eb28702e_28 e :=
  matched_iff check_4128eb28702e_28 e
example : tests check_4128eb28702e_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
