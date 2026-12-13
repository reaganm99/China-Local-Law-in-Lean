import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十六条（节选）　政务服务场所应当因地制宜提供满足办事需求和日常办公需要的服务设施、无障碍设施以及服务设备、办公设备、保障设备和应急设备等。
分句前提与独立义务核查
-/
def check_cd4ddf46377b_26 : Rule :=
  ⟨"本条适用范围与共同条件", "政务服务场所", "", "因地制宜提供满足办事需求和日常办公需要的服务设施、无障碍设施以及服务设备、办公设备、保障设备和应急设备等", .duty⟩
theorem rule_cd4ddf46377b_26 (e : Evidence) :
    review check_cd4ddf46377b_26 e = outcome check_cd4ddf46377b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_26.context = .yes ∧ e.party check_cd4ddf46377b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_26.action = .yes ∧ qualification check_cd4ddf46377b_26 e = .yes :=
  review_iff check_cd4ddf46377b_26 e
example : tests check_cd4ddf46377b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第五条（节选）　农村集体经济组织资产，属于集体经济组织全体成员共同所有，由集体经济组织管理，其所有权受法律保护。
分句前提与独立行权核查
-/
def check_381786643e01_5 : Rule :=
  ⟨"农村集体经济组织资产，属于集体经济组织全体成员共同所有，由集体经济组织管理，其所", "本分句依上下文确定的适用主体", "", "受法律保护", .right⟩
theorem rule_381786643e01_5 (e : Evidence) :
    review check_381786643e01_5 e = outcome check_381786643e01_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_381786643e01_5.context = .yes ∧ e.party check_381786643e01_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_381786643e01_5.action = .yes ∧ qualification check_381786643e01_5 e = .yes :=
  review_iff check_381786643e01_5 e
example : tests check_381786643e01_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十三条（节选）　任何组织和个人不得向教师或通过学校向教师安排布置学校正常工作以外的其他工作任务，不得向教师或通过教师向学生摊派财务或劳务，不得向教师或通过教师向学生强行推销、订阅书报、杂志、学习资料及其他用品。
分句前提与独立禁止事项核查
-/
def check_9ed8dc006024_13 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "向教师或通过学校向教师安排布置学校正常工作以外的其他工作任务", .ban⟩
theorem rule_9ed8dc006024_13 (e : Evidence) :
    review check_9ed8dc006024_13 e = outcome check_9ed8dc006024_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ed8dc006024_13.context = .yes ∧ e.party check_9ed8dc006024_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ed8dc006024_13.action = .yes ∧ qualification check_9ed8dc006024_13 e = .yes :=
  review_iff check_9ed8dc006024_13 e
example : tests check_9ed8dc006024_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十七条（节选）　国家档案馆档案开放按照档案开放工作制度执行，属于《中华人民共和国档案法》规定的到期不宜开放的档案，由审核单位出具不宜开放意见并说明理由、明确开放期限，经国家档案馆报同级档案主管部门同意，可以延期向社会开放。
分句前提与独立选择许可核查
-/
def check_0a95932082e7_27 : Rule :=
  ⟨"国家档案馆档案开放按照档案开放工作制度执行，属于《中华人民共和国档案法》规定的到期不宜开放的档案，由审核单位出具不宜开放意见并说明理由、明确开放期限，经国家档案馆报同级档案主管部门同意，", "本分句依上下文确定的适用主体", "", "延期向社会开放", .choice⟩
theorem rule_0a95932082e7_27 (e : Evidence) :
    review check_0a95932082e7_27 e = outcome check_0a95932082e7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a95932082e7_27.context = .yes ∧ e.party check_0a95932082e7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a95932082e7_27.action = .yes ∧ qualification check_0a95932082e7_27 e = .yes :=
  review_iff check_0a95932082e7_27 e
example : tests check_0a95932082e7_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十六条（节选）　缩短工期应当科学合理，确保工程质量和施工安全，并由发包方向承包方支付提前工期所增加的费用。
分句前提与独立义务核查
-/
def check_3ed6fe051900_26 : Rule :=
  ⟨"缩短工期", "本分句依上下文确定的适用主体", "", "科学合理", .duty⟩
