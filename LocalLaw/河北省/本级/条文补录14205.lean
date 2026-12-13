import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第四十一条（节选）　用水实行差别水价和超定额累进加价制度。
制度运行与推行核对
-/
def check_68cbbe0d7045_41 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "差别水价和超定额累进加价制度"⟩
theorem rule_68cbbe0d7045_41 (e : Evidence) :
    review check_68cbbe0d7045_41 e = .matched ↔ confirmed check_68cbbe0d7045_41 e :=
  matched_iff check_68cbbe0d7045_41 e
example : tests check_68cbbe0d7045_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十三条（节选）　本省与北京市、天津市及周边地区建立污染防治联动协作机制，
制度建设动作核对
-/
def check_11bc839b1335_63 : Rule :=
  ⟨"本省与北京市、天津市及周边地区", .stated, "", .establish, none, "污染防治联动协作机制"⟩
theorem rule_11bc839b1335_63 (e : Evidence) :
    review check_11bc839b1335_63 e = .matched ↔ confirmed check_11bc839b1335_63 e :=
  matched_iff check_11bc839b1335_63 e
example : tests check_11bc839b1335_63 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十四条（节选）　本省与北京市、天津市及周边地区建立定期会商、联动执法、信息共享等机制，
制度建设动作核对
-/
def check_11bc839b1335_64 : Rule :=
  ⟨"本省与北京市、天津市及周边地区", .stated, "", .establish, none, "定期会商、联动执法、信息共享等机制"⟩
theorem rule_11bc839b1335_64 (e : Evidence) :
    review check_11bc839b1335_64 e = .matched ↔ confirmed check_11bc839b1335_64 e :=
  matched_iff check_11bc839b1335_64 e
example : tests check_11bc839b1335_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第九条（节选）　行政执法部门建立健全行政执法责任制，
制度建立和完善分项核对
-/
def check_a9b7f9daf9b9_9 : Rule :=
  ⟨"行政执法部门", .stated, "", .establish, (some .strengthen), "行政执法责任制"⟩
theorem rule_a9b7f9daf9b9_9 (e : Evidence) :
    review check_a9b7f9daf9b9_9 e = .matched ↔ confirmed check_a9b7f9daf9b9_9 e :=
  matched_iff check_a9b7f9daf9b9_9 e
example : tests check_a9b7f9daf9b9_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
