import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十一条（节选）　违反本条例规定，在本市地下水漏斗中心区域及城市公共供水管网覆盖的地方凿新机井取用地下水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_e7d249ff2f7c_71 : Rule :=
  ⟨"违反本条例规定，在本市地下水漏斗中心区域及城市公共供水管网覆盖的地方凿新机井取用地下水的", "由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款", .rectify⟩
theorem rule_e7d249ff2f7c_71 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_71.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_71.branch e = .yes ∧
    e.record check_e7d249ff2f7c_71.branch check_e7d249ff2f7c_71.response = .yes :=
  documented_iff check_e7d249ff2f7c_71 e
example : tests check_e7d249ff2f7c_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十二条（节选）　违反本条例规定，擅自改装、迁移或者拆除城市公共供水、排水、节约用水设施的，由水行政主管部门责令改正，处五千元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_e7d249ff2f7c_72 : Rule :=
  ⟨"违反本条例规定，擅自改装、迁移或者拆除城市公共供水、排水、节约用水设施的", "由水行政主管部门责令改正，处五千元以上三万元以下的罚款", .rectify⟩
theorem rule_e7d249ff2f7c_72 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_72.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_72.branch e = .yes ∧
    e.record check_e7d249ff2f7c_72.branch check_e7d249ff2f7c_72.response = .yes :=
  documented_iff check_e7d249ff2f7c_72 e
example : tests check_e7d249ff2f7c_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十七条（节选）　城市供水企业或者受委托单位未按本条例规定收取水费、污水处理费或者其他费用的，由价格行政主管部门责令改正，没收违法所得，处违法所得五倍以下的罚款；情节严重的，责令停业整顿。
责令事项及前提核对
-/
def check_e7d249ff2f7c_77 : Rule :=
  ⟨"城市供水企业或者受委托单位未按本条例规定收取水费、污水处理费或者其他费用的", "由价格行政主管部门责令改正，没收违法所得，处违法所得五倍以下的罚款", .rectify⟩
theorem rule_e7d249ff2f7c_77 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_77.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_77.branch e = .yes ∧
    e.record check_e7d249ff2f7c_77.branch check_e7d249ff2f7c_77.response = .yes :=
  documented_iff check_e7d249ff2f7c_77 e
example : tests check_e7d249ff2f7c_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十九条（节选）　从事洗车、洗浴、游泳、水上娱乐等业务，或者以水为主要原料生产饮料、饮用水等产品的非居民用户未按规定安装使用循环用水设施或其他节约用水设施的，由水行政主管部门责令改正，处一万元以上二万元以下的罚款。
责令事项及前提核对
-/
def check_e7d249ff2f7c_79 : Rule :=
  ⟨"从事洗车、洗浴、游泳、水上娱乐等业务，或者以水为主要原料生产饮料、饮用水等产品的非居民用户未按规定安装使用循环用水设施或其他节约用水设施的", "由水行政主管部门责令改正，处一万元以上二万元以下的罚款", .rectify⟩
theorem rule_e7d249ff2f7c_79 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_79.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_79.branch e = .yes ∧
    e.record check_e7d249ff2f7c_79.branch check_e7d249ff2f7c_79.response = .yes :=
  documented_iff check_e7d249ff2f7c_79 e
example : tests check_e7d249ff2f7c_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十四条（节选）　违反本条例规定，造成他人设施损毁或者其他人身、财产损害的，应当依法承担相应的民事法律责任。
追责前提及认定核对
-/
def check_e7d249ff2f7c_84 : Rule :=
  ⟨"违反本条例规定，造成他人设施损毁或者其他人身、财产损害的", "应当依法承担相应的民事法律责任", .liability⟩
theorem rule_e7d249ff2f7c_84 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_84.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_84.branch e = .yes ∧
    e.record check_e7d249ff2f7c_84.branch check_e7d249ff2f7c_84.response = .yes :=
  documented_iff check_e7d249ff2f7c_84 e
example : tests check_e7d249ff2f7c_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
