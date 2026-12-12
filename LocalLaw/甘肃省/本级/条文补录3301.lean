import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b231509666f4_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b231509666f4_26 (e : Evidence) :
    review check_b231509666f4_26 e = .refer ↔ directs check_b231509666f4_26 e :=
  refer_iff check_b231509666f4_26 e
example : tests check_b231509666f4_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第五十一条（节选）　违反本条例规定，从事农产品生产、初加工、包装、贮运、经营和监督管理等活动，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f553e5b81196_51 : Rule := ⟨"违反本条例规定，从事农产品生产、初加工、包装、贮运、经营和监督管理等活动，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_f553e5b81196_51 (e : Evidence) :
    review check_f553e5b81196_51 e = .refer ↔ directs check_f553e5b81196_51 e :=
  refer_iff check_f553e5b81196_51 e
example : tests check_f553e5b81196_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十四条（节选）　涉及自然保护区、风景名胜区、饮用水水源保护区等区域，法律法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_33c0bf768101_14 : Rule := ⟨"涉及自然保护区、风景名胜区、饮用水水源保护区等区域，", "法律法规和国家", "另有规定", .alternative⟩
theorem rule_33c0bf768101_14 (e : Evidence) :
    review check_33c0bf768101_14 e = .refer ↔ directs check_33c0bf768101_14 e :=
  refer_iff check_33c0bf768101_14 e
example : tests check_33c0bf768101_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四十四条（节选）　对违反本办法的行为，《中华人民共和国突发事件应对法》以及其他法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_3d2631f4608e_44 : Rule := ⟨"对违反本办法的行为，", "《中华人民共和国突发事件应对法》以及其他法律、法规", "已经规定法律责任", .liability⟩
theorem rule_3d2631f4608e_44 (e : Evidence) :
    review check_3d2631f4608e_44 e = .refer ↔ directs check_3d2631f4608e_44 e :=
  refer_iff check_3d2631f4608e_44 e
example : tests check_3d2631f4608e_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第二条（节选）　国家对农膜生产、销售、使用和回收利用已有规定的，从其规定。
已有规定转致核对
-/
def check_ca489e241d4b_2 : Rule := ⟨"", "国家对农膜生产、销售、使用和回收利用", "已有规定", .existing⟩
theorem rule_ca489e241d4b_2 (e : Evidence) :
    review check_ca489e241d4b_2 e = .refer ↔ directs check_ca489e241d4b_2 e :=
  refer_iff check_ca489e241d4b_2 e
example : tests check_ca489e241d4b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第二条（节选）　交通运输、水利等专业建设工程造价活动管理，国家另有规定的，从其规定。
另有规定转致核对
-/
def check_e2086a87a87f_2 : Rule := ⟨"交通运输、水利等专业建设工程造价活动管理，", "国家", "另有规定", .alternative⟩
theorem rule_e2086a87a87f_2 (e : Evidence) :
    review check_e2086a87a87f_2 e = .refer ↔ directs check_e2086a87a87f_2 e :=
  refer_iff check_e2086a87a87f_2 e
example : tests check_e2086a87a87f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二条（节选）　法律、行政法规对开发区的规划建设、产业促进、服务保障以及相关活动已有规定的，从其规定。
已有规定转致核对
-/
def check_a2f21c192f35_2 : Rule := ⟨"", "法律、行政法规对开发区的规划建设、产业促进、服务保障以及相关活动", "已有规定", .existing⟩
theorem rule_a2f21c192f35_2 (e : Evidence) :
    review check_a2f21c192f35_2 e = .refer ↔ directs check_a2f21c192f35_2 e :=
  refer_iff check_a2f21c192f35_2 e
example : tests check_a2f21c192f35_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二条（节选）　法律、行政法规对招标投标活动已有规定的，从其规定。
已有规定转致核对
-/
def check_bbe0c75b8c95_2 : Rule := ⟨"", "法律、行政法规对招标投标活动", "已有规定", .existing⟩
theorem rule_bbe0c75b8c95_2 (e : Evidence) :
    review check_bbe0c75b8c95_2 e = .refer ↔ directs check_bbe0c75b8c95_2 e :=
  refer_iff check_bbe0c75b8c95_2 e
example : tests check_bbe0c75b8c95_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第四十条（节选）　招标投标违法行为，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bbe0c75b8c95_40 : Rule := ⟨"招标投标违法行为，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_bbe0c75b8c95_40 (e : Evidence) :
    review check_bbe0c75b8c95_40 e = .refer ↔ directs check_bbe0c75b8c95_40 e :=
  refer_iff check_bbe0c75b8c95_40 e