theorem rule_3ed6fe051900_26 (e : Evidence) :
    review check_3ed6fe051900_26 e = outcome check_3ed6fe051900_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_26.context = .yes ∧ e.party check_3ed6fe051900_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_26.action = .yes ∧ qualification check_3ed6fe051900_26 e = .yes :=
  review_iff check_3ed6fe051900_26 e
example : tests check_3ed6fe051900_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十条（节选）　社会科学普及成果可以作为专业技术职称评定、职务评聘和工作业绩考核依据之一。
分句前提与独立选择许可核查
-/
def check_2908167ed3f8_40 : Rule :=
  ⟨"社会科学普及成果", "本分句依上下文确定的适用主体", "", "作为专业技术职称评定、职务评聘和工作业绩考核依据之一", .choice⟩
theorem rule_2908167ed3f8_40 (e : Evidence) :
    review check_2908167ed3f8_40 e = outcome check_2908167ed3f8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_40.context = .yes ∧ e.party check_2908167ed3f8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_40.action = .yes ∧ qualification check_2908167ed3f8_40 e = .yes :=
  review_iff check_2908167ed3f8_40 e
example : tests check_2908167ed3f8_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十五条（节选）　洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所和旅馆、酒店等经营性住宿场所应当建立日常禁毒巡查制度，防止场所内发生涉毒违法犯罪行为。
分句前提与独立义务核查
-/
def check_2931ddd6b3a4_25 : Rule :=
  ⟨"本条适用范围与共同条件", "洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所和旅馆、酒店等经营性住宿场所", "", "建立日常禁毒巡查制度", .duty⟩
theorem rule_2931ddd6b3a4_25 (e : Evidence) :
    review check_2931ddd6b3a4_25 e = outcome check_2931ddd6b3a4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_25.context = .yes ∧ e.party check_2931ddd6b3a4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_25.action = .yes ∧ qualification check_2931ddd6b3a4_25 e = .yes :=
  review_iff check_2931ddd6b3a4_25 e
example : tests check_2931ddd6b3a4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十一条（节选）　对被责令接受社区戒毒的人员，州、市（地）、县（市、区）公安机关应当出具责令社区戒毒决定书，于二十四小时内送达本人及其家属，并在三日内通知社区戒毒执行地的乡镇人民政府或者街道办事处。
分句前提与独立义务核查
-/
def check_2931ddd6b3a4_31 : Rule :=
  ⟨"对被责令接受社区戒毒的人员", "州、市（地）、县（市、区）公安机关", "", "出具责令社区戒毒决定书", .duty⟩
theorem rule_2931ddd6b3a4_31 (e : Evidence) :
    review check_2931ddd6b3a4_31 e = outcome check_2931ddd6b3a4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_31.context = .yes ∧ e.party check_2931ddd6b3a4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_31.action = .yes ∧ qualification check_2931ddd6b3a4_31 e = .yes :=
  review_iff check_2931ddd6b3a4_31 e
example : tests check_2931ddd6b3a4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十条（节选）　信息网络服务提供者应在信息网络使用者发表跟帖留言的页面刊登跟帖服务协议，明示跟帖中不得贴发散布谣言，扰乱社会秩序，破坏社会稳定的内容或者法律法规禁止内容的信息。
分句前提与独立禁止事项核查
-/
def check_9f36dea8153e_10 : Rule :=
  ⟨"信息网络服务提供者应在信息网络使用者发表跟帖留言的页面刊登跟帖服务协议，明示跟帖中", "本分句依上下文确定的适用主体", "", "贴发散布谣言", .ban⟩
theorem rule_9f36dea8153e_10 (e : Evidence) :
    review check_9f36dea8153e_10 e = outcome check_9f36dea8153e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_10.context = .yes ∧ e.party check_9f36dea8153e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_10.action = .yes ∧ qualification check_9f36dea8153e_10 e = .yes :=
  review_iff check_9f36dea8153e_10 e
example : tests check_9f36dea8153e_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
