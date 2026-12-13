import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三条（节选）　本条例所称建筑废弃物，是指在新建、改建、扩建和拆除各类建筑物、构筑物、管网以及装修房屋等施工活动中产生的废弃砖瓦、混凝土块、建筑余土以及其他废弃物。
本法规术语与完整定义的双向比对
-/
def check_520bbccb31f3_3 : Rule :=
  ⟨"建筑废弃物", "在新建、改建、扩建和拆除各类建筑物、构筑物、管网以及装修房屋等施工活动中产生的废弃砖瓦、混凝土块、建筑余土以及其他废弃物"⟩
theorem rule_520bbccb31f3_3 (e : Review) :
    assess check_520bbccb31f3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_520bbccb31f3_3.term = .yes ∧
      ((e.description check_520bbccb31f3_3.meaning = .yes ∧ e.usage check_520bbccb31f3_3.term = .no) ∨
       (e.description check_520bbccb31f3_3.meaning = .no ∧ e.usage check_520bbccb31f3_3.term = .yes)) :=
  conflict_iff check_520bbccb31f3_3 e
example : tests check_520bbccb31f3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二条（节选）　本条例所称建设工程是指土木工程、建筑工程、线路管道和设备安装工程及装修工程。
本法规术语与完整定义的双向比对
-/
def check_0fff5969e256_2 : Rule :=
  ⟨"建设工程", "土木工程、建筑工程、线路管道和设备安装工程及装修工程"⟩
theorem rule_0fff5969e256_2 (e : Review) :
    assess check_0fff5969e256_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0fff5969e256_2.term = .yes ∧
      ((e.description check_0fff5969e256_2.meaning = .yes ∧ e.usage check_0fff5969e256_2.term = .no) ∨
       (e.description check_0fff5969e256_2.meaning = .no ∧ e.usage check_0fff5969e256_2.term = .yes)) :=
  conflict_iff check_0fff5969e256_2 e
example : tests check_0fff5969e256_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第三条（节选）　本规定所称的深圳大运会知识产权，是指对与深圳大运会有关的商标、专利、作品、特殊标志、商业秘密和其他创作成果所享有的专有权利。
本法规术语与完整定义的双向比对
-/
def check_dfaa6934c8e3_3 : Rule :=
  ⟨"深圳大运会知识产权", "对与深圳大运会有关的商标、专利、作品、特殊标志、商业秘密和其他创作成果所享有的专有权利"⟩
theorem rule_dfaa6934c8e3_3 (e : Review) :
    assess check_dfaa6934c8e3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dfaa6934c8e3_3.term = .yes ∧
      ((e.description check_dfaa6934c8e3_3.meaning = .yes ∧ e.usage check_dfaa6934c8e3_3.term = .no) ∨
       (e.description check_dfaa6934c8e3_3.meaning = .no ∧ e.usage check_dfaa6934c8e3_3.term = .yes)) :=
  conflict_iff check_dfaa6934c8e3_3 e
example : tests check_dfaa6934c8e3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
