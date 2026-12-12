import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第四十一条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e06f906e2bcf_41 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_e06f906e2bcf_41 (e : Evidence) :
    review check_e06f906e2bcf_41 e = .refer ↔ directs check_e06f906e2bcf_41 e :=
  refer_iff check_e06f906e2bcf_41 e
example : tests check_e06f906e2bcf_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二条（节选）　法律、法规对保护对象的保护与管理另有规定的，从其规定。
另有规定转致核对
-/
def check_13d559671429_2 : Rule := ⟨"", "法律、法规对保护对象的保护与管理", "另有规定", .alternative⟩
theorem rule_13d559671429_2 (e : Evidence) :
    review check_13d559671429_2 e = .refer ↔ directs check_13d559671429_2 e :=
  refer_iff check_13d559671429_2 e
example : tests check_13d559671429_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十五条（节选）　本条例规定的行政处罚，由城乡环境卫生主管部门实施，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_eed03bb2e2ef_35 : Rule := ⟨"本条例规定的行政处罚，由城乡环境卫生主管部门实施，", "法律、法规", "另有规定", .alternative⟩
theorem rule_eed03bb2e2ef_35 (e : Evidence) :
    review check_eed03bb2e2ef_35 e = .refer ↔ directs check_eed03bb2e2ef_35 e :=
  refer_iff check_eed03bb2e2ef_35 e
example : tests check_eed03bb2e2ef_35 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有其他规定的，从其规定。
已有规定转致核对
-/
def check_eed03bb2e2ef_44 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已有其他规定", .existing⟩
theorem rule_eed03bb2e2ef_44 (e : Evidence) :
    review check_eed03bb2e2ef_44 e = .refer ↔ directs check_eed03bb2e2ef_44 e :=
  refer_iff check_eed03bb2e2ef_44 e
example : tests check_eed03bb2e2ef_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、饮用水水源保护区、公园、湿地、林地、公路等区域绿地的规划、建设、保护和管理另有规定的，从其规定。
另有规定转致核对
-/
def check_11ff289ebeb2_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、饮用水水源保护区、公园、湿地、林地、公路等区域绿地的规划、建设、保护和管理", "另有规定", .alternative⟩
theorem rule_11ff289ebeb2_2 (e : Evidence) :
    review check_11ff289ebeb2_2 e = .refer ↔ directs check_11ff289ebeb2_2 e :=
  refer_iff check_11ff289ebeb2_2 e
example : tests check_11ff289ebeb2_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十七条（节选）　本条例规定的行政管理和执法活动，由湄洲岛管委会组织实施，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_684a47b083b5_27 : Rule := ⟨"本条例规定的行政管理和执法活动，由湄洲岛管委会组织实施，", "法律、法规", "另有规定", .alternative⟩
theorem rule_684a47b083b5_27 (e : Evidence) :
    review check_684a47b083b5_27 e = .refer ↔ directs check_684a47b083b5_27 e :=
  refer_iff check_684a47b083b5_27 e
example : tests check_684a47b083b5_27 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
