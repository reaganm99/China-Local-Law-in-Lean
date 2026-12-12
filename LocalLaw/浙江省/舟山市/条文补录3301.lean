import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8ea69aa23dd1_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8ea69aa23dd1_37 (e : Evidence) :
    review check_8ea69aa23dd1_37 e = .refer ↔ directs check_8ea69aa23dd1_37 e :=
  refer_iff check_8ea69aa23dd1_37 e
example : tests check_8ea69aa23dd1_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区等另有规定的，从其规定。
另有规定转致核对
-/
def check_c4dc3e24eb88_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区等", "另有规定", .alternative⟩
theorem rule_c4dc3e24eb88_2 (e : Evidence) :
    review check_c4dc3e24eb88_2 e = .refer ↔ directs check_c4dc3e24eb88_2 e :=
  refer_iff check_c4dc3e24eb88_2 e
example : tests check_c4dc3e24eb88_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f6201bbfb285_27 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f6201bbfb285_27 (e : Evidence) :
    review check_f6201bbfb285_27 e = .refer ↔ directs check_f6201bbfb285_27 e :=
  refer_iff check_f6201bbfb285_27 e
example : tests check_f6201bbfb285_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三十二条（节选）　违反本条例关于公共环境文明、公共秩序文明、公共交通文明、社区文明、旅游文明等规定的行为，法律、行政法规和省的地方性法规有规定的，从其规定。
已有规定转致核对
-/
def check_93f0a4f444e3_32 : Rule := ⟨"违反本条例关于公共环境文明、公共秩序文明、公共交通文明、社区文明、旅游文明等规定的行为，", "法律、行政法规和省的地方性法规", "有规定", .existing⟩
theorem rule_93f0a4f444e3_32 (e : Evidence) :
    review check_93f0a4f444e3_32 e = .refer ↔ directs check_93f0a4f444e3_32 e :=
  refer_iff check_93f0a4f444e3_32 e
example : tests check_93f0a4f444e3_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
原文节选
第十四条（节选）　违反本规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e0cfd87f881b_14 : Rule := ⟨"违反本规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e0cfd87f881b_14 (e : Evidence) :
    review check_e0cfd87f881b_14 e = .refer ↔ directs check_e0cfd87f881b_14 e :=
  refer_iff check_e0cfd87f881b_14 e
example : tests check_e0cfd87f881b_14 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第二十一条（节选）　违反本规定的行为，有关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d280b65c46e7_21 : Rule := ⟨"违反本规定的行为，", "有关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d280b65c46e7_21 (e : Evidence) :
    review check_d280b65c46e7_21 e = .refer ↔ directs check_d280b65c46e7_21 e :=
  refer_iff check_d280b65c46e7_21 e
example : tests check_d280b65c46e7_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c08b5b96b71b_39 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c08b5b96b71b_39 (e : Evidence) :
    review check_c08b5b96b71b_39 e = .refer ↔ directs check_c08b5b96b71b_39 e :=
  refer_iff check_c08b5b96b71b_39 e
example : tests check_c08b5b96b71b_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四十三条（节选）　在科技创新工作中有抄袭、剽窃他人科技成果，或者有弄虚作假骗取科技奖励、资助以及有其他违反本条例规定行为的，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f721f1f9ba54_43 : Rule := ⟨"在科技创新工作中有抄袭、剽窃他人科技成果，或者有弄虚作假骗取科技奖励、资助以及有其他违反本条例规定行为的，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f721f1f9ba54_43 (e : Evidence) :
    review check_f721f1f9ba54_43 e = .refer ↔ directs check_f721f1f9ba54_43 e :=
  refer_iff check_f721f1f9ba54_43 e
example : tests check_f721f1f9ba54_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第十二条（节选）　违反本规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_46095584ded9_12 : Rule := ⟨"违反本规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_46095584ded9_12 (e : Evidence) :
    review check_46095584ded9_12 e = .refer ↔ directs check_46095584ded9_12 e :=
  refer_iff check_46095584ded9_12 e
example : tests check_46095584ded9_12 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
