import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第三条（节选）　本条例所称的天然林是指天然起源的森林。
本法规术语与完整定义的双向比对
-/
def check_10e42e71b973_3 : Rule :=
  ⟨"天然林", "天然起源的森林"⟩
theorem rule_10e42e71b973_3 (e : Review) :
    assess check_10e42e71b973_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_10e42e71b973_3.term = .yes ∧
      ((e.description check_10e42e71b973_3.meaning = .yes ∧ e.usage check_10e42e71b973_3.term = .no) ∨
       (e.description check_10e42e71b973_3.meaning = .no ∧ e.usage check_10e42e71b973_3.term = .yes)) :=
  conflict_iff check_10e42e71b973_3 e
example : tests check_10e42e71b973_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第三条（节选）　本条例所称校外托管机构，是指自然人、法人以及非法人组织开办的，受学生监护人委托，在非在校时段和非学校场所为学生提供接送、看护、就餐、休息等课后托管服务的机构。
本法规术语与完整定义的双向比对
-/
def check_058ec2872ee9_3 : Rule :=
  ⟨"校外托管机构", "自然人、法人以及非法人组织开办的，受学生监护人委托，在非在校时段和非学校场所为学生提供接送、看护、就餐、休息等课后托管服务的机构"⟩
theorem rule_058ec2872ee9_3 (e : Review) :
    assess check_058ec2872ee9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_058ec2872ee9_3.term = .yes ∧
      ((e.description check_058ec2872ee9_3.meaning = .yes ∧ e.usage check_058ec2872ee9_3.term = .no) ∨
       (e.description check_058ec2872ee9_3.meaning = .no ∧ e.usage check_058ec2872ee9_3.term = .yes)) :=
  conflict_iff check_058ec2872ee9_3 e
example : tests check_058ec2872ee9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三条（节选）　本条例所称樟江流域是指自治州荔波县、独山县、三都水族自治县境内降雨通过地表水和地下水汇入樟江的水域及陆域。
本法规术语与完整定义的双向比对
-/
def check_8afa5423811a_3 : Rule :=
  ⟨"樟江流域", "自治州荔波县、独山县、三都水族自治县境内降雨通过地表水和地下水汇入樟江的水域及陆域"⟩
theorem rule_8afa5423811a_3 (e : Review) :
    assess check_8afa5423811a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8afa5423811a_3.term = .yes ∧
      ((e.description check_8afa5423811a_3.meaning = .yes ∧ e.usage check_8afa5423811a_3.term = .no) ∨
       (e.description check_8afa5423811a_3.meaning = .no ∧ e.usage check_8afa5423811a_3.term = .yes)) :=
  conflict_iff check_8afa5423811a_3 e
example : tests check_8afa5423811a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第三十一条（节选）　本条例所称水书是指用水书文字书写，用水语释读，传承记载水族天文、地理、历法、宗教、哲学、文学、艺术、伦理等文化信息的典籍。
本法规术语与完整定义的双向比对
-/
def check_73beec086c2f_31 : Rule :=
  ⟨"水书", "用水书文字书写，用水语释读，传承记载水族天文、地理、历法、宗教、哲学、文学、艺术、伦理等文化信息的典籍"⟩
theorem rule_73beec086c2f_31 (e : Review) :
    assess check_73beec086c2f_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_73beec086c2f_31.term = .yes ∧
      ((e.description check_73beec086c2f_31.meaning = .yes ∧ e.usage check_73beec086c2f_31.term = .no) ∨
       (e.description check_73beec086c2f_31.meaning = .no ∧ e.usage check_73beec086c2f_31.term = .yes)) :=
  conflict_iff check_73beec086c2f_31 e
example : tests check_73beec086c2f_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
