import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十七条（节选）　本条例规定的行政处罚，由市、县（市、区）人民政府住房和城乡建设行政主管部门实施，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_50c6c4896d6c_17 : Rule := ⟨"本条例规定的行政处罚，由市、县（市、区）人民政府住房和城乡建设行政主管部门实施，", "法律法规", "另有规定", .alternative⟩
theorem rule_50c6c4896d6c_17 (e : Evidence) :
    review check_50c6c4896d6c_17 e = .refer ↔ directs check_50c6c4896d6c_17 e :=
  refer_iff check_50c6c4896d6c_17 e
example : tests check_50c6c4896d6c_17 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第三十条（节选）　违反本条例规定的不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e609d94b809c_30 : Rule := ⟨"违反本条例规定的不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_e609d94b809c_30 (e : Evidence) :
    review check_e609d94b809c_30 e = .refer ↔ directs check_e609d94b809c_30 e :=
  refer_iff check_e609d94b809c_30 e
example : tests check_e609d94b809c_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
