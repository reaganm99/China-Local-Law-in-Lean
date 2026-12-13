import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第三条（节选）　本条例所称见义勇为行为，是指公民在法定职责或者特定义务以外，为保护国家利益、公共利益或者他人人身、财产的安全及其他合法权益，不顾个人安危，积极同违法犯罪行为作斗争或者在抢险、救灾、救人中事迹突出的。
地方用语在完整释义下的个案归类
-/
def check_9043f43d9c55_3 : Rule :=
  ⟨"见义勇为行为", "公民在法定职责或者特定义务以外，为保护国家利益、公共利益或者他人人身、财产的安全及其他合法权益，不顾个人安危，积极同违法犯罪行为作斗争或者在抢险、救灾、救人中事迹突出的"⟩
theorem rule_9043f43d9c55_3 (e : Review) :
    assess check_9043f43d9c55_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9043f43d9c55_3.term = .yes ∧
      ((e.description check_9043f43d9c55_3.meaning = .yes ∧ e.usage check_9043f43d9c55_3.term = .no) ∨
       (e.description check_9043f43d9c55_3.meaning = .no ∧ e.usage check_9043f43d9c55_3.term = .yes)) :=
  conflict_iff check_9043f43d9c55_3 e
example : tests check_9043f43d9c55_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二条（节选）　本条例所称电梯，是指国家特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等。
地方用语在完整释义下的个案归类
-/
def check_36bb9d6bc32e_2 : Rule :=
  ⟨"电梯", "国家特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等"⟩
theorem rule_36bb9d6bc32e_2 (e : Review) :
    assess check_36bb9d6bc32e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36bb9d6bc32e_2.term = .yes ∧
      ((e.description check_36bb9d6bc32e_2.meaning = .yes ∧ e.usage check_36bb9d6bc32e_2.term = .no) ∨
       (e.description check_36bb9d6bc32e_2.meaning = .no ∧ e.usage check_36bb9d6bc32e_2.term = .yes)) :=
  conflict_iff check_36bb9d6bc32e_2 e
example : tests check_36bb9d6bc32e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
