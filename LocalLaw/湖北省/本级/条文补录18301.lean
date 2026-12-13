import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十六条（节选）　交通建设过程中发生工程质量事故，项目法人应在24小时内向有管理权限的交通主管部门和质量监督机构报告。
单字义务词与办理场合与履行记录
-/
def check_23f9fa0dddb8_16 : Rule :=
  ⟨"交通建设过程中发生工程质量事故，项目法人", .event, "应在24小时内向有管理权限的交通主管部门和质量监督机构报告"⟩
theorem rule_23f9fa0dddb8_16 (e : Evidence) :
    review check_23f9fa0dddb8_16 e = .supports ↔ e.scope check_23f9fa0dddb8_16.lead = .yes ∧
      e.subject check_23f9fa0dddb8_16.lead = .yes ∧ frameMatches check_23f9fa0dddb8_16 e = .yes ∧ e.excepted = .no ∧
      found check_23f9fa0dddb8_16 e true = true ∧ found check_23f9fa0dddb8_16 e false = false :=
  support_iff check_23f9fa0dddb8_16 e
example : tests check_23f9fa0dddb8_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第八条（节选）　分洪区内的重要建设项目应安排在安全区内。
单字义务词与主语或事项与履行记录
-/
def check_65e679f0a48d_8 : Rule :=
  ⟨"分洪区内的重要建设项目", .subject, "应安排在安全区内"⟩
theorem rule_65e679f0a48d_8 (e : Evidence) :
    review check_65e679f0a48d_8 e = .supports ↔ e.scope check_65e679f0a48d_8.lead = .yes ∧
      e.subject check_65e679f0a48d_8.lead = .yes ∧ frameMatches check_65e679f0a48d_8 e = .yes ∧ e.excepted = .no ∧
      found check_65e679f0a48d_8 e true = true ∧ found check_65e679f0a48d_8 e false = false :=
  support_iff check_65e679f0a48d_8 e
example : tests check_65e679f0a48d_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十三条（节选）　分洪区管理部门应加强对安全设施的管理和维护，保证分洪时安全正常运用。
单字义务词与主语或事项与履行记录
-/
def check_65e679f0a48d_13 : Rule :=
  ⟨"分洪区管理部门", .subject, "应加强对安全设施的管理和维护，保证分洪时安全正常运用"⟩
theorem rule_65e679f0a48d_13 (e : Evidence) :
    review check_65e679f0a48d_13 e = .supports ↔ e.scope check_65e679f0a48d_13.lead = .yes ∧
      e.subject check_65e679f0a48d_13.lead = .yes ∧ frameMatches check_65e679f0a48d_13 e = .yes ∧ e.excepted = .no ∧
      found check_65e679f0a48d_13 e true = true ∧ found check_65e679f0a48d_13 e false = false :=
  support_iff check_65e679f0a48d_13 e
example : tests check_65e679f0a48d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二条（节选）　本省行政区域内各类土地的保护、整治、开发、利用和管理，均应遵守本实施办法。
单字义务词与主语或事项与履行记录
-/
def check_4631bcea6ac5_2 : Rule :=
  ⟨"本省行政区域内各类土地的保护、整治、开发、利用和管理，均", .subject, "应遵守本实施办法"⟩
theorem rule_4631bcea6ac5_2 (e : Evidence) :
    review check_4631bcea6ac5_2 e = .supports ↔ e.scope check_4631bcea6ac5_2.lead = .yes ∧
      e.subject check_4631bcea6ac5_2.lead = .yes ∧ frameMatches check_4631bcea6ac5_2 e = .yes ∧ e.excepted = .no ∧
      found check_4631bcea6ac5_2 e true = true ∧ found check_4631bcea6ac5_2 e false = false :=
  support_iff check_4631bcea6ac5_2 e
example : tests check_4631bcea6ac5_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第五条（节选）　地质勘查单位应于每年年底前，将本单位地质矿产勘查项目年度计划执行情况及有关统计资料报送项目所在地的地质矿产管理部门和省地质矿产管理部门。
单字义务词与主语或事项与履行记录
-/
def check_f9b96ddbc9d3_5 : Rule :=
  ⟨"地质勘查单位", .subject, "应于每年年底前，将本单位地质矿产勘查项目年度计划执行情况及有关统计资料报送项目所在地的地质矿产管理部门和省地质矿产管理部门"⟩
theorem rule_f9b96ddbc9d3_5 (e : Evidence) :
    review check_f9b96ddbc9d3_5 e = .supports ↔ e.scope check_f9b96ddbc9d3_5.lead = .yes ∧
      e.subject check_f9b96ddbc9d3_5.lead = .yes ∧ frameMatches check_f9b96ddbc9d3_5 e = .yes ∧ e.excepted = .no ∧
      found check_f9b96ddbc9d3_5 e true = true ∧ found check_f9b96ddbc9d3_5 e false = false :=
  support_iff check_f9b96ddbc9d3_5 e
