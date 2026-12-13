import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二十条（节选）　（三）违反第三项、第四项、第五项、第六项、第七项的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
责令事项及前提核对
-/
def check_aa39033faa96_20 : Rule :=
  ⟨"（三）违反第三项、第四项、第五项、第六项、第七项的", "由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施", .rectify⟩
theorem rule_aa39033faa96_20 (e : Evidence) :
    inspectCase check_aa39033faa96_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa39033faa96_20.situation = .yes ∧ e.responseScope check_aa39033faa96_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa39033faa96_20.branch e = .yes ∧
    e.record check_aa39033faa96_20.branch check_aa39033faa96_20.response = .yes :=
  documented_iff check_aa39033faa96_20 e
example : tests check_aa39033faa96_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二十一条（节选）　（二）违反第二项的，由海事管理机构、渔业渔政主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。
责令事项及前提核对
-/
def check_aa39033faa96_21 : Rule :=
  ⟨"（二）违反第二项的", "由海事管理机构、渔业渔政主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款", .rectify⟩
theorem rule_aa39033faa96_21 (e : Evidence) :
    inspectCase check_aa39033faa96_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa39033faa96_21.situation = .yes ∧ e.responseScope check_aa39033faa96_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa39033faa96_21.branch e = .yes ∧
    e.record check_aa39033faa96_21.branch check_aa39033faa96_21.response = .yes :=
  documented_iff check_aa39033faa96_21 e
example : tests check_aa39033faa96_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_aa39033faa96_23 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_aa39033faa96_23 (e : Evidence) :
    inspectCase check_aa39033faa96_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa39033faa96_23.situation = .yes ∧ e.responseScope check_aa39033faa96_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa39033faa96_23.branch e = .yes ∧
    e.record check_aa39033faa96_23.branch check_aa39033faa96_23.response = .yes :=
  documented_iff check_aa39033faa96_23 e
example : tests check_aa39033faa96_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
原文节选
第十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0a36a4677ed9_16 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_0a36a4677ed9_16 (e : Evidence) :
    inspectCase check_0a36a4677ed9_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a36a4677ed9_16.situation = .yes ∧ e.responseScope check_0a36a4677ed9_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a36a4677ed9_16.branch e = .yes ∧
    e.record check_0a36a4677ed9_16.branch check_0a36a4677ed9_16.response = .yes :=
  documented_iff check_0a36a4677ed9_16 e
example : tests check_0a36a4677ed9_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_f4e25d1c64d6_24 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_f4e25d1c64d6_24 (e : Evidence) :
    inspectCase check_f4e25d1c64d6_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4e25d1c64d6_24.situation = .yes ∧ e.responseScope check_f4e25d1c64d6_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4e25d1c64d6_24.branch e = .yes ∧
    e.record check_f4e25d1c64d6_24.branch check_f4e25d1c64d6_24.response = .yes :=
  documented_iff check_f4e25d1c64d6_24 e
example : tests check_f4e25d1c64d6_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_5ecfb808a05d_20 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_5ecfb808a05d_20 (e : Evidence) :
    inspectCase check_5ecfb808a05d_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ecfb808a05d_20.situation = .yes ∧ e.responseScope check_5ecfb808a05d_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ecfb808a05d_20.branch e = .yes ∧
    e.record check_5ecfb808a05d_20.branch check_5ecfb808a05d_20.response = .yes :=
  documented_iff check_5ecfb808a05d_20 e
example : tests check_5ecfb808a05d_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十四条（节选）　自治州各级国家机关及其工作人员以及古茶树资源保护专家委员会成员在古茶树资源保护工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由其所在单位或者上级行政主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法赔偿。
处分对象及认定核对
-/
def check_6ef9ae6f3ce0_24 : Rule :=
  ⟨"自治州各级国家机关及其工作人员以及古茶树资源保护专家委员会成员在古茶树资源保护工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "由其所在单位或者上级行政主管部门对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6ef9ae6f3ce0_24 (e : Evidence) :
    inspectCase check_6ef9ae6f3ce0_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ef9ae6f3ce0_24.situation = .yes ∧ e.responseScope check_6ef9ae6f3ce0_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ef9ae6f3ce0_24.branch e = .yes ∧
    e.record check_6ef9ae6f3ce0_24.branch check_6ef9ae6f3ce0_24.response = .yes :=
  documented_iff check_6ef9ae6f3ce0_24 e
example : tests check_6ef9ae6f3ce0_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十五条（节选）　违反本条例规定的其他违法行为，有关法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6ef9ae6f3ce0_25 : Rule :=
  ⟨"违反本条例规定的其他违法行为，有关法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_6ef9ae6f3ce0_25 (e : Evidence) :
    inspectCase check_6ef9ae6f3ce0_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ef9ae6f3ce0_25.situation = .yes ∧ e.responseScope check_6ef9ae6f3ce0_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ef9ae6f3ce0_25.branch e = .yes ∧
    e.record check_6ef9ae6f3ce0_25.branch check_6ef9ae6f3ce0_25.response = .yes :=
  documented_iff check_6ef9ae6f3ce0_25 e
example : tests check_6ef9ae6f3ce0_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
