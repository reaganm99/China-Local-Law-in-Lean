import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十一条（节选）　除法律、法规另有规定外，市场主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_4042fff46363_31 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市场主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_4042fff46363_31 (e : Evidence) :
    review check_4042fff46363_31 e = branch check_4042fff46363_31 ↔ matched check_4042fff46363_31 e :=
  branch_iff check_4042fff46363_31 e
example : tests check_4042fff46363_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十条（节选）　已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展相关评估评价，但是法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4042fff46363_40 : Rule :=
  ⟨"已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展相关评估评价，但是", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4042fff46363_40 (e : Evidence) :
    review check_4042fff46363_40 e = branch check_4042fff46363_40 ↔ matched check_4042fff46363_40 e :=
  branch_iff check_4042fff46363_40 e
example : tests check_4042fff46363_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十九条（节选）　除法律、法规、规章另有规定外，同一部门对市场主体实施的多项执法检查，应当合并进行。
另有规定例外核对
-/
def check_4042fff46363_49 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，同一部门对市场主体实施的多项执法检查，应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_4042fff46363_49 (e : Evidence) :
    review check_4042fff46363_49 e = branch check_4042fff46363_49 ↔ matched check_4042fff46363_49 e :=
  branch_iff check_4042fff46363_49 e
example : tests check_4042fff46363_49 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十四条（节选）　确需采取普遍停产、停业措施的，应当合理确定实施范围和期限，提前书面通知市场主体或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4042fff46363_54 : Rule :=
  ⟨"确需采取普遍停产、停业措施的，应当合理确定实施范围和期限，提前书面通知市场主体或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4042fff46363_54 (e : Evidence) :
    review check_4042fff46363_54 e = branch check_4042fff46363_54 ↔ matched check_4042fff46363_54 e :=
  branch_iff check_4042fff46363_54 e
example : tests check_4042fff46363_54 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十六条（节选）　双方另有约定的除外。
另有约定例外核对
-/
def check_48a761f06ac4_36 : Rule :=
  ⟨"", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_48a761f06ac4_36 (e : Evidence) :
    review check_48a761f06ac4_36 e = branch check_48a761f06ac4_36 ↔ matched check_48a761f06ac4_36 e :=
  branch_iff check_48a761f06ac4_36 e
example : tests check_48a761f06ac4_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第二条（节选）　法律、法规对供水、供电、供气等预付卡经营活动及其监督管理另有规定的，适用其规定。
另有规定援引核对
-/
def check_dc396c7c52fb_2 : Rule :=
  ⟨"", "法律、法规对供水、供电、供气等预付卡经营活动及其监督管理另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_dc396c7c52fb_2 (e : Evidence) :
    review check_dc396c7c52fb_2 e = branch check_dc396c7c52fb_2 ↔ matched check_dc396c7c52fb_2 e :=
  branch_iff check_dc396c7c52fb_2 e
example : tests check_dc396c7c52fb_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第二十七条（节选）　除法律、法规另有规定外，监督检查的结果应当及时向社会公布。
另有规定例外核对
-/
def check_43edd8188fe4_27 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，监督检查的结果应当及时向社会公布", .law, [.regulation], false⟩
theorem rule_43edd8188fe4_27 (e : Evidence) :
    review check_43edd8188fe4_27 e = branch check_43edd8188fe4_27 ↔ matched check_43edd8188fe4_27 e :=
  branch_iff check_43edd8188fe4_27 e
example : tests check_43edd8188fe4_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
