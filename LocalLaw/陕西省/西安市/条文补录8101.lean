import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十条（节选）　市、区县人民政府应当为各类中等职业教育机构创造使用国家和国际信贷的条件。
为字限定与同案行为核对
-/
def check_ab9b3469abc2_20 : Rule :=
  ⟨"市、区县人民政府", false, .forParty, "各类中等职业教育机构", "创造", "使用国家和国际信贷的条件"⟩
theorem rule_ab9b3469abc2_20 (e : Evidence) :
    review check_ab9b3469abc2_20 e = .matched ↔ confirmed check_ab9b3469abc2_20 e :=
  matched_iff check_ab9b3469abc2_20 e
example : tests check_ab9b3469abc2_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十条（节选）　市、区县人民政府应当在城市供水水源保护区范围内设置醒目标志，
在字限定与同案行为核对
-/
def check_ae05c865e4a8_10 : Rule :=
  ⟨"市、区县人民政府", false, .setting, "城市供水水源保护区范围内", "设置", "醒目标志"⟩
theorem rule_ae05c865e4a8_10 (e : Evidence) :
    review check_ae05c865e4a8_10 e = .matched ↔ confirmed check_ae05c865e4a8_10 e :=
  matched_iff check_ae05c865e4a8_10 e
example : tests check_ae05c865e4a8_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十五条（节选）　建设工程施工可能影响城市污水处理和再生水利用设施安全的，建设单位或者施工单位应当在施工前提出保护方案，
在字限定与同案行为核对
-/
def check_c71cad8116bb_35 : Rule :=
  ⟨"建设工程施工可能影响城市污水处理和再生水利用设施安全的，建设单位或者施工单位", false, .setting, "施工前", "提出", "保护方案"⟩
theorem rule_c71cad8116bb_35 (e : Evidence) :
    review check_c71cad8116bb_35 e = .matched ↔ confirmed check_c71cad8116bb_35 e :=
  matched_iff check_c71cad8116bb_35 e
example : tests check_c71cad8116bb_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十条（节选）　国（境）内外各类专家、技术人员和管理人员到开发区工作，开发区管理委员会和政府有关部门应当为其工作、生活、住房和子女入学提供便利，
为字限定与同案行为核对
-/
def check_55d766e71e23_20 : Rule :=
  ⟨"国（境）内外各类专家、技术人员和管理人员到开发区工作，开发区管理委员会和政府有关部门", false, .forParty, "其工作、生活、住房和子女入学", "提供", "便利"⟩
theorem rule_55d766e71e23_20 (e : Evidence) :
    review check_55d766e71e23_20 e = .matched ↔ confirmed check_55d766e71e23_20 e :=
  matched_iff check_55d766e71e23_20 e
example : tests check_55d766e71e23_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十九条（节选）　利用政府投资、融资建设的道路、桥梁、隧道、广场和公交场站、候车亭等设施及场地进行商业户外广告设置，应当通过招标、拍卖方式取得户外广告设置权。
通过字限定与同案行为核对
-/
def check_99a294d7202d_19 : Rule :=
  ⟨"利用政府投资、融资建设的道路、桥梁、隧道、广场和公交场站、候车亭等设施及场地进行商业户外广告设置，", false, .channel, "招标、拍卖方式", "取得", "户外广告设置权"⟩
theorem rule_99a294d7202d_19 (e : Evidence) :
    review check_99a294d7202d_19 e = .matched ↔ confirmed check_99a294d7202d_19 e :=
  matched_iff check_99a294d7202d_19 e
example : tests check_99a294d7202d_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第六条（节选）　确需变更的，应当对修改的必要性进行论证，
对字限定与同案行为核对
-/
def check_fb8aa0af7602_6 : Rule :=
  ⟨"确需变更的，", false, .regarding, "修改的必要性", "进行", "论证"⟩
theorem rule_fb8aa0af7602_6 (e : Evidence) :
    review check_fb8aa0af7602_6 e = .matched ↔ confirmed check_fb8aa0af7602_6 e :=
  matched_iff check_fb8aa0af7602_6 e
example : tests check_fb8aa0af7602_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十七条（节选）　物业所在地物业管理行政主管部门应当对业主大会开立的住宅专项维修资金账户及资金使用进行监督。
对字限定与同案行为核对
-/
def check_299bd6a0a564_87 : Rule :=
  ⟨"物业所在地物业管理行政主管部门", false, .regarding, "业主大会开立的住宅专项维修资金账户及资金使用", "进行", "监督"⟩
theorem rule_299bd6a0a564_87 (e : Evidence) :
    review check_299bd6a0a564_87 e = .matched ↔ confirmed check_299bd6a0a564_87 e :=
  matched_iff check_299bd6a0a564_87 e
example : tests check_299bd6a0a564_87 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十二条（节选）　本市开展文明单位、文明校园、文明社区、文明村镇、文明家庭等精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，应当将生活垃圾分类实施情况纳入评选标准。
将字限定与同案行为核对
-/
def check_bd90f033091b_12 : Rule :=
  ⟨"本市开展文明单位、文明校园、文明社区、文明村镇、文明家庭等精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，", false, .object, "生活垃圾分类实施情况", "纳入", "评选标准"⟩
theorem rule_bd90f033091b_12 (e : Evidence) :
    review check_bd90f033091b_12 e = .matched ↔ confirmed check_bd90f033091b_12 e :=
  matched_iff check_bd90f033091b_12 e
example : tests check_bd90f033091b_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十八条（节选）　经营者承包蔬菜基地内的菜田，应当与发包方签订承包合同，
与字限定与同案行为核对
-/
def check_3b62a3db8c7f_18 : Rule :=
  ⟨"经营者承包蔬菜基地内的菜田，", false, .withParty, "发包方", "签订", "承包合同"⟩
theorem rule_3b62a3db8c7f_18 (e : Evidence) :
    review check_3b62a3db8c7f_18 e = .matched ↔ confirmed check_3b62a3db8c7f_18 e :=
  matched_iff check_3b62a3db8c7f_18 e
example : tests check_3b62a3db8c7f_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十六条（节选）　决定移交的，业主委员会应当与供热企业签订协议，
与字限定与同案行为核对
-/
def check_e4c0864c3966_26 : Rule :=
  ⟨"决定移交的，业主委员会", false, .withParty, "供热企业", "签订", "协议"⟩
theorem rule_e4c0864c3966_26 (e : Evidence) :
    review check_e4c0864c3966_26 e = .matched ↔ confirmed check_e4c0864c3966_26 e :=
  matched_iff check_e4c0864c3966_26 e
example : tests check_e4c0864c3966_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十一条（节选）　引水管渠管理单位应当对其管辖的引水管渠及其附属设施进行定期检查和日常巡查，
对字限定与同案行为核对
-/
def check_f1c3fa3435d7_11 : Rule :=
  ⟨"引水管渠管理单位", false, .regarding, "其管辖的引水管渠及其附属设施", "进行", "定期检查和日常巡查"⟩
theorem rule_f1c3fa3435d7_11 (e : Evidence) :
    review check_f1c3fa3435d7_11 e = .matched ↔ confirmed check_f1c3fa3435d7_11 e :=
  matched_iff check_f1c3fa3435d7_11 e
example : tests check_f1c3fa3435d7_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
