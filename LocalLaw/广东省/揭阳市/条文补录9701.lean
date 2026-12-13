import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十一条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除纳入保护名录的历史建筑。
禁止事项正反记录核对
-/
def check_be9b879c95b4_31 : Rule :=
  ⟨"任何单位和个人", .ban, "损坏或者擅自迁移、拆除纳入保护名录的历史建筑"⟩
theorem rule_be9b879c95b4_31 (e : Evidence) :
    (review check_be9b879c95b4_31 e = present check_be9b879c95b4_31.mode ↔ eligible check_be9b879c95b4_31 e ∧
      e.confirms check_be9b879c95b4_31.conduct = .yes ∧ e.refutes check_be9b879c95b4_31.conduct = .no) ∧
    (review check_be9b879c95b4_31 e = absent check_be9b879c95b4_31.mode ↔ eligible check_be9b879c95b4_31 e ∧
      e.confirms check_be9b879c95b4_31.conduct = .no ∧ e.refutes check_be9b879c95b4_31.conduct = .yes) ∧
    (review check_be9b879c95b4_31 e = .conflict ↔ eligible check_be9b879c95b4_31 e ∧
      e.confirms check_be9b879c95b4_31.conduct = .yes ∧ e.refutes check_be9b879c95b4_31.conduct = .yes) :=
  outcomes check_be9b879c95b4_31 e
example : tests check_be9b879c95b4_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第三十一条（节选）　物业管理委员会作为临时机构，应当推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
应为事项正反记录核对
-/
def check_a0526a89e243_31 : Rule :=
  ⟨"物业管理委员会作为临时机构，", .duty, "推动符合条件的物业管理区域成立业主大会、选举产生业主委员会"⟩
theorem rule_a0526a89e243_31 (e : Evidence) :
    (review check_a0526a89e243_31 e = present check_a0526a89e243_31.mode ↔ eligible check_a0526a89e243_31 e ∧
      e.confirms check_a0526a89e243_31.conduct = .yes ∧ e.refutes check_a0526a89e243_31.conduct = .no) ∧
    (review check_a0526a89e243_31 e = absent check_a0526a89e243_31.mode ↔ eligible check_a0526a89e243_31 e ∧
      e.confirms check_a0526a89e243_31.conduct = .no ∧ e.refutes check_a0526a89e243_31.conduct = .yes) ∧
    (review check_a0526a89e243_31 e = .conflict ↔ eligible check_a0526a89e243_31 e ∧
      e.confirms check_a0526a89e243_31.conduct = .yes ∧ e.refutes check_a0526a89e243_31.conduct = .yes) :=
  outcomes check_a0526a89e243_31 e
example : tests check_a0526a89e243_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第三十九条（节选）　前期物业服务合同可以参照市人民政府住房城乡建设主管部门制定的示范文本。
可选事项正反记录核对
-/
def check_a0526a89e243_39 : Rule :=
  ⟨"前期物业服务合同", .choice, "参照市人民政府住房城乡建设主管部门制定的示范文本"⟩
theorem rule_a0526a89e243_39 (e : Evidence) :
    (review check_a0526a89e243_39 e = present check_a0526a89e243_39.mode ↔ eligible check_a0526a89e243_39 e ∧
      e.confirms check_a0526a89e243_39.conduct = .yes ∧ e.refutes check_a0526a89e243_39.conduct = .no) ∧
    (review check_a0526a89e243_39 e = absent check_a0526a89e243_39.mode ↔ eligible check_a0526a89e243_39 e ∧
      e.confirms check_a0526a89e243_39.conduct = .no ∧ e.refutes check_a0526a89e243_39.conduct = .yes) ∧
    (review check_a0526a89e243_39 e = .conflict ↔ eligible check_a0526a89e243_39 e ∧
      e.confirms check_a0526a89e243_39.conduct = .yes ∧ e.refutes check_a0526a89e243_39.conduct = .yes) :=
  outcomes check_a0526a89e243_39 e
example : tests check_a0526a89e243_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十八条（节选）　物业管理行业协会应当在住房城乡建设主管部门的指导、监督下，根据本行政区域经济发展水平和物业服务成本变动情况，定期发布各类物业服务项目、服务标准、物业服务成本信息以及计价规则，供业主和物业服务人参考。
应为事项正反记录核对
-/
def check_a0526a89e243_48 : Rule :=
  ⟨"物业管理行业协会", .duty, "在住房城乡建设主管部门的指导、监督下，根据本行政区域经济发展水平和物业服务成本变动情况，定期发布各类物业服务项目、服务标准、物业服务成本信息以及计价规则，供业主和物业服务人参考"⟩
