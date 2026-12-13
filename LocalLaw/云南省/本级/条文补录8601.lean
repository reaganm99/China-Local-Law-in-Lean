import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十一条（节选）　房地产抵押应当经有相应资质的房地产中介机构评估其价值，但抵押人与抵押权人另有约定的除外。
义务事项明示除外核对
-/
def check_0b2ce50a859b_31 : Rule :=
  ⟨"房地产抵押", .duty, "经有相应资质的房地产中介机构评估其价值", "抵押人与抵押权人另有约定的"⟩
theorem rule_0b2ce50a859b_31 (e : Evidence) :
    (review check_0b2ce50a859b_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0b2ce50a859b_31.exception = .yes) ∧
    (review check_0b2ce50a859b_31 e = ordinary check_0b2ce50a859b_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0b2ce50a859b_31.exception = .no ∧ e.happened check_0b2ce50a859b_31.action = .yes) :=
  ⟨exception_iff check_0b2ce50a859b_31 e, main_iff check_0b2ce50a859b_31 e⟩
example : tests check_0b2ce50a859b_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十五条（节选）　涉及修筑设施的，还应当经国务院林业草原主管部门或者云南省人民政府林业草原主管部门同意，但原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及保护区管理机构依据保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的除外。
义务事项明示除外核对
-/
def check_073a43434952_25 : Rule :=
  ⟨"涉及修筑设施的，还", .duty, "经国务院林业草原主管部门或者云南省人民政府林业草原主管部门同意", "原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及保护区管理机构依据保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的"⟩
theorem rule_073a43434952_25 (e : Evidence) :
    (review check_073a43434952_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_073a43434952_25.exception = .yes) ∧
    (review check_073a43434952_25 e = ordinary check_073a43434952_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_073a43434952_25.exception = .no ∧ e.happened check_073a43434952_25.action = .yes) :=
  ⟨exception_iff check_073a43434952_25 e, main_iff check_073a43434952_25 e⟩
example : tests check_073a43434952_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十九条（节选）　国家机关及其内设机构的领导配备应当与机构规格、领导职数相符，但国家和本省有特别规定的除外。
义务事项明示除外核对
-/
def check_9e3bf129cc3b_19 : Rule :=
  ⟨"国家机关及其内设机构的领导配备", .duty, "与机构规格、领导职数相符", "国家和本省有特别规定的"⟩
theorem rule_9e3bf129cc3b_19 (e : Evidence) :
    (review check_9e3bf129cc3b_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9e3bf129cc3b_19.exception = .yes) ∧
    (review check_9e3bf129cc3b_19 e = ordinary check_9e3bf129cc3b_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9e3bf129cc3b_19.exception = .no ∧ e.happened check_9e3bf129cc3b_19.action = .yes) :=
  ⟨exception_iff check_9e3bf129cc3b_19 e, main_iff check_9e3bf129cc3b_19 e⟩
example : tests check_9e3bf129cc3b_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十九条（节选）　国家机关和事业单位的职能职责、内设机构等应当由机构编制管理机关依法向社会公告。法律、法规规定不能公开的除外。
义务事项明示除外核对
-/
def check_9e3bf129cc3b_39 : Rule :=
  ⟨"国家机关和事业单位的职能职责、内设机构等", .duty, "由机构编制管理机关依法向社会公告", "法律、法规规定不能公开的"⟩
theorem rule_9e3bf129cc3b_39 (e : Evidence) :
    (review check_9e3bf129cc3b_39 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9e3bf129cc3b_39.exception = .yes) ∧
    (review check_9e3bf129cc3b_39 e = ordinary check_9e3bf129cc3b_39.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9e3bf129cc3b_39.exception = .no ∧ e.happened check_9e3bf129cc3b_39.action = .yes) :=
  ⟨exception_iff check_9e3bf129cc3b_39 e, main_iff check_9e3bf129cc3b_39 e⟩
example : tests check_9e3bf129cc3b_39 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十五条（节选）　向社会公开的地图，应当报送有审核权的测绘地理信息主管部门审核。但是，景区图、街区图、地铁线路图等内容简单的地图除外。
义务事项明示除外核对
-/
def check_b472300564e1_25 : Rule :=
  ⟨"向社会公开的地图，", .duty, "报送有审核权的测绘地理信息主管部门审核", "景区图、街区图、地铁线路图等内容简单的地图"⟩
theorem rule_b472300564e1_25 (e : Evidence) :
    (review check_b472300564e1_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b472300564e1_25.exception = .yes) ∧
    (review check_b472300564e1_25 e = ordinary check_b472300564e1_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b472300564e1_25.exception = .no ∧ e.happened check_b472300564e1_25.action = .yes) :=
  ⟨exception_iff check_b472300564e1_25 e, main_iff check_b472300564e1_25 e⟩
example : tests check_b472300564e1_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十二条（节选）　除法律、法规或者国家另有规定外，公共信用信息提供单位不得超出公共信用信息目录所列范围采集公共信用信息。
禁止事项明示除外核对
-/
def check_646339c1cae0_12 : Rule :=
  ⟨"公共信用信息提供单位", .ban, "超出公共信用信息目录所列范围采集公共信用信息", "法律、法规或者国家另有规定"⟩
theorem rule_646339c1cae0_12 (e : Evidence) :
    (review check_646339c1cae0_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_646339c1cae0_12.exception = .yes) ∧
    (review check_646339c1cae0_12 e = ordinary check_646339c1cae0_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_646339c1cae0_12.exception = .no ∧ e.happened check_646339c1cae0_12.action = .yes) :=
  ⟨exception_iff check_646339c1cae0_12 e, main_iff check_646339c1cae0_12 e⟩
example : tests check_646339c1cae0_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十六条（节选）　禁止在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库；但是以提升安全、生态环境保护水平为目的并按规定审批的改建除外。
禁止事项明示除外核对
-/
def check_b8ffb56a6d1d_16 : Rule :=
  ⟨"", .ban, "在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平为目的并按规定审批的改建"⟩
theorem rule_b8ffb56a6d1d_16 (e : Evidence) :
    (review check_b8ffb56a6d1d_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b8ffb56a6d1d_16.exception = .yes) ∧
    (review check_b8ffb56a6d1d_16 e = ordinary check_b8ffb56a6d1d_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b8ffb56a6d1d_16.exception = .no ∧ e.happened check_b8ffb56a6d1d_16.action = .yes) :=
  ⟨exception_iff check_b8ffb56a6d1d_16 e, main_iff check_b8ffb56a6d1d_16 e⟩
example : tests check_b8ffb56a6d1d_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
