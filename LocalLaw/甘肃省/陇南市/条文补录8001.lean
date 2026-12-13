import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a64400ca802b_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a64400ca802b_46 (e : Evidence) :
    review check_a64400ca802b_46 e = branch check_a64400ca802b_46 ↔ matched check_a64400ca802b_46 e :=
  branch_iff check_a64400ca802b_46 e
example : tests check_a64400ca802b_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二条（节选）　法律、法规对哈达铺红军长征旧址的保护、传承利用和监督管理活动已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_df932d460ccb_2 : Rule :=
  ⟨"", "法律、法规对哈达铺红军长征旧址的保护、传承利用和监督管理活动已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_df932d460ccb_2 (e : Evidence) :
    review check_df932d460ccb_2 e = branch check_df932d460ccb_2 ↔ matched check_df932d460ccb_2 e :=
  branch_iff check_df932d460ccb_2 e
example : tests check_df932d460ccb_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_f6fb202c9c35_36 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f6fb202c9c35_36 (e : Evidence) :
    review check_f6fb202c9c35_36 e = branch check_f6fb202c9c35_36 ↔ matched check_f6fb202c9c35_36 e :=
  branch_iff check_f6fb202c9c35_36 e
example : tests check_f6fb202c9c35_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_7c74d41aef51_45 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_7c74d41aef51_45 (e : Evidence) :
    review check_7c74d41aef51_45 e = branch check_7c74d41aef51_45 ↔ matched check_7c74d41aef51_45 e :=
  branch_iff check_7c74d41aef51_45 e
example : tests check_7c74d41aef51_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_83f1837a87aa_37 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_83f1837a87aa_37 (e : Evidence) :
    review check_83f1837a87aa_37 e = branch check_83f1837a87aa_37 ↔ matched check_83f1837a87aa_37 e :=
  branch_iff check_83f1837a87aa_37 e
example : tests check_83f1837a87aa_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
