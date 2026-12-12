import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_d74f3835b931_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_d74f3835b931_40 (e : Evidence) :
    review check_d74f3835b931_40 e = .refer ↔ directs check_d74f3835b931_40 e :=
  refer_iff check_d74f3835b931_40 e
example : tests check_d74f3835b931_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第五十三条（节选）　法律法规对民用航空、轨道交通、管道交通等其他交通建设工程质量安全有规定的，从其规定。
已有规定转致核对
-/
def check_88fe87251209_53 : Rule := ⟨"", "法律法规对民用航空、轨道交通、管道交通等其他交通建设工程质量安全", "有规定", .existing⟩
theorem rule_88fe87251209_53 (e : Evidence) :
    review check_88fe87251209_53 e = .refer ↔ directs check_88fe87251209_53 e :=
  refer_iff check_88fe87251209_53 e
example : tests check_88fe87251209_53 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五十一条（节选）　法律对表决议案的方式另有规定的，从其规定。
另有规定转致核对
-/
def check_4a0f2003a56d_51 : Rule := ⟨"", "法律对表决议案的方式", "另有规定", .alternative⟩
theorem rule_4a0f2003a56d_51 (e : Evidence) :
    review check_4a0f2003a56d_51 e = .refer ↔ directs check_4a0f2003a56d_51 e :=
  refer_iff check_4a0f2003a56d_51 e
example : tests check_4a0f2003a56d_51 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十三条（节选）　国家对前两款另有规定的，从其规定。
另有规定转致核对
-/
def check_2dcc2e042df1_13 : Rule := ⟨"", "国家对前两款", "另有规定", .alternative⟩
theorem rule_2dcc2e042df1_13 (e : Evidence) :
    review check_2dcc2e042df1_13 e = .refer ↔ directs check_2dcc2e042df1_13 e :=
  refer_iff check_2dcc2e042df1_13 e
example : tests check_2dcc2e042df1_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十五条（节选）　违反本条例规定，《中华人民共和国公路法》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_aafcd7199ffd_25 : Rule := ⟨"违反本条例规定，", "《中华人民共和国公路法》", "已有处罚规定", .penalty⟩
theorem rule_aafcd7199ffd_25 (e : Evidence) :
    review check_aafcd7199ffd_25 e = .refer ↔ directs check_aafcd7199ffd_25 e :=
  refer_iff check_aafcd7199ffd_25 e
example : tests check_aafcd7199ffd_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十四条（节选）　农业机械的安全管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_258f51bbffcd_14 : Rule := ⟨"农业机械的安全管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_258f51bbffcd_14 (e : Evidence) :
    review check_258f51bbffcd_14 e = .refer ↔ directs check_258f51bbffcd_14 e :=
  refer_iff check_258f51bbffcd_14 e
example : tests check_258f51bbffcd_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二条（节选）　法律、行政法规对化解纠纷另有规定的，从其规定。
另有规定转致核对
-/
def check_9f21feb486e4_2 : Rule := ⟨"", "法律、行政法规对化解纠纷", "另有规定", .alternative⟩
theorem rule_9f21feb486e4_2 (e : Evidence) :
    review check_9f21feb486e4_2 e = .refer ↔ directs check_9f21feb486e4_2 e :=
  refer_iff check_9f21feb486e4_2 e
example : tests check_9f21feb486e4_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，从其规定。
另有规定转致核对
-/
def check_9fd29a9da5cc_2 : Rule := ⟨"", "有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全", "另有规定", .alternative⟩
theorem rule_9fd29a9da5cc_2 (e : Evidence) :
    review check_9fd29a9da5cc_2 e = .refer ↔ directs check_9fd29a9da5cc_2 e :=
  refer_iff check_9fd29a9da5cc_2 e
example : tests check_9fd29a9da5cc_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第二条（节选）　法律法规对平安建设及其监督管理工作已有规定的，从其规定。
已有规定转致核对
-/
def check_55dd285e32aa_2 : Rule := ⟨"", "法律法规对平安建设及其监督管理工作", "已有规定", .existing⟩
theorem rule_55dd285e32aa_2 (e : Evidence) :
    review check_55dd285e32aa_2 e = .refer ↔ directs check_55dd285e32aa_2 e :=
  refer_iff check_55dd285e32aa_2 e
example : tests check_55dd285e32aa_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十九条（节选）　本条例涉及交通、水利、铁路、电力、民航、通信、林业等建设工程质量管理，其他法规另有规定的，从其规定。
另有规定转致核对
-/
def check_e9cdd2da3691_59 : Rule := ⟨"本条例涉及交通、水利、铁路、电力、民航、通信、林业等建设工程质量管理，", "其他法规", "另有规定", .alternative⟩
theorem rule_e9cdd2da3691_59 (e : Evidence) :
    review check_e9cdd2da3691_59 e = .refer ↔ directs check_e9cdd2da3691_59 e :=
  refer_iff check_e9cdd2da3691_59 e
