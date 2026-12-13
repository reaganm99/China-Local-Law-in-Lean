import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第三十条（节选）　风景区管理机构工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_df2e58e35d50_30 : Rule :=
  ⟨"风景区管理机构工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_df2e58e35d50_30 (e : Evidence) :
    inspectCase check_df2e58e35d50_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df2e58e35d50_30.situation = .yes ∧ e.responseScope check_df2e58e35d50_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df2e58e35d50_30.branch e = .yes ∧
    e.record check_df2e58e35d50_30.branch check_df2e58e35d50_30.response = .yes :=
  documented_iff check_df2e58e35d50_30 e
example : tests check_df2e58e35d50_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十二条（节选）　管理中心、其他有关行政管理部门及其工作人员不履行或者不正确履行法律法规规定的职责，由本级人民政府、监察机关或者上级机关追究其行政责任。
追责前提及认定核对
-/
def check_3bb4f3e4859a_42 : Rule :=
  ⟨"管理中心、其他有关行政管理部门及其工作人员不履行或者不正确履行法律法规规定的职责", "由本级人民政府、监察机关或者上级机关追究其行政责任", .liability⟩
theorem rule_3bb4f3e4859a_42 (e : Evidence) :
    inspectCase check_3bb4f3e4859a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bb4f3e4859a_42.situation = .yes ∧ e.responseScope check_3bb4f3e4859a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bb4f3e4859a_42.branch e = .yes ∧
    e.record check_3bb4f3e4859a_42.branch check_3bb4f3e4859a_42.response = .yes :=
  documented_iff check_3bb4f3e4859a_42 e
example : tests check_3bb4f3e4859a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第四十二条（节选）　涂改、污损、遮挡、覆盖、擅自移动或者拆除地名标志的，由地名主管部门责令限期恢复原状。
责令事项及前提核对
-/
def check_607306b04582_42 : Rule :=
  ⟨"涂改、污损、遮挡、覆盖、擅自移动或者拆除地名标志的", "由地名主管部门责令限期恢复原状", .rectify⟩
theorem rule_607306b04582_42 (e : Evidence) :
    inspectCase check_607306b04582_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_607306b04582_42.situation = .yes ∧ e.responseScope check_607306b04582_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_607306b04582_42.branch e = .yes ∧
    e.record check_607306b04582_42.branch check_607306b04582_42.response = .yes :=
  documented_iff check_607306b04582_42 e
example : tests check_607306b04582_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第五十七条（节选）　绿化行政主管部门和城市绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_6b6011b9f5ed_57 : Rule :=
  ⟨"绿化行政主管部门和城市绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6b6011b9f5ed_57 (e : Evidence) :
    inspectCase check_6b6011b9f5ed_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b6011b9f5ed_57.situation = .yes ∧ e.responseScope check_6b6011b9f5ed_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b6011b9f5ed_57.branch e = .yes ∧
    e.record check_6b6011b9f5ed_57.branch check_6b6011b9f5ed_57.response = .yes :=
  documented_iff check_6b6011b9f5ed_57 e
example : tests check_6b6011b9f5ed_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第二十七条（节选）　对违反本条例的行为，由城市道路设施行政主管部门给予行政处罚。
处罚条件及认定核对
-/
def check_bb4c8abab332_27 : Rule :=
  ⟨"对违反本条例的行为", "由城市道路设施行政主管部门给予行政处罚", .impose⟩
theorem rule_bb4c8abab332_27 (e : Evidence) :
    inspectCase check_bb4c8abab332_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb4c8abab332_27.situation = .yes ∧ e.responseScope check_bb4c8abab332_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb4c8abab332_27.branch e = .yes ∧
    e.record check_bb4c8abab332_27.branch check_bb4c8abab332_27.response = .yes :=
  documented_iff check_bb4c8abab332_27 e
example : tests check_bb4c8abab332_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第三十条（节选）　侵占、挪用或者截留志愿服务经费的，依法追究法律责任。
追责前提及认定核对
-/
def check_da3237635d9a_30 : Rule :=
  ⟨"侵占、挪用或者截留志愿服务经费的", "依法追究法律责任", .liability⟩
theorem rule_da3237635d9a_30 (e : Evidence) :
    inspectCase check_da3237635d9a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da3237635d9a_30.situation = .yes ∧ e.responseScope check_da3237635d9a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da3237635d9a_30.branch e = .yes ∧
    e.record check_da3237635d9a_30.branch check_da3237635d9a_30.response = .yes :=
  documented_iff check_da3237635d9a_30 e
