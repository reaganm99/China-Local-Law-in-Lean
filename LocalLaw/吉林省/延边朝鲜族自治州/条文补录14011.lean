import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十九条（节选）　违反本条例第十条第二款规定养犬超过限定数量的，由城市管理行政执法部门责令限期改正；逾期未改正的，没收超过限定数量的犬只。
责令事项及前提核对
-/
def check_bac08cd5f46c_29 : Rule :=
  ⟨"违反本条例第十条第二款规定养犬超过限定数量的", "由城市管理行政执法部门责令限期改正", .rectify⟩
theorem rule_bac08cd5f46c_29 (e : Evidence) :
    inspectCase check_bac08cd5f46c_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bac08cd5f46c_29.situation = .yes ∧ e.responseScope check_bac08cd5f46c_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bac08cd5f46c_29.branch e = .yes ∧
    e.record check_bac08cd5f46c_29.branch check_bac08cd5f46c_29.response = .yes :=
  documented_iff check_bac08cd5f46c_29 e
example : tests check_bac08cd5f46c_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三十条（节选）　违反本条例第十一条、第十三条、第十四条规定，未办理养犬登记或者变更登记，以及携带外来犬只超过四十日未办理养犬登记的，由城市管理行政执法部门责令限期改正；逾期未改正的，没收犬只，对养犬人处二百元以上五百元以下罚款。
责令事项及前提核对
-/
def check_bac08cd5f46c_30 : Rule :=
  ⟨"违反本条例第十一条、第十三条、第十四条规定，未办理养犬登记或者变更登记，以及携带外来犬只超过四十日未办理养犬登记的", "由城市管理行政执法部门责令限期改正", .rectify⟩
theorem rule_bac08cd5f46c_30 (e : Evidence) :
    inspectCase check_bac08cd5f46c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bac08cd5f46c_30.situation = .yes ∧ e.responseScope check_bac08cd5f46c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bac08cd5f46c_30.branch e = .yes ∧
    e.record check_bac08cd5f46c_30.branch check_bac08cd5f46c_30.response = .yes :=
  documented_iff check_bac08cd5f46c_30 e
example : tests check_bac08cd5f46c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十六条（节选）　违反本条例第十条第一款规定，未及时进行整修、清洗、更换出现破损、脱落、污秽等影响市容的建（构）筑物和设施的，由城市管理部门责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_ee8032f9c823_36 : Rule :=
  ⟨"违反本条例第十条第一款规定，未及时进行整修、清洗、更换出现破损、脱落、污秽等影响市容的建（构）筑物和设施的", "由城市管理部门责令改正", .rectify⟩
theorem rule_ee8032f9c823_36 (e : Evidence) :
    inspectCase check_ee8032f9c823_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_36.situation = .yes ∧ e.responseScope check_ee8032f9c823_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_36.branch e = .yes ∧
    e.record check_ee8032f9c823_36.branch check_ee8032f9c823_36.response = .yes :=
  documented_iff check_ee8032f9c823_36 e
example : tests check_ee8032f9c823_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十七条（节选）　违反本条例第十一条第一款规定，擅自设置户外广告、牌匾设施（含电子屏）的，由城市管理部门责令停止违法行为，限期清理或者采取其他补救措施。
责令事项及前提核对
-/
def check_ee8032f9c823_37 : Rule :=
  ⟨"违反本条例第十一条第一款规定，擅自设置户外广告、牌匾设施（含电子屏）的", "由城市管理部门责令停止违法行为，限期清理或者采取其他补救措施", .rectify⟩
theorem rule_ee8032f9c823_37 (e : Evidence) :
    inspectCase check_ee8032f9c823_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_37.situation = .yes ∧ e.responseScope check_ee8032f9c823_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_37.branch e = .yes ∧
    e.record check_ee8032f9c823_37.branch check_ee8032f9c823_37.response = .yes :=
  documented_iff check_ee8032f9c823_37 e
example : tests check_ee8032f9c823_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十八条（节选）　违反本条例第十二条第三款规定，未将生活垃圾投放到指定的垃圾容器或者收集场所的，由城市管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款；对个人依法处以罚款。
责令事项及前提核对
-/
def check_ee8032f9c823_38 : Rule :=
  ⟨"违反本条例第十二条第三款规定，未将生活垃圾投放到指定的垃圾容器或者收集场所的", "由城市管理部门责令改正", .rectify⟩
theorem rule_ee8032f9c823_38 (e : Evidence) :
    inspectCase check_ee8032f9c823_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_38.situation = .yes ∧ e.responseScope check_ee8032f9c823_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_38.branch e = .yes ∧
    e.record check_ee8032f9c823_38.branch check_ee8032f9c823_38.response = .yes :=
  documented_iff check_ee8032f9c823_38 e
example : tests check_ee8032f9c823_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十九条（节选）　违反本条例第十八条规定，未经同意擅自占用城镇绿地的，由城市管理部门责令限期退还，恢复原状，赔偿损失，可以并处三千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_ee8032f9c823_39 : Rule :=
  ⟨"违反本条例第十八条规定，未经同意擅自占用城镇绿地的", "由城市管理部门责令限期退还，恢复原状，赔偿损失，可以并处三千元以上三万元以下罚款", .rectify⟩
theorem rule_ee8032f9c823_39 (e : Evidence) :
    inspectCase check_ee8032f9c823_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_39.situation = .yes ∧ e.responseScope check_ee8032f9c823_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_39.branch e = .yes ∧
    e.record check_ee8032f9c823_39.branch check_ee8032f9c823_39.response = .yes :=
  documented_iff check_ee8032f9c823_39 e
example : tests check_ee8032f9c823_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十三条（节选）　违反本条例第二十七条规定，排放油烟的餐饮服务业经营者未安装使用油烟净化设施、未正常使用油烟净化设施、未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
责令事项及前提核对
-/
def check_ee8032f9c823_43 : Rule :=
  ⟨"违反本条例第二十七条规定，排放油烟的餐饮服务业经营者未安装使用油烟净化设施、未正常使用油烟净化设施、未采取其他油烟净化措施，超过排放标准排放油烟的", "由城市管理部门责令改正，处五千元以上五万元以下罚款", .rectify⟩
theorem rule_ee8032f9c823_43 (e : Evidence) :
    inspectCase check_ee8032f9c823_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_43.situation = .yes ∧ e.responseScope check_ee8032f9c823_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_43.branch e = .yes ∧
    e.record check_ee8032f9c823_43.branch check_ee8032f9c823_43.response = .yes :=
  documented_iff check_ee8032f9c823_43 e
example : tests check_ee8032f9c823_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第五十四条（节选）　相关单位及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由管理主体机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_79ab1049284c_54 : Rule :=
  ⟨"相关单位及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", "由管理主体机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_79ab1049284c_54 (e : Evidence) :
    inspectCase check_79ab1049284c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79ab1049284c_54.situation = .yes ∧ e.responseScope check_79ab1049284c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79ab1049284c_54.branch e = .yes ∧
    e.record check_79ab1049284c_54.branch check_79ab1049284c_54.response = .yes :=
  documented_iff check_79ab1049284c_54 e
example : tests check_79ab1049284c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