example : tests check_e9cdd2da3691_59 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_acc8978a5a84_60 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_acc8978a5a84_60 (e : Evidence) :
    review check_acc8978a5a84_60 e = .refer ↔ directs check_acc8978a5a84_60 e :=
  refer_iff check_acc8978a5a84_60 e
example : tests check_acc8978a5a84_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第四十四条（节选）　国家法律、法规对自然保护区、风景名胜区以及文化文物保护已有规定的，从其规定。
已有规定转致核对
-/
def check_0bc4ca759e9e_44 : Rule := ⟨"", "国家法律、法规对自然保护区、风景名胜区以及文化文物保护", "已有规定", .existing⟩
theorem rule_0bc4ca759e9e_44 (e : Evidence) :
    review check_0bc4ca759e9e_44 e = .refer ↔ directs check_0bc4ca759e9e_44 e :=
  refer_iff check_0bc4ca759e9e_44 e
example : tests check_0bc4ca759e9e_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二条（节选）　城乡供水、水土保持、水文、水电、航道等工程的管理、保护，法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9d12f80c5e90_2 : Rule := ⟨"城乡供水、水土保持、水文、水电、航道等工程的管理、保护，", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_9d12f80c5e90_2 (e : Evidence) :
    review check_9d12f80c5e90_2 e = .refer ↔ directs check_9d12f80c5e90_2 e :=
  refer_iff check_9d12f80c5e90_2 e
example : tests check_9d12f80c5e90_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三十六条（节选）　法律、行政法规对监管职责另有规定的，从其规定。
另有规定转致核对
-/
def check_b68f96ee18c7_36 : Rule := ⟨"", "法律、行政法规对监管职责", "另有规定", .alternative⟩
theorem rule_b68f96ee18c7_36 (e : Evidence) :
    review check_b68f96ee18c7_36 e = .refer ↔ directs check_b68f96ee18c7_36 e :=
  refer_iff check_b68f96ee18c7_36 e
example : tests check_b68f96ee18c7_36 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第七条（节选）　渔港总体规划的审批，国家另有规定的，从其规定。
另有规定转致核对
-/
def check_e15f6fdb746a_7 : Rule := ⟨"渔港总体规划的审批，", "国家", "另有规定", .alternative⟩
theorem rule_e15f6fdb746a_7 (e : Evidence) :
    review check_e15f6fdb746a_7 e = .refer ↔ directs check_e15f6fdb746a_7 e :=
  refer_iff check_e15f6fdb746a_7 e
example : tests check_e15f6fdb746a_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十六条（节选）　违反本条例的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_1289ae3a3fe4_56 : Rule := ⟨"违反本条例的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_1289ae3a3fe4_56 (e : Evidence) :
    review check_1289ae3a3fe4_56 e = .refer ↔ directs check_1289ae3a3fe4_56 e :=
  refer_iff check_1289ae3a3fe4_56 e
example : tests check_1289ae3a3fe4_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十八条（节选）　法律、法规对采矿权的取得和矿产资源的开采另有规定的，从其规定。
另有规定转致核对
-/
def check_db10386e0afb_18 : Rule := ⟨"", "法律、法规对采矿权的取得和矿产资源的开采", "另有规定", .alternative⟩
theorem rule_db10386e0afb_18 (e : Evidence) :
    review check_db10386e0afb_18 e = .refer ↔ directs check_db10386e0afb_18 e :=
  refer_iff check_db10386e0afb_18 e
example : tests check_db10386e0afb_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第九条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_f3d71c1a3787_9 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_f3d71c1a3787_9 (e : Evidence) :
    review check_f3d71c1a3787_9 e = .refer ↔ directs check_f3d71c1a3787_9 e :=
  refer_iff check_f3d71c1a3787_9 e
example : tests check_f3d71c1a3787_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二条（节选）　法律、行政法规、本省省级地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_10af3cef6da8_2 : Rule := ⟨"", "法律、行政法规、本省省级地方性法规", "另有规定", .alternative⟩
theorem rule_10af3cef6da8_2 (e : Evidence) :
    review check_10af3cef6da8_2 e = .refer ↔ directs check_10af3cef6da8_2 e :=
  refer_iff check_10af3cef6da8_2 e
example : tests check_10af3cef6da8_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_5a4237eca946_65 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_5a4237eca946_65 (e : Evidence) :
    review check_5a4237eca946_65 e = .refer ↔ directs check_5a4237eca946_65 e :=
  refer_iff check_5a4237eca946_65 e
example : tests check_5a4237eca946_65 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