example : tests check_da3237635d9a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第七十条（节选）　违反本条例规定，阻碍国家机关工作人员依法履行房屋安全管理职责的，依法追究相关单位和个人的法律责任。
追责前提及认定核对
-/
def check_6d2f56e34b06_70 : Rule :=
  ⟨"违反本条例规定，阻碍国家机关工作人员依法履行房屋安全管理职责的", "依法追究相关单位和个人的法律责任", .liability⟩
theorem rule_6d2f56e34b06_70 (e : Evidence) :
    inspectCase check_6d2f56e34b06_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d2f56e34b06_70.situation = .yes ∧ e.responseScope check_6d2f56e34b06_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d2f56e34b06_70.branch e = .yes ∧
    e.record check_6d2f56e34b06_70.branch check_6d2f56e34b06_70.response = .yes :=
  documented_iff check_6d2f56e34b06_70 e
example : tests check_6d2f56e34b06_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十七条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_df0d94c62513_47 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_df0d94c62513_47 (e : Evidence) :
    inspectCase check_df0d94c62513_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df0d94c62513_47.situation = .yes ∧ e.responseScope check_df0d94c62513_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df0d94c62513_47.branch e = .yes ∧
    e.record check_df0d94c62513_47.branch check_df0d94c62513_47.response = .yes :=
  documented_iff check_df0d94c62513_47 e
example : tests check_df0d94c62513_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第三十一条（节选）　违反本条例其他规定，由旅游等管理部门依照国家《旅行社管理条例》、《导游人员管理条例》和《江苏省旅游管理条例》有关规定给予处罚。
处罚条件及认定核对
-/
def check_8467310cf4b0_31 : Rule :=
  ⟨"违反本条例其他规定", "由旅游等管理部门依照国家《旅行社管理条例》、《导游人员管理条例》和《江苏省旅游管理条例》有关规定给予处罚", .impose⟩
theorem rule_8467310cf4b0_31 (e : Evidence) :
    inspectCase check_8467310cf4b0_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8467310cf4b0_31.situation = .yes ∧ e.responseScope check_8467310cf4b0_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8467310cf4b0_31.branch e = .yes ∧
    e.record check_8467310cf4b0_31.branch check_8467310cf4b0_31.response = .yes :=
  documented_iff check_8467310cf4b0_31 e
example : tests check_8467310cf4b0_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十六条（节选）　使用虚假证明文件骗取无偿献血奖励和优待的，由原批准机关撤销相关荣誉、收回证书，追回其所获奖励及相关经济利益，并依法追究相关单位和个人的责任。
追责前提及认定核对
-/
def check_64ce80d6b047_36 : Rule :=
  ⟨"使用虚假证明文件骗取无偿献血奖励和优待的", "由原批准机关撤销相关荣誉、收回证书，追回其所获奖励及相关经济利益，并依法追究相关单位和个人的责任", .liability⟩
theorem rule_64ce80d6b047_36 (e : Evidence) :
    inspectCase check_64ce80d6b047_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ce80d6b047_36.situation = .yes ∧ e.responseScope check_64ce80d6b047_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ce80d6b047_36.branch e = .yes ∧
    e.record check_64ce80d6b047_36.branch check_64ce80d6b047_36.response = .yes :=
  documented_iff check_64ce80d6b047_36 e
example : tests check_64ce80d6b047_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第七十四条（节选）　违反本条例第四十三条第一项规定，其他车辆违法占用专用车位的，由城市管理行政主管部门处以一百元罚款。
处罚条件及认定核对
-/
def check_e3b6f3942ad4_74 : Rule :=
  ⟨"违反本条例第四十三条第一项规定，其他车辆违法占用专用车位的", "由城市管理行政主管部门处以一百元罚款", .impose⟩
theorem rule_e3b6f3942ad4_74 (e : Evidence) :
    inspectCase check_e3b6f3942ad4_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3b6f3942ad4_74.situation = .yes ∧ e.responseScope check_e3b6f3942ad4_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3b6f3942ad4_74.branch e = .yes ∧
    e.record check_e3b6f3942ad4_74.branch check_e3b6f3942ad4_74.response = .yes :=
  documented_iff check_e3b6f3942ad4_74 e
example : tests check_e3b6f3942ad4_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
