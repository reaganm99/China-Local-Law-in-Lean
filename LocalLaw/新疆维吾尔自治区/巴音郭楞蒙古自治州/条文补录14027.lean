import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第六条（节选）　自治州、有关县（市）人民政府人力资源和社会保障部门负责对从事巴音布鲁克羊繁育、产品加工等相关劳动者开展职业技能培训，健全技能人才激励机制。
指定主体实际经办的核对
-/
def check_07393a494025_6 : Rule :=
  ⟨"自治州、有关县（市）人民政府人力资源和社会保障部门", "自治州、有关县（市）人民政府人力资源和社会保障部门", "负责对从事巴音布鲁克羊繁育、产品加工等相关劳动者开展职业技能培训，健全技能人才激励机制", .routine⟩
theorem rule_07393a494025_6 (e : Evidence) :
    completed check_07393a494025_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_07393a494025_6.scope = .yes ∧
    e.identity check_07393a494025_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07393a494025_6.office check_07393a494025_6.task = .yes ∧
    e.recorded check_07393a494025_6.office check_07393a494025_6.task = .yes ∧ routeCheck check_07393a494025_6.route e = .yes :=
  completed_iff check_07393a494025_6 e
example : tests check_07393a494025_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十六条（节选）　鼓励和支持巴音布鲁克种羊生产经营者开展良种扩繁，健全完善良种繁育体系，推广应用人工授精、胚胎移植等现代繁育技术，不断提高良种供应保障能力。
指定主体实际经办的核对
-/
def check_07393a494025_16 : Rule :=
  ⟨"鼓励和支持巴音布鲁克种羊生产经营者", "鼓励和支持巴音布鲁克种羊生产经营者", "开展良种扩繁，健全完善良种繁育体系，推广应用人工授精、胚胎移植等现代繁育技术，不断提高良种供应保障能力", .routine⟩
theorem rule_07393a494025_16 (e : Evidence) :
    completed check_07393a494025_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_07393a494025_16.scope = .yes ∧
    e.identity check_07393a494025_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07393a494025_16.office check_07393a494025_16.task = .yes ∧
    e.recorded check_07393a494025_16.office check_07393a494025_16.task = .yes ∧ routeCheck check_07393a494025_16.route e = .yes :=
  completed_iff check_07393a494025_16 e
example : tests check_07393a494025_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十一条（节选）　自治州、和静县人民政府组织开展巴音布鲁克羊地理标志产品、地理标志商标申报。
指定主体实际经办的核对
-/
def check_07393a494025_21 : Rule :=
  ⟨"自治州、和静县人民政府", "自治州、和静县人民政府", "组织开展巴音布鲁克羊地理标志产品、地理标志商标申报", .routine⟩
theorem rule_07393a494025_21 (e : Evidence) :
    completed check_07393a494025_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_07393a494025_21.scope = .yes ∧
    e.identity check_07393a494025_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07393a494025_21.office check_07393a494025_21.task = .yes ∧
    e.recorded check_07393a494025_21.office check_07393a494025_21.task = .yes ∧ routeCheck check_07393a494025_21.route e = .yes :=
  completed_iff check_07393a494025_21 e
example : tests check_07393a494025_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十六条（节选）　鼓励和支持库尔勒香梨生产经营主体和高等院校、科研机构共同建立研究机构、专家工作站等科研平台，开展技术合作，促进库尔勒香梨产业关键技术、设备、产品的研发。
指定主体共同办理的核对
-/
def check_4649d597b744_36 : Rule :=
  ⟨"鼓励和支持库尔勒香梨生产经营主体和高等院校、科研机构", "鼓励和支持库尔勒香梨生产经营主体和高等院校、科研机构", "共同建立研究机构、专家工作站等科研平台，开展技术合作，促进库尔勒香梨产业关键技术、设备、产品的研发", .coordination⟩
theorem rule_4649d597b744_36 (e : Evidence) :
    completed check_4649d597b744_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_4649d597b744_36.scope = .yes ∧
    e.identity check_4649d597b744_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4649d597b744_36.office check_4649d597b744_36.task = .yes ∧
    e.recorded check_4649d597b744_36.office check_4649d597b744_36.task = .yes ∧ routeCheck check_4649d597b744_36.route e = .yes :=
  completed_iff check_4649d597b744_36 e
example : tests check_4649d597b744_36 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第五条（节选）　自治州、县（市）文化和旅游主管部门负责本行政区域内文化旅游工作的行业指导、宣传推介、招商引资、外联合作、文化旅游资源的保护和开发利用、公共服务和监督管理等工作。
指定主体实际经办的核对
-/
def check_8d5572ddccb9_5 : Rule :=
  ⟨"自治州、县（市）文化和旅游主管部门", "自治州、县（市）文化和旅游主管部门", "负责本行政区域内文化旅游工作的行业指导、宣传推介、招商引资、外联合作、文化旅游资源的保护和开发利用、公共服务和监督管理等工作", .routine⟩
