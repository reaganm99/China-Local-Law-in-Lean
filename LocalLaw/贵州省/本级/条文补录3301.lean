import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第五十七条（节选）　违反本条例的行为，由交通建设工程质量监督机构或者其他有关部门依法予以处罚，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_847767d81c15_57 : Rule := ⟨"违反本条例的行为，由交通建设工程质量监督机构或者其他有关部门依法予以处罚，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_847767d81c15_57 (e : Evidence) :
    review check_847767d81c15_57 e = .refer ↔ directs check_847767d81c15_57 e :=
  refer_iff check_847767d81c15_57 e
example : tests check_847767d81c15_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第二条（节选）　法律、行政法规对交通运输综合行政执法另有规定的，从其规定。
另有规定转致核对
-/
def check_b9bc408a4d77_2 : Rule := ⟨"", "法律、行政法规对交通运输综合行政执法", "另有规定", .alternative⟩
theorem rule_b9bc408a4d77_2 (e : Evidence) :
    review check_b9bc408a4d77_2 e = .refer ↔ directs check_b9bc408a4d77_2 e :=
  refer_iff check_b9bc408a4d77_2 e
example : tests check_b9bc408a4d77_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第五十条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_bc7c48a1e45f_50 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_bc7c48a1e45f_50 (e : Evidence) :
    review check_bc7c48a1e45f_50 e = .refer ↔ directs check_bc7c48a1e45f_50 e :=
  refer_iff check_bc7c48a1e45f_50 e
example : tests check_bc7c48a1e45f_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十三条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_cbe903034ad2_43 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_cbe903034ad2_43 (e : Evidence) :
    review check_cbe903034ad2_43 e = .refer ↔ directs check_cbe903034ad2_43 e :=
  refer_iff check_cbe903034ad2_43 e
example : tests check_cbe903034ad2_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第三十二条（节选）　对违反本条例规定的行为，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_a61d605622df_32 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_a61d605622df_32 (e : Evidence) :
    review check_a61d605622df_32 e = .refer ↔ directs check_a61d605622df_32 e :=
  refer_iff check_a61d605622df_32 e
example : tests check_a61d605622df_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第三十五条（节选）　对违反本条例规定的行为，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_3e277fbdb6ae_35 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_3e277fbdb6ae_35 (e : Evidence) :
    review check_3e277fbdb6ae_35 e = .refer ↔ directs check_3e277fbdb6ae_35 e :=
  refer_iff check_3e277fbdb6ae_35 e
example : tests check_3e277fbdb6ae_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第五十条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_e79eae5b1b8a_50 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_e79eae5b1b8a_50 (e : Evidence) :
    review check_e79eae5b1b8a_50 e = .refer ↔ directs check_e79eae5b1b8a_50 e :=
  refer_iff check_e79eae5b1b8a_50 e
example : tests check_e79eae5b1b8a_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第九十一条（节选）　违反本条例规定的其他违法行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_fbfe4831ebdb_91 : Rule := ⟨"违反本条例规定的其他违法行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_fbfe4831ebdb_91 (e : Evidence) :
    review check_fbfe4831ebdb_91 e = .refer ↔ directs check_fbfe4831ebdb_91 e :=
  refer_iff check_fbfe4831ebdb_91 e
example : tests check_fbfe4831ebdb_91 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七十四条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_440172a91365_74 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_440172a91365_74 (e : Evidence) :
    review check_440172a91365_74 e = .refer ↔ directs check_440172a91365_74 e :=
  refer_iff check_440172a91365_74 e
example : tests check_440172a91365_74 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十三条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_94309a0da2f0_13 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_94309a0da2f0_13 (e : Evidence) :
    review check_94309a0da2f0_13 e = .refer ↔ directs check_94309a0da2f0_13 e :=
  refer_iff check_94309a0da2f0_13 e
example : tests check_94309a0da2f0_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十九条（节选）　违反本条例规定，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_75e862d2e613_29 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_75e862d2e613_29 (e : Evidence) :
    review check_75e862d2e613_29 e = .refer ↔ directs check_75e862d2e613_29 e :=
  refer_iff check_75e862d2e613_29 e
example : tests check_75e862d2e613_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十六条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_89d8fa268aac_86 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_89d8fa268aac_86 (e : Evidence) :
    review check_89d8fa268aac_86 e = .refer ↔ directs check_89d8fa268aac_86 e :=
  refer_iff check_89d8fa268aac_86 e
example : tests check_89d8fa268aac_86 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第四十四条（节选）　违反本条例规定，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_3449659e2555_44 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_3449659e2555_44 (e : Evidence) :
    review check_3449659e2555_44 e = .refer ↔ directs check_3449659e2555_44 e :=
  refer_iff check_3449659e2555_44 e
example : tests check_3449659e2555_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第三十一条（节选）　违反本条例规定，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_7a1225cc6167_31 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_7a1225cc6167_31 (e : Evidence) :
    review check_7a1225cc6167_31 e = .refer ↔ directs check_7a1225cc6167_31 e :=
  refer_iff check_7a1225cc6167_31 e
example : tests check_7a1225cc6167_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5c30ecbae853_38 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_5c30ecbae853_38 (e : Evidence) :
    review check_5c30ecbae853_38 e = .refer ↔ directs check_5c30ecbae853_38 e :=
  refer_iff check_5c30ecbae853_38 e
example : tests check_5c30ecbae853_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二条（节选）　红色资源中涉及的有关文物、档案、烈士纪念设施、历史建筑、遗址遗迹等，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_de3c6091d0b1_2 : Rule := ⟨"红色资源中涉及的有关文物、档案、烈士纪念设施、历史建筑、遗址遗迹等，", "法律、法规", "已有规定", .existing⟩
theorem rule_de3c6091d0b1_2 (e : Evidence) :
    review check_de3c6091d0b1_2 e = .refer ↔ directs check_de3c6091d0b1_2 e :=
  refer_iff check_de3c6091d0b1_2 e
example : tests check_de3c6091d0b1_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第四十五条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_5cb2b48239ab_45 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_5cb2b48239ab_45 (e : Evidence) :
    review check_5cb2b48239ab_45 e = .refer ↔ directs check_5cb2b48239ab_45 e :=
  refer_iff check_5cb2b48239ab_45 e
example : tests check_5cb2b48239ab_45 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e9f8a6ff89a5_35 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_e9f8a6ff89a5_35 (e : Evidence) :
    review check_e9f8a6ff89a5_35 e = .refer ↔ directs check_e9f8a6ff89a5_35 e :=
  refer_iff check_e9f8a6ff89a5_35 e
example : tests check_e9f8a6ff89a5_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十九条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_4d625032bfb3_59 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_4d625032bfb3_59 (e : Evidence) :
    review check_4d625032bfb3_59 e = .refer ↔ directs check_4d625032bfb3_59 e :=
  refer_iff check_4d625032bfb3_59 e
example : tests check_4d625032bfb3_59 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第五十九条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_5398ec2875e1_59 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_5398ec2875e1_59 (e : Evidence) :
    review check_5398ec2875e1_59 e = .refer ↔ directs check_5398ec2875e1_59 e :=
  refer_iff check_5398ec2875e1_59 e
example : tests check_5398ec2875e1_59 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
