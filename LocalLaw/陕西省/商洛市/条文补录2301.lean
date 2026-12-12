import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十五条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意并向常务委员会会议报告，
并列行为核对
-/
def check_00137d7bc0d4_35 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经常务委员会主任会议同意", .none, "向常务委员会会议报告"⟩
theorem rule_00137d7bc0d4_35 (e : Evidence) :
    review check_00137d7bc0d4_35 e = .met ↔ fulfilled check_00137d7bc0d4_35 e :=
  met_iff check_00137d7bc0d4_35 e
example : tests check_00137d7bc0d4_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十九条（节选）　起草地方性法规草案，应当召开各种形式的座谈会、论证会，广泛听取各方面对法规草案的意见建议，并在提请审议前完成法规草案的协调工作。
并列行为核对
-/
def check_00137d7bc0d4_59 : Rule := ⟨"起草地方性法规草案，", "召开各种形式的座谈会、论证会，广泛听取各方面对法规草案的意见建议", .none, "在提请审议前完成法规草案的协调工作"⟩
theorem rule_00137d7bc0d4_59 (e : Evidence) :
    review check_00137d7bc0d4_59 e = .met ↔ fulfilled check_00137d7bc0d4_59 e :=
  met_iff check_00137d7bc0d4_59 e
example : tests check_00137d7bc0d4_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十五条（节选）　建设项目竣工验收合格后，建设单位应当按照有关规定将海绵设施的竣工资料纳入工程档案，并移交档案管理机构，
并列行为核对
-/
def check_1b6df95c55ff_15 : Rule := ⟨"建设项目竣工验收合格后，建设单位", "按照有关规定将海绵设施的竣工资料纳入工程档案", .none, "移交档案管理机构"⟩
theorem rule_1b6df95c55ff_15 (e : Evidence) :
    review check_1b6df95c55ff_15 e = .met ↔ fulfilled check_1b6df95c55ff_15 e :=
  met_iff check_1b6df95c55ff_15 e
example : tests check_1b6df95c55ff_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