theorem rule_8d5572ddccb9_5 (e : Evidence) :
    completed check_8d5572ddccb9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d5572ddccb9_5.scope = .yes ∧
    e.identity check_8d5572ddccb9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d5572ddccb9_5.office check_8d5572ddccb9_5.task = .yes ∧
    e.recorded check_8d5572ddccb9_5.office check_8d5572ddccb9_5.task = .yes ∧ routeCheck check_8d5572ddccb9_5.route e = .yes :=
  completed_iff check_8d5572ddccb9_5 e
example : tests check_8d5572ddccb9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十四条（节选）　居民住宅管道燃气用户燃气燃烧器具前的燃气设施、连接管的维护和更新，由燃气经营者按照国家标准实施，费用纳入经营成本。
指定主体实际经办的核对
-/
def check_c0fb7ef6d5ce_24 : Rule :=
  ⟨"居民住宅管道燃气用户燃气燃烧器具前的燃气设施、连接管的维护和更新，由", "燃气经营者", "按照国家标准实施，费用纳入经营成本", .routine⟩
theorem rule_c0fb7ef6d5ce_24 (e : Evidence) :
    completed check_c0fb7ef6d5ce_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_c0fb7ef6d5ce_24.scope = .yes ∧
    e.identity check_c0fb7ef6d5ce_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c0fb7ef6d5ce_24.office check_c0fb7ef6d5ce_24.task = .yes ∧
    e.recorded check_c0fb7ef6d5ce_24.office check_c0fb7ef6d5ce_24.task = .yes ∧ routeCheck check_c0fb7ef6d5ce_24.route e = .yes :=
  completed_iff check_c0fb7ef6d5ce_24 e
example : tests check_c0fb7ef6d5ce_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第六条（节选）　街道办事处或者乡镇人民政府建立物业管理联席会议制度。
指定主体实际经办的核对
-/
def check_7544b42e8e33_6 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", "街道办事处或者乡镇人民政府", "建立物业管理联席会议制度", .routine⟩
theorem rule_7544b42e8e33_6 (e : Evidence) :
    completed check_7544b42e8e33_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7544b42e8e33_6.scope = .yes ∧
    e.identity check_7544b42e8e33_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7544b42e8e33_6.office check_7544b42e8e33_6.task = .yes ∧
    e.recorded check_7544b42e8e33_6.office check_7544b42e8e33_6.task = .yes ∧ routeCheck check_7544b42e8e33_6.route e = .yes :=
  completed_iff check_7544b42e8e33_6 e
example : tests check_7544b42e8e33_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第九条（节选）　业主在物业管理活动中，享有法律法规规定的权利，履行业主义务。
指定主体实际经办的核对
-/
def check_7544b42e8e33_9 : Rule :=
  ⟨"业主", "业主", "在物业管理活动中，享有法律法规规定的权利，履行业主义务", .routine⟩
theorem rule_7544b42e8e33_9 (e : Evidence) :
    completed check_7544b42e8e33_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_7544b42e8e33_9.scope = .yes ∧
    e.identity check_7544b42e8e33_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7544b42e8e33_9.office check_7544b42e8e33_9.task = .yes ∧
    e.recorded check_7544b42e8e33_9.office check_7544b42e8e33_9.task = .yes ∧ routeCheck check_7544b42e8e33_9.route e = .yes :=
  completed_iff check_7544b42e8e33_9 e
example : tests check_7544b42e8e33_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十四条（节选）　物业服务企业利用业主共用部位、共用设施设备进行经营的，须经有利害关系的业主同意，物业服务企业提请业主大会、业主委员会决定后，依法办理有关手续，经营所得收益及使用由业主大会、业主委员会决定。
指定主体作出决定的核对
-/
def check_7544b42e8e33_24 : Rule :=
  ⟨"物业服务企业利用业主共用部位、共用设施设备进行经营的，须经有利害关系的业主同意，物业服务企业提请业主大会、业主委员会决定后，依法办理有关手续，经营所得收益及使用由", "业主大会、业主委员会", "决定", .decision⟩
theorem rule_7544b42e8e33_24 (e : Evidence) :
    completed check_7544b42e8e33_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_7544b42e8e33_24.scope = .yes ∧
    e.identity check_7544b42e8e33_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7544b42e8e33_24.office check_7544b42e8e33_24.task = .yes ∧
    e.recorded check_7544b42e8e33_24.office check_7544b42e8e33_24.task = .yes ∧ routeCheck check_7544b42e8e33_24.route e = .yes :=
  completed_iff check_7544b42e8e33_24 e
