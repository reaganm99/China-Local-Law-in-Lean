import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十三条（节选）　中小学校、校外配餐机构、校外托管机构应当配备专职或兼职营养指导人员，
同一记录办理事项核对
-/
def check_04e56690c44c_23 : Rule :=
  ⟨"中小学校、校外配餐机构、校外托管机构应当", false, .actEquip, "专职或兼职营养指导人员"⟩
theorem rule_04e56690c44c_23 (e : Evidence) :
    review check_04e56690c44c_23 e = .matched ↔ backed check_04e56690c44c_23 e :=
  matched_iff check_04e56690c44c_23 e
example : tests check_04e56690c44c_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十九条（节选）　除直接涉及公共安全、金融安全、生态环境保护以及直接关系人身健康、生命财产安全的行政权力事项外，能够通过事中事后监管不会产生严重后果的行政权力事项，可以采取告知承诺方式办理。
同一记录可选事项核对
-/
def check_fa8180bf238a_19 : Rule :=
  ⟨"除直接涉及公共安全、金融安全、生态环境保护以及直接关系人身健康、生命财产安全的行政权力事项外，能够通过事中事后监管不会产生严重后果的行政权力事项，可以", true, .actTake, "告知承诺方式办理"⟩
theorem rule_fa8180bf238a_19 (e : Evidence) :
    review check_fa8180bf238a_19 e = .matched ↔ backed check_fa8180bf238a_19 e :=
  matched_iff check_fa8180bf238a_19 e
example : tests check_fa8180bf238a_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十七条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_de3dc0281809_47 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_de3dc0281809_47 (e : Evidence) :
    review check_de3dc0281809_47 e = .matched ↔ backed check_de3dc0281809_47 e :=
  matched_iff check_de3dc0281809_47 e
example : tests check_de3dc0281809_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十一条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_de3dc0281809_61 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_de3dc0281809_61 (e : Evidence) :
    review check_de3dc0281809_61 e = .matched ↔ backed check_de3dc0281809_61 e :=
  matched_iff check_de3dc0281809_61 e
example : tests check_de3dc0281809_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十一条（节选）　编制海岸带生态保护与利用专项规划应当遵循生态保护红线，
同一记录办理事项核对
-/
def check_f21cdff5701b_11 : Rule :=
  ⟨"编制海岸带生态保护与利用专项规划应当", false, .actFollow, "生态保护红线"⟩
theorem rule_f21cdff5701b_11 (e : Evidence) :
    review check_f21cdff5701b_11 e = .matched ↔ backed check_f21cdff5701b_11 e :=
  matched_iff check_f21cdff5701b_11 e
example : tests check_f21cdff5701b_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十八条（节选）　沿海县（区）人民政府应当落实海洋牧场安全生产属地管理责任，
同一记录办理事项核对
-/
def check_32e6baa2528e_18 : Rule :=
  ⟨"沿海县（区）人民政府应当", false, .actImplement, "海洋牧场安全生产属地管理责任"⟩
theorem rule_32e6baa2528e_18 (e : Evidence) :
    review check_32e6baa2528e_18 e = .matched ↔ backed check_32e6baa2528e_18 e :=
  matched_iff check_32e6baa2528e_18 e
example : tests check_32e6baa2528e_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
