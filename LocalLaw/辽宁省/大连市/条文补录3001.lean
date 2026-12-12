import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十五条（节选）　有关专门委员会的审议意见应当包括立法的必要性，
明确事项核对
-/
def check_36c6976a8d08_45 : Rule := ⟨"有关专门委员会的审议意见", .specify, none, "包括", "立法的必要性", []⟩
theorem rule_36c6976a8d08_45 (e : Evidence) :
    review check_36c6976a8d08_45 e = .unmet ↔ deficient check_36c6976a8d08_45 e :=
  gap_iff check_36c6976a8d08_45 e
example : tests check_36c6976a8d08_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十二条（节选）　罢免案应当写明理由，
明示记载内容核对
-/
def check_212099df0f53_52 : Rule := ⟨"罢免案", .record, none, "写明", "理由", []⟩
theorem rule_212099df0f53_52 (e : Evidence) :
    review check_212099df0f53_52 e = .unmet ↔ deficient check_212099df0f53_52 e :=
  gap_iff check_212099df0f53_52 e
example : tests check_212099df0f53_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十五条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_212099df0f53_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_212099df0f53_55 (e : Evidence) :
    review check_212099df0f53_55 e = .unmet ↔ deficient check_212099df0f53_55 e :=
  gap_iff check_212099df0f53_55 e
example : tests check_212099df0f53_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第八条（节选）　申请书应当包括申请人的名称、住所，
明确事项核对
-/
def check_94c101192deb_8 : Rule := ⟨"申请书", .specify, none, "包括", "申请人的名称、住所", []⟩
theorem rule_94c101192deb_8 (e : Evidence) :
    review check_94c101192deb_8 e = .unmet ↔ deficient check_94c101192deb_8 e :=
  gap_iff check_94c101192deb_8 e
example : tests check_94c101192deb_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三十三条（节选）　首次购买瓶装燃气的，居民用户应当提供本人身份证件、用气地址和联系方式等信息。
文书及材料核对
-/
def check_5f04f24adbbb_33 : Rule := ⟨"首次购买瓶装燃气的，居民用户", .submit, none, "提供", "本人身份证件、用气地址和联系方式等信息", []⟩
theorem rule_5f04f24adbbb_33 (e : Evidence) :
    review check_5f04f24adbbb_33 e = .unmet ↔ deficient check_5f04f24adbbb_33 e :=
  gap_iff check_5f04f24adbbb_33 e
example : tests check_5f04f24adbbb_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
