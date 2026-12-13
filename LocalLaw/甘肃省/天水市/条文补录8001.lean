import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ca3df2e419b8_32 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_ca3df2e419b8_32 (e : Evidence) :
    review check_ca3df2e419b8_32 e = branch check_ca3df2e419b8_32 ↔ matched check_ca3df2e419b8_32 e :=
  branch_iff check_ca3df2e419b8_32 e
example : tests check_ca3df2e419b8_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第四十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_00d8551127d1_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_00d8551127d1_46 (e : Evidence) :
    review check_00d8551127d1_46 e = branch check_00d8551127d1_46 ↔ matched check_00d8551127d1_46 e :=
  branch_iff check_00d8551127d1_46 e
example : tests check_00d8551127d1_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_d69c52f8a0f0_16 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_d69c52f8a0f0_16 (e : Evidence) :
    review check_d69c52f8a0f0_16 e = branch check_d69c52f8a0f0_16 ↔ matched check_d69c52f8a0f0_16 e :=
  branch_iff check_d69c52f8a0f0_16 e
example : tests check_d69c52f8a0f0_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_3391d8373615_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_3391d8373615_27 (e : Evidence) :
    review check_3391d8373615_27 e = branch check_3391d8373615_27 ↔ matched check_3391d8373615_27 e :=
  branch_iff check_3391d8373615_27 e
example : tests check_3391d8373615_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二条（节选）　法律、法规对果品产业发展另有规定的，依照其规定。
另有规定援引核对
-/
def check_355c0388731a_2 : Rule :=
  ⟨"", "法律、法规对果品产业发展另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_355c0388731a_2 (e : Evidence) :
    review check_355c0388731a_2 e = branch check_355c0388731a_2 ↔ matched check_355c0388731a_2 e :=
  branch_iff check_355c0388731a_2 e
example : tests check_355c0388731a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_355c0388731a_23 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_355c0388731a_23 (e : Evidence) :
    review check_355c0388731a_23 e = branch check_355c0388731a_23 ↔ matched check_355c0388731a_23 e :=
  branch_iff check_355c0388731a_23 e
example : tests check_355c0388731a_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
