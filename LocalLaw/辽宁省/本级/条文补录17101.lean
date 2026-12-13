import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十一条（节选）　在道路两侧或者居民区屠宰犬只，或者在养犬重点管理区内丢弃死亡犬只的，由城市管理综合执法机构处500元罚款。
明列前提下的处罚条件及认定核对
-/
def check_484b83c44705_31 : Rule :=
  ⟨"在道路两侧或者居民区屠宰犬只，或者在养犬重点管理区内丢弃死亡犬只的", "由城市管理综合执法机构处500元罚款", .impose⟩
theorem rule_484b83c44705_31 (e : Evidence) :
    inspectCase check_484b83c44705_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_484b83c44705_31.situation = .yes ∧ e.responseScope check_484b83c44705_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_484b83c44705_31.branch e = .yes ∧
    e.record check_484b83c44705_31.branch check_484b83c44705_31.response = .yes :=
  documented_iff check_484b83c44705_31 e
example : tests check_484b83c44705_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十九条（节选）　违反本条例规定的行为，涉及医疗废物收集、运送、贮存、处置活动中疾病防治的，由卫生健康主管部门依法予以处罚；
明列前提下的处罚条件及认定核对
-/
def check_fe19e983ddc7_19 : Rule :=
  ⟨"违反本条例规定的行为，涉及医疗废物收集、运送、贮存、处置活动中疾病防治的", "由卫生健康主管部门依法予以处罚", .impose⟩
theorem rule_fe19e983ddc7_19 (e : Evidence) :
    inspectCase check_fe19e983ddc7_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe19e983ddc7_19.situation = .yes ∧ e.responseScope check_fe19e983ddc7_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe19e983ddc7_19.branch e = .yes ∧
    e.record check_fe19e983ddc7_19.branch check_fe19e983ddc7_19.response = .yes :=
  documented_iff check_fe19e983ddc7_19 e
example : tests check_fe19e983ddc7_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十五条（节选）　因管理不善造成人员伤亡和其他损失的，由驯养繁殖单位和个人负责赔偿。
明列前提下的赔偿和致损归属核对
-/
def check_031e4642103b_15 : Rule :=
  ⟨"因管理不善造成人员伤亡和其他损失的", "由驯养繁殖单位和个人负责赔偿", .compensate⟩
theorem rule_031e4642103b_15 (e : Evidence) :
    inspectCase check_031e4642103b_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031e4642103b_15.situation = .yes ∧ e.responseScope check_031e4642103b_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031e4642103b_15.branch e = .yes ∧
    e.record check_031e4642103b_15.branch check_031e4642103b_15.response = .yes :=
  documented_iff check_031e4642103b_15 e
example : tests check_031e4642103b_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十五条（节选）　饮酒后驾驶摩托车的，处1000元罚款；
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_35 : Rule :=
  ⟨"饮酒后驾驶摩托车的", "处1000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_35 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_35.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_35.branch e = .yes ∧
    e.record check_f9cae2df8ec3_35.branch check_f9cae2df8ec3_35.response = .yes :=
  documented_iff check_f9cae2df8ec3_35 e
example : tests check_f9cae2df8ec3_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十九条（节选）　驾驶机动车造成交通事故后逃逸，尚不构成犯罪的，处2000元罚款。
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_39 : Rule :=
  ⟨"驾驶机动车造成交通事故后逃逸，尚不构成犯罪的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_39 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_39.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_39.branch e = .yes ∧
    e.record check_f9cae2df8ec3_39.branch check_f9cae2df8ec3_39.response = .yes :=
  documented_iff check_f9cae2df8ec3_39 e
example : tests check_f9cae2df8ec3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十一条（节选）　将机动车交由驾驶证被暂扣人员驾驶，转交摩托车的，处200元罚款；
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_41 : Rule :=
  ⟨"将机动车交由驾驶证被暂扣人员驾驶，转交摩托车的", "处200元罚款", .impose⟩
theorem rule_f9cae2df8ec3_41 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_41.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_41.branch e = .yes ∧
    e.record check_f9cae2df8ec3_41.branch check_f9cae2df8ec3_41.response = .yes :=
  documented_iff check_f9cae2df8ec3_41 e
example : tests check_f9cae2df8ec3_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十二条（节选）　运输单位的公路客运机动车超过额定乘员或者货运机动车超过核定载质量，在一个年度内受到两次罚款处罚的，对直接负责的主管人员处2000元罚款；
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_42 : Rule :=
  ⟨"运输单位的公路客运机动车超过额定乘员或者货运机动车超过核定载质量，在一个年度内受到两次罚款处罚的", "对直接负责的主管人员处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_42 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_42.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_42.branch e = .yes ∧
    e.record check_f9cae2df8ec3_42.branch check_f9cae2df8ec3_42.response = .yes :=
  documented_iff check_f9cae2df8ec3_42 e
example : tests check_f9cae2df8ec3_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十三条（节选）　强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成道路交通事故，尚不构成犯罪的，处2000元罚款。
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_43 : Rule :=
  ⟨"强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成道路交通事故，尚不构成犯罪的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_43 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_43.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_43.branch e = .yes ∧
    e.record check_f9cae2df8ec3_43.branch check_f9cae2df8ec3_43.response = .yes :=
  documented_iff check_f9cae2df8ec3_43 e
example : tests check_f9cae2df8ec3_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十八条（节选）　机动车安全技术检验机构不按国家机动车安全技术标准检验机动车，出具虚假检验结果的，处所收检验费的10倍罚款。
明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_48 : Rule :=
  ⟨"机动车安全技术检验机构不按国家机动车安全技术标准检验机动车，出具虚假检验结果的", "处所收检验费的10倍罚款", .impose⟩
theorem rule_f9cae2df8ec3_48 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_48.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_48.branch e = .yes ∧
    e.record check_f9cae2df8ec3_48.branch check_f9cae2df8ec3_48.response = .yes :=
  documented_iff check_f9cae2df8ec3_48 e
example : tests check_f9cae2df8ec3_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
