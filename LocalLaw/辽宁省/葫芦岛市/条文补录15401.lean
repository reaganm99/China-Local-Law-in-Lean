import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十五条（节选）　供热单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：（一）不执行人民政府提前或者延长供热决定的，责令限期改正，处十万元罚款；（二）间歇供热、低温运行，造成热用户室内温度不达标的，责令限期改正，处五万元罚款；逾期不改正的，处十万元罚款；（三）未按规定测温、给热用户退费的，责令限期改正；逾期不改正的，处五万元罚款；（四）擅自转让、移交和放弃供热设施管理责任的，责令限期改正；逾期不改正的，处五万元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_f36863c622a0_45 : Rule :=
  ⟨"供热单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：", .candidate, ["不执行人民政府提前或者延长供热决定的，责令限期改正，处十万元罚款", "间歇供热、低温运行，造成热用户室内温度不达标的，责令限期改正，处五万元罚款；逾期不改正的，处十万元罚款", "未按规定测温、给热用户退费的，责令限期改正；逾期不改正的，处五万元罚款", "擅自转让、移交和放弃供热设施管理责任的，责令限期改正；逾期不改正的，处五万元罚款"]⟩
theorem rule_f36863c622a0_45 (e : Evidence) :
    confirmed check_f36863c622a0_45 e = true ↔ e.sameCase = true ∧ e.common check_f36863c622a0_45.head = .yes ∧
      (∃ s ∈ check_f36863c622a0_45.items, matched check_f36863c622a0_45 e s = true) ∧
      (requiresAll check_f36863c622a0_45.mode = true → ∀ s ∈ check_f36863c622a0_45.items, accounted check_f36863c622a0_45 e s = true) :=
  confirmed_iff check_f36863c622a0_45 e
set_option maxRecDepth 4096 in
example : tests check_f36863c622a0_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十条（节选）　公民应当恪守职业道德，鼓励、支持下列行为：（一）国家工作人员正心修身、履职尽责、勤政务实、廉洁奉公；（二）企业事业单位及社会组织工作人员勤勉敬业、恪尽职守，遵守工作制度和操作规范；（三）生产经营者、服务提供者依法生产经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务。
连续编号分项核对·列举事项的分项归属
-/
def check_23b6aaa64ac6_10 : Rule :=
  ⟨"公民应当恪守职业道德，鼓励、支持下列行为：", .candidate, ["国家工作人员正心修身、履职尽责、勤政务实、廉洁奉公", "企业事业单位及社会组织工作人员勤勉敬业、恪尽职守，遵守工作制度和操作规范", "生产经营者、服务提供者依法生产经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务"]⟩
theorem rule_23b6aaa64ac6_10 (e : Evidence) :
    confirmed check_23b6aaa64ac6_10 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_10.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_10.items, matched check_23b6aaa64ac6_10 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_10.mode = true → ∀ s ∈ check_23b6aaa64ac6_10.items, accounted check_23b6aaa64ac6_10 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_10 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十一条（节选）　公民应当弘扬家庭美德，鼓励、支持下列行为：（一）传承中华孝道文化，孝敬父母、尊敬长辈，关心照料和看望问候老年人；（二）夫妻平等相待，勤劳节俭，培育和传承良好家风；（三）兄弟姐妹友善关爱，相互扶助；（四）关心爱护未成年人，教育其养成文明行为习惯；（五）邻里之间互谦互让，守望相助。
连续编号分项核对·列举事项的分项归属
-/
def check_23b6aaa64ac6_11 : Rule :=
  ⟨"公民应当弘扬家庭美德，鼓励、支持下列行为：", .candidate, ["传承中华孝道文化，孝敬父母、尊敬长辈，关心照料和看望问候老年人", "夫妻平等相待，勤劳节俭，培育和传承良好家风", "兄弟姐妹友善关爱，相互扶助", "关心爱护未成年人，教育其养成文明行为习惯", "邻里之间互谦互让，守望相助"]⟩
theorem rule_23b6aaa64ac6_11 (e : Evidence) :
    confirmed check_23b6aaa64ac6_11 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_11.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_11.items, matched check_23b6aaa64ac6_11 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_11.mode = true → ∀ s ∈ check_23b6aaa64ac6_11.items, accounted check_23b6aaa64ac6_11 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_11 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十三条（节选）　在生态环境方面，重点治理下列行为：（一）非法买卖、食用野生动物；（二）禁渔期内非法捕捞、销售渔获物。
连续编号分项核对·列举事项的分项归属
-/
def check_23b6aaa64ac6_23 : Rule :=
  ⟨"在生态环境方面，重点治理下列行为：", .candidate, ["非法买卖、食用野生动物", "禁渔期内非法捕捞、销售渔获物"]⟩
