import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十八条（节选）　起草部门应当充分调查研究，采取座谈、论证、听证等方式，广泛听取有关部门、组织和社会公众等各方面的意见。
列明手段与对应事项核对
-/
def check_9a8ce6c14dde_18 : Rule :=
  ⟨"起草部门应当充分调查研究，采取", ["座谈", "论证", "听证"], "方式", "广泛听取有关部门、组织和社会公众等各方面的意见"⟩
theorem rule_9a8ce6c14dde_18 (e : Evidence) :
    review check_9a8ce6c14dde_18 e = .listed ↔ matched check_9a8ce6c14dde_18 e :=
  listed_iff check_9a8ce6c14dde_18 e
example : tests check_9a8ce6c14dde_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十七条（节选）　纳入跨省通办、跨盟市互办、全市通办的政务服务事项，申请人可就近选择政务服务大厅提交申请，政务服务部门应当通过异地收件与受理、远程审核与决定等方式，协同联动提供服务。
办理要求中的列举方式核对
-/
def check_6e673c210492_27 : Rule :=
  ⟨"纳入跨省通办、跨盟市互办、全市通办的政务服务事项，申请人可就近选择政务服务大厅提交申请，政务服务部门应当通过", ["异地收件与受理", "远程审核与决定"], "方式", "协同联动提供服务"⟩
theorem rule_6e673c210492_27 (e : Evidence) :
    review check_6e673c210492_27 e = .listed ↔ matched check_6e673c210492_27 e :=
  listed_iff check_6e673c210492_27 e
example : tests check_6e673c210492_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
