import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第二条（节选）　本办法所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、宣扬隐私、跟踪、骚扰等方式实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_953d6b5ac9f7_2 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、宣扬隐私、跟踪、骚扰等方式实施的身体、精神等侵害行为"⟩
theorem rule_953d6b5ac9f7_2 (e : Review) :
    assess check_953d6b5ac9f7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_953d6b5ac9f7_2.term = .yes ∧
      ((e.description check_953d6b5ac9f7_2.meaning = .yes ∧ e.usage check_953d6b5ac9f7_2.term = .no) ∨
       (e.description check_953d6b5ac9f7_2.meaning = .no ∧ e.usage check_953d6b5ac9f7_2.term = .yes)) :=
  conflict_iff check_953d6b5ac9f7_2 e
example : tests check_953d6b5ac9f7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十九条（节选）　（三）水路货物运输服务业务是指接受托运人、收货人以及承运人的委托，以委托人的名义，为委托人办理货物运输、港口作业以及其他相关的手续。
地方文件明列术语与完整释义
-/
def check_45418695b22d_39 : Rule :=
  ⟨"水路货物运输服务业务", "接受托运人、收货人以及承运人的委托，以委托人的名义，为委托人办理货物运输、港口作业以及其他相关的手续"⟩
theorem rule_45418695b22d_39 (e : Review) :
    assess check_45418695b22d_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_45418695b22d_39.term = .yes ∧
      ((e.description check_45418695b22d_39.meaning = .yes ∧ e.usage check_45418695b22d_39.term = .no) ∨
       (e.description check_45418695b22d_39.meaning = .no ∧ e.usage check_45418695b22d_39.term = .yes)) :=
  conflict_iff check_45418695b22d_39 e
example : tests check_45418695b22d_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第三十五条（节选）　（五）植物保护事故，是指因推广植物保护技术及产品，或者因实施植物保护措施，造成使用者或者他人经济损失、人身伤害及其他损失，或者造成环境污染的事件。
地方文件明列术语与完整释义
-/
def check_3b05063f65c1_35 : Rule :=
  ⟨"植物保护事故", "因推广植物保护技术及产品，或者因实施植物保护措施，造成使用者或者他人经济损失、人身伤害及其他损失，或者造成环境污染的事件"⟩
theorem rule_3b05063f65c1_35 (e : Review) :
    assess check_3b05063f65c1_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3b05063f65c1_35.term = .yes ∧
      ((e.description check_3b05063f65c1_35.meaning = .yes ∧ e.usage check_3b05063f65c1_35.term = .no) ∨
       (e.description check_3b05063f65c1_35.meaning = .no ∧ e.usage check_3b05063f65c1_35.term = .yes)) :=
  conflict_iff check_3b05063f65c1_35 e
example : tests check_3b05063f65c1_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第二十七条（节选）　本条例所称雷电防护装置，是指接闪器、引下线、接地装置、电涌保护器及其他连接导体的总称。
地方文件明列术语与完整释义
-/
def check_b42ffe59787e_27 : Rule :=
  ⟨"雷电防护装置", "接闪器、引下线、接地装置、电涌保护器及其他连接导体的总称"⟩
theorem rule_b42ffe59787e_27 (e : Review) :
    assess check_b42ffe59787e_27 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b42ffe59787e_27.term = .yes ∧
      ((e.description check_b42ffe59787e_27.meaning = .yes ∧ e.usage check_b42ffe59787e_27.term = .no) ∨
       (e.description check_b42ffe59787e_27.meaning = .no ∧ e.usage check_b42ffe59787e_27.term = .yes)) :=
  conflict_iff check_b42ffe59787e_27 e
example : tests check_b42ffe59787e_27 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
