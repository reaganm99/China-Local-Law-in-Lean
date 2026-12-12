import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三十四条（节选）　违反本条例，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7678dc79ca7b_34 : Rule := ⟨"违反本条例，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_7678dc79ca7b_34 (e : Evidence) :
    review check_7678dc79ca7b_34 e = .refer ↔ directs check_7678dc79ca7b_34 e :=
  refer_iff check_7678dc79ca7b_34 e
example : tests check_7678dc79ca7b_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等另有规定的，从其规定。
另有规定转致核对
-/
def check_216f9cbd1eb5_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等", "另有规定", .alternative⟩
theorem rule_216f9cbd1eb5_2 (e : Evidence) :
    review check_216f9cbd1eb5_2 e = .refer ↔ directs check_216f9cbd1eb5_2 e :=
  refer_iff check_216f9cbd1eb5_2 e
example : tests check_216f9cbd1eb5_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_216f9cbd1eb5_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_216f9cbd1eb5_27 (e : Evidence) :
    review check_216f9cbd1eb5_27 e = .refer ↔ directs check_216f9cbd1eb5_27 e :=
  refer_iff check_216f9cbd1eb5_27 e
example : tests check_216f9cbd1eb5_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十九条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5d52a1278cf9_29 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_5d52a1278cf9_29 (e : Evidence) :
    review check_5d52a1278cf9_29 e = .refer ↔ directs check_5d52a1278cf9_29 e :=
  refer_iff check_5d52a1278cf9_29 e
example : tests check_5d52a1278cf9_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第十六条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_01a1ca8ec1fb_16 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_01a1ca8ec1fb_16 (e : Evidence) :
    review check_01a1ca8ec1fb_16 e = .refer ↔ directs check_01a1ca8ec1fb_16 e :=
  refer_iff check_01a1ca8ec1fb_16 e
example : tests check_01a1ca8ec1fb_16 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ee218804171f_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ee218804171f_30 (e : Evidence) :
    review check_ee218804171f_30 e = .refer ↔ directs check_ee218804171f_30 e :=
  refer_iff check_ee218804171f_30 e
example : tests check_ee218804171f_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
