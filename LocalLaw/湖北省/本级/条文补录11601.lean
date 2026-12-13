import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十九条（节选）　报经批准的地方性法规、自治条例和单行条例的解释，由设区的市和自治州、自治县参照本条例第四章的有关规定作出规定；解释作出后报省人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_52bf21deac90_69 : Rule :=
  ⟨"报经批准的地方性法规、自治条例和单行条例的解释，由设区的市和自治州、自治县参照本条例第四章的有关规定作出规定；解释作出后", "报", "省人民代表大会常务委员会", "备案", .filing⟩
theorem rule_52bf21deac90_69 (e : Evidence) :
    review check_52bf21deac90_69 e = .confirmed ↔ e.scope check_52bf21deac90_69.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_52bf21deac90_69.send = .yes ∧ e.recipient check_52bf21deac90_69.office = .yes ∧
      e.purpose check_52bf21deac90_69.act = .yes ∧ outcome check_52bf21deac90_69 e = .yes :=
  confirmed_iff check_52bf21deac90_69 e
example : tests check_52bf21deac90_69 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十七条（节选）　国有资本经营预算按年度单独编制，纳入本级人民政府预算，报本级人民代表大会批准。
报请批准或通过与结果记录
-/
def check_1607f82761db_37 : Rule :=
  ⟨"国有资本经营预算按年度单独编制，纳入本级人民政府预算，", "报", "本级人民代表大会", "批准", .approval⟩
theorem rule_1607f82761db_37 (e : Evidence) :
    review check_1607f82761db_37 e = .confirmed ↔ e.scope check_1607f82761db_37.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1607f82761db_37.send = .yes ∧ e.recipient check_1607f82761db_37.office = .yes ∧
      e.purpose check_1607f82761db_37.act = .yes ∧ outcome check_1607f82761db_37 e = .yes :=
  confirmed_iff check_1607f82761db_37 e
example : tests check_1607f82761db_37 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十条（节选）　在本级人民代表大会闭会期间，根据主任会议提名，决定撤换本级人民法院院长，并依法报请上级人大常委会批准。
报请批准或通过与结果记录
-/
def check_6d0701d9bc1f_20 : Rule :=
  ⟨"在本级人民代表大会闭会期间，根据主任会议提名，决定撤换本级人民法院院长，并依法", "报请", "上级人大常委会", "批准", .approval⟩
theorem rule_6d0701d9bc1f_20 (e : Evidence) :
    review check_6d0701d9bc1f_20 e = .confirmed ↔ e.scope check_6d0701d9bc1f_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6d0701d9bc1f_20.send = .yes ∧ e.recipient check_6d0701d9bc1f_20.office = .yes ∧
      e.purpose check_6d0701d9bc1f_20.act = .yes ∧ outcome check_6d0701d9bc1f_20 e = .yes :=
  confirmed_iff check_6d0701d9bc1f_20 e
example : tests check_6d0701d9bc1f_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡级人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_d83a689ed2cf_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡级人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_d83a689ed2cf_3 (e : Evidence) :
    review check_d83a689ed2cf_3 e = .confirmed ↔ e.scope check_d83a689ed2cf_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d83a689ed2cf_3.send = .yes ∧ e.recipient check_d83a689ed2cf_3.office = .yes ∧
      e.purpose check_d83a689ed2cf_3.act = .yes ∧ outcome check_d83a689ed2cf_3 e = .yes :=
  confirmed_iff check_d83a689ed2cf_3 e
example : tests check_d83a689ed2cf_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十四条（节选）　变更国有林业经营单位隶属关系的，应报省林业主管部门批准。
报请批准或通过与结果记录
-/
def check_c5379a1fe1a7_14 : Rule :=
  ⟨"变更国有林业经营单位隶属关系的，应", "报", "省林业主管部门", "批准", .approval⟩
theorem rule_c5379a1fe1a7_14 (e : Evidence) :
    review check_c5379a1fe1a7_14 e = .confirmed ↔ e.scope check_c5379a1fe1a7_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c5379a1fe1a7_14.send = .yes ∧ e.recipient check_c5379a1fe1a7_14.office = .yes ∧
      e.purpose check_c5379a1fe1a7_14.act = .yes ∧ outcome check_c5379a1fe1a7_14 e = .yes :=
  confirmed_iff check_c5379a1fe1a7_14 e
example : tests check_c5379a1fe1a7_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十一条（节选）　经依法批准并按照规划在风景名胜区修建高等级公路、铁路、机场、水库、高压走廊、隧道、索道、室外观光电梯、缆车和大型文化、体育、游乐设施以及宾馆、酒店等建设项目，其选址方案由风景名胜区管理机构初审后，依法报省人民政府林业主管部门核准。
报请批准或通过与结果记录
-/
def check_bb41621a16cb_21 : Rule :=
  ⟨"经依法批准并按照规划在风景名胜区修建高等级公路、铁路、机场、水库、高压走廊、隧道、索道、室外观光电梯、缆车和大型文化、体育、游乐设施以及宾馆、酒店等建设项目，其选址方案由风景名胜区管理机构初审后，依法", "报", "省人民政府林业主管部门", "核准", .approval⟩
theorem rule_bb41621a16cb_21 (e : Evidence) :
    review check_bb41621a16cb_21 e = .confirmed ↔ e.scope check_bb41621a16cb_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_bb41621a16cb_21.send = .yes ∧ e.recipient check_bb41621a16cb_21.office = .yes ∧
      e.purpose check_bb41621a16cb_21.act = .yes ∧ outcome check_bb41621a16cb_21 e = .yes :=
  confirmed_iff check_bb41621a16cb_21 e
example : tests check_bb41621a16cb_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
