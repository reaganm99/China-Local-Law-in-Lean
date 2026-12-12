import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二十三条（节选）　在村庄规划区内，未取得规划许可证或者未按规划许可的规定进行建设的，由乡（镇）人民政府责令停止建设，
责令事项核对
-/
def check_ae0edef0af31_23 : Rule := ⟨"在村庄规划区内，未取得规划许可证或者未按规划许可的规定进行建设的", "乡（镇）人民政府", "", .unmarked, "停止建设"⟩
theorem rule_ae0edef0af31_23 (e : Evidence) :
    review check_ae0edef0af31_23 e = .matched ↔ matched check_ae0edef0af31_23 e :=
  matched_iff check_ae0edef0af31_23 e
example : tests check_ae0edef0af31_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十五条（节选）　违反本条例第十五条规定，擅自占用公共场所摆摊设点，从事犬类经营活动的，由城市管理部门责令改正；
责令事项核对
-/
def check_e46247ea50f9_25 : Rule := ⟨"违反本条例第十五条规定，擅自占用公共场所摆摊设点，从事犬类经营活动的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_e46247ea50f9_25 (e : Evidence) :
    review check_e46247ea50f9_25 e = .matched ↔ matched check_e46247ea50f9_25 e :=
  matched_iff check_e46247ea50f9_25 e
example : tests check_e46247ea50f9_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第十八条（节选）　违反本条例第八条第三款规定，施工单位使用未经信息编码登记的非道路移动机械进行作业的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_df2181ab4a52_18 : Rule := ⟨"违反本条例第八条第三款规定，施工单位使用未经信息编码登记的非道路移动机械进行作业的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_df2181ab4a52_18 (e : Evidence) :
    review check_df2181ab4a52_18 e = .matched ↔ matched check_df2181ab4a52_18 e :=
  matched_iff check_df2181ab4a52_18 e
example : tests check_df2181ab4a52_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