example : tests check_bbe0c75b8c95_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第二条（节选）　法律、行政法规对气候资源保护和开发利用已有规定的，从其规定。
已有规定转致核对
-/
def check_b51748c5ba90_2 : Rule := ⟨"", "法律、行政法规对气候资源保护和开发利用", "已有规定", .existing⟩
theorem rule_b51748c5ba90_2 (e : Evidence) :
    review check_b51748c5ba90_2 e = .refer ↔ directs check_b51748c5ba90_2 e :=
  refer_iff check_b51748c5ba90_2 e
example : tests check_b51748c5ba90_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十五条（节选）　国家对计价标准和计算方法另有规定的，从其规定。
另有规定转致核对
-/
def check_1aced5cf45ae_15 : Rule := ⟨"", "国家对计价标准和计算方法", "另有规定", .alternative⟩
theorem rule_1aced5cf45ae_15 (e : Evidence) :
    review check_1aced5cf45ae_15 e = .refer ↔ directs check_1aced5cf45ae_15 e :=
  refer_iff check_1aced5cf45ae_15 e
example : tests check_1aced5cf45ae_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三十四条（节选）　法律、行政法规对红十字工作及其相关活动已有规定的，从其规定。
已有规定转致核对
-/
def check_1fd4b000f950_34 : Rule := ⟨"", "法律、行政法规对红十字工作及其相关活动", "已有规定", .existing⟩
theorem rule_1fd4b000f950_34 (e : Evidence) :
    review check_1fd4b000f950_34 e = .refer ↔ directs check_1fd4b000f950_34 e :=
  refer_iff check_1fd4b000f950_34 e
example : tests check_1fd4b000f950_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二条（节选）　法律、行政法规对统计活动已有规定的，从其规定。
已有规定转致核对
-/
def check_2072d20e77dd_2 : Rule := ⟨"", "法律、行政法规对统计活动", "已有规定", .existing⟩
theorem rule_2072d20e77dd_2 (e : Evidence) :
    review check_2072d20e77dd_2 e = .refer ↔ directs check_2072d20e77dd_2 e :=
  refer_iff check_2072d20e77dd_2 e
example : tests check_2072d20e77dd_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十二条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2072d20e77dd_22 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_2072d20e77dd_22 (e : Evidence) :
    review check_2072d20e77dd_22 e = .refer ↔ directs check_2072d20e77dd_22 e :=
  refer_iff check_2072d20e77dd_22 e
example : tests check_2072d20e77dd_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第二十九条（节选）　法律、法规对自然保护区管理已有规定的，从其规定。
已有规定转致核对
-/
def check_a20a495ffee9_29 : Rule := ⟨"", "法律、法规对自然保护区管理", "已有规定", .existing⟩
theorem rule_a20a495ffee9_29 (e : Evidence) :
    review check_a20a495ffee9_29 e = .refer ↔ directs check_a20a495ffee9_29 e :=
  refer_iff check_a20a495ffee9_29 e
example : tests check_a20a495ffee9_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十九条（节选）　法律、行政法规对辐射污染防治已有规定的，从其规定。
已有规定转致核对
-/
def check_45366ff3a45e_29 : Rule := ⟨"", "法律、行政法规对辐射污染防治", "已有规定", .existing⟩
theorem rule_45366ff3a45e_29 (e : Evidence) :
    review check_45366ff3a45e_29 e = .refer ↔ directs check_45366ff3a45e_29 e :=
  refer_iff check_45366ff3a45e_29 e
example : tests check_45366ff3a45e_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第四十四条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_32153ea0e1b6_44 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_32153ea0e1b6_44 (e : Evidence) :
    review check_32153ea0e1b6_44 e = .refer ↔ directs check_32153ea0e1b6_44 e :=
  refer_iff check_32153ea0e1b6_44 e
example : tests check_32153ea0e1b6_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第四十条（节选）　法律、法规对风景名胜区管理已有规定的，从其规定。
已有规定转致核对
-/
def check_d24f97614274_40 : Rule := ⟨"", "法律、法规对风景名胜区管理", "已有规定", .existing⟩
theorem rule_d24f97614274_40 (e : Evidence) :
    review check_d24f97614274_40 e = .refer ↔ directs check_d24f97614274_40 e :=
  refer_iff check_d24f97614274_40 e
example : tests check_d24f97614274_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