theorem rule_a0526a89e243_48 (e : Evidence) :
    (review check_a0526a89e243_48 e = present check_a0526a89e243_48.mode ↔ eligible check_a0526a89e243_48 e ∧
      e.confirms check_a0526a89e243_48.conduct = .yes ∧ e.refutes check_a0526a89e243_48.conduct = .no) ∧
    (review check_a0526a89e243_48 e = absent check_a0526a89e243_48.mode ↔ eligible check_a0526a89e243_48 e ∧
      e.confirms check_a0526a89e243_48.conduct = .no ∧ e.refutes check_a0526a89e243_48.conduct = .yes) ∧
    (review check_a0526a89e243_48 e = .conflict ↔ eligible check_a0526a89e243_48 e ∧
      e.confirms check_a0526a89e243_48.conduct = .yes ∧ e.refutes check_a0526a89e243_48.conduct = .yes) :=
  outcomes check_a0526a89e243_48 e
example : tests check_a0526a89e243_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第六十一条（节选）　业主、物业使用人应当对其所有或者使用物业的窗户、阳台、搁置物、悬挂物等可能影响公共安全的物品、设施，进行检查、维修、养护。
应为事项正反记录核对
-/
def check_a0526a89e243_61 : Rule :=
  ⟨"业主、物业使用人", .duty, "对其所有或者使用物业的窗户、阳台、搁置物、悬挂物等可能影响公共安全的物品、设施，进行检查、维修、养护"⟩
theorem rule_a0526a89e243_61 (e : Evidence) :
    (review check_a0526a89e243_61 e = present check_a0526a89e243_61.mode ↔ eligible check_a0526a89e243_61 e ∧
      e.confirms check_a0526a89e243_61.conduct = .yes ∧ e.refutes check_a0526a89e243_61.conduct = .no) ∧
    (review check_a0526a89e243_61 e = absent check_a0526a89e243_61.mode ↔ eligible check_a0526a89e243_61 e ∧
      e.confirms check_a0526a89e243_61.conduct = .no ∧ e.refutes check_a0526a89e243_61.conduct = .yes) ∧
    (review check_a0526a89e243_61 e = .conflict ↔ eligible check_a0526a89e243_61 e ∧
      e.confirms check_a0526a89e243_61.conduct = .yes ∧ e.refutes check_a0526a89e243_61.conduct = .yes) :=
  outcomes check_a0526a89e243_61 e
example : tests check_a0526a89e243_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
应为事项正反记录核对
-/
def check_7c8889f3aa24_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_7c8889f3aa24_6 (e : Evidence) :
    (review check_7c8889f3aa24_6 e = present check_7c8889f3aa24_6.mode ↔ eligible check_7c8889f3aa24_6 e ∧
      e.confirms check_7c8889f3aa24_6.conduct = .yes ∧ e.refutes check_7c8889f3aa24_6.conduct = .no) ∧
    (review check_7c8889f3aa24_6 e = absent check_7c8889f3aa24_6.mode ↔ eligible check_7c8889f3aa24_6 e ∧
      e.confirms check_7c8889f3aa24_6.conduct = .no ∧ e.refutes check_7c8889f3aa24_6.conduct = .yes) ∧
    (review check_7c8889f3aa24_6 e = .conflict ↔ eligible check_7c8889f3aa24_6 e ∧
      e.confirms check_7c8889f3aa24_6.conduct = .yes ∧ e.refutes check_7c8889f3aa24_6.conduct = .yes) :=
  outcomes check_7c8889f3aa24_6 e
example : tests check_7c8889f3aa24_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_7c8889f3aa24_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_7c8889f3aa24_7 (e : Evidence) :
    (review check_7c8889f3aa24_7 e = present check_7c8889f3aa24_7.mode ↔ eligible check_7c8889f3aa24_7 e ∧
      e.confirms check_7c8889f3aa24_7.conduct = .yes ∧ e.refutes check_7c8889f3aa24_7.conduct = .no) ∧
    (review check_7c8889f3aa24_7 e = absent check_7c8889f3aa24_7.mode ↔ eligible check_7c8889f3aa24_7 e ∧
      e.confirms check_7c8889f3aa24_7.conduct = .no ∧ e.refutes check_7c8889f3aa24_7.conduct = .yes) ∧
    (review check_7c8889f3aa24_7 e = .conflict ↔ eligible check_7c8889f3aa24_7 e ∧
      e.confirms check_7c8889f3aa24_7.conduct = .yes ∧ e.refutes check_7c8889f3aa24_7.conduct = .yes) :=
  outcomes check_7c8889f3aa24_7 e
