import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三条（节选）　本条例所称规范性文件，是指有关国家机关依照法定权限和程序制定，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_df5c3177541b_3 : Rule :=
  ⟨"规范性文件", "有关国家机关依照法定权限和程序制定，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、在一定时期内可以反复适用", "文件", []⟩
theorem rule_df5c3177541b_3 (e : Evidence) :
    review check_df5c3177541b_3 e = .matched ↔ fits check_df5c3177541b_3 e :=
  matched_iff check_df5c3177541b_3 e
example : tests check_df5c3177541b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第三条（节选）　本条例所称志愿服务是指自愿、无偿服务社会和他人的公益性活动。
定义的属类与限定语核对
-/
def check_6f1dcee04ca7_3 : Rule :=
  ⟨"志愿服务", "自愿、无偿服务社会和他人", "公益性活动", []⟩
theorem rule_6f1dcee04ca7_3 (e : Evidence) :
    review check_6f1dcee04ca7_3 e = .matched ↔ fits check_6f1dcee04ca7_3 e :=
  matched_iff check_6f1dcee04ca7_3 e
example : tests check_6f1dcee04ca7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_d75aef215379_2 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_d75aef215379_2 (e : Evidence) :
    review check_d75aef215379_2 e = .matched ↔ fits check_d75aef215379_2 e :=
  matched_iff check_d75aef215379_2 e
example : tests check_d75aef215379_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二条（节选）　本条例所称无障碍环境建设管理，是指为便于残疾人、老年人等社会成员自主安全地通行道路、出入相关建筑物、搭乘公共交通工具、交流信息、获得社区服务、居家生活等所进行的建设管理活动。
定义的属类与限定语核对
-/
def check_a5a87b670d7f_2 : Rule :=
  ⟨"无障碍环境建设管理", "为便于残疾人、老年人等社会成员自主安全地通行道路、出入相关建筑物、搭乘公共交通工具、交流信息、获得社区服务、居家生活等所进行", "建设管理活动", []⟩
theorem rule_a5a87b670d7f_2 (e : Evidence) :
    review check_a5a87b670d7f_2 e = .matched ↔ fits check_a5a87b670d7f_2 e :=
  matched_iff check_a5a87b670d7f_2 e
example : tests check_a5a87b670d7f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第二条（节选）　本规定所称法律援助人员，是指受法律援助机构的指派或者安排，为经济困难公民和符合法定条件的其他当事人提供法律援助的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格的工作人员。
定义的属类与限定语核对
-/
def check_0b01b1ab2899_2 : Rule :=
  ⟨"法律援助人员", "受法律援助机构的指派或者安排，为经济困难公民和符合法定条件的其他当事人提供法律援助的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格", "工作人员", []⟩
theorem rule_0b01b1ab2899_2 (e : Evidence) :
    review check_0b01b1ab2899_2 e = .matched ↔ fits check_0b01b1ab2899_2 e :=
  matched_iff check_0b01b1ab2899_2 e
example : tests check_0b01b1ab2899_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十五条（节选）　本条例所称测绘，是指对自然地理要素或者地表人工设施的形状、大小、空间位置及其属性等进行测定、采集、表述，以及对获取的数据、信息、成果进行处理和提供的活动。
定义的属类与限定语核对
-/
def check_259d9aa9d1dc_35 : Rule :=
  ⟨"测绘", "对自然地理要素或者地表人工设施的形状、大小、空间位置及其属性等进行测定、采集、表述，以及对获取的数据、信息、成果进行处理和提供", "活动", []⟩
theorem rule_259d9aa9d1dc_35 (e : Evidence) :
    review check_259d9aa9d1dc_35 e = .matched ↔ fits check_259d9aa9d1dc_35 e :=
  matched_iff check_259d9aa9d1dc_35 e
example : tests check_259d9aa9d1dc_35 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第二条（节选）　本规定所称网格化服务管理，是指以网格为基本服务管理单位，综合运用各类资源、信息技术等手段，提供服务和进行管理的活动。
定义的属类与限定语核对
-/
def check_60bfad2c2212_2 : Rule :=
  ⟨"网格化服务管理", "以网格为基本服务管理单位，综合运用各类资源、信息技术等手段，提供服务和进行管理", "活动", []⟩
theorem rule_60bfad2c2212_2 (e : Evidence) :
    review check_60bfad2c2212_2 e = .matched ↔ fits check_60bfad2c2212_2 e :=
  matched_iff check_60bfad2c2212_2 e
example : tests check_60bfad2c2212_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
