import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十一条（节选）　对立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_66e50e816a9c_11 : Rule :=
  ⟨"对立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_66e50e816a9c_11 (e : Evidence) :
    review check_66e50e816a9c_11 e = success check_66e50e816a9c_11.mode ↔
    e.scope check_66e50e816a9c_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_66e50e816a9c_11.authority = .yes ∧ e.version check_66e50e816a9c_11.authority = .yes ∧
    route check_66e50e816a9c_11 e = .yes ∧ e.performed check_66e50e816a9c_11.act = .yes ∧
    e.conformity check_66e50e816a9c_11.authority check_66e50e816a9c_11.act = .yes :=
  success_iff check_66e50e816a9c_11 e
example : tests check_66e50e816a9c_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十九条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_83f7e081f7a3_19 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_83f7e081f7a3_19 (e : Evidence) :
    review check_83f7e081f7a3_19 e = success check_83f7e081f7a3_19.mode ↔
    e.scope check_83f7e081f7a3_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_83f7e081f7a3_19.authority = .yes ∧ e.version check_83f7e081f7a3_19.authority = .yes ∧
    route check_83f7e081f7a3_19 e = .yes ∧ e.performed check_83f7e081f7a3_19.act = .yes ∧
    e.conformity check_83f7e081f7a3_19.authority check_83f7e081f7a3_19.act = .yes :=
  success_iff check_83f7e081f7a3_19 e
example : tests check_83f7e081f7a3_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第二十三条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_05dff3cf953a_23 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_05dff3cf953a_23 (e : Evidence) :
    review check_05dff3cf953a_23 e = success check_05dff3cf953a_23.mode ↔
    e.scope check_05dff3cf953a_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_05dff3cf953a_23.authority = .yes ∧ e.version check_05dff3cf953a_23.authority = .yes ∧
    route check_05dff3cf953a_23 e = .yes ∧ e.performed check_05dff3cf953a_23.act = .yes ∧
    e.conformity check_05dff3cf953a_23.authority check_05dff3cf953a_23.act = .yes :=
  success_iff check_05dff3cf953a_23 e
example : tests check_05dff3cf953a_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第二十条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_305e53522c2a_20 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_305e53522c2a_20 (e : Evidence) :
    review check_305e53522c2a_20 e = success check_305e53522c2a_20.mode ↔
    e.scope check_305e53522c2a_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_305e53522c2a_20.authority = .yes ∧ e.version check_305e53522c2a_20.authority = .yes ∧
    route check_305e53522c2a_20 e = .yes ∧ e.performed check_305e53522c2a_20.act = .yes ∧
    e.conformity check_305e53522c2a_20.authority check_305e53522c2a_20.act = .yes :=
  success_iff check_305e53522c2a_20 e
example : tests check_305e53522c2a_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第十四条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_ca5b42bc3595_14 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_ca5b42bc3595_14 (e : Evidence) :
    review check_ca5b42bc3595_14 e = success check_ca5b42bc3595_14.mode ↔
    e.scope check_ca5b42bc3595_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ca5b42bc3595_14.authority = .yes ∧ e.version check_ca5b42bc3595_14.authority = .yes ∧
    route check_ca5b42bc3595_14 e = .yes ∧ e.performed check_ca5b42bc3595_14.act = .yes ∧
    e.conformity check_ca5b42bc3595_14.authority check_ca5b42bc3595_14.act = .yes :=
  success_iff check_ca5b42bc3595_14 e
example : tests check_ca5b42bc3595_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第二十一条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_ffa451c7b02c_21 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_ffa451c7b02c_21 (e : Evidence) :
    review check_ffa451c7b02c_21 e = success check_ffa451c7b02c_21.mode ↔
    e.scope check_ffa451c7b02c_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ffa451c7b02c_21.authority = .yes ∧ e.version check_ffa451c7b02c_21.authority = .yes ∧
    route check_ffa451c7b02c_21 e = .yes ∧ e.performed check_ffa451c7b02c_21.act = .yes ∧
    e.conformity check_ffa451c7b02c_21.authority check_ffa451c7b02c_21.act = .yes :=
  success_iff check_ffa451c7b02c_21 e
example : tests check_ffa451c7b02c_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十九条（节选）　但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
按明文援引核对办理
-/
def check_8141e4b42705_19 : Rule :=
  ⟨"但法律、法规规定应当由县级人民政府履行的职责，", "依照", "相关规定", "执行", .direct⟩
theorem rule_8141e4b42705_19 (e : Evidence) :
    review check_8141e4b42705_19 e = success check_8141e4b42705_19.mode ↔
    e.scope check_8141e4b42705_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8141e4b42705_19.authority = .yes ∧ e.version check_8141e4b42705_19.authority = .yes ∧
    route check_8141e4b42705_19 e = .yes ∧ e.performed check_8141e4b42705_19.act = .yes ∧
    e.conformity check_8141e4b42705_19.authority check_8141e4b42705_19.act = .yes :=
  success_iff check_8141e4b42705_19 e
example : tests check_8141e4b42705_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
