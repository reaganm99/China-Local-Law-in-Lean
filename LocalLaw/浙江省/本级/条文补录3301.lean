import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第三十二条（节选）　从业单位、从业人员违反本条例规定的行为，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a0174035763a_32 : Rule := ⟨"从业单位、从业人员违反本条例规定的行为，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_a0174035763a_32 (e : Evidence) :
    review check_a0174035763a_32 e = .refer ↔ directs check_a0174035763a_32 e :=
  refer_iff check_a0174035763a_32 e
example : tests check_a0174035763a_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十四条（节选）　公民、法人或者其他组织违反本条例规定的行为，《中华人民共和国人口与计划生育法》等法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d62b7261030a_34 : Rule := ⟨"公民、法人或者其他组织违反本条例规定的行为，", "《中华人民共和国人口与计划生育法》等法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_d62b7261030a_34 (e : Evidence) :
    review check_d62b7261030a_34 e = .refer ↔ directs check_d62b7261030a_34 e :=
  refer_iff check_d62b7261030a_34 e
example : tests check_d62b7261030a_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三条（节选）　常务委员会行使立法、监督、讨论决定重大事项、任免国家机关工作人员等职权的活动，法律和本省地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_47248d851c8c_3 : Rule := ⟨"常务委员会行使立法、监督、讨论决定重大事项、任免国家机关工作人员等职权的活动，", "法律和本省地方性法规", "另有规定", .alternative⟩
theorem rule_47248d851c8c_3 (e : Evidence) :
    review check_47248d851c8c_3 e = .refer ↔ directs check_47248d851c8c_3 e :=
  refer_iff check_47248d851c8c_3 e
example : tests check_47248d851c8c_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二条（节选）　国家对公共法律服务对象另有规定的，从其规定。
另有规定转致核对
-/
def check_27f7e175cdb4_2 : Rule := ⟨"", "国家对公共法律服务对象", "另有规定", .alternative⟩
theorem rule_27f7e175cdb4_2 (e : Evidence) :
    review check_27f7e175cdb4_2 e = .refer ↔ directs check_27f7e175cdb4_2 e :=
  refer_iff check_27f7e175cdb4_2 e
example : tests check_27f7e175cdb4_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五十七条（节选）　法律、行政法规和国家对缴费基数、费率、缴费年限等另有规定的，从其规定。
另有规定转致核对
-/
def check_52971fd3a364_57 : Rule := ⟨"", "法律、行政法规和国家对缴费基数、费率、缴费年限等", "另有规定", .alternative⟩
theorem rule_52971fd3a364_57 (e : Evidence) :
    review check_52971fd3a364_57 e = .refer ↔ directs check_52971fd3a364_57 e :=
  refer_iff check_52971fd3a364_57 e
example : tests check_52971fd3a364_57 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十一条（节选）　法律、法规对专项规划、区域规划的批准另有规定的，从其规定。
另有规定转致核对
-/
def check_df5b44209454_21 : Rule := ⟨"", "法律、法规对专项规划、区域规划的批准", "另有规定", .alternative⟩
theorem rule_df5b44209454_21 (e : Evidence) :
    review check_df5b44209454_21 e = .refer ↔ directs check_df5b44209454_21 e :=
  refer_iff check_df5b44209454_21 e
example : tests check_df5b44209454_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第八条（节选）　法律、法规对人防工程的建设用地使用权另有规定的，从其规定。
另有规定转致核对
-/
def check_e17812b3f9ad_8 : Rule := ⟨"", "法律、法规对人防工程的建设用地使用权", "另有规定", .alternative⟩
theorem rule_e17812b3f9ad_8 (e : Evidence) :
    review check_e17812b3f9ad_8 e = .refer ↔ directs check_e17812b3f9ad_8 e :=
  refer_iff check_e17812b3f9ad_8 e
example : tests check_e17812b3f9ad_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十五条（节选）　法律、行政法规、省的地方性法规和国家有关规定对国土空间总体规划、详细规划和相关专项规划的编制、批准和修改等另有规定的，从其规定。
另有规定转致核对
-/
def check_e17812b3f9ad_15 : Rule := ⟨"", "法律、行政法规、省的地方性法规和国家有关规定对国土空间总体规划、详细规划和相关专项规划的编制、批准和修改等", "另有规定", .alternative⟩
theorem rule_e17812b3f9ad_15 (e : Evidence) :
    review check_e17812b3f9ad_15 e = .refer ↔ directs check_e17812b3f9ad_15 e :=
  refer_iff check_e17812b3f9ad_15 e
