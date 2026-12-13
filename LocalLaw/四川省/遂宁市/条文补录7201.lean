import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第三十二条（节选）　精神文明建设相关工作机构会同有关部门建立文明行为记录制度，
制度建设动作核对
-/
def check_5414b83900be_32 : Rule :=
  ⟨"精神文明建设相关工作机构会同有关部门", .stated, "", .establish, none, "文明行为记录制度"⟩
theorem rule_5414b83900be_32 (e : Evidence) :
    review check_5414b83900be_32 e = .matched ↔ confirmed check_5414b83900be_32 e :=
  matched_iff check_5414b83900be_32 e
example : tests check_5414b83900be_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十三条（节选）　市、县（市、区）人民政府建立集中式饮用水水源保护考核评价制度。
制度建设动作核对
-/
def check_8b097fe53623_23 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, none, "集中式饮用水水源保护考核评价制度"⟩
theorem rule_8b097fe53623_23 (e : Evidence) :
    review check_8b097fe53623_23 e = .matched ↔ confirmed check_8b097fe53623_23 e :=
  matched_iff check_8b097fe53623_23 e
example : tests check_8b097fe53623_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十七条（节选）　市、县（市、区）人民政府建立集中式饮用水水源保护联合巡查制度，
制度建设动作核对
-/
def check_8b097fe53623_27 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, none, "集中式饮用水水源保护联合巡查制度"⟩
theorem rule_8b097fe53623_27 (e : Evidence) :
    review check_8b097fe53623_27 e = .matched ↔ confirmed check_8b097fe53623_27 e :=
  matched_iff check_8b097fe53623_27 e
example : tests check_8b097fe53623_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