example : tests check_7c8889f3aa24_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十二条（节选）　国家机关、事业单位、社团组织、公共场所管理单位等公共机构应当节约集约利用资源，推行绿色办公，优先采购可循环利用的办公用品，减少一次性办公用品消耗。
应为事项正反记录核对
-/
def check_f77949ce1559_12 : Rule :=
  ⟨"国家机关、事业单位、社团组织、公共场所管理单位等公共机构", .duty, "节约集约利用资源，推行绿色办公，优先采购可循环利用的办公用品，减少一次性办公用品消耗"⟩
theorem rule_f77949ce1559_12 (e : Evidence) :
    (review check_f77949ce1559_12 e = present check_f77949ce1559_12.mode ↔ eligible check_f77949ce1559_12 e ∧
      e.confirms check_f77949ce1559_12.conduct = .yes ∧ e.refutes check_f77949ce1559_12.conduct = .no) ∧
    (review check_f77949ce1559_12 e = absent check_f77949ce1559_12.mode ↔ eligible check_f77949ce1559_12 e ∧
      e.confirms check_f77949ce1559_12.conduct = .no ∧ e.refutes check_f77949ce1559_12.conduct = .yes) ∧
    (review check_f77949ce1559_12 e = .conflict ↔ eligible check_f77949ce1559_12 e ∧
      e.confirms check_f77949ce1559_12.conduct = .yes ∧ e.refutes check_f77949ce1559_12.conduct = .yes) :=
  outcomes check_f77949ce1559_12 e
example : tests check_f77949ce1559_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第十三条（节选）　对列入保护名录的不可移动红色资源，县级人民政府应当在保护名录公布后及时设立红色资源保护标志。
应为事项正反记录核对
-/
def check_07b05795941d_13 : Rule :=
  ⟨"对列入保护名录的不可移动红色资源，县级人民政府", .duty, "在保护名录公布后及时设立红色资源保护标志"⟩
theorem rule_07b05795941d_13 (e : Evidence) :
    (review check_07b05795941d_13 e = present check_07b05795941d_13.mode ↔ eligible check_07b05795941d_13 e ∧
      e.confirms check_07b05795941d_13.conduct = .yes ∧ e.refutes check_07b05795941d_13.conduct = .no) ∧
    (review check_07b05795941d_13 e = absent check_07b05795941d_13.mode ↔ eligible check_07b05795941d_13 e ∧
      e.confirms check_07b05795941d_13.conduct = .no ∧ e.refutes check_07b05795941d_13.conduct = .yes) ∧
    (review check_07b05795941d_13 e = .conflict ↔ eligible check_07b05795941d_13 e ∧
      e.confirms check_07b05795941d_13.conduct = .yes ∧ e.refutes check_07b05795941d_13.conduct = .yes) :=
  outcomes check_07b05795941d_13 e
example : tests check_07b05795941d_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第十七条（节选）　保护责任人不具备修缮经济能力的，可以向县级以上人民政府文化和旅游等有关部门申请修缮补助。
可选事项正反记录核对
-/
def check_07b05795941d_17 : Rule :=
  ⟨"保护责任人不具备修缮经济能力的，", .choice, "向县级以上人民政府文化和旅游等有关部门申请修缮补助"⟩
theorem rule_07b05795941d_17 (e : Evidence) :
    (review check_07b05795941d_17 e = present check_07b05795941d_17.mode ↔ eligible check_07b05795941d_17 e ∧
      e.confirms check_07b05795941d_17.conduct = .yes ∧ e.refutes check_07b05795941d_17.conduct = .no) ∧
    (review check_07b05795941d_17 e = absent check_07b05795941d_17.mode ↔ eligible check_07b05795941d_17 e ∧
      e.confirms check_07b05795941d_17.conduct = .no ∧ e.refutes check_07b05795941d_17.conduct = .yes) ∧
    (review check_07b05795941d_17 e = .conflict ↔ eligible check_07b05795941d_17 e ∧
      e.confirms check_07b05795941d_17.conduct = .yes ∧ e.refutes check_07b05795941d_17.conduct = .yes) :=
  outcomes check_07b05795941d_17 e
example : tests check_07b05795941d_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
