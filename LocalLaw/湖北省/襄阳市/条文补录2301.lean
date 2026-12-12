import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第九条（节选）　法规案未能按时提请审议的，立法计划确定的提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_4fa823215d34_9 : Rule := ⟨"法规案未能按时提请审议的，立法计划确定的提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_4fa823215d34_9 (e : Evidence) :
    review check_4fa823215d34_9 e = .met ↔ fulfilled check_4fa823215d34_9 e :=
  met_iff check_4fa823215d34_9 e
example : tests check_4fa823215d34_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四十七条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_4fa823215d34_47 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_4fa823215d34_47 (e : Evidence) :
    review check_4fa823215d34_47 e = .met ↔ fulfilled check_4fa823215d34_47 e :=
  met_iff check_4fa823215d34_47 e
example : tests check_4fa823215d34_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十条（节选）　本市各级人民政府、开发区管委会、村（居）民委员会应当分别将垃圾减量工作列入农村生活垃圾治理专项规划、方案、计划，分级明确农村生活垃圾减量目标，并纳入农村生活垃圾治理综合考核指标体系，
并列行为核对
-/
def check_3b262f58a21a_20 : Rule := ⟨"本市各级人民政府、开发区管委会、村（居）民委员会", "分别将垃圾减量工作列入农村生活垃圾治理专项规划、方案、计划，分级明确农村生活垃圾减量目标", .none, "纳入农村生活垃圾治理综合考核指标体系"⟩
theorem rule_3b262f58a21a_20 (e : Evidence) :
    review check_3b262f58a21a_20 e = .met ↔ fulfilled check_3b262f58a21a_20 e :=
  met_iff check_3b262f58a21a_20 e
example : tests check_3b262f58a21a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
