import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十八条（节选）　任何单位和个人应当保护和正确使用市政环卫等公共设施，禁止损毁、盗窃、占用。
义务和禁令分句分别核对
-/
def check_efa1d446a626_28 : Rule :=
  ⟨⟨"任何单位和个人", .duty, "保护和正确使用市政环卫等公共设施"⟩, ⟨"", .ban, "损毁、盗窃、占用"⟩⟩
theorem rule_efa1d446a626_28 (a b : Evidence) :
    verified check_efa1d446a626_28.first a (review check_efa1d446a626_28 a b).1 ∧
    verified check_efa1d446a626_28.second b (review check_efa1d446a626_28 a b).2 :=
  verified_pair check_efa1d446a626_28 a b
example : tests check_efa1d446a626_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第九条（节选）　（三）文明开展广场舞、棋牌等娱乐、健身活动，在广场、办公区、学校、居民生活集中区、商业街区等场所使用音响器材不得产生过大音量干扰他人；开展棋牌娱乐活动不得占用城市道路。
禁令和禁令分句分别核对
-/
def check_18b744163704_9 : Rule :=
  ⟨⟨"（三）文明开展广场舞、棋牌等娱乐、健身活动，在广场、办公区、学校、居民生活集中区、商业街区等场所使用音响器材", .ban, "产生过大音量干扰他人"⟩, ⟨"开展棋牌娱乐活动", .ban, "占用城市道路"⟩⟩
theorem rule_18b744163704_9 (a b : Evidence) :
    verified check_18b744163704_9.first a (review check_18b744163704_9 a b).1 ∧
    verified check_18b744163704_9.second b (review check_18b744163704_9 a b).2 :=
  verified_pair check_18b744163704_9 a b
example : tests check_18b744163704_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十六条（节选）　国家工作人员应当履职尽责、勤政务实、廉洁奉公，行政执法人员应当规范公正文明执法，着装规范、仪容整洁、语言文明、以理服人。
义务和义务分句分别核对
-/
def check_18b744163704_16 : Rule :=
  ⟨⟨"国家工作人员", .duty, "履职尽责、勤政务实、廉洁奉公"⟩, ⟨"行政执法人员", .duty, "规范公正文明执法，着装规范、仪容整洁、语言文明、以理服人"⟩⟩
theorem rule_18b744163704_16 (a b : Evidence) :
    verified check_18b744163704_16.first a (review check_18b744163704_16 a b).1 ∧
    verified check_18b744163704_16.second b (review check_18b744163704_16 a b).2 :=
  verified_pair check_18b744163704_16 a b
example : tests check_18b744163704_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
