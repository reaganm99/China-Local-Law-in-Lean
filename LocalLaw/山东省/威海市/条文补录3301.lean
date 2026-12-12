import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规对法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_820066c043cf_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已经作出规定", .liability⟩
theorem rule_820066c043cf_40 (e : Evidence) :
    review check_820066c043cf_40 e = .refer ↔ directs check_820066c043cf_40 e :=
  refer_iff check_820066c043cf_40 e
example : tests check_820066c043cf_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_b1f0c753829c_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_b1f0c753829c_35 (e : Evidence) :
    review check_b1f0c753829c_35 e = .refer ↔ directs check_b1f0c753829c_35 e :=
  refer_iff check_b1f0c753829c_35 e
example : tests check_b1f0c753829c_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_c4c35e0d212c_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_c4c35e0d212c_37 (e : Evidence) :
    review check_c4c35e0d212c_37 e = .refer ↔ directs check_c4c35e0d212c_37 e :=
  refer_iff check_c4c35e0d212c_37 e
example : tests check_c4c35e0d212c_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二条（节选）　其他法律、法规对城市国际化促进工作另有规定的，从其规定。
另有规定转致核对
-/
def check_7ab13944d29f_2 : Rule := ⟨"", "其他法律、法规对城市国际化促进工作", "另有规定", .alternative⟩
theorem rule_7ab13944d29f_2 (e : Evidence) :
    review check_7ab13944d29f_2 e = .refer ↔ directs check_7ab13944d29f_2 e :=
  refer_iff check_7ab13944d29f_2 e
example : tests check_7ab13944d29f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_59c3e7be575d_28 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_59c3e7be575d_28 (e : Evidence) :
    review check_59c3e7be575d_28 e = .refer ↔ directs check_59c3e7be575d_28 e :=
  refer_iff check_59c3e7be575d_28 e
example : tests check_59c3e7be575d_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十九条（节选）　违反本条例规定的行为，其他法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_7605d4e0e6dc_59 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_7605d4e0e6dc_59 (e : Evidence) :
    review check_7605d4e0e6dc_59 e = .refer ↔ directs check_7605d4e0e6dc_59 e :=
  refer_iff check_7605d4e0e6dc_59 e
example : tests check_7605d4e0e6dc_59 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_f1b72052fde5_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_f1b72052fde5_39 (e : Evidence) :
    review check_f1b72052fde5_39 e = .refer ↔ directs check_f1b72052fde5_39 e :=
  refer_iff check_f1b72052fde5_39 e
example : tests check_f1b72052fde5_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二条（节选）　有关法律、法规对森林防火已有规定的，从其规定。
已有规定转致核对
-/
def check_58940e2b3e6b_2 : Rule := ⟨"", "有关法律、法规对森林防火", "已有规定", .existing⟩
theorem rule_58940e2b3e6b_2 (e : Evidence) :
    review check_58940e2b3e6b_2 e = .refer ↔ directs check_58940e2b3e6b_2 e :=
  refer_iff check_58940e2b3e6b_2 e
example : tests check_58940e2b3e6b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8fc48d1f0467_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_8fc48d1f0467_48 (e : Evidence) :
    review check_8fc48d1f0467_48 e = .refer ↔ directs check_8fc48d1f0467_48 e :=
  refer_iff check_8fc48d1f0467_48 e
example : tests check_8fc48d1f0467_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二条（节选）　有关法律、法规对海岛保护、海上交通、船舶污染、海水养殖等已有规定的，从其规定。
已有规定转致核对
-/
def check_329ec2c4b1d8_2 : Rule := ⟨"", "有关法律、法规对海岛保护、海上交通、船舶污染、海水养殖等", "已有规定", .existing⟩
theorem rule_329ec2c4b1d8_2 (e : Evidence) :
    review check_329ec2c4b1d8_2 e = .refer ↔ directs check_329ec2c4b1d8_2 e :=
  refer_iff check_329ec2c4b1d8_2 e
example : tests check_329ec2c4b1d8_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_329ec2c4b1d8_36 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_329ec2c4b1d8_36 (e : Evidence) :
    review check_329ec2c4b1d8_36 e = .refer ↔ directs check_329ec2c4b1d8_36 e :=
  refer_iff check_329ec2c4b1d8_36 e
example : tests check_329ec2c4b1d8_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第二十五条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_d5cae19aab85_25 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_d5cae19aab85_25 (e : Evidence) :
    review check_d5cae19aab85_25 e = .refer ↔ directs check_d5cae19aab85_25 e :=
  refer_iff check_d5cae19aab85_25 e
example : tests check_d5cae19aab85_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第二条（节选）　有关法律、法规对生活垃圾资源化利用已有规定的，从其规定。
已有规定转致核对
-/
def check_4bcd00716b3e_2 : Rule := ⟨"", "有关法律、法规对生活垃圾资源化利用", "已有规定", .existing⟩
theorem rule_4bcd00716b3e_2 (e : Evidence) :
    review check_4bcd00716b3e_2 e = .refer ↔ directs check_4bcd00716b3e_2 e :=
  refer_iff check_4bcd00716b3e_2 e
example : tests check_4bcd00716b3e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_a351da003a05_60 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_a351da003a05_60 (e : Evidence) :
    review check_a351da003a05_60 e = .refer ↔ directs check_a351da003a05_60 e :=
  refer_iff check_a351da003a05_60 e
example : tests check_a351da003a05_60 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十八条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_a351da003a05_78 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_a351da003a05_78 (e : Evidence) :
    review check_a351da003a05_78 e = .refer ↔ directs check_a351da003a05_78 e :=
  refer_iff check_a351da003a05_78 e
example : tests check_a351da003a05_78 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_96c2df1d4fe3_46 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_96c2df1d4fe3_46 (e : Evidence) :
    review check_96c2df1d4fe3_46 e = .refer ↔ directs check_96c2df1d4fe3_46 e :=
  refer_iff check_96c2df1d4fe3_46 e
example : tests check_96c2df1d4fe3_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_ccbaa8488601_32 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_ccbaa8488601_32 (e : Evidence) :
    review check_ccbaa8488601_32 e = .refer ↔ directs check_ccbaa8488601_32 e :=
  refer_iff check_ccbaa8488601_32 e
example : tests check_ccbaa8488601_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
