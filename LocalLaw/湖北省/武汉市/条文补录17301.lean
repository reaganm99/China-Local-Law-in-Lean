import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第五十条（节选）　本条例所称学校周边，是指国家和本省、市规定的应当与学校保持安全距离的区域，没有规定的，指距离学校红线二百米以内的区域。
地方用语在完整释义下的个案归类
-/
def check_7833e3d77cd0_50 : Rule :=
  ⟨"学校周边", "国家和本省、市规定的应当与学校保持安全距离的区域，没有规定的，指距离学校红线二百米以内的区域"⟩
theorem rule_7833e3d77cd0_50 (e : Review) :
    assess check_7833e3d77cd0_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7833e3d77cd0_50.term = .yes ∧
      ((e.description check_7833e3d77cd0_50.meaning = .yes ∧ e.usage check_7833e3d77cd0_50.term = .no) ∨
       (e.description check_7833e3d77cd0_50.meaning = .no ∧ e.usage check_7833e3d77cd0_50.term = .yes)) :=
  conflict_iff check_7833e3d77cd0_50 e
example : tests check_7833e3d77cd0_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三条（节选）　本条例所称工会审计，是指各级工会经费审查委员会（以下简称经审会）依照法定的职责、权限和程序，代表广大会员对工会经费收支、资产管理等全部经济活动的真实、合法与效益实施的审计监督。
地方用语在完整释义下的个案归类
-/
def check_c6bac84f89d1_3 : Rule :=
  ⟨"工会审计", "各级工会经费审查委员会（以下简称经审会）依照法定的职责、权限和程序，代表广大会员对工会经费收支、资产管理等全部经济活动的真实、合法与效益实施的审计监督"⟩
theorem rule_c6bac84f89d1_3 (e : Review) :
    assess check_c6bac84f89d1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c6bac84f89d1_3.term = .yes ∧
      ((e.description check_c6bac84f89d1_3.meaning = .yes ∧ e.usage check_c6bac84f89d1_3.term = .no) ∨
       (e.description check_c6bac84f89d1_3.meaning = .no ∧ e.usage check_c6bac84f89d1_3.term = .yes)) :=
  conflict_iff check_c6bac84f89d1_3 e
example : tests check_c6bac84f89d1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三条（节选）　本条例所称见义勇为，是指在法定职责、法定义务之外，为保护国家利益、社会公共利益或者他人人身、财产安全，制止正在发生的违法犯罪或者抢险、救灾、救人的合法行为。
地方用语在完整释义下的个案归类
-/
def check_1de8a7f27c28_3 : Rule :=
  ⟨"见义勇为", "在法定职责、法定义务之外，为保护国家利益、社会公共利益或者他人人身、财产安全，制止正在发生的违法犯罪或者抢险、救灾、救人的合法行为"⟩
theorem rule_1de8a7f27c28_3 (e : Review) :
    assess check_1de8a7f27c28_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1de8a7f27c28_3.term = .yes ∧
      ((e.description check_1de8a7f27c28_3.meaning = .yes ∧ e.usage check_1de8a7f27c28_3.term = .no) ∨
       (e.description check_1de8a7f27c28_3.meaning = .no ∧ e.usage check_1de8a7f27c28_3.term = .yes)) :=
  conflict_iff check_1de8a7f27c28_3 e
example : tests check_1de8a7f27c28_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