theorem rule_23b6aaa64ac6_23 (e : Evidence) :
    confirmed check_23b6aaa64ac6_23 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_23.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_23.items, matched check_23b6aaa64ac6_23 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_23.mode = true → ∀ s ∈ check_23b6aaa64ac6_23.items, accounted check_23b6aaa64ac6_23 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_23 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十五条（节选）　因建设需要迁移坟墓的，由建设单位依照相关法律、法规和公平、公正原则制定征地补偿方案，承担迁移补偿费用，并按照下列方式处理：（一）在本市主要媒体刊发迁坟启事并在当地张贴迁坟公告，墓主在六十日内选定迁移补偿方式，认领处理；（二）超过公告期无人认领或者不办理迁坟手续的，由建设单位绘图、摄影摄像、编号入册后起葬，土葬遗体予以火化，骨灰交殡葬服务单位寄存；两年后仍无人认领或者不办理手续的，由民政部门公告后，按照节地生态方式安葬。
连续编号分项核对·列举事项的分项归属
-/
def check_2973d5493536_15 : Rule :=
  ⟨"因建设需要迁移坟墓的，由建设单位依照相关法律、法规和公平、公正原则制定征地补偿方案，承担迁移补偿费用，并按照下列方式处理：", .candidate, ["在本市主要媒体刊发迁坟启事并在当地张贴迁坟公告，墓主在六十日内选定迁移补偿方式，认领处理", "超过公告期无人认领或者不办理迁坟手续的，由建设单位绘图、摄影摄像、编号入册后起葬，土葬遗体予以火化，骨灰交殡葬服务单位寄存；两年后仍无人认领或者不办理手续的，由民政部门公告后，按照节地生态方式安葬"]⟩
theorem rule_2973d5493536_15 (e : Evidence) :
    confirmed check_2973d5493536_15 e = true ↔ e.sameCase = true ∧ e.common check_2973d5493536_15.head = .yes ∧
      (∃ s ∈ check_2973d5493536_15.items, matched check_2973d5493536_15 e s = true) ∧
      (requiresAll check_2973d5493536_15.mode = true → ∀ s ∈ check_2973d5493536_15.items, accounted check_2973d5493536_15 e s = true) :=
  confirmed_iff check_2973d5493536_15 e
set_option maxRecDepth 4096 in
example : tests check_2973d5493536_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十七条（节选）　办理遗体火化手续，应当提交有效身份证件并提供下列证明：（一）正常死亡的，凭卫生和计生主管部门批准设立的医疗机构出具的《死亡医学证明书》；（二）非正常死亡的（含无人认领遗体），凭公安机关出具的死亡证明；（三）外国人，香港、澳门特别行政区居民，台湾同胞和华侨在本市死亡的，遗体按照国家有关规定处理。
连续编号分项核对·逐项要求的履行记录
-/
def check_2973d5493536_17 : Rule :=
  ⟨"办理遗体火化手续，应当提交有效身份证件并提供下列证明：", .duty, ["正常死亡的，凭卫生和计生主管部门批准设立的医疗机构出具的《死亡医学证明书》", "非正常死亡的（含无人认领遗体），凭公安机关出具的死亡证明", "外国人，香港、澳门特别行政区居民，台湾同胞和华侨在本市死亡的，遗体按照国家有关规定处理"]⟩
theorem rule_2973d5493536_17 (e : Evidence) :
    confirmed check_2973d5493536_17 e = true ↔ e.sameCase = true ∧ e.common check_2973d5493536_17.head = .yes ∧
      (∃ s ∈ check_2973d5493536_17.items, matched check_2973d5493536_17 e s = true) ∧
      (requiresAll check_2973d5493536_17.mode = true → ∀ s ∈ check_2973d5493536_17.items, accounted check_2973d5493536_17 e s = true) :=
  confirmed_iff check_2973d5493536_17 e
set_option maxRecDepth 4096 in
example : tests check_2973d5493536_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第二十一条（节选）　遗体火化后骨灰按照下列方式安置：（一）安放骨灰堂；（二）安葬在公墓；（三）节地生态安葬；（四）自行存放的应当符合民风民俗等习惯；（五）法律、法规规定的其他方式；无人认领的骨灰，由殡仪馆报请同级民政部门公告后，按照节地生态方式安葬，相关资料由殡仪馆保存。
连续编号分项核对·列举事项的分项归属
-/
def check_2973d5493536_21 : Rule :=
  ⟨"遗体火化后骨灰按照下列方式安置：", .candidate, ["安放骨灰堂", "安葬在公墓", "节地生态安葬", "自行存放的应当符合民风民俗等习惯", "法律、法规规定的其他方式；无人认领的骨灰，由殡仪馆报请同级民政部门公告后，按照节地生态方式安葬，相关资料由殡仪馆保存"]⟩
theorem rule_2973d5493536_21 (e : Evidence) :
    confirmed check_2973d5493536_21 e = true ↔ e.sameCase = true ∧ e.common check_2973d5493536_21.head = .yes ∧
      (∃ s ∈ check_2973d5493536_21.items, matched check_2973d5493536_21 e s = true) ∧
      (requiresAll check_2973d5493536_21.mode = true → ∀ s ∈ check_2973d5493536_21.items, accounted check_2973d5493536_21 e s = true) :=
  confirmed_iff check_2973d5493536_21 e
set_option maxRecDepth 4096 in
example : tests check_2973d5493536_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
