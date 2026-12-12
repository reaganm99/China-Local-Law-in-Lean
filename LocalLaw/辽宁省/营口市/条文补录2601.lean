import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十九条（节选）　违反本条例第四十九条第二款规定，在禁止区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（市）区住房和城乡建设（城市管理综合执法）主管部门责令改正，
责令事项核对
-/
def check_326ad5b7b7fa_59 : Rule := ⟨"违反本条例第四十九条第二款规定，在禁止区域内露天烧烤食品或者为露天烧烤食品提供场地的", "市、县（市）区住房和城乡建设（城市管理综合执法）主管部门", "", .unmarked, "改正"⟩
theorem rule_326ad5b7b7fa_59 (e : Evidence) :
    review check_326ad5b7b7fa_59 e = .matched ↔ matched check_326ad5b7b7fa_59 e :=
  matched_iff check_326ad5b7b7fa_59 e
example : tests check_326ad5b7b7fa_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第四十一条（节选）　有关行政主管部门和单位及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位、主管部门、监察机关责令改正，
责令事项核对
-/
def check_1af973c245bb_41 : Rule := ⟨"有关行政主管部门和单位及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", "其所在单位、主管部门、监察机关", "", .unmarked, "改正"⟩
theorem rule_1af973c245bb_41 (e : Evidence) :
    review check_1af973c245bb_41 e = .matched ↔ matched check_1af973c245bb_41 e :=
  matched_iff check_1af973c245bb_41 e
example : tests check_1af973c245bb_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十九条（节选）　违反本条例第二十四条规定，物业服务人未公示相关信息的，由县级以上人民政府确定的监督管理部门责令限期改正；
限期指令核对
-/
def check_c3e7ee6c0924_59 : Rule := ⟨"违反本条例第二十四条规定，物业服务人未公示相关信息的", "县级以上人民政府确定的监督管理部门", "", .deadline, "改正"⟩
theorem rule_c3e7ee6c0924_59 (e : Evidence) :
    review check_c3e7ee6c0924_59 e = .matched ↔ matched check_c3e7ee6c0924_59 e :=
  matched_iff check_c3e7ee6c0924_59 e
example : tests check_c3e7ee6c0924_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
