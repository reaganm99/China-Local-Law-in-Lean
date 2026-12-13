import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六条（节选）　物业管理实行信用管理制度，
制度运行与推行核对
-/
def check_9df7081475d8_6 : Rule :=
  ⟨"物业管理", .stated, "", .operate, none, "信用管理制度"⟩
theorem rule_9df7081475d8_6 (e : Evidence) :
    review check_9df7081475d8_6 e = .matched ↔ confirmed check_9df7081475d8_6 e :=
  matched_iff check_9df7081475d8_6 e
example : tests check_9df7081475d8_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十五条（节选）　物业服务项目实行项目经理责任制。
制度运行与推行核对
-/
def check_9df7081475d8_45 : Rule :=
  ⟨"物业服务项目", .stated, "", .operate, none, "项目经理责任制"⟩
theorem rule_9df7081475d8_45 (e : Evidence) :
    review check_9df7081475d8_45 e = .matched ↔ confirmed check_9df7081475d8_45 e :=
  matched_iff check_9df7081475d8_45 e
example : tests check_9df7081475d8_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第九条（节选）　本市实行大运河文化遗产保护名录制度。
制度运行与推行核对
-/
def check_d5a0f0e57234_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "大运河文化遗产保护名录制度"⟩
theorem rule_d5a0f0e57234_9 (e : Evidence) :
    review check_d5a0f0e57234_9 e = .matched ↔ confirmed check_d5a0f0e57234_9 e :=
  matched_iff check_d5a0f0e57234_9 e
example : tests check_d5a0f0e57234_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三十一条（节选）　本市与徐州市建立骆马湖区域水环境保护协同机制，
制度建设动作核对
-/
def check_2c8c98e524ed_31 : Rule :=
  ⟨"本市与徐州市", .stated, "", .establish, none, "骆马湖区域水环境保护协同机制"⟩
theorem rule_2c8c98e524ed_31 (e : Evidence) :
    review check_2c8c98e524ed_31 e = .matched ↔ confirmed check_2c8c98e524ed_31 e :=
  matched_iff check_2c8c98e524ed_31 e
example : tests check_2c8c98e524ed_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三十五条（节选）　市人民政府及其相关部门与徐州市人民政府及其相关部门建立骆马湖水环境联合监测体系，
制度建设动作核对
-/
def check_2c8c98e524ed_35 : Rule :=
  ⟨"市人民政府及其相关部门与徐州市人民政府及其相关部门", .stated, "", .establish, none, "骆马湖水环境联合监测体系"⟩
theorem rule_2c8c98e524ed_35 (e : Evidence) :
    review check_2c8c98e524ed_35 e = .matched ↔ confirmed check_2c8c98e524ed_35 e :=
  matched_iff check_2c8c98e524ed_35 e
example : tests check_2c8c98e524ed_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三十六条（节选）　市人民政府及其相关部门与徐州市人民政府及其相关部门建立协同执法机制，
制度建设动作核对
-/
def check_2c8c98e524ed_36 : Rule :=
  ⟨"市人民政府及其相关部门与徐州市人民政府及其相关部门", .stated, "", .establish, none, "协同执法机制"⟩
theorem rule_2c8c98e524ed_36 (e : Evidence) :
    review check_2c8c98e524ed_36 e = .matched ↔ confirmed check_2c8c98e524ed_36 e :=
  matched_iff check_2c8c98e524ed_36 e
example : tests check_2c8c98e524ed_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