example : tests check_e17812b3f9ad_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_2aa226d2ee0f_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_2aa226d2ee0f_2 (e : Evidence) :
    review check_2aa226d2ee0f_2 e = .refer ↔ directs check_2aa226d2ee0f_2 e :=
  refer_iff check_2aa226d2ee0f_2 e
example : tests check_2aa226d2ee0f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十五条（节选）　国家对金融机构风险防范与处置职责另有规定的，从其规定。
另有规定转致核对
-/
def check_2aa226d2ee0f_25 : Rule := ⟨"", "国家对金融机构风险防范与处置职责", "另有规定", .alternative⟩
theorem rule_2aa226d2ee0f_25 (e : Evidence) :
    review check_2aa226d2ee0f_25 e = .refer ↔ directs check_2aa226d2ee0f_25 e :=
  refer_iff check_2aa226d2ee0f_25 e
example : tests check_2aa226d2ee0f_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十七条（节选）　违反本办法规定的行为，《中华人民共和国农村土地承包法》及其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_368ae3638870_47 : Rule := ⟨"违反本办法规定的行为，", "《中华人民共和国农村土地承包法》及其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_368ae3638870_47 (e : Evidence) :
    review check_368ae3638870_47 e = .refer ↔ directs check_368ae3638870_47 e :=
  refer_iff check_368ae3638870_47 e
example : tests check_368ae3638870_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十四条（节选）　法律、法规、规章对委托执收政府非税收入有规定的，从其规定；
已有规定转致核对
-/
def check_bfbeabfd8dc9_14 : Rule := ⟨"", "法律、法规、规章对委托执收政府非税收入", "有规定", .existing⟩
theorem rule_bfbeabfd8dc9_14 (e : Evidence) :
    review check_bfbeabfd8dc9_14 e = .refer ↔ directs check_bfbeabfd8dc9_14 e :=
  refer_iff check_bfbeabfd8dc9_14 e
example : tests check_bfbeabfd8dc9_14 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十五条（节选）　违反本条例规定的行为，相关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_50e39c7537f2_55 : Rule := ⟨"违反本条例规定的行为，", "相关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_50e39c7537f2_55 (e : Evidence) :
    review check_50e39c7537f2_55 e = .refer ↔ directs check_50e39c7537f2_55 e :=
  refer_iff check_50e39c7537f2_55 e
example : tests check_50e39c7537f2_55 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_85e494e48f28_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_85e494e48f28_2 (e : Evidence) :
    review check_85e494e48f28_2 e = .refer ↔ directs check_85e494e48f28_2 e :=
  refer_iff check_85e494e48f28_2 e
example : tests check_85e494e48f28_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_93dc882ded32_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_93dc882ded32_2 (e : Evidence) :
    review check_93dc882ded32_2 e = .refer ↔ directs check_93dc882ded32_2 e :=
  refer_iff check_93dc882ded32_2 e
example : tests check_93dc882ded32_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第五十三条（节选）　海塘的管理和保护，《浙江省海塘建设管理条例》另有规定的，从其规定。
另有规定转致核对
-/
def check_5235ea733c1f_53 : Rule := ⟨"海塘的管理和保护，", "《浙江省海塘建设管理条例》", "另有规定", .alternative⟩
theorem rule_5235ea733c1f_53 (e : Evidence) :
    review check_5235ea733c1f_53 e = .refer ↔ directs check_5235ea733c1f_53 e :=
  refer_iff check_5235ea733c1f_53 e
example : tests check_5235ea733c1f_53 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十九条（节选）　耕作层土壤的分层剥离、保存和利用，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_db26658be02c_29 : Rule := ⟨"耕作层土壤的分层剥离、保存和利用，", "法律、法规", "已有规定", .existing⟩
theorem rule_db26658be02c_29 (e : Evidence) :
    review check_db26658be02c_29 e = .refer ↔ directs check_db26658be02c_29 e :=
  refer_iff check_db26658be02c_29 e
