import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_35e5170346a1_24 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_35e5170346a1_24 (e : Evidence) :
    review check_35e5170346a1_24 e = .refer ↔ directs check_35e5170346a1_24 e :=
  refer_iff check_35e5170346a1_24 e
example : tests check_35e5170346a1_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第三十九条（节选）　法律、法规对城市绿化以及古树名木等管理有规定的，从其规定。
已有规定转致核对
-/
def check_4759872cec30_39 : Rule := ⟨"", "法律、法规对城市绿化以及古树名木等管理", "有规定", .existing⟩
theorem rule_4759872cec30_39 (e : Evidence) :
    review check_4759872cec30_39 e = .refer ↔ directs check_4759872cec30_39 e :=
  refer_iff check_4759872cec30_39 e
example : tests check_4759872cec30_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第三十九条（节选）　对侵害本条例规定的城市道路设施、城市桥涵设施、城市照明设施和城市排水设施及其附属设施以外其它市政设施的行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_6e6f0c4a01d3_39 : Rule := ⟨"对侵害本条例规定的城市道路设施、城市桥涵设施、城市照明设施和城市排水设施及其附属设施以外其它市政设施的行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_6e6f0c4a01d3_39 (e : Evidence) :
    review check_6e6f0c4a01d3_39 e = .refer ↔ directs check_6e6f0c4a01d3_39 e :=
  refer_iff check_6e6f0c4a01d3_39 e
example : tests check_6e6f0c4a01d3_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_6a85c3729ed7_14 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_6a85c3729ed7_14 (e : Evidence) :
    review check_6a85c3729ed7_14 e = .refer ↔ directs check_6a85c3729ed7_14 e :=
  refer_iff check_6a85c3729ed7_14 e
example : tests check_6a85c3729ed7_14 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
