import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第二十条（节选）　台湾同胞投资者及其企业合法权益因行政机关、司法机关及其工作人员行使职权不当而造成损害的，可依照《中华人民共和国国家赔偿法》的规定请求国家赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_5c8eb3e0c3f6_20 : Rule :=
  ⟨"台湾同胞投资者及其企业合法权益因行政机关、司法机关及其工作人员行使职权不当而造成损害的", "可依照《中华人民共和国国家赔偿法》的规定请求国家赔偿", .compensate⟩
theorem rule_5c8eb3e0c3f6_20 (e : Evidence) :
    inspectCase check_5c8eb3e0c3f6_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c8eb3e0c3f6_20.situation = .yes ∧ e.responseScope check_5c8eb3e0c3f6_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c8eb3e0c3f6_20.branch e = .yes ∧
    e.record check_5c8eb3e0c3f6_20.branch check_5c8eb3e0c3f6_20.response = .yes :=
  documented_iff check_5c8eb3e0c3f6_20 e
example : tests check_5c8eb3e0c3f6_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二十八条（节选）　违反本办法规定，涉及规划、土地、环境保护、物价、治安、文化、文物管理的，由有关行政机关在其职权范围内实施处罚。
明示条件分句·处罚条件及认定核对
-/
def check_db2744900f6b_28 : Rule :=
  ⟨"违反本办法规定，涉及规划、土地、环境保护、物价、治安、文化、文物管理的", "由有关行政机关在其职权范围内实施处罚", .impose⟩
theorem rule_db2744900f6b_28 (e : Evidence) :
    inspectCase check_db2744900f6b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db2744900f6b_28.situation = .yes ∧ e.responseScope check_db2744900f6b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db2744900f6b_28.branch e = .yes ∧
    e.record check_db2744900f6b_28.branch check_db2744900f6b_28.response = .yes :=
  documented_iff check_db2744900f6b_28 e
example : tests check_db2744900f6b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十八条（节选）　违反本办法其他规定的，由有关行政管理部门依照有关法律法规处罚。
明示条件分句·处罚条件及认定核对
-/
def check_48bfa20e89df_18 : Rule :=
  ⟨"违反本办法其他规定的", "由有关行政管理部门依照有关法律法规处罚", .impose⟩
theorem rule_48bfa20e89df_18 (e : Evidence) :
    inspectCase check_48bfa20e89df_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48bfa20e89df_18.situation = .yes ∧ e.responseScope check_48bfa20e89df_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48bfa20e89df_18.branch e = .yes ∧
    e.record check_48bfa20e89df_18.branch check_48bfa20e89df_18.response = .yes :=
  documented_iff check_48bfa20e89df_18 e
example : tests check_48bfa20e89df_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十四条（节选）　利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义进行营利性活动或者非法活动的，由公安、民政、工商、人力资源和社会保障等部门按照职责依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_7493a0f21be0_34 : Rule :=
  ⟨"利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义进行营利性活动或者非法活动的", "由公安、民政、工商、人力资源和社会保障等部门按照职责依法追究法律责任", .liability⟩
theorem rule_7493a0f21be0_34 (e : Evidence) :
    inspectCase check_7493a0f21be0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7493a0f21be0_34.situation = .yes ∧ e.responseScope check_7493a0f21be0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7493a0f21be0_34.branch e = .yes ∧
    e.record check_7493a0f21be0_34.branch check_7493a0f21be0_34.response = .yes :=
  documented_iff check_7493a0f21be0_34 e
example : tests check_7493a0f21be0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十三条（节选）　对于拒绝、阻碍殡葬管理工作人员依法执行公务或者侮辱、殴打殡葬管理工作人员的，由公安机关依照有关法律、法规处理。
明示条件分句·处理依据转引核对
-/
def check_76ae26ece708_23 : Rule :=
  ⟨"对于拒绝、阻碍殡葬管理工作人员依法执行公务或者侮辱、殴打殡葬管理工作人员的", "由公安机关依照有关法律、法规处理", .refer⟩
theorem rule_76ae26ece708_23 (e : Evidence) :
    inspectCase check_76ae26ece708_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76ae26ece708_23.situation = .yes ∧ e.responseScope check_76ae26ece708_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76ae26ece708_23.branch e = .yes ∧
    e.record check_76ae26ece708_23.branch check_76ae26ece708_23.response = .yes :=
  documented_iff check_76ae26ece708_23 e
example : tests check_76ae26ece708_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十八条（节选）　违反劳动、公安消防、工商、环保、技术监督、贸易、物价、规划等法律、法规的，由有关行政部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_101afdfa5aa6_38 : Rule :=
  ⟨"违反劳动、公安消防、工商、环保、技术监督、贸易、物价、规划等法律、法规的", "由有关行政部门依法处罚", .impose⟩
theorem rule_101afdfa5aa6_38 (e : Evidence) :
    inspectCase check_101afdfa5aa6_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_101afdfa5aa6_38.situation = .yes ∧ e.responseScope check_101afdfa5aa6_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_101afdfa5aa6_38.branch e = .yes ∧
    e.record check_101afdfa5aa6_38.branch check_101afdfa5aa6_38.response = .yes :=
  documented_iff check_101afdfa5aa6_38 e
example : tests check_101afdfa5aa6_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十九条（节选）　对拒绝、阻挠行政执法人员依法执行公务或破坏燃气设施的，由公安机关依照《治安管理处罚条例》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_101afdfa5aa6_39 : Rule :=
  ⟨"对拒绝、阻挠行政执法人员依法执行公务或破坏燃气设施的", "由公安机关依照《治安管理处罚条例》予以处罚", .impose⟩
theorem rule_101afdfa5aa6_39 (e : Evidence) :
    inspectCase check_101afdfa5aa6_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_101afdfa5aa6_39.situation = .yes ∧ e.responseScope check_101afdfa5aa6_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_101afdfa5aa6_39.branch e = .yes ∧
    e.record check_101afdfa5aa6_39.branch check_101afdfa5aa6_39.response = .yes :=
  documented_iff check_101afdfa5aa6_39 e
example : tests check_101afdfa5aa6_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第三十六条（节选）　风景名胜区主管部门或者管理机构不履行本条例规定职责、执法不严、管理不善，造成风景名胜资源破坏或者安全责任事故的，依法追究有关领导和直接责任人的责任。
明示条件分句·追责前提及认定核对
-/
def check_f0449ff03fe0_36 : Rule :=
  ⟨"风景名胜区主管部门或者管理机构不履行本条例规定职责、执法不严、管理不善，造成风景名胜资源破坏或者安全责任事故的", "依法追究有关领导和直接责任人的责任", .liability⟩
theorem rule_f0449ff03fe0_36 (e : Evidence) :
    inspectCase check_f0449ff03fe0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0449ff03fe0_36.situation = .yes ∧ e.responseScope check_f0449ff03fe0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0449ff03fe0_36.branch e = .yes ∧
    e.record check_f0449ff03fe0_36.branch check_f0449ff03fe0_36.response = .yes :=
  documented_iff check_f0449ff03fe0_36 e
example : tests check_f0449ff03fe0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