example : tests check_db26658be02c_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第五十一条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f995474ca4e9_51 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_f995474ca4e9_51 (e : Evidence) :
    review check_f995474ca4e9_51 e = .refer ↔ directs check_f995474ca4e9_51 e :=
  refer_iff check_f995474ca4e9_51 e
example : tests check_f995474ca4e9_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十五条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_9f30a973ea2c_15 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_9f30a973ea2c_15 (e : Evidence) :
    review check_9f30a973ea2c_15 e = .refer ↔ directs check_9f30a973ea2c_15 e :=
  refer_iff check_9f30a973ea2c_15 e
example : tests check_9f30a973ea2c_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二条（节选）　法律、法规对消防工作及其监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_3c86310b273e_2 : Rule := ⟨"", "法律、法规对消防工作及其监督管理", "另有规定", .alternative⟩
theorem rule_3c86310b273e_2 (e : Evidence) :
    review check_3c86310b273e_2 e = .refer ↔ directs check_3c86310b273e_2 e :=
  refer_iff check_3c86310b273e_2 e
example : tests check_3c86310b273e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十五条（节选）　违反本条例规定的行为，有关法律、法规、规章已有法律责任规定的，从其规定。
责任转致核对
-/
def check_798d0aa54709_45 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规、规章", "已有法律责任规定", .liability⟩
theorem rule_798d0aa54709_45 (e : Evidence) :
    review check_798d0aa54709_45 e = .refer ↔ directs check_798d0aa54709_45 e :=
  refer_iff check_798d0aa54709_45 e
example : tests check_798d0aa54709_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8356279fe0f8_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_8356279fe0f8_42 (e : Evidence) :
    review check_8356279fe0f8_42 e = .refer ↔ directs check_8356279fe0f8_42 e :=
  refer_iff check_8356279fe0f8_42 e
example : tests check_8356279fe0f8_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二条（节选）　有关法律、行政法规、省的地方性法规对红色资源中文物、档案、英雄烈士纪念设施、历史建筑等的保护管理已有规定的，从其规定。
已有规定转致核对
-/
def check_a0a93f3d2fce_2 : Rule := ⟨"", "有关法律、行政法规、省的地方性法规对红色资源中文物、档案、英雄烈士纪念设施、历史建筑等的保护管理", "已有规定", .existing⟩
theorem rule_a0a93f3d2fce_2 (e : Evidence) :
    review check_a0a93f3d2fce_2 e = .refer ↔ directs check_a0a93f3d2fce_2 e :=
  refer_iff check_a0a93f3d2fce_2 e
example : tests check_a0a93f3d2fce_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二条（节选）　本条第一款规定的参加职工基本养老保险的对象，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_e81b1a594a42_2 : Rule := ⟨"本条第一款规定的参加职工基本养老保险的对象，", "法律、法规", "另有规定", .alternative⟩
theorem rule_e81b1a594a42_2 (e : Evidence) :
    review check_e81b1a594a42_2 e = .refer ↔ directs check_e81b1a594a42_2 e :=
  refer_iff check_e81b1a594a42_2 e
example : tests check_e81b1a594a42_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_d5b278273081_40 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_d5b278273081_40 (e : Evidence) :
    review check_d5b278273081_40 e = .refer ↔ directs check_d5b278273081_40 e :=
  refer_iff check_d5b278273081_40 e
example : tests check_d5b278273081_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十九条（节选）　违反本条例规定的行为，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_438db5583ffe_39 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_438db5583ffe_39 (e : Evidence) :
    review check_438db5583ffe_39 e = .refer ↔ directs check_438db5583ffe_39 e :=
  refer_iff check_438db5583ffe_39 e
example : tests check_438db5583ffe_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第十三条（节选）　国家对利率限制有规定的，从其规定。
已有规定转致核对
-/
def check_4dca232a2ed6_13 : Rule := ⟨"", "国家对利率限制", "有规定", .existing⟩
theorem rule_4dca232a2ed6_13 (e : Evidence) :
    review check_4dca232a2ed6_13 e = .refer ↔ directs check_4dca232a2ed6_13 e :=
  refer_iff check_4dca232a2ed6_13 e
example : tests check_4dca232a2ed6_13 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
