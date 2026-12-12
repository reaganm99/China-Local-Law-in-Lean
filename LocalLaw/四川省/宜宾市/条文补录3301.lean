import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第八条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_6debdb6cee23_8 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_6debdb6cee23_8 (e : Evidence) :
    review check_6debdb6cee23_8 e = .refer ↔ directs check_6debdb6cee23_8 e :=
  refer_iff check_6debdb6cee23_8 e
example : tests check_6debdb6cee23_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第五十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3e0cae0666fa_50 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_3e0cae0666fa_50 (e : Evidence) :
    review check_3e0cae0666fa_50 e = .refer ↔ directs check_3e0cae0666fa_50 e :=
  refer_iff check_3e0cae0666fa_50 e
example : tests check_3e0cae0666fa_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_861b96fa9ff0_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_861b96fa9ff0_43 (e : Evidence) :
    review check_861b96fa9ff0_43 e = .refer ↔ directs check_861b96fa9ff0_43 e :=
  refer_iff check_861b96fa9ff0_43 e
example : tests check_861b96fa9ff0_43 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二条（节选）　公共交通车辆、客货运车辆等专业运输车辆以及摩托车停车设施的规划、建设、使用和管理等活动，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2cebf5a3fb07_2 : Rule := ⟨"公共交通车辆、客货运车辆等专业运输车辆以及摩托车停车设施的规划、建设、使用和管理等活动，", "法律、法规", "另有规定", .alternative⟩
theorem rule_2cebf5a3fb07_2 (e : Evidence) :
    review check_2cebf5a3fb07_2 e = .refer ↔ directs check_2cebf5a3fb07_2 e :=
  refer_iff check_2cebf5a3fb07_2 e
example : tests check_2cebf5a3fb07_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bc812ecb41d5_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_bc812ecb41d5_26 (e : Evidence) :
    review check_bc812ecb41d5_26 e = .refer ↔ directs check_bc812ecb41d5_26 e :=
  refer_iff check_bc812ecb41d5_26 e
example : tests check_bc812ecb41d5_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f07a1a038f03_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f07a1a038f03_45 (e : Evidence) :
    review check_f07a1a038f03_45 e = .refer ↔ directs check_f07a1a038f03_45 e :=
  refer_iff check_f07a1a038f03_45 e
example : tests check_f07a1a038f03_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
