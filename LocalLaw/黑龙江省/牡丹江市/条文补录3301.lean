import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十五条（节选）　法律、法规对设区的市人民代表大会常务委员会议事程序另有规定的，从其规定。
另有规定转致核对
-/
def check_10f051256158_45 : Rule := ⟨"", "法律、法规对设区的市人民代表大会常务委员会议事程序", "另有规定", .alternative⟩
theorem rule_10f051256158_45 (e : Evidence) :
    review check_10f051256158_45 e = .refer ↔ directs check_10f051256158_45 e :=
  refer_iff check_10f051256158_45 e
example : tests check_10f051256158_45 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第二十五条（节选）　法律、法规对废弃食用菌菌包污染防治和综合利用另有规定的，从其规定。
另有规定转致核对
-/
def check_afcd06292221_25 : Rule := ⟨"", "法律、法规对废弃食用菌菌包污染防治和综合利用", "另有规定", .alternative⟩
theorem rule_afcd06292221_25 (e : Evidence) :
    review check_afcd06292221_25 e = .refer ↔ directs check_afcd06292221_25 e :=
  refer_iff check_afcd06292221_25 e
example : tests check_afcd06292221_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第二十二条（节选）　对于违反餐厨废弃物管理的行为，有关法律、法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_124fd57301a6_22 : Rule := ⟨"对于违反餐厨废弃物管理的行为，", "有关法律、法规", "已有行政处罚规定", .penalty⟩
theorem rule_124fd57301a6_22 (e : Evidence) :
    review check_124fd57301a6_22 e = .refer ↔ directs check_124fd57301a6_22 e :=
  refer_iff check_124fd57301a6_22 e
example : tests check_124fd57301a6_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第二十六条（节选）　法律、法规对风景名胜区和船舶管理另有规定的，从其规定。
另有规定转致核对
-/
def check_e1e2cd7aaa95_26 : Rule := ⟨"", "法律、法规对风景名胜区和船舶管理", "另有规定", .alternative⟩
theorem rule_e1e2cd7aaa95_26 (e : Evidence) :
    review check_e1e2cd7aaa95_26 e = .refer ↔ directs check_e1e2cd7aaa95_26 e :=
  refer_iff check_e1e2cd7aaa95_26 e
example : tests check_e1e2cd7aaa95_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第三十二条（节选）　法律、法规对水生态环境保护另有规定的，从其规定。
另有规定转致核对
-/
def check_7621443fc67e_32 : Rule := ⟨"", "法律、法规对水生态环境保护", "另有规定", .alternative⟩
theorem rule_7621443fc67e_32 (e : Evidence) :
    review check_7621443fc67e_32 e = .refer ↔ directs check_7621443fc67e_32 e :=
  refer_iff check_7621443fc67e_32 e
example : tests check_7621443fc67e_32 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
