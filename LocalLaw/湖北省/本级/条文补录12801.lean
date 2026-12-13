import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第十八条（节选）　公共人力资源服务机构提供以下服务，不得收费：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）就业登记、失业登记等事务办理；（六）高等院校、中等职业学校、技工学校毕业生接收手续办理；（七）流动人员人事档案管理；（八）县级以上人民政府确定的其他服务。
列举禁令的行为命中
-/
def check_e89c8cff8cf9_18 : Rule :=
  ⟨"公共人力资源服务机构提供以下服务，不得收费：", .prohibited, ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "对就业困难人员实施就业援助", "就业登记、失业登记等事务办理", "高等院校、中等职业学校、技工学校毕业生接收手续办理", "流动人员人事档案管理", "县级以上人民政府确定的其他服务"]⟩
theorem rule_e89c8cff8cf9_18 (e : Evidence) :
    confirmed check_e89c8cff8cf9_18 e = true ↔ e.sameCase = true ∧ e.common check_e89c8cff8cf9_18.head = .yes ∧
      (∃ s ∈ check_e89c8cff8cf9_18.items, matched check_e89c8cff8cf9_18 e s = true) ∧
      (requiresAll check_e89c8cff8cf9_18.mode = true → ∀ s ∈ check_e89c8cff8cf9_18.items, accounted check_e89c8cff8cf9_18 e s = true) :=
  confirmed_iff check_e89c8cff8cf9_18 e
set_option maxRecDepth 4096 in
example : tests check_e89c8cff8cf9_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第八条（节选）　取得教师资格的基本条件是：（一）遵守宪法和法律，热爱教育事业，具有良好的思想道德品质；（二）具备《教师法》规定的相应学历或者经考试取得相应学历证书；（三）身体健康，能胜任并按时完成教育教学工作。
列举事项的分项归属
-/
def check_db3efb96d407_8 : Rule :=
  ⟨"取得教师资格的基本条件是：", .candidate, ["遵守宪法和法律，热爱教育事业，具有良好的思想道德品质", "具备《教师法》规定的相应学历或者经考试取得相应学历证书", "身体健康，能胜任并按时完成教育教学工作"]⟩
theorem rule_db3efb96d407_8 (e : Evidence) :
    confirmed check_db3efb96d407_8 e = true ↔ e.sameCase = true ∧ e.common check_db3efb96d407_8.head = .yes ∧
      (∃ s ∈ check_db3efb96d407_8.items, matched check_db3efb96d407_8 e s = true) ∧
      (requiresAll check_db3efb96d407_8.mode = true → ∀ s ∈ check_db3efb96d407_8.items, accounted check_db3efb96d407_8 e s = true) :=
  confirmed_iff check_db3efb96d407_8 e
set_option maxRecDepth 4096 in
example : tests check_db3efb96d407_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十九条（节选）　在英雄烈士纪念设施保护范围内，不得从事与纪念英雄烈士无关或者有损英雄烈士形象、有损纪念英雄烈士环境和氛围的下列活动：（一）擅自摆摊设点，从事经营性活动；（二）使用大功率音响设备等开展破坏庄严、肃穆、清净环境和氛围的娱乐、健身活动；（三）未经保护单位或者管理单位同意，从事展览、演出、影视拍摄等活动；（四）其他与纪念英雄烈士无关或者有损英雄烈士形象、有损纪念英雄烈士环境和氛围的活动。
列举禁令的行为命中
-/
def check_ebb28f10c8a3_19 : Rule :=
  ⟨"在英雄烈士纪念设施保护范围内，不得从事与纪念英雄烈士无关或者有损英雄烈士形象、有损纪念英雄烈士环境和氛围的下列活动：", .prohibited, ["擅自摆摊设点，从事经营性活动", "使用大功率音响设备等开展破坏庄严、肃穆、清净环境和氛围的娱乐、健身活动", "未经保护单位或者管理单位同意，从事展览、演出、影视拍摄等活动", "其他与纪念英雄烈士无关或者有损英雄烈士形象、有损纪念英雄烈士环境和氛围的活动"]⟩
theorem rule_ebb28f10c8a3_19 (e : Evidence) :
    confirmed check_ebb28f10c8a3_19 e = true ↔ e.sameCase = true ∧ e.common check_ebb28f10c8a3_19.head = .yes ∧
      (∃ s ∈ check_ebb28f10c8a3_19.items, matched check_ebb28f10c8a3_19 e s = true) ∧
      (requiresAll check_ebb28f10c8a3_19.mode = true → ∀ s ∈ check_ebb28f10c8a3_19.items, accounted check_ebb28f10c8a3_19 e s = true) :=
  confirmed_iff check_ebb28f10c8a3_19 e
set_option maxRecDepth 4096 in
example : tests check_ebb28f10c8a3_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十四条（节选）　条行政执法监督的内容：（一）宪法、法律、法规和规章的贯彻执行情况；（二）行政机关制定的规范性文件的合法性；（三）行政执法主体的合法性及具体行政行为的合法性、适当性；（四）人民群众申诉、控告、检举的受理和处理情况；（五）行政执法责任制的建立和执行情况；（六）法律、法规、规章规定的其他监督事项。
列举事项的分项归属
-/
def check_5c25e84629db_34 : Rule :=
  ⟨"条行政执法监督的内容：", .candidate, ["宪法、法律、法规和规章的贯彻执行情况", "行政机关制定的规范性文件的合法性", "行政执法主体的合法性及具体行政行为的合法性、适当性", "人民群众申诉、控告、检举的受理和处理情况", "行政执法责任制的建立和执行情况", "法律、法规、规章规定的其他监督事项"]⟩
theorem rule_5c25e84629db_34 (e : Evidence) :
    confirmed check_5c25e84629db_34 e = true ↔ e.sameCase = true ∧ e.common check_5c25e84629db_34.head = .yes ∧
      (∃ s ∈ check_5c25e84629db_34.items, matched check_5c25e84629db_34 e s = true) ∧
      (requiresAll check_5c25e84629db_34.mode = true → ∀ s ∈ check_5c25e84629db_34.items, accounted check_5c25e84629db_34 e s = true) :=
  confirmed_iff check_5c25e84629db_34 e
set_option maxRecDepth 4096 in
example : tests check_5c25e84629db_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
