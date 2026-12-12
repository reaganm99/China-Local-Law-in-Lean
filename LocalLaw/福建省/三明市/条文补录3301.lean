import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第二条（节选）　法律、法规对农村消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_5ce5789478fa_2 : Rule := ⟨"", "法律、法规对农村消防工作", "另有规定", .alternative⟩
theorem rule_5ce5789478fa_2 (e : Evidence) :
    review check_5ce5789478fa_2 e = .refer ↔ directs check_5ce5789478fa_2 e :=
  refer_iff check_5ce5789478fa_2 e
example : tests check_5ce5789478fa_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_09e3fa417a65_28 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_09e3fa417a65_28 (e : Evidence) :
    review check_09e3fa417a65_28 e = .refer ↔ directs check_09e3fa417a65_28 e :=
  refer_iff check_09e3fa417a65_28 e
example : tests check_09e3fa417a65_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、饮用水水源保护区、林地、湿地、公路等区域的园林绿化和城市古树名木的保护管理另有规定的，从其规定。
另有规定转致核对
-/
def check_44748d93c05a_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、饮用水水源保护区、林地、湿地、公路等区域的园林绿化和城市古树名木的保护管理", "另有规定", .alternative⟩
theorem rule_44748d93c05a_2 (e : Evidence) :
    review check_44748d93c05a_2 e = .refer ↔ directs check_44748d93c05a_2 e :=
  refer_iff check_44748d93c05a_2 e
example : tests check_44748d93c05a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四十六条（节选）　本条例规定的违法行为，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_54cd20e80166_46 : Rule := ⟨"本条例规定的违法行为，", "法律、法规", "已有规定", .existing⟩
theorem rule_54cd20e80166_46 (e : Evidence) :
    review check_54cd20e80166_46 e = .refer ↔ directs check_54cd20e80166_46 e :=
  refer_iff check_54cd20e80166_46 e
example : tests check_54cd20e80166_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_53a1c2d03c6e_24 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_53a1c2d03c6e_24 (e : Evidence) :
    review check_53a1c2d03c6e_24 e = .refer ↔ directs check_53a1c2d03c6e_24 e :=
  refer_iff check_53a1c2d03c6e_24 e
example : tests check_53a1c2d03c6e_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