example : tests check_7544b42e8e33_24 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十二条（节选）　鼓励和支持红枣生产经营者按照相关技术标准从事红枣贮藏、加工和综合开发利用。
指定主体实际经办的核对
-/
def check_81d2a4ff27d0_22 : Rule :=
  ⟨"鼓励和支持红枣生产经营者", "鼓励和支持红枣生产经营者", "按照相关技术标准从事红枣贮藏、加工和综合开发利用", .routine⟩
theorem rule_81d2a4ff27d0_22 (e : Evidence) :
    completed check_81d2a4ff27d0_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_81d2a4ff27d0_22.scope = .yes ∧
    e.identity check_81d2a4ff27d0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81d2a4ff27d0_22.office check_81d2a4ff27d0_22.task = .yes ∧
    e.recorded check_81d2a4ff27d0_22.office check_81d2a4ff27d0_22.task = .yes ∧ routeCheck check_81d2a4ff27d0_22.route e = .yes :=
  completed_iff check_81d2a4ff27d0_22 e
example : tests check_81d2a4ff27d0_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十一条（节选）　鼓励和支持红枣生产经营企业、行业协会制定高于红枣质量安全国家标准或者地方标准的企业标准、团体标准。
指定主体实际经办的核对
-/
def check_81d2a4ff27d0_31 : Rule :=
  ⟨"鼓励和支持红枣生产经营企业、行业协会", "鼓励和支持红枣生产经营企业、行业协会", "制定高于红枣质量安全国家标准或者地方标准的企业标准、团体标准", .routine⟩
theorem rule_81d2a4ff27d0_31 (e : Evidence) :
    completed check_81d2a4ff27d0_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_81d2a4ff27d0_31.scope = .yes ∧
    e.identity check_81d2a4ff27d0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81d2a4ff27d0_31.office check_81d2a4ff27d0_31.task = .yes ∧
    e.recorded check_81d2a4ff27d0_31.office check_81d2a4ff27d0_31.task = .yes ∧ routeCheck check_81d2a4ff27d0_31.route e = .yes :=
  completed_iff check_81d2a4ff27d0_31 e
example : tests check_81d2a4ff27d0_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十九条（节选）　在城区公共场所发现的死亡犬只，由所在地街道办事处、城区乡（镇）人民政府依法组织收集、无害化处理。
指定主体实际经办的核对
-/
def check_abde26052107_29 : Rule :=
  ⟨"在城区公共场所发现的死亡犬只，由", "所在地街道办事处、城区乡（镇）人民政府", "依法组织收集、无害化处理", .routine⟩
theorem rule_abde26052107_29 (e : Evidence) :
    completed check_abde26052107_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_abde26052107_29.scope = .yes ∧
    e.identity check_abde26052107_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abde26052107_29.office check_abde26052107_29.task = .yes ∧
    e.recorded check_abde26052107_29.office check_abde26052107_29.task = .yes ∧ routeCheck check_abde26052107_29.route e = .yes :=
  completed_iff check_abde26052107_29 e
example : tests check_abde26052107_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十一条（节选）　犬只收容场所的具体管理办法，由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_abde26052107_31 : Rule :=
  ⟨"犬只收容场所的具体管理办法，由", "市人民政府", "另行制定", .routine⟩
theorem rule_abde26052107_31 (e : Evidence) :
    completed check_abde26052107_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_abde26052107_31.scope = .yes ∧
    e.identity check_abde26052107_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abde26052107_31.office check_abde26052107_31.task = .yes ∧
    e.recorded check_abde26052107_31.office check_abde26052107_31.task = .yes ∧ routeCheck check_abde26052107_31.route e = .yes :=
  completed_iff check_abde26052107_31 e
example : tests check_abde26052107_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第六条（节选）　流域内各河长分级分段组织领导本行政区域内流域水生态环境保护工作，逐级落实本行政区域内生态保护和修复责任。
指定主体实际经办的核对
-/
def check_573fad5025a7_6 : Rule :=
  ⟨"流域内各河长分级分段组织", "流域内各河长分级分段组织", "领导本行政区域内流域水生态环境保护工作，逐级落实本行政区域内生态保护和修复责任", .routine⟩
theorem rule_573fad5025a7_6 (e : Evidence) :
    completed check_573fad5025a7_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_573fad5025a7_6.scope = .yes ∧
    e.identity check_573fad5025a7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_573fad5025a7_6.office check_573fad5025a7_6.task = .yes ∧
    e.recorded check_573fad5025a7_6.office check_573fad5025a7_6.task = .yes ∧ routeCheck check_573fad5025a7_6.route e = .yes :=
  completed_iff check_573fad5025a7_6 e
example : tests check_573fad5025a7_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