example : tests check_f9b96ddbc9d3_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第十二条（节选）　探矿权人改变批准的勘查区块范围、工作对象，经批准转让探矿权及探矿权人改变名称或者地址的，须在矿产资源勘查许可证有效期内向登记管理机关申请办理变更登记手续。
单字义务词与前件与履行记录
-/
def check_f9b96ddbc9d3_12 : Rule :=
  ⟨"探矿权人改变批准的勘查区块范围、工作对象，经批准转让探矿权及探矿权人改变名称或者地址的，", .condition, "须在矿产资源勘查许可证有效期内向登记管理机关申请办理变更登记手续"⟩
theorem rule_f9b96ddbc9d3_12 (e : Evidence) :
    review check_f9b96ddbc9d3_12 e = .supports ↔ e.scope check_f9b96ddbc9d3_12.lead = .yes ∧
      e.subject check_f9b96ddbc9d3_12.lead = .yes ∧ frameMatches check_f9b96ddbc9d3_12 e = .yes ∧ e.excepted = .no ∧
      found check_f9b96ddbc9d3_12 e true = true ∧ found check_f9b96ddbc9d3_12 e false = false :=
  support_iff check_f9b96ddbc9d3_12 e
example : tests check_f9b96ddbc9d3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十四条（节选）　生育过有严重缺陷儿的妇女再次妊娠前，夫妻双方应到县以上妇幼保健机构或省卫生健康主管部门指定的医疗机构进行医学检查。
单字义务词与办理场合与履行记录
-/
def check_55aa4e3a1c75_14 : Rule :=
  ⟨"生育过有严重缺陷儿的妇女再次妊娠前，夫妻双方", .event, "应到县以上妇幼保健机构或省卫生健康主管部门指定的医疗机构进行医学检查"⟩
theorem rule_55aa4e3a1c75_14 (e : Evidence) :
    review check_55aa4e3a1c75_14 e = .supports ↔ e.scope check_55aa4e3a1c75_14.lead = .yes ∧
      e.subject check_55aa4e3a1c75_14.lead = .yes ∧ frameMatches check_55aa4e3a1c75_14 e = .yes ∧ e.excepted = .no ∧
      found check_55aa4e3a1c75_14 e true = true ∧ found check_55aa4e3a1c75_14 e false = false :=
  support_iff check_55aa4e3a1c75_14 e
example : tests check_55aa4e3a1c75_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十三条（节选）　贯彻执行管生产同时管安全的原则，在组织生产和考核经济效益的过程中，应将安全工作列入考核内容，督促企业加强安全生产工作，消除隐患，防止事故发生。
单字义务词与办理场合与履行记录
-/
def check_1b9e4bea41df_23 : Rule :=
  ⟨"贯彻执行管生产同时管安全的原则，在组织生产和考核经济效益的过程中，", .event, "应将安全工作列入考核内容，督促企业加强安全生产工作，消除隐患，防止事故发生"⟩
theorem rule_1b9e4bea41df_23 (e : Evidence) :
    review check_1b9e4bea41df_23 e = .supports ↔ e.scope check_1b9e4bea41df_23.lead = .yes ∧
      e.subject check_1b9e4bea41df_23.lead = .yes ∧ frameMatches check_1b9e4bea41df_23 e = .yes ∧ e.excepted = .no ∧
      found check_1b9e4bea41df_23 e true = true ∧ found check_1b9e4bea41df_23 e false = false :=
  support_iff check_1b9e4bea41df_23 e
example : tests check_1b9e4bea41df_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十九条（节选）　农村、城镇居民使用林地建住宅，应分别经乡镇林业管理机构、县级林业主管部门审核，并依法办理审批手续。
单字义务词与主语或事项与履行记录
-/
def check_c5379a1fe1a7_19 : Rule :=
  ⟨"农村、城镇居民使用林地建住宅，", .subject, "应分别经乡镇林业管理机构、县级林业主管部门审核，并依法办理审批手续"⟩
theorem rule_c5379a1fe1a7_19 (e : Evidence) :
    review check_c5379a1fe1a7_19 e = .supports ↔ e.scope check_c5379a1fe1a7_19.lead = .yes ∧
      e.subject check_c5379a1fe1a7_19.lead = .yes ∧ frameMatches check_c5379a1fe1a7_19 e = .yes ∧ e.excepted = .no ∧
      found check_c5379a1fe1a7_19 e true = true ∧ found check_c5379a1fe1a7_19 e false = false :=
  support_iff check_c5379a1fe1a7_19 e
example : tests check_c5379a1fe1a7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第三条（节选）　在本省行政区域内的国家机关、社会团体、企事业单位及其他组织（以下简称单位）和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_9b9720f8ac2b_3 : Rule :=
  ⟨"在本省行政区域内的国家机关、社会团体、企事业单位及其他组织（以下简称单位）和个人，均", .subject, "应遵守本条例"⟩
theorem rule_9b9720f8ac2b_3 (e : Evidence) :
    review check_9b9720f8ac2b_3 e = .supports ↔ e.scope check_9b9720f8ac2b_3.lead = .yes ∧
      e.subject check_9b9720f8ac2b_3.lead = .yes ∧ frameMatches check_9b9720f8ac2b_3 e = .yes ∧ e.excepted = .no ∧
      found check_9b9720f8ac2b_3 e true = true ∧ found check_9b9720f8ac2b_3 e false = false :=
  support_iff check_9b9720f8ac2b_3 e
example : tests check_9b9720f8ac2b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
